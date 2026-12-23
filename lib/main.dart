import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data.dart';

const blue = Color(0xFF2F67D8);
final themeMode = ValueNotifier(ThemeMode.light);

void main() => runApp(const App());

Future<void> open(String url) async {
  await launchUrl(Uri.parse(url));
}

class App extends StatelessWidget {
  const App({super.key});

  ThemeData theme(Brightness brightness) {
    final isLight = brightness == Brightness.light;
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: brightness),
      scaffoldBackgroundColor:
          isLight ? const Color(0xFFF5F7FB) : const Color(0xFF111827),
      appBarTheme: const AppBarTheme(centerTitle: false),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: themeMode,
    builder: (_, mode, _) => MaterialApp(
      title: '$name | Portfolio',
      debugShowCheckedModeBanner: false,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      themeMode: mode,
      home: const Home(),
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final sectionKeys = {
    for (final section in ['Experience', 'Skills', 'Education', 'Contact'])
      section: GlobalKey(),
  };

  void goTo(String section) {
    final target = sectionKeys[section]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget sectionHeading(String text, [Key? key]) => Padding(
    key: key,
    padding: const EdgeInsets.only(top: 36, bottom: 16),
    child: Row(
      children: [
        Text(
          text.toUpperCase(),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(width: 16),
        const Expanded(child: Divider(thickness: 1.2)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: SelectionArea(
          child: SingleChildScrollView(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1080),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          for (final section in sectionKeys.keys)
                            TextButton(
                              onPressed: () => goTo(section),
                              child: Text(section),
                            ),
                          IconButton(
                            tooltip: 'Switch theme',
                            icon: Icon(
                              dark ? Icons.light_mode : Icons.dark_mode,
                            ),
                            onPressed: () => themeMode.value = dark
                                ? ThemeMode.light
                                : ThemeMode.dark,
                          ),
                        ],
                      ),
                      const ProfileHeader(),
                      sectionHeading('Professional Summary'),
                      _Panel(child: Text(summary, style: _bodyStyle(context))),
                      sectionHeading('Technical Skills', sectionKeys['Skills']),
                      _Skills(),
                      sectionHeading(
                        'Professional Experience',
                        sectionKeys['Experience'],
                      ),
                      for (final experience in experiences)
                        _ExperienceCard(experience: experience),
                      sectionHeading('Education', sectionKeys['Education']),
                      _Education(),
                      sectionHeading('Certifications'),
                      _Credentials(),
                      sectionHeading('Awards'),
                      _Awards(),
                      sectionHeading('Contact', sectionKeys['Contact']),
                      _Contact(),
                      const SizedBox(height: 28),
                      Text(
                        '© ${DateTime.now().year} $name',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 650;
    final photoSize = narrow ? 112.0 : 144.0;
    final foreground = Theme.of(context).colorScheme.onSurface;

    return _Panel(
      padding: const EdgeInsets.all(24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 620;
          final details = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                role,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: blue,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 18,
                runSpacing: 8,
                children: [
                  _HeaderDetail(icon: Icons.location_on_outlined, text: location),
                  _HeaderDetail(icon: Icons.phone_outlined, text: phone),
                  _HeaderDetail(icon: Icons.email_outlined, text: email),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _LinkButton(
                    label: 'LinkedIn',
                    url: linkedin,
                    icon: Icons.open_in_new,
                  ),
                  _LinkButton(
                    label: 'GitHub',
                    url: github,
                    icon: Icons.code,
                  ),
                  _LinkButton(
                    label: 'Email',
                    url: 'mailto:$email',
                    icon: Icons.mail_outline,
                  ),
                ],
              ),
            ],
          );
          final photo = Container(
            width: photoSize,
            height: photoSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: 3,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/damini-jadhav.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  alignment: Alignment.center,
                  child: Text(
                    'DJ',
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
              ),
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                photo,
                const SizedBox(height: 20),
                details,
              ],
            );
          }
          return Row(
            children: [
              photo,
              const SizedBox(width: 24),
              Expanded(child: details),
            ],
          );
        },
      ),
    );
  }
}

class _HeaderDetail extends StatelessWidget {
  final IconData icon;
  final String text;

  const _HeaderDetail({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 17, color: blue),
      const SizedBox(width: 6),
      Text(text, style: Theme.of(context).textTheme.bodyMedium),
    ],
  );
}

class _ExperienceCard extends StatelessWidget {
  final PortfolioExperience experience;

  const _ExperienceCard({required this.experience});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: _Panel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 560;
              final period = Column(
                crossAxisAlignment: compact
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.end,
                children: [
                  Text(
                    experience.period,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    experience.location,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              );
              final roleText = Text(
                experience.role,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              );

              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    roleText,
                    const SizedBox(height: 4),
                    period,
                  ],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: roleText),
                  const SizedBox(width: 16),
                  period,
                ],
              );
            },
          ),
          const SizedBox(height: 4),
          Text(
            experience.company.toUpperCase(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: blue,
              fontWeight: FontWeight.w800,
            ),
          ),
          for (final project in experience.projects) ...[
            const SizedBox(height: 16),
            _ProjectDetails(project: project),
          ],
          for (final highlight in experience.highlights) ...[
            const SizedBox(height: 10),
            _Bullet(text: highlight),
          ],
        ],
      ),
    ),
  );
}

class _ProjectDetails extends StatelessWidget {
  final PortfolioProject project;

  const _ProjectDetails({required this.project});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        'Project: ${project.name}',
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 5),
      Text(project.description, style: _bodyStyle(context)),
      for (final highlight in project.highlights) ...[
        const SizedBox(height: 6),
        _Bullet(text: highlight),
      ],
      if (project.links.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final link in project.links.entries)
                _LinkButton(
                  label: link.key,
                  url: link.value,
                  icon: Icons.open_in_new,
                ),
            ],
          ),
        ),
    ],
  );
}

class _Skills extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final skill in skills)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            border: Border.all(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            skill,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
    ],
  );
}

class _Education extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final itemWidth = constraints.maxWidth > 650
          ? (constraints.maxWidth - 14) / 2
          : constraints.maxWidth;
      return Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final item in education)
            SizedBox(
              width: itemWidth,
              child: _Panel(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.qualification,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item.institution,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 16,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Text(item.period),
                        const Spacer(),
                        Text(
                          'GPA ${item.gpa}',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                color: blue,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _Credentials extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final itemWidth = constraints.maxWidth > 650
          ? (constraints.maxWidth - 14) / 2
          : constraints.maxWidth;
      return Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final item in certifications)
            SizedBox(
              width: itemWidth,
              child: _Panel(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(item.detail, style: _bodyStyle(context)),
                  ],
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _Awards extends StatelessWidget {
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final itemWidth = constraints.maxWidth > 650
          ? (constraints.maxWidth - 14) / 2
          : constraints.maxWidth;
      return Wrap(
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final award in awards)
            SizedBox(
              width: itemWidth,
              child: _Panel(
                padding: const EdgeInsets.all(18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.diamond_outlined, color: blue),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        award,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _Contact extends StatelessWidget {
  @override
  Widget build(BuildContext context) => _Panel(
    padding: const EdgeInsets.all(20),
    child: Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _LinkButton(
          label: email,
          url: 'mailto:$email',
          icon: Icons.email_outlined,
        ),
        _LinkButton(
          label: '+91 $phone',
          url: 'tel:+91$phone',
          icon: Icons.phone_outlined,
        ),
        _LinkButton(
          label: 'LinkedIn',
          url: linkedin,
          icon: Icons.open_in_new,
        ),
        _LinkButton(label: 'GitHub', url: github, icon: Icons.code),
      ],
    ),
  );
}

class _LinkButton extends StatelessWidget {
  final String label;
  final String url;
  final IconData icon;

  const _LinkButton({
    required this.label,
    required this.url,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
    onPressed: () => open(url),
    icon: Icon(icon, size: 16),
    label: Text(label),
  );
}

class _Bullet extends StatelessWidget {
  final String text;

  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 7),
          child: Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: blue,
              shape: BoxShape.circle,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: _bodyStyle(context))),
      ],
    ),
  );
}

class _Panel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;

  const _Panel({required this.child, this.padding = const EdgeInsets.all(20)});

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: child,
  );
}

TextStyle? _bodyStyle(BuildContext context) =>
    Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.55);
