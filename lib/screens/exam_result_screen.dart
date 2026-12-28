import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';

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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          c.tr('परीक्षा परिणाम', 'Exam Result'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: c.tr('सर्टिफिकेट सारांश कॉपी करें', 'Copy Result Summary'),
            icon: const Icon(Icons.copy, color: AppColors.gold),
            onPressed: () {
              final text = [
                'COMPUTER COURSE — RESULT CARD',
                'Student: ${result.studentName}',
                'Exam: ${result.title}',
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
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2B2316), Color(0xFF13110C)],
              ),
              border: Border.all(color: gColor.withOpacity(.55), width: 1.5),
            ),
            child: Column(
              children: [
                Text(
                  result.passed
                      ? c.tr('बधाई हो! उत्तीर्ण', 'CONGRATULATIONS! PASSED')
                      : c.tr('पुनः प्रयास करें', 'NEEDS IMPROVEMENT'),
                  style: TextStyle(
                    color: gColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: 84,
                  height: 84,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gColor.withOpacity(.16),
                    border: Border.all(color: gColor, width: 2.5),
                  ),
                  child: Text(
                    result.grade,
                    style: TextStyle(
                      color: gColor,
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${result.percentage}%',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppColors.goldLight,
                  ),
                ),
                Text(
                  '${result.marksObtained} / ${result.totalMarks} ${c.tr('अंक', 'Marks')}',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  result.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${result.studentName} • ${minutes}m ${seconds}s',
                  style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
                ),
                const SizedBox(height: 12),
                Text(
                  remark,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: gColor,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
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
          const SizedBox(height: 20),
          if (result.details.isNotEmpty) ...[
            Text(
              c.tr('उत्तर समीक्षा और व्याख्या', 'Answer Review & Explanations'),
              style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800),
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
                  ? Icons.remove_circle_outline
                  : d.correct
                      ? Icons.check_circle
                      : Icons.cancel;

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: statusColor.withOpacity(.38)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(statusIcon, color: statusColor, size: 19),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Q${entry.key + 1}. ${hindi ? d.promptHi : d.promptEn}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${d.marksAwarded}/${d.maxMarks}',
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.w800,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${c.tr('आपका उत्तर', 'Your answer')}: ${d.skipped ? c.tr('(छोड़ा गया)', '(Skipped)') : d.userAnswer}',
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (!d.correct) ...[
                      const SizedBox(height: 3),
                      Text(
                        '${c.tr('सही उत्तर', 'Correct answer')}: ${d.correctAnswer}',
                        style: const TextStyle(
                          color: AppColors.success,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    const SizedBox(height: 5),
                    Text(
                      hindi ? d.explanationHi : d.explanationEn,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11.5,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                c.tr('होम / टेस्ट पर लौटें', 'Done'),
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _countBox(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: color.withOpacity(.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10),
              ),
            ],
          ),
        ),
      );
}
