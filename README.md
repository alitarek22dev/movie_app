# Movie App

A Flutter movie discovery app built with feature-first clean architecture and Cubit.

![Movie App screens](screenshots/movie-screens.png)

## What it does

- **Browse** movies by category, with a featured carousel on the home screen
- **Search** any title and open it straight from the results
- **Movie details**: poster, year, rating, runtime, screenshots, overview, cast and genres, plus similar titles
- **Authentication**: email and password, or Google Sign-In, with a forgotten-password flow
- **Profile**: watch list, watch history and editable profile data
- **Onboarding and splash** screens, with an Arabic/English toggle on the auth screens

## Tech stack

| Area | Used |
| --- | --- |
| Language and framework | Dart, Flutter |
| State management | Cubit (`flutter_bloc`) |
| Networking | `http`, JSON models and mappers |
| Backend | Firebase Authentication, Google Sign-In, Cloud Firestore |
| Architecture | Feature-first clean architecture: `data` / `domain` / `presentation` |
| Extras | `flutter_native_splash`, `url_launcher` |

## Project structure

```
lib/
  core/                 # network client, theme, shared widgets, constants, routes
  features/
    authentication/     # login, register, forgot password
    browse/             # category browsing
    home/               # home screen and main layout
    movie_details/      # details screen, cast, similar titles
    onboarding/
    profile/            # watch list, history, edit profile
    search/
    splash/
```

Every feature follows the same three layers, so the UI never talks to the network directly:

- `data` holds the remote data source, the models and the repository implementation
- `domain` holds the entity and the repository contract
- `presentation` holds the Cubit, the state and the screens and widgets

## Getting started

```bash
flutter pub get
flutter run
```

The app talks to a movies REST API and uses Firebase for auth and profile data. `android/app/google-services.json` is included for the app's own Firebase project; to run it against your own project, replace that file with yours and enable Email/Password and Google sign-in providers.

## Status

The app runs end to end and is under active development: more screens and polish are on the way.
