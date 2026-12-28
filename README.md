# Computer Course

<p align="center">
  <img src="assets/icon/app_icon.jpg" width="140" alt="Computer Course App Icon" />
</p>

Premium **iOS Liquid Glass** obsidian black-and-gold, 100% offline-first bilingual (Hindi + English) Flutter learning app for **Basic Computer Course**, **DCA**, and **ADCA**.

## Design & Motion (Liquid Glass UI — v2.1)
- **Obsidian Black & Champagne Gold** palette (`#050507`, `#DDB65C`, `#F6E2A6`, `#FFF0C4`) with animated radial ambient lighting behind translucent frosted cards (`BackdropFilter` + specular rim borders).
- **Floating iOS Liquid Glass Pill Bottom Bar** with a fluid spring-animated sliding active gold capsule (`LiquidGlassBottomBar`).
- **iOS-Style Navigation & Animations**: native horizontal swipe-back transitions (`CupertinoPageTransitionsBuilder` / `CupertinoPageRoute`), tactile `SpringPressable` press feedback, staggered `GlassEntrance` reveals, `Hero` course badges, animated tab switcher, smooth animated gold progress bars, haptic taps, and full OS **reduced-motion** support.
- **Offline Precision Typography**: tight display tracking, high-contrast secondary text (`>= 4.5:1`), tabular figures for timers/marks/percentages, and bilingual Devanagari + Latin fallback stack (optional bundled TTFs supported in `assets/fonts/`).

## Completed Phases

### Phase 1 – App Shell & Theme
- Flutter Material 3 dark black-and-gold UI (`#090909`, `#171717`, `#D6AE55`, `#F2D58A`).
- Hindi / English instant toggle across the entire app.
- Student / Teacher mode switcher.
- All 3 courses and all 36 chapters open from the start.

### Phase 2 – Basic Computer Course (`lib/data/basic_course_data.dart`)
- Complete 12-chapter beginner syllabus.
- Bilingual detailed notes, key points, and keyboard shortcuts.
- 48 exam questions (MCQ + Fill-in-the-blank) with explanations, 24 Short Q&A, and 12 Long Q&A.

### Phase 3 – DCA Course (`lib/data/dca_course_data.dart`)
- Separate 12-chapter intermediate syllabus (Architecture & Number Systems, OS Admin/CMD, Advanced Word, Excel Formulas, PowerPoint, MS Access, Cloud/Networking, Security/Backup, Office Automation, Integrated Labs, Viva, Final Exam).
- 12 step-by-step **Practical Labs** with objective, tool, duration, steps, expected output, and completion tracking.
- 48 exam questions, 24 Short Q&A, and 12 Long Q&A.

### Phase 4 – ADCA Course (`lib/data/adca_course_data.dart`)
- Advanced 12-chapter syllabus (Advanced OS, Advanced Excel & Dashboards, Tally Prime & GST, HTML5, CSS3/Flexbox/Grid, Programming Logic, SQL DBMS, Photoshop, Hardware Assembly, OSI/TCP-IP Networking, Capstone, Career Prep).
- Real code/formula/SQL snippets inside notes.
- 12 guided **Projects** with difficulty, estimated hours, tech stack, deliverables, steps, and progress tracking.
- 48 exam questions, 24 Short Q&A, and 12 Long Q&A.

### Phase 5 – Offline Exam Engine (`lib/services/exam_engine.dart`, `lib/screens/exams_screen.dart`)
- Custom Exam Builder (course scope, combined grand mock, question count, timer).
- Chapter quizzes & one-tap Course Final Mock Tests.
- Timed interactive runner supporting MCQ + Fill-in-the-blank, question palette, and Mark for Review.
- Marks calculation, percentage, Grade scale (`A+`, `A`, `B+`, `B`, `C`, `D`, `F`), Pass/Fail status, and bilingual remarks.
- Detailed answer review with explanations + copyable Result Card summary.
- Persisted exam history.

### Phase 6 – Final App (`lib/services/app_controller.dart`, `lib/screens/profile_screen.dart`)
- Persistent offline local storage via `shared_preferences`.
- **Backup & Restore**: full JSON export (copied to clipboard + viewable dialog) and validated JSON import/restore.
- **Offline Testing & Diagnostics**: built-in self-test verifying courses, chapters, notes, practicals, projects, question integrity, unique IDs, and backup serialization.
- **Performance Metrics**: startup load latency and local storage footprint tracking.
- **Teacher Tools**: student roster, attendance marking, custom chapter notes, and custom MCQ bank additions.
- Automated unit test suite in `test/app_logic_test.dart`.

## Run locally
```bash
flutter pub get
flutter test
flutter run
```

## Project structure
```
lib/
├── main.dart
├── theme/app_theme.dart
├── models/course_models.dart
├── services/
│   ├── app_controller.dart
│   └── exam_engine.dart
├── data/
│   ├── course_catalog.dart
│   ├── basic_course_data.dart
│   ├── dca_course_data.dart
│   └── adca_course_data.dart
└── screens/
    ├── home_screen.dart
    ├── courses_screen.dart
    ├── course_detail_screen.dart
    ├── chapter_detail_screen.dart
    ├── exams_screen.dart
    ├── exam_session_screen.dart
    ├── exam_result_screen.dart
    └── profile_screen.dart
test/
└── app_logic_test.dart
```
