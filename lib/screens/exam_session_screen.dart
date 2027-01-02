import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import '../widgets/styled_lesson_text.dart';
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
        _elapsedSeconds++;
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
      return LiquidAmbientBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: liquidAppBar(title: widget.title),
          body: Center(
            child: Text(
              c.tr(
                'इस परीक्षा में कोई प्रश्न उपलब्ध नहीं है।',
                'No questions available for this exam.',
              ),
            ),
          ),
        ),
      );
    }

    final q = widget.questions[_currentIndex];
    final isFlagged = _flagged.contains(q.id);
    final urgent = _remainingSeconds <= 60;
    final reduced = isReducedMotion(context);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: LiquidAmbientBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: liquidAppBar(
            leading: IconButton(
              icon: const Icon(Icons.close_rounded),
              onPressed: _confirmExit,
            ),
            title: widget.title,
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 12),
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(
                  color: urgent
                      ? AppColors.danger.withValues(alpha: .22)
                      : AppColors.gold.withValues(alpha: .16),
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  border: Border.all(
                    color: urgent ? AppColors.danger : AppColors.goldLight,
                    width: 0.9,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 15,
                      color: urgent ? AppColors.danger : AppColors.goldShimmer,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      _formatClock(_remainingSeconds),
                      style: AppText.numeric.copyWith(
                        color:
                            urgent ? AppColors.danger : AppColors.goldShimmer,
                        fontSize: 12.5,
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: LiquidProgressBar(
                  value: _answeredCount / widget.questions.length,
                  height: 5,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${c.tr('प्रश्न', 'Question')} ${_currentIndex + 1} / ${widget.questions.length}',
                      style: AppText.numeric.copyWith(
                        color: AppColors.goldLight,
                        fontWeight: FontWeight.w800,
                        fontSize: 13.5,
                      ),
                    ),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () => setState(() {
                            if (!_flagged.add(q.id)) _flagged.remove(q.id);
                          }),
                          icon: Icon(
                            isFlagged
                                ? Icons.flag_rounded
                                : Icons.outlined_flag_rounded,
                            size: 17,
                            color: isFlagged
                                ? AppColors.warning
                                : AppColors.muted,
                          ),
                          label: Text(
                            c.tr('चिह्नित', 'Review'),
                            style: TextStyle(
                              color: isFlagged
                                  ? AppColors.warning
                                  : AppColors.muted,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        LiquidIconButton(
                          tooltip: c.tr('प्रश्न सूची', 'Palette'),
                          icon: Icons.grid_view_rounded,
                          onTap: _showPaletteSheet,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: AnimatedSwitcher(
                  duration: reduced ? Duration.zero : AppMotion.standard,
                  switchInCurve: AppMotion.iosCurve,
                  switchOutCurve: AppMotion.exitCurve,
                  transitionBuilder: (child, anim) => FadeTransition(
                    opacity: anim,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.04, 0),
                        end: Offset.zero,
                      ).animate(anim),
                      child: child,
                    ),
                  ),
                  child: ListView(
                    key: ValueKey('q_${q.id}_$_currentIndex'),
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                    children: [
                      LiquidGlassCard(
                        radius: 22,
                        goldHighlight: true,
                        blur: 20,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                LiquidPillBadge(
                                  label: q.type == QuestionType.mcq
                                      ? 'MCQ'
                                      : q.type == QuestionType.trueFalse
                                          ? c.tr('सही / गलत', 'True / False')
                                          : c.tr('रिक्त स्थान', 'Fill Blank'),
                                  color: AppColors.goldLight,
                                ),
                                Text(
                                  '${q.marks} ${c.tr('अंक', 'Mark')}',
                                  style: AppText.numeric.copyWith(
                                    color: AppColors.muted,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            StyledLessonText(
                              q.prompt.resolve(hindi, style: c.learningStyle),
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                height: 1.45,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      if (q.isChoiceQuestion)
                        ...q.options.asMap().entries.map((opt) {
                          final selected = _answers[q.id] == opt.key;
                          final letter = q.type == QuestionType.trueFalse
                              ? (opt.key == 0 ? 'T' : 'F')
                              : String.fromCharCode(65 + opt.key);
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: SpringPressable(
                              pressedScale: 0.985,
                              onTap: () =>
                                  setState(() => _answers[q.id] = opt.key),
                              child: AnimatedContainer(
                                duration: reduced
                                    ? Duration.zero
                                    : AppMotion.fast,
                                curve: AppMotion.iosCurve,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 14,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(18),
                                  gradient: selected
                                      ? LinearGradient(
                                          colors: [
                                            AppColors.goldLight.withValues(alpha: .28),
                                            AppColors.gold.withValues(alpha: .14),
                                          ],
                                        )
                                      : null,
                                  color: selected
                                      ? null
                                      : Colors.white.withValues(alpha: .055),
                                  border: Border.all(
                                    color: selected
                                        ? AppColors.goldLight
                                        : Colors.white.withValues(alpha: .14),
                                    width: selected ? 1.4 : 0.9,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor: selected
                                          ? AppColors.goldLight
                                          : Colors.white.withValues(alpha: .10),
                                      child: Text(
                                        letter,
                                        style: TextStyle(
                                          color: selected
                                              ? Colors.black
                                              : AppColors.goldLight,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: StyledLessonText(
                                        opt.value.resolve(hindi, style: c.learningStyle),
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                    ),
                                    if (selected)
                                      const Icon(
                                        Icons.check_circle_rounded,
                                        color: AppColors.goldShimmer,
                                        size: 20,
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        })
                      else
                        LiquidGlassCard(
                          radius: 18,
                          padding: const EdgeInsets.all(14),
                          child: TextField(
                            controller: _textControllers[q.id],
                            onChanged: (v) =>
                                setState(() => _answers[q.id] = v),
                            decoration: InputDecoration(
                              labelText:
                                  c.tr('अपना उत्तर लिखें', 'Type your answer'),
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
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26),
                          color: const Color(0xFF14110D).withValues(alpha: .76),
                          border: Border.all(
                            color: AppColors.goldLight.withValues(alpha: .28),
                          ),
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
                              child: LiquidGoldButton(
                                height: 48,
                                label: _currentIndex <
                                        widget.questions.length - 1
                                    ? c.tr('अगला', 'Next')
                                    : c.tr('जमा करें', 'Submit Exam'),
                                icon: _currentIndex <
                                        widget.questions.length - 1
                                    ? Icons.arrow_forward_rounded
                                    : Icons.check_rounded,
                                onPressed: _currentIndex <
                                        widget.questions.length - 1
                                    ? () => setState(() => _currentIndex++)
                                    : _confirmSubmit,
                              ),
                            ),
                            if (_currentIndex <
                                widget.questions.length - 1) ...[
                              const SizedBox(width: 4),
                              TextButton(
                                onPressed: _confirmSubmit,
                                child: Text(c.tr('समाप्त', 'Finish')),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPaletteSheet() {
    final c = widget.controller;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xE8141210),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(28)),
              border: Border(
                top: BorderSide(color: AppColors.goldLight.withValues(alpha: .3)),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                Text(
                  c.tr(
                    'प्रश्न पैलेट ($_answeredCount/${widget.questions.length} हल)',
                    'Question Palette ($_answeredCount/${widget.questions.length} answered)',
                  ),
                  style: AppText.titleMedium,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.questions.asMap().entries.map((entry) {
                    final q = entry.value;
                    final ans = _answers[q.id];
                    final answered = ans != null &&
                        (ans is! String || ans.trim().isNotEmpty);
                    final flagged = _flagged.contains(q.id);
                    Color bg = Colors.white.withValues(alpha: .08);
                    Color fg = AppColors.muted;
                    if (flagged) {
                      bg = AppColors.warning.withValues(alpha: .24);
                      fg = AppColors.warning;
                    } else if (answered) {
                      bg = AppColors.success.withValues(alpha: .24);
                      fg = AppColors.success;
                    }
                    return SpringPressable(
                      pressedScale: 0.9,
                      onTap: () {
                        setState(() => _currentIndex = entry.key);
                        Navigator.pop(ctx);
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: entry.key == _currentIndex
                                ? AppColors.goldLight
                                : Colors.white12,
                            width: entry.key == _currentIndex ? 1.8 : 0.9,
                          ),
                        ),
                        child: Text(
                          '${entry.key + 1}',
                          style: AppText.numeric.copyWith(
                            color: fg,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmExit() {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
        ),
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
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
        ),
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
      style: c.learningStyle,
    );
    c.saveExamResult(result);

    if (!mounted) return;
    final navigator = Navigator.of(context);
    final sessionRoute = ModalRoute.of(context);
    if (sessionRoute != null) {
      navigator.popUntil((route) => route == sessionRoute || route.isFirst);
    }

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

    if (!mounted) return;
    navigator.pushReplacement(
      liquidRoute(
        ExamResultScreen(controller: c, result: result),
      ),
    );
  }
}
