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

## Phase 3 – Quest management system
- All, Today, Upcoming, Completed and Missed quest views.
- Create, edit, view and delete quests with title, description, category, difficulty, XP reward, start/due dates, reminder preference/time, repeat schedule, icon, colour and notes.
- Quest completion confirmation and celebration, XP rewards and completion history.
- Daily, weekdays, weekly, monthly and custom-interval recurring quests advance to their next occurrence after completion.
- Existing Phase 2 daily quests are migrated into the quest manager on first open.
- Quest and completion history are stored locally using SharedPreferences.

## Offline-first
No backend, API, Firebase, account or runtime network dependency is required. Onboarding, dashboard and quest data use SharedPreferences. Reminder preferences are saved locally; actual notification scheduling is not yet implemented.

## Run locally
    flutter pub get
    flutter run

## Project structure
- lib/core: shared theme, local storage and reusable widgets.
- lib/features/onboarding: onboarding flow and individual screens.
- lib/features/dashboard: dashboard models, local services, widgets and individual screens.
- lib/features/quests: quest model, local storage, management, form, details, category/difficulty selectors, completion and history screens.
- lib/app.dart: application entry and route helpers.
- lib/main.dart: Flutter application bootstrap.

Habits, expanded challenges and rewards, calendar, analytics and advanced profile features are planned for later phases.
