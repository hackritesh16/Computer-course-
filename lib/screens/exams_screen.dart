import 'package:flutter/material.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../services/exam_engine.dart';
import '../theme/app_theme.dart';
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
    final hindi = c.hindi;
    final results = c.examResults;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 28),
      children: [
        Text(
          c.tr('ऑफलाइन परीक्षा इंजन', 'Offline Exam Engine'),
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          c.tr(
            'टेस्ट, अंक, ग्रेड, परिणाम और विस्तृत उत्तर समीक्षा — 100% ऑफलाइन',
            'Tests, marks, grades, results, and answer review — 100% offline',
          ),
          style: const TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _metricTile(
              '${results.length}',
              c.tr('दिए गए टेस्ट', 'Attempts'),
              AppColors.goldLight,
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
        Container(
          padding: const EdgeInsets.all(16),
          decoration: goldCardDecoration(
            radius: 20,
            borderOpacity: 0.35,
            gradient: true,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                c.tr('नया टेस्ट सेटअप करें', 'Configure Custom Exam'),
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.goldLight,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                c.tr('कोर्स / विषय चुनें:', 'Select Course / Pool:'),
                style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _scopeChip('basic', 'Basic'),
                  _scopeChip('dca', 'DCA'),
                  _scopeChip('adca', 'ADCA'),
                  _scopeChip('all', c.tr('सभी (Combined)', 'All Combined')),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          c.tr('प्रश्नों की संख्या: $_questionCount', 'Questions: $_questionCount'),
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Slider(
                          value: _questionCount.toDouble(),
                          min: 5,
                          max: 40,
                          divisions: 7,
                          activeColor: AppColors.gold,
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
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Slider(
                          value: _durationMinutes.toDouble(),
                          min: 5,
                          max: 45,
                          divisions: 8,
                          activeColor: AppColors.goldLight,
                          onChanged: (v) =>
                              setState(() => _durationMinutes = v.round()),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  onPressed: () => _startSelectedExam(context),
                  icon: const Icon(Icons.play_arrow_rounded, size: 22),
                  label: Text(
                    c.tr('ऑफलाइन परीक्षा शुरू करें', 'Start Offline Exam'),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          c.tr('त्वरित मॉक टेस्ट', 'Quick Mock Presets'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        ...CourseCatalog.courses.map((course) {
          final accent = courseAccentColor(course.id);
          return Container(
            margin: const EdgeInsets.only(bottom: 9),
            decoration: goldCardDecoration(radius: 15, borderOpacity: 0.2),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: accent.withOpacity(.16),
                child: Icon(course.icon, color: accent, size: 20),
              ),
              title: Text(
                '${course.name} — ${c.tr('फाइनल मॉक', 'Final Mock')}',
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              subtitle: Text(
                '${c.questionsForCourse(course).length} ${c.tr('उपलब्ध प्रश्न • 20 प्रश्न / 20 मि.', 'available • 20 Qs / 20 min')}',
                style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
              ),
              trailing: TextButton(
                onPressed: () {
                  final selected = ExamEngine.selectQuestions(
                    pool: c.questionsForCourse(course),
                    maxCount: 20,
                  );
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExamSessionScreen(
                        controller: c,
                        courseId: course.id,
                        title: '${course.name} Final Mock',
                        questions: selected,
                        timeLimitMinutes: 20,
                      ),
                    ),
                  );
                },
                child: Text(
                  c.tr('शुरू', 'Start'),
                  style: TextStyle(color: accent, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          );
        }),
        const SizedBox(height: 20),
        Text(
          c.tr('ग्रेड नियम', 'Grading Scale'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: goldCardDecoration(radius: 15, borderOpacity: 0.2),
          child: const Wrap(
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
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        if (results.isEmpty)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: goldCardDecoration(radius: 15, borderOpacity: 0.16),
            child: Text(
              c.tr(
                'अभी कोई परीक्षा परिणाम नहीं है। पहला टेस्ट शुरू करें!',
                'No exam results yet. Start your first test above!',
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.muted, fontSize: 12),
            ),
          )
        else
          ...results.map((r) {
            final gColor = gradeColor(r.grade);
            final dateText =
                '${r.completedAt.day.toString().padLeft(2, '0')}/${r.completedAt.month.toString().padLeft(2, '0')}/${r.completedAt.year}';
            return Container(
              margin: const EdgeInsets.only(bottom: 9),
              decoration: goldCardDecoration(radius: 15, borderOpacity: 0.2),
              child: ListTile(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExamResultScreen(
                      controller: c,
                      result: r,
                    ),
                  ),
                ),
                leading: CircleAvatar(
                  backgroundColor: gColor.withOpacity(.18),
                  child: Text(
                    r.grade,
                    style: TextStyle(
                      color: gColor,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
                title: Text(
                  r.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  '${r.marksObtained}/${r.totalMarks} (${r.percentage}%) • ${r.passed ? c.tr('उत्तीर्ण', 'PASS') : c.tr('अनुत्तीर्ण', 'FAIL')} • $dateText',
                  style: TextStyle(
                    color: r.passed ? AppColors.success : AppColors.danger,
                    fontSize: 10.5,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.delete_outline,
                    color: AppColors.muted,
                    size: 18,
                  ),
                  onPressed: () => c.deleteExamResult(r.id),
                ),
              ),
            );
          }),
        if (hindi) const SizedBox(height: 6),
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
      MaterialPageRoute(
        builder: (_) => ExamSessionScreen(
          controller: c,
          courseId: _selectedScope,
          title: title,
          questions: selected,
          timeLimitMinutes: _durationMinutes,
        ),
      ),
    );
  }

  Widget _scopeChip(String id, String label) {
    final active = _selectedScope == id;
    return ChoiceChip(
      label: Text(label),
      selected: active,
      onSelected: (_) => setState(() => _selectedScope = id),
      selectedColor: AppColors.gold.withOpacity(.26),
      backgroundColor: AppColors.surfaceElevated,
      labelStyle: TextStyle(
        color: active ? AppColors.goldLight : AppColors.muted,
        fontSize: 11.5,
        fontWeight: active ? FontWeight.w800 : FontWeight.w500,
      ),
      side: BorderSide(color: active ? AppColors.gold : Colors.white12),
    );
  }

  Widget _metricTile(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: goldCardDecoration(radius: 14, borderOpacity: 0.2),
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
              const SizedBox(height: 3),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10),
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
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(.14),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(.4)),
      ),
      child: Text(
        '$grade: $range',
        style: TextStyle(
          color: color,
          fontSize: 10.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
