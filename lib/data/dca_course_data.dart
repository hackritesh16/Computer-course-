import 'package:flutter/material.dart';

import '../models/course_models.dart';

final Course dcaCourse = Course(
  id: 'dca',
  code: '02',
  name: 'DCA',
  subtitle: const BilingualText(
    hi: 'डिप्लोमा इन कंप्यूटर एप्लीकेशन',
    en: 'Diploma in Computer Applications',
  ),
  levelLabel: const BilingualText(
    hi: 'मध्यम स्तर • अलग सिलेबस + Practical',
    en: 'Intermediate • Separate Syllabus + Practicals',
  ),
  duration: const BilingualText(hi: '6 महीने', en: '6 Months'),
  description: const BilingualText(
    hi: 'ऑफिस ऑटोमेशन, एडवांस Word, Excel फ़ॉर्मूले, PowerPoint, Database, Networking और प्रत्येक अध्याय के साथ Step-by-Step Practical Labs।',
    en: 'Hands-on diploma covering architecture, OS admin, advanced Word, Excel, PowerPoint, Access DB, networking, security, and 12 guided practical labs.',
  ),
  icon: Icons.desktop_windows,
  chapters: _dcaChapters,
);

const List<Chapter> _dcaChapters = [
  Chapter(
    id: 'dca_1',
    courseId: 'dca',
    number: 1,
    title: BilingualText(hi: 'कंप्यूटर आर्किटेक्चर व नंबर सिस्टम', en: 'Architecture & Number System'),
    summary: BilingualText(hi: 'Binary, Octal, Decimal, Hexadecimal और सिस्टम बस।', en: 'Binary, Octal, Decimal, Hexadecimal, and system buses.'),
    durationMinutes: 40,
    shortcuts: ['Base 2: Binary', 'Base 8: Octal', 'Base 16: Hexadecimal'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'नंबर सिस्टम कन्वर्ज़न', en: 'Number System Conversions'),
        content: BilingualText(
          hi: 'कंप्यूटर आंतरिक रूप से केवल बाइनरी (0 और 1) समझता है। मेमोरी और कलर कोड के लिए Hexadecimal (0–9, A–F) उपयोग होता है।',
          en: 'Computers operate natively in binary (0 and 1). Hexadecimal (0–9, A–F) compactly represents memory addresses and RGB colors.',
        ),
        codeSnippet: 'Decimal 10 = Binary 1010\nDecimal 15 = Hex F\nBinary 1111 = Decimal 15',
        keyPoints: [
          BilingualText(hi: 'Decimal → Binary: 2 से लगातार भाग देकर शेषफल उल्टा पढ़ें।', en: 'Decimal → Binary: divide by 2 repeatedly and read remainders bottom-up.'),
          BilingualText(hi: 'Hex में A=10, B=11, C=12, D=13, E=14, F=15।', en: 'In Hex: A=10, B=11, C=12, D=13, E=14, F=15.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'सिस्टम बस (System Bus)', en: 'System Bus Architecture'),
        content: BilingualText(
          hi: 'Data Bus डेटा, Address Bus मेमोरी लोकेशन और Control Bus सिग्नल स्थानांतरित करती है।',
          en: 'Data Bus moves data, Address Bus carries memory locations, and Control Bus coordinates read/write signals.',
        ),
        keyPoints: [
          BilingualText(hi: '64-bit प्रोसेसर एक बार में 64 बिट डेटा प्रोसेस करता है।', en: 'A 64-bit CPU processes 64 bits per clock word.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p1',
        title: BilingualText(hi: 'Windows Calculator में नंबर कन्वर्ज़न', en: 'Number Conversion in Windows Calculator'),
        objective: BilingualText(hi: 'Programmer मोड से Decimal, Binary और Hex की जाँच करना।', en: 'Verify Decimal, Binary, and Hex equivalents using Programmer mode.'),
        toolName: 'Windows Calculator',
        duration: '15 min',
        steps: [
          BilingualText(hi: 'Calculator खोलें और Menu → Programmer चुनें।', en: 'Open Calculator and switch mode to Programmer.'),
          BilingualText(hi: 'DEC चुनकर 45 टाइप करें और BIN/HEX मान नोट करें।', en: 'Select DEC, enter 45, and note BIN and HEX outputs.'),
          BilingualText(hi: 'कागज़ पर भाग विधि से वही परिणाम सिद्ध करें।', en: 'Manually verify the same result using division-by-2 method.'),
          BilingualText(hi: 'अपना जन्म-वर्ष भी Binary और Hex में बदलें।', en: 'Convert your birth year to Binary and Hex.'),
        ],
        expectedOutput: BilingualText(hi: '45 (DEC) = 101101 (BIN) = 2D (HEX) = 55 (OCT)।', en: '45 (DEC) = 101101 (BIN) = 2D (HEX) = 55 (OCT).'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_1_q1', courseId: 'dca', chapterId: 'dca_1',
        prompt: BilingualText(hi: 'बाइनरी नंबर सिस्टम का आधार (Base) क्या है?', en: 'What is the base of the Binary number system?'),
        options: [BilingualText(hi: '2', en: '2'), BilingualText(hi: '8', en: '8'), BilingualText(hi: '10', en: '10'), BilingualText(hi: '16', en: '16')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'बाइनरी में केवल दो अंक 0 और 1 होते हैं।', en: 'Binary uses only digits 0 and 1.'),
      ),
      ExamQuestion(
        id: 'dca_1_q2', courseId: 'dca', chapterId: 'dca_1',
        prompt: BilingualText(hi: 'Decimal 10 का बाइनरी मान क्या होगा?', en: 'Binary equivalent of Decimal 10 is:'),
        options: [BilingualText(hi: '1001', en: '1001'), BilingualText(hi: '1010', en: '1010'), BilingualText(hi: '1100', en: '1100'), BilingualText(hi: '1110', en: '1110')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '8 + 2 = 10 → 1010।', en: '8 + 2 = 10, so 1010 in binary.'),
      ),
      ExamQuestion(
        id: 'dca_1_q3', courseId: 'dca', chapterId: 'dca_1',
        prompt: BilingualText(hi: 'Hexadecimal में 15 को कैसे लिखा जाता है?', en: 'How is decimal 15 represented in Hexadecimal?'),
        options: [BilingualText(hi: 'D', en: 'D'), BilingualText(hi: 'E', en: 'E'), BilingualText(hi: 'F', en: 'F'), BilingualText(hi: 'A', en: 'A')],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'A=10 … F=15।', en: 'Hex digits A through F represent 10 through 15.'),
      ),
      ExamQuestion(
        id: 'dca_1_q4', courseId: 'dca', chapterId: 'dca_1', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Octal नंबर सिस्टम का आधार ______ होता है।', en: 'The base of the Octal number system is ______.'),
        acceptedAnswers: ['8'],
        explanation: BilingualText(hi: 'Octal में 0 से 7 तक कुल 8 अंक होते हैं।', en: 'Octal uses digits 0 through 7 (base 8).'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Data Bus और Address Bus में अंतर लिखें।', en: 'Differentiate Data Bus and Address Bus.'), answer: BilingualText(hi: 'Data Bus वास्तविक डेटा ले जाती है, Address Bus मेमोरी लोकेशन का पता।', en: 'Data Bus transfers actual values; Address Bus specifies where to read/write.')),
      ShortQuestion(question: BilingualText(hi: '1 Nibble में कितने बिट होते हैं?', en: 'How many bits are in 1 Nibble?'), answer: BilingualText(hi: '4 बिट = 1 निबल (आधा बाइट)।', en: '4 bits equal 1 nibble (half a byte).')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Decimal 125 को Binary, Octal और Hexadecimal में चरणबद्ध बदलें।', en: 'Convert Decimal 125 into Binary, Octal, and Hexadecimal step by step.'), outlineAnswer: BilingualText(hi: '125 → 1111101 (Bin), 175 (Oct), 7D (Hex)।', en: 'Show repeated division steps yielding 1111101 (Bin), 175 (Oct), 7D (Hex).')),
    ],
  ),
  Chapter(
    id: 'dca_2',
    courseId: 'dca',
    number: 2,
    title: BilingualText(hi: 'ऑपरेटिंग सिस्टम एडमिनिस्ट्रेशन', en: 'OS Administration & CLI'),
    summary: BilingualText(hi: 'Control Panel, Task Manager, User Accounts और CMD कमांड्स।', en: 'Control Panel, Task Manager, User Accounts, and CMD basics.'),
    durationMinutes: 40,
    shortcuts: ['Win + R : Run Dialog', 'Ctrl + Shift + Esc : Task Manager', 'dir / cd / mkdir / cls'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'आवश्यक CMD कमांड्स', en: 'Essential CMD Commands'),
        content: BilingualText(
          hi: 'Command Prompt (CLI) से फ़ाइलें और नेटवर्क बहुत तेज़ी से जांचे व प्रबंधित किए जाते हैं।',
          en: 'Command Prompt lets you manage files, folders, and network checks quickly using text commands.',
        ),
        codeSnippet: 'cd Desktop\nmkdir DCA_Lab\ncd DCA_Lab\ndir\nipconfig\ncls',
        keyPoints: [
          BilingualText(hi: 'mkdir: नया फ़ोल्डर बनाता है | rmdir: खाली फ़ोल्डर हटाता है।', en: 'mkdir creates a folder; rmdir deletes an empty folder.'),
          BilingualText(hi: 'ipconfig: IP एड्रेस दिखाता है | ping: कनेक्टिविटी जांचता है।', en: 'ipconfig shows IP details; ping checks reachability.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'सिस्टम प्रबंधन', en: 'System Management'),
        content: BilingualText(
          hi: 'Task Manager में हैंग हुए ऐप बंद करें, Startup ऐप्स नियंत्रित करें और CPU/RAM लोड देखें।',
          en: 'Use Task Manager to end frozen apps, disable heavy startup programs, and monitor CPU/RAM usage.',
        ),
        keyPoints: [
          BilingualText(hi: 'Administrator बनाम Standard User अकाउंट सुरक्षा बढ़ाता है।', en: 'Separate Admin and Standard user accounts improve safety.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p2',
        title: BilingualText(hi: 'CMD से फ़ोल्डर संरचना और IP जाँच', en: 'Folder Tree & Network Check via CMD'),
        objective: BilingualText(hi: 'बिना माउस के फ़ोल्डर बनाना और नेटवर्क जानकारी देखना।', en: 'Build folders and inspect local IP details using only the keyboard.'),
        toolName: 'Command Prompt (CMD)',
        duration: '20 min',
        steps: [
          BilingualText(hi: 'Win + R दबाकर cmd टाइप करें और Enter दबाएँ।', en: 'Press Win + R, type cmd, and hit Enter.'),
          BilingualText(hi: 'mkdir DCA_Practice चलाएँ और cd DCA_Practice से अंदर जाएँ।', en: 'Run mkdir DCA_Practice and cd DCA_Practice.'),
          BilingualText(hi: 'echo Hello DCA > note.txt और type note.txt चलाएँ।', en: 'Run echo Hello DCA > note.txt and type note.txt.'),
          BilingualText(hi: 'ipconfig चलाकर अपना IPv4 पता नोट करें।', en: 'Run ipconfig and note the IPv4 address.'),
        ],
        expectedOutput: BilingualText(hi: 'DCA_Practice फ़ोल्डर, note.txt फाइल और IPv4 आउटपुट स्क्रीन पर दिखेगा।', en: 'DCA_Practice folder created with note.txt plus visible IPv4 details.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_2_q1', courseId: 'dca', chapterId: 'dca_2',
        prompt: BilingualText(hi: 'CMD में स्क्रीन साफ़ करने की कमांड कौन सी है?', en: 'Which CMD command clears the terminal screen?'),
        options: [BilingualText(hi: 'clear', en: 'clear'), BilingualText(hi: 'cls', en: 'cls'), BilingualText(hi: 'del', en: 'del'), BilingualText(hi: 'dir', en: 'dir')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'cls (Clear Screen) Windows CMD स्क्रीन साफ करता है।', en: 'cls clears Windows Command Prompt output.'),
      ),
      ExamQuestion(
        id: 'dca_2_q2', courseId: 'dca', chapterId: 'dca_2',
        prompt: BilingualText(hi: 'डायरेक्टरी की फ़ाइलों की सूची दिखाने की कमांड:', en: 'Command to list files in a directory in CMD?'),
        options: [BilingualText(hi: 'dir', en: 'dir'), BilingualText(hi: 'md', en: 'md'), BilingualText(hi: 'copy', en: 'copy'), BilingualText(hi: 'ren', en: 'ren')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'dir फ़ाइल और उप-फ़ोल्डरों की सूची दिखाता है।', en: 'dir lists files and subdirectories.'),
      ),
      ExamQuestion(
        id: 'dca_2_q3', courseId: 'dca', chapterId: 'dca_2',
        prompt: BilingualText(hi: 'Run डायलॉग खोलने की शॉर्टकट कुंजी:', en: 'Shortcut to open the Windows Run dialog?'),
        options: [BilingualText(hi: 'Win + R', en: 'Win + R'), BilingualText(hi: 'Win + S', en: 'Win + S'), BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'), BilingualText(hi: 'Alt + R', en: 'Alt + R')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Win + R से cmd, calc, winword आदि तुरंत खुलते हैं।', en: 'Win + R launches commands like cmd, calc, winword.'),
      ),
      ExamQuestion(
        id: 'dca_2_q4', courseId: 'dca', chapterId: 'dca_2', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Windows में IP एड्रेस देखने की CMD कमांड ______ है।', en: 'The CMD command to view IP address details is ______.'),
        acceptedAnswers: ['ipconfig'],
        explanation: BilingualText(hi: 'ipconfig नेटवर्क एडेप्टर का IP विवरण दिखाता है।', en: 'ipconfig displays network interface IP settings.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Task Manager के दो उपयोग बताएँ।', en: 'State two uses of Task Manager.'), answer: BilingualText(hi: 'हैंग ऐप बंद करना और CPU/RAM/Disk उपयोग मॉनिटर करना।', en: 'Ending unresponsive tasks and monitoring CPU/RAM usage.')),
      ShortQuestion(question: BilingualText(hi: 'mkdir और cd में क्या अंतर है?', en: 'Difference between mkdir and cd?'), answer: BilingualText(hi: 'mkdir नया फ़ोल्डर बनाता है; cd फ़ोल्डर के अंदर जाता है।', en: 'mkdir creates a folder; cd changes current directory.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'GUI और CLI में अंतर बताते हुए 8 महत्वपूर्ण CMD कमांड लिखें।', en: 'Compare GUI vs CLI and describe 8 essential Windows CMD commands.'), outlineAnswer: BilingualText(hi: 'cd, dir, mkdir, rmdir, copy, move, del, cls, ipconfig, ping।', en: 'Compare usability/automation and explain 8 commands with syntax.')),
    ],
  ),
  Chapter(
    id: 'dca_3',
    courseId: 'dca',
    number: 3,
    title: BilingualText(hi: 'MS Word एडवांस', en: 'MS Word Advanced'),
    summary: BilingualText(hi: 'Mail Merge, Styles, Table of Contents, Macros और Track Changes।', en: 'Mail Merge, Styles, Table of Contents, Macros, and Track Changes.'),
    durationMinutes: 45,
    shortcuts: ['Ctrl + Enter : Page Break', 'Ctrl + K : Hyperlink', 'Ctrl + Shift + E : Track Changes'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'Mail Merge तकनीक', en: 'Mail Merge Workflow'),
        content: BilingualText(
          hi: 'Mail Merge की मदद से एक ही लेटर/सर्टिफिकेट टेम्पलेट को सैकड़ों नाम और पतों के लिए एक क्लिक में तैयार किया जाता है।',
          en: 'Mail Merge combines one template document with an Excel recipient list to generate hundreds of personalized letters or certificates.',
        ),
        keyPoints: [
          BilingualText(hi: 'Main Document + Data Source (Excel) = Merged Output।', en: 'Main Document + Data Source (Excel) = Merged Output.'),
          BilingualText(hi: 'Greeting Line और Merge Fields का सही प्लेसमेंट आवश्यक है।', en: 'Insert Merge Fields like <<Name>> and <<Course>> cleanly.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Styles और Table of Contents', en: 'Styles & Table of Contents'),
        content: BilingualText(
          hi: 'Heading 1/2 स्टाइल्स लगाने के बाद References टैब से अपने आप विषयानुक्रमणिका (TOC) बन जाती है।',
          en: 'Applying Heading 1/2 styles lets Word auto-generate an updatable Table of Contents from the References tab.',
        ),
        keyPoints: [
          BilingualText(hi: 'Section Break से एक ही डॉक्यूमेंट में Portrait व Landscape पेज रखें।', en: 'Use Section Breaks to mix Portrait and Landscape pages.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p3',
        title: BilingualText(hi: 'Mail Merge से 5 विद्यार्थियों का प्रमाण-पत्र', en: 'Generate 5 Certificates Using Mail Merge'),
        objective: BilingualText(hi: 'Excel शीट से MS Word में ऑटोमैटिक नाम व कोर्स जोड़ना।', en: 'Merge an Excel student list into a formatted MS Word certificate template.'),
        toolName: 'MS Word + MS Excel',
        duration: '30 min',
        steps: [
          BilingualText(hi: 'Excel में Name, Course, RollNo, Grade कॉलम वाली 5 पंक्तियाँ बनाएँ।', en: 'Create an Excel table with Name, Course, RollNo, and Grade for 5 students.'),
          BilingualText(hi: 'Word में Landscape पेज पर प्रमाण-पत्र का डिज़ाइन बनाएँ।', en: 'Design a Landscape certificate border/layout in MS Word.'),
          BilingualText(hi: 'Mailings → Select Recipients → Use an Existing List चुनें।', en: 'Go to Mailings → Select Recipients → Use an Existing List.'),
          BilingualText(hi: 'Insert Merge Field से फ़ील्ड रखें और Finish & Merge → Edit Individual Documents चुनें।', en: 'Insert merge fields and click Finish & Merge → Edit Individual Documents.'),
        ],
        expectedOutput: BilingualText(hi: 'एक ही फ़ाइल में 5 अलग-अलग नामों के तैयार प्रमाण-पत्र बन जाएँगे।', en: '5 distinct ready-to-print certificates in a single generated document.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_3_q1', courseId: 'dca', chapterId: 'dca_3',
        prompt: BilingualText(hi: 'एक पत्र को 100 लोगों के अलग-अलग नाम से तैयार करने के लिए कौन सा फीचर उपयोग होता है?', en: 'Which Word feature creates personalized letters for 100 recipients?'),
        options: [BilingualText(hi: 'WordArt', en: 'WordArt'), BilingualText(hi: 'Mail Merge', en: 'Mail Merge'), BilingualText(hi: 'Drop Cap', en: 'Drop Cap'), BilingualText(hi: 'Watermark', en: 'Watermark')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Mail Merge टेम्पलेट को डेटा सोर्स से जोड़ता है।', en: 'Mail Merge links a template with a data source.'),
      ),
      ExamQuestion(
        id: 'dca_3_q2', courseId: 'dca', chapterId: 'dca_3',
        prompt: BilingualText(hi: 'नया पेज शुरू करने (Page Break) की शॉर्टकट कुंजी:', en: 'Shortcut to insert a Page Break in MS Word?'),
        options: [BilingualText(hi: 'Ctrl + Enter', en: 'Ctrl + Enter'), BilingualText(hi: 'Shift + Enter', en: 'Shift + Enter'), BilingualText(hi: 'Alt + Enter', en: 'Alt + Enter'), BilingualText(hi: 'Tab', en: 'Tab')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Ctrl + Enter तुरंत नया पेज शुरू करता है।', en: 'Ctrl + Enter inserts a hard page break.'),
      ),
      ExamQuestion(
        id: 'dca_3_q3', courseId: 'dca', chapterId: 'dca_3',
        prompt: BilingualText(hi: 'ऑटोमैटिक Table of Contents किस टैब में होता है?', en: 'Table of Contents is located under which Word tab?'),
        options: [BilingualText(hi: 'Home', en: 'Home'), BilingualText(hi: 'References', en: 'References'), BilingualText(hi: 'View', en: 'View'), BilingualText(hi: 'Mailings', en: 'Mailings')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'References टैब में TOC, Footnotes और Citations होते हैं।', en: 'References houses TOC, footnotes, and citations.'),
      ),
      ExamQuestion(
        id: 'dca_3_q4', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'MS Word में Hyperlink जोड़ने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'The shortcut to insert a Hyperlink in MS Word is Ctrl + ______.'),
        acceptedAnswers: ['k'],
        explanation: BilingualText(hi: 'Ctrl + K से लिंक डायलॉग खुलता है।', en: 'Ctrl + K opens the Insert Hyperlink dialog.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Track Changes का क्या लाभ है?', en: 'What is the benefit of Track Changes?'), answer: BilingualText(hi: 'समीक्षा के दौरान किए गए हर संशोधन को लाल रंग में ट्रैक और स्वीकार/अस्वीकार करने की सुविधा।', en: 'Records edits clearly so reviewers can accept or reject changes.')),
      ShortQuestion(question: BilingualText(hi: 'Page Break और Section Break में अंतर लिखें।', en: 'Difference between Page Break and Section Break?'), answer: BilingualText(hi: 'Page Break सिर्फ अगला पेज लाता है; Section Break अलग लेआउट/हेडर की अनुमति देता है।', en: 'Page Break moves text; Section Break allows separate headers, columns, or orientations.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Mail Merge के मुख्य घटकों और पूरी प्रक्रिया को विस्तार से समझाएँ।', en: 'Explain Mail Merge components and complete workflow.'), outlineAnswer: BilingualText(hi: 'Main Document, Data Source, Merge Fields, Preview Results और Finish & Merge।', en: 'Detail document type, data source linking, inserting merge fields, preview, and output generation.')),
    ],
  ),
  Chapter(
    id: 'dca_4',
    courseId: 'dca',
    number: 4,
    title: BilingualText(hi: 'MS Excel फ़ॉर्मूले व डेटा', en: 'MS Excel Formulas & Data'),
    summary: BilingualText(hi: 'SUM, AVERAGE, IF, COUNTIF, VLOOKUP, चार्ट्स और कंडीशनल फ़ॉर्मेटिंग।', en: 'SUM, AVERAGE, IF, COUNTIF, VLOOKUP, charts, and conditional formatting.'),
    durationMinutes: 50,
    shortcuts: ['Alt + = : AutoSum', 'Ctrl + Shift + L : Filter', 'F4 : Lock Cell Reference (\$A\$1)'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'आवश्यक Excel फ़ॉर्मूले', en: 'Essential Excel Formulas'),
        content: BilingualText(
          hi: 'Excel में हर फ़ॉर्मूला = चिह्न से शुरू होता है। Cell References Relative (A1) और Absolute (\$A\$1) होते हैं।',
          en: 'Every Excel formula starts with =. Use relative references (A1) for moving ranges and absolute (\$A\$1) to lock fixed cells.',
        ),
        codeSnippet: '=SUM(B2:B6)\n=AVERAGE(B2:B6)\n=IF(G2>=40,"Pass","Fail")\n=COUNTIF(H2:H20,"Pass")\n=VLOOKUP(A2,\$E\$2:\$G\$10,2,FALSE)',
        keyPoints: [
          BilingualText(hi: 'IF फ़ॉर्मूला शर्त के आधार पर परिणाम बदलता है।', en: 'IF returns different outputs based on logical tests.'),
          BilingualText(hi: 'Filter और Sort से बड़े डेटा को तुरंत व्यवस्थित करें।', en: 'Sort & Filter organize large spreadsheets rapidly.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'चार्ट्स और Conditional Formatting', en: 'Charts & Conditional Formatting'),
        content: BilingualText(
          hi: 'अंकों की तुलना के लिए Column Chart, ट्रेंड के लिए Line Chart और अनुपात के लिए Pie Chart चुनें।',
          en: 'Choose Column charts for comparisons, Line charts for trends, and Pie charts for share percentages.',
        ),
        keyPoints: [
          BilingualText(hi: 'Conditional Formatting से <40 अंक स्वतः लाल रंग में हाईलाइट करें।', en: 'Highlight scores below 40 automatically using Conditional Formatting.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p4',
        title: BilingualText(hi: 'ऑटोमैटिक Student Marksheet बनाना', en: 'Build an Automated Student Marksheet'),
        objective: BilingualText(hi: 'Total, Percentage, Result और Grade फ़ॉर्मूले से मार्कशीट तैयार करना।', en: 'Use Excel formulas to calculate totals, %, pass/fail, and grades.'),
        toolName: 'MS Excel',
        duration: '30 min',
        steps: [
          BilingualText(hi: 'कॉलम बनाएँ: Name, Hindi, English, Maths, Computer, Total, Percent, Result।', en: 'Set headers: Name, Hindi, English, Maths, Computer, Total, Percent, Result.'),
          BilingualText(hi: 'Total में =SUM(B2:E2) और Percent में =F2/4 लगाएँ।', en: 'Use =SUM(B2:E2) for Total and =F2/4 for Percent.'),
          BilingualText(hi: 'Result में =IF(G2>=40,"PASS","FAIL") लगाएँ।', en: 'Enter =IF(G2>=40,"PASS","FAIL") in the Result column.'),
          BilingualText(hi: 'Conditional Formatting से FAIL को लाल और PASS को हरा रंग दें।', en: 'Apply Conditional Formatting to color FAIL red and PASS green.'),
        ],
        expectedOutput: BilingualText(hi: 'अंक बदलते ही Total, % और Result स्वतः अपडेट होंगे।', en: 'Dynamic marksheet recalculating instantly when marks change.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_4_q1', courseId: 'dca', chapterId: 'dca_4',
        prompt: BilingualText(hi: 'Excel में हर फ़ॉर्मूला किस चिह्न से शुरू होता है?', en: 'Every formula in MS Excel begins with:'),
        options: [BilingualText(hi: '+', en: '+'), BilingualText(hi: '=', en: '='), BilingualText(hi: '#', en: '#'), BilingualText(hi: '@', en: '@')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'बराबर (=) चिह्न के बिना Excel उसे सामान्य टेक्स्ट मानता है।', en: 'Without =, Excel treats input as literal text.'),
      ),
      ExamQuestion(
        id: 'dca_4_q2', courseId: 'dca', chapterId: 'dca_4',
        prompt: BilingualText(hi: 'Absolute Cell Reference का सही उदाहरण है:', en: 'Which is an Absolute Cell Reference?'),
        options: [BilingualText(hi: 'A1', en: 'A1'), BilingualText(hi: '\$A\$1', en: '\$A\$1'), BilingualText(hi: 'A:1', en: 'A:1'), BilingualText(hi: 'A-1', en: 'A-1')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'दोनों तरफ़ \$ लगाने से कॉलम और रो लॉक रहते हैं।', en: 'Dollar signs lock both column and row during fills.'),
      ),
      ExamQuestion(
        id: 'dca_4_q3', courseId: 'dca', chapterId: 'dca_4',
        prompt: BilingualText(hi: 'शर्त के अनुसार गिनती करने वाला फ़ंक्शन है:', en: 'Which function counts cells meeting a condition?'),
        options: [BilingualText(hi: 'SUM', en: 'SUM'), BilingualText(hi: 'COUNTIF', en: 'COUNTIF'), BilingualText(hi: 'MAX', en: 'MAX'), BilingualText(hi: 'TRIM', en: 'TRIM')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'COUNTIF(range, criteria) शर्त पूरी करने वाली सेल्स गिनता है।', en: 'COUNTIF counts only matching cells.'),
      ),
      ExamQuestion(
        id: 'dca_4_q4', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Excel फ़ाइल का डिफ़ॉल्ट एक्सटेंशन .______ होता है।', en: 'The default extension of an Excel workbook is .______.'),
        acceptedAnswers: ['xlsx'],
        explanation: BilingualText(hi: 'आधुनिक Excel वर्कबुक .xlsx में सेव होती हैं।', en: 'Modern Excel workbooks save as .xlsx.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Worksheet और Workbook में अंतर लिखें।', en: 'Worksheet vs Workbook?'), answer: BilingualText(hi: 'पूरी Excel फ़ाइल Workbook है; उसके अंदर के एक-एक पेज Worksheet हैं।', en: 'A workbook is the whole file; worksheets are individual tabs inside it.')),
      ShortQuestion(question: BilingualText(hi: 'VLOOKUP का उपयोग कब होता है?', en: 'When is VLOOKUP used?'), answer: BilingualText(hi: 'पहली कॉलम में मान ढूँढकर उसी पंक्ति से दूसरी कॉलम का डेटा लाने के लिए।', en: 'To search vertically in the first column and return a matching column value.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Excel के 6 प्रमुख फ़ंक्शन उदाहरण व सिंटैक्स सहित समझाएँ।', en: 'Explain 6 important Excel functions with syntax and examples.'), outlineAnswer: BilingualText(hi: 'SUM, AVERAGE, MAX/MIN, COUNTIF, IF, VLOOKUP को व्यावहारिक उदाहरण सहित लिखें।', en: 'Include formula syntax, arguments, and practical marksheet/sales examples.')),
    ],
  ),
  Chapter(
    id: 'dca_5',
    courseId: 'dca',
    number: 5,
    title: BilingualText(hi: 'MS PowerPoint प्रेज़ेंटेशन', en: 'MS PowerPoint Presentations'),
    summary: BilingualText(hi: 'Slide Master, Transitions, Animations और प्रभावशाली स्लाइड शो।', en: 'Slide Master, transitions, animations, and effective slide shows.'),
    durationMinutes: 35,
    shortcuts: ['F5 : Start From Beginning', 'Shift + F5 : Current Slide', 'Ctrl + M : New Slide'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'प्रभावशाली प्रेज़ेंटेशन के नियम', en: 'Rules of Great Slide Design'),
        content: BilingualText(
          hi: 'कम टेक्स्ट, बड़ा फ़ॉन्ट, साफ़ चित्र और एक जैसा कलर पैलेट दर्शकों का ध्यान बनाए रखता है।',
          en: 'Use clean visual hierarchy, generous whitespace, concise bullets, and consistent colors.',
        ),
        keyPoints: [
          BilingualText(hi: '6×6 नियम: अधिकतम 6 बुलेट, प्रति लाइन ~6 शब्द।', en: '6×6 rule: keep slides scannable and short.'),
          BilingualText(hi: 'Slide Master से सभी स्लाइडों में एक बार में लोगो/फ़ॉन्ट बदलें।', en: 'Slide Master updates branding across all slides globally.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Transitions बनाम Animations', en: 'Transitions vs Animations'),
        content: BilingualText(
          hi: 'Transition दो स्लाइडों के बीच का प्रभाव है, जबकि Animation एक ही स्लाइड के टेक्स्ट/इमेज पर चलता है।',
          en: 'Transitions animate between slides; Animations move individual elements on a slide.',
        ),
        keyPoints: [
          BilingualText(hi: 'डिफ़ॉल्ट एक्सटेंशन: .pptx (वीडियो एक्सपोर्ट MP4 भी संभव)।', en: 'Default extension: .pptx (also exportable as MP4 video).'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p5',
        title: BilingualText(hi: '5-स्लाइड का एनिमेटेड परिचय डेक', en: '5-Slide Animated Introduction Deck'),
        objective: BilingualText(hi: 'Slide Master, Transitions और Presenter Notes सहित प्रेज़ेंटेशन बनाना।', en: 'Create a polished presentation with consistent theme and transitions.'),
        toolName: 'MS PowerPoint',
        duration: '25 min',
        steps: [
          BilingualText(hi: 'Title, About, Skills, Projects और Thank You — 5 स्लाइडें बनाएँ।', en: 'Create 5 slides: Title, About, Skills, Projects, and Thank You.'),
          BilingualText(hi: 'सभी स्लाइड पर Fade Transition और सूक्ष्म Entrance Animation लगाएँ।', en: 'Apply clean Fade transitions and subtle entrance animations.'),
          BilingualText(hi: 'SmartArt से अपनी शिक्षा या कौशल की समय-रेखा बनाएँ।', en: 'Insert a SmartArt diagram summarizing your skills.'),
          BilingualText(hi: 'F5 दबाकर पूर्ण स्क्रीन स्लाइड शो चलाएँ।', en: 'Press F5 to rehearse full-screen slide show.'),
        ],
        expectedOutput: BilingualText(hi: 'प्रोफ़ेशनल और संतुलित 5-स्लाइड .pptx डेक।', en: 'Balanced, visually consistent 5-slide .pptx deck.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_5_q1', courseId: 'dca', chapterId: 'dca_5',
        prompt: BilingualText(hi: 'नई स्लाइड जोड़ने की शॉर्टकट कुंजी है:', en: 'Shortcut to insert a new slide in PowerPoint?'),
        options: [BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'), BilingualText(hi: 'Ctrl + M', en: 'Ctrl + M'), BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'), BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Ctrl + M नई स्लाइड जोड़ता है; Ctrl + N नया प्रेज़ेंटेशन।', en: 'Ctrl + M adds a slide; Ctrl + N opens a new file.'),
      ),
      ExamQuestion(
        id: 'dca_5_q2', courseId: 'dca', chapterId: 'dca_5',
        prompt: BilingualText(hi: 'शुरू से स्लाइड शो चलाने की कुंजी:', en: 'Key to start Slide Show from slide 1?'),
        options: [BilingualText(hi: 'F2', en: 'F2'), BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'F12', en: 'F12')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'F5 स्लाइड शो पहली स्लाइड से शुरू करता है।', en: 'F5 starts playback from the beginning.'),
      ),
      ExamQuestion(
        id: 'dca_5_q3', courseId: 'dca', chapterId: 'dca_5',
        prompt: BilingualText(hi: 'स्लाइड बदलने के प्रभाव को क्या कहते हैं?', en: 'Visual effect moving from one slide to another is called:'),
        options: [BilingualText(hi: 'Transition', en: 'Transition'), BilingualText(hi: 'Formula', en: 'Formula'), BilingualText(hi: 'Macro', en: 'Macro'), BilingualText(hi: 'Header', en: 'Header')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'स्लाइड-से-स्लाइड प्रभाव Transition कहलाता है।', en: 'Transitions control slide-to-slide changes.'),
      ),
      ExamQuestion(
        id: 'dca_5_q4', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'PowerPoint फ़ाइल का डिफ़ॉल्ट एक्सटेंशन .______ है।', en: 'Default PowerPoint extension is .______.'),
        acceptedAnswers: ['pptx'],
        explanation: BilingualText(hi: 'PowerPoint प्रेज़ेंटेशन .pptx में सेव होती हैं।', en: 'Modern decks use .pptx.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Slide Master का क्या उपयोग है?', en: 'What is Slide Master used for?'), answer: BilingualText(hi: 'सभी स्लाइडों का डिज़ाइन, लोगो और फ़ॉन्ट एक ही जगह से नियंत्रित करना।', en: 'Controls unified layout, fonts, and logos across every slide.')),
      ShortQuestion(question: BilingualText(hi: 'Shift + F5 क्या करता है?', en: 'What does Shift + F5 do?'), answer: BilingualText(hi: 'वर्तमान चुनी हुई स्लाइड से शो शुरू करता है।', en: 'Starts the slide show from the currently selected slide.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'प्रभावशाली प्रेज़ेंटेशन डिज़ाइन करने के 6 सिद्धांत लिखें।', en: 'Explain 6 principles for designing impactful PowerPoint decks.'), outlineAnswer: BilingualText(hi: 'सरलता, कंट्रास्ट, फ़ॉन्ट पदानुक्रम, विज़ुअल डेटा, संतुलित एनिमेशन और Speaker Notes।', en: 'Detail clarity, visual hierarchy, color contrast, data visualization, restraint in animations, and rehearsal.')),
    ],
  ),
  Chapter(
    id: 'dca_6',
    courseId: 'dca',
    number: 6,
    title: BilingualText(hi: 'डेटाबेस बेसिक्स (MS Access)', en: 'Database Basics (MS Access)'),
    summary: BilingualText(hi: 'Tables, Records, Fields, Primary Key, Queries, Forms और Reports।', en: 'Tables, records, fields, primary keys, queries, forms, and reports.'),
    durationMinutes: 40,
    shortcuts: ['PK: Unique Non-null ID', 'Row = Record / Tuple', 'Column = Field / Attribute'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'डेटाबेस के मुख्य घटक', en: 'Core Database Concepts'),
        content: BilingualText(
          hi: 'डेटाबेस व्यवस्थित डेटा का संग्रह है जिसे आसानी से खोजा, अपडेट और रिपोर्ट किया जा सकता है।',
          en: 'A database stores structured information in related tables for reliable search, updates, and reporting.',
        ),
        keyPoints: [
          BilingualText(hi: 'Primary Key: प्रत्येक रिकॉर्ड की अनूठी (Unique) पहचान जैसे RollNo।', en: 'Primary Key uniquely identifies every row (cannot be null).'),
          BilingualText(hi: 'Foreign Key: दो टेबलों के बीच संबंध जोड़ती है।', en: 'Foreign Key links rows between two related tables.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'MS Access के 4 ऑब्जेक्ट', en: '4 Core Objects in MS Access'),
        content: BilingualText(
          hi: 'Tables डेटा रखती हैं, Queries डेटा खोजती हैं, Forms डेटा एंट्री आसान बनाते हैं और Reports प्रिंट करने योग्य सारांश देती हैं।',
          en: 'Tables store data, Queries filter/ask questions, Forms simplify input, and Reports produce printable summaries.',
        ),
        keyPoints: [
          BilingualText(hi: 'डेटा टाइप: Short Text, Number, Date/Time, Currency, Yes/No।', en: 'Common types: Short Text, Number, Date/Time, Currency, Yes/No.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p6',
        title: BilingualText(hi: 'Student Admission डेटाबेस और Query', en: 'Student Admission DB & Query'),
        objective: BilingualText(hi: 'RollNo को Primary Key रखकर टेबल, फॉर्म और फ़िल्टर क्वेरी बनाना।', en: 'Design a Students table, entry Form, and course filter Query.'),
        toolName: 'MS Access',
        duration: '30 min',
        steps: [
          BilingualText(hi: 'Students टेबल बनाएँ: RollNo (PK), Name, Course, Fees, JoinDate।', en: 'Create Students table: RollNo (PK), Name, Course, Fees, JoinDate.'),
          BilingualText(hi: 'उचित Data Types सेट कर 6 रिकॉर्ड जोड़ें।', en: 'Assign data types and enter 6 sample records.'),
          BilingualText(hi: 'Query Design से केवल "DCA" कोर्स वाले छात्रों को फ़िल्टर करें।', en: 'Create a Query filtering only records where Course = "DCA".'),
          BilingualText(hi: 'Report Wizard से प्रिंटेबल छात्र सूची तैयार करें।', en: 'Generate a printable student list using Report Wizard.'),
        ],
        expectedOutput: BilingualText(hi: 'संबंधित Query और साफ़ Report सहित पूर्ण .accdb फ़ाइल।', en: 'Complete .accdb file with table, form, DCA query, and report.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_6_q1', courseId: 'dca', chapterId: 'dca_6',
        prompt: BilingualText(hi: 'प्रत्येक रिकॉर्ड को अनूठे रूप से पहचानने वाली कुंजी है:', en: 'Which key uniquely identifies every record in a table?'),
        options: [BilingualText(hi: 'Primary Key', en: 'Primary Key'), BilingualText(hi: 'Text Key', en: 'Text Key'), BilingualText(hi: 'Tab Key', en: 'Tab Key'), BilingualText(hi: 'Lock Key', en: 'Lock Key')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Primary Key न दोहराई जा सकती है न खाली हो सकती है।', en: 'Primary Key values must be unique and non-null.'),
      ),
      ExamQuestion(
        id: 'dca_6_q2', courseId: 'dca', chapterId: 'dca_6',
        prompt: BilingualText(hi: 'टेबल की एक पंक्ति (Row) को क्या कहते हैं?', en: 'A single row in a database table is called a:'),
        options: [BilingualText(hi: 'Field', en: 'Field'), BilingualText(hi: 'Record', en: 'Record'), BilingualText(hi: 'Report', en: 'Report'), BilingualText(hi: 'Header', en: 'Header')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Row = Record (Tuple); Column = Field।', en: 'Row is a Record; Column is a Field.'),
      ),
      ExamQuestion(
        id: 'dca_6_q3', courseId: 'dca', chapterId: 'dca_6',
        prompt: BilingualText(hi: 'MS Access में प्रिंट करने योग्य आउटपुट किससे बनता है?', en: 'Which Access object generates printable summaries?'),
        options: [BilingualText(hi: 'Report', en: 'Report'), BilingualText(hi: 'Query', en: 'Query'), BilingualText(hi: 'Macro', en: 'Macro'), BilingualText(hi: 'Field', en: 'Field')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Reports प्रिंट और PDF साझा करने के लिए बनी होती हैं।', en: 'Reports format records cleanly for printing.'),
      ),
      ExamQuestion(
        id: 'dca_6_q4', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'DBMS का पूरा नाम ______ Management System है।', en: 'DBMS stands for ______ Management System.'),
        acceptedAnswers: ['database'],
        explanation: BilingualText(hi: 'Database Management System।', en: 'DBMS = Database Management System.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Primary Key और Foreign Key में अंतर बताएँ।', en: 'Primary Key vs Foreign Key?'), answer: BilingualText(hi: 'PK अपनी टेबल की अनूठी पहचान है; FK दूसरी टेबल की PK को संदर्भित करती है।', en: 'PK uniquely identifies rows locally; FK references another table’s PK.')),
      ShortQuestion(question: BilingualText(hi: 'Query क्या होती है?', en: 'What is a Query?'), answer: BilingualText(hi: 'शर्त के आधार पर डेटा खोजने या गणना करने का अनुरोध।', en: 'A structured request to filter, sort, or calculate table data.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'RDBMS क्या है? MS Access के चारों मुख्य ऑब्जेक्ट समझाएँ।', en: 'Explain RDBMS and the four main objects in MS Access.'), outlineAnswer: BilingualText(hi: 'Tables, Relationships, Queries, Forms, Reports और वास्तविक स्कूल/शॉप उदाहरण।', en: 'Cover relational design plus Tables, Queries, Forms, and Reports with real-world usage.')),
    ],
  ),
  Chapter(
    id: 'dca_7',
    courseId: 'dca',
    number: 7,
    title: BilingualText(hi: 'इंटरनेट, क्लाउड और नेटवर्किंग', en: 'Internet, Cloud & Networking'),
    summary: BilingualText(hi: 'LAN/MAN/WAN, राउटर, स्विच, Google Drive और ऑनलाइन सहयोग।', en: 'LAN/MAN/WAN, router, switch, Google Drive, and cloud collaboration.'),
    durationMinutes: 35,
    shortcuts: ['LAN: Building', 'MAN: City', 'WAN: Country/Global'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'नेटवर्क के प्रकार और उपकरण', en: 'Network Types & Devices'),
        content: BilingualText(
          hi: 'आकार के आधार पर नेटवर्क LAN, MAN और WAN होते हैं। इंटरनेट सबसे बड़ा WAN है।',
          en: 'Networks scale from LAN (office/room) to MAN (city) to WAN (countries/Internet).',
        ),
        keyPoints: [
          BilingualText(hi: 'Router: अलग-अलग नेटवर्क को जोड़ता और इंटरनेट बाँटता है।', en: 'Router connects distinct networks and routes packets.'),
          BilingualText(hi: 'Switch: एक LAN के कंप्यूटरों को कुशलता से जोड़ता है।', en: 'Switch links devices inside a LAN intelligently.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'क्लाउड स्टोरेज और सहयोग', en: 'Cloud Storage & Collaboration'),
        content: BilingualText(
          hi: 'Google Drive, OneDrive और Dropbox फ़ाइलों को सुरक्षित क्लाउड में रखकर मोबाइल व PC दोनों पर सिंक करते हैं।',
          en: 'Cloud drives sync files safely across devices and enable real-time collaborative editing.',
        ),
        keyPoints: [
          BilingualText(hi: 'Share permissions: Viewer, Commenter, Editor।', en: 'Always grant least-privilege share roles: Viewer/Commenter/Editor.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p7',
        title: BilingualText(hi: 'Google Drive फ़ोल्डर व सुरक्षित शेयरिंग', en: 'Cloud Folder & Permission Lab'),
        objective: BilingualText(hi: 'क्लाउड फ़ोल्डर बनाकर Viewer बनाम Editor अधिकार सेट करना।', en: 'Organize cloud folders and configure safe sharing links.'),
        toolName: 'Google Drive / OneDrive',
        duration: '20 min',
        steps: [
          BilingualText(hi: 'DCA_Notes नाम का फ़ोल्डर बनाएँ और Word/Excel फ़ाइल अपलोड करें।', en: 'Create folder DCA_Notes and upload a sample Word/Excel file.'),
          BilingualText(hi: 'Share पर क्लिक कर Viewer permission के साथ लिंक कॉपी करें।', en: 'Open Share settings and create a Viewer-only link.'),
          BilingualText(hi: 'Version History विकल्प देखें कि पुरानी कॉपी कैसे लौटती है।', en: 'Inspect Version History to see how older revisions restore.'),
        ],
        expectedOutput: BilingualText(hi: 'सुव्यवस्थित क्लाउड फ़ोल्डर और नियंत्रित शेयरिंग अधिकार।', en: 'Organized cloud directory with properly scoped permissions.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_7_q1', courseId: 'dca', chapterId: 'dca_7',
        prompt: BilingualText(hi: 'इंटरनेट किस प्रकार के नेटवर्क का उदाहरण है?', en: 'The Internet is an example of which network type?'),
        options: [BilingualText(hi: 'LAN', en: 'LAN'), BilingualText(hi: 'WAN', en: 'WAN'), BilingualText(hi: 'PAN', en: 'PAN'), BilingualText(hi: 'SAN', en: 'SAN')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'WAN (Wide Area Network) पूरी दुनिया को जोड़ता है।', en: 'WAN spans countries and continents.'),
      ),
      ExamQuestion(
        id: 'dca_7_q2', courseId: 'dca', chapterId: 'dca_7',
        prompt: BilingualText(hi: 'IP का पूरा नाम क्या है?', en: 'What does IP stand for?'),
        options: [BilingualText(hi: 'Internet Protocol', en: 'Internet Protocol'), BilingualText(hi: 'Internal Port', en: 'Internal Port'), BilingualText(hi: 'Input Path', en: 'Input Path'), BilingualText(hi: 'Info Page', en: 'Info Page')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Internet Protocol हर डिवाइस को एक पता देता है।', en: 'IP assigns logical addressing across networks.'),
      ),
      ExamQuestion(
        id: 'dca_7_q3', courseId: 'dca', chapterId: 'dca_7',
        prompt: BilingualText(hi: 'फ़ाइल केवल पढ़ने के लिए शेयर करते समय कौन सा विकल्प चुनेंगे?', en: 'Which share permission allows read-only access?'),
        options: [BilingualText(hi: 'Editor', en: 'Editor'), BilingualText(hi: 'Viewer', en: 'Viewer'), BilingualText(hi: 'Admin', en: 'Admin'), BilingualText(hi: 'Owner', en: 'Owner')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Viewer फ़ाइल देख सकता है पर बदल नहीं सकता।', en: 'Viewer grants read-only permission.'),
      ),
      ExamQuestion(
        id: 'dca_7_q4', courseId: 'dca', chapterId: 'dca_7', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'LAN का पूरा नाम ______ Area Network है।', en: 'LAN stands for ______ Area Network.'),
        acceptedAnswers: ['local'],
        explanation: BilingualText(hi: 'Local Area Network।', en: 'LAN = Local Area Network.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Router और Modem का अंतर बताएँ।', en: 'Router vs Modem?'), answer: BilingualText(hi: 'Modem ISP लाइन से इंटरनेट लाता है; Router कई डिवाइसों में Wi-Fi/LAN बाँटता है।', en: 'Modem connects to ISP; Router distributes connections across local devices.')),
      ShortQuestion(question: BilingualText(hi: 'क्लाउड बैकअप का एक लाभ लिखें।', en: 'One benefit of cloud backup?'), answer: BilingualText(hi: 'कहीं से भी एक्सेस और डिवाइस खराब होने पर भी डेटा सुरक्षित।', en: 'Anywhere access and protection against local hardware loss.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'LAN, MAN और WAN की तुलना करें और ऑफिस में क्लाउड उपयोग के फायदे लिखें।', en: 'Compare LAN, MAN, WAN and explain cloud advantages for offices.'), outlineAnswer: BilingualText(hi: 'सीमा, गति, कीमत और उदाहरणों सहित तुलना + Google Drive/OneDrive सहयोग।', en: 'Compare range, speed, cost, topology, and real-time cloud collaboration.')),
    ],
  ),
  Chapter(
    id: 'dca_8',
    courseId: 'dca',
    number: 8,
    title: BilingualText(hi: 'सिक्योरिटी, बैकअप और एंटीवायरस', en: 'Security, Backup & Antivirus'),
    summary: BilingualText(hi: 'Windows Defender, Firewall, System Restore और 3-2-1 बैकअप।', en: 'Windows Defender, Firewall, System Restore, and 3-2-1 backups.'),
    durationMinutes: 35,
    shortcuts: ['3-2-1 Backup Rule', 'Full Scan vs Quick Scan', 'Firewall Inbound Rules'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: '3-2-1 बैकअप रणनीति', en: '3-2-1 Backup Strategy'),
        content: BilingualText(
          hi: 'महत्वपूर्ण डेटा की 3 प्रतियाँ रखें, 2 अलग स्टोरेज माध्यमों पर, जिनमें से 1 ऑफ़साइट (Cloud) हो।',
          en: 'Keep 3 copies of data on 2 different storage media, with at least 1 off-site copy in the cloud.',
        ),
        keyPoints: [
          BilingualText(hi: 'Ransomware से बचने का सबसे पक्का उपाय ऑफ़लाइन बैकअप है।', en: 'Disconnected backups are the strongest ransomware defense.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Firewall और एंटीवायरस रखरखाव', en: 'Firewall & Antivirus Hygiene'),
        content: BilingualText(
          hi: 'Firewall अनधिकृत नेटवर्क ट्रैफिक रोकता है। सप्ताह में एक बार Quick Scan और महीने में Full Scan चलाएँ।',
          en: 'Firewalls block unauthorized network access. Schedule weekly Quick Scans and monthly Full Scans.',
        ),
        keyPoints: [
          BilingualText(hi: 'संदिग्ध .exe या क्रैक सॉफ्टवेयर कभी इंस्टॉल न करें।', en: 'Never install pirated or untrusted .exe files.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p8',
        title: BilingualText(hi: 'Windows Security व बैकअप ऑडिट', en: 'Windows Security & Backup Audit'),
        objective: BilingualText(hi: 'Firewall, Defender अपडेट और रिकवरी पॉइंट की जाँच।', en: 'Verify active firewall, antivirus definitions, and backup status.'),
        toolName: 'Windows Security',
        duration: '20 min',
        steps: [
          BilingualText(hi: 'Windows Security खोलकर Virus & threat protection में Quick Scan चलाएँ।', en: 'Open Windows Security and run a Quick Scan.'),
          BilingualText(hi: 'Protection updates को अपडेट कर नवीनतम तारीख सत्यापित करें।', en: 'Update security definitions and confirm timestamp.'),
          BilingualText(hi: 'Firewall & network protection में तीनों प्रोफ़ाइल (Active) जाँचें।', en: 'Verify Domain, Private, and Public firewall profiles are ON.'),
        ],
        expectedOutput: BilingualText(hi: 'सभी सुरक्षा जांच हरे (Protected) निशान के साथ।', en: 'All core Windows Security shields active and updated.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_8_q1', courseId: 'dca', chapterId: 'dca_8',
        prompt: BilingualText(hi: 'अनधिकृत नेटवर्क एक्सेस रोकने वाली दीवार को क्या कहते हैं?', en: 'Which system blocks unauthorized network traffic?'),
        options: [BilingualText(hi: 'Wallpaper', en: 'Wallpaper'), BilingualText(hi: 'Firewall', en: 'Firewall'), BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'), BilingualText(hi: 'Clipboard', en: 'Clipboard')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Firewall आने-जाने वाले नेटवर्क ट्रैफिक को फ़िल्टर करता है।', en: 'A firewall filters inbound/outbound network traffic.'),
      ),
      ExamQuestion(
        id: 'dca_8_q2', courseId: 'dca', chapterId: 'dca_8',
        prompt: BilingualText(hi: '3-2-1 बैकअप नियम में "1" का अर्थ क्या है?', en: 'In the 3-2-1 backup rule, "1" stands for:'),
        options: [BilingualText(hi: '1 ऑफ़साइट/क्लाउड कॉपी', en: '1 off-site/cloud copy'), BilingualText(hi: '1 पासवर्ड', en: '1 password'), BilingualText(hi: '1 कंप्यूटर', en: '1 computer'), BilingualText(hi: '1 फ़ोल्डर', en: '1 folder')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'आग/चोरी/रैनसमवेयर से बचाव हेतु 1 कॉपी बाहर (क्लाउड) रखें।', en: '1 copy kept off-site ensures disaster recovery.'),
      ),
      ExamQuestion(
        id: 'dca_8_q3', courseId: 'dca', chapterId: 'dca_8',
        prompt: BilingualText(hi: 'Windows में बिल्ट-इन एंटीवायरस का नाम है:', en: 'Built-in antivirus in Windows is:'),
        options: [BilingualText(hi: 'Windows Defender', en: 'Windows Defender'), BilingualText(hi: 'WordPad', en: 'WordPad'), BilingualText(hi: 'Snipping Tool', en: 'Snipping Tool'), BilingualText(hi: 'Paint 3D', en: 'Paint 3D')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Microsoft Defender रियल-टाइम सुरक्षा देता है।', en: 'Microsoft Defender provides built-in protection.'),
      ),
      ExamQuestion(
        id: 'dca_8_q4', courseId: 'dca', chapterId: 'dca_8', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'फ़ाइलें लॉक कर फिरौती माँगने वाला मालवेयर ______ कहलाता है।', en: 'Malware that encrypts files for payment is called ______.'),
        acceptedAnswers: ['ransomware'],
        explanation: BilingualText(hi: 'Ransomware का सबसे अच्छा बचाव ऑफ़लाइन बैकअप है।', en: 'Ransomware locks files until a ransom is paid.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'System Restore क्या करता है?', en: 'What does System Restore do?'), answer: BilingualText(hi: 'फ़ाइलें मिटाए बिना Windows सेटिंग को पिछली स्वस्थ तारीख पर लौटाता है।', en: 'Rolls Windows system files back to a healthy restore point.')),
      ShortQuestion(question: BilingualText(hi: 'Encryption क्या है?', en: 'What is Encryption?'), answer: BilingualText(hi: 'डेटा को सुरक्षित कोड में बदलना ताकि केवल अधिकृत व्यक्ति ही पढ़ सके।', en: 'Scrambling data into ciphertext readable only with a key.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'एक कंप्यूटर सेंटर के लिए संपूर्ण बैकअप और एंटीवायरस नीति तैयार करें।', en: 'Design a backup and security policy for a computer institute.'), outlineAnswer: BilingualText(hi: 'साप्ताहिक स्कैन, USB नीति, Password/2FA, 3-2-1 बैकअप और यूज़र अकाउंट नियंत्रण।', en: 'Cover account privileges, patching, firewall, USB scanning, 3-2-1 backups, and restore drills.')),
    ],
  ),
  Chapter(
    id: 'dca_9',
    courseId: 'dca',
    number: 9,
    title: BilingualText(hi: 'ऑफिस ऑटोमेशन टूल्स', en: 'Office Automation'),
    summary: BilingualText(hi: 'PDF टूल्स, डिजिटल फॉर्म, स्कैनिंग, OCR और ई-ऑफिस कार्यप्रवाह।', en: 'PDF tools, digital forms, OCR scanning, and e-office workflows.'),
    durationMinutes: 30,
    shortcuts: ['Win + Shift + S : Snipping Tool', 'Win + V : Clipboard History', 'OCR : Image to Text'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'पेपरलेस ऑफिस वर्कफ़्लो', en: 'Paperless Office Workflow'),
        content: BilingualText(
          hi: 'स्कैनिंग, OCR (Optical Character Recognition), PDF मर्ज/कंप्रेस और Google Forms से दफ़्तरी काम कई गुना तेज़ होता है।',
          en: 'Combining scanning, OCR, PDF utilities, and digital forms dramatically speeds up everyday administration.',
        ),
        keyPoints: [
          BilingualText(hi: 'OCR स्कैन की गई फोटो से संपादन योग्य टेक्स्ट निकालता है।', en: 'OCR converts scanned document images into editable text.'),
          BilingualText(hi: 'Win + V से हाल में कॉपी किए गए कई आइटम वापस पाएँ।', en: 'Win + V opens Windows Clipboard History.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'डिजिटल फॉर्म व ई-सिग्नेचर', en: 'Digital Forms & Signatures'),
        content: BilingualText(
          hi: 'ऑनलाइन फॉर्म के डेटा सीधे Google Sheets या Excel में एकत्र होते हैं, जिससे मैनुअल टाइपिंग त्रुटियाँ घटती हैं।',
          en: 'Digital form submissions feed straight into spreadsheets, eliminating manual re-typing errors.',
        ),
        keyPoints: [
          BilingualText(hi: 'डिजिटल हस्ताक्षर दस्तावेज़ की प्रामाणिकता और अखंडता सुनिश्चित करते हैं।', en: 'Digital signatures verify document authenticity.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p9',
        title: BilingualText(hi: 'PDF पैक व डिजिटल फॉर्म बनाना', en: 'Build a Registration Form & PDF Pack'),
        objective: BilingualText(hi: 'ऑनलाइन रजिस्ट्रेशन फॉर्म और संकलित PDF तैयार करना।', en: 'Create a student intake form and combine official docs into one PDF.'),
        toolName: 'MS Word + Browser / Forms',
        duration: '25 min',
        steps: [
          BilingualText(hi: 'Name, Phone, Course और Email फ़ील्ड वाला रजिस्ट्रेशन फॉर्म बनाएँ।', en: 'Build a form collecting Name, Phone, Course, and Email.'),
          BilingualText(hi: '3 डमी एंट्री भरकर शीट में एक्सपोर्ट करें।', en: 'Submit 3 test responses and review spreadsheet export.'),
          BilingualText(hi: 'Word दस्तावेज़ को Save As PDF करके फ़ाइल साइज़ जांचें।', en: 'Export a summary sheet to PDF and verify layout & file size.'),
        ],
        expectedOutput: BilingualText(hi: 'पंजीकरण फॉर्म, रेस्पॉन्स शीट और प्रिंटेबल PDF।', en: 'Working intake form, response sheet, and formatted PDF.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_9_q1', courseId: 'dca', chapterId: 'dca_9',
        prompt: BilingualText(hi: 'OCR का पूरा नाम क्या है?', en: 'What does OCR stand for?'),
        options: [BilingualText(hi: 'Optical Character Recognition', en: 'Optical Character Recognition'), BilingualText(hi: 'Online Copy Reader', en: 'Online Copy Reader'), BilingualText(hi: 'Output Control Rule', en: 'Output Control Rule'), BilingualText(hi: 'Open Code Run', en: 'Open Code Run')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'OCR इमेज/स्कैन टेक्स्ट को एडिटेबल बनाता है।', en: 'OCR extracts editable text from images/scans.'),
      ),
      ExamQuestion(
        id: 'dca_9_q2', courseId: 'dca', chapterId: 'dca_9',
        prompt: BilingualText(hi: 'Windows में Clipboard History खोलने की शॉर्टकट कुंजी:', en: 'Shortcut to open Clipboard History in Windows?'),
        options: [BilingualText(hi: 'Win + V', en: 'Win + V'), BilingualText(hi: 'Ctrl + V', en: 'Ctrl + V'), BilingualText(hi: 'Alt + V', en: 'Alt + V'), BilingualText(hi: 'Shift + V', en: 'Shift + V')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Win + V पिछली कॉपी की गई सूची दिखाता है।', en: 'Win + V opens multi-item clipboard history.'),
      ),
      ExamQuestion(
        id: 'dca_9_q3', courseId: 'dca', chapterId: 'dca_9',
        prompt: BilingualText(hi: 'चुनिंदा स्क्रीन एरिया का स्क्रीनशॉट लेने की शॉर्टकट कुंजी:', en: 'Shortcut for Snipping Tool area capture?'),
        options: [BilingualText(hi: 'Win + Shift + S', en: 'Win + Shift + S'), BilingualText(hi: 'Ctrl + Shift + S', en: 'Ctrl + Shift + S'), BilingualText(hi: 'Alt + S', en: 'Alt + S'), BilingualText(hi: 'Win + P', en: 'Win + P')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Win + Shift + S Snipping Overlay खोलता है।', en: 'Win + Shift + S launches Snipping Tool overlay.'),
      ),
      ExamQuestion(
        id: 'dca_9_q4', courseId: 'dca', chapterId: 'dca_9', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'कागज़ के बिना डिजिटल कार्यालय को ______ ऑफिस कहते हैं।', en: 'A digital office working without physical paper is called ______.'),
        acceptedAnswers: ['paperless', 'e-office', 'eoffice'],
        explanation: BilingualText(hi: 'Paperless / e-Office।', en: 'Paperless / e-Office workflow.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'PDF को Word की तुलना में क्यों प्राथमिकता दी जाती है?', en: 'Why prefer PDF when sharing final files?'), answer: BilingualText(hi: 'हर डिवाइस पर लेआउट और फ़ॉन्ट बिल्कुल एक जैसे रहते हैं।', en: 'Preserves exact layout and fonts across every OS/device.')),
      ShortQuestion(question: BilingualText(hi: 'CC और BCC का ऑफिस उपयोग लिखें।', en: 'Office use of CC vs BCC?'), answer: BilingualText(hi: 'CC में टीम के मैनेजर को सूचित रखा जाता है; BCC से ग्राहक ईमेल गोपनीय रहते हैं।', en: 'CC loops in managers transparently; BCC protects external client lists.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'एक छोटे दफ़्तर में ऑफिस ऑटोमेशन कैसे समय व कागज़ बचाता है?', en: 'How does office automation save time and paper in small organizations?'), outlineAnswer: BilingualText(hi: 'डिजिटल फॉर्म, OCR, Mail Merge, Excel डैशबोर्ड, PDF ई-साइन और क्लाउड शेयरिंग।', en: 'Cover intake forms, automated reporting, templates, digital signatures, and cloud archival.')),
    ],
  ),
  Chapter(
    id: 'dca_10',
    courseId: 'dca',
    number: 10,
    title: BilingualText(hi: 'इंटीग्रेटेड प्रैक्टिकल प्रोजेक्ट्स', en: 'Practical Projects'),
    summary: BilingualText(hi: 'Word + Excel + PowerPoint + Access मिलाकर वास्तविक लैब कार्य।', en: 'Combining Word, Excel, PowerPoint, and Access in one lab.'),
    durationMinutes: 60,
    shortcuts: ['Save Often (Ctrl + S)', 'Name Files Clearly', 'Export PDF Copy'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'ऑफिस सूट एकीकरण', en: 'Office Suite Integration'),
        content: BilingualText(
          hi: 'वास्तविक ऑफिस में Word रिपोर्ट में Excel चार्ट एम्बेड होते हैं, PowerPoint में वही KPI दिखते हैं और Mail Merge से पत्र निकलते हैं।',
          en: 'Real workplaces connect Excel charts inside Word reports, summarize KPIs in PowerPoint, and mail-merge letters from Access/Excel.',
        ),
        keyPoints: [
          BilingualText(hi: 'फ़ाइल नामकरण मानक: DCA_Project_StudentName_2026।', en: 'Use clean filenames: DCA_Project_StudentName_2026.'),
          BilingualText(hi: 'हर प्रोजेक्ट का PDF बैकअप अवश्य रखें।', en: 'Always archive a PDF export alongside editable files.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'मूल्यांकन के मापदंड', en: 'Evaluation Criteria'),
        content: BilingualText(
          hi: 'सटीकता (फ़ॉर्मूले सही हों), साफ़ प्रस्तुति, समय पर पूर्ति और फाइल संगठन पर अंक मिलते हैं।',
          en: 'Grading checks formula accuracy, visual polish, proper naming, and clean deliverables.',
        ),
        keyPoints: [
          BilingualText(hi: 'जीरो टाइपिंग त्रुटियाँ: सबमिट से पहले F7 चलाएँ।', en: 'Run F7 spell-check on every document before delivery.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p10',
        title: BilingualText(hi: 'इंस्टीट्यूट एडमिशन व फ़ीस पैकेज', en: 'Institute Admission & Fee Package'),
        objective: BilingualText(hi: 'Excel फ़ीस शीट + Word लेटर + PowerPoint परिचय डेक तैयार करना।', en: 'Deliver connected Excel, Word, and PowerPoint files for an institute.'),
        toolName: 'MS Office Suite',
        duration: '60 min',
        steps: [
          BilingualText(hi: 'Excel में 10 छात्रों की Fee Paid / Due शीट SUM व IF फ़ॉर्मूले से बनाएँ।', en: 'Build a 10-student fee sheet in Excel using SUM and IF.'),
          BilingualText(hi: 'डेटा के आधार पर एक Column Chart बनाएँ।', en: 'Insert a Column chart comparing paid vs pending fees.'),
          BilingualText(hi: 'Word में फीस रसीद/नोटिस तैयार कर चार्ट पेस्ट करें।', en: 'Draft a fee notice in Word embedding the Excel chart.'),
          BilingualText(hi: 'PowerPoint में 6 स्लाइड का वार्षिक रिपोर्ट प्रेज़ेंटेशन बनाएँ।', en: 'Create a 6-slide annual summary presentation.'),
        ],
        expectedOutput: BilingualText(hi: 'तीनों एकीकृत फ़ाइलें एक साफ़ DCA_Final_Lab फ़ोल्डर में।', en: 'All 3 linked deliverables organized in DCA_Final_Lab folder.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_10_q1', courseId: 'dca', chapterId: 'dca_10',
        prompt: BilingualText(hi: 'Excel चार्ट को Word में जोड़ने से क्या लाभ है?', en: 'Advantage of linking an Excel chart inside Word?'),
        options: [BilingualText(hi: 'डेटा अपडेट होने पर चार्ट अपडेट हो जाता है', en: 'Chart refreshes when source data updates'), BilingualText(hi: 'फ़ाइल बड़ी होती है', en: 'Larger file only'), BilingualText(hi: 'प्रिंट नहीं होता', en: 'Cannot print'), BilingualText(hi: 'कोई नहीं', en: 'None')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Linked chart स्रोत बदलने पर अपडेट हो सकता है।', en: 'Linked charts pull updated figures from Excel.'),
      ),
      ExamQuestion(
        id: 'dca_10_q2', courseId: 'dca', chapterId: 'dca_10',
        prompt: BilingualText(hi: 'फ़ाइल का सबसे अच्छा नाम कौन सा है?', en: 'Which filename follows best practice?'),
        options: [BilingualText(hi: 'newfile1.xlsx', en: 'newfile1.xlsx'), BilingualText(hi: 'Fees_Report_2026_Final.xlsx', en: 'Fees_Report_2026_Final.xlsx'), BilingualText(hi: 'aaa.xlsx', en: 'aaa.xlsx'), BilingualText(hi: 'doc.xlsx', en: 'doc.xlsx')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'स्पष्ट, तारीख/विषय युक्त नाम खोजना आसान होता है।', en: 'Descriptive names with dates improve tracking.'),
      ),
      ExamQuestion(
        id: 'dca_10_q3', courseId: 'dca', chapterId: 'dca_10',
        prompt: BilingualText(hi: 'लंबे समय तक सुरक्षित रखने के लिए किस फ़ॉर्मेट में एक्सपोर्ट करें?', en: 'Best format to archive a finished non-editable report?'),
        options: [BilingualText(hi: 'PDF', en: 'PDF'), BilingualText(hi: 'TMP', en: 'TMP'), BilingualText(hi: 'BAK', en: 'BAK'), BilingualText(hi: 'LOG', en: 'LOG')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'PDF फ़ॉर्मेटिंग सुरक्षित रखता है।', en: 'PDF preserves formatting permanently.'),
      ),
      ExamQuestion(
        id: 'dca_10_q4', courseId: 'dca', chapterId: 'dca_10', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'प्रोजेक्ट में बार-बार सेव करने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'Save progress often using Ctrl + ______.'),
        acceptedAnswers: ['s'],
        explanation: BilingualText(hi: 'Ctrl + S से काम सुरक्षित रहता है।', en: 'Ctrl + S prevents losing progress.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'फ़ाइल वर्ज़निंग क्यों उपयोगी है?', en: 'Why is file versioning helpful?'), answer: BilingualText(hi: 'ग़लती होने पर पुराने सही संस्करण पर तुरंत लौटने के लिए।', en: 'Lets you roll back safely if an edit breaks the file.')),
      ShortQuestion(question: BilingualText(hi: 'ऑफिस पैकेज डिलीवर करने से पहले दो जाँच लिखें।', en: 'Two checks before submitting an office package?'), answer: BilingualText(hi: '1. फ़ॉर्मूले व कुल योग सत्यापित करें। 2. स्पेलिंग व प्रिंट प्रीव्यू जाँचें।', en: '1. Verify formulas/totals. 2. Run spell-check & Print Preview.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'एक छोटे स्कूल के मासिक रिपोर्ट पैकेज की संरचना समझाएँ।', en: 'Plan a complete monthly report package for a school.'), outlineAnswer: BilingualText(hi: 'Excel उपस्थिति/फ़ीस डेटा → चार्ट्स → Word प्रिंसिपल रिपोर्ट → PowerPoint मीटिंग स्लाइड्स।', en: 'Describe workflow across Excel data, charts, Word brief, PDF export, and PPTX summary.')),
    ],
  ),
  Chapter(
    id: 'dca_11',
    courseId: 'dca',
    number: 11,
    title: BilingualText(hi: 'DCA रिवीज़न और वाइवा', en: 'Revision & Viva Prep'),
    summary: BilingualText(hi: 'महत्वपूर्ण फुल-फ़ॉर्म, शॉर्टकट्स और प्रैक्टिकल वाइवा प्रश्न।', en: 'Key acronyms, shortcuts, and practical viva questions.'),
    durationMinutes: 35,
    shortcuts: ['RDBMS', 'ODBC', 'SMTP / POP3 / IMAP', 'HTTP / HTTPS'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'प्रमुख वाइवा फुल-फ़ॉर्म', en: 'Important Viva Full Forms'),
        content: BilingualText(
          hi: 'DCA प्रैक्टिकल वाइवा में ये फुल-फ़ॉर्म और फ़ॉर्मूले सबसे अधिक पूछे जाते हैं।',
          en: 'Expect these frequent acronyms and office formulas during your practical viva.',
        ),
        keyPoints: [
          BilingualText(hi: 'SMTP (ईमेल भेजना), POP3/IMAP (ईमेल प्राप्त करना)।', en: 'SMTP sends email; POP3/IMAP retrieve email.'),
          BilingualText(hi: 'BIOS: Basic Input Output System।', en: 'BIOS: Basic Input Output System.'),
          BilingualText(hi: 'DNS: Domain Name System (नाम को IP में बदलता है)।', en: 'DNS resolves domain names to IP addresses.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'फ़ॉर्मूला त्वरित संदर्भ', en: 'Quick Formula Recap'),
        content: BilingualText(
          hi: '=SUM, =AVERAGE, =IF, =COUNTIF, =VLOOKUP और Absolute Reference (\$A\$1) पर अभ्यास पक्का रखें।',
          en: 'Be comfortable typing SUM, AVERAGE, IF, COUNTIF, VLOOKUP, and locking cells with \$A\$1.',
        ),
        keyPoints: [
          BilingualText(hi: 'Mail Merge + Slide Master + Primary Key हर परीक्षा में पूछे जाते हैं।', en: 'Mail Merge, Slide Master, and Primary Key are perennial exam topics.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p11',
        title: BilingualText(hi: '15-मिनट स्पीड प्रैक्टिकल मॉक', en: '15-Minute Speed Practical Mock'),
        objective: BilingualText(hi: 'कम समय में सही आउटपुट निकालकर परीक्षा आत्मविश्वास बढ़ाना।', en: 'Build exam speed across Word, Excel, and PowerPoint tasks.'),
        toolName: 'Word / Excel / PPT',
        duration: '15 min',
        steps: [
          BilingualText(hi: '5 मिनट: Word में टेबल + हेडर/फुटर सहित नोटिस।', en: '5 min: Create a formatted notice with table and header/footer.'),
          BilingualText(hi: '5 मिनट: Excel में 5 छात्रों का SUM/AVG/IF चार्ट।', en: '5 min: Build a 5-row SUM/AVG/IF sheet and chart.'),
          BilingualText(hi: '5 मिनट: PPT में 3 स्लाइड डेक और F5 प्रीव्यू।', en: '5 min: Build a 3-slide deck with transitions and preview.'),
        ],
        expectedOutput: BilingualText(hi: '15 मिनट के अंदर तीनों फ़ाइलें बिना त्रुटि तैयार।', en: 'All 3 clean outputs completed within 15 minutes.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_11_q1', courseId: 'dca', chapterId: 'dca_11',
        prompt: BilingualText(hi: 'ईमेल भेजने के लिए कौन सा प्रोटोकॉल उपयोग होता है?', en: 'Which protocol is used to send emails?'),
        options: [BilingualText(hi: 'FTP', en: 'FTP'), BilingualText(hi: 'SMTP', en: 'SMTP'), BilingualText(hi: 'DNS', en: 'DNS'), BilingualText(hi: 'USB', en: 'USB')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'SMTP = Simple Mail Transfer Protocol।', en: 'SMTP delivers outgoing email messages.'),
      ),
      ExamQuestion(
        id: 'dca_11_q2', courseId: 'dca', chapterId: 'dca_11',
        prompt: BilingualText(hi: 'वेबसाइट नाम को IP पते में कौन बदलता है?', en: 'Which system translates domain names into IP addresses?'),
        options: [BilingualText(hi: 'DNS', en: 'DNS'), BilingualText(hi: 'PDF', en: 'PDF'), BilingualText(hi: 'CPU', en: 'CPU'), BilingualText(hi: 'LAN', en: 'LAN')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'DNS इंटरनेट की फ़ोनबुक जैसा है।', en: 'DNS resolves human-readable domains to IPs.'),
      ),
      ExamQuestion(
        id: 'dca_11_q3', courseId: 'dca', chapterId: 'dca_11',
        prompt: BilingualText(hi: 'AutoSum का शॉर्टकट क्या है?', en: 'Excel AutoSum shortcut key?'),
        options: [BilingualText(hi: 'Alt + =', en: 'Alt + ='), BilingualText(hi: 'Ctrl + =', en: 'Ctrl + ='), BilingualText(hi: 'Shift + =', en: 'Shift + ='), BilingualText(hi: 'Win + =', en: 'Win + =')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Alt + = चयनित संख्याओं का योग तुरंत करता है।', en: 'Alt + = inserts SUM automatically.'),
      ),
      ExamQuestion(
        id: 'dca_11_q4', courseId: 'dca', chapterId: 'dca_11', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'FTP का पूरा नाम ______ Transfer Protocol है।', en: 'FTP stands for ______ Transfer Protocol.'),
        acceptedAnswers: ['file'],
        explanation: BilingualText(hi: 'File Transfer Protocol।', en: 'FTP = File Transfer Protocol.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'POP3 और IMAP में अंतर बताएँ।', en: 'Difference between POP3 and IMAP?'), answer: BilingualText(hi: 'IMAP सर्वर पर ईमेल सिंक रखता है; POP3 डिवाइस पर डाउनलोड करता है।', en: 'IMAP syncs across devices; POP3 downloads mail locally.')),
      ShortQuestion(question: BilingualText(hi: 'Excel में #DIV/0! त्रुटि कब आती है?', en: 'When does #DIV/0! error occur in Excel?'), answer: BilingualText(hi: 'जब किसी संख्या को 0 या खाली सेल से भाग दिया जाता है।', en: 'When a formula divides by zero or an empty cell.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'DCA प्रैक्टिकल वाइवा में पूछे जाने वाले 10 संभावित प्रश्न और उत्तर लिखें।', en: 'Write 10 likely DCA viva questions with concise answers.'), outlineAnswer: BilingualText(hi: 'Mail Merge, Primary Key, VLOOKUP, Absolute Ref, Slide Master, LAN/WAN, Backup, CMD, OCR, DNS।', en: 'Cover Office, Database, Networking, Security, and CLI questions.')),
    ],
  ),
  Chapter(
    id: 'dca_12',
    courseId: 'dca',
    number: 12,
    title: BilingualText(hi: 'DCA फाइनल परीक्षा', en: 'DCA Final Examination'),
    summary: BilingualText(hi: 'अंतिम थ्योरी + प्रैक्टिकल मूल्यांकन दिशानिर्देश और मॉडल प्रश्न।', en: 'Final theory + practical assessment rubric and model items.'),
    durationMinutes: 45,
    shortcuts: ['Theory + Practical', 'Pass: 40%+', 'Distinction: 75%+'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'अंतिम मूल्यांकन संरचना', en: 'Final Assessment Structure'),
        content: BilingualText(
          hi: 'DCA डिप्लोमा में थ्योरी परीक्षा (ऑफलाइन MCQ/Written) और प्रैक्टिकल लैब दोनों का मूल्यांकन होता है।',
          en: 'DCA evaluates both theoretical knowledge (offline MCQs/written answers) and hands-on lab execution.',
        ),
        keyPoints: [
          BilingualText(hi: 'Exams टैब में जाकर "DCA Course Mock Test" शुरू करें।', en: 'Launch the full DCA Course Mock Test from the Exams tab.'),
          BilingualText(hi: 'सभी 12 Practicals पर टिक लगाकर प्रैक्टिकल ट्रैक करें।', en: 'Check off all 12 practical labs as you finish them.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'सफलता के सुझाव', en: 'Exam Day Tips'),
        content: BilingualText(
          hi: 'हर प्रश्न ध्यान से पढ़ें, "नहीं" वाले प्रश्नों पर सावधानी रखें और सबमिट करने से पहले Flag किए गए प्रश्न देखें।',
          en: 'Read carefully for "NOT" traps, manage time evenly, and review flagged items before final submission.',
        ),
        keyPoints: [
          BilingualText(hi: 'रिजल्ट को Save/Copy करके अपना प्रगति रिकॉर्ड रखें।', en: 'Save and review your Result Report after every mock attempt.'),
        ],
      ),
    ],
    practicals: [
      PracticalTask(
        id: 'dca_p12',
        title: BilingualText(hi: 'DCA फाइनल प्रैक्टिकल सिमुलेशन', en: 'DCA Final Practical Simulation'),
        objective: BilingualText(hi: 'पूर्ण परीक्षा वातावरण में Word, Excel और Access कार्य पूरा करना।', en: 'Simulate the final lab exam across Word, Excel, and Access.'),
        toolName: 'Office Suite + CMD',
        duration: '45 min',
        steps: [
          BilingualText(hi: 'CMD से DCA_Final फ़ोल्डर बनाएँ।', en: 'Create folder DCA_Final via CMD.'),
          BilingualText(hi: 'Excel में 8 कर्मचारियों की Salary Sheet (Basic, HRA, DA, Gross) बनाएँ।', en: 'Build an 8-row Salary Sheet in Excel (Basic, HRA, DA, Gross).'),
          BilingualText(hi: 'Word में Salary Slip Mail Merge तैयार करें।', en: 'Mail-merge Salary Slips in MS Word.'),
          BilingualText(hi: 'PDF एक्सपोर्ट कर प्रैक्टिकल पूरा मार्क करें।', en: 'Export final PDF and mark the lab complete.'),
        ],
        expectedOutput: BilingualText(hi: 'सभी फ़ॉर्मूलों सहित सही Salary Sheet और Merged PDF।', en: 'Verified salary sheet, merged slips, and archived PDF.'),
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'dca_12_q1', courseId: 'dca', chapterId: 'dca_12',
        prompt: BilingualText(hi: 'Excel में फ़िल्टर चालू/बंद करने की शॉर्टकट कुंजी:', en: 'Shortcut to toggle Filters in MS Excel?'),
        options: [BilingualText(hi: 'Ctrl + Shift + L', en: 'Ctrl + Shift + L'), BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'), BilingualText(hi: 'Alt + L', en: 'Alt + L'), BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Ctrl + Shift + L चयनित डेटा पर फ़िल्टर लगाता है।', en: 'Ctrl + Shift + L toggles AutoFilter.'),
      ),
      ExamQuestion(
        id: 'dca_12_q2', courseId: 'dca', chapterId: 'dca_12',
        prompt: BilingualText(hi: 'MS Access में डेटा एंट्री को आसान बनाने वाला ऑब्जेक्ट:', en: 'Which Access object simplifies user data entry?'),
        options: [BilingualText(hi: 'Form', en: 'Form'), BilingualText(hi: 'Report', en: 'Report'), BilingualText(hi: 'Module', en: 'Module'), BilingualText(hi: 'Table', en: 'Table')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Forms साफ़ यूज़र इंटरफ़ेस देते हैं।', en: 'Forms provide user-friendly entry screens.'),
      ),
      ExamQuestion(
        id: 'dca_12_q3', courseId: 'dca', chapterId: 'dca_12',
        prompt: BilingualText(hi: '16 आधार (Base 16) वाला नंबर सिस्टम है:', en: 'Which number system uses Base 16?'),
        options: [BilingualText(hi: 'Binary', en: 'Binary'), BilingualText(hi: 'Octal', en: 'Octal'), BilingualText(hi: 'Decimal', en: 'Decimal'), BilingualText(hi: 'Hexadecimal', en: 'Hexadecimal')],
        correctOptionIndex: 3,
        explanation: BilingualText(hi: 'Hexadecimal में 0–9 और A–F (16 प्रतीक) होते हैं।', en: 'Hexadecimal uses 0–9 and A–F.'),
      ),
      ExamQuestion(
        id: 'dca_12_q4', courseId: 'dca', chapterId: 'dca_12', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Excel में सेल रेफरेंस को लॉक करने के लिए फ़ंक्शन कुंजी ______ दबाते हैं।', en: 'Press ______ in Excel formula bar to toggle \$ cell locking.'),
        acceptedAnswers: ['f4'],
        explanation: BilingualText(hi: 'F4 Relative और Absolute (\$A\$1) के बीच स्विच करता है।', en: 'F4 cycles through absolute/mixed/relative references.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Gross Salary का साधारण सूत्र लिखें।', en: 'Simple formula for Gross Salary?'), answer: BilingualText(hi: 'Gross Salary = Basic + HRA + DA + TA।', en: 'Gross Salary = Basic + HRA + DA + TA.')),
      ShortQuestion(question: BilingualText(hi: 'बैकअप क्यों आवश्यक है?', en: 'Why is backup vital?'), answer: BilingualText(hi: 'डेटा हानि, हार्डवेयर खराबी या वायरस से पुनर्प्राप्ति के लिए।', en: 'Ensures rapid recovery from crashes, theft, or malware.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'DCA में सीखे गए प्रैक्टिकल कौशल नौकरी या ऑफिस काम में कैसे सहायक हैं?', en: 'How do DCA practical skills apply directly in workplace roles?'), outlineAnswer: BilingualText(hi: 'डेटा एंट्री, Excel रिपोर्टिंग, प्रेज़ेंटेशन, क्लाउड सहयोग, सिक्योरिटी और डेटाबेस प्रबंधन।', en: 'Connect Word/Excel/PPT/Access/Cloud/Security skills to real administrative roles.')),
    ],
  ),
];
