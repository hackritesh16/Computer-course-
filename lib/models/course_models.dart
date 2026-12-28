import 'package:flutter/material.dart';

class BilingualText {
  final String hi;
  final String en;

  const BilingualText({required this.hi, required this.en});

  String resolve(bool hindi) => hindi ? hi : en;

  Map<String, dynamic> toJson() => {'hi': hi, 'en': en};

  factory BilingualText.fromJson(Map<String, dynamic> json) => BilingualText(
        hi: json['hi'] as String? ?? '',
        en: json['en'] as String? ?? '',
      );
}

class NoteSection {
  final BilingualText heading;
  final BilingualText content;
  final List<BilingualText> keyPoints;
  final String? codeSnippet;

  const NoteSection({
    required this.heading,
    required this.content,
    this.keyPoints = const [],
    this.codeSnippet,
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

enum QuestionType { mcq, fillBlank }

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

  bool isCorrect(dynamic answer) {
    if (type == QuestionType.mcq) {
      return answer is int && answer == correctOptionIndex;
    }
    if (answer is! String) return false;
    final normalized = answer.trim().toLowerCase();
    if (normalized.isEmpty) return false;
    return acceptedAnswers.any((a) => a.trim().toLowerCase() == normalized);
  }

  String formattedCorrectAnswer(bool hindi) {
    if (type == QuestionType.mcq) {
      if (correctOptionIndex >= 0 && correctOptionIndex < options.length) {
        return options[correctOptionIndex].resolve(hindi);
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
    final parsedType = typeName == 'fillBlank' ? QuestionType.fillBlank : QuestionType.mcq;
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
  final int durationMinutes;
  final List<NoteSection> notes;
  final List<String> shortcuts;
  final List<PracticalTask> practicals;
  final List<ProjectTask> projects;
  final List<ExamQuestion> questions;
  final List<ShortQuestion> shortQuestions;
  final List<LongQuestion> longQuestions;

  const Chapter({
    required this.id,
    required this.courseId,
    required this.number,
    required this.title,
    required this.summary,
    this.durationMinutes = 35,
    required this.notes,
    this.shortcuts = const [],
    this.practicals = const [],
    this.projects = const [],
    required this.questions,
    this.shortQuestions = const [],
    this.longQuestions = const [],
  });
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

  int get totalQuestions =>
      chapters.fold(0, (sum, c) => sum + c.questions.length);

  int get totalPracticals =>
      chapters.fold(0, (sum, c) => sum + c.practicals.length);

  int get totalProjects =>
      chapters.fold(0, (sum, c) => sum + c.projects.length);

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
    required this.explanationHi,
    required this.explanationEn,
    required this.correct,
    required this.skipped,
    required this.marksAwarded,
    required this.maxMarks,
  });

  Map<String, dynamic> toJson() => {
        'questionId': questionId,
        'promptHi': promptHi,
        'promptEn': promptEn,
        'userAnswer': userAnswer,
        'correctAnswer': correctAnswer,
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
