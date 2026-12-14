# Habit Streak

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Habit Streak app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Habit Streak</strong> — CRUD habits, daily check-ins, streak logic, and SQLite persistence.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Habit Streak logo" width="420" />
</p>

---

## Overview

**Habit Streak** is an Android practice app made with **Flutter & Dart**. Add daily habits, check them off, edit or archive them, and keep consecutive-day streaks in a local **SQLite** database.

| Feature | Details |
|---|---|
| CRUD | Create · read · update · delete habits |
| Streaks | Consecutive-day logic from check-in dates |
| Database | `sqflite` habit store |
| Settings | Category, sort, archive visibility, delete confirm |
| Pages | Habits · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

### Main screens

| Habits branding | App icon |
|:---:|:---:|
| <img src="docs/screenshots/logo.png" alt="Habit Streak logo" width="260" /> | <img src="docs/screenshots/app_icon.png" alt="App icon" width="160" /> |

| Concept art | Splash art |
|:---:|:---:|
| <img src="docs/screenshots/habit_streak_logo.jpg" alt="Logo concept" width="260" /> | <img src="docs/screenshots/habit_streak_splash.jpg" alt="Splash concept" width="180" /> |

---

## Features

### Habits (CRUD)
- Add a habit with a text field
- Check / uncheck today
- Edit name and category
- Archive / unarchive
- Delete (confirm dialog or swipe)
- Empty, loading, and summary states

### Streaks
- Current streak from consecutive completed dates
- Today summary: done / active / best streak
- Total completions per habit

### Settings
- Default category (General, Health, Learning, Work, Mindfulness)
- Show archived habits
- Sort by streak
- Confirm before delete
- Clear entire SQLite database

### Info pages
- **How to use** — step-by-step guide
- **Benefits** — why this practice app helps
- **About** — app info + developer contact

---

## Tech stack

- Flutter / Dart
- Material 3 UI
- `sqflite` + `path` + `path_provider`
- `shared_preferences`
- `url_launcher`
- `flutter_launcher_icons`
- `flutter_native_splash`

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/habit.dart
  database/habit_database.dart
  services/settings_service.dart
  screens/
    habits_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    app_drawer.dart
    brand_logo.dart
assets/branding/
  app_icon.png
  logo.png
  splash.png
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)

---

## Getting started

### 1. Open the project

```bash
cd habit_streak
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

Build an APK and install with `adb` (works well on Oppo / USB):

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

This project is configured for modern Flutter Android tooling:

- Gradle **9.5.0**
- Android Gradle Plugin **9.3.1**
- `android.builtInKotlin=false`
- `android.newDsl=false`

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Add a habit (e.g. “Read 20 pages”).
2. Check it off when done today.
3. Use ⋮ to edit, archive, or delete.
4. Open **Settings** to sort by streak or show archived habits.
5. Read **How to use**, **Benefits**, and **About** from the menu.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
