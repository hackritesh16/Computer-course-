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
                        color: AppColors.gold.withOpacity(.28),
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
                activeColor: AppColors.goldLight,
                title: Text(c.tr('हिंदी भाषा', 'Hindi Language')),
                subtitle: Text(
                  c.tr('हिंदी / English बदलें', 'Switch between Hindi & English'),
                  style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
                ),
                value: c.hindi,
                onChanged: (_) => c.toggleLanguage(),
              ),
              Divider(height: 1, color: Colors.white.withOpacity(.08)),
              SwitchListTile(
                activeColor: AppColors.goldLight,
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
        const SizedBox(height: 22),
        Text(
          c.tr('सीखने की प्रगति', 'Progress Overview'),
          style: AppText.titleLarge,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _statCard(
              '${c.completedChapterIds.length}/${c.totalChaptersCount}',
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
          ? AppColors.goldLight.withOpacity(.62)
          : Colors.white.withOpacity(.14),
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
                  ? AppColors.gold.withOpacity(.28)
                  : Colors.white.withOpacity(.08),
              border: Border.all(
                color: active
                    ? AppColors.goldLight.withOpacity(.55)
                    : Colors.white.withOpacity(.14),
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
            color: Colors.white.withOpacity(.05),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: Colors.white.withOpacity(.10),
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
          side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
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
    final textCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xF0151310),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
        ),
        title: Text(c.tr('बैकअप JSON पेस्ट करें', 'Paste Backup JSON')),
        content: TextField(
          controller: textCtrl,
          maxLines: 7,
          decoration: const InputDecoration(
            hintText: '{"schemaVersion": 2, ...}',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final data = await Clipboard.getData('text/plain');
              if (data?.text != null) {
                textCtrl.text = data!.text!;
              }
            },
            child: Text(c.tr('पेस्ट', 'Paste')),
          ),
          FilledButton(
            onPressed: () {
              final err = c.restoreFromBackupJson(textCtrl.text);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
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
      ),
    );
  }

  void _showEditProfileDialog() {
    final c = widget.controller;
    final nameCtrl = TextEditingController(text: c.studentName);
    final rollCtrl = TextEditingController(text: c.rollNumber);
    String courseId = c.activeCourseId;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: const Color(0xF0151310),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
          ),
          title: Text(c.tr('प्रोफाइल अपडेट करें', 'Edit Profile')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: c.tr('नाम', 'Name')),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: rollCtrl,
                decoration: InputDecoration(
                  labelText: c.tr('रोल नंबर', 'Roll Number'),
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: courseId,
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
                  if (v != null) setLocal(() => courseId = v);
                },
                decoration: InputDecoration(
                  labelText: c.tr('मुख्य कोर्स', 'Primary Course'),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(c.tr('रद्द', 'Cancel')),
            ),
            FilledButton(
              onPressed: () {
                c.updateProfile(
                  name: nameCtrl.text,
                  roll: rollCtrl.text,
                  courseId: courseId,
                );
                Navigator.pop(ctx);
              },
              child: Text(c.tr('सेव', 'Save')),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddStudentDialog() {
    final c = widget.controller;
    final nameCtrl = TextEditingController();
    final rollCtrl = TextEditingController();
    String courseId = 'basic';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: const Color(0xF0151310),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
          ),
          title: Text(c.tr('नया छात्र जोड़ें', 'Add Student')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(labelText: c.tr('छात्र नाम', 'Name')),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: rollCtrl,
                decoration: InputDecoration(labelText: c.tr('रोल नंबर', 'Roll No')),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: courseId,
                dropdownColor: AppColors.surfaceElevated,
                items: const [
                  DropdownMenuItem(value: 'basic', child: Text('Basic')),
                  DropdownMenuItem(value: 'dca', child: Text('DCA')),
                  DropdownMenuItem(value: 'adca', child: Text('ADCA')),
                ],
                onChanged: (v) {
                  if (v != null) setLocal(() => courseId = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(c.tr('रद्द', 'Cancel')),
            ),
            FilledButton(
              onPressed: () {
                if (nameCtrl.text.trim().isNotEmpty &&
                    rollCtrl.text.trim().isNotEmpty) {
                  c.addStudent(
                    name: nameCtrl.text,
                    rollNumber: rollCtrl.text,
                    courseId: courseId,
                  );
                }
                Navigator.pop(ctx);
              },
              child: Text(c.tr('जोड़ें', 'Add')),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddQuestionDialog() {
    final c = widget.controller;
    final qCtrl = TextEditingController();
    final aCtrl = TextEditingController();
    final bCtrl = TextEditingController();
    final expCtrl = TextEditingController();
    String courseId = 'basic';
    int correctIdx = 0;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: const Color(0xF0151310),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
          ),
          title: Text(c.tr('नया MCQ जोड़ें', 'Add Custom MCQ')),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<String>(
                  value: courseId,
                  dropdownColor: AppColors.surfaceElevated,
                  items: const [
                    DropdownMenuItem(value: 'basic', child: Text('Basic')),
                    DropdownMenuItem(value: 'dca', child: Text('DCA')),
                    DropdownMenuItem(value: 'adca', child: Text('ADCA')),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => courseId = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: qCtrl,
                  decoration: InputDecoration(labelText: c.tr('प्रश्न', 'Question')),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: aCtrl,
                  decoration: const InputDecoration(labelText: 'Option A'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: bCtrl,
                  decoration: const InputDecoration(labelText: 'Option B'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  value: correctIdx,
                  dropdownColor: AppColors.surfaceElevated,
                  items: const [
                    DropdownMenuItem(value: 0, child: Text('Correct: Option A')),
                    DropdownMenuItem(value: 1, child: Text('Correct: Option B')),
                  ],
                  onChanged: (v) {
                    if (v != null) setLocal(() => correctIdx = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: expCtrl,
                  decoration: InputDecoration(
                    labelText: c.tr('व्याख्या', 'Explanation'),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(c.tr('रद्द', 'Cancel')),
            ),
            FilledButton(
              onPressed: () {
                if (qCtrl.text.trim().isNotEmpty &&
                    aCtrl.text.trim().isNotEmpty &&
                    bCtrl.text.trim().isNotEmpty) {
                  c.addCustomQuestion(
                    ExamQuestion(
                      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
                      courseId: courseId,
                      chapterId: '${courseId}_1',
                      prompt: BilingualText(
                        hi: qCtrl.text.trim(),
                        en: qCtrl.text.trim(),
                      ),
                      options: [
                        BilingualText(
                          hi: aCtrl.text.trim(),
                          en: aCtrl.text.trim(),
                        ),
                        BilingualText(
                          hi: bCtrl.text.trim(),
                          en: bCtrl.text.trim(),
                        ),
                      ],
                      correctOptionIndex: correctIdx,
                      explanation: BilingualText(
                        hi: expCtrl.text.trim().isEmpty
                            ? 'शिक्षक द्वारा जोड़ा गया प्रश्न।'
                            : expCtrl.text.trim(),
                        en: expCtrl.text.trim().isEmpty
                            ? 'Custom teacher question.'
                            : expCtrl.text.trim(),
                      ),
                      isCustom: true,
                    ),
                  );
                }
                Navigator.pop(ctx);
              },
              child: Text(c.tr('सेव', 'Save')),
            ),
          ],
        ),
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
          side: BorderSide(color: AppColors.goldLight.withOpacity(.28)),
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
