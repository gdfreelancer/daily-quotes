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

## Phase 4 – Habit and daily challenge system
- Separate habit tracking with seeded examples for hydration, reading, movement and mindfulness.
- Create, edit, view and delete habits with category, weekly target, icon, notes and preferred reminder time.
- Daily habit check-ins saved locally, with completed-day calendar, current/best streaks and 30-day completion statistics.
- Daily and weekly challenges with live progress, one-time reward claiming per challenge period and XP rewards added to the existing player XP balance.
- Convert an individual habit into a recurring daily quest when desired.
- Habit data, check-in history and challenge rewards are stored locally using SharedPreferences.

## Phase 5 – XP, levels, rewards and achievements
- Unified local XP ledger for quest completions, challenge rewards and achievement rewards.
- Difficulty-based quest XP defaults: Easy 10, Medium 25, Hard 50 and Epic 100; custom quest XP remains configurable from 1 to 1,000.
- Player levels use 100 XP per level, with rank milestones: Beginner (1), Explorer (5), Adventurer (10), Champion (20), Master (30), Legend (50) and Grandmaster (100).
- Level progress, level details and level-up celebration.
- Seven locally evaluated achievements: First Step, Early Bird, Consistent, Dedicated, Quest Master, Perfect Week and Legend.
- Rewards dashboard, XP history, achievement details, unlocked/locked achievements, badge collection and reward history.
- All XP, unlocks and reward history are stored locally with SharedPreferences.

## Phase 6 – Calendar, statistics and analytics
- Calendar dashboard with month navigation, activity indicators, selected-day totals and daily history drill-down.
- Daily history for quest completions, habit check-ins and XP recorded on a selected date.
- Weekly, monthly and year-to-date overview screens.
- Progress analytics with daily averages, productive weekday patterns and longest streak.
- Quest statistics for currently tracked, completed and missed quests.
- Habit analytics with per-habit check-ins, 30-day consistency and weekly targets.
- Streak history based on recorded activity days.
- XP analytics with daily XP trends and recent reward ledger entries.
- Category analytics showing completed quests by category.
- All reports are calculated on-device from quest history, habit check-ins and XP history; no analytics service or network connection is used.

## Phase 7 – Player profile, customization and settings
- Player profile, editable player name and avatar selection.
- Player statistics for level, XP, completed quests, habits and unlocked achievements.
- Light accent theme selection and quest card spacing preferences.
- Custom quest categories, default reminder preference and reminder advance-notice preference.
- Daily quest target, default custom quest XP and personal streak milestone settings.
- Notification preference management; scheduled local quest and habit reminders are implemented in Phase 8.
- General settings and saved language preference (English, Hindi or Gujarati); full interface translation is not yet included.
- Local JSON data export by copy-to-clipboard and JSON import/restore.
- About, privacy, feedback-copy and rate-app information screens.
- Settings are stored locally using SharedPreferences. No backend, account, cloud sync or additional packages.

## Phase 8 – Offline functionality, testing and optimization
- Added a versioned SQLite database for local quest, habit, XP, completion and streak data, with automatic one-time migration from existing SharedPreferences records.
- Added unique XP event IDs and transactional reward recording to prevent duplicate quest, challenge and achievement rewards.
- Added local calendar-date helpers for recurrence and daily date keys.
- Added scheduled local quest and daily habit reminders, Android notification permission requests, reminder reconciliation at app startup and cancellation when quests are completed, missed or deleted.
- Added JSON backup/restore for both SharedPreferences settings and SQLite-backed app data, with native file save/pick support and clipboard fallback; version 1 backups remain importable.
- Added a device QA checklist for airplane mode, upgrade migration, notification lifecycle, backup/restore, duplicate rewards and performance checks.
- Physical-device QA and the first successful release workflow run remain to be completed.
- Added a manual-only Android release workflow for dependency installation, analysis, release APK build and artifact upload.
- The repository `test/` directory has been removed as requested; the release workflow therefore does not run an automated test suite.
- Core functionality remains available without an internet connection.

## Offline-first
No backend, API, Firebase, account or runtime network dependency is required. Profile and app preferences remain in SharedPreferences; quest, habit, XP and history records are migrated to and stored in SQLite. Local reminders use the device notification scheduler.

## Run locally
    flutter pub get
    flutter run

## Project structure
- lib/core: shared theme, local storage and reusable widgets.
- lib/features/onboarding: onboarding flow and individual screens.
- lib/features/dashboard: dashboard models, local services, widgets and individual screens.
- lib/features/quests: quest model, local storage, management, form, details, category/difficulty selectors, completion and history screens.
- lib/features/habits: habit and challenge models, local storage, dashboard, forms, details, calendar, streaks, statistics and challenge flows.
- lib/features/rewards: XP ledger, level progression, achievement evaluation, badge collection and reward history.
- lib/features/analytics: local analytics aggregation, calendar, history, trend reports and reusable analytics widgets.
- lib/features/settings: player profile, app preferences, local data backup/restore and information screens.
- lib/app.dart: application entry and route helpers.
- lib/main.dart: Flutter application bootstrap.

Advanced profile features are planned for later phases.
