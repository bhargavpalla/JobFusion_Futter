# JobFusion — Architecture Overview

Use this as slide content (same format as **Core Modules** reference).

---

## Core Modules (Platform)

- **Frontend:** React
- **Backend:** Python (FastAPI)
- **Ranking Module:** TF-IDF, Heuristics, Feedback
- **Evaluation:** NDCG, Spearman, Reordered %
- **Documents:** PyMuPDF for PDFs
- **Cover Letter:** FAISS, TF-IDF, Sentence-Transformers
- **Libraries:** Sentence-Transformers, FAISS, Pandas, Scikit-Learn
- **Export:** PDF / DOCX / TXT / CSV
- **Database:** Firebase

---

## Core Modules (Flutter Mobile App)

- **Mobile UI:** Flutter, Material 3, Dart
- **State Management:** flutter_bloc, equatable
- **App Architecture:** Clean Architecture — domain, data, presentation
- **Composition Root:** Feature DI (`AuthDependencies`, `JobSeekerDependencies`, `RecruiterDependencies`)
- **Session Storage:** shared_preferences (access token, role)
- **Platforms:** iOS, Android

---

## Feature Modules (Flutter)

| Module | Domain | Data | Presentation |
|--------|--------|------|--------------|
| **Splash** | — | Session read | `SplashPage`, 3s + restore |
| **Auth** | Validator, use cases, repositories | Fake auth, SharedPrefs token | `AuthBloc`, login/signup UI |
| **About** | Constants | — | Static feature cards |
| **Job Seeker** | Dashboard + preferences models | Fake repos, dummy jobs/insights | `DashboardBloc`, `PreferencesBloc`, shell drawer |
| **Recruiter** | Controls, candidates, stats | Fake repo, dummy candidates | `RecruiterDashboardBloc`, ranking + intelligence UI |

---

## Job Seeker Flow

- **Resume:** Upload / replace (fake parse)
- **Match Engine:** Find perfect jobs, Enhance with AI feedback
- **Tabs:** Job Matches, Ranking Comparison, AI Resume Insights
- **Preferences:** Location, salary (₹), experience, weight sliders
- **Feedback:** Star rating per job → submit

---

## Recruiter Flow

- **JD Input:** Paste text, upload PDF (fake)
- **Smart Filters:** Top K, max salary (₹), min experience, location
- **Ranking Actions:** Submit & Re-rank, **Enhance ranking**
- **Tabs:** Candidate Ranking, Ranking Intelligence
- **Metrics:** NDCG, Lift, AI confidence, Spearman, Before/After lists

---

## High-Level System Diagram

```mermaid
flowchart TB
  subgraph clients [Clients]
    React[React Web]
    Flutter[Flutter iOS / Android]
  end

  subgraph api [Backend]
    FastAPI[FastAPI]
  end

  subgraph intelligence [Ranking & AI]
    TFIDF[TF-IDF + Heuristics]
    Feedback[Feedback Re-ranking]
    ST[Sentence-Transformers]
    FAISS[FAISS]
    Eval[NDCG / Spearman / Reordered]
  end

  subgraph storage [Storage]
    Firebase[(Firebase)]
    Prefs[shared_preferences - mobile session]
  end

  React --> FastAPI
  Flutter --> FastAPI
  Flutter --> Prefs
  FastAPI --> TFIDF
  FastAPI --> Feedback
  FastAPI --> ST
  FastAPI --> FAISS
  FastAPI --> Eval
  FastAPI --> Firebase
```

---

## Flutter App Layer Diagram

```mermaid
flowchart LR
  subgraph presentation [Presentation]
    UI[Screens / Widgets]
    Bloc[BLoC - Events / State]
  end

  subgraph domain [Domain]
    Models[Models]
    RepoIface[Repository interfaces]
    UC[Use cases]
  end

  subgraph data [Data]
    Fake[Fake repositories]
    Dummy[Dummy data]
    Prefs[SharedPreferences]
  end

  UI --> Bloc
  Bloc --> RepoIface
  Bloc --> UC
  UC --> RepoIface
  Fake --> RepoIface
  Dummy --> Fake
  Prefs --> Fake
```

---

## Current Integration Status

| Layer | Status |
|-------|--------|
| Flutter UI | Implemented (fake data) |
| API / FastAPI | Ready to wire (repository interfaces in place) |
| Firebase | Platform default; mobile uses local session until API connected |
| Ranking / ML | Simulated in UI; backend owns TF-IDF, FAISS, evaluation |

---

*Copy the bullet lists under **Core Modules** directly into a presentation slide.*
