# Daily Quests

An offline-first Flutter app that turns everyday goals into motivating quests.

## Phase 1 – Foundation and onboarding

Implemented:
- Animated splash screen and welcome experience.
- Three-page product onboarding.
- Player name and avatar setup.
- Personal goal and interest selection.
- Daily quest target selection.
- Optional OS notification permission request.
- Local persistence of onboarding preferences.
- Setup completion and first-launch ready screen.

## Offline-first

Onboarding preferences are stored on the device using SharedPreferences. No backend, API, Firebase or account is required.

## Run locally

    flutter pub get
    flutter run

## Project structure

- lib/core: shared theme, local storage and reusable widgets.
- lib/features/onboarding: onboarding flow and individual screens.
- lib/app.dart: application entry and route helpers.
- lib/main.dart: Flutter application bootstrap.

The home dashboard, quest management, habits, XP and rewards, calendar, analytics, profile customization and full offline data layer are planned for subsequent phases.
