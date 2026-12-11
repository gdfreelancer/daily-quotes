# Phase 8 – QA and release readiness

## Automated checks

Run the same checks as the manual-only Android workflow:

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
flutter build apk --release
```

The workflow is `.github/workflows/android-release.yml`. It runs only through `workflow_dispatch` and uploads `app-release.apk` as a workflow artifact.

Current automated test coverage:
- XP level boundaries and XP remaining within a level.
- Quest model serialization, including active and missed statuses.
- Local date key formatting, legacy date normalization and calendar-day arithmetic.

## Physical-device QA checklist

These checks require an Android device. Mark each item only after verifying it on a device.

### Offline and data migration
- [ ] Install a fresh build, enable airplane mode, and complete onboarding.
- [ ] In airplane mode, create, edit, complete, restore and delete quests.
- [ ] In airplane mode, create habits, record check-ins and claim an eligible challenge.
- [ ] Open rewards, calendar, analytics, profile and settings while offline.
- [ ] Upgrade an installation containing Phase 1–7 data; confirm the one-time SharedPreferences-to-SQLite migration retains quests, history, habits, XP, streaks and achievements.
- [ ] Force-close and relaunch; confirm all locally stored data remains available.

### Notifications
- [ ] Enable notifications and grant the Android notification permission.
- [ ] Create a future quest reminder and verify it appears at the selected local device time.
- [ ] Set a habit reminder time and verify its daily notification repeats at the selected local time.
- [ ] Edit a reminder; verify the old schedule is replaced.
- [ ] Complete, miss or delete a quest; verify its pending reminder is cancelled.
- [ ] Disable notifications; verify all pending quest reminders are cancelled.
- [ ] Force-stop/relaunch and reboot the device; verify pending reminders are restored.
- [ ] Deny notification permission; verify the app remains usable and displays a clear explanation.
- [ ] Change device timezone and verify future reminders follow the device's local timezone.

### Recurrence, streaks and reward integrity
- [ ] Complete daily, weekday, weekly, monthly and custom-interval quests; verify the next local calendar occurrence.
- [ ] Verify a past-due quest becomes missed and is never auto-completed.
- [ ] Complete a quest twice quickly; verify only one XP reward is recorded.
- [ ] Undo a completion and complete it again; verify the XP adjustment and new completion reward are each recorded once.
- [ ] Claim a challenge twice; verify the reward is granted once per challenge period.
- [ ] Trigger an achievement more than once; verify its XP reward is granted once.
- [ ] Verify streaks use recorded local completion dates across month/year boundaries.

### Backup and restore
- [ ] Save a JSON backup file to a user-selected device location.
- [ ] Import the saved file and confirm preferences, quests, habits, XP history and achievements are restored.
- [ ] Import a version 1 backup created before Phase 8 and confirm legacy data is migrated into SQLite.
- [ ] Verify an invalid or malformed JSON file is rejected without replacing valid app data.

### Performance and navigation
- [ ] Test with a large local history (at least 500 quest completions and 1,000 XP entries).
- [ ] Verify dashboard, quest list, habit history and analytics remain responsive.
- [ ] Check all settings, profile, quest, habit, rewards and analytics navigation paths.
- [ ] Check small Android screens, keyboard insets and long quest titles.
- [ ] Confirm the app does not require network access for core features.

## Verification status

- Source-level delimiter and relative-import checks were performed during implementation.
- Flutter analysis, automated tests and release APK build have **not** been run in the implementation environment because the Flutter SDK is unavailable there.
- The GitHub Actions workflow is configured for manual execution. Its first successful run and the physical-device checklist above are still pending.
