import 'package:computer_course/data/course_catalog.dart';
import 'package:computer_course/models/course_models.dart';
import 'package:computer_course/services/app_controller.dart';
import 'package:computer_course/services/exam_engine.dart';
import 'package:computer_course/widgets/styled_lesson_text.dart';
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

    test('4-option custom teacher MCQ passes diagnostics and chapter lookup', () {
      final controller = AppController();
      controller.addCustomQuestion(
        ExamQuestion(
          id: AppController.generateId('custom'),
          courseId: 'dca',
          chapterId: 'dca_5',
          prompt: const BilingualText(hi: 'Test Q', en: 'Test Q'),
          options: const [
            BilingualText(hi: 'A', en: 'A'),
            BilingualText(hi: 'B', en: 'B'),
            BilingualText(hi: 'C', en: 'C'),
            BilingualText(hi: 'D', en: 'D'),
          ],
          correctOptionIndex: 2,
          explanation: const BilingualText(hi: 'Exp', en: 'Exp'),
          isCustom: true,
        ),
      );
      final checks = controller.runOfflineDiagnostics();
      for (final check in checks) {
        expect(check.passed, isTrue, reason: '${check.label}: ${check.detail}');
      }
      final ch5 = CourseCatalog.chapterById('dca_5')!;
      expect(
        controller.questionsForChapter(ch5).any((q) => q.isCustom),
        isTrue,
      );
    });

    test('atomic backup restore rejects invalid schema and leaves state intact on error', () {
      final controller = AppController();
      controller.updateProfile(name: 'SafeUser', roll: 'S-1', courseId: 'dca');
      controller.setFontScale(1.2);
      controller.toggleChapterCompleted('basic_1');

      expect(controller.restoreFromBackupJson('{"schemaVersion": 0}'), isNotNull);
      expect(controller.restoreFromBackupJson('{"schemaVersion": -2}'), isNotNull);
      expect(controller.studentName, 'SafeUser');

      // Corrupt entry in customNotes must NOT overwrite earlier fields
      final corrupt = '{"schemaVersion": 2, "studentName": "Corrupted", "customNotes": ["not-a-map"]}';
      expect(controller.restoreFromBackupJson(corrupt), isNotNull);
      expect(controller.studentName, 'SafeUser');
      expect(controller.activeCourseId, 'dca');
      expect(controller.fontScale, 1.2);
      expect(controller.isChapterCompleted('basic_1'), isTrue);
    });

    test('progress bounds ignore stale IDs and fontScale persists and clamps', () {
      final controller = AppController();
      for (final course in CourseCatalog.courses) {
        for (final ch in course.chapters) {
          controller.completedChapterIds.add(ch.id);
        }
      }
      controller.completedChapterIds.add('obsolete_chapter_99');
      expect(controller.validCompletedChaptersCount, 36);
      expect(controller.overallProgress, 1.0);

      controller.setFontScale(9.0);
      expect(controller.fontScale, AppController.maxFontScale);
      controller.setFontScale(0.1);
      expect(controller.fontScale, AppController.minFontScale);

      final backup = controller.createBackupJson();
      final restored = AppController();
      expect(restored.restoreFromBackupJson(backup), isNull);
      expect(restored.fontScale, AppController.minFontScale);
    });

    test('bookmarkedTopics and wrongQuestions resolve valid entries', () {
      final controller = AppController();
      final ch = CourseCatalog.byId('basic')!.chapters.first;
      final firstTopicKey = ch.notes.first.id ?? '${ch.id}_t1';
      controller.toggleTopicBookmark(firstTopicKey);
      expect(controller.bookmarkedTopics.length, 1);
      expect(controller.bookmarkedTopics.first.chapter.id, ch.id);

      final firstQ = ch.mcqQuestions.first;
      controller.wrongQuestionIds.add(firstQ.id);
      expect(controller.wrongQuestions.map((q) => q.id), contains(firstQ.id));
    });

    test('ExamResult preserves bilingual answers across language switches', () {
      final ch = CourseCatalog.byId('basic')!.chapters.first;
      final q = ch.trueFalseQuestions.first;
      final wrongIdx = q.correctOptionIndex == 0 ? 1 : 0;

      final result = ExamEngine.evaluate(
        courseId: 'basic',
        title: 'Bilingual Test',
        studentName: 'Tester',
        durationSeconds: 30,
        questions: [q],
        answers: {q.id: wrongIdx},
        hindi: true,
      );

      final detail = result.details.first;
      expect(detail.resolveCorrectAnswer(false), isNot(equals(detail.resolveCorrectAnswer(true))));
      expect(detail.resolveUserAnswer(false), isNot(equals(detail.resolveUserAnswer(true))));

      // Round-trip through JSON
      final restored = ExamResult.fromJson(result.toJson());
      expect(restored.details.first.resolveCorrectAnswer(false), detail.resolveCorrectAnswer(false));
      expect(restored.details.first.resolveUserAnswer(true), detail.resolveUserAnswer(true));
    });

    test('ExamQuestion collapses extra spaces for fill-in-the-blank and ExamEngine generates unique IDs', () {
      const q = ExamQuestion(
        id: 'ws_test',
        courseId: 'basic',
        chapterId: 'basic_1',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Q', en: 'Q'),
        acceptedAnswers: ['Central Processing Unit'],
        explanation: BilingualText(hi: 'E', en: 'E'),
      );
      expect(q.isCorrect('  central   processing\tunit  '), isTrue);
      expect(q.isCorrect('wrong'), isFalse);

      final r1 = ExamEngine.evaluate(
        courseId: 'basic',
        title: 'T1',
        studentName: 'A',
        durationSeconds: 1,
        questions: [q],
        answers: {},
        hindi: false,
      );
      final r2 = ExamEngine.evaluate(
        courseId: 'basic',
        title: 'T2',
        studentName: 'A',
        durationSeconds: 1,
        questions: [q],
        answers: {},
        hindi: false,
      );
      expect(r1.id, isNot(equals(r2.id)));
    });
  });

  group('StyledLessonText Markdown Parser', () {
    test('parses bold, inline code, and Devanagari text accurately', () {
      final segs = StyledLessonText.parseSegments(
        'Use **28 ग्रुप्स** and `<!DOCTYPE html>` properly.',
      );
      expect(segs.any((s) => s.kind == LessonSpanKind.bold && s.text == '28 ग्रुप्स'), isTrue);
      expect(segs.any((s) => s.kind == LessonSpanKind.code && s.text == '<!DOCTYPE html>'), isTrue);
      expect(
        StyledLessonText.stripMarkdown('Hello **World** via `CMD`!'),
        'Hello World via CMD!',
      );
    });

    test('preserves unmatched delimiters safely without crashing', () {
      const raw = 'Broken **bold and `code without close';
      expect(StyledLessonText.stripMarkdown(raw), raw);
    });
  });
}
