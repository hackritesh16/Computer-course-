import 'package:computer_course/data/course_catalog.dart';
import 'package:computer_course/models/course_models.dart';
import 'package:computer_course/services/app_controller.dart';
import 'package:computer_course/services/exam_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Course Catalog Integrity (Phases 2–4)', () {
    test('loads all 3 courses with 12 chapters each', () {
      expect(CourseCatalog.courses.length, 3);
      for (final course in CourseCatalog.courses) {
        expect(course.chapters.length, 12);
        for (final chapter in course.chapters) {
          expect(chapter.notes.isNotEmpty, isTrue);
          expect(chapter.questions.isNotEmpty, isTrue);
          expect(chapter.shortQuestions.isNotEmpty, isTrue);
          expect(chapter.longQuestions.isNotEmpty, isTrue);
        }
      }
    });

    test('DCA includes practical labs and ADCA includes projects', () {
      final dca = CourseCatalog.byId('dca');
      final adca = CourseCatalog.byId('adca');
      expect(dca, isNotNull);
      expect(adca, isNotNull);
      expect(dca!.totalPracticals, greaterThanOrEqualTo(12));
      expect(adca!.totalProjects, greaterThanOrEqualTo(12));
    });

    test('all exam question IDs are unique and options valid', () {
      final seen = <String>{};
      for (final course in CourseCatalog.courses) {
        for (final ch in course.chapters) {
          for (final q in ch.questions) {
            expect(seen.add(q.id), isTrue, reason: 'Duplicate id: ${q.id}');
            if (q.type == QuestionType.mcq) {
              expect(q.options.length, greaterThanOrEqualTo(2));
              expect(q.correctOptionIndex, inInclusiveRange(0, q.options.length - 1));
            } else {
              expect(q.acceptedAnswers.isNotEmpty, isTrue);
            }
          }
        }
      }
    });
  });

  group('Offline Exam Engine (Phase 5)', () {
    test('calculates grades and pass status correctly', () {
      expect(ExamEngine.calculateGrade(95), 'A+');
      expect(ExamEngine.calculateGrade(82), 'A');
      expect(ExamEngine.calculateGrade(71), 'B+');
      expect(ExamEngine.calculateGrade(62), 'B');
      expect(ExamEngine.calculateGrade(50), 'C');
      expect(ExamEngine.calculateGrade(40), 'D');
      expect(ExamEngine.calculateGrade(39.9), 'F');
      expect(ExamEngine.isPassing(40), isTrue);
      expect(ExamEngine.isPassing(39), isFalse);
    });

    test('evaluates mixed MCQ and fill-in-the-blank answers', () {
      final basic = CourseCatalog.byId('basic')!;
      final qMcq = basic.chapters.first.questions.first;
      final qBlank = basic.chapters.first.questions
          .firstWhere((q) => q.type == QuestionType.fillBlank);

      final result = ExamEngine.evaluate(
        courseId: 'basic',
        title: 'Unit Test Exam',
        studentName: 'Tester',
        durationSeconds: 45,
        questions: [qMcq, qBlank],
        answers: {
          qMcq.id: qMcq.correctOptionIndex,
          qBlank.id: qBlank.acceptedAnswers.first.toUpperCase(),
        },
        hindi: false,
      );

      expect(result.correctCount, 2);
      expect(result.wrongCount, 0);
      expect(result.skippedCount, 0);
      expect(result.percentage, 100);
      expect(result.grade, 'A+');
      expect(result.passed, isTrue);
    });
  });

  group('Backup, Restore & Diagnostics (Phase 6)', () {
    test('exports and restores full state JSON roundtrip', () {
      final controller = AppController();
      controller.updateProfile(name: 'Ritesh', roll: 'ADCA-99', courseId: 'adca');
      controller.toggleChapterCompleted('basic_1');
      controller.toggleBookmark('dca_4');
      controller.togglePracticalCompleted('dca_p1');
      controller.toggleProjectCompleted('adca_pr2');

      final backupJson = controller.createBackupJson();

      final restored = AppController();
      final err = restored.restoreFromBackupJson(backupJson);
      expect(err, isNull);
      expect(restored.studentName, 'Ritesh');
      expect(restored.rollNumber, 'ADCA-99');
      expect(restored.activeCourseId, 'adca');
      expect(restored.isChapterCompleted('basic_1'), isTrue);
      expect(restored.isBookmarked('dca_4'), isTrue);
      expect(restored.isPracticalCompleted('dca_p1'), isTrue);
      expect(restored.isProjectCompleted('adca_pr2'), isTrue);
    });

    test('offline diagnostics pass all checks', () {
      final controller = AppController();
      final checks = controller.runOfflineDiagnostics();
      expect(checks.isNotEmpty, isTrue);
      for (final check in checks) {
        expect(check.passed, isTrue, reason: '${check.label}: ${check.detail}');
      }
    });
  });
}
