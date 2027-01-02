import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';
import '../widgets/styled_lesson_text.dart';

class ExamResultScreen extends StatelessWidget {
  final AppController controller;
  final ExamResult result;

  const ExamResultScreen({
    super.key,
    required this.controller,
    required this.result,
  });

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final hindi = c.hindi;
    final gColor = gradeColor(result.grade);
    final remark = ExamEngine.gradeRemark(result.grade).resolve(hindi);
    final minutes = result.durationSeconds ~/ 60;
    final seconds = result.durationSeconds % 60;

    return LiquidAmbientBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: liquidAppBar(
          title: c.tr('परीक्षा परिणाम', 'Exam Result'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: LiquidIconButton(
                tooltip:
                    c.tr('सर्टिफिकेट सारांश कॉपी करें', 'Copy Result Summary'),
                icon: Icons.copy_rounded,
                onTap: () {
                  final text = [
                    'COMPUTER COURSE — RESULT CARD',
                    'Student: ${result.studentName}',
                    'Exam: ${StyledLessonText.stripMarkdown(result.title)}',
                    'Marks: ${result.marksObtained}/${result.totalMarks} (${result.percentage}%)',
                    'Grade: ${result.grade}',
                    'Status: ${result.passed ? "PASS" : "FAIL"}',
                    'Correct: ${result.correctCount} | Wrong: ${result.wrongCount} | Skipped: ${result.skippedCount}',
                    'Date: ${result.completedAt.toLocal().toString().split(".").first}',
                  ].join('\n');
                  Clipboard.setData(ClipboardData(text: text));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        c.tr(
                          'परिणाम कार्ड क्लिपबोर्ड में कॉपी हो गया!',
                          'Result card copied to clipboard!',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        body: ListView(
          cacheExtent: 650,
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: EdgeInsets.fromLTRB(
            18,
            MediaQuery.paddingOf(context).top + kToolbarHeight + 14,
            18,
            34,
          ),
          children: [
            GlassEntrance(
              child: LiquidGlassCard(
                radius: AppRadii.xl,
                goldHighlight: true,
                blur: 24,
                borderColor: gColor.withValues(alpha: .55),
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    LiquidPillBadge(
                      label: result.passed
                          ? c.tr('बधाई हो • उत्तीर्ण', 'CONGRATULATIONS • PASSED')
                          : c.tr('पुनः प्रयास करें', 'NEEDS IMPROVEMENT'),
                      color: gColor,
                    ),
                    const SizedBox(height: 16),
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0.72, end: 1.0),
                      duration: isReducedMotion(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 520),
                      curve: AppMotion.iosSpring,
                      builder: (_, scale, child) => Transform.scale(
                        scale: scale,
                        child: child,
                      ),
                      child: Container(
                        width: 92,
                        height: 92,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              gColor.withValues(alpha: .30),
                              gColor.withValues(alpha: .06),
                            ],
                          ),
                          border: Border.all(color: gColor, width: 2.4),
                          boxShadow: [
                            BoxShadow(
                              color: gColor.withValues(alpha: .32),
                              blurRadius: 24,
                            ),
                          ],
                        ),
                        child: Text(
                          result.grade,
                          style: TextStyle(
                            color: gColor,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '${result.percentage}%',
                      style: AppText.numeric.copyWith(
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        color: AppColors.goldShimmer,
                      ),
                    ),
                    Text(
                      '${result.marksObtained} / ${result.totalMarks} ${c.tr('अंक', 'Marks')}',
                      style: AppText.numeric.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      result.title,
                      textAlign: TextAlign.center,
                      style: AppText.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${result.studentName} • ${minutes}m ${seconds}s',
                      style: AppText.numeric.copyWith(
                        color: AppColors.muted,
                        fontSize: 11.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      remark,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: gColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        _countBox(
                          '${result.correctCount}',
                          c.tr('सही', 'Correct'),
                          AppColors.success,
                        ),
                        const SizedBox(width: 8),
                        _countBox(
                          '${result.wrongCount}',
                          c.tr('गलत', 'Wrong'),
                          AppColors.danger,
                        ),
                        const SizedBox(width: 8),
                        _countBox(
                          '${result.skippedCount}',
                          c.tr('छूटे', 'Skipped'),
                          AppColors.warning,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            if (result.details.isNotEmpty) ...[
              Text(
                c.tr('उत्तर समीक्षा और व्याख्या', 'Answer Review & Explanations'),
                style: AppText.titleLarge,
              ),
              const SizedBox(height: 10),
              ...result.details.asMap().entries.map((entry) {
                final d = entry.value;
                final Color statusColor = d.skipped
                    ? AppColors.warning
                    : d.correct
                        ? AppColors.success
                        : AppColors.danger;
                final IconData statusIcon = d.skipped
                    ? Icons.remove_circle_outline_rounded
                    : d.correct
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded;

                return LiquidGlassCard(
                  margin: const EdgeInsets.only(bottom: 10),
                  radius: 18,
                  blur: 12,
                  borderColor: statusColor.withValues(alpha: .36),
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(statusIcon, color: statusColor, size: 20),
                          const SizedBox(width: 9),
                          Expanded(
                            child: StyledLessonText(
                              'Q${entry.key + 1}. ${hindi ? d.promptHi : d.promptEn}',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          Text(
                            '${d.marksAwarded}/${d.maxMarks}',
                            style: AppText.numeric.copyWith(
                              color: statusColor,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      StyledLessonText(
                        '${c.tr('आपका उत्तर', 'Your answer')}: ${d.skipped ? c.tr('(छोड़ा गया)', '(Skipped)') : d.resolveUserAnswer(hindi)}',
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (!d.correct) ...[
                        const SizedBox(height: 3),
                        StyledLessonText(
                          '${c.tr('सही उत्तर', 'Correct answer')}: ${d.resolveCorrectAnswer(hindi)}',
                          style: const TextStyle(
                            color: AppColors.success,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                      const SizedBox(height: 5),
                      StyledLessonText(
                        hindi ? d.explanationHi : d.explanationEn,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
            const SizedBox(height: 10),
            LiquidGoldButton(
              label: c.tr('वापस लौटें', 'Done'),
              icon: Icons.check_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _countBox(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: color.withValues(alpha: .14),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withValues(alpha: .30), width: 0.8),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: AppText.numeric.copyWith(
                  color: color,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
              ),
            ],
          ),
        ),
      );
}
