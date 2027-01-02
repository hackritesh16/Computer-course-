import 'package:flutter/material.dart';

enum LearningStyle { simple, textbook }

class BilingualText {
  final String hi;
  final String en;
  final String? simpleHi;
  final String? simpleEn;

  const BilingualText({
    required this.hi,
    required this.en,
    this.simpleHi,
    this.simpleEn,
  });

  String resolve(
    bool hindi, {
    LearningStyle style = LearningStyle.textbook,
  }) {
    if (style == LearningStyle.simple) {
      if (hindi && simpleHi != null && simpleHi!.isNotEmpty) return simpleHi!;
      if (!hindi && simpleEn != null && simpleEn!.isNotEmpty) return simpleEn!;
    }
    return hindi ? hi : en;
  }

  bool get hasSimpleStyle =>
      (simpleHi != null && simpleHi!.isNotEmpty) &&
      (simpleEn != null && simpleEn!.isNotEmpty);

  Map<String, dynamic> toJson() => {
        'hi': hi,
        'en': en,
        if (simpleHi != null) 'simpleHi': simpleHi,
        if (simpleEn != null) 'simpleEn': simpleEn,
      };

  factory BilingualText.fromJson(Map<String, dynamic> json) => BilingualText(
        hi: json['hi'] as String? ?? '',
        en: json['en'] as String? ?? '',
        simpleHi: json['simpleHi'] as String?,
        simpleEn: json['simpleEn'] as String?,
      );
}

class NoteTable {
  final BilingualText title;
  final List<BilingualText> headers;
  final List<List<BilingualText>> rows;

  const NoteTable({
    required this.title,
    required this.headers,
    required this.rows,
  });
}

class NoteDiagram {
  final BilingualText title;
  final String ascii;
  final BilingualText caption;

  const NoteDiagram({
    required this.title,
    required this.ascii,
    required this.caption,
  });
}

class TermDefinition {
  final BilingualText term;
  final BilingualText definition;

  const TermDefinition({
    required this.term,
    required this.definition,
  });
}

class PracticalQuestion {
  final BilingualText question;
  final BilingualText answer;
  final int marks;

  const PracticalQuestion({
    required this.question,
    required this.answer,
    this.marks = 3,
  });
}

class NoteSection {
  final String? id;
  final BilingualText? tag;
  final BilingualText heading;
  final BilingualText content;
  final List<BilingualText> keyPoints;
  final List<BilingualText> steps;
  final BilingualText? example;
  final List<BilingualText> advantages;
  final List<BilingualText> disadvantages;
  final String? codeSnippet;
  final NoteTable? table;
  final NoteDiagram? diagram;

  const NoteSection({
    this.id,
    this.tag,
    required this.heading,
    required this.content,
    this.keyPoints = const [],
    this.steps = const [],
    this.example,
    this.advantages = const [],
    this.disadvantages = const [],
    this.codeSnippet,
    this.table,
    this.diagram,
  });
}

class ShortQuestion {
  final BilingualText question;
  final BilingualText answer;
  final int marks;

  const ShortQuestion({
    required this.question,
    required this.answer,
    this.marks = 2,
  });
}

class LongQuestion {
  final BilingualText question;
  final BilingualText outlineAnswer;
  final int marks;

  const LongQuestion({
    required this.question,
    required this.outlineAnswer,
    this.marks = 5,
  });
}

class PracticalTask {
  final String id;
  final BilingualText title;
  final BilingualText objective;
  final String toolName;
  final String duration;
  final List<BilingualText> steps;
  final BilingualText expectedOutput;

  const PracticalTask({
    required this.id,
    required this.title,
    required this.objective,
    required this.toolName,
    required this.duration,
    required this.steps,
    required this.expectedOutput,
  });
}

class ProjectTask {
  final String id;
  final BilingualText title;
  final BilingualText summary;
  final String difficulty;
  final String estimatedHours;
  final List<String> technologies;
  final List<BilingualText> deliverables;
  final List<BilingualText> steps;

  const ProjectTask({
    required this.id,
    required this.title,
    required this.summary,
    required this.difficulty,
    required this.estimatedHours,
    required this.technologies,
    required this.deliverables,
    required this.steps,
  });
}

enum QuestionType { mcq, fillBlank, trueFalse }

class ExamQuestion {
  final String id;
  final String courseId;
  final String chapterId;
  final QuestionType type;
  final BilingualText prompt;
  final List<BilingualText> options;
  final int correctOptionIndex;
  final List<String> acceptedAnswers;
  final BilingualText explanation;
  final int marks;
  final bool isCustom;

  const ExamQuestion({
    required this.id,
    required this.courseId,
    required this.chapterId,
    this.type = QuestionType.mcq,
    required this.prompt,
    this.options = const [],
    this.correctOptionIndex = 0,
    this.acceptedAnswers = const [],
    required this.explanation,
    this.marks = 1,
    this.isCustom = false,
  });

  bool get isChoiceQuestion =>
      type == QuestionType.mcq || type == QuestionType.trueFalse;

  bool isCorrect(dynamic answer) {
    if (isChoiceQuestion) {
      return answer is int && answer == correctOptionIndex;
    }
    if (answer is! String) return false;
    String normalize(String s) =>
        s.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
    final normalized = normalize(answer);
    if (normalized.isEmpty) return false;
    return acceptedAnswers.any((a) => normalize(a) == normalized);
  }

  String formattedCorrectAnswer(
    bool hindi, {
    LearningStyle style = LearningStyle.textbook,
  }) {
    if (isChoiceQuestion) {
      if (correctOptionIndex >= 0 && correctOptionIndex < options.length) {
        return options[correctOptionIndex].resolve(hindi, style: style);
      }
      return '';
    }
    return acceptedAnswers.isNotEmpty ? acceptedAnswers.first : '';
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'chapterId': chapterId,
        'type': type.name,
        'prompt': prompt.toJson(),
        'options': options.map((e) => e.toJson()).toList(),
        'correctOptionIndex': correctOptionIndex,
        'acceptedAnswers': acceptedAnswers,
        'explanation': explanation.toJson(),
        'marks': marks,
        'isCustom': isCustom,
      };

  factory ExamQuestion.fromJson(Map<String, dynamic> json) {
    final typeName = json['type'] as String? ?? 'mcq';
    final QuestionType parsedType;
    if (typeName == 'fillBlank') {
      parsedType = QuestionType.fillBlank;
    } else if (typeName == 'trueFalse') {
      parsedType = QuestionType.trueFalse;
    } else {
      parsedType = QuestionType.mcq;
    }
    final rawOptions = (json['options'] as List<dynamic>? ?? []);
    final rawAnswers = (json['acceptedAnswers'] as List<dynamic>? ?? []);
    return ExamQuestion(
      id: json['id'] as String? ?? '',
      courseId: json['courseId'] as String? ?? 'basic',
      chapterId: json['chapterId'] as String? ?? '',
      type: parsedType,
      prompt: BilingualText.fromJson(
        Map<String, dynamic>.from(json['prompt'] as Map? ?? {}),
      ),
      options: rawOptions
          .map((e) => BilingualText.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      correctOptionIndex: (json['correctOptionIndex'] as num?)?.toInt() ?? 0,
      acceptedAnswers: rawAnswers.map((e) => e.toString()).toList(),
      explanation: BilingualText.fromJson(
        Map<String, dynamic>.from(json['explanation'] as Map? ?? {}),
      ),
      marks: (json['marks'] as num?)?.toInt() ?? 1,
      isCustom: json['isCustom'] as bool? ?? true,
    );
  }
}

class Chapter {
  final String id;
  final String courseId;
  final int number;
  final BilingualText title;
  final BilingualText summary;
  final BilingualText? introduction;
  final int durationMinutes;
  final List<NoteSection> notes;
  final List<TermDefinition> terminology;
  final List<NoteTable> comparisonTables;
  final List<NoteDiagram> diagrams;
  final List<BilingualText> summaryPoints;
  final List<String> shortcuts;
  final List<PracticalTask> practicals;
  final List<ProjectTask> projects;
  final List<PracticalQuestion> practicalQuestions;
  final List<ExamQuestion> questions;
  final List<ShortQuestion> shortQuestions;
  final List<LongQuestion> longQuestions;

  const Chapter({
    required this.id,
    required this.courseId,
    required this.number,
    required this.title,
    required this.summary,
    this.introduction,
    this.durationMinutes = 60,
    required this.notes,
    this.terminology = const [],
    this.comparisonTables = const [],
    this.diagrams = const [],
    this.summaryPoints = const [],
    this.shortcuts = const [],
    this.practicals = const [],
    this.projects = const [],
    this.practicalQuestions = const [],
    required this.questions,
    this.shortQuestions = const [],
    this.longQuestions = const [],
  });

  List<ExamQuestion> get mcqQuestions =>
      questions.where((q) => q.type == QuestionType.mcq).toList();

  List<ExamQuestion> get fillBlankQuestions =>
      questions.where((q) => q.type == QuestionType.fillBlank).toList();

  List<ExamQuestion> get trueFalseQuestions =>
      questions.where((q) => q.type == QuestionType.trueFalse).toList();
}

class Course {
  final String id;
  final String code;
  final String name;
  final BilingualText subtitle;
  final BilingualText levelLabel;
  final BilingualText duration;
  final BilingualText description;
  final IconData icon;
  final List<Chapter> chapters;

  const Course({
    required this.id,
    required this.code,
    required this.name,
    required this.subtitle,
    required this.levelLabel,
    required this.duration,
    required this.description,
    required this.icon,
    required this.chapters,
  });

  int get totalNoteSections =>
      chapters.fold(0, (sum, c) => sum + c.notes.length);

  int get totalQuestions =>
      chapters.fold(0, (sum, c) => sum + c.questions.length);

  int get totalMcq =>
      chapters.fold(0, (sum, c) => sum + c.mcqQuestions.length);

  int get totalFillBlanks =>
      chapters.fold(0, (sum, c) => sum + c.fillBlankQuestions.length);

  int get totalTrueFalse =>
      chapters.fold(0, (sum, c) => sum + c.trueFalseQuestions.length);

  int get totalPracticals =>
      chapters.fold(0, (sum, c) => sum + c.practicals.length);

  int get totalProjects =>
      chapters.fold(0, (sum, c) => sum + c.projects.length);

  int get totalPracticalQuestions =>
      chapters.fold(0, (sum, c) => sum + c.practicalQuestions.length);

  int get totalShortQuestions =>
      chapters.fold(0, (sum, c) => sum + c.shortQuestions.length);

  int get totalLongQuestions =>
      chapters.fold(0, (sum, c) => sum + c.longQuestions.length);
}

class ExamAnswerDetail {
  final String questionId;
  final String promptHi;
  final String promptEn;
  final String userAnswer;
  final String correctAnswer;
  final String userAnswerHi;
  final String userAnswerEn;
  final String correctAnswerHi;
  final String correctAnswerEn;
  final String explanationHi;
  final String explanationEn;
  final bool correct;
  final bool skipped;
  final int marksAwarded;
  final int maxMarks;

  const ExamAnswerDetail({
    required this.questionId,
    required this.promptHi,
    required this.promptEn,
    required this.userAnswer,
    required this.correctAnswer,
    this.userAnswerHi = '',
    this.userAnswerEn = '',
    this.correctAnswerHi = '',
    this.correctAnswerEn = '',
    required this.explanationHi,
    required this.explanationEn,
    required this.correct,
    required this.skipped,
    required this.marksAwarded,
    required this.maxMarks,
  });

  String resolveUserAnswer(bool hindi) {
    final localized = hindi ? userAnswerHi : userAnswerEn;
    return localized.isNotEmpty ? localized : userAnswer;
  }

  String resolveCorrectAnswer(bool hindi) {
    final localized = hindi ? correctAnswerHi : correctAnswerEn;
    return localized.isNotEmpty ? localized : correctAnswer;
  }

  Map<String, dynamic> toJson() => {
        'questionId': questionId,
        'promptHi': promptHi,
        'promptEn': promptEn,
        'userAnswer': userAnswer,
        'correctAnswer': correctAnswer,
        if (userAnswerHi.isNotEmpty) 'userAnswerHi': userAnswerHi,
        if (userAnswerEn.isNotEmpty) 'userAnswerEn': userAnswerEn,
        if (correctAnswerHi.isNotEmpty) 'correctAnswerHi': correctAnswerHi,
        if (correctAnswerEn.isNotEmpty) 'correctAnswerEn': correctAnswerEn,
        'explanationHi': explanationHi,
        'explanationEn': explanationEn,
        'correct': correct,
        'skipped': skipped,
        'marksAwarded': marksAwarded,
        'maxMarks': maxMarks,
      };

  factory ExamAnswerDetail.fromJson(Map<String, dynamic> json) =>
      ExamAnswerDetail(
        questionId: json['questionId'] as String? ?? '',
        promptHi: json['promptHi'] as String? ?? '',
        promptEn: json['promptEn'] as String? ?? '',
        userAnswer: json['userAnswer'] as String? ?? '',
        correctAnswer: json['correctAnswer'] as String? ?? '',
        userAnswerHi: json['userAnswerHi'] as String? ?? '',
        userAnswerEn: json['userAnswerEn'] as String? ?? '',
        correctAnswerHi: json['correctAnswerHi'] as String? ?? '',
        correctAnswerEn: json['correctAnswerEn'] as String? ?? '',
        explanationHi: json['explanationHi'] as String? ?? '',
        explanationEn: json['explanationEn'] as String? ?? '',
        correct: json['correct'] as bool? ?? false,
        skipped: json['skipped'] as bool? ?? false,
        marksAwarded: (json['marksAwarded'] as num?)?.toInt() ?? 0,
        maxMarks: (json['maxMarks'] as num?)?.toInt() ?? 1,
      );
}

class ExamResult {
  final String id;
  final String courseId;
  final String? chapterId;
  final String title;
  final String studentName;
  final DateTime completedAt;
  final int durationSeconds;
  final int totalQuestions;
  final int correctCount;
  final int wrongCount;
  final int skippedCount;
  final int marksObtained;
  final int totalMarks;
  final double percentage;
  final String grade;
  final bool passed;
  final List<ExamAnswerDetail> details;

  const ExamResult({
    required this.id,
    required this.courseId,
    this.chapterId,
    required this.title,
    required this.studentName,
    required this.completedAt,
    required this.durationSeconds,
    required this.totalQuestions,
    required this.correctCount,
    required this.wrongCount,
    required this.skippedCount,
    required this.marksObtained,
    required this.totalMarks,
    required this.percentage,
    required this.grade,
    required this.passed,
    this.details = const [],
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'chapterId': chapterId,
        'title': title,
        'studentName': studentName,
        'completedAt': completedAt.toIso8601String(),
        'durationSeconds': durationSeconds,
        'totalQuestions': totalQuestions,
        'correctCount': correctCount,
        'wrongCount': wrongCount,
        'skippedCount': skippedCount,
        'marksObtained': marksObtained,
        'totalMarks': totalMarks,
        'percentage': percentage,
        'grade': grade,
        'passed': passed,
        'details': details.map((d) => d.toJson()).toList(),
      };

  factory ExamResult.fromJson(Map<String, dynamic> json) {
    final rawDetails = (json['details'] as List<dynamic>? ?? []);
    return ExamResult(
      id: json['id'] as String? ?? '',
      courseId: json['courseId'] as String? ?? 'basic',
      chapterId: json['chapterId'] as String?,
      title: json['title'] as String? ?? 'Exam',
      studentName: json['studentName'] as String? ?? 'Student',
      completedAt: DateTime.tryParse(json['completedAt'] as String? ?? '') ??
          DateTime.now(),
      durationSeconds: (json['durationSeconds'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      correctCount: (json['correctCount'] as num?)?.toInt() ?? 0,
      wrongCount: (json['wrongCount'] as num?)?.toInt() ?? 0,
      skippedCount: (json['skippedCount'] as num?)?.toInt() ?? 0,
      marksObtained: (json['marksObtained'] as num?)?.toInt() ?? 0,
      totalMarks: (json['totalMarks'] as num?)?.toInt() ?? 0,
      percentage: (json['percentage'] as num?)?.toDouble() ?? 0,
      grade: json['grade'] as String? ?? 'F',
      passed: json['passed'] as bool? ?? false,
      details: rawDetails
          .map((d) => ExamAnswerDetail.fromJson(Map<String, dynamic>.from(d as Map)))
          .toList(),
    );
  }
}

class StudentRecord {
  final String id;
  final String name;
  final String rollNumber;
  final String courseId;
  final int presentDays;
  final int totalDays;

  const StudentRecord({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.courseId,
    this.presentDays = 0,
    this.totalDays = 0,
  });

  double get attendancePercent =>
      totalDays == 0 ? 0 : (presentDays / totalDays) * 100;

  StudentRecord copyWith({
    String? name,
    String? rollNumber,
    String? courseId,
    int? presentDays,
    int? totalDays,
  }) {
    return StudentRecord(
      id: id,
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      courseId: courseId ?? this.courseId,
      presentDays: presentDays ?? this.presentDays,
      totalDays: totalDays ?? this.totalDays,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'rollNumber': rollNumber,
        'courseId': courseId,
        'presentDays': presentDays,
        'totalDays': totalDays,
      };

  factory StudentRecord.fromJson(Map<String, dynamic> json) => StudentRecord(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        rollNumber: json['rollNumber'] as String? ?? '',
        courseId: json['courseId'] as String? ?? 'basic',
        presentDays: (json['presentDays'] as num?)?.toInt() ?? 0,
        totalDays: (json['totalDays'] as num?)?.toInt() ?? 0,
      );
}

class CustomNote {
  final String id;
  final String courseId;
  final String chapterId;
  final String title;
  final String body;
  final DateTime createdAt;

  const CustomNote({
    required this.id,
    required this.courseId,
    required this.chapterId,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'courseId': courseId,
        'chapterId': chapterId,
        'title': title,
        'body': body,
        'createdAt': createdAt.toIso8601String(),
      };

  factory CustomNote.fromJson(Map<String, dynamic> json) => CustomNote(
        id: json['id'] as String? ?? '',
        courseId: json['courseId'] as String? ?? 'basic',
        chapterId: json['chapterId'] as String? ?? '',
        title: json['title'] as String? ?? '',
        body: json['body'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class DiagnosticCheck {
  final String label;
  final bool passed;
  final String detail;

  const DiagnosticCheck({
    required this.label,
    required this.passed,
    required this.detail,
  });
}

/// Shared True/False bilingual option pair for clean consistency across all 36 chapters.
const List<BilingualText> trueFalseOptions = [
  BilingualText(hi: 'सही (True)', en: 'True'),
  BilingualText(hi: 'गलत (False)', en: 'False'),
];
