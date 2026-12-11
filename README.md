# Daily Quests

An offline-first Flutter app that turns everyday goals into motivating quests.

## Phase 1 – Foundation and onboarding
- Animated splash and welcome experience, product onboarding, profile/avatar, goal and interest selection, daily target and optional notification permission.
- Onboarding preferences stored locally using SharedPreferences.

## Phase 2 – Home dashboard
- Player greeting, avatar, current level and XP progress.
- Daily progress summary and quest completion counts.
- Daily quest list with completion toggles and quick-add quest.
- Daily challenge preview, streak details and recent-win summary.
- Separate detail screens for level, progress, quest preview, challenge, streak and daily summary.
- Daily quests, completion state and XP stored locally on the device.

## Offline-first
No backend, API, Firebase, account or runtime network dependency is required. Dashboard data uses SharedPreferences.

## Run locally
    flutter pub get
    flutter run

## Project structure
- lib/core: shared theme, local storage and reusable widgets.
- lib/features/onboarding: onboarding flow and individual screens.
- lib/features/dashboard: dashboard models, local services, widgets and individual screens.
- lib/app.dart: application entry and route helpers.
- lib/main.dart: Flutter application bootstrap.

Quest templates currently use local sample data; quest management, habits, full rewards, calendar, analytics and advanced profile features are planned for later phases.
