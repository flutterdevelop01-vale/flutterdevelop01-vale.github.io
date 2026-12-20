# Twesigye Valentine — Flutter Developer Portfolio

A clean, minimal portfolio website built with **Flutter Web**.

## Features

- Minimal & modern design
- Dark / Light mode toggle
- Smooth animations & scroll transitions
- Animated Lottie startup screen and technology brand icons
- Fully responsive (mobile, tablet, desktop)
- Projects showcase
- Contact section with email & GitHub

## Getting Started

### 1. Create the project (if starting fresh)

```bash
flutter create valentine_portfolio --platforms=web
cd valentine_portfolio
```

### 2. Copy the files

Copy everything from this folder into your project:

- `lib/` → your `lib/`
- `assets/` → your `assets/`
- `pubspec.yaml` → replace yours

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run on web

```bash
flutter run -d chrome
```

### 5. Build for production

```bash
flutter build web
```

The output will be in `build/web/`. You can deploy it to:

- Firebase Hosting
- Vercel
- Netlify
- GitHub Pages

## Customize

- **Twitter link**: Uncomment the Twitter button in `lib/screens/contact_section.dart` and add your handle
- **Projects**: Edit `lib/models/project.dart`
- **Bio**: Edit `lib/screens/about_section.dart` and `lib/screens/home_section.dart`
- **Colors**: Edit `lib/theme/app_theme.dart`

## Contact

- Email: twesigyepastor7@gmail.com
- GitHub: https://github.com/twesigyepastor6-val/Flutter-applications-
