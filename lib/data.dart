const name = 'Damini Bharat Jadhav';
const role = 'Java Developer | Flutter Developer';
const summary =
    'Software Developer with 7 years of total experience in Android, Flutter '
    'development and Java backend development. Experienced in developing '
    'scalable, secure and high-performance mobile applications, REST APIs and '
    'performance-focused solutions. Strong problem-solving skills, a quick '
    'learner, and passionate about building high-quality software. Seeking a '
    'challenging Java Developer and Flutter Developer role where I can '
    'contribute effectively while continuing to grow professionally.';

const email = 'daminijadhav1213@gmail.com';
const phone = '9657431432';
const location = 'Pune, India';
const github = 'https://github.com/DaminiJadhav';
const linkedin = 'https://linkedin.com/in/damini-jadhav-106a14326';

const skills = [
  'Flutter',
  'FlutterFlow',
  'Java',
  'Spring Boot',
  'Android Kotlin',
  'Dart',
  'HTML',
  'CSS',
  'MySQL',
  'PostgreSQL',
  'Firebase',
  'Postman',
  'Google Maps',
  'Unit Testing',
  'REST APIs',
  'GitHub',
  'Jira',
  'Kafka',
  'Docker',
  'Play Store',
  'TestFlight',
  'CI/CD Pipeline',
];

class PortfolioProject {
  final String name;
  final String description;
  final List<String> highlights;
  final Map<String, String> links;

  const PortfolioProject({
    required this.name,
    required this.description,
    this.highlights = const [],
    this.links = const {},
  });
}

class PortfolioExperience {
  final String role;
  final String company;
  final String period;
  final String location;
  final List<PortfolioProject> projects;
  final List<String> highlights;

  const PortfolioExperience({
    required this.role,
    required this.company,
    required this.period,
    required this.location,
    this.projects = const [],
    this.highlights = const [],
  });
}

const experiences = [
  PortfolioExperience(
    role: 'Flutter Developer & Java Developer',
    company: 'Apptware Solution Pvt Ltd',
    period: 'Oct 2022 – Oct 2026',
    location: 'Pune, India',
    projects: [
      PortfolioProject(
        name: 'FifthLab – Finedge',
        description:
            'A microservices-based banking application providing end-to-end '
            'financial services through independent Admin, Customer, Loan, '
            'Banking, Deposit, Authentication, API Gateway, Subscription, '
            'Placement and Common modules.',
        highlights: [
          'Worked as a Junior Backend Engineer on the Finedge project.',
          'Designed and developed RESTful APIs for Deposit, Customer Service, '
              'Audit Service Report and other core modules using Java 21 and '
              'Spring Boot.',
          'Integrated relational databases through Spring Data JPA, writing '
              'optimized queries and managing transactional workflows.',
          'Collaborated with senior engineers and QA to deliver features on '
              'schedule while maintaining performance and code quality.',
          'Implemented Kafka processing for authorization approval requests.',
          'Developed schedulers for deposit maturity, liquidation and lien '
              'processing.',
        ],
        links: {
          'Deposit service code': '$github/deposit-service',
          'Customer service code': '$github/customer-service',
          'Common service code': '$github/finedge-common',
        },
      ),
      PortfolioProject(
        name: 'Zvolv Mobile App',
        description:
            'A platform that helps businesses automate their processes quickly '
            'and easily.',
        highlights: [
          'Resolved UI/UX issues and critical bugs to ensure a smooth user '
              'experience.',
          'Implemented missing mobile application functionality by referencing '
              'the web platform and integrating it module by module.',
          'Collaborated with backend and QA teams to identify and fix UI and '
              'functional discrepancies.',
        ],
      ),
      PortfolioProject(
        name: 'Aditya Birla Capital – UPI App',
        description:
            'A robust, secure UPI app within a super app for managing bank '
            'accounts and transactions.',
        highlights: [
          'Supports payments through UPI ID, mobile number, debit or credit '
              'card, SMS and QR code.',
          'Customized and integrated libraries and SDKs.',
        ],
        links: {
          'Google Play':
              'https://play.google.com/store/apps/details'
              '?id=com.adityabirlacapitaldigital.OneApp&hl=en',
          'Source code': '$github/abc_upi_latest',
        },
      ),
      PortfolioProject(
        name: 'PCLive24/7',
        description:
            'Personal Collection 24/7 is a live-stream shopping platform and '
            'marketplace for verified card products.',
        highlights: [
          'Developed the base code and project architecture using the Provider '
              'framework.',
          'Built a user-friendly platform for buying and selling verified '
              'products.',
        ],
        links: {
          'Google Play':
              'https://play.google.com/store/apps/details'
              '?id=com.pclive247.app&pli=1',
          'App Store': 'https://apps.apple.com/us/app/pclive247/id6448715934',
        },
      ),
    ],
  ),
  PortfolioExperience(
    role: 'Flutter Developer',
    company: 'Technohertz Technology Pvt Ltd',
    period: 'Oct 2021 – Oct 2022',
    location: 'Pune, India',
    projects: [
      PortfolioProject(
        name: 'Womenlly',
        description:
            'A beauty and lifestyle platform and community for women. Users '
            'can discover new beauty products and trends and create audio or '
            'video live-streaming events.',
      ),
    ],
  ),
  PortfolioExperience(
    role: 'Flutter Developer',
    company: 'Linechart Solutions Private Limited',
    period: 'Mar 2021 – Sep 2021',
    location: 'Pune, India',
    projects: [
      PortfolioProject(
        name: 'GetSetWash',
        description:
            'A nationwide doorstep car-cleaning platform that lets users '
            'choose a wash now or schedule one for later.',
      ),
    ],
  ),
  PortfolioExperience(
    role: 'Mobile Application Developer',
    company: 'Sdaemon Infotech Pvt Ltd',
    period: 'Sep 2019 – Mar 2021',
    location: 'Pune, India',
    projects: [
      PortfolioProject(
        name: 'Mechon',
        description:
            'A garage-finder app that shows nearby garages using Google Maps. '
            'Users can track garage locations in Google Maps, with both user '
            'and garage flows.',
      ),
      PortfolioProject(
        name: 'CRM Flutter Application',
        description:
            'An e-commerce app for shopping for laptops, clothes, headphones, '
            'TVs, mobile phones and more. Users can save favorites to a '
            'wishlist, add items to a cart, and complete payment, shipping and '
            'order management flows.',
      ),
      PortfolioProject(
        name: 'Oak Studio Android Application',
        description:
            'A subscription-based streaming app for movies, web series, TV '
            'shows and dramas, with downloads for offline viewing.',
      ),
    ],
  ),
  PortfolioExperience(
    role: 'Android Developer Intern',
    company: 'Syntagi Healthcare Pvt Ltd',
    period: 'Dec 2018 – Jun 2019',
    location: 'Pune, India',
    highlights: [
      'Developed a watch application to display and manage patient and doctor '
          'data, with a built-in medicine reminder to alert patients to take '
          'medication on time.',
    ],
  ),
];

class PortfolioEducation {
  final String qualification;
  final String institution;
  final String period;
  final String gpa;

  const PortfolioEducation({
    required this.qualification,
    required this.institution,
    required this.period,
    required this.gpa,
  });
}

const education = [
  PortfolioEducation(
    qualification: 'M.Sc. Computer Science',
    institution: 'Savitribai Phule Pune University',
    period: '2017 – 2019',
    gpa: '9.6 / 10.0',
  ),
  PortfolioEducation(
    qualification: 'B.Sc. Computer Science',
    institution: 'Savitribai Phule Pune University',
    period: '2014 – 2017',
    gpa: '7.08 / 10.0',
  ),
];

class PortfolioCredential {
  final String title;
  final String detail;

  const PortfolioCredential(this.title, this.detail);
}

const certifications = [
  PortfolioCredential('Web Designing Course', 'Government of India'),
  PortfolioCredential(
    'Quick Heal Competition Participant',
    'Cyber Security Awareness',
  ),
];

const awards = [
  'RDX Programming Event',
  'Gold medal for academic excellence in M.Sc. Computer Science final year',
];
