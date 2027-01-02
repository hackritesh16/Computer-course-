import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_glass.dart';

class ProfileScreen extends StatefulWidget {
  final AppController controller;

  const ProfileScreen({super.key, required this.controller});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<DiagnosticCheck>? _diagnostics;

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final backupLabel = c.lastBackupAt == null
        ? c.tr('अभी तक कोई बैकअप नहीं', 'No backup yet')
        : c.lastBackupAt!.toLocal().toString().split('.').first;

    return ListView(
      cacheExtent: 650,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 114),
      children: [
        GlassEntrance(
          child: LiquidGlassCard(
            radius: AppRadii.xl,
            goldHighlight: true,
            blur: 22,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [AppColors.goldShimmer, AppColors.gold],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.gold.withValues(alpha: .28),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: Icon(
                    c.teacherMode
                        ? Icons.school_rounded
                        : Icons.person_rounded,
                    color: Colors.black,
                    size: 29,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.teacherMode
                            ? c.tr('शिक्षक पैनल (Teacher)', 'Teacher Mode')
                            : c.studentName,
                        style: AppText.titleLarge,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${c.rollNumber} • ${c.activeCourseId.toUpperCase()}',
                        style: const TextStyle(
                          color: AppColors.goldLight,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                LiquidIconButton(
                  tooltip: c.tr('प्रोफाइल संपादित करें', 'Edit profile'),
                  icon: Icons.edit_rounded,
                  onTap: _showEditProfileDialog,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        LiquidGlassCard(
          radius: 20,
          blur: 16,
          child: Column(
            children: [
              SwitchListTile(
                activeThumbColor: AppColors.goldLight,
                title: Text(c.tr('हिंदी भाषा', 'Hindi Language')),
                subtitle: Text(
                  c.tr('हिंदी / English बदलें', 'Switch between Hindi & English'),
                  style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
                ),
                value: c.hindi,
                onChanged: (_) => c.toggleLanguage(),
              ),
              Divider(height: 1, color: Colors.white.withValues(alpha: .08)),
              SwitchListTile(
                activeThumbColor: AppColors.goldLight,
                title: Text(c.tr('टीचर मोड', 'Teacher Mode')),
                subtitle: Text(
                  c.tr(
                    'छात्र सूची, उपस्थिति, कस्टम नोट्स और प्रश्न',
                    'Students, attendance, custom notes & questions',
                  ),
                  style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
                ),
                value: c.teacherMode,
                onChanged: (_) => c.toggleRole(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          c.tr('पढ़ाने का तरीका (Learning Style)', 'Learning Style'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 6),
        Text(
          c.tr(
            'अपनी पसंद के अनुसार सभी कोर्स (Basic, DCA, ADCA) पढ़ने की भाषा चुनें — कभी भी बदल सकते हैं।',
            'Choose how lessons are explained across Basic, DCA, and ADCA. Switch anytime — works offline.',
          ),
          style: AppText.bodyMuted,
        ),
        const SizedBox(height: 10),
        _learningStyleOption(
          controller: c,
          style: LearningStyle.simple,
          icon: Icons.record_voice_over_rounded,
          title: c.tr('आसान बोलचाल की भाषा', 'Simple Natural Language'),
          badge: c.tr('डिफ़ॉल्ट', 'Default'),
          description: c.tr(
            'जैसे टीचर आमने-सामने समझाएँ — आसान हिंदी/English, जरूरी उदाहरण और कम जटिलता।',
            'Teacher-style everyday explanations with clear English tech terms and concise examples.',
          ),
        ),
        const SizedBox(height: 10),
        _learningStyleOption(
          controller: c,
          style: LearningStyle.textbook,
          icon: Icons.menu_book_rounded,
          title: c.tr('किताबी भाषा', 'Textbook Language'),
          badge: c.tr('परीक्षा मोड', 'Exam Ready'),
          description: c.tr(
            'औपचारिक परिभाषाएँ, विस्तृत शैक्षणिक व्याख्या और परीक्षा के लिए सटीक उत्तर।',
            'Formal academic wording, structured definitions, and detailed exam-ready explanations.',
          ),
        ),
        const SizedBox(height: 14),
        LiquidGlassCard(
          radius: 20,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    c.tr('पढ़ने का फ़ॉन्ट साइज़', 'Lesson Font Size'),
                    style: AppText.titleMedium.copyWith(fontSize: 14),
                  ),
                  LiquidPillBadge(
                    label: '${(c.fontScale * 100).round()}%',
                    color: AppColors.goldLight,
                  ),
                ],
              ),
              Slider(
                value: c.fontScale,
                min: AppController.minFontScale,
                max: AppController.maxFontScale,
                divisions: 5,
                onChanged: c.setFontScale,
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          c.tr('सीखने की प्रगति', 'Progress Overview'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _statCard(
              '${c.validCompletedChaptersCount}/${c.totalChaptersCount}',
              c.tr('अध्याय पूर्ण', 'Chapters'),
              AppColors.goldShimmer,
            ),
            const SizedBox(width: 8),
            _statCard(
              '${c.completedPracticalIds.length}',
              'Practicals',
              AppColors.info,
            ),
            const SizedBox(width: 8),
            _statCard(
              '${c.completedProjectIds.length}',
              'Projects',
              AppColors.success,
            ),
          ],
        ),
        if (c.teacherMode) ...[
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                c.tr('शिक्षक टूल्स — छात्र व उपस्थिति', 'Teacher Roster'),
                style: AppText.titleLarge,
              ),
              TextButton.icon(
                onPressed: _showAddStudentDialog,
                icon: const Icon(Icons.person_add_rounded, size: 17),
                label: Text(c.tr('छात्र जोड़ें', 'Add')),
              ),
            ],
          ),
          ...c.students.map((s) {
            final pct = s.attendancePercent.toStringAsFixed(0);
            return LiquidGlassCard(
              margin: const EdgeInsets.only(bottom: 9),
              radius: 17,
              blur: 12,
              padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.name,
                          style: const TextStyle(
                            fontSize: 13.8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${s.rollNumber} • ${s.courseId.toUpperCase()} • ${s.presentDays}/${s.totalDays} ($pct%)',
                          style: AppText.numeric.copyWith(
                            color: AppColors.muted,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Present',
                    icon: const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.success,
                    ),
                    onPressed: () => c.markAttendance(s.id, present: true),
                  ),
                  IconButton(
                    tooltip: 'Absent',
                    icon: const Icon(
                      Icons.cancel_rounded,
                      color: AppColors.danger,
                    ),
                    onPressed: () => c.markAttendance(s.id, present: false),
                  ),
                  IconButton(
                    tooltip: c.tr('छात्र हटाएँ', 'Remove student'),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: AppColors.muted,
                      size: 20,
                    ),
                    onPressed: () => _confirmRemoveStudent(s),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _showAddQuestionDialog,
              icon: const Icon(Icons.add_circle_outline_rounded, size: 18),
              label: Text(
                c.tr(
                  'Question Bank में नया MCQ जोड़ें',
                  'Add Custom MCQ to Question Bank',
                ),
              ),
            ),
          ),
          if (c.customQuestions.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(
              c.tr(
                'जोड़े गए कस्टम प्रश्न (${c.customQuestions.length})',
                'Custom Teacher Questions (${c.customQuestions.length})',
              ),
              style: AppText.titleMedium.copyWith(fontSize: 14),
            ),
            const SizedBox(height: 8),
            ...c.customQuestions.map(
              (q) => LiquidGlassCard(
                margin: const EdgeInsets.only(bottom: 8),
                radius: 16,
                padding: const EdgeInsets.fromLTRB(14, 10, 6, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            q.prompt.resolve(c.hindi),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${q.courseId.toUpperCase()} • ${q.chapterId} • ${q.options.length} options',
                            style: AppText.numeric.copyWith(
                              color: AppColors.muted,
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: c.tr('प्रश्न हटाएँ', 'Delete question'),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.danger,
                        size: 20,
                      ),
                      onPressed: () => c.deleteCustomQuestion(q.id),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
        const SizedBox(height: 22),
        Text(
          c.tr('बैकअप और रीस्टोर', 'Backup & Restore'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        LiquidGlassCard(
          radius: 20,
          blur: 16,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${c.tr('अंतिम बैकअप', 'Last backup')}: $backupLabel',
                style: const TextStyle(color: AppColors.muted, fontSize: 12),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: LiquidGoldButton(
                      height: 48,
                      icon: Icons.backup_rounded,
                      label: c.tr('बैकअप कॉपी', 'Export JSON'),
                      onPressed: _exportBackup,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _showRestoreDialog,
                      icon: const Icon(Icons.restore_rounded, size: 18),
                      label: Text(c.tr('रीस्टोर', 'Restore')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          c.tr('ऑफलाइन टेस्टिंग व परफॉरमेंस', 'Diagnostics & Performance'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        LiquidGlassCard(
          radius: 20,
          blur: 16,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _statCard(
                    '${c.lastLoadDurationMs} ms',
                    c.tr('लोड समय', 'Startup Load'),
                    AppColors.success,
                  ),
                  const SizedBox(width: 8),
                  _statCard(
                    '${(c.lastStorageBytes / 1024).toStringAsFixed(1)} KB',
                    c.tr('लोकल डेटा', 'Local Data'),
                    AppColors.info,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () =>
                      setState(() => _diagnostics = c.runOfflineDiagnostics()),
                  icon: const Icon(Icons.verified_user_rounded, size: 18),
                  label: Text(
                    c.tr('ऑफलाइन सेल्फ-टेस्ट चलाएँ', 'Run Offline Diagnostics'),
                  ),
                ),
              ),
              if (_diagnostics != null) ...[
                const SizedBox(height: 14),
                ..._diagnostics!.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(
                          d.passed
                              ? Icons.check_circle_rounded
                              : Icons.error_rounded,
                          color: d.passed ? AppColors.success : AppColors.danger,
                          size: 18,
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            d.label,
                            style: const TextStyle(fontSize: 12.5),
                          ),
                        ),
                        Text(
                          d.detail,
                          style: AppText.numeric.copyWith(
                            color: AppColors.muted,
                            fontSize: 11,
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
        const SizedBox(height: 18),
        TextButton.icon(
          onPressed: _confirmReset,
          icon: const Icon(
            Icons.delete_forever_rounded,
            color: AppColors.danger,
          ),
          label: Text(
            c.tr('सभी प्रगति रीसेट करें', 'Reset All Local Data'),
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
      ],
    );
  }

  Widget _learningStyleOption({
    required AppController controller,
    required LearningStyle style,
    required IconData icon,
    required String title,
    required String badge,
    required String description,
  }) {
    final active = controller.learningStyle == style;
    return LiquidGlassCard(
      radius: 20,
      blur: 16,
      goldHighlight: active,
      borderColor: active
          ? AppColors.goldLight.withValues(alpha: .62)
          : Colors.white.withValues(alpha: .14),
      padding: const EdgeInsets.all(15),
      onTap: () => controller.setLearningStyle(style),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(13),
              color: active
                  ? AppColors.gold.withValues(alpha: .28)
                  : Colors.white.withValues(alpha: .08),
              border: Border.all(
                color: active
                    ? AppColors.goldLight.withValues(alpha: .55)
                    : Colors.white.withValues(alpha: .14),
              ),
            ),
            child: Icon(
              icon,
              color: active ? AppColors.goldShimmer : AppColors.muted,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 7,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: active
                            ? AppColors.goldShimmer
                            : AppColors.textPrimary,
                      ),
                    ),
                    LiquidPillBadge(
                      label: badge,
                      color: active ? AppColors.goldShimmer : AppColors.muted,
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.42,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            active
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: active ? AppColors.goldShimmer : AppColors.muted,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .05),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.white.withValues(alpha: .10),
              width: 0.8,
            ),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: AppText.numeric.copyWith(
                  color: color,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10.5),
              ),
            ],
          ),
        ),
      );

  void _exportBackup() {
    final c = widget.controller;
    final jsonText = c.createBackupJson();
    Clipboard.setData(ClipboardData(text: jsonText));
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
        ),
        title: Text(c.tr('बैकअप तैयार व कॉपी हुआ', 'Backup Exported & Copied')),
        content: SizedBox(
          width: double.maxFinite,
          height: 220,
          child: SingleChildScrollView(
            child: SelectableText(
              jsonText,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog() {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (_) => _RestoreBackupDialog(controller: c),
    );
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (_) => _EditProfileDialog(controller: widget.controller),
    );
  }

  void _showAddStudentDialog() {
    showDialog(
      context: context,
      builder: (_) => _AddStudentDialog(controller: widget.controller),
    );
  }

  void _showAddQuestionDialog() {
    showDialog(
      context: context,
      builder: (_) => _AddQuestionDialog(controller: widget.controller),
    );
  }

  void _confirmRemoveStudent(StudentRecord student) {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
        ),
        title: Text(c.tr('छात्र हटाएँ?', 'Remove Student?')),
        content: Text(
          c.tr(
            '${student.name} (${student.rollNumber}) को सूची से हटाएँ?',
            'Remove ${student.name} (${student.rollNumber}) from roster?',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('रद्द', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () {
              c.removeStudent(student.id);
              Navigator.pop(ctx);
            },
            child: Text(c.tr('हटाएँ', 'Remove')),
          ),
        ],
      ),
    );
  }

  void _confirmReset() {
    final c = widget.controller;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
        ),
        title: Text(c.tr('सभी डेटा रीसेट करें?', 'Reset All Data?')),
        content: Text(
          c.tr(
            'प्रगति, परीक्षा परिणाम और कस्टम नोट्स मिट जाएँगे। पहले बैकअप लेना सुरक्षित रहेगा।',
            'All local progress, exam results, and custom notes will be cleared. Export a backup first if needed.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(c.tr('रद्द', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger),
            onPressed: () async {
              Navigator.pop(ctx);
              await c.resetAllProgress();
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(c.tr('डेटा रीसेट हो गया।', 'Local data reset.')),
                ),
              );
            },
            child: Text(c.tr('रीसेट करें', 'Reset')),
          ),
        ],
      ),
    );
  }
}

class _RestoreBackupDialog extends StatefulWidget {
  final AppController controller;

  const _RestoreBackupDialog({required this.controller});

  @override
  State<_RestoreBackupDialog> createState() => _RestoreBackupDialogState();
}

class _RestoreBackupDialogState extends State<_RestoreBackupDialog> {
  late final TextEditingController _textCtrl;

  @override
  void initState() {
    super.initState();
    _textCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AlertDialog(
      backgroundColor: const Color(0xF0151310),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
      ),
      title: Text(c.tr('बैकअप JSON पेस्ट करें', 'Paste Backup JSON')),
      content: TextField(
        controller: _textCtrl,
        maxLines: 7,
        decoration: const InputDecoration(
          hintText: '{"schemaVersion": 2, ...}',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () async {
            final data = await Clipboard.getData('text/plain');
            if (mounted && data?.text != null) {
              _textCtrl.text = data!.text!;
            }
          },
          child: Text(c.tr('पेस्ट', 'Paste')),
        ),
        FilledButton(
          onPressed: () {
            final err = c.restoreFromBackupJson(_textCtrl.text);
            final messenger = ScaffoldMessenger.of(context);
            Navigator.pop(context);
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  err ??
                      c.tr(
                        'डेटा सफलतापूर्वक रीस्टोर हो गया!',
                        'Backup restored successfully!',
                      ),
                ),
              ),
            );
          },
          child: Text(c.tr('रीस्टोर', 'Restore')),
        ),
      ],
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  final AppController controller;

  const _EditProfileDialog({required this.controller});

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _rollCtrl;
  late String _courseId;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.controller.studentName);
    _rollCtrl = TextEditingController(text: widget.controller.rollNumber);
    _courseId = CourseCatalog.byId(widget.controller.activeCourseId) != null
        ? widget.controller.activeCourseId
        : 'basic';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _rollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AlertDialog(
      backgroundColor: const Color(0xF0151310),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
      ),
      title: Text(c.tr('प्रोफाइल अपडेट करें', 'Edit Profile')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            decoration: InputDecoration(labelText: c.tr('नाम', 'Name')),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _rollCtrl,
            decoration: InputDecoration(
              labelText: c.tr('रोल नंबर', 'Roll Number'),
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _courseId,
            dropdownColor: AppColors.surfaceElevated,
            items: CourseCatalog.courses
                .map(
                  (co) => DropdownMenuItem(
                    value: co.id,
                    child: Text(co.name),
                  ),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _courseId = v);
            },
            decoration: InputDecoration(
              labelText: c.tr('मुख्य कोर्स', 'Primary Course'),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(c.tr('रद्द', 'Cancel')),
        ),
        FilledButton(
          onPressed: () {
            c.updateProfile(
              name: _nameCtrl.text,
              roll: _rollCtrl.text,
              courseId: _courseId,
            );
            Navigator.pop(context);
          },
          child: Text(c.tr('सेव', 'Save')),
        ),
      ],
    );
  }
}

class _AddStudentDialog extends StatefulWidget {
  final AppController controller;

  const _AddStudentDialog({required this.controller});

  @override
  State<_AddStudentDialog> createState() => _AddStudentDialogState();
}

class _AddStudentDialogState extends State<_AddStudentDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _rollCtrl;
  String _courseId = 'basic';

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController();
    _rollCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _rollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    return AlertDialog(
      backgroundColor: const Color(0xF0151310),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
      ),
      title: Text(c.tr('नया छात्र जोड़ें', 'Add Student')),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameCtrl,
            decoration: InputDecoration(labelText: c.tr('छात्र नाम', 'Name')),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _rollCtrl,
            decoration: InputDecoration(labelText: c.tr('रोल नंबर', 'Roll No')),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: _courseId,
            dropdownColor: AppColors.surfaceElevated,
            items: const [
              DropdownMenuItem(value: 'basic', child: Text('Basic')),
              DropdownMenuItem(value: 'dca', child: Text('DCA')),
              DropdownMenuItem(value: 'adca', child: Text('ADCA')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _courseId = v);
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(c.tr('रद्द', 'Cancel')),
        ),
        FilledButton(
          onPressed: () {
            if (_nameCtrl.text.trim().isNotEmpty &&
                _rollCtrl.text.trim().isNotEmpty) {
              c.addStudent(
                name: _nameCtrl.text,
                rollNumber: _rollCtrl.text,
                courseId: _courseId,
              );
            }
            Navigator.pop(context);
          },
          child: Text(c.tr('जोड़ें', 'Add')),
        ),
      ],
    );
  }
}

class _AddQuestionDialog extends StatefulWidget {
  final AppController controller;

  const _AddQuestionDialog({required this.controller});

  @override
  State<_AddQuestionDialog> createState() => _AddQuestionDialogState();
}

class _AddQuestionDialogState extends State<_AddQuestionDialog> {
  late final TextEditingController _qCtrl;
  late final TextEditingController _aCtrl;
  late final TextEditingController _bCtrl;
  late final TextEditingController _cCtrl;
  late final TextEditingController _dCtrl;
  late final TextEditingController _expCtrl;
  String _courseId = 'basic';
  int _chapterNumber = 1;
  int _correctIdx = 0;

  @override
  void initState() {
    super.initState();
    _qCtrl = TextEditingController();
    _aCtrl = TextEditingController();
    _bCtrl = TextEditingController();
    _cCtrl = TextEditingController();
    _dCtrl = TextEditingController();
    _expCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _qCtrl.dispose();
    _aCtrl.dispose();
    _bCtrl.dispose();
    _cCtrl.dispose();
    _dCtrl.dispose();
    _expCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.controller;
    final selectedCourse = CourseCatalog.byId(_courseId) ?? CourseCatalog.courses.first;
    final chapters = selectedCourse.chapters;
    final canSave = _qCtrl.text.trim().isNotEmpty &&
        _aCtrl.text.trim().isNotEmpty &&
        _bCtrl.text.trim().isNotEmpty &&
        _cCtrl.text.trim().isNotEmpty &&
        _dCtrl.text.trim().isNotEmpty;

    return AlertDialog(
      backgroundColor: const Color(0xF0151310),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.goldLight.withValues(alpha: .28)),
      ),
      title: Text(c.tr('नया 4-Option MCQ जोड़ें', 'Add Custom MCQ')),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _courseId,
              dropdownColor: AppColors.surfaceElevated,
              items: const [
                DropdownMenuItem(value: 'basic', child: Text('Basic')),
                DropdownMenuItem(value: 'dca', child: Text('DCA')),
                DropdownMenuItem(value: 'adca', child: Text('ADCA')),
              ],
              onChanged: (v) {
                if (v != null) {
                  setState(() {
                    _courseId = v;
                    _chapterNumber = 1;
                  });
                }
              },
              decoration: InputDecoration(labelText: c.tr('कोर्स', 'Course')),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              key: ValueKey('ch_$_courseId'),
              initialValue: _chapterNumber,
              dropdownColor: AppColors.surfaceElevated,
              isExpanded: true,
              items: chapters
                  .map(
                    (ch) => DropdownMenuItem(
                      value: ch.number,
                      child: Text(
                        'Ch ${ch.number}: ${ch.title.resolve(c.hindi)}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _chapterNumber = v);
              },
              decoration: InputDecoration(labelText: c.tr('अध्याय', 'Chapter')),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _qCtrl,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(labelText: c.tr('प्रश्न', 'Question')),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _aCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Option A'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _bCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Option B'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _cCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Option C'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _dCtrl,
              onChanged: (_) => setState(() {}),
              decoration: const InputDecoration(labelText: 'Option D'),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<int>(
              initialValue: _correctIdx,
              dropdownColor: AppColors.surfaceElevated,
              items: const [
                DropdownMenuItem(value: 0, child: Text('Correct: Option A')),
                DropdownMenuItem(value: 1, child: Text('Correct: Option B')),
                DropdownMenuItem(value: 2, child: Text('Correct: Option C')),
                DropdownMenuItem(value: 3, child: Text('Correct: Option D')),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _correctIdx = v);
              },
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _expCtrl,
              decoration: InputDecoration(
                labelText: c.tr('व्याख्या', 'Explanation'),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(c.tr('रद्द', 'Cancel')),
        ),
        FilledButton(
          onPressed: !canSave
              ? null
              : () {
                  final opts = [
                    _aCtrl.text.trim(),
                    _bCtrl.text.trim(),
                    _cCtrl.text.trim(),
                    _dCtrl.text.trim(),
                  ];
                  c.addCustomQuestion(
                    ExamQuestion(
                      id: AppController.generateId('custom'),
                      courseId: _courseId,
                      chapterId: '${_courseId}_$_chapterNumber',
                      prompt: BilingualText(
                        hi: _qCtrl.text.trim(),
                        en: _qCtrl.text.trim(),
                      ),
                      options: opts
                          .map((o) => BilingualText(hi: o, en: o))
                          .toList(),
                      correctOptionIndex: _correctIdx,
                      explanation: BilingualText(
                        hi: _expCtrl.text.trim().isEmpty
                            ? 'शिक्षक द्वारा जोड़ा गया प्रश्न।'
                            : _expCtrl.text.trim(),
                        en: _expCtrl.text.trim().isEmpty
                            ? 'Custom teacher question.'
                            : _expCtrl.text.trim(),
                      ),
                      isCustom: true,
                    ),
                  );
                  Navigator.pop(context);
                },
          child: Text(c.tr('सेव', 'Save')),
        ),
      ],
    );
  }
}
