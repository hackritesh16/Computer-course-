import 'dart:math';

import '../models/course_models.dart';

class ExamEngine {
  static int _idSeq = 0;

  static String _nextExamId() =>
      'exam_${DateTime.now().microsecondsSinceEpoch}_${++_idSeq}';

  static String calculateGrade(double percentage) {
    if (percentage >= 90) return 'A+';
    if (percentage >= 80) return 'A';
    if (percentage >= 70) return 'B+';
    if (percentage >= 60) return 'B';
    if (percentage >= 50) return 'C';
    if (percentage >= 40) return 'D';
    return 'F';
  }

  static bool isPassing(double percentage) => percentage >= 40;

  static BilingualText gradeRemark(String grade) {
    switch (grade) {
      case 'A+':
        return const BilingualText(
          hi: 'उत्कृष्ट प्रदर्शन! आप पूरी तरह तैयार हैं।',
          en: 'Outstanding performance! You are exam-ready.',
        );
      case 'A':
        return const BilingualText(
          hi: 'बहुत बढ़िया! मजबूत पकड़ और सटीकता।',
          en: 'Excellent work! Strong mastery and accuracy.',
        );
      case 'B+':
        return const BilingualText(
          hi: 'अच्छा प्रयास! थोड़े अभ्यास से A+ संभव है।',
          en: 'Great effort! A little more practice brings A+.',
        );
      case 'B':
        return const BilingualText(
          hi: 'संतोषजनक! मुख्य अध्यायों का रिवीज़न करें।',
          en: 'Good job! Revise the key chapters to improve.',
        );
      case 'C':
        return const BilingualText(
          hi: 'ठीक है, लेकिन नोट्स दोबारा पढ़ना उपयोगी रहेगा।',
          en: 'Passed, though reviewing the notes will help.',
        );
      case 'D':
        return const BilingualText(
          hi: 'उत्तीर्ण, पर अधिक अभ्यास की आवश्यकता है।',
          en: 'Barely passed. More practice is recommended.',
        );
      default:
        return const BilingualText(
          hi: 'अनुत्तीर्ण। नोट्स पढ़कर पुनः प्रयास करें।',
          en: 'Needs improvement. Revise notes and try again.',
        );
    }
  }

  static List<ExamQuestion> selectQuestions({
    required List<ExamQuestion> pool,
    required int maxCount,
    bool shuffle = true,
    int? seed,
  }) {
    final copy = List<ExamQuestion>.from(pool);
    if (shuffle) {
      copy.shuffle(seed != null ? Random(seed) : Random());
    }
    if (copy.length <= maxCount) return copy;
    return copy.sublist(0, maxCount);
  }

  static ExamResult evaluate({
    required String courseId,
    String? chapterId,
    required String title,
    required String studentName,
    required int durationSeconds,
    required List<ExamQuestion> questions,
    required Map<String, dynamic> answers,
    required bool hindi,
    LearningStyle style = LearningStyle.simple,
  }) {
    int correctCount = 0;
    int wrongCount = 0;
    int skippedCount = 0;
    int marksObtained = 0;
    int totalMarks = 0;
    final details = <ExamAnswerDetail>[];

    for (final q in questions) {
      totalMarks += q.marks;
      final rawAnswer = answers[q.id];
      final bool isSkipped = rawAnswer == null ||
          (rawAnswer is String && rawAnswer.trim().isEmpty);

      String userAnswerHi;
      String userAnswerEn;
      if (isSkipped) {
        userAnswerHi = '';
        userAnswerEn = '';
      } else if (q.isChoiceQuestion && rawAnswer is int) {
        if (rawAnswer >= 0 && rawAnswer < q.options.length) {
          userAnswerHi = q.options[rawAnswer].resolve(true, style: style);
          userAnswerEn = q.options[rawAnswer].resolve(false, style: style);
        } else {
          userAnswerHi = '';
          userAnswerEn = '';
        }
      } else {
        final typed = rawAnswer.toString().trim();
        userAnswerHi = typed;
        userAnswerEn = typed;
      }

      final correctAnswerHi = q.formattedCorrectAnswer(true, style: style);
      final correctAnswerEn = q.formattedCorrectAnswer(false, style: style);

      final bool correct = !isSkipped && q.isCorrect(rawAnswer);
      final int awarded = correct ? q.marks : 0;
      marksObtained += awarded;

      if (isSkipped) {
        skippedCount++;
      } else if (correct) {
        correctCount++;
      } else {
        wrongCount++;
      }

      details.add(
        ExamAnswerDetail(
          questionId: q.id,
          promptHi: q.prompt.resolve(true, style: style),
          promptEn: q.prompt.resolve(false, style: style),
          userAnswer: hindi ? userAnswerHi : userAnswerEn,
          correctAnswer: hindi ? correctAnswerHi : correctAnswerEn,
          userAnswerHi: userAnswerHi,
          userAnswerEn: userAnswerEn,
          correctAnswerHi: correctAnswerHi,
          correctAnswerEn: correctAnswerEn,
          explanationHi: q.explanation.resolve(true, style: style),
          explanationEn: q.explanation.resolve(false, style: style),
          correct: correct,
          skipped: isSkipped,
          marksAwarded: awarded,
          maxMarks: q.marks,
        ),
      );
    }

    final double percentage =
        totalMarks == 0 ? 0 : (marksObtained / totalMarks) * 100;
    final String grade = calculateGrade(percentage);
    final bool passed = isPassing(percentage);

    return ExamResult(
      id: _nextExamId(),
      courseId: courseId,
      chapterId: chapterId,
      title: title,
      studentName: studentName.trim().isEmpty ? 'Student' : studentName.trim(),
      completedAt: DateTime.now(),
      durationSeconds: durationSeconds,
      totalQuestions: questions.length,
      correctCount: correctCount,
      wrongCount: wrongCount,
      skippedCount: skippedCount,
      marksObtained: marksObtained,
      totalMarks: totalMarks,
      percentage: double.parse(percentage.toStringAsFixed(1)),
      grade: grade,
      passed: passed,
      details: details,
    );
  }
}
