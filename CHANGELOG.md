# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [89599c2] - 2026-12-31 12:07:02 IST

- **Progression**: `41a5b13` --> `6b71bd3` --> `89599c2`
- **Old Commit Hash**: `41a5b13` (changelog commit: `6b71bd3`)
- **New Commit Hash**: `89599c2`
- **Timestamp (IST)**: `2026-12-31 12:07:02 IST`
- **Commit Message**: `feat(categories): organize Indian civic topics into ten offline categories`

### Progression Summary
Step 9 prompt: phase 9 - civic categories: organize indian civic topics into ten categories.
Added CivicCategory model and CivicCategoryService containing 10 Indian civic categories with offline search.
Added CivicCategoryCard and updated CivicGuideScreen with search filtering and key-topic preview sheets.
Updated widget_test.dart, README.md, and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [41a5b13] - 2026-12-31 12:04:25 IST

- **Progression**: `9fe270b` --> `8d94a6e` --> `41a5b13`
- **Old Commit Hash**: `9fe270b` (changelog commit: `8d94a6e`)
- **New Commit Hash**: `41a5b13`
- **Timestamp (IST)**: `2026-12-31 12:04:25 IST`
- **Commit Message**: `feat(home): add welcome banner, daily challenge, and recent quiz scores`

### Progression Summary
Step 8 prompt: phase 8 - home dashboard: display a welcome banner, daily challenge and recent quiz scores.
Added QuizAttempt and DailyChallenge models exported from lib/models/.
Created DailyChallengeCard and dark-mode-aware RecentScoreTile widgets in lib/widgets/.
Updated HomeScreen, app.dart callbacks, widget_test.dart, README.md, and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [9fe270b] - 2026-12-31 12:00:31 IST

- **Progression**: `40a786b` --> `68c9c12` --> `9fe270b`
- **Old Commit Hash**: `40a786b` (changelog commit: `68c9c12`)
- **New Commit Hash**: `9fe270b`
- **Timestamp (IST)**: `2026-12-31 12:00:31 IST`
- **Commit Message**: `feat(nav): add five-tab navigation for Home, Civic Guide, Quiz, Progress, and Profile`

### Progression Summary
Step 7 prompt: phase 7 - navigation: add five tabs for home, civic guide, quiz, progress and profile.
Added CivicGuideScreen with starter civic reference topics and ProfileScreen with account/session controls.
Updated app.dart NavigationBar to five visible tabs: Home, Civic Guide, Quiz, Progress, and Profile.
Updated HomeScreen quick actions, widget tests, README files, and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [40a786b] - 2026-12-31 11:58:02 IST

- **Progression**: `71854ce` --> `155ea77` --> `40a786b`
- **Old Commit Hash**: `71854ce` (changelog commit: `155ea77`)
- **New Commit Hash**: `40a786b`
- **Timestamp (IST)**: `2026-12-31 11:58:02 IST`
- **Commit Message**: `feat(auth): add offline local accounts, salted hashing, and guest login`

### Progression Summary
Step 6 prompt: phase 6 - login and registration: add local accounts and a guest login option.
Added UserAccount model, pure-Dart salted SHA-256 helper, and SharedPreferences-backed AuthService.
Built AuthScreen with Login/Register switch, validation, inline errors, and Continue as Guest button.
Wired session state into app.dart, HomeScreen, and AboutScreen (with Sign Out), updated tests and docs.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [71854ce] - 2026-12-31 11:54:38 IST

- **Progression**: `897dad3` --> `5e67954` --> `71854ce`
- **Old Commit Hash**: `897dad3` (changelog commit: `5e67954`)
- **New Commit Hash**: `71854ce`
- **Timestamp (IST)**: `2026-12-31 11:54:38 IST`
- **Commit Message**: `feat(onboarding): add 3-page swipeable onboarding with offline persistence`

### Progression Summary
Step 5 prompt: phase 5 - onboarding: introduce civic guides, quizzes and progress tracking through three swipeable screens.
Added OnboardingItem model and PreferencesService using SharedPreferences to persist completion offline.
Created 3-page swipeable OnboardingScreen with animated indicators, Skip, Next, and Get Started actions.
Wired splash-to-onboarding-to-shell flow in app.dart, added widget tests, and updated README.md and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [897dad3] - 2026-12-31 11:50:01 IST

- **Progression**: `1383243` --> `323719f` --> `897dad3`
- **Old Commit Hash**: `1383243` (changelog commit: `323719f`)
- **New Commit Hash**: `897dad3`
- **Timestamp (IST)**: `2026-12-31 11:50:01 IST`
- **Commit Message**: `feat(splash): add animated CivQuiz logo splash screen`

### Progression Summary
Step 4 prompt: phase 4 - splash screen: display the civiquiz logo with a short animation.
Added custom-painted CivQuizLogo widget using the navy blue, white, saffron, and green palette.
Created animated SplashScreen with fade/scale transitions, tap-to-skip, and automatic transition into the main shell.
Wired SplashScreen into app.dart, added widget tests, and updated README.md and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [1383243] - 2026-12-31 11:44:50 IST

- **Progression**: `20a6994` --> `a6cacd6` --> `1383243`
- **Old Commit Hash**: `20a6994` (changelog commit: `a6cacd6`)
- **New Commit Hash**: `1383243`
- **Timestamp (IST)**: `2026-12-31 11:44:50 IST`
- **Commit Message**: `feat(theme): apply navy blue, white, saffron, and green Material 3 theme`

### Progression Summary
Step 3 prompt: phase 3 - app design: use a consistent navy blue, white, saffron and green theme.
Added AppColors palette constants and rebuilt AppTheme light/dark Material 3 schemes with navy blue, white, saffron, and green.
Added TricolorAccentBar and updated OfflineBadge, app shell, HomeScreen, AboutScreen, and web manifest colors.
Updated README.md and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [20a6994] - 2026-12-31 11:42:00 IST

- **Progression**: `c192f65` --> `20a6994`
- **Old Commit Hash**: `c192f65`
- **New Commit Hash**: `20a6994`
- **Timestamp (IST)**: `2026-12-31 11:42:00 IST`
- **Commit Message**: `chore(structure): organize lib into screens, models, widgets, services, and database`

### Progression Summary
Step 2 prompt: phase 2 - folder structure: organize the project into screens, models, widgets, services and database folders.
Added lib/database/ with local_database.dart and barrel exports across screens/, models/, widgets/, services/, and database/.
Added reusable OfflineBadge widget and QuizService stub, and updated app.dart and home_screen.dart to use barrel imports.
Updated Source-Code/README.md, README.md, and PROMPTS.md.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [af8884e] - 2026-12-31 11:36:59 IST

- **Progression**: `9942621` --> `af8884e`
- **Old Commit Hash**: `9942621`
- **New Commit Hash**: `af8884e`
- **Timestamp (IST)**: `2026-12-31 11:36:59 IST`
- **Commit Message**: `feat(setup): initialize CivQuiz offline Flutter Android project`

### Progression Summary
Step 1 prompt: project setup - create CivQuiz as an offline Android app using Flutter and Dart.
Configured pubspec.yaml, Android Gradle/Manifest, MainActivity, and web metadata for CivQuiz (com.example.civquiz).
Replaced the rainwater template screens with the CivQuiz Material 3 shell (Home, Quizzes, Progress, About) and widget test.
Added PROMPTS.md and updated README files to track the 25-step offline app progression.

### Keylogger Report
A log file exists in setup/keylogger/Windows/logs/ (2026-12-31__11-29-00.log).
Its contents were not read and it was intentionally left untracked and excluded from commits.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
