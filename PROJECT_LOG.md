# JobFusion (Flutter) — Project log

This file tracks implementation progress, architecture decisions, and how to extend the Flutter app. **Update this file whenever you add or change meaningful behavior.**

Ported from the Android JobFusion app (`/Users/bhargavpalla/Downloads/JobFusion`). Reference: `JobFusion/PROJECT_LOG.md`.

---

## Last updated

- **2026-05-16** — Added **`PROJECT_LOG.md`** (this file) to document Flutter work.
- **2026-05-16** — **Splash screen** feature: UI parity with Android, 3s display, Android native launch gradient, app shell placeholder after splash.

---

## Planned features (build order)

| # | Feature | Status |
|---|---------|--------|
| 1 | Splash screen | Done |
| 2 | Login & signup | Not started |
| 3 | About | Not started |
| 4 | Recruiter dashboard | Not started |
| 5 | Job seeker dashboard | Not started |

---

## Tech stack

- Flutter, Dart (SDK `>=2.19.6 <3.0.0` per `pubspec.yaml`)
- Material 3
- Feature-first folder layout under `lib/features/`
- Shared theme tokens under `lib/core/theme/`

---

## App flow (high level)

1. **Splash** — Full-screen gradient; shown **3 seconds** on cold start (`SplashPage`).
2. **Placeholder** — Temporary `MaterialApp` home until auth is implemented (“Next: Login & Sign up”).
3. *(Planned)* **Auth** — Login / signup; session restore by role.
4. *(Planned)* **About** — Static screen from auth footer.
5. *(Planned)* **Job seeker** / **Recruiter** — Role-specific shells and dashboards.

Root: `main.dart` → `JobFusionApp` (`app.dart`) → splash or placeholder.

---

## Features implemented

### Splash

- **`SplashScreen`** — Linear gradient (`#0B2A70` → `#123E96`), safe area padding (24h / 28v).
- **Header** — `JF` logo tile + “JobFusion” title.
- **Content** — Headline + subheading (same copy as Android `SplashScreenDefaults`).
- **Stats row** — `92%` AVG MATCH, `48K+` JOBS INDEXED, `3.2x` FASTER SHORTLISTING.
- **Responsive headline** — `headlineLarge` when width ≥ 360dp, else `headlineMedium`.
- **`SplashPage`** — Wraps UI in `Scaffold`; `Future.delayed` **3s** then `onFinished()`.
- **Session restore** — Not wired yet; will live in `SplashPage` when auth storage exists.
- **Edge-to-edge** — `SystemChrome` transparent status/navigation bars in `main.dart`.
- **Android launch theme** — `launch_background.xml` gradient matches Flutter splash (reduces flash).

---

## Key files (reference)

| Area | Path |
|------|------|
| Entry | `lib/main.dart` |
| App shell | `lib/app.dart` |
| Splash UI | `lib/features/splash/splash_screen.dart` |
| Splash host + timer | `lib/features/splash/splash_page.dart` |
| Splash copy / duration | `lib/features/splash/splash_constants.dart` |
| Shared colors | `lib/core/theme/job_fusion_colors.dart` |
| Android launch gradient | `android/app/src/main/res/drawable/launch_background.xml`, `values/colors.xml` |
| Android reference (Kotlin) | `JobFusion/.../ui/splash/SplashScreen.kt`, `JobFusion/MainActivity.kt` |

---

## Changelog (append new entries here)

### 2026-05-16

- Created **`PROJECT_LOG.md`** for Flutter change tracking.
- **Splash screen:** `SplashScreen`, `SplashPage`, `SplashConstants`, `JobFusionColors`; `JobFusionApp` with 3s splash then placeholder route.
- **Android:** `splash_bg_start` / `splash_bg_end` colors and gradient `launch_background.xml` (v21 + default).
- Replaced default counter `main.dart` demo with JobFusion app entry.

---

## How to update this file

1. Bump **Last updated** date and add bullets for the day.
2. Update **Planned features** status table when a feature ships.
3. Add a **Changelog** section for the day (or new `### YYYY-MM-DD` block).
4. Extend **App flow**, **Features implemented**, and **Key files** when routes or modules change.
