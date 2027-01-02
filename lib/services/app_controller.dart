import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';

class SavedTopicEntry {
  final Course course;
  final Chapter chapter;
  final NoteSection section;
  final String topicKey;
  final int index;

  const SavedTopicEntry({
    required this.course,
    required this.chapter,
    required this.section,
    required this.topicKey,
    required this.index,
  });
}

class _ParsedAppState {
  final bool hindi;
  final LearningStyle learningStyle;
  final double fontScale;
  final bool teacherMode;
  final String studentName;
  final String rollNumber;
  final String activeCourseId;
  final String? lastOpenedChapterId;
  final Set<String> completedChapterIds;
  final Set<String> bookmarkedChapterIds;
  final Set<String> bookmarkedTopicIds;
  final Set<String> wrongQuestionIds;
  final Set<String> completedPracticalIds;
  final Set<String> completedProjectIds;
  final List<ExamResult> examResults;
  final List<StudentRecord> students;
  final List<CustomNote> customNotes;
  final List<ExamQuestion> customQuestions;
  final DateTime? lastBackupAt;

  const _ParsedAppState({
    required this.hindi,
    required this.learningStyle,
    required this.fontScale,
    required this.teacherMode,
    required this.studentName,
    required this.rollNumber,
    required this.activeCourseId,
    required this.lastOpenedChapterId,
    required this.completedChapterIds,
    required this.bookmarkedChapterIds,
    required this.bookmarkedTopicIds,
    required this.wrongQuestionIds,
    required this.completedPracticalIds,
    required this.completedProjectIds,
    required this.examResults,
    required this.students,
    required this.customNotes,
    required this.customQuestions,
    required this.lastBackupAt,
  });
}

class AppController extends ChangeNotifier {
  static const _storageKey = 'computer_course_state_v2';
  static const int backupSchemaVersion = 2;
  static const double minFontScale = 0.85;
  static const double maxFontScale = 1.35;

  static int _idSeq = 0;
  static String generateId(String prefix) =>
      '${prefix}_${DateTime.now().microsecondsSinceEpoch}_${++_idSeq}';
  static String _nextId(String prefix) => generateId(prefix);

  bool hindi = true;
  LearningStyle learningStyle = LearningStyle.simple;
  double fontScale = 1.0;
  bool teacherMode = false;
  int selectedTab = 0;

  String studentName = 'Student';
  String rollNumber = 'CC-101';
  String activeCourseId = 'basic';
  String? lastOpenedChapterId;

  Set<String> completedChapterIds = {};
  Set<String> bookmarkedChapterIds = {};
  Set<String> bookmarkedTopicIds = {};
  Set<String> wrongQuestionIds = {};
  Set<String> completedPracticalIds = {};
  Set<String> completedProjectIds = {};

  List<ExamResult> examResults = [];
  List<StudentRecord> students = [];
  List<CustomNote> customNotes = [];
  List<ExamQuestion> customQuestions = [];

  DateTime? lastBackupAt;
  bool loaded = false;
  int lastLoadDurationMs = 0;
  int lastStorageBytes = 0;
  Future<void> _persistChain = Future.value();

  String tr(String hi, String en) => hindi ? hi : en;

  Future<void> init() async {
    final watch = Stopwatch()..start();
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw != null && raw.isNotEmpty) {
        lastStorageBytes = utf8.encode(raw).length;
        final map = jsonDecode(raw) as Map<String, dynamic>;
        _applyMap(map);
      } else {
        _seedDefaultStudents();
      }
    } catch (_) {
      _seedDefaultStudents();
    } finally {
      watch.stop();
      lastLoadDurationMs = watch.elapsedMilliseconds;
      loaded = true;
      notifyListeners();
    }
  }

  void _seedDefaultStudents() {
    if (students.isNotEmpty) return;
    students = const [
      StudentRecord(
        id: 'stu_1',
        name: 'Aarav Sharma',
        rollNumber: 'BCC-01',
        courseId: 'basic',
        presentDays: 18,
        totalDays: 20,
      ),
      StudentRecord(
        id: 'stu_2',
        name: 'Priya Verma',
        rollNumber: 'DCA-04',
        courseId: 'dca',
        presentDays: 21,
        totalDays: 24,
      ),
      StudentRecord(
        id: 'stu_3',
        name: 'Rohan Kumar',
        rollNumber: 'ADCA-02',
        courseId: 'adca',
        presentDays: 26,
        totalDays: 30,
      ),
    ];
  }

  Future<void> _persist() {
    final encoded = jsonEncode(exportStateMap());
    lastStorageBytes = utf8.encode(encoded).length;
    _persistChain = _persistChain.then((_) async {
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_storageKey, encoded);
      } catch (_) {
        // Keeps running smoothly in memory if storage is unavailable (e.g., tests).
      }
    });
    return _persistChain;
  }

  void setTab(int index) {
    if (selectedTab == index) return;
    selectedTab = index;
    notifyListeners();
  }

  void toggleLanguage() {
    hindi = !hindi;
    notifyListeners();
    _persist();
  }

  bool get isSimpleStyle => learningStyle == LearningStyle.simple;

  void setLearningStyle(LearningStyle style) {
    if (learningStyle == style) return;
    learningStyle = style;
    notifyListeners();
    _persist();
  }

  void toggleLearningStyle() {
    learningStyle = learningStyle == LearningStyle.simple
        ? LearningStyle.textbook
        : LearningStyle.simple;
    notifyListeners();
    _persist();
  }

  String textOf(BilingualText text) =>
      text.resolve(hindi, style: learningStyle);

  void setFontScale(double value) {
    final clamped = value.clamp(minFontScale, maxFontScale);
    if ((fontScale - clamped).abs() < 0.001) return;
    fontScale = double.parse(clamped.toStringAsFixed(2));
    notifyListeners();
    _persist();
  }

  void toggleRole() {
    teacherMode = !teacherMode;
    notifyListeners();
    _persist();
  }

  void updateProfile({
    required String name,
    required String roll,
    required String courseId,
  }) {
    studentName = name.trim().isEmpty ? 'Student' : name.trim();
    rollNumber = roll.trim().isEmpty ? 'CC-101' : roll.trim();
    activeCourseId =
        CourseCatalog.byId(courseId) != null ? courseId : 'basic';
    notifyListeners();
    _persist();
  }

  void markChapterOpened(String courseId, String chapterId) {
    activeCourseId =
        CourseCatalog.byId(courseId) != null ? courseId : activeCourseId;
    lastOpenedChapterId = chapterId;
    notifyListeners();
    _persist();
  }

  bool isChapterCompleted(String chapterId) =>
      completedChapterIds.contains(chapterId);

  void toggleChapterCompleted(String chapterId) {
    if (!completedChapterIds.add(chapterId)) {
      completedChapterIds.remove(chapterId);
    }
    notifyListeners();
    _persist();
  }

  bool isBookmarked(String chapterId) =>
      bookmarkedChapterIds.contains(chapterId);

  void toggleBookmark(String chapterId) {
    if (!bookmarkedChapterIds.add(chapterId)) {
      bookmarkedChapterIds.remove(chapterId);
    }
    notifyListeners();
    _persist();
  }

  bool isTopicBookmarked(String topicKey) =>
      bookmarkedTopicIds.contains(topicKey);

  void toggleTopicBookmark(String topicKey) {
    if (!bookmarkedTopicIds.add(topicKey)) {
      bookmarkedTopicIds.remove(topicKey);
    }
    notifyListeners();
    _persist();
  }

  bool isWrongQuestion(String questionId) =>
      wrongQuestionIds.contains(questionId);

  bool isPracticalCompleted(String id) => completedPracticalIds.contains(id);

  void togglePracticalCompleted(String id) {
    if (!completedPracticalIds.add(id)) {
      completedPracticalIds.remove(id);
    }
    notifyListeners();
    _persist();
  }

  bool isProjectCompleted(String id) => completedProjectIds.contains(id);

  void toggleProjectCompleted(String id) {
    if (!completedProjectIds.add(id)) {
      completedProjectIds.remove(id);
    }
    notifyListeners();
    _persist();
  }

  int completedCountForCourse(Course course) =>
      course.chapters.where((c) => completedChapterIds.contains(c.id)).length;

  double courseProgress(Course course) =>
      course.chapters.isEmpty
          ? 0
          : completedCountForCourse(course) / course.chapters.length;

  int get totalChaptersCount =>
      CourseCatalog.courses.fold(0, (sum, c) => sum + c.chapters.length);

  int get validCompletedChaptersCount {
    int count = 0;
    for (final course in CourseCatalog.courses) {
      for (final chapter in course.chapters) {
        if (completedChapterIds.contains(chapter.id)) count++;
      }
    }
    return count;
  }

  double get overallProgress {
    final total = totalChaptersCount;
    if (total == 0) return 0;
    return (validCompletedChaptersCount / total).clamp(0.0, 1.0);
  }

  List<SavedTopicEntry> get bookmarkedTopics {
    final results = <SavedTopicEntry>[];
    for (final course in CourseCatalog.courses) {
      for (final chapter in course.chapters) {
        for (int i = 0; i < chapter.notes.length; i++) {
          final section = chapter.notes[i];
          final topicKey = section.id ?? '${chapter.id}_t${i + 1}';
          if (bookmarkedTopicIds.contains(topicKey)) {
            results.add(
              SavedTopicEntry(
                course: course,
                chapter: chapter,
                section: section,
                topicKey: topicKey,
                index: i,
              ),
            );
          }
        }
      }
    }
    return results;
  }

  List<ExamQuestion> get wrongQuestions {
    if (wrongQuestionIds.isEmpty) return const [];
    return allQuestions
        .where((q) => wrongQuestionIds.contains(q.id))
        .toList();
  }

  double get averageExamScore {
    if (examResults.isEmpty) return 0;
    final total =
        examResults.fold<double>(0, (sum, r) => sum + r.percentage);
    return total / examResults.length;
  }

  int get passedExamsCount => examResults.where((r) => r.passed).length;

  void saveExamResult(ExamResult result) {
    examResults.insert(0, result);
    if (examResults.length > 100) {
      examResults = examResults.sublist(0, 100);
    }
    for (final detail in result.details) {
      if (detail.correct) {
        wrongQuestionIds.remove(detail.questionId);
      } else if (!detail.skipped) {
        wrongQuestionIds.add(detail.questionId);
      }
    }
    notifyListeners();
    _persist();
  }

  void deleteExamResult(String resultId) {
    examResults.removeWhere((r) => r.id == resultId);
    notifyListeners();
    _persist();
  }

  // Teacher tools
  void addStudent({
    required String name,
    required String rollNumber,
    required String courseId,
  }) {
    students.add(
      StudentRecord(
        id: _nextId('stu'),
        name: name.trim(),
        rollNumber: rollNumber.trim(),
        courseId: CourseCatalog.byId(courseId) != null ? courseId : 'basic',
      ),
    );
    notifyListeners();
    _persist();
  }

  void markAttendance(String studentId, {required bool present}) {
    final idx = students.indexWhere((s) => s.id == studentId);
    if (idx == -1) return;
    final s = students[idx];
    students[idx] = s.copyWith(
      presentDays: s.presentDays + (present ? 1 : 0),
      totalDays: s.totalDays + 1,
    );
    notifyListeners();
    _persist();
  }

  void removeStudent(String studentId) {
    students.removeWhere((s) => s.id == studentId);
    notifyListeners();
    _persist();
  }

  void addCustomNote({
    required String courseId,
    required String chapterId,
    required String title,
    required String body,
  }) {
    customNotes.insert(
      0,
      CustomNote(
        id: _nextId('note'),
        courseId: courseId,
        chapterId: chapterId,
        title: title.trim(),
        body: body.trim(),
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
    _persist();
  }

  void deleteCustomNote(String noteId) {
    customNotes.removeWhere((n) => n.id == noteId);
    notifyListeners();
    _persist();
  }

  List<CustomNote> notesForChapter(String chapterId) =>
      customNotes.where((n) => n.chapterId == chapterId).toList();

  void addCustomQuestion(ExamQuestion question) {
    customQuestions.add(question);
    notifyListeners();
    _persist();
  }

  void deleteCustomQuestion(String questionId) {
    customQuestions.removeWhere((q) => q.id == questionId);
    notifyListeners();
    _persist();
  }

  List<ExamQuestion> questionsForChapter(Chapter chapter) => [
        ...chapter.questions,
        ...customQuestions.where((q) => q.chapterId == chapter.id),
      ];

  List<ExamQuestion> questionsForCourse(Course course) => [
        for (final c in course.chapters) ...c.questions,
        ...customQuestions.where((q) => q.courseId == course.id),
      ];

  List<ExamQuestion> get allQuestions => [
        for (final course in CourseCatalog.courses)
          for (final chapter in course.chapters) ...chapter.questions,
        ...customQuestions,
      ];

  // Phase 6: Backup & Restore
  Map<String, dynamic> exportStateMap() => {
        'schemaVersion': backupSchemaVersion,
        'exportedAt': DateTime.now().toIso8601String(),
        'hindi': hindi,
        'learningStyle': learningStyle.name,
        'fontScale': fontScale,
        'teacherMode': teacherMode,
        'studentName': studentName,
        'rollNumber': rollNumber,
        'activeCourseId': activeCourseId,
        'lastOpenedChapterId': lastOpenedChapterId,
        'completedChapterIds': completedChapterIds.toList(),
        'bookmarkedChapterIds': bookmarkedChapterIds.toList(),
        'bookmarkedTopicIds': bookmarkedTopicIds.toList(),
        'wrongQuestionIds': wrongQuestionIds.toList(),
        'completedPracticalIds': completedPracticalIds.toList(),
        'completedProjectIds': completedProjectIds.toList(),
        'examResults': examResults.map((e) => e.toJson()).toList(),
        'students': students.map((e) => e.toJson()).toList(),
        'customNotes': customNotes.map((e) => e.toJson()).toList(),
        'customQuestions': customQuestions.map((e) => e.toJson()).toList(),
        'lastBackupAt': lastBackupAt?.toIso8601String(),
      };

  String createBackupJson() {
    lastBackupAt = DateTime.now();
    final jsonText =
        const JsonEncoder.withIndent('  ').convert(exportStateMap());
    notifyListeners();
    _persist();
    return jsonText;
  }

  String? restoreFromBackupJson(String jsonText) {
    try {
      final decoded = jsonDecode(jsonText);
      if (decoded is! Map<String, dynamic>) {
        return tr(
          'अमान्य बैकअप प्रारूप। JSON ऑब्जेक्ट अपेक्षित है।',
          'Invalid backup format. Expected a JSON object.',
        );
      }
      final version = (decoded['schemaVersion'] as num?)?.toInt();
      if (version == null || version < 1 || version > backupSchemaVersion) {
        return tr(
          'असमर्थित बैकअप वर्ज़न।',
          'Unsupported backup schema version.',
        );
      }
      final parsed = _parseMap(decoded);
      _commitState(parsed);
      lastBackupAt = DateTime.now();
      notifyListeners();
      _persist();
      return null;
    } catch (e) {
      return tr(
        'बैकअप पढ़ा नहीं जा सका: ${e.toString()}',
        'Could not parse backup JSON: ${e.toString()}',
      );
    }
  }

  _ParsedAppState _parseMap(Map<String, dynamic> map) {
    final styleName = map['learningStyle'] as String?;
    final rawCourseId = map['activeCourseId'] as String? ?? 'basic';
    final rawFontScale = (map['fontScale'] as num?)?.toDouble() ?? 1.0;

    return _ParsedAppState(
      hindi: map['hindi'] as bool? ?? true,
      learningStyle: styleName == 'textbook'
          ? LearningStyle.textbook
          : LearningStyle.simple,
      fontScale: double.parse(
        rawFontScale.clamp(minFontScale, maxFontScale).toStringAsFixed(2),
      ),
      teacherMode: map['teacherMode'] as bool? ?? false,
      studentName: map['studentName'] as String? ?? 'Student',
      rollNumber: map['rollNumber'] as String? ?? 'CC-101',
      activeCourseId:
          CourseCatalog.byId(rawCourseId) != null ? rawCourseId : 'basic',
      lastOpenedChapterId: map['lastOpenedChapterId'] as String?,
      completedChapterIds:
          ((map['completedChapterIds'] as List<dynamic>?) ?? [])
              .map((e) => e.toString())
              .toSet(),
      bookmarkedChapterIds:
          ((map['bookmarkedChapterIds'] as List<dynamic>?) ?? [])
              .map((e) => e.toString())
              .toSet(),
      bookmarkedTopicIds:
          ((map['bookmarkedTopicIds'] as List<dynamic>?) ?? [])
              .map((e) => e.toString())
              .toSet(),
      wrongQuestionIds: ((map['wrongQuestionIds'] as List<dynamic>?) ?? [])
          .map((e) => e.toString())
          .toSet(),
      completedPracticalIds:
          ((map['completedPracticalIds'] as List<dynamic>?) ?? [])
              .map((e) => e.toString())
              .toSet(),
      completedProjectIds:
          ((map['completedProjectIds'] as List<dynamic>?) ?? [])
              .map((e) => e.toString())
              .toSet(),
      examResults: ((map['examResults'] as List<dynamic>?) ?? [])
          .map((e) => ExamResult.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      students: ((map['students'] as List<dynamic>?) ?? [])
          .map(
            (e) => StudentRecord.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
      customNotes: ((map['customNotes'] as List<dynamic>?) ?? [])
          .map((e) => CustomNote.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
      customQuestions: ((map['customQuestions'] as List<dynamic>?) ?? [])
          .map(
            (e) => ExamQuestion.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList(),
      lastBackupAt: DateTime.tryParse(map['lastBackupAt'] as String? ?? ''),
    );
  }

  void _commitState(_ParsedAppState parsed) {
    hindi = parsed.hindi;
    learningStyle = parsed.learningStyle;
    fontScale = parsed.fontScale;
    teacherMode = parsed.teacherMode;
    studentName = parsed.studentName;
    rollNumber = parsed.rollNumber;
    activeCourseId = parsed.activeCourseId;
    lastOpenedChapterId = parsed.lastOpenedChapterId;
    completedChapterIds = parsed.completedChapterIds;
    bookmarkedChapterIds = parsed.bookmarkedChapterIds;
    bookmarkedTopicIds = parsed.bookmarkedTopicIds;
    wrongQuestionIds = parsed.wrongQuestionIds;
    completedPracticalIds = parsed.completedPracticalIds;
    completedProjectIds = parsed.completedProjectIds;
    examResults = parsed.examResults;
    students = parsed.students;
    customNotes = parsed.customNotes;
    customQuestions = parsed.customQuestions;
    lastBackupAt = parsed.lastBackupAt;
    if (students.isEmpty) {
      _seedDefaultStudents();
    }
  }

  void _applyMap(Map<String, dynamic> map) {
    _commitState(_parseMap(map));
  }

  Future<void> resetAllProgress() async {
    completedChapterIds.clear();
    bookmarkedChapterIds.clear();
    bookmarkedTopicIds.clear();
    wrongQuestionIds.clear();
    completedPracticalIds.clear();
    completedProjectIds.clear();
    examResults.clear();
    customNotes.clear();
    customQuestions.clear();
    lastOpenedChapterId = null;
    lastBackupAt = null;
    students.clear();
    _seedDefaultStudents();
    notifyListeners();
    await _persist();
  }

  // Phase 6: Offline Testing / Integrity Diagnostics
  List<DiagnosticCheck> runOfflineDiagnostics() {
    final checks = <DiagnosticCheck>[];
    final courses = CourseCatalog.courses;

    checks.add(
      DiagnosticCheck(
        label: tr('तीनों कोर्स लोड हैं', 'All 3 courses loaded'),
        passed: courses.length == 3,
        detail: '${courses.length} / 3',
      ),
    );

    final totalChapters = totalChaptersCount;
    checks.add(
      DiagnosticCheck(
        label: tr('कुल अध्याय (36 सिलेबस)', 'Total chapters (36 syllabus)'),
        passed: totalChapters == 36,
        detail: '$totalChapters chapters',
      ),
    );

    final missingNotes = courses
        .expand((c) => c.chapters)
        .where((ch) => ch.notes.length < 12)
        .length;
    checks.add(
      DiagnosticCheck(
        label: tr('सभी 36 अध्यायों में 12+ सबटॉपिक', '12+ subtopics per chapter'),
        passed: missingNotes == 0,
        detail: missingNotes == 0
            ? '${courses.fold(0, (s, c) => s + c.totalNoteSections)} topics'
            : '$missingNotes short',
      ),
    );

    final basic = CourseCatalog.byId('basic');
    final basicPracticals = basic?.totalPracticals ?? 0;
    checks.add(
      DiagnosticCheck(
        label: tr('Basic Course Practicals', 'Basic Course Practicals'),
        passed: basicPracticals >= 12,
        detail: '$basicPracticals labs',
      ),
    );

    final dca = CourseCatalog.byId('dca');
    final dcaPracticals = dca?.totalPracticals ?? 0;
    checks.add(
      DiagnosticCheck(
        label: tr('DCA Practicals उपलब्ध हैं', 'DCA Practicals available'),
        passed: dcaPracticals >= 12,
        detail: '$dcaPracticals labs',
      ),
    );

    final adca = CourseCatalog.byId('adca');
    final adcaProjects = adca?.totalProjects ?? 0;
    checks.add(
      DiagnosticCheck(
        label: tr('ADCA Projects उपलब्ध हैं', 'ADCA Projects available'),
        passed: adcaProjects >= 12,
        detail: '$adcaProjects projects',
      ),
    );

    final qCount = allQuestions.length;
    final brokenQ = allQuestions.where((q) {
      if (q.isChoiceQuestion) {
        final minOpts = q.type == QuestionType.mcq ? 4 : 2;
        return q.options.length < minOpts ||
            q.correctOptionIndex < 0 ||
            q.correctOptionIndex >= q.options.length;
      }
      return q.acceptedAnswers.isEmpty;
    }).length;
    checks.add(
      DiagnosticCheck(
        label: tr('Exam Question Bank वैधता (1440+)', 'Exam Question Bank (1440+)'),
        passed: qCount >= 1440 && brokenQ == 0,
        detail: '$qCount questions, $brokenQ invalid',
      ),
    );

    final ids = <String>{};
    int duplicates = 0;
    for (final q in allQuestions) {
      if (!ids.add(q.id)) duplicates++;
    }
    checks.add(
      DiagnosticCheck(
        label: tr('यूनिक Question IDs', 'Unique Question IDs'),
        passed: duplicates == 0,
        detail: duplicates == 0 ? '0 duplicates' : '$duplicates duplicates',
      ),
    );

    final allNoteSections =
        courses.expand((c) => c.chapters).expand((ch) => ch.notes).toList();
    final missingSimple =
        allNoteSections.where((n) => !n.content.hasSimpleStyle).length;
    checks.add(
      DiagnosticCheck(
        label: tr(
          'दोनों Learning Style (Simple + Textbook)',
          'Dual Learning Style coverage',
        ),
        passed: missingSimple == 0,
        detail: missingSimple == 0
            ? '${allNoteSections.length}/${allNoteSections.length} ready'
            : '$missingSimple missing',
      ),
    );

    bool backupRoundtripOk = false;
    int encodedBytes = lastStorageBytes;
    try {
      final raw = jsonEncode(exportStateMap());
      encodedBytes = utf8.encode(raw).length;
      final parsed = jsonDecode(raw) as Map<String, dynamic>;
      _parseMap(parsed);
      backupRoundtripOk = parsed['schemaVersion'] == backupSchemaVersion;
    } catch (_) {
      backupRoundtripOk = false;
    }
    checks.add(
      DiagnosticCheck(
        label: tr('JSON Backup सीरियलाइज़ेशन', 'JSON Backup serialization'),
        passed: backupRoundtripOk,
        detail: '${(encodedBytes / 1024).toStringAsFixed(2)} KB',
      ),
    );

    final progressOk = overallProgress >= 0.0 && overallProgress <= 1.0;
    checks.add(
      DiagnosticCheck(
        label: tr('प्रगति सीमा वैधता (0–100%)', 'Progress bounds check'),
        passed: progressOk,
        detail: '${(overallProgress * 100).round()}%',
      ),
    );

    return checks;
  }
}
