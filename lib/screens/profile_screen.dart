import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/course_catalog.dart';
import '../models/course_models.dart';
import '../services/app_controller.dart';
import '../theme/app_theme.dart';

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
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 30),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: goldCardDecoration(
            radius: 22,
            borderOpacity: 0.4,
            gradient: true,
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: AppColors.gold.withOpacity(.2),
                child: Icon(
                  c.teacherMode ? Icons.school : Icons.person,
                  color: AppColors.goldLight,
                  size: 30,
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
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${c.rollNumber} • ${c.activeCourseId.toUpperCase()}',
                      style: const TextStyle(
                        color: AppColors.goldLight,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: c.tr('प्रोफाइल संपादित करें', 'Edit profile'),
                onPressed: _showEditProfileDialog,
                icon: const Icon(Icons.edit, color: AppColors.gold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          decoration: goldCardDecoration(radius: 16, borderOpacity: 0.2),
          child: Column(
            children: [
              SwitchListTile(
                activeColor: AppColors.gold,
                title: Text(c.tr('हिंदी भाषा', 'Hindi Language')),
                subtitle: Text(
                  c.tr('हिंदी / English बदलें', 'Switch between Hindi & English'),
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
                value: c.hindi,
                onChanged: (_) => c.toggleLanguage(),
              ),
              const Divider(height: 1),
              SwitchListTile(
                activeColor: AppColors.gold,
                title: Text(c.tr('टीचर मोड', 'Teacher Mode')),
                subtitle: Text(
                  c.tr(
                    'छात्र सूची, उपस्थिति, कस्टम नोट्स और प्रश्न',
                    'Students, attendance, custom notes & questions',
                  ),
                  style: const TextStyle(color: AppColors.muted, fontSize: 11),
                ),
                value: c.teacherMode,
                onChanged: (_) => c.toggleRole(),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          c.tr('सीखने की प्रगति', 'Progress Overview'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _statCard(
              '${c.completedChapterIds.length}/${c.totalChaptersCount}',
              c.tr('अध्याय पूर्ण', 'Chapters'),
              AppColors.goldLight,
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
                c.tr('शिक्षक टूल्स — छात्र व उपस्थिति', 'Teacher Tools — Roster'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton.icon(
                onPressed: _showAddStudentDialog,
                icon: const Icon(Icons.person_add, size: 16, color: AppColors.gold),
                label: Text(
                  c.tr('छात्र जोड़ें', 'Add'),
                  style: const TextStyle(color: AppColors.gold),
                ),
              ),
            ],
          ),
          ...c.students.map((s) {
            final pct = s.attendancePercent.toStringAsFixed(0);
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: goldCardDecoration(radius: 14, borderOpacity: 0.2),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.name,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${s.rollNumber} • ${s.courseId.toUpperCase()} • ${s.presentDays}/${s.totalDays} ($pct%)',
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Present',
                    icon: const Icon(Icons.check_circle, color: AppColors.success),
                    onPressed: () => c.markAttendance(s.id, present: true),
                  ),
                  IconButton(
                    tooltip: 'Absent',
                    icon: const Icon(Icons.cancel, color: AppColors.danger),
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
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.goldLight,
                side: const BorderSide(color: AppColors.gold),
              ),
              onPressed: _showAddQuestionDialog,
              icon: const Icon(Icons.add_circle_outline, size: 18),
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
          c.tr('बैकअप और रीस्टोर (Phase 6)', 'Backup & Restore'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: goldCardDecoration(radius: 16, borderOpacity: 0.25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${c.tr('अंतिम बैकअप', 'Last backup')}: $backupLabel',
                style: const TextStyle(color: AppColors.muted, fontSize: 11.5),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: Colors.black,
                      ),
                      onPressed: _exportBackup,
                      icon: const Icon(Icons.backup, size: 18),
                      label: Text(
                        c.tr('बैकअप कॉपी करें', 'Export JSON'),
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.goldLight,
                        side: const BorderSide(color: AppColors.gold),
                      ),
                      onPressed: _showRestoreDialog,
                      icon: const Icon(Icons.restore, size: 18),
                      label: Text(c.tr('रीस्टोर करें', 'Restore')),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          c.tr(
            'ऑफलाइन टेस्टिंग व परफॉरमेंस (Phase 6)',
            'Offline Testing & Performance',
          ),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: goldCardDecoration(radius: 16, borderOpacity: 0.25),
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
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.goldLight,
                    side: const BorderSide(color: AppColors.gold),
                  ),
                  onPressed: () {
                    setState(() {
                      _diagnostics = c.runOfflineDiagnostics();
                    });
                  },
                  icon: const Icon(Icons.verified_user_outlined, size: 18),
                  label: Text(
                    c.tr('ऑफलाइन सेल्फ-टेस्ट चलाएँ', 'Run Offline Diagnostics'),
                  ),
                ),
              ),
              if (_diagnostics != null) ...[
                const SizedBox(height: 12),
                ..._diagnostics!.map(
                  (d) => Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      children: [
                        Icon(
                          d.passed ? Icons.check_circle : Icons.error,
                          color: d.passed ? AppColors.success : AppColors.danger,
                          size: 17,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            d.label,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        Text(
                          d.detail,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 10.5,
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
          icon: const Icon(Icons.delete_forever, color: AppColors.danger),
          label: Text(
            c.tr('सभी प्रगति रीसेट करें', 'Reset All Local Data'),
            style: const TextStyle(color: AppColors.danger),
          ),
        ),
      ],
    );
  }

  Widget _statCard(String value, String label, Color color) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(
            color: AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: TextStyle(
                  color: color,
                  fontSize: 15.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(color: AppColors.muted, fontSize: 10),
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
        backgroundColor: AppColors.surface,
        title: Text(c.tr('बैकअप तैयार व कॉपी हुआ', 'Backup Exported & Copied')),
        content: SizedBox(
          width: double.maxFinite,
          height: 220,
          child: SingleChildScrollView(
            child: SelectableText(
              jsonText,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 10.5),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK', style: TextStyle(color: AppColors.gold)),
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
        backgroundColor: AppColors.surface,
        title: Text(c.tr('बैकअप JSON पेस्ट करें', 'Paste Backup JSON')),
        content: TextField(
          controller: textCtrl,
          maxLines: 7,
          decoration: InputDecoration(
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
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.gold,
              foregroundColor: Colors.black,
            ),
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
          backgroundColor: AppColors.surface,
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
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: Colors.black,
              ),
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
          backgroundColor: AppColors.surface,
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
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: Colors.black,
              ),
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
          backgroundColor: AppColors.surface,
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
                  decoration: InputDecoration(labelText: 'Option A'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: bCtrl,
                  decoration: InputDecoration(labelText: 'Option B'),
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
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: Colors.black,
              ),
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
                        BilingualText(hi: aCtrl.text.trim(), en: aCtrl.text.trim()),
                        BilingualText(hi: bCtrl.text.trim(), en: bCtrl.text.trim()),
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
        backgroundColor: AppColors.surface,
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
