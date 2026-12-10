# Student Grades & Academic Portal

A fast web and Android application built to deliver exam results and academic records to 200+ medical students.

## Current Scope
The platform is currently dedicated to my own batch. Grades are published through an automated upload process that I run manually.

## Grade Privacy
Each student chooses how their grades are shared, using the **Make your grades private** setting. The choice is stored in the `is_included` column of the `users` table:

- **On (`true`):** The student's grades are available privately on the platform.
- **Off (`false`):** The student's grades are published in a public file, alongside those of other students who chose public grades.

## Roadmap
- **Multiple Stages:** Extend the platform beyond my batch to include students from multiple stages.
- **Professor Portal:** Let professors add grades themselves, replacing the manual upload step.

## Key Features
- **Offline-First Caching:** Instant access to previously loaded grades and records without an active internet connection using local Hive storage.
- **Bilingual RTL/LTR Support:** Seamless switching between Arabic and English interfaces with full right-to-left layout support.
- **Role-Based Access & Security:** Secure authentication and strict PostgreSQL Row-Level Security (RLS) so students only access their own records.
- **Cross-Platform Delivery:** Runs smoothly across mobile browsers, desktop web, and Android from a single codebase.

## Tech Stack
- **Frontend:** Flutter & Dart (Web + Android)
- **State Management:** Riverpod (`riverpod_annotation`)
- **Local Storage:** Hive CE (`hive_ce_flutter`)
- **Backend & Auth:** Supabase (PostgreSQL, Row-Level Security)

## Screenshots
![Grades View](screenshots/grades_view.png)
![Dashboard Preview](screenshots/settings_view.png)
