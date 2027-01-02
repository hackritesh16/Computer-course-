import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import 'exam_result_screen.dart';
import 'exam_session_screen.dart';

class ExamsScreen extends StatefulWidget {
  final AppController controller;

  const ExamsScreen({super.key, required this.controller});

  @override
  State<ExamsScreen> createState() => _ExamsScreenState();
}

class _ExamsScreenState extends State<ExamsScreen> {
  String _selectedScope = 'basic';
  int _questionCount = 15;
  int _durationMinutes = 15;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final results = c.examResults;

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 112),
      children: [
        Text(
          c.tr('ऑफलाइन परीक्षा इंजन', 'Offline Exam Engine'),
          style: AppText.displayMedium,
        ),
        const SizedBox(height: 4),
        Text(
          c.tr(
            'टेस्ट, अंक, ग्रेड, परिणाम और उत्तर समीक्षा — 100% ऑफलाइन',
            'Tests, marks, grades, results, and answer review — 100% offline',
          ),
          style: AppText.bodyMuted,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _metricTile(
              '${results.length}',
              c.tr('दिए गए टेस्ट', 'Attempts'),
              AppColors.goldShimmer,
            ),
            const SizedBox(width: 8),
            _metricTile(
              '${c.passedExamsCount}',
              c.tr('उत्तीर्ण', 'Passed'),
              AppColors.success,
            ),
            const SizedBox(width: 8),
            _metricTile(
              '${c.averageExamScore.toStringAsFixed(0)}%',
              c.tr('औसत अंक', 'Avg Score'),
              AppColors.info,
            ),
          ],
        ),
        const SizedBox(height: 18),
        if (c.wrongQuestions.isNotEmpty) ...[
          LiquidGlassCard(
            radius: 20,
            borderColor: AppColors.danger.withValues(alpha: .36),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
            onTap: () {
              final pool = c.wrongQuestions;
              final selected = ExamEngine.selectQuestions(
                pool: pool,
                maxCount: pool.length > 25 ? 25 : pool.length,
              );
              Navigator.push(
                context,
                liquidRoute(
                  ExamSessionScreen(
                    controller: c,
                    courseId: 'all',
                    title: c.tr(
                      'गलत प्रश्नों का रिवीज़न',
                      'Wrong Answers Revision',
                    ),
                    questions: selected,
                    timeLimitMinutes:
                        selected.length < 5 ? 5 : selected.length,
                  ),
                ),
              );
            },
            child: Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: AppColors.danger.withValues(alpha: .18),
                  child: const Icon(
                    Icons.replay_rounded,
                    color: AppColors.danger,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.tr(
                          'गलत प्रश्नों का रिवीज़न टेस्ट',
                          'Revise Wrong Answers',
                        ),
                        style: const TextStyle(
                          fontSize: 13.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        c.tr(
                          '${c.wrongQuestions.length} छूटे/गलत प्रश्नों का अभ्यास करें',
                          'Practice all ${c.wrongQuestions.length} missed questions',
                        ),
                        style: AppText.numeric.copyWith(
                          color: AppColors.muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                LiquidPillBadge(
                  label: c.tr('शुरू', 'Revise'),
                  color: AppColors.danger,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        GlassEntrance(
          child: LiquidGlassCard(
            radius: AppRadii.xl,
            goldHighlight: true,
            blur: 22,
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  c.tr('नया टेस्ट सेटअप करें', 'Configure Custom Exam'),
                  style: AppText.titleMedium.copyWith(
                    color: AppColors.goldShimmer,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  c.tr('कोर्स / विषय चुनें:', 'Select Course Pool:'),
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _scopePill('basic', 'Basic'),
                    _scopePill('dca', 'DCA'),
                    _scopePill('adca', 'ADCA'),
                    _scopePill('all', c.tr('सभी (Combined)', 'All Combined')),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.tr('प्रश्न: $_questionCount', 'Questions: $_questionCount'),
                            style: AppText.numeric.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Slider(
                            value: _questionCount.toDouble(),
                            min: 5,
                            max: 40,
                            divisions: 7,
                            onChanged: (v) =>
                                setState(() => _questionCount = v.round()),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            c.tr('समय: $_durationMinutes मि.', 'Timer: $_durationMinutes min'),
                            style: AppText.numeric.copyWith(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Slider(
                            value: _durationMinutes.toDouble(),
                            min: 5,
                            max: 45,
                            divisions: 8,
                            onChanged: (v) =>
                                setState(() => _durationMinutes = v.round()),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LiquidGoldButton(
                  icon: Icons.play_arrow_rounded,
                  label: c.tr('ऑफलाइन परीक्षा शुरू करें', 'Start Offline Exam'),
                  onPressed: () => _startSelectedExam(context),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          c.tr('त्वरित मॉक टेस्ट', 'Quick Mock Presets'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        ...CourseCatalog.courses.map((course) {
          final accent = courseAccentColor(course.id);
          return LiquidGlassCard(
            margin: const EdgeInsets.only(bottom: 10),
            radius: 19,
            blur: 14,
            borderColor: accent.withValues(alpha: .24),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            onTap: () {
              final selected = ExamEngine.selectQuestions(
                pool: c.questionsForCourse(course),
                maxCount: 20,
              );
              Navigator.push(
                context,
                liquidRoute(
                  ExamSessionScreen(
                    controller: c,
                    courseId: course.id,
                    title: '${course.name} Final Mock',
                    questions: selected,
                    timeLimitMinutes: 20,
                  ),
                ),
              );
            },
            child: Row(
              children: [
                CircleAvatar(
                  radius: 21,
                  backgroundColor: accent.withValues(alpha: .18),
                  child: Icon(course.icon, color: accent, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${course.name} — ${c.tr('फाइनल मॉक', 'Final Mock')}',
                        style: const TextStyle(
                          fontSize: 13.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${c.questionsForCourse(course).length} ${c.tr('उपलब्ध प्रश्न • 20 प्रश्न / 20 मि.', 'available • 20 Qs / 20 min')}',
                        style: AppText.numeric.copyWith(
                          color: AppColors.muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                LiquidPillBadge(
                  label: c.tr('शुरू', 'Start'),
                  color: accent,
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 18),
        Text(
          c.tr('ग्रेड नियम', 'Grading Scale'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        const LiquidGlassCard(
          radius: 18,
          blur: 14,
          padding: EdgeInsets.all(14),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _GradeBadge(grade: 'A+', range: '90–100%'),
              _GradeBadge(grade: 'A', range: '80–89%'),
              _GradeBadge(grade: 'B+', range: '70–79%'),
              _GradeBadge(grade: 'B', range: '60–69%'),
              _GradeBadge(grade: 'C', range: '50–59%'),
              _GradeBadge(grade: 'D', range: '40–49%'),
              _GradeBadge(grade: 'F', range: '<40%'),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          c.tr(
            'पिछले परिणाम (${results.length})',
            'Past Results (${results.length})',
          ),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        if (results.isEmpty)
          LiquidGlassCard(
            radius: 18,
            padding: const EdgeInsets.all(24),
            child: Text(
              c.tr(
                'अभी कोई परीक्षा परिणाम नहीं है। पहला टेस्ट शुरू करें!',
                'No exam results yet. Start your first test above!',
              ),
              textAlign: TextAlign.center,
              style: AppText.bodyMuted,
            ),
          )
        else
          ...results.map((r) {
            final gColor = gradeColor(r.grade);
            final dateText =
                '${r.completedAt.day.toString().padLeft(2, '0')}/${r.completedAt.month.toString().padLeft(2, '0')}/${r.completedAt.year}';
            return LiquidGlassCard(
              margin: const EdgeInsets.only(bottom: 9),
              radius: 18,
              blur: 12,
              borderColor: gColor.withValues(alpha: .28),
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
              onTap: () => Navigator.push(
                context,
                liquidRoute(
                  ExamResultScreen(controller: c, result: r),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 21,
                    backgroundColor: gColor.withValues(alpha: .18),
                    child: Text(
                      r.grade,
                      style: TextStyle(
                        color: gColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          r.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${r.marksObtained}/${r.totalMarks} (${r.percentage}%) • ${r.passed ? c.tr('उत्तीर्ण', 'PASS') : c.tr('अनुत्तीर्ण', 'FAIL')} • $dateText',
                          style: AppText.numeric.copyWith(
                            color: r.passed
                                ? AppColors.success
                                : AppColors.danger,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: c.tr('हटाएँ', 'Delete'),
                    constraints: const BoxConstraints(
                      minWidth: 44,
                      minHeight: 44,
                    ),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.muted,
                      size: 19,
                    ),
                    onPressed: () => c.deleteExamResult(r.id),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  void _startSelectedExam(BuildContext context) {
    final c = widget.controller;
    List<ExamQuestion> pool;
    String title;
    if (_selectedScope == 'all') {
      pool = c.allQuestions;
      title = c.tr('कंबाइंड ग्रैंड मॉक टेस्ट', 'Combined Grand Mock Test');
    } else {
      final course = CourseCatalog.byId(_selectedScope)!;
      pool = c.questionsForCourse(course);
      title = '${course.name} Custom Exam';
    }

    final selected = ExamEngine.selectQuestions(
      pool: pool,
      maxCount: _questionCount,
    );

    Navigator.push(
      context,
      liquidRoute(
        ExamSessionScreen(
          controller: c,
          courseId: _selectedScope,
          title: title,
          questions: selected,
          timeLimitMinutes: _durationMinutes,
        ),
      ),
    );
  }

  Widget _scopePill(String id, String label) {
    final active = _selectedScope == id;
    return SpringPressable(
      pressedScale: 0.94,
      onTap: () => setState(() => _selectedScope = id),
      child: AnimatedContainer(
        duration: AppMotion.fast,
        curve: AppMotion.iosCurve,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadii.pill),
          gradient: active
              ? const LinearGradient(
                  colors: [AppColors.goldShimmer, AppColors.gold],
                )
              : null,
          color: active ? null : Colors.white.withValues(alpha: .06),
          border: Border.all(
            color: active
                ? AppColors.goldShimmer
                : Colors.white.withValues(alpha: .14),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.black : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: active ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _metricTile(String value, String label, Color color) => Expanded(
        child: LiquidGlassCard(
          radius: 18,
          blur: 14,
          padding: const EdgeInsets.symmetric(vertical: 13),
          child: Column(
            children: [
              Text(
                value,
                style: AppText.numeric.copyWith(
                  color: color,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
              ),
            ],
          ),
        ),
      );
}

class _GradeBadge extends StatelessWidget {
  final String grade;
  final String range;

  const _GradeBadge({required this.grade, required this.range});

  @override
  Widget build(BuildContext context) {
    final color = gradeColor(grade);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .14),
        borderRadius: BorderRadius.circular(AppRadii.pill),
        border: Border.all(color: color.withValues(alpha: .42), width: 0.8),
      ),
      child: Text(
        '$grade: $range',
        style: AppText.numeric.copyWith(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
