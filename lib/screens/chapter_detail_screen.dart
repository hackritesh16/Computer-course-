import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import 'exam_session_screen.dart';

class ChapterDetailScreen extends StatefulWidget {
  final Course course;
  final Chapter chapter;
  final AppController controller;

  const ChapterDetailScreen({
    super.key,
    required this.course,
    required this.chapter,
    required this.controller,
  });

  @override
  State<ChapterDetailScreen> createState() => _ChapterDetailScreenState();
}

class _ChapterDetailScreenState extends State<ChapterDetailScreen> {
  final Map<String, int> _practiceSelected = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.controller
          .markChapterOpened(widget.course.id, widget.chapter.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final chapter = widget.chapter;
    final hasLab = chapter.practicals.isNotEmpty || chapter.projects.isNotEmpty;

    return AnimatedBuilder(
      animation: c,
      builder: (context, _) {
        final hindi = c.hindi;
        final done = c.isChapterCompleted(chapter.id);
        final saved = c.isBookmarked(chapter.id);
        final accent = courseAccentColor(widget.course.id);

        final tabs = <Tab>[
          Tab(text: c.tr('नोट्स', 'Notes')),
          if (hasLab)
            Tab(
              text: chapter.projects.isNotEmpty
                  ? c.tr('प्रोजेक्ट', 'Projects')
                  : c.tr('प्रैक्टिकल', 'Practical'),
            ),
          Tab(text: c.tr('प्रश्न-उत्तर', 'Q&A')),
          Tab(text: c.tr('टेस्ट', 'Quiz')),
        ];

        final views = <Widget>[
          _notesTab(hindi, accent),
          if (hasLab) _labTab(hindi, accent),
          _qaTab(hindi, accent),
          _quizTab(hindi, accent),
        ];

        return DefaultTabController(
          length: tabs.length,
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                '${widget.course.name} • Ch ${chapter.number}',
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              ),
              actions: [
                IconButton(
                  tooltip: c.tr('बुकमार्क', 'Bookmark'),
                  icon: Icon(
                    saved ? Icons.bookmark : Icons.bookmark_border,
                    color: saved ? AppColors.goldLight : AppColors.muted,
                  ),
                  onPressed: () => c.toggleBookmark(chapter.id),
                ),
                IconButton(
                  icon: const Icon(Icons.language, color: AppColors.gold),
                  onPressed: c.toggleLanguage,
                ),
              ],
              bottom: TabBar(
                indicatorColor: accent,
                labelColor: accent,
                unselectedLabelColor: AppColors.muted,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
                tabs: tabs,
              ),
            ),
            body: TabBarView(children: views),
            bottomNavigationBar: SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: const BoxDecoration(
                  color: AppColors.navBar,
                  border: Border(top: BorderSide(color: Colors.white12)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                              done ? AppColors.success : AppColors.goldLight,
                          side: BorderSide(
                            color: done ? AppColors.success : AppColors.gold,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () => c.toggleChapterCompleted(chapter.id),
                        icon: Icon(
                          done ? Icons.check_circle : Icons.check_circle_outline,
                          size: 18,
                        ),
                        label: Text(
                          done
                              ? c.tr('पूर्ण ✓', 'Completed ✓')
                              : c.tr('पूर्ण चिह्नित करें', 'Mark Complete'),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        onPressed: () {
                          final pool = c.questionsForChapter(chapter);
                          final selected = ExamEngine.selectQuestions(
                            pool: pool,
                            maxCount: pool.length,
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ExamSessionScreen(
                                controller: c,
                                courseId: widget.course.id,
                                chapterId: chapter.id,
                                title:
                                    'Ch ${chapter.number}: ${chapter.title.resolve(hindi)}',
                                questions: selected,
                                timeLimitMinutes: 8,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.quiz, size: 18),
                        label: Text(
                          c.tr('चैप्टर टेस्ट दें', 'Take Chapter Quiz'),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _notesTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;
    final customNotes = c.notesForChapter(chapter.id);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: goldCardDecoration(radius: 18, borderOpacity: 0.35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                chapter.title.resolve(hindi),
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                chapter.summary.resolve(hindi),
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Icon(Icons.schedule, color: accent, size: 14),
                  const SizedBox(width: 5),
                  Text(
                    '${chapter.durationMinutes} min',
                    style: TextStyle(color: accent, fontSize: 11),
                  ),
                  const SizedBox(width: 14),
                  const Icon(Icons.wifi_off, color: AppColors.goldLight, size: 14),
                  const SizedBox(width: 5),
                  Text(
                    c.tr('ऑफलाइन उपलब्ध', 'Available Offline'),
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...chapter.notes.map(
          (note) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: goldCardDecoration(radius: 16, borderOpacity: 0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.heading.resolve(hindi),
                  style: TextStyle(
                    color: accent,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  note.content.resolve(hindi),
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.55,
                    color: AppColors.textPrimary,
                  ),
                ),
                if (note.codeSnippet != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: SelectableText(
                      note.codeSnippet!,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11.5,
                        color: AppColors.goldLight,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
                if (note.keyPoints.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  ...note.keyPoints.map(
                    (kp) => Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '•  ',
                            style: TextStyle(
                              color: accent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              kp.resolve(hindi),
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 12,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (chapter.shortcuts.isNotEmpty) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: goldCardDecoration(radius: 16, borderOpacity: 0.25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.tr('महत्वपूर्ण शॉर्टकट्स / तथ्य', 'Key Shortcuts & Facts'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: chapter.shortcuts
                      .map(
                        (s) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.gold.withOpacity(.13),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.gold.withOpacity(.28),
                            ),
                          ),
                          child: Text(
                            s,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
        ],
        if (customNotes.isNotEmpty || c.teacherMode) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                c.tr('शिक्षक / व्यक्तिगत नोट्स', 'Teacher & Custom Notes'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (c.teacherMode)
                TextButton.icon(
                  onPressed: () => _showAddNoteDialog(context),
                  icon: const Icon(Icons.add, size: 16, color: AppColors.gold),
                  label: Text(
                    c.tr('जोड़ें', 'Add'),
                    style: const TextStyle(color: AppColors.gold),
                  ),
                ),
            ],
          ),
          ...customNotes.map(
            (n) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: goldCardDecoration(radius: 14, borderOpacity: 0.3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          n.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.goldLight,
                          ),
                        ),
                      ),
                      if (c.teacherMode)
                        IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            size: 18,
                            color: AppColors.danger,
                          ),
                          onPressed: () => c.deleteCustomNote(n.id),
                        ),
                    ],
                  ),
                  Text(
                    n.body,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textPrimary,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _labTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...chapter.practicals.map((p) {
          final done = c.isPracticalCompleted(p.id);
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: goldCardDecoration(radius: 18, borderOpacity: 0.28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.build_circle, color: accent, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        p.title.resolve(hindi),
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${p.toolName} • ${p.duration}',
                  style: TextStyle(color: accent, fontSize: 11),
                ),
                const SizedBox(height: 8),
                Text(
                  p.objective.resolve(hindi),
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  c.tr('चरण-दर-चरण विधि:', 'Step-by-Step Procedure:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 6),
                ...p.steps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${e.key + 1}.  ',
                              style: TextStyle(
                                color: accent,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                e.value.resolve(hindi),
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(.10),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${c.tr('अपेक्षित परिणाम', 'Expected Output')}: ${p.expectedOutput.resolve(hindi)}',
                    style: const TextStyle(
                      color: AppColors.success,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: done ? AppColors.success : accent,
                      side: BorderSide(color: done ? AppColors.success : accent),
                    ),
                    onPressed: () => c.togglePracticalCompleted(p.id),
                    icon: Icon(
                      done ? Icons.check_circle : Icons.radio_button_unchecked,
                      size: 18,
                    ),
                    label: Text(
                      done
                          ? c.tr('प्रैक्टिकल पूर्ण ✓', 'Practical Completed ✓')
                          : c.tr('प्रैक्टिकल पूर्ण चिह्नित करें', 'Mark Practical Done'),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
        ...chapter.projects.map((pr) {
          final done = c.isProjectCompleted(pr.id);
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: goldCardDecoration(radius: 18, borderOpacity: 0.30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.rocket_launch, color: accent, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        pr.title.resolve(hindi),
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  '${pr.difficulty} • ${pr.estimatedHours}',
                  style: TextStyle(color: accent, fontSize: 11),
                ),
                const SizedBox(height: 8),
                Text(
                  pr.summary.resolve(hindi),
                  style: const TextStyle(color: AppColors.muted, fontSize: 12.5),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: pr.technologies
                      .map(
                        (t) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withOpacity(.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            t,
                            style: TextStyle(
                              color: accent,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                Text(
                  c.tr('डिलीवरेबल्स:', 'Deliverables:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 5),
                ...pr.deliverables.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      '• ${d.resolve(hindi)}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  c.tr('निर्माण चरण:', 'Implementation Steps:'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                    color: AppColors.goldLight,
                  ),
                ),
                const SizedBox(height: 5),
                ...pr.steps.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          '${e.key + 1}. ${e.value.resolve(hindi)}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                    ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: done ? AppColors.success : accent,
                      side: BorderSide(color: done ? AppColors.success : accent),
                    ),
                    onPressed: () => c.toggleProjectCompleted(pr.id),
                    icon: Icon(
                      done ? Icons.check_circle : Icons.radio_button_unchecked,
                      size: 18,
                    ),
                    label: Text(
                      done
                          ? c.tr('प्रोजेक्ट पूर्ण ✓', 'Project Completed ✓')
                          : c.tr('प्रोजेक्ट पूर्ण चिह्नित करें', 'Mark Project Done'),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _qaTab(bool hindi, Color accent) {
    final c = widget.controller;
    final chapter = widget.chapter;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          c.tr('लघु उत्तरीय प्रश्न (Short Q&A)', 'Short Questions'),
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ...chapter.shortQuestions.asMap().entries.map(
              (entry) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: goldCardDecoration(radius: 14, borderOpacity: 0.2),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                  childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  title: Text(
                    'Q${entry.key + 1}. ${entry.value.question.resolve(hindi)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${entry.value.marks} ${c.tr('अंक', 'Marks')}',
                    style: TextStyle(color: accent, fontSize: 10),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        entry.value.answer.resolve(hindi),
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12.5,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: 16),
        Text(
          c.tr('दीर्घ उत्तरीय प्रश्न (Long Q&A)', 'Long Questions'),
          style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ...chapter.longQuestions.asMap().entries.map(
              (entry) => Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: goldCardDecoration(radius: 14, borderOpacity: 0.25),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                  childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  title: Text(
                    'L${entry.key + 1}. ${entry.value.question.resolve(hindi)}',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${entry.value.marks} ${c.tr('अंक', 'Marks')}',
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontSize: 10,
                    ),
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        entry.value.outlineAnswer.resolve(hindi),
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12.5,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      ],
    );
  }

  Widget _quizTab(bool hindi, Color accent) {
    final c = widget.controller;
    final questions = c.questionsForChapter(widget.chapter);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: goldCardDecoration(radius: 14, borderOpacity: 0.28),
          child: Text(
            c.tr(
              'त्वरित अभ्यास: उत्तर पर टैप करके तुरंत सही उत्तर और व्याख्या देखें। ग्रेड और टाइमर वाले परीक्षा के लिए नीचे "चैप्टर टेस्ट दें" दबाएँ।',
              'Instant Practice: tap an option to check immediately with explanation. Tap "Take Chapter Quiz" below for a timed graded exam.',
            ),
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11.5,
              height: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...questions.asMap().entries.map((entry) {
          final q = entry.value;
          final picked = _practiceSelected[q.id];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: goldCardDecoration(radius: 16, borderOpacity: 0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Q${entry.key + 1}. ${q.prompt.resolve(hindi)}',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                if (q.type == QuestionType.mcq)
                  ...q.options.asMap().entries.map((opt) {
                    final isSelected = picked == opt.key;
                    final isAnswer = opt.key == q.correctOptionIndex;
                    Color borderColor = Colors.white12;
                    Color bg = AppColors.surfaceElevated;
                    if (picked != null) {
                      if (isAnswer) {
                        borderColor = AppColors.success;
                        bg = AppColors.success.withOpacity(.14);
                      } else if (isSelected) {
                        borderColor = AppColors.danger;
                        bg = AppColors.danger.withOpacity(.14);
                      }
                    }
                    return Container(
                      margin: const EdgeInsets.only(bottom: 7),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: borderColor),
                      ),
                      child: ListTile(
                        dense: true,
                        title: Text(
                          opt.value.resolve(hindi),
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        onTap: () =>
                            setState(() => _practiceSelected[q.id] = opt.key),
                      ),
                    );
                  })
                else
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(.10),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${c.tr('उत्तर', 'Answer')}: ${q.formattedCorrectAnswer(hindi)}',
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                if (picked != null || q.type == QuestionType.fillBlank) ...[
                  const SizedBox(height: 6),
                  Text(
                    q.explanation.resolve(hindi),
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 11.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  void _showAddNoteDialog(BuildContext context) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    final c = widget.controller;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(c.tr('नया नोट जोड़ें', 'Add Teacher Note')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                labelText: c.tr('शीर्षक', 'Title'),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: bodyCtrl,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: c.tr('विवरण', 'Note content'),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('रद्द करें', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              if (titleCtrl.text.trim().isNotEmpty &&
                  bodyCtrl.text.trim().isNotEmpty) {
                c.addCustomNote(
                  courseId: widget.course.id,
                  chapterId: widget.chapter.id,
                  title: titleCtrl.text,
                  body: bodyCtrl.text,
                );
              }
              Navigator.pop(ctx);
            },
            child: Text(c.tr('सेव करें', 'Save')),
          ),
        ],
      ),
    );
  }
}
