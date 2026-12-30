# Computer Course

<p align="center">
  <img src="assets/icon/app_icon.jpg" width="140" alt="Computer Course App Icon" />
</p>

Premium **iOS Liquid Glass** obsidian black-and-gold, 100% offline-first bilingual (Hindi + English) Flutter learning app for **Basic Computer Course**, **DCA**, and **ADCA** — built like a complete self-study computer education textbook.

## Course Level Progression
- **Basic Computer Course (Fundamentals)**: Essential everyday computer use — Windows, files/folders, Paint, Notepad, MS Word, safe internet/email/UPI, cyber safety, and practical shortcuts. Outdated hardware/history is kept strictly as brief background.
- **DCA (Detailed Knowledge)**: Deeper technical concepts and tool mastery — number systems, Windows CLI/CMD, advanced Word (Mail Merge/Styles/TOC), Excel formulas/VLOOKUP/charts, PowerPoint Slide Master, MS Access RDBMS, networking, security/3-2-1 backup, office automation, and integrated labs.
- **ADCA (Advanced Professional Knowledge)**: Industry workflows, complex practicals, and real-world projects — OS internals/virtualization, Advanced Excel dashboards/Macros, Tally Prime & GST, HTML5, CSS3 Flexbox/Grid, programming logic, SQL DBMS/Normalization, Photoshop design, PC assembly/troubleshooting, OSI/TCP-IP/CIDR networking, capstone projects, and career prep.

## Dual Learning Style (`पढ़ाने का तरीका` — v3.1)
Students can switch teaching style anytime in **Settings (`Profile`)** or right inside any chapter header (works 100% offline, persisted permanently & included in JSON backup/restore):
- **Simple Natural Language (`आसान बोलचाल की भाषा`)** — **Default**: warm, face-to-face teacher style with natural Hindi/English, clear analogies, and exact English technical terms.
- **Textbook Language (`किताबी भाषा`)**: formal academic definitions and detailed exam-ready explanations.

## Content Scale (All 36 Textbook Chapters)
| Course | Chapters | Subtopics | MCQs | Fill Blanks | True/False | Short Q&A | Long Q&A | Practicals | Projects | Practical Qs | Glossary | Tables | Diagrams |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **Basic Computer** | 12 | 144 | 240 | 120 | 120 | 120 | 60 | 24 | — | 36 | 96 | 24 | 24 |
| **DCA** | 12 | 145 | 240 | 120 | 120 | 120 | 60 | 24 | — | 36 | 90 | 24 | 25 |
| **ADCA** | 12 | 149 | 240 | 120 | 120 | 120 | 60 | 20 | 18 | 33 | 93 | 24 | 24 |
| **Total** | **36** | **438** | **720** | **360** | **360** | **360** | **180** | **68** | **18** | **105** | **279** | **72** | **73** |

- **1,440 unique objective exam questions** (720 MCQs + 360 Fill-in-the-Blanks + 360 True/False) with bilingual explanations.
- **645 subjective & practical-based questions** (360 Short + 180 Long + 105 Practical Q&A).
- Every chapter follows a clear self-study sequence: **Introduction → Core Concepts → 12–13 Detailed Subtopics → Real-World Examples → Comparison Tables & Diagrams → Practical Labs / Projects → Terminology & Shortcuts → Summary → Question Bank → Chapter Test**.
- Full bilingual explanations in **simple Hindi (Devanagari)** and **accurate English** — offline with zero internet required.

## Design & Motion (iOS Liquid Glass — Black & Gold)
- **Obsidian Black & Champagne Gold** palette (`#050507`, `#DDB65C`, `#F6E2A6`, `#FFF0C4`) with animated radial ambient lighting behind translucent frosted cards (`BackdropFilter` + specular rim borders).
- **Floating iOS Liquid Glass Pill Bottom Bar** with a spring-animated sliding active gold capsule indicator & haptic feedback.
- **iOS-Style Navigation & Animations**: native horizontal swipe-back transitions (`CupertinoPageTransitionsBuilder` / `CupertinoPageRoute`), tactile `SpringPressable` press feedback, `Hero` course icons, staggered `GlassEntrance`, `BouncingScrollPhysics`, and OS **reduced-motion** support.
- **Reading Experience**: numbered subtopic cards, topic-level bookmarking, scrollable glass comparison tables, monospace visual diagrams, glossary cards, shortcut badges, collapsible Q&A, MCQ/Blank/True-False quiz filters, and automatic **Wrong-Answer Revision**.

## Offline Exam Engine & Final App Features
- Custom Exam Builder (course scope, combined grand mock, question count, timer) supporting **MCQ, Fill-in-the-Blank, and True/False**.
- Automatic grading (`A+`, `A`, `B+`, `B`, `C`, `D`, `F`), Pass/Fail status, bilingual remarks, detailed answer review, copyable Result Card, and persisted history.
- **Persistent Offline Storage** via `shared_preferences` (progress, chapter & topic bookmarks, wrong-answer queue, exam results, teacher notes/questions, student roster & attendance).
- **JSON Backup & Restore** + built-in **Offline Diagnostics & Performance Metrics**.
- **Complete Android Icon Suite** generated in CI (`mdpi`–`xxxhdpi` legacy & round, Adaptive `v26+`, Android 13+ Monochrome themed, and Play Store `512×512`).

## Project Structure
```
lib/
├── main.dart
├── theme/app_theme.dart
├── widgets/liquid_glass.dart
├── models/course_models.dart
├── services/
│   ├── app_controller.dart
│   └── exam_engine.dart
├── data/
│   ├── course_catalog.dart
│   ├── basic_course_data.dart
│   ├── dca_course_data.dart
│   ├── adca_course_data.dart
│   └── chapters/
│       ├── basic/basic_ch01.dart … basic_ch12.dart
│       ├── dca/dca_ch01.dart … dca_ch12.dart
│       └── adca/adca_ch01.dart … adca_ch12.dart
└── screens/
    ├── home_screen.dart
    ├── courses_screen.dart
    ├── course_detail_screen.dart
    ├── chapter_detail_screen.dart
    ├── exams_screen.dart
    ├── exam_session_screen.dart
    ├── exam_result_screen.dart
    └── profile_screen.dart
scripts/generate_android_icons.py
test/app_logic_test.dart
```

## Build & Run
```bash
flutter pub get
flutter test
flutter run
```
Release APKs and the complete icon pack are built automatically via **GitHub Actions** (`.github/workflows/build-apk.yml`) on every push to `main`.
