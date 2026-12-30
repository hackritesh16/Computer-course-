import 'package:computer_course/data/course_catalog.dart';
import 'package:computer_course/models/course_models.dart';
import 'package:computer_course/services/app_controller.dart';
import 'package:computer_course/services/exam_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Complete Textbook Course Catalog Integrity (36 Chapters)', () {
    test('loads all 3 courses with 12 complete textbook chapters each', () {
      expect(CourseCatalog.courses.length, 3);
      for (final course in CourseCatalog.courses) {
        expect(course.chapters.length, 12);
        for (final chapter in course.chapters) {
          expect(chapter.introduction, isNotNull, reason: '${chapter.id} missing intro');
          expect(chapter.notes.length, greaterThanOrEqualTo(12), reason: '${chapter.id} has ${chapter.notes.length} notes');
          expect(chapter.terminology.length, greaterThanOrEqualTo(6), reason: '${chapter.id} low terminology');
          expect(chapter.summaryPoints.length, greaterThanOrEqualTo(5), reason: '${chapter.id} low summaryPoints');
          expect(chapter.practicals.isNotEmpty, isTrue, reason: '${chapter.id} missing practicals');
          expect(chapter.practicalQuestions.length, greaterThanOrEqualTo(2), reason: '${chapter.id} missing practicalQuestions');
          expect(chapter.mcqQuestions.length, 20, reason: '${chapter.id} mcq=${chapter.mcqQuestions.length}');
          expect(chapter.fillBlankQuestions.length, 10, reason: '${chapter.id} blank=${chapter.fillBlankQuestions.length}');
          expect(chapter.trueFalseQuestions.length, 10, reason: '${chapter.id} tf=${chapter.trueFalseQuestions.length}');
          expect(chapter.shortQuestions.length, 10, reason: '${chapter.id} short=${chapter.shortQuestions.length}');
          expect(chapter.longQuestions.length, 5, reason: '${chapter.id} long=${chapter.longQuestions.length}');
        }
      }
    });

    test('all three courses include practicals and ADCA includes projects', () {
      final basic = CourseCatalog.byId('basic')!;
      final dca = CourseCatalog.byId('dca')!;
      final adca = CourseCatalog.byId('adca')!;
      expect(basic.totalPracticals, greaterThanOrEqualTo(12));
      expect(dca.totalPracticals, greaterThanOrEqualTo(12));
      expect(adca.totalPracticals, greaterThanOrEqualTo(12));
      expect(adca.totalProjects, greaterThanOrEqualTo(12));
    });

    test('all 1,440 exam question IDs are unique and valid', () {
      final seen = <String>{};
      int total = 0;
      for (final course in CourseCatalog.courses) {
        for (final ch in course.chapters) {
          for (final q in ch.questions) {
            total++;
            expect(seen.add(q.id), isTrue, reason: 'Duplicate id: ${q.id}');
            if (q.type == QuestionType.mcq) {
              expect(q.options.length, 4, reason: '${q.id} needs 4 options');
              expect(q.correctOptionIndex, inInclusiveRange(0, 3));
            } else if (q.type == QuestionType.trueFalse) {
              expect(q.options.length, 2, reason: '${q.id} needs 2 options');
              expect(q.correctOptionIndex, inInclusiveRange(0, 1));
            } else {
              expect(q.acceptedAnswers.isNotEmpty, isTrue);
            }
          }
        }
      }
      expect(total, 1440);
    });
  });

  group('Offline Exam Engine', () {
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

    test('evaluates mixed MCQ, Fill Blank and True/False answers', () {
      final ch = CourseCatalog.byId('basic')!.chapters.first;
      final qMcq = ch.mcqQuestions.first;
      final qBlank = ch.fillBlankQuestions.first;
      final qTf = ch.trueFalseQuestions.first;

      final result = ExamEngine.evaluate(
        courseId: 'basic',
        title: 'Unit Test Exam',
        studentName: 'Tester',
        durationSeconds: 60,
        questions: [qMcq, qBlank, qTf],
        answers: {
          qMcq.id: qMcq.correctOptionIndex,
          qBlank.id: qBlank.acceptedAnswers.first.toUpperCase(),
          qTf.id: qTf.correctOptionIndex == 0 ? 1 : 0, // intentionally wrong
        },
        hindi: false,
      );

      expect(result.correctCount, 2);
      expect(result.wrongCount, 1);
      expect(result.skippedCount, 0);
      expect(result.grade, 'B');
      expect(result.passed, isTrue);
    });
  });

  group('Bookmarks, Mistake Tracking, Backup & Diagnostics', () {
    test('exports and restores full state JSON including learning style, topic bookmarks and mistakes', () {
      final controller = AppController();
      expect(controller.learningStyle, LearningStyle.simple);
      controller.setLearningStyle(LearningStyle.textbook);
      controller.updateProfile(name: 'Ritesh', roll: 'ADCA-99', courseId: 'adca');
      controller.toggleChapterCompleted('basic_1');
      controller.toggleBookmark('dca_4');
      controller.toggleTopicBookmark('basic_1_n1');
      controller.togglePracticalCompleted('dca_p1');
      controller.toggleProjectCompleted('adca_pr2');
      controller.wrongQuestionIds.add('basic_1_q1');

      final backupJson = controller.createBackupJson();

      final restored = AppController();
      final err = restored.restoreFromBackupJson(backupJson);
      expect(err, isNull);
      expect(restored.learningStyle, LearningStyle.textbook);
      expect(restored.studentName, 'Ritesh');
      expect(restored.rollNumber, 'ADCA-99');
      expect(restored.activeCourseId, 'adca');
      expect(restored.isChapterCompleted('basic_1'), isTrue);
      expect(restored.isBookmarked('dca_4'), isTrue);
      expect(restored.isTopicBookmarked('basic_1_n1'), isTrue);
      expect(restored.isWrongQuestion('basic_1_q1'), isTrue);
      expect(restored.isPracticalCompleted('dca_p1'), isTrue);
      expect(restored.isProjectCompleted('adca_pr2'), isTrue);

      // Legacy backup without learningStyle defaults to simple
      final legacyErr = restored.restoreFromBackupJson('{"schemaVersion": 2}');
      expect(legacyErr, isNull);
      expect(restored.learningStyle, LearningStyle.simple);
    });

    test('all 36 chapters have dual Simple + Textbook learning style content', () {
      for (final course in CourseCatalog.courses) {
        for (final ch in course.chapters) {
          expect(ch.introduction!.hasSimpleStyle, isTrue,
              reason: '${ch.id} introduction missing simpleHi/simpleEn');
          for (final note in ch.notes) {
            expect(note.content.hasSimpleStyle, isTrue,
                reason: '${ch.id}/${note.id} content missing simpleHi/simpleEn');
          }
        }
      }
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
