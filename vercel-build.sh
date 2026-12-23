#!/bin/bash
set -e

# Install Flutter SDK
git clone https://github.com/flutter/flutter.git \
  --depth 1 -b stable "$HOME/flutter"

# Add Flutter to PATH
export PATH="$HOME/flutter/bin:$PATH"

# Enable web
flutter config --enable-web

# Get dependencies
flutter pub get

# Build Flutter web
flutter build web --release