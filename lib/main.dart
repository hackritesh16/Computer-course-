import 'package:flutter/material.dart';

void main() => runApp(const ComputerCourseApp());

const gold = Color(0xFFD6AE55);
const goldLight = Color(0xFFF2D58A);
const background = Color(0xFF090909);
const surface = Color(0xFF171717);
const muted = Color(0xFFAAA6A0);

class ComputerCourseApp extends StatefulWidget {
  const ComputerCourseApp({super.key});

  @override
  State<ComputerCourseApp> createState() => _ComputerCourseAppState();
}

class _ComputerCourseAppState extends State<ComputerCourseApp> {
  bool hindi = true;
  bool teacherMode = false;
  int selectedTab = 0;

  String tr(String hi, String en) => hindi ? hi : en;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Computer Course',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(primary: gold, secondary: goldLight, surface: surface),
        useMaterial3: true,
      ),
      home: Scaffold(
        body: SafeArea(
          child: IndexedStack(
            index: selectedTab,
            children: [_home(), _placeholder(tr('मेरे कोर्स', 'My Courses'), Icons.menu_book),
              _placeholder(tr('टेस्ट और अभ्यास', 'Tests & Practice'), Icons.fact_check),
              _placeholder(tr('प्रोफाइल', 'Profile'), Icons.person)],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (value) => setState(() => selectedTab = value),
          backgroundColor: const Color(0xFF111111),
          indicatorColor: gold.withOpacity(.17),
          destinations: [
            NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home, color: gold), label: tr('होम', 'Home')),
            NavigationDestination(icon: const Icon(Icons.menu_book_outlined), selectedIcon: const Icon(Icons.menu_book, color: gold), label: tr('कोर्स', 'Courses')),
            NavigationDestination(icon: const Icon(Icons.fact_check_outlined), selectedIcon: const Icon(Icons.fact_check, color: gold), label: tr('टेस्ट', 'Tests')),
            NavigationDestination(icon: const Icon(Icons.person_outline), selectedIcon: const Icon(Icons.person, color: gold), label: tr('प्रोफाइल', 'Profile')),
          ],
        ),
      ),
    );
  }

  Widget _home() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Row(children: [
          Container(width: 44, height: 44,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),
              gradient: const LinearGradient(colors: [goldLight, gold])),
            child: const Icon(Icons.computer, color: Colors.black, size: 25)),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('COMPUTER COURSE', style: TextStyle(letterSpacing: 1.5, fontWeight: FontWeight.w900, fontSize: 15)),
            Text('LEARN • PRACTICE • GROW', style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.2)),
          ])),
          IconButton(tooltip: 'Switch language', onPressed: () => setState(() => hindi = !hindi),
            icon: const Icon(Icons.language, color: gold)),
          IconButton(tooltip: 'Switch role', onPressed: () => setState(() => teacherMode = !teacherMode),
            icon: Icon(teacherMode ? Icons.school : Icons.person, color: gold)),
        ]),
        const SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: gold.withOpacity(.45)),
            gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight,
              colors: [Color(0xFF292117), Color(0xFF15120D), Color(0xFF101010)]),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: gold.withOpacity(.13), borderRadius: BorderRadius.circular(30)),
              child: Text(teacherMode ? 'TEACHER MODE' : 'YOUR LEARNING JOURNEY',
                style: const TextStyle(color: goldLight, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1.1))),
            const SizedBox(height: 15),
            Text(teacherMode ? tr('नमस्ते शिक्षक!', 'Welcome, Teacher!') : tr('नमस्ते विद्यार्थी!', 'Welcome, Student!'),
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text(tr('आज कुछ नया सीखते हैं।', 'Let’s learn something new today.'),
              style: const TextStyle(color: muted, fontSize: 13)),
            const SizedBox(height: 20),
            Row(children: [
              _stat('03', tr('कोर्स', 'Courses'), Icons.library_books),
              const SizedBox(width: 10),
              _stat('100%', tr('ऑफलाइन', 'Offline'), Icons.wifi_off),
              const SizedBox(width: 10),
              _stat('2', tr('भाषाएँ', 'Languages'), Icons.translate),
            ]),
          ]),
        ),
        const SizedBox(height: 27),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(tr('अपने कोर्स चुनें', 'Choose Your Course'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          Text(tr('सभी खुले हैं', 'All chapters open'), style: const TextStyle(color: gold, fontSize: 11)),
        ]),
        const SizedBox(height: 13),
        _courseCard('01', 'Basic Computer Course', tr('कंप्यूटर की शुरुआत', 'Start from the fundamentals'),
          tr('शुरुआती स्तर • हिंदी + English', 'Beginner • Hindi + English'), Icons.computer, '12',
          ['Introduction to Computer', 'Computer Fundamentals', 'Input and Output Devices', 'Memory and Storage',
           'Operating System', 'MS Paint', 'Notepad', 'MS Word', 'Internet and Email', 'Computer Security',
           'Revision', 'Final Examination']),
        _courseCard('02', 'DCA', tr('डिप्लोमा इन कंप्यूटर एप्लीकेशन', 'Diploma in Computer Applications'),
          tr('मध्यम स्तर • हिंदी + English', 'Intermediate • Hindi + English'), Icons.desktop_windows, '12',
          ['Computer Fundamentals', 'Operating System', 'MS Word Advanced', 'MS Excel', 'MS PowerPoint',
           'Database Basics', 'Internet and Networking', 'Computer Security', 'Office Automation',
           'Practical Projects', 'Revision', 'Final Examination']),
        _courseCard('03', 'ADCA', tr('एडवांस्ड डिप्लोमा', 'Advanced Diploma in Computer Applications'),
          tr('एडवांस स्तर • हिंदी + English', 'Advanced • Hindi + English'), Icons.code, '12',
          ['Advanced Computer Fundamentals', 'Advanced Excel', 'Tally and Accounting', 'HTML Fundamentals',
           'CSS Fundamentals', 'Programming Basics', 'Database Management', 'Photoshop Basics',
           'Computer Hardware', 'Networking', 'Web Projects', 'Final Examination']),
        const SizedBox(height: 15),
        Text(tr('सीखने का तरीका', 'How learning works'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 13),
        Row(children: [
          _step(Icons.menu_book, tr('पढ़ें', 'Learn'), '01'),
          _step(Icons.edit_note, tr('अभ्यास', 'Practice'), '02'),
          _step(Icons.quiz, tr('टेस्ट', 'Test'), '03'),
          _step(Icons.emoji_events, tr('रिजल्ट', 'Result'), '04'),
        ]),
      ],
    );
  }

  Widget _stat(String value, String label, IconData icon) => Expanded(child: Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 5),
    decoration: BoxDecoration(color: Colors.black.withOpacity(.25), borderRadius: BorderRadius.circular(14)),
    child: Column(children: [
      Icon(icon, color: gold, size: 17), const SizedBox(height: 7),
      Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: goldLight)),
      const SizedBox(height: 3), Text(label, style: const TextStyle(fontSize: 9, color: muted)),
    ]),
  ));

  Widget _courseCard(String number, String title, String subtitle, String detail, IconData icon,
      String chapterCount, List<String> chapters) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Material(color: surface, borderRadius: BorderRadius.circular(19),
      child: InkWell(borderRadius: BorderRadius.circular(19),
        onTap: () => Navigator.push(context, MaterialPageRoute(
          builder: (_) => CoursePage(course: title, chapters: chapters, hindi: hindi))),
        child: Container(padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(19), border: Border.all(color: gold.withOpacity(.20))),
          child: Row(children: [
            Container(width: 52, height: 58,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(colors: [gold.withOpacity(.25), gold.withOpacity(.06)])),
              child: Icon(icon, color: gold, size: 27)),
            const SizedBox(width: 13),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$number  $title', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
              const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: muted, fontSize: 11)),
              const SizedBox(height: 7), Text(detail, style: const TextStyle(color: goldLight, fontSize: 9)),
            ])),
            Column(children: [
              Text(chapterCount, style: const TextStyle(color: gold, fontWeight: FontWeight.w900, fontSize: 17)),
              Text(tr('अध्याय', 'Chapters'), style: const TextStyle(color: muted, fontSize: 9)),
              const SizedBox(height: 5), const Icon(Icons.arrow_forward_ios, size: 12, color: gold),
            ]),
          ]),
        ),
      ),
    ),
  );

  Widget _step(IconData icon, String label, String number) => Expanded(child: Column(children: [
    Container(width: 48, height: 48,
      decoration: BoxDecoration(shape: BoxShape.circle, color: gold.withOpacity(.10), border: Border.all(color: gold.withOpacity(.4))),
      child: Icon(icon, color: gold, size: 21)),
    const SizedBox(height: 7), Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
    Text(number, style: const TextStyle(color: muted, fontSize: 9)),
  ]));

  Widget _placeholder(String title, IconData icon) => Center(child: Padding(
    padding: const EdgeInsets.all(28),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: gold, size: 55), const SizedBox(height: 18),
      Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      Text(tr('यह सेक्शन अगले डेवलपमेंट चरण में तैयार होगा।', 'This section will be built in the next development phase.'),
        textAlign: TextAlign.center, style: const TextStyle(color: muted, height: 1.5)),
    ]),
  ));
}

class CoursePage extends StatelessWidget {
  final String course;
  final List<String> chapters;
  final bool hindi;
  const CoursePage({super.key, required this.course, required this.chapters, required this.hindi});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(backgroundColor: background, title: Text(course, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800))),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      Container(padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Color(0xFF302719), Color(0xFF17130D)]),
          border: Border.all(color: gold.withOpacity(.4))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('COURSE LEARNING PATH', style: TextStyle(color: goldLight, fontSize: 10, letterSpacing: 1.3)),
          const SizedBox(height: 8), Text(course, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 5), Text('${chapters.length} Chapters • Offline', style: const TextStyle(color: muted, fontSize: 11)),
          const SizedBox(height: 13),
          Text(hindi ? 'सभी अध्याय खुले हैं। किसी भी क्रम में पढ़ें।' : 'All chapters are open. Learn in your own order.',
            style: const TextStyle(color: goldLight, fontSize: 11)),
        ])),
      const SizedBox(height: 22),
      Text(hindi ? 'सभी अध्याय' : 'All Chapters', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      const SizedBox(height: 10),
      ...chapters.asMap().entries.map((entry) => Container(
        margin: const EdgeInsets.only(bottom: 9),
        decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(14),
          border: Border.all(color: gold.withOpacity(.15))),
        child: ListTile(
          leading: CircleAvatar(backgroundColor: gold.withOpacity(.13),
            child: Text('${entry.key + 1}', style: const TextStyle(color: gold, fontWeight: FontWeight.bold))),
          title: Text(entry.value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          subtitle: Text(hindi ? 'नोट्स • अभ्यास • टेस्ट' : 'Notes • Practice • Test',
            style: const TextStyle(color: muted, fontSize: 10)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: gold),
          onTap: () => showDialog(context: context, builder: (_) => AlertDialog(
            backgroundColor: surface, title: Text(entry.value),
            content: Text(hindi
              ? 'इस अध्याय में हिंदी और English Notes, उदाहरण, MCQ, Short और Long Questions तथा Practical Lesson जोड़े जाएँगे।'
              : 'This chapter will include Hindi and English notes, examples, MCQs, short and long questions, and practical lessons.'),
            actions: [TextButton(onPressed: () => Navigator.pop(context),
              child: const Text('OK', style: TextStyle(color: gold)))],
          )),
        ),
      )),
    ]),
  );
}
