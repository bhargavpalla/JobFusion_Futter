# JobFusion (Flutter) — Project log

This file tracks implementation progress, architecture decisions, and how to extend the Flutter app. **Update this file whenever you add or change meaningful behavior.**

Ported from the Android JobFusion app (`/Users/bhargavpalla/Downloads/JobFusion`). Reference: `JobFusion/PROJECT_LOG.md`.

---

## Last updated

- **2026-05-16** — **Recruiter dashboard:** `RecruiterShell` drawer (Smart ranking, Pipeline stub), `RecruiterDashboardBloc`, JD paste/upload, smart filters, stats, candidate ranking table with expand details, Ranking Intelligence tab; wired after recruiter login.
- **2026-05-16** — **Localization (India):** salary fields use **₹** prefix and `Icons.currency_rupee`; currency enum is **INR only**; dummy jobs and preferences default to **Indian cities** (Bengaluru, Hyderabad, Pune, etc.).
- **2026-05-16** — **Auth state management** migrated from `ChangeNotifier` to **`flutter_bloc`** (`AuthBloc`, `AuthEvent`, `AuthState`).
- **2026-05-16** — Renamed Dart package `bloc` → **`jobfusion`** in `pubspec.yaml` (avoids conflict with the `bloc` pub package).
- **2026-05-16** — Troubleshooting: never use `package:bloc/main.dart` as entry point; run `lib/main.dart` or `package:jobfusion/...`.
- **2026-05-16** — **Login & signup** feature: clean architecture (domain / data / presentation), fake auth, `shared_preferences` session, UI parity with Android auth screens.
- **2026-05-16** — **Splash** session restore: after 3s, routes to auth or role home based on stored token.
- **2026-05-16** — **Job preferences:** `PreferencesBloc`, fake repository, input cards, weight sliders, save flow; wired in job seeker drawer.
- **2026-05-16** — **Dashboard UI fix:** stat cards layout (no overflow), responsive match-engine buttons, AI insights grid stacks on narrow screens.
- **2026-05-16** — **Job seeker dashboard:** `DashboardBloc`, fake repository, 10 dummy jobs, drawer shell, upload/match engine/stats/tabs/feedback UI.
- **2026-05-16** — **About** screen: static UI with feature cards, parity with Android `AboutScreen`.
- **2026-05-16** — Added **`PROJECT_LOG.md`** (this file) to document Flutter work.
- **2026-05-16** — **Splash screen** feature: UI parity with Android, 3s display, Android native launch gradient.

---

## Planned features (build order)

| # | Feature | Status |
|---|---------|--------|
| 1 | Splash screen | Done |
| 2 | Login & signup | Done |
| 3 | About | Done |
| 4 | Recruiter dashboard | Done |
| 5 | Job seeker dashboard | Done |
| 6 | Job preferences | Done |

---

## Tech stack

- Flutter, Dart (SDK `>=2.19.6 <3.0.0` per `pubspec.yaml`)
- Material 3 (light theme for auth and home)
- Feature-first layout: `lib/features/<feature>/{domain,data,presentation}`
- `shared_preferences` for auth session (`access_token`, `session_role`)
- **`flutter_bloc`** + **`equatable`** for auth UI state (`AuthBloc` / `AuthEvent` / `AuthState`)

---

## App flow (high level)

1. **Splash** — Gradient UI for **3 seconds**; reads stored session in parallel.
2. **Session restore** — Job seeker → `JobSeekerShell`; recruiter → `RecruiterShell`; else → **auth**.
3. **Auth** — `Log in` / `Create account` tabs; signup role toggle; salary block hidden for recruiter.
4. **About** — `AboutPage` from login footer; feature cards + **Back to Home** returns to auth.
5. **Job seeker** — `JobSeekerShell` with drawer (Dashboard, Job preferences, Saved jobs stub, Sign out).
6. **Recruiter** — `RecruiterShell` with drawer (Smart ranking, Pipeline stub, Sign out).

Root: `main.dart` → `JobFusionApp` (`app.dart`).

---

## Features implemented

### Splash

- **`SplashScreen`** — Linear gradient (`#0B2A70` → `#123E96`), safe area, header, headline, stats row.
- **`SplashPage`** — 3s minimum display + `AuthDependencies.tokenRepository.getCurrentSession()`.
- **Android launch theme** — Gradient `launch_background.xml` matches Flutter splash.

### Auth (login & signup)

- **Architecture**
  - **Domain:** models, `AuthValidator`, `AuthRepository` / `AuthTokenRepository`, `LoginUseCase`, `SignupUseCase`
  - **Data:** `FakeAuthRepository`, `SharedPrefsAuthTokenRepository`
  - **Presentation:** `AuthBloc`, `AuthEvent`, `AuthState`, `AuthScreen`, `auth_widgets.dart`
  - **DI:** `AuthDependencies` composition root
- **Login** — Email, password, validation, loading state, About card footer.
- **Signup** — Job seeker / recruiter toggle; salary section for job seeker only (range / fixed / negotiable); optional additional details.
- **Fake credentials**
  - Job seeker: `movva@gmail.com` / `Test@123`
  - Recruiter: `bhargav@gmail.com` / `test@123`
- **Session** — Saves `access_token` + role on login/signup; splash restores; sign out clears prefs.

### About

- **`AboutScreen`** — light gray background (`#F3F5FA`), pill label, headline, description, four feature cards (Resume Analysis, Job Recommendations, Recruiter Tools, Ranking Intelligence), **Back to Home** button, footer tagline.
- **`AboutFeatureCard`** — icon tile + title + description (matches Android).
- Opened from auth login **About JobFusion** card; no app bar (full-screen scroll like Android).

### Job seeker dashboard

- **Architecture:** `domain` (models, `DashboardRepository`) → `data` (`FakeDashboardRepository`, dummy data) → `presentation` (`DashboardBloc`, `DashboardScreen`, widgets).
- **`JobSeekerShell`** — drawer navigation; dashboard is default tab.
- **Dashboard:** resume upload card, match engine CTAs, recommendations stats row, tabs (Job Matches / Ranking Comparison / AI Resume Insights).
- **Job matches:** 10 dummy jobs, expand details, star rating 1–5, submit feedback.
- **Ranking tab:** synced dummy ranking list from job matches.
- **AI tab:** static insights grid (missing skills, keywords, strong sections, improvement score).

### Recruiter dashboard

- **Architecture:** `domain` (models, `RecruiterDashboardRepository`) → `data` (`FakeRecruiterDashboardRepository`, dummy data) → `presentation` (`RecruiterDashboardBloc`, screen, widgets).
- **`RecruiterShell`** — drawer: Smart ranking, Pipeline (stub), Sign out.
- **Dashboard:** JD paste + PDF upload (fake), filters (Top K, max salary ₹, min exp, location), stats row, candidate ranking with expand/contact chips, Submit & Re-rank, Ranking Intelligence metrics.
- **Dummy candidates:** 3 ranked profiles (Bengaluru / Hyderabad); filters applied on re-rank.

### Job preferences

- **Architecture:** `PreferencesRepository` → `FakePreferencesRepository`; `PreferencesBloc` + use cases.
- **Fields:** location, desired salary, years of experience (digits-only for numeric fields).
- **Match weights:** sliders for location / salary / experience (0–100%).
- **Save:** loads defaults on open (`Bengaluru, India`, `₹2200000`, `3`, weights 30/40/30); fake save with success message.

---


## Key files (reference)

| Area | Path |
|------|------|
| Entry | `lib/main.dart` |
| App shell / routing | `lib/app.dart` |
| Auth DI | `lib/features/auth/auth_dependencies.dart` |
| Auth UI | `lib/features/auth/presentation/auth_screen.dart`, `auth_page.dart` |
| Auth bloc | `lib/features/auth/presentation/auth_bloc.dart`, `auth_event.dart`, `auth_state.dart` |
| Auth widgets | `lib/features/auth/presentation/widgets/auth_widgets.dart` |
| Auth domain | `lib/features/auth/domain/` |
| Auth data | `lib/features/auth/data/` |
| Auth theme | `lib/core/theme/auth_theme.dart` |
| Splash | `lib/features/splash/` |
| About | `lib/features/about/about_screen.dart`, `about_page.dart`, `about_constants.dart`, `widgets/about_feature_card.dart` |
| About theme | `lib/core/theme/about_theme.dart` |
| Job seeker shell | `lib/features/job_seeker/presentation/job_seeker_shell.dart` |
| Dashboard bloc | `lib/features/job_seeker/presentation/dashboard/` |
| Dashboard theme | `lib/core/theme/dashboard_theme.dart` |
| Job preferences | `lib/features/job_seeker/presentation/preferences/` |
| Preferences theme | `lib/core/theme/preferences_theme.dart` |
| Recruiter shell | `lib/features/recruiter/presentation/recruiter_shell.dart` |
| Recruiter dashboard | `lib/features/recruiter/presentation/dashboard/` |
| Recruiter theme | `lib/core/theme/recruiter_theme.dart` |
| Role placeholder (legacy) | `lib/features/home/role_home_placeholder.dart` |
| Result type | `lib/core/result/operation_result.dart` |
| Architecture overview (slides) | `docs/ARCHITECTURE_OVERVIEW.md` |

---

## Changelog (append new entries here)

### 2026-05-16

- **Recruiter dashboard:** full smart ranking UI with BLoC, fake repo, `RecruiterShell`; replaces recruiter placeholder in `app.dart`.
- **Job preferences:** preferences screen with BLoC, fake repo, drawer navigation.
- **Job seeker dashboard:** full dashboard with BLoC, fake data, drawer shell, wired after job seeker login.
- **About screen:** full static UI ported from Android (`AboutScreen.kt`).
- **Bloc migration:** replaced `AuthController` with `AuthBloc`; UI uses `BlocProvider`, `BlocBuilder`, `BlocListener`.
- **Login & signup:** full auth feature with clean architecture, fake repository, session storage, login/signup UI matching Android (tabs, role toggle, salary block, validation).
- **Splash session restore** wired via `SplashPage` + `SharedPrefsAuthTokenRepository`.
- **About stub** and **role home placeholder** for navigation after auth.
- **Splash screen:** `SplashScreen`, `SplashPage`, `SplashConstants`, `JobFusionColors`; Android launch gradient.
- Created **`PROJECT_LOG.md`**.

---

## How to update this file

1. Bump **Last updated** date and add bullets for the day.
2. Update **Planned features** status table when a feature ships.
3. Add a **Changelog** section for the day (or new `### YYYY-MM-DD` block).
4. Extend **App flow**, **Features implemented**, and **Key files** when routes or modules change.
