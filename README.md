# My Diary

A Flutter app for planning your daily tasks and tracking your progress.

> **This is an educational project.** It was built to learn Flutter at a beginner level and is not a production-ready product. Its goal is to show MVVM, Clean Architecture, routing and localization in practice on a small app.

## Screens

<p align="center">
  <img src="docs/design/02-anasayfa/05-ana-sayfa-tumu.png" width="22%" alt="Home screen design">
  <img src="docs/design/03-takvim-ve-istatistik/13-takvim-ve-gecmis.png" width="22%" alt="Calendar screen design">
  <img src="docs/design/03-takvim-ve-istatistik/15-istatistikler.png" width="22%" alt="Statistics screen design">
  <img src="docs/design/04-profil-ve-ayarlar/16-profil-ve-ayarlar.png" width="22%" alt="Profile screen design">
</p>

<p align="center"><em>Home · Calendar · Statistics · Profile</em></p>

These images are the UI designs. All screens and the app flow: [docs/design](docs/design/README.md) (in Turkish)

## Features

- Email sign-in, sign-up and password reset screens
- Add, edit, complete and delete tasks
- Category filter and daily progress
- Monthly calendar with tasks from past days
- Weekly chart and category breakdown
- Light and dark themes
- Turkish, English, Spanish and German

## Tech stack

| Technology | Purpose |
| --- | --- |
| Flutter 3.50, Dart 3.14 | App |
| [material_ui](https://pub.dev/packages/material_ui) | Material Design widgets |
| [go_router](https://pub.dev/packages/go_router) | Routing |
| `flutter_localizations`, [intl](https://pub.dev/packages/intl) | Localization, date and time formats |
| `ChangeNotifier`, `ListenableBuilder` | State management (built into Flutter, no extra package) |
| `flutter_test`, `flutter_lints` | Testing and static analysis |

## Code architecture

The codebase follows **Clean Architecture**, with **MVVM** in the presentation layer.

```
View → ViewModel → UseCase → Repository (interface) ← RepositoryImpl → DataSource
└ presentation ┘   └─────────── domain ───────────┘   └────────── data ─────────┘
```

| Layer | Responsibility |
| --- | --- |
| **presentation** | The View draws the screen and forwards user actions to the ViewModel. The ViewModel holds the screen state. |
| **domain** | Business rules: entities, use cases and repository interfaces. Does not depend on Flutter. |
| **data** | Reads and writes data: models, data sources and repository implementations. |

Key rules:

- Dependencies point to the domain layer: `presentation → domain ← data`.
- Errors are carried by `Result`: an operation returns either `Success` or `Failure`.
- Classes receive what they need through their constructor. Everything is wired together in [dependencies.dart](lib/app/dependencies.dart).

## Folder structure

Folders are organized by feature (feature-first). Each feature contains its own layers.

```
lib/
├── main.dart              # Entry point
├── app/                   # App, theme, router and dependencies
│   └── demo/              # Sample data from the designs
├── core/                  # Shared utilities
│   └── widgets/           # Shared widgets
├── l10n/                  # Translations (.arb)
└── features/
    ├── auth/              # Sign-in, sign-up, password reset
    ├── tasks/             # Home, Calendar, task form and details
    ├── statistics/        # Statistics
    └── settings/          # Profile, theme and language settings

features/<feature>/
├── domain/                # entities, repositories, use_cases
├── data/                  # models, data_sources, repositories
└── presentation/          # view_models, views, widgets
```

`statistics` has no `data` folder because it uses the task data. Tests are grouped by the same features under `test/`.

## Routing

Navigation between screens uses `go_router`. Paths are in [routes.dart](lib/core/routes.dart) and route definitions are in [router.dart](lib/app/router.dart).

| Path | Screen |
| --- | --- |
| `/login` | Sign in |
| `/login/register` | Sign up |
| `/login/forgot-password` | Password reset |
| `/home` | Home |
| `/home/tasks/new` | Add task |
| `/home/tasks/:id/edit` | Edit task |
| `/calendar` | Calendar |
| `/statistics` | Statistics |
| `/profile` | Profile |

- Signed-out users are sent to the sign-in screen with `redirect`.
- The bottom navigation tabs are built with `StatefulShellRoute`.

## Localization

Texts are stored in `lib/l10n/app_<language>.arb`. Add each new text to all four files, then run:

```bash
flutter gen-l10n
```

The app opens in the device language and falls back to Turkish if that language is not supported. The language can be changed on the Profile screen.

## Getting started

Requires Flutter 3.50 or later.

```bash
git clone https://github.com/talhakabasakal/my-diary.git
cd my-diary
flutter pub get
flutter run
```

In development mode, the app opens with sample data and a prefilled sign-in form, so you only need to tap **Sign In**. To start with an empty app:

```bash
flutter run --dart-define=DEMO_DATA=false
```

Sample data is turned off in release builds.

## Testing and analysis

```bash
dart format lib test
flutter analyze
flutter test
```

## Project status

- Accounts, tasks and settings are currently kept in memory and are lost when the app closes.
- Password reset emails are not sent. "Remember me" and the notification settings have no effect yet.
- While sample data is on, most values on the Statistics screen are fixed.
- Supabase is planned as the backend in a later step.
