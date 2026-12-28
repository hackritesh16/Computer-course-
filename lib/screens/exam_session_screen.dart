import 'dart:async';

import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import 'exam_result_screen.dart';

class ExamSessionScreen extends StatefulWidget {
  final AppController controller;
  final String courseId;
  final String? chapterId;
  final String title;
  final List<ExamQuestion> questions;
  final int timeLimitMinutes;

  const ExamSessionScreen({
    super.key,
    required this.controller,
    required this.courseId,
    this.chapterId,
    required this.title,
    required this.questions,
    required this.timeLimitMinutes,
  });

  @override
  State<ExamSessionScreen> createState() => _ExamSessionScreenState();
}

class _ExamSessionScreenState extends State<ExamSessionScreen> {
  final Map<String, dynamic> _answers = {};
  final Set<String> _flagged = {};
  final Map<String, TextEditingController> _textControllers = {};

  int _currentIndex = 0;
  late int _remainingSeconds;
  late int _elapsedSeconds;
  Timer? _timer;
  bool _submitted = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.timeLimitMinutes * 60;
    _elapsedSeconds = 0;

    for (final q in widget.questions) {
      if (q.type == QuestionType.fillBlank) {
        _textControllers[q.id] = TextEditingController();
      }
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _submitted) return;
      if (_remainingSeconds <= 1) {
        _submitExam(autoSubmit: true);
      } else {
        setState(() {
          _remainingSeconds--;
          _elapsedSeconds++;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (final ctrl in _textControllers.values) {
      ctrl.dispose();
    }
    super.dispose();
  }

  String _formatClock(int totalSec) {
    final m = (totalSec ~/ 60).toString().padLeft(2, '0');
    final s = (totalSec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  int get _answeredCount {
    int count = 0;
    for (final q in widget.questions) {
      final ans = _answers[q.id];
      if (ans != null && (ans is! String || ans.trim().isNotEmpty)) {
        count++;
      }
    }
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final hindi = c.hindi;

    if (widget.questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: Text(
            c.tr('इस परीक्षा में कोई प्रश्न उपलब्ध नहीं है।', 'No questions available for this exam.'),
          ),
        ),
      );
    }

    final q = widget.questions[_currentIndex];
    final isFlagged = _flagged.contains(q.id);
    final urgent = _remainingSeconds <= 60;

    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: _confirmExit,
          ),
          title: Text(
            widget.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800),
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: urgent
                    ? AppColors.danger.withOpacity(.2)
                    : AppColors.gold.withOpacity(.16),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: urgent ? AppColors.danger : AppColors.gold,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 14,
                    color: urgent ? AppColors.danger : AppColors.goldLight,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatClock(_remainingSeconds),
                    style: TextStyle(
                      color: urgent ? AppColors.danger : AppColors.goldLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            LinearProgressIndicator(
              value: _answeredCount / widget.questions.length,
              minHeight: 4,
              backgroundColor: Colors.white10,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${c.tr('प्रश्न', 'Question')} ${_currentIndex + 1} / ${widget.questions.length}',
                    style: const TextStyle(
                      color: AppColors.goldLight,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () => setState(() {
                          if (!_flagged.add(q.id)) _flagged.remove(q.id);
                        }),
                        icon: Icon(
                          isFlagged ? Icons.flag : Icons.outlined_flag,
                          size: 16,
                          color: isFlagged ? AppColors.warning : AppColors.muted,
                        ),
                        label: Text(
                          c.tr('चिह्नित', 'Review'),
                          style: TextStyle(
                            color: isFlagged
                                ? AppColors.warning
                                : AppColors.muted,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: c.tr('प्रश्न सूची', 'Palette'),
                        onPressed: _showPaletteSheet,
                        icon: const Icon(
                          Icons.grid_view_rounded,
                          color: AppColors.gold,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: goldCardDecoration(
                      radius: 18,
                      borderOpacity: 0.30,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.gold.withOpacity(.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                q.type == QuestionType.mcq
                                    ? 'MCQ'
                                    : c.tr('रिक्त स्थान', 'Fill Blank'),
                                style: const TextStyle(
                                  color: AppColors.goldLight,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              '${q.marks} ${c.tr('अंक', 'Mark')}',
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          q.prompt.resolve(hindi),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (q.type == QuestionType.mcq)
                    ...q.options.asMap().entries.map((opt) {
                      final selected = _answers[q.id] == opt.key;
                      final letter =
                          String.fromCharCode(65 + opt.key); // A, B, C, D
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: selected
                              ? AppColors.gold.withOpacity(.18)
                              : AppColors.surface,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: selected ? AppColors.gold : Colors.white12,
                            width: selected ? 1.5 : 1,
                          ),
                        ),
                        child: ListTile(
                          onTap: () =>
                              setState(() => _answers[q.id] = opt.key),
                          leading: CircleAvatar(
                            radius: 15,
                            backgroundColor: selected
                                ? AppColors.gold
                                : AppColors.surfaceElevated,
                            child: Text(
                              letter,
                              style: TextStyle(
                                color: selected
                                    ? Colors.black
                                    : AppColors.goldLight,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          title: Text(
                            opt.value.resolve(hindi),
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    })
                  else
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: goldCardDecoration(radius: 15),
                      child: TextField(
                        controller: _textControllers[q.id],
                        onChanged: (v) => setState(() => _answers[q.id] = v),
                        decoration: InputDecoration(
                          labelText: c.tr('अपना उत्तर लिखें', 'Type your answer'),
                          hintText: c.tr(
                            'छोटा सटीक उत्तर लिखें...',
                            'Enter short exact answer...',
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                decoration: const BoxDecoration(
                  color: AppColors.navBar,
                  border: Border(top: BorderSide(color: Colors.white12)),
                ),
                child: Row(
                  children: [
                    OutlinedButton(
                      onPressed: _currentIndex > 0
                          ? () => setState(() => _currentIndex--)
                          : null,
                      child: Text(c.tr('पिछला', 'Prev')),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: Colors.black,
                        ),
                        onPressed: _currentIndex < widget.questions.length - 1
                            ? () => setState(() => _currentIndex++)
                            : _confirmSubmit,
                        child: Text(
                          _currentIndex < widget.questions.length - 1
                              ? c.tr('अगला →', 'Next →')
                              : c.tr('जमा करें', 'Submit Exam'),
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                    if (_currentIndex < widget.questions.length - 1) ...[
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: _confirmSubmit,
                        child: Text(
                          c.tr('Finish', 'Finish'),
                          style: const TextStyle(color: AppColors.goldLight),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPaletteSheet() {
    final c = widget.controller;
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              c.tr(
                'प्रश्न पैलेट ($_answeredCount/${widget.questions.length} हल)',
                'Question Palette ($_answeredCount/${widget.questions.length} answered)',
              ),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.questions.asMap().entries.map((entry) {
                final q = entry.value;
                final ans = _answers[q.id];
                final answered =
                    ans != null && (ans is! String || ans.trim().isNotEmpty);
                final flagged = _flagged.contains(q.id);
                Color bg = AppColors.surfaceElevated;
                Color fg = AppColors.muted;
                if (flagged) {
                  bg = AppColors.warning.withOpacity(.24);
                  fg = AppColors.warning;
                } else if (answered) {
                  bg = AppColors.success.withOpacity(.24);
                  fg = AppColors.success;
                }
                return InkWell(
                  onTap: () {
                    setState(() => _currentIndex = entry.key);
                    Navigator.pop(ctx);
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: entry.key == _currentIndex
                            ? AppColors.gold
                            : Colors.white12,
                        width: entry.key == _currentIndex ? 1.8 : 1,
                      ),
                    ),
                    child: Text(
                      '${entry.key + 1}',
                      style: TextStyle(color: fg, fontWeight: FontWeight.w800),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _confirmExit() {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(c.tr('परीक्षा छोड़ें?', 'Exit Exam?')),
        content: Text(
          c.tr(
            'आपके उत्तर सेव नहीं होंगे। क्या आप सच में बाहर जाना चाहते हैं?',
            'Your current answers will be discarded. Are you sure?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('नहीं', 'Stay')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: Text(c.tr('बाहर जाएँ', 'Exit')),
          ),
        ],
      ),
    );
  }

  void _confirmSubmit() {
    final c = widget.controller;
    final unanswered = widget.questions.length - _answeredCount;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(c.tr('परीक्षा जमा करें?', 'Submit Exam?')),
        content: Text(
          c.tr(
            'हल किए गए: $_answeredCount • छूटे हुए: $unanswered\nक्या आप परिणाम देखना चाहते हैं?',
            'Answered: $_answeredCount • Unanswered: $unanswered\nProceed to grade and view results?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('रुकें', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              _submitExam();
            },
            child: Text(c.tr('जमा करें', 'Submit')),
          ),
        ],
      ),
    );
  }

  void _submitExam({bool autoSubmit = false}) {
    if (_submitted) return;
    _submitted = true;
    _timer?.cancel();

    final c = widget.controller;
    final result = ExamEngine.evaluate(
      courseId: widget.courseId,
      chapterId: widget.chapterId,
      title: widget.title,
      studentName: c.studentName,
      durationSeconds: _elapsedSeconds,
      questions: widget.questions,
      answers: _answers,
      hindi: c.hindi,
    );
    c.saveExamResult(result);

    if (autoSubmit && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            c.tr(
              'समय समाप्त! परीक्षा स्वतः जमा हो गई।',
              'Time is up! Your exam was submitted automatically.',
            ),
          ),
        ),
      );
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ExamResultScreen(
          controller: c,
          result: result,
        ),
      ),
    );
  }
}
