import 'package:flutter/material.dart';

import '../models/course_models.dart';

final Course adcaCourse = Course(
  id: 'adca',
  code: '03',
  name: 'ADCA',
  subtitle: const BilingualText(
    hi: 'एडवांस्ड डिप्लोमा इन कंप्यूटर एप्लीकेशन',
    en: 'Advanced Diploma in Computer Applications',
  ),
  levelLabel: const BilingualText(
    hi: 'एडवांस स्तर • Advanced Lessons + Projects',
    en: 'Advanced • Deep Lessons + Guided Projects',
  ),
  duration: const BilingualText(hi: '12 महीने', en: '12 Months'),
  description: const BilingualText(
    hi: 'Advanced Excel, Tally & GST, HTML5, CSS3, Programming Logic, SQL DBMS, Photoshop, Hardware, Networking और 12 रियल-वर्ल्ड Projects।',
    en: 'Professional track covering Advanced Excel, Tally/GST, HTML5, CSS3, programming logic, SQL DBMS, Photoshop, hardware, networking, and 12 portfolio projects.',
  ),
  icon: Icons.code,
  chapters: _adcaChapters,
);

const List<Chapter> _adcaChapters = [
  Chapter(
    id: 'adca_1', courseId: 'adca', number: 1,
    title: BilingualText(hi: 'एडवांस कंप्यूटर फंडामेंटल्स', en: 'Advanced Computer Fundamentals'),
    summary: BilingualText(hi: 'Virtual Memory, Multi-threading, Virtualization और Linux बूटिंग।', en: 'Virtual memory, multi-threading, virtualization, and OS internals.'),
    durationMinutes: 45,
    shortcuts: ['Kernel Space', 'User Space', 'Paging / Swapping'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'प्रोसेस, थ्रेड्स और वर्चुअल मेमोरी', en: 'Processes, Threads & Virtual Memory'),
        content: BilingualText(
          hi: 'OS एक प्रोग्राम को Process के रूप में चलाता है। Multi-threading एक ही प्रोसेस में कई काम समानांतर करता है। Virtual Memory RAM भरने पर डिस्क को पेज फ़ाइल के रूप में उपयोग करती है।',
          en: 'An OS runs programs as processes containing lightweight threads. Virtual memory extends RAM using paging/swap space on disk.',
        ),
        keyPoints: [
          BilingualText(hi: 'Kernel: OS का मुख्य भाग जो सीधे हार्डवेयर को नियंत्रित करता है।', en: 'Kernel is the core layer managing CPU, RAM, and hardware.'),
          BilingualText(hi: 'Thrashing: बहुत कम RAM होने से सिस्टम बार-बार डिस्क स्वैप करता है।', en: 'Thrashing degrades speed due to excessive disk paging.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'वर्चुअलाइजेशन और कंटेनर', en: 'Virtualization & Hypervisors'),
        content: BilingualText(
          hi: 'एक ही भौतिक मशीन पर VirtualBox या VMware से कई OS (जैसे Windows + Linux) चलाए जा सकते हैं।',
          en: 'Hypervisors like VirtualBox and VMware run multiple isolated guest operating systems on one host machine.',
        ),
        keyPoints: [
          BilingualText(hi: 'Type-1 (Bare-metal): VMware ESXi | Type-2: VirtualBox।', en: 'Type-1 runs on hardware; Type-2 runs on top of a host OS.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr1',
        title: BilingualText(hi: 'OS Performance & System Blueprint', en: 'OS Performance & Architecture Blueprint'),
        summary: BilingualText(hi: 'अपने सिस्टम के CPU, RAM, Page File और Startup प्रोफ़ाइल का विश्लेषणात्मक दस्तावेज़ बनाएँ।', en: 'Audit CPU cores, RAM allocation, virtual memory, and startup services into a technical spec sheet.'),
        difficulty: 'Intermediate', estimatedHours: '3 hrs',
        technologies: ['Task Manager', 'Resource Monitor', 'Docs'],
        deliverables: [
          BilingualText(hi: '2-पेज का सिस्टम परफॉरमेंस ऑडिट PDF।', en: '2-page system performance audit PDF.'),
          BilingualText(hi: 'RAM व Startup ऑप्टिमाइज़ेशन सुझाव।', en: 'RAM & startup optimization checklist.'),
        ],
        steps: [
          BilingualText(hi: 'CPU cores, Threads, Cache और RAM गति दर्ज करें।', en: 'Log CPU cores, threads, cache sizes, and RAM speed.'),
          BilingualText(hi: 'शीर्ष 5 मेमोरी-खपत प्रोसेस पहचानें।', en: 'Identify the top 5 memory-consuming processes.'),
          BilingualText(hi: 'सुधार से पहले और बाद की बूट टाइम तुलना लिखें।', en: 'Document before/after startup impact.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_1_q1', courseId: 'adca', chapterId: 'adca_1',
        prompt: BilingualText(hi: 'RAM भरने पर डिस्क को अतिरिक्त मेमोरी के रूप में उपयोग करना कहलाता है:', en: 'Using disk space as overflow RAM is called:'),
        options: [BilingualText(hi: 'Formatting', en: 'Formatting'), BilingualText(hi: 'Virtual Memory', en: 'Virtual Memory'), BilingualText(hi: 'Caching', en: 'Caching'), BilingualText(hi: 'Compiling', en: 'Compiling')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Virtual Memory/Paging प्रोग्रामों को बड़े एड्रेस स्पेस में चलाती है।', en: 'Virtual memory pages inactive RAM blocks to disk.'),
      ),
      ExamQuestion(
        id: 'adca_1_q2', courseId: 'adca', chapterId: 'adca_1',
        prompt: BilingualText(hi: 'OS का वह कोर भाग जो सीधे हार्डवेयर प्रबंधित करता है:', en: 'Core OS component interfacing directly with hardware:'),
        options: [BilingualText(hi: 'Browser', en: 'Browser'), BilingualText(hi: 'Kernel', en: 'Kernel'), BilingualText(hi: 'Shell', en: 'Shell'), BilingualText(hi: 'Shortcut', en: 'Shortcut')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Kernel CPU, मेमोरी और डिवाइस ड्राइवर संभालता है।', en: 'The kernel manages CPU scheduling, memory, and I/O.'),
      ),
      ExamQuestion(
        id: 'adca_1_q3', courseId: 'adca', chapterId: 'adca_1',
        prompt: BilingualText(hi: 'VirtualBox किस प्रकार का हाइपरवाइज़र है?', en: 'VirtualBox is which type of hypervisor?'),
        options: [BilingualText(hi: 'Type-1', en: 'Type-1'), BilingualText(hi: 'Type-2', en: 'Type-2'), BilingualText(hi: 'Type-3', en: 'Type-3'), BilingualText(hi: 'BIOS', en: 'BIOS')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'VirtualBox होस्ट OS के ऊपर चलता है इसलिए Type-2 है।', en: 'Type-2 hypervisors run atop an existing host OS.'),
      ),
      ExamQuestion(
        id: 'adca_1_q4', courseId: 'adca', chapterId: 'adca_1', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'अत्यधिक डिस्क स्वैपिंग से सिस्टम धीमा होना ______ कहलाता है।', en: 'Severe slowdown from excessive disk paging is called ______.'),
        acceptedAnswers: ['thrashing'],
        explanation: BilingualText(hi: 'Thrashing में CPU काम से ज़्यादा स्वैपिंग में समय बिताता है।', en: 'Thrashing occurs when paging dominates CPU time.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Process और Thread में अंतर लिखें।', en: 'Process vs Thread?'), answer: BilingualText(hi: 'Process की अपनी अलग मेमोरी होती है; Threads उसी Process की मेमोरी साझा करते हैं।', en: 'Processes have isolated memory; threads share memory inside a process.')),
      ShortQuestion(question: BilingualText(hi: 'Hypervisor क्या है?', en: 'What is a Hypervisor?'), answer: BilingualText(hi: 'एक मशीन पर कई Virtual Machines चलाने वाला सॉफ्टवेयर।', en: 'Software that creates and runs virtual machines.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Virtual Memory, Paging और आधुनिक OS में Multithreading के लाभ समझाएँ।', en: 'Explain Virtual Memory, Paging, and benefits of multithreading.'), outlineAnswer: BilingualText(hi: 'Memory isolation, Page faults, Thrashing और समानांतर UI/background कार्य।', en: 'Detail page tables, swap files, thrashing mitigation, and thread concurrency.')),
    ],
  ),
  Chapter(
    id: 'adca_2', courseId: 'adca', number: 2,
    title: BilingualText(hi: 'एडवांस Excel और डैशबोर्ड', en: 'Advanced Excel & Dashboards'),
    summary: BilingualText(hi: 'PivotTable, XLOOKUP/INDEX-MATCH, Data Validation और Macros।', en: 'PivotTables, XLOOKUP/INDEX-MATCH, validation, and macros.'),
    durationMinutes: 55,
    shortcuts: ['Alt + N + V : PivotTable', 'Alt + F11 : VBA Editor', 'Ctrl + T : Excel Table'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'INDEX-MATCH और PivotTable', en: 'INDEX-MATCH & PivotTables'),
        content: BilingualText(
          hi: 'बड़े बिजनेस डेटा से सेकंडों में सारांश रिपोर्ट निकालने के लिए PivotTable सबसे शक्तिशाली टूल है। INDEX-MATCH, VLOOKUP से अधिक लचीला है।',
          en: 'PivotTables summarize thousands of rows instantly. INDEX-MATCH overcomes VLOOKUP’s left-only lookup limitation.',
        ),
        codeSnippet: '=INDEX(C2:C100, MATCH(E2, A2:A100, 0))\n=SUMIFS(D2:D100, B2:B100, "North", C2:C100, "Laptop")\n=IFERROR(VLOOKUP(A2,\$F\$2:\$H\$50,3,FALSE),"Not Found")',
        keyPoints: [
          BilingualText(hi: 'Slicer से इंटरैक्टिव डैशबोर्ड फ़िल्टर बनाएँ।', en: 'Add Slicers for interactive executive filtering.'),
          BilingualText(hi: 'IFERROR गंदे #N/A त्रुटि संदेश साफ़ करता है।', en: 'IFERROR turns ugly #N/A errors into friendly labels.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Data Validation और Macros', en: 'Data Validation & Macros'),
        content: BilingualText(
          hi: 'Dropdown सूचियाँ ग़लत डेटा एंट्री रोकती हैं। Macros दोहराए जाने वाले कार्य रिकॉर्ड कर एक क्लिक में चलाते हैं।',
          en: 'Data Validation enforces dropdown rules. Macros automate repetitive formatting/reporting steps.',
        ),
        keyPoints: [
          BilingualText(hi: 'मैक्रो वाली फ़ाइल का एक्सटेंशन .xlsm होता है।', en: 'Macro-enabled workbooks use the .xlsm extension.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr2',
        title: BilingualText(hi: 'सेल्स KPI इंटरैक्टिव डैशबोर्ड', en: 'Interactive Sales KPI Dashboard'),
        summary: BilingualText(hi: '100 पंक्तियों के सेल्स डेटा से PivotTable, Slicers और KPI कार्ड्स वाला डैशबोर्ड।', en: 'Build an executive dashboard with PivotTables, slicers, charts, and dynamic KPI cards.'),
        difficulty: 'Advanced', estimatedHours: '5 hrs',
        technologies: ['MS Excel', 'PivotTable', 'Slicers', 'SUMIFS'],
        deliverables: [
          BilingualText(hi: 'Dynamic .xlsx डैशबोर्ड वर्कबुक।', en: 'Dynamic .xlsx dashboard workbook.'),
          BilingualText(hi: 'Region और Category Slicers जुड़े हुए चार्ट।', en: 'Interactive slicers driving all charts.'),
        ],
        steps: [
          BilingualText(hi: 'कच्चे सेल्स डेटा को Excel Table (Ctrl+T) में बदलें।', en: 'Convert raw sales rows into an Excel Table (Ctrl+T).'),
          BilingualText(hi: 'SUMIFS से Total Revenue, Avg Order और Top Region निकालें।', en: 'Compute Total Revenue, Avg Order, and Top Region via SUMIFS.'),
          BilingualText(hi: 'PivotTable व Slicers को एक साफ़ डैशबोर्ड टैब पर सजाएँ।', en: 'Arrange PivotCharts and Slicers onto a clean dashboard sheet.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_2_q1', courseId: 'adca', chapterId: 'adca_2',
        prompt: BilingualText(hi: 'हज़ारों पंक्तियों का सारांश सेकंडों में किससे बनता है?', en: 'Which Excel tool summarizes thousands of rows dynamically?'),
        options: [BilingualText(hi: 'WordArt', en: 'WordArt'), BilingualText(hi: 'PivotTable', en: 'PivotTable'), BilingualText(hi: 'Borders', en: 'Borders'), BilingualText(hi: 'Zoom', en: 'Zoom')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'PivotTable ड्रैग-एंड-ड्रॉप एनालिटिक्स देता है।', en: 'PivotTables aggregate data instantly by drag-and-drop.'),
      ),
      ExamQuestion(
        id: 'adca_2_q2', courseId: 'adca', chapterId: 'adca_2',
        prompt: BilingualText(hi: 'मैक्रो वाली Excel फ़ाइल का एक्सटेंशन क्या है?', en: 'Extension for a Macro-enabled Excel workbook?'),
        options: [BilingualText(hi: '.xlsx', en: '.xlsx'), BilingualText(hi: '.xlsm', en: '.xlsm'), BilingualText(hi: '.xlsb', en: '.xlsb'), BilingualText(hi: '.csv', en: '.csv')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '.xlsm में VBA मैक्रो सुरक्षित रहते हैं।', en: '.xlsm stores VBA macro code.'),
      ),
      ExamQuestion(
        id: 'adca_2_q3', courseId: 'adca', chapterId: 'adca_2',
        prompt: BilingualText(hi: 'VBA एडिटर खोलने की शॉर्टकट कुंजी:', en: 'Shortcut to open the VBA Editor in Excel?'),
        options: [BilingualText(hi: 'Alt + F11', en: 'Alt + F11'), BilingualText(hi: 'Ctrl + F11', en: 'Ctrl + F11'), BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'Ctrl + M', en: 'Ctrl + M')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Alt + F11 VBA IDE खोलता है।', en: 'Alt + F11 launches Visual Basic for Applications.'),
      ),
      ExamQuestion(
        id: 'adca_2_q4', courseId: 'adca', chapterId: 'adca_2', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'फ़ॉर्मूला त्रुटि #N/A छुपाने के लिए ______ फ़ंक्शन उपयोग होता है।', en: 'Use ______ to handle formula errors gracefully in Excel.'),
        acceptedAnswers: ['iferror'],
        explanation: BilingualText(hi: 'IFERROR(formula, fallback) त्रुटि संभालता है।', en: 'IFERROR replaces error codes with friendly fallback text.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Data Validation के दो उदाहरण दें।', en: 'Give two uses of Data Validation.'), answer: BilingualText(hi: 'Dropdown सूची बनाना और संख्या को 0–100 के बीच सीमित रखना।', en: 'Dropdown menus and numeric range restrictions (0–100).')),
      ShortQuestion(question: BilingualText(hi: 'SUMIF और SUMIFS में अंतर बताएँ।', en: 'SUMIF vs SUMIFS?'), answer: BilingualText(hi: 'SUMIF एक शर्त पर; SUMIFS कई शर्तों पर योग करता है।', en: 'SUMIF handles one condition; SUMIFS handles multiple conditions.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'VLOOKUP की सीमाएँ बताएँ और INDEX-MATCH कैसे बेहतर है समझाएँ।', en: 'Explain VLOOKUP limitations and why INDEX-MATCH is more flexible.'), outlineAnswer: BilingualText(hi: 'Left lookup सीमा, column insertion से टूटना और INDEX-MATCH की दो-आयामी गतिशीलता।', en: 'Cover left-lookup limit, brittle column index numbers, and dynamic INDEX-MATCH matching.')),
    ],
  ),
  Chapter(
    id: 'adca_3', courseId: 'adca', number: 3,
    title: BilingualText(hi: 'Tally Prime और GST अकाउंटिंग', en: 'Tally Prime & GST Accounting'),
    summary: BilingualText(hi: 'Ledgers, Groups, Vouchers (F4–F9), CGST/SGST/IGST और Balance Sheet।', en: 'Ledgers, groups, vouchers (F4–F9), GST, and financial reports.'),
    durationMinutes: 55,
    shortcuts: ['F4: Contra | F5: Payment', 'F6: Receipt | F7: Journal', 'F8: Sales | F9: Purchase'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'गोल्डन रूल्स व वाउचर प्रकार', en: 'Golden Rules & Voucher Keys'),
        content: BilingualText(
          hi: 'डबल-एंट्री अकाउंटिंग में प्रत्येक लेन-देन के दो पक्ष (Debit और Credit) होते हैं जिनका योग हमेशा बराबर रहता है।',
          en: 'Double-entry accounting requires every transaction to balance equal Debit and Credit entries.',
        ),
        keyPoints: [
          BilingualText(hi: 'Personal: Debit the receiver, Credit the giver।', en: 'Personal: Debit receiver, Credit giver.'),
          BilingualText(hi: 'Real: Debit what comes in, Credit what goes out।', en: 'Real: Debit what comes in, Credit what goes out.'),
          BilingualText(hi: 'Nominal: Debit expenses/losses, Credit income/gains।', en: 'Nominal: Debit expenses/losses, Credit incomes/gains.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'GST संरचना (CGST / SGST / IGST)', en: 'GST Structure'),
        content: BilingualText(
          hi: 'एक ही राज्य में बिक्री पर CGST + SGST आधा-आधा लगता है। दूसरे राज्य में बिक्री पर केवल IGST लगता है।',
          en: 'Intra-state sales split GST equally into CGST + SGST; inter-state sales apply IGST.',
        ),
        keyPoints: [
          BilingualText(hi: 'उदाहरण 18% GST: Intra = 9% CGST + 9% SGST | Inter = 18% IGST।', en: '18% GST example: 9% CGST + 9% SGST locally, or 18% IGST inter-state.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr3',
        title: BilingualText(hi: 'मासिक GST रिटेल कंपनी बुक्स', en: 'Monthly GST Retail Accounting Books'),
        summary: BilingualText(hi: 'Tally Prime में नई कंपनी बनाकर 10 GST वाउचर, इन्वेंट्री और बैलेंस शीट तैयार करें।', en: 'Create a company in Tally Prime, record 10 GST transactions, and export financial statements.'),
        difficulty: 'Advanced', estimatedHours: '6 hrs',
        technologies: ['Tally Prime', 'GST', 'Inventory'],
        deliverables: [
          BilingualText(hi: 'Trial Balance, P&L और Balance Sheet PDF।', en: 'Trial Balance, Profit & Loss, and Balance Sheet PDFs.'),
          BilingualText(hi: 'GST Sales Invoice नमूना।', en: 'Sample GST tax invoice export.'),
        ],
        steps: [
          BilingualText(hi: 'कंपनी बनाएँ और F11 से GST सक्षम करें।', en: 'Create company and enable GST under F11 Features.'),
          BilingualText(hi: 'Sales, Purchase, CGST, SGST, IGST और Bank Ledgers बनाएँ।', en: 'Create Sales, Purchase, tax, and party ledgers.'),
          BilingualText(hi: 'Capital Receipt, Purchase, Sales और Expense वाउचर दर्ज करें।', en: 'Post Receipt, Purchase, Sales, and Payment vouchers.'),
          BilingualText(hi: 'Day Book और Balance Sheet जाँचें।', en: 'Verify Day Book, Stock Summary, and Balance Sheet.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_3_q1', courseId: 'adca', chapterId: 'adca_3',
        prompt: BilingualText(hi: 'Tally में Sales Voucher की शॉर्टकट कुंजी क्या है?', en: 'Shortcut key for Sales Voucher in Tally?'),
        options: [BilingualText(hi: 'F4', en: 'F4'), BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'F8', en: 'F8'), BilingualText(hi: 'F9', en: 'F9')],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'F8 = Sales, F9 = Purchase।', en: 'F8 opens Sales; F9 opens Purchase.'),
      ),
      ExamQuestion(
        id: 'adca_3_q2', courseId: 'adca', chapterId: 'adca_3',
        prompt: BilingualText(hi: 'एक राज्य से दूसरे राज्य में माल बेचने पर कौन सा टैक्स लगता है?', en: 'Which GST applies to inter-state sales?'),
        options: [BilingualText(hi: 'CGST', en: 'CGST'), BilingualText(hi: 'SGST', en: 'SGST'), BilingualText(hi: 'IGST', en: 'IGST'), BilingualText(hi: 'VAT', en: 'VAT')],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'अंतर-राज्यीय बिक्री पर IGST (Integrated GST) लागू होता है।', en: 'IGST covers inter-state supply of goods/services.'),
      ),
      ExamQuestion(
        id: 'adca_3_q3', courseId: 'adca', chapterId: 'adca_3',
        prompt: BilingualText(hi: 'बैंक से नकद निकालने की प्रविष्टि किस वाउचर में होती है?', en: 'Cash withdrawal from bank is recorded in which voucher?'),
        options: [BilingualText(hi: 'Contra (F4)', en: 'Contra (F4)'), BilingualText(hi: 'Sales (F8)', en: 'Sales (F8)'), BilingualText(hi: 'Receipt (F6)', en: 'Receipt (F6)'), BilingualText(hi: 'Journal (F7)', en: 'Journal (F7)')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Cash और Bank के बीच लेन-देन Contra (F4) में दर्ज होते हैं।', en: 'Contra (F4) records cash-bank and bank-bank transfers.'),
      ),
      ExamQuestion(
        id: 'adca_3_q4', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Tally में Purchase Voucher की शॉर्टकट कुंजी ______ है।', en: 'The shortcut key for Purchase Voucher in Tally is ______.'),
        acceptedAnswers: ['f9'],
        explanation: BilingualText(hi: 'F9 Purchase Voucher खोलता है।', en: 'F9 opens the Purchase Voucher.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Trial Balance क्या दर्शाता है?', en: 'What does a Trial Balance verify?'), answer: BilingualText(hi: 'सभी Debit और Credit खातों का योग गणितीय रूप से बराबर है या नहीं।', en: 'Checks arithmetical equality of total Debit and Credit balances.')),
      ShortQuestion(question: BilingualText(hi: 'Sundry Debtors और Sundry Creditors में अंतर बताएँ।', en: 'Sundry Debtors vs Sundry Creditors?'), answer: BilingualText(hi: 'जिनसे पैसा लेना है वे Debtors; जिन्हें देना है वे Creditors।', en: 'Debtors owe you money; Creditors are suppliers you owe.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'अकाउंटिंग के तीनों Golden Rules और Tally के मुख्य वाउचर्स (F4–F9) को उदाहरण सहित समझाएँ।', en: 'Explain the three Golden Rules and Tally vouchers F4–F9.'), outlineAnswer: BilingualText(hi: 'Personal/Real/Nominal नियम + Contra/Payment/Receipt/Journal/Sales/Purchase उदाहरण।', en: 'Pair each accounting rule with practical F4–F9 journal examples.')),
    ],
  ),
  Chapter(
    id: 'adca_4', courseId: 'adca', number: 4,
    title: BilingualText(hi: 'HTML5 फंडामेंटल्स', en: 'HTML5 Fundamentals'),
    summary: BilingualText(hi: 'Semantic Tags, Forms, Tables, Lists, Links और Media।', en: 'Semantic tags, forms, tables, lists, links, and media.'),
    durationMinutes: 45,
    shortcuts: ['<!DOCTYPE html>', '<header> <main> <footer>', '<form> <input> <label>'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'आधुनिक HTML5 ढाँचा', en: 'Modern Semantic HTML5 Structure'),
        content: BilingualText(
          hi: 'HTML वेब पेज की संरचना (Skeleton) है। Semantic टैग SEO और Accessibility को बेहतर बनाते हैं।',
          en: 'HTML provides the structure of the web. Semantic tags clearly describe meaning to browsers, screen readers, and search engines.',
        ),
        codeSnippet: '<!DOCTYPE html>\n<html lang="en">\n<head><title>My Page</title></head>\n<body>\n  <header><h1>Academy</h1></header>\n  <main><p>Welcome!</p></main>\n  <footer>© 2026</footer>\n</body>\n</html>',
        keyPoints: [
          BilingualText(hi: '<a> लिंक के लिए, <img> चित्र (alt अनिवार्य) के लिए।', en: 'Use <a> for links and <img> with descriptive alt text.'),
          BilingualText(hi: 'Forms में <label> और required attribute उपयोग करें।', en: 'Pair inputs with <label> tags and validation attributes.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'टेबल और सूचियाँ', en: 'Tables & Lists'),
        content: BilingualText(
          hi: 'डेटा पंक्ति-स्तंभ के लिए <table> (<thead>/<tbody>/<tr>/<th>/<td>) तथा क्रमबद्ध सूची के लिए <ol>/<ul> उपयोग करें।',
          en: 'Use semantic tables for tabular data and <ol>/<ul> for ordered or unordered lists.',
        ),
        keyPoints: [
          BilingualText(hi: 'colspan और rowspan से सेल मर्ज होती हैं।', en: 'colspan and rowspan merge cells horizontally or vertically.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr4',
        title: BilingualText(hi: 'मल्टी-पेज कंप्यूटर सेंटर वेबसाइट (HTML)', en: 'Multi-Page Institute Website (HTML5)'),
        summary: BilingualText(hi: 'Home, Courses, Syllabus Table और Admission Form वाली 4-पेज शुद्ध HTML5 साइट।', en: 'Build a clean 4-page semantic HTML5 site with courses table and admission form.'),
        difficulty: 'Beginner–Inter', estimatedHours: '4 hrs',
        technologies: ['HTML5', 'Forms', 'Semantic Tags'],
        deliverables: [
          BilingualText(hi: 'index.html, courses.html, about.html, contact.html।', en: '4 linked pages: index, courses, about, contact.'),
          BilingualText(hi: 'सत्यापित Admission Form।', en: 'Validated admission inquiry form.'),
        ],
        steps: [
          BilingualText(hi: 'साझा नेविगेशन (<nav>) के साथ 4 पेज जोड़ें।', en: 'Link all 4 pages using a consistent <nav> bar.'),
          BilingualText(hi: 'Basic/DCA/ADCA फीस तुलना <table> बनाएँ।', en: 'Create a comparison <table> for courses and fees.'),
          BilingualText(hi: 'name, email, course dropdown वाला फॉर्म तैयार करें।', en: 'Build an admission form with text, email, and select inputs.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_4_q1', courseId: 'adca', chapterId: 'adca_4',
        prompt: BilingualText(hi: 'हाइपरलिंक बनाने के लिए कौन सा टैग उपयोग होता है?', en: 'Which HTML tag creates a hyperlink?'),
        options: [BilingualText(hi: '<link>', en: '<link>'), BilingualText(hi: '<a>', en: '<a>'), BilingualText(hi: '<href>', en: '<href>'), BilingualText(hi: '<p>', en: '<p>')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '<a href="..."> क्लिक करने योग्य लिंक बनाता है।', en: 'Anchor tag <a> with href creates hyperlinks.'),
      ),
      ExamQuestion(
        id: 'adca_4_q2', courseId: 'adca', chapterId: 'adca_4',
        prompt: BilingualText(hi: 'सबसे बड़ी हेडिंग के लिए HTML टैग कौन सा है?', en: 'Which tag defines the largest HTML heading?'),
        options: [BilingualText(hi: '<h6>', en: '<h6>'), BilingualText(hi: '<h1>', en: '<h1>'), BilingualText(hi: '<head>', en: '<head>'), BilingualText(hi: '<big>', en: '<big>')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '<h1> सबसे मुख्य और बड़ा शीर्षक है।', en: '<h1> is the top-level heading tag.'),
      ),
      ExamQuestion(
        id: 'adca_4_q3', courseId: 'adca', chapterId: 'adca_4',
        prompt: BilingualText(hi: 'इमेज न लोड होने पर वैकल्पिक टेक्स्ट दिखाने वाला एट्रिब्यूट:', en: 'Which attribute provides alternate text for an image?'),
        options: [BilingualText(hi: 'title', en: 'title'), BilingualText(hi: 'alt', en: 'alt'), BilingualText(hi: 'src', en: 'src'), BilingualText(hi: 'id', en: 'id')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'alt Accessibility और SEO के लिए अनिवार्य है।', en: 'alt improves accessibility and fallback UX.'),
      ),
      ExamQuestion(
        id: 'adca_4_q4', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'HTML का पूरा नाम ______ Markup Language है।', en: 'HTML stands for ______ Markup Language.'),
        acceptedAnswers: ['hypertext', 'hyper text'],
        explanation: BilingualText(hi: 'HyperText Markup Language।', en: 'HTML = HyperText Markup Language.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: '<ul> और <ol> में अंतर बताएँ।', en: '<ul> vs <ol>?'), answer: BilingualText(hi: '<ul> बुलेट सूची है; <ol> नंबर वाली क्रमबद्ध सूची है।', en: '<ul> is unordered (bullets); <ol> is ordered (numbers).')),
      ShortQuestion(question: BilingualText(hi: 'Semantic टैग के दो उदाहरण दें।', en: 'Give two semantic HTML5 tags.'), answer: BilingualText(hi: '<header>, <nav>, <main>, <article>, <footer>।', en: '<header>, <nav>, <main>, <article>, <footer>.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'HTML5 में छात्र रजिस्ट्रेशन फॉर्म का पूरा कोड उदाहरण लिखें।', en: 'Write a complete semantic HTML5 student registration form.'), outlineAnswer: BilingualText(hi: 'form, label, text/email/number/select/radio/submit और required attributes सहित।', en: 'Demonstrate accessible labels, validation attributes, radio buttons, dropdown, and submit.')),
    ],
  ),
  Chapter(
    id: 'adca_5', courseId: 'adca', number: 5,
    title: BilingualText(hi: 'CSS3 और रिस्पॉन्सिव डिज़ाइन', en: 'CSS3 & Responsive Design'),
    summary: BilingualText(hi: 'Box Model, Flexbox, Grid, CSS Variables और Media Queries।', en: 'Box Model, Flexbox, Grid, CSS variables, and media queries.'),
    durationMinutes: 45,
    shortcuts: ['Margin > Border > Padding > Content', 'display: flex;', 'display: grid;'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'Box Model और Flexbox', en: 'Box Model & Flexbox'),
        content: BilingualText(
          hi: 'CSS वेब पेज को रंग, फ़ॉन्ट, लेआउट और एनिमेशन देता है। Flexbox एक दिशा में और Grid दो दिशाओं में आसान लेआउट बनाते हैं।',
          en: 'CSS styles layout, color, typography, and motion. Flexbox handles 1D alignment while Grid handles 2D structures.',
        ),
        codeSnippet: '.cards {\n  display: grid;\n  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));\n  gap: 16px;\n}\n@media (max-width: 600px) {\n  h1 { font-size: 1.5rem; }\n}',
        keyPoints: [
          BilingualText(hi: 'box-sizing: border-box; पैडिंग जोड़ने पर चौड़ाई स्थिर रखता है।', en: 'box-sizing: border-box keeps declared widths predictable.'),
          BilingualText(hi: 'Media Queries से मोबाइल और डेस्कटॉप दोनों पर सुंदर दृश्य।', en: 'Media queries adapt designs seamlessly across screen sizes.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Selectors और Specificity', en: 'Selectors & Specificity'),
        content: BilingualText(
          hi: 'Inline Style > #ID Selector > .Class Selector > Element Selector की प्राथमिकता रहती है।',
          en: 'Specificity precedence follows: Inline Style > #ID > .Class > Element.',
        ),
        keyPoints: [
          BilingualText(hi: 'CSS Variables (--gold: #D6AE55) से थीम बदलना आसान होता है।', en: 'Custom properties (--gold) centralize color tokens.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr5',
        title: BilingualText(hi: 'रिस्पॉन्सिव पोर्टफोलियो लैंडिंग पेज', en: 'Responsive Portfolio Landing Page'),
        summary: BilingualText(hi: 'Black-and-Gold थीम के साथ मोबाइल-फ्रेंडली CSS3 Grid पोर्टफोलियो।', en: 'Design a sleek mobile-first portfolio using Flexbox, Grid, and CSS variables.'),
        difficulty: 'Intermediate', estimatedHours: '5 hrs',
        technologies: ['HTML5', 'CSS3', 'Flexbox', 'Grid'],
        deliverables: [
          BilingualText(hi: 'index.html और style.css।', en: 'Clean index.html and style.css files.'),
          BilingualText(hi: 'मोबाइल (375px) और डेस्कटॉप (1280px) पर सही दृश्य।', en: 'Verified layout on mobile and desktop widths.'),
        ],
        steps: [
          BilingualText(hi: ':root में कलर वैरिएबल परिभाषित करें।', en: 'Define theme tokens inside :root.'),
          BilingualText(hi: 'Hero सेक्शन को Flexbox से केंद्र में रखें।', en: 'Center and align the Hero section with Flexbox.'),
          BilingualText(hi: 'Skills/Projects कार्ड्स के लिए auto-fit CSS Grid लगाएँ।', en: 'Build responsive card grids with repeat(auto-fit, minmax(...)).'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_5_q1', courseId: 'adca', chapterId: 'adca_5',
        prompt: BilingualText(hi: 'CSS में क्लास सेलेक्टर किस चिह्न से शुरू होता है?', en: 'Which symbol targets a class selector in CSS?'),
        options: [BilingualText(hi: '#', en: '#'), BilingualText(hi: '.', en: '.'), BilingualText(hi: '*', en: '*'), BilingualText(hi: '@', en: '@')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '.className क्लास और #idName ID चुनता है।', en: 'Dot (.) matches classes; hash (#) matches IDs.'),
      ),
      ExamQuestion(
        id: 'adca_5_q2', courseId: 'adca', chapterId: 'adca_5',
        prompt: BilingualText(hi: 'रिस्पॉन्सिव ब्रेकपॉइंट किस नियम से लिखे जाते हैं?', en: 'Which CSS rule applies styles based on screen width?'),
        options: [BilingualText(hi: '@media', en: '@media'), BilingualText(hi: '@font', en: '@font'), BilingualText(hi: '@import', en: '@import'), BilingualText(hi: '@key', en: '@key')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: '@media queries स्क्रीन आकार के अनुसार CSS लागू करती हैं।', en: '@media adapts layout per viewport size.'),
      ),
      ExamQuestion(
        id: 'adca_5_q3', courseId: 'adca', chapterId: 'adca_5',
        prompt: BilingualText(hi: 'किस प्रॉपर्टी की प्राथमिकता (Specificity) सबसे अधिक है?', en: 'Which selector type has highest specificity?'),
        options: [BilingualText(hi: 'Element', en: 'Element'), BilingualText(hi: 'Class', en: 'Class'), BilingualText(hi: 'ID', en: 'ID'), BilingualText(hi: 'Universal *', en: 'Universal *')],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'ID > Class > Element > Universal।', en: 'ID beats Class and Element selectors.'),
      ),
      ExamQuestion(
        id: 'adca_5_q4', courseId: 'adca', chapterId: 'adca_5', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'CSS का पूरा नाम ______ Style Sheets है।', en: 'CSS stands for ______ Style Sheets.'),
        acceptedAnswers: ['cascading'],
        explanation: BilingualText(hi: 'Cascading Style Sheets।', en: 'CSS = Cascading Style Sheets.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Padding और Margin में अंतर बताएँ।', en: 'Padding vs Margin?'), answer: BilingualText(hi: 'Padding बॉर्डर के अंदर की जगह है; Margin बॉर्डर के बाहर की जगह है।', en: 'Padding is space inside the border; Margin is space outside.')),
      ShortQuestion(question: BilingualText(hi: 'Flexbox और Grid कब उपयोग करें?', en: 'When to pick Flexbox vs Grid?'), answer: BilingualText(hi: 'एक लाइन (Row/Column) के लिए Flexbox; 2D लेआउट के लिए Grid।', en: 'Flexbox for 1D alignment; Grid for 2D rows and columns.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'CSS Box Model का चित्रित वर्णन करें और Flexbox की प्रमुख प्रॉपर्टीज़ लिखें।', en: 'Explain the CSS Box Model and core Flexbox properties.'), outlineAnswer: BilingualText(hi: 'Content/Padding/Border/Margin + box-sizing + justify-content, align-items, flex-wrap, gap।', en: 'Detail box layers, box-sizing, main/cross axis alignment, wrap, and gap.')),
    ],
  ),
  Chapter(
    id: 'adca_6', courseId: 'adca', number: 6,
    title: BilingualText(hi: 'प्रोग्रामिंग बेसिक्स', en: 'Programming Basics'),
    summary: BilingualText(hi: 'Algorithms, Flowcharts, Variables, Conditions, Loops और Functions।', en: 'Algorithms, flowcharts, variables, conditions, loops, and functions.'),
    durationMinutes: 50,
    shortcuts: ['Start/Stop: Oval', 'Decision: Diamond', 'Process: Rectangle'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'लॉजिक निर्माण (Python / C उदाहरण)', en: 'Building Logic (Python Example)'),
        content: BilingualText(
          hi: 'किसी भी भाषा से पहले समस्या को छोटे चरणों (Algorithm) और Flowchart में तोड़ना ज़रूरी है।',
          en: 'Good coding begins with clear problem decomposition via algorithms and flowcharts before writing syntax.',
        ),
        codeSnippet: 'def grade(marks):\n    if marks >= 80:\n        return "A"\n    elif marks >= 40:\n        return "Pass"\n    return "Fail"\n\nfor m in [92, 55, 31]:\n    print(m, "->", grade(m))',
        keyPoints: [
          BilingualText(hi: 'Variables मान रखते हैं | Loops दोहराव करते हैं।', en: 'Variables store values; loops repeat steps efficiently.'),
          BilingualText(hi: 'Functions कोड को दोबारा उपयोग करने योग्य बनाते हैं।', en: 'Functions package reusable logic blocks.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Compiler बनाम Interpreter', en: 'Compiler vs Interpreter'),
        content: BilingualText(
          hi: 'Compiler पूरे प्रोग्राम को एक साथ मशीन कोड में बदलता है (C/C++)। Interpreter एक-एक लाइन चलाता है (Python)।',
          en: 'Compilers translate the entire program before execution (C/C++); interpreters execute line-by-line (Python).',
        ),
        keyPoints: [
          BilingualText(hi: 'DRY नियम: Don’t Repeat Yourself।', en: 'Follow DRY: Don’t Repeat Yourself.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr6',
        title: BilingualText(hi: 'CLI Student Grade & Quiz Calculator', en: 'CLI Grade & Quiz Calculator'),
        summary: BilingualText(hi: 'Python या C में मेनू-आधारित प्रोग्राम जो अंक लेकर %, ग्रेड और समरी दिखाए।', en: 'Write a menu-driven program accepting subject marks and outputting %, grade, and pass/fail.'),
        difficulty: 'Intermediate', estimatedHours: '4 hrs',
        technologies: ['Python / C', 'Loops', 'Functions'],
        deliverables: [
          BilingualText(hi: 'साफ़ कमेंट्स वाला सोर्स कोड।', en: 'Well-commented source code file.'),
          BilingualText(hi: '3 टेस्ट इनपुट के आउटपुट स्क्रीनशॉट।', en: 'Sample output covering 3 test cases.'),
        ],
        steps: [
          BilingualText(hi: 'पहले ग्रेड लॉजिक का Flowchart बनाएँ।', en: 'Sketch the grading flowchart first.'),
          BilingualText(hi: 'अंक (0–100) वैलिडेशन और loop जोड़ें।', en: 'Validate 0–100 input inside a loop.'),
          BilingualText(hi: 'Pass/Fail और Highest/Lowest प्रिंट करें।', en: 'Display total, %, grade, highest, and lowest score.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_6_q1', courseId: 'adca', chapterId: 'adca_6',
        prompt: BilingualText(hi: 'Flowchart में निर्णय (Decision/If) किस आकार से दर्शाते हैं?', en: 'Which flowchart symbol represents a Decision (if/else)?'),
        options: [BilingualText(hi: 'Oval', en: 'Oval'), BilingualText(hi: 'Diamond', en: 'Diamond'), BilingualText(hi: 'Circle', en: 'Circle'), BilingualText(hi: 'Line', en: 'Line')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Diamond (समचतुर्भुज) True/False शाखा दिखाता है।', en: 'Diamond branches logic into Yes/No paths.'),
      ),
      ExamQuestion(
        id: 'adca_6_q2', courseId: 'adca', chapterId: 'adca_6',
        prompt: BilingualText(hi: 'एक-एक लाइन कोड चलाने वाला ट्रांसलेटर है:', en: 'Which translator runs code line-by-line?'),
        options: [BilingualText(hi: 'Interpreter', en: 'Interpreter'), BilingualText(hi: 'Compiler', en: 'Compiler'), BilingualText(hi: 'Linker', en: 'Linker'), BilingualText(hi: 'Router', en: 'Router')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Interpreter (जैसे Python) लाइन दर लाइन निष्पादन करता है।', en: 'Interpreters execute instructions line by line.'),
      ),
      ExamQuestion(
        id: 'adca_6_q3', courseId: 'adca', chapterId: 'adca_6',
        prompt: BilingualText(hi: 'एक ही कोड को बार-बार चलाने के लिए क्या उपयोग करते हैं?', en: 'Which construct repeats a block of code?'),
        options: [BilingualText(hi: 'Loop', en: 'Loop'), BilingualText(hi: 'Comment', en: 'Comment'), BilingualText(hi: 'Print', en: 'Print'), BilingualText(hi: 'Header', en: 'Header')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'for / while लूप दोहराव संभालते हैं।', en: 'for and while loops perform iteration.'),
      ),
      ExamQuestion(
        id: 'adca_6_q4', courseId: 'adca', chapterId: 'adca_6', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'समस्या हल करने की चरणबद्ध लिखित विधि को ______ कहते हैं।', en: 'A step-by-step finite procedure to solve a problem is an ______.'),
        acceptedAnswers: ['algorithm'],
        explanation: BilingualText(hi: 'Algorithm प्रोग्रामिंग की नींव है।', en: 'An algorithm defines clear steps before coding.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Syntax Error और Logic Error में अंतर बताएँ।', en: 'Syntax vs Logic error?'), answer: BilingualText(hi: 'Syntax नियम की गलती प्रोग्राम रोक देती है; Logic गलत उत्तर देता है पर प्रोग्राम चलता है।', en: 'Syntax breaks grammar; Logic runs but produces wrong output.')),
      ShortQuestion(question: BilingualText(hi: 'Algorithm और Flowchart में क्या अंतर है?', en: 'Algorithm vs Flowchart?'), answer: BilingualText(hi: 'Algorithm शब्दों में चरण है; Flowchart उसी का चित्रात्मक रूप।', en: 'Algorithm is text steps; Flowchart is its visual diagram.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Compiler और Interpreter की तुलना करें और Prime Number चेक का Algorithm लिखें।', en: 'Compare Compiler vs Interpreter and write an Algorithm for Prime check.'), outlineAnswer: BilingualText(hi: 'गति, डिबगिंग, उदाहरण + 2 से sqrt(n) विभाज्यता लूप।', en: 'Contrast speed/error reporting and outline prime-check algorithm.')),
    ],
  ),
  Chapter(
    id: 'adca_7', courseId: 'adca', number: 7,
    title: BilingualText(hi: 'डेटाबेस मैनेजमेंट (SQL)', en: 'Database Management (SQL)'),
    summary: BilingualText(hi: 'DDL/DML, SELECT, WHERE, JOIN, GROUP BY और Normalization।', en: 'DDL/DML, SELECT, WHERE, JOIN, GROUP BY, and normalization.'),
    durationMinutes: 55,
    shortcuts: ['DDL: CREATE/ALTER/DROP', 'DML: SELECT/INSERT/UPDATE', '1NF → 2NF → 3NF'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'मुख्य SQL क्वेरीज़', en: 'Essential SQL Queries'),
        content: BilingualText(
          hi: 'SQL (Structured Query Language) रिलेशनल डेटाबेस से बात करने की मानक भाषा है।',
          en: 'SQL is the universal language to define, query, update, and join relational database tables.',
        ),
        codeSnippet: 'SELECT s.name, c.title\nFROM students s\nINNER JOIN courses c ON s.course_id = c.id\nWHERE s.marks >= 60\nORDER BY s.marks DESC;',
        keyPoints: [
          BilingualText(hi: 'WHERE पंक्तियाँ फ़िल्टर करता है; HAVING समूह (GROUP BY) फ़िल्टर करता है।', en: 'WHERE filters rows; HAVING filters grouped aggregates.'),
          BilingualText(hi: 'UPDATE या DELETE के साथ हमेशा WHERE लिखना न भूलें!', en: 'Always verify your WHERE clause before UPDATE/DELETE!'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Normalization (1NF, 2NF, 3NF)', en: 'Normalization (1NF–3NF)'),
        content: BilingualText(
          hi: 'डुप्लिकेट डेटा घटाने और डेटा अखंडता बढ़ाने के लिए टेबलों को 1NF, 2NF और 3NF में व्यवस्थित किया जाता है।',
          en: 'Normalization reduces redundancy and update anomalies across 1NF, 2NF, and 3NF.',
        ),
        keyPoints: [
          BilingualText(hi: '1NF: हर सेल में एकल (Atomic) मान।', en: '1NF: atomic values only, no repeating lists.'),
          BilingualText(hi: 'ACID गुण बैंकिंग ट्रांज़ैक्शन सुरक्षित रखते हैं।', en: 'ACID properties guarantee safe transactions.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr7',
        title: BilingualText(hi: 'Library Management SQL स्कीमा', en: 'Library Management SQL Schema'),
        summary: BilingualText(hi: 'Books, Members और Issues टेबलों की ER डिज़ाइन + 10 SQL क्वेरीज़।', en: 'Design normalized Books/Members/Issues tables and write 10 reporting SQL queries.'),
        difficulty: 'Advanced', estimatedHours: '5 hrs',
        technologies: ['SQL', 'SQLite / MySQL', 'ER Diagram'],
        deliverables: [
          BilingualText(hi: 'schema.sql और sample_data.sql।', en: 'schema.sql with PK/FK constraints + seed data.'),
          BilingualText(hi: '10 रिपोर्टिंग क्वेरीज़ (JOIN + GROUP BY)।', en: '10 verified reporting queries.'),
        ],
        steps: [
          BilingualText(hi: '3 टेबलें CREATE करें और Foreign Keys जोड़ें।', en: 'Create 3 normalized tables with foreign keys.'),
          BilingualText(hi: 'ओवरड्यू किताबें निकालने की JOIN क्वेरी लिखें।', en: 'Write a JOIN query listing overdue issued books.'),
          BilingualText(hi: 'श्रेणी अनुसार पुस्तक संख्या GROUP BY से निकालें।', en: 'Count books per category using GROUP BY.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_7_q1', courseId: 'adca', chapterId: 'adca_7',
        prompt: BilingualText(hi: 'टेबल से डेटा पढ़ने की SQL कमांड है:', en: 'Which SQL command retrieves rows from a table?'),
        options: [BilingualText(hi: 'DROP', en: 'DROP'), BilingualText(hi: 'SELECT', en: 'SELECT'), BilingualText(hi: 'ALTER', en: 'ALTER'), BilingualText(hi: 'TRUNCATE', en: 'TRUNCATE')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'SELECT डेटाबेस से पंक्तियाँ पढ़ता है।', en: 'SELECT queries and returns table records.'),
      ),
      ExamQuestion(
        id: 'adca_7_q2', courseId: 'adca', chapterId: 'adca_7',
        prompt: BilingualText(hi: 'कौन सा JOIN दोनों टेबलों की मेल खाने वाली पंक्तियाँ ही लौटाता है?', en: 'Which JOIN returns only matching rows from both tables?'),
        options: [BilingualText(hi: 'INNER JOIN', en: 'INNER JOIN'), BilingualText(hi: 'FULL JOIN', en: 'FULL JOIN'), BilingualText(hi: 'CROSS JOIN', en: 'CROSS JOIN'), BilingualText(hi: 'SELF DROP', en: 'SELF DROP')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'INNER JOIN दोनों टेबलों के सामान्य मिलान दिखाता है।', en: 'INNER JOIN matches keys present in both tables.'),
      ),
      ExamQuestion(
        id: 'adca_7_q3', courseId: 'adca', chapterId: 'adca_7',
        prompt: BilingualText(hi: 'GROUP BY के साथ शर्त लगाने के लिए उपयोग होता है:', en: 'Which clause filters grouped aggregate results?'),
        options: [BilingualText(hi: 'HAVING', en: 'HAVING'), BilingualText(hi: 'ORDER', en: 'ORDER'), BilingualText(hi: 'LIMIT', en: 'LIMIT'), BilingualText(hi: 'ALIAS', en: 'ALIAS')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'HAVING समूह स्तर पर फ़िल्टर करता है।', en: 'HAVING applies conditions after GROUP BY.'),
      ),
      ExamQuestion(
        id: 'adca_7_q4', courseId: 'adca', chapterId: 'adca_7', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'SQL का पूरा नाम Structured ______ Language है।', en: 'SQL stands for Structured ______ Language.'),
        acceptedAnswers: ['query'],
        explanation: BilingualText(hi: 'Structured Query Language।', en: 'SQL = Structured Query Language.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'DELETE और DROP में अंतर लिखें।', en: 'DELETE vs DROP?'), answer: BilingualText(hi: 'DELETE चुनी पंक्तियाँ हटाता है; DROP पूरी टेबल की संरचना सहित मिटाता है।', en: 'DELETE removes rows; DROP destroys the entire table.')),
      ShortQuestion(question: BilingualText(hi: 'ACID का पूरा नाम बताएँ।', en: 'What does ACID stand for?'), answer: BilingualText(hi: 'Atomicity, Consistency, Isolation, Durability।', en: 'Atomicity, Consistency, Isolation, Durability.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'Normalization क्यों जरूरी है? 1NF, 2NF और 3NF को उदाहरण सहित समझाएँ।', en: 'Why is normalization needed? Explain 1NF, 2NF, and 3NF.'), outlineAnswer: BilingualText(hi: 'Data redundancy, anomalies और एक Student-Course उदाहरण का चरणबद्ध विभाजन।', en: 'Walk through splitting an unnormalized sheet into 1NF, 2NF, and 3NF tables.')),
    ],
  ),
  Chapter(
    id: 'adca_8', courseId: 'adca', number: 8,
    title: BilingualText(hi: 'फोटोशॉप और ग्राफिक डिज़ाइन', en: 'Photoshop & Graphic Design'),
    summary: BilingualText(hi: 'Layers, Masks, Selection Tools, RGB vs CMYK और एक्सपोर्ट सेटिंग्स।', en: 'Layers, masks, selections, RGB vs CMYK, and export settings.'),
    durationMinutes: 40,
    shortcuts: ['Ctrl + J : Duplicate Layer', 'Ctrl + T : Free Transform', 'RGB: Web | CMYK: Print'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'Layers और Non-Destructive एडिटिंग', en: 'Layers & Non-Destructive Editing'),
        content: BilingualText(
          hi: 'Photoshop में Layers पारदर्शी शीटों जैसी होती हैं जिससे किसी एक हिस्से को बिना बाकी चित्र बिगाड़े बदला जा सकता है।',
          en: 'Layers act like stacked transparent sheets, allowing clean edits without permanently altering underlying pixels.',
        ),
        keyPoints: [
          BilingualText(hi: 'Layer Mask असली पिक्सेल मिटाए बिना हिस्सा छिपाता है।', en: 'Layer Masks hide pixels reversibly without erasing.'),
          BilingualText(hi: 'Adjustment Layers रंग व ब्राइटनेस सुरक्षित बदलती हैं।', en: 'Adjustment Layers tweak color/exposure non-destructively.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'रंग मोड और रेज़ोल्यूशन', en: 'Color Modes & Resolution'),
        content: BilingualText(
          hi: 'वेब/मोबाइल के लिए RGB (72 PPI) और प्रिंटिंग बैनर/कार्ड के लिए CMYK (300 DPI) उपयोग करें।',
          en: 'Design screens/social posts in RGB (72 PPI) and print media in CMYK (300 DPI).',
        ),
        keyPoints: [
          BilingualText(hi: '.PSD सोर्स फ़ाइल सुरक्षित रखें ताकि बाद में संपादन संभव हो।', en: 'Always retain the editable .PSD master file.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr8',
        title: BilingualText(hi: 'ब्रांड पोस्टर और सोशल बैनर किट', en: 'Brand Poster & Social Banner Kit'),
        summary: BilingualText(hi: 'कोर्स प्रचार के लिए एक प्रिंट पोस्टर (CMYK) और इंस्टाग्राम बैनर (RGB) तैयार करें।', en: 'Design matching print poster (CMYK 300 DPI) and square social banner (RGB).'),
        difficulty: 'Intermediate', estimatedHours: '4 hrs',
        technologies: ['Photoshop', 'Layers', 'Typography'],
        deliverables: [
          BilingualText(hi: 'Organized .PSD सोर्स फ़ाइल।', en: 'Labeled, grouped .PSD source file.'),
          BilingualText(hi: 'Print PDF + Web PNG एक्सपोर्ट।', en: 'Print-ready PDF and sharp web PNG.'),
        ],
        steps: [
          BilingualText(hi: 'A4 300 DPI CMYK और 1080×1080 RGB कैनवास बनाएँ।', en: 'Set A4 CMYK 300 DPI and 1080×1080 RGB canvases.'),
          BilingualText(hi: 'Layer Groups (Background, Graphics, Text, CTA) में व्यवस्थित करें।', en: 'Organize content into named layer groups.'),
          BilingualText(hi: 'रंग कंट्रास्ट व सुरक्षित मार्जिन जाँचकर एक्सपोर्ट करें।', en: 'Check contrast, safe margins, and export.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_8_q1', courseId: 'adca', chapterId: 'adca_8',
        prompt: BilingualText(hi: 'कागज़ प्रिंटिंग के लिए कौन सा कलर मोड सही है?', en: 'Which color mode is standard for printing?'),
        options: [BilingualText(hi: 'RGB', en: 'RGB'), BilingualText(hi: 'CMYK', en: 'CMYK'), BilingualText(hi: 'HEX', en: 'HEX'), BilingualText(hi: 'HSL', en: 'HSL')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'प्रिंटर Cyan, Magenta, Yellow, Key(Black) स्याही उपयोग करते हैं।', en: 'Print presses use CMYK ink channels.'),
      ),
      ExamQuestion(
        id: 'adca_8_q2', courseId: 'adca', chapterId: 'adca_8',
        prompt: BilingualText(hi: 'Photoshop की मूल संपादन योग्य फ़ाइल का एक्सटेंशन:', en: 'Editable native Photoshop file extension?'),
        options: [BilingualText(hi: '.jpg', en: '.jpg'), BilingualText(hi: '.psd', en: '.psd'), BilingualText(hi: '.png', en: '.png'), BilingualText(hi: '.gif', en: '.gif')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '.PSD में सभी Layers और मास्क सुरक्षित रहते हैं।', en: '.PSD preserves layers, masks, and styles.'),
      ),
      ExamQuestion(
        id: 'adca_8_q3', courseId: 'adca', chapterId: 'adca_8',
        prompt: BilingualText(hi: 'लेयर की नक़ल (Duplicate Layer) की शॉर्टकट कुंजी:', en: 'Shortcut to duplicate the selected layer?'),
        options: [BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'), BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'), BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'), BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Ctrl + J तुरंत नई कॉपी लेयर बनाता है।', en: 'Ctrl + J duplicates the active layer/selection.'),
      ),
      ExamQuestion(
        id: 'adca_8_q4', courseId: 'adca', chapterId: 'adca_8', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'स्क्रीन डिज़ाइन का रंग मोड ______ (Red, Green, Blue) होता है।', en: 'Digital screen designs use the ______ color mode.'),
        acceptedAnswers: ['rgb'],
        explanation: BilingualText(hi: 'RGB = Red, Green, Blue।', en: 'Displays emit Red, Green, Blue light.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'Layer Mask और Eraser में अंतर बताएँ।', en: 'Layer Mask vs Eraser?'), answer: BilingualText(hi: 'Mask हिस्सा अस्थायी छुपाता है (वापस ला सकते हैं); Eraser पिक्सेल स्थायी मिटाता है।', en: 'Mask hides reversibly; Eraser deletes pixels permanently.')),
      ShortQuestion(question: BilingualText(hi: 'Raster और Vector ग्राफिक में अंतर लिखें।', en: 'Raster vs Vector?'), answer: BilingualText(hi: 'Raster पिक्सेल आधारित है; Vector गणितीय पाथ से बना है जो ज़ूम पर फटता नहीं।', en: 'Raster uses pixels; Vector scales infinitely without blurring.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'प्रोफ़ेशनल प्रिंट पोस्टर बनाते समय Layers, Resolution और Color Mode की भूमिका समझाएँ।', en: 'Explain roles of Layers, Resolution, and Color Mode in print design.'), outlineAnswer: BilingualText(hi: '300 DPI CMYK, Bleed margin, Non-destructive masks और Font hierarchy।', en: 'Cover CMYK 300 DPI, bleed margins, masks, grouped layers, and proof export.')),
    ],
  ),
  Chapter(
    id: 'adca_9', courseId: 'adca', number: 9,
    title: BilingualText(hi: 'कंप्यूटर हार्डवेयर और ट्रबलशूटिंग', en: 'Computer Hardware & Assembly'),
    summary: BilingualText(hi: 'मदरबोर्ड, SMPS, BIOS/UEFI, RAM इंस्टॉलेशन और खराबी पहचानना।', en: 'Motherboard, SMPS, BIOS/UEFI, RAM slots, and troubleshooting.'),
    durationMinutes: 45,
    shortcuts: ['Del / F2 : Enter BIOS', 'POST : Power-On Self Test', 'SMPS : Power Supply'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'मदरबोर्ड और आंतरिक घटक', en: 'Motherboard & Internal Components'),
        content: BilingualText(
          hi: 'मदरबोर्ड CPU, RAM, NVMe SSD, GPU और SMPS को जोड़ने वाला मुख्य सर्किट बोर्ड है। चालू करते ही BIOS POST जाँच चलाता है।',
          en: 'The motherboard connects CPU, RAM, NVMe SSD, GPU, and PSU. On startup, BIOS/UEFI runs POST diagnostics.',
        ),
        keyPoints: [
          BilingualText(hi: 'SMPS AC को स्थिर DC वोल्टेज (+12V, +5V, +3.3V) में बदलता है।', en: 'SMPS converts AC mains to regulated DC rails.'),
          BilingualText(hi: 'Thermal Paste CPU की गर्मी Heatsink तक पहुँचाता है।', en: 'Thermal paste transfers CPU heat into the cooler.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'आम हार्डवेयर समस्याएँ व समाधान', en: 'Troubleshooting Playbook'),
        content: BilingualText(
          hi: 'No Display आए तो पहले RAM निकालकर साफ करें; Overheating हो तो कूलर व डस्ट जाँचें; धीमा बूट हो तो HDD की जगह SSD लगाएँ।',
          en: 'Check RAM seating for No Display, clean fans/thermal paste for overheating, and upgrade HDD to SSD for sluggish boots.',
        ),
        keyPoints: [
          BilingualText(hi: 'स्टैटिक बिजली (ESD) से बचाव हेतु ग्राउंडिंग ज़रूरी है।', en: 'Always discharge static electricity before touching internals.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr9',
        title: BilingualText(hi: 'कस्टम PC बिल्ड बजट और ट्रबलशूटिंग गाइड', en: 'Custom PC Build Spec & Repair Checklist'),
        summary: BilingualText(hi: '₹40,000 और ₹75,000 बजट में दो संतुलित PC कॉन्फ़िगरेशन तैयार करें।', en: 'Assemble compatible component lists for two budgets plus a diagnostic flowchart.'),
        difficulty: 'Intermediate', estimatedHours: '4 hrs',
        technologies: ['Hardware', 'Compatibility', 'BIOS/UEFI'],
        deliverables: [
          BilingualText(hi: 'कम्पैटिबिलिटी सहित दो बिल्ड टेबल (CPU/Socket/RAM/SSD/PSU)।', en: 'Two verified PC build sheets (CPU/Socket/RAM/PSU).'),
          BilingualText(hi: 'No-Power / No-Display फ्लोचार्ट।', en: 'Diagnostic troubleshooting checklist.'),
        ],
        steps: [
          BilingualText(hi: 'CPU Socket और Motherboard Chipset मेल सुनिश्चित करें।', en: 'Verify CPU socket matches motherboard chipset.'),
          BilingualText(hi: 'PSU वाटेज मार्जिन (25%+ headroom) जोड़ें।', en: 'Select PSU with safe 25%+ wattage headroom.'),
          BilingualText(hi: 'NVMe SSD व Dual-channel RAM चुनें।', en: 'Specify NVMe SSD and dual-channel RAM.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_9_q1', courseId: 'adca', chapterId: 'adca_9',
        prompt: BilingualText(hi: 'कंप्यूटर ऑन होते ही चलने वाला शुरुआती हार्डवेयर टेस्ट है:', en: 'Initial hardware check run at power-on is called:'),
        options: [BilingualText(hi: 'POST', en: 'POST'), BilingualText(hi: 'PING', en: 'PING'), BilingualText(hi: 'SMTP', en: 'SMTP'), BilingualText(hi: 'HTML', en: 'HTML')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'POST = Power-On Self Test।', en: 'BIOS/UEFI runs POST to test RAM, CPU, and display.'),
      ),
      ExamQuestion(
        id: 'adca_9_q2', courseId: 'adca', chapterId: 'adca_9',
        prompt: BilingualText(hi: 'AC बिजली को स्थिर DC पावर में बदलने वाला भाग:', en: 'Which component converts AC mains into DC power for PC parts?'),
        options: [BilingualText(hi: 'RAM', en: 'RAM'), BilingualText(hi: 'SMPS', en: 'SMPS'), BilingualText(hi: 'CMOS', en: 'CMOS'), BilingualText(hi: 'GPU', en: 'GPU')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'SMPS (Switched-Mode Power Supply) पावर सप्लाई करता है।', en: 'SMPS/PSU supplies regulated DC power.'),
      ),
      ExamQuestion(
        id: 'adca_9_q3', courseId: 'adca', chapterId: 'adca_9',
        prompt: BilingualText(hi: 'BIOS की तारीख/समय सेटिंग किस छोटी बैटरी से बची रहती है?', en: 'Which battery preserves BIOS date, time, and settings?'),
        options: [BilingualText(hi: 'CMOS Battery', en: 'CMOS Battery'), BilingualText(hi: 'UPS Battery', en: 'UPS Battery'), BilingualText(hi: 'AA Cell', en: 'AA Cell'), BilingualText(hi: 'SSD Cell', en: 'SSD Cell')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'CR2032 CMOS बैटरी BIOS सेटिंग्स सुरक्षित रखती है।', en: 'The CR2032 CMOS coin battery keeps RTC and BIOS config.'),
      ),
      ExamQuestion(
        id: 'adca_9_q4', courseId: 'adca', chapterId: 'adca_9', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'CPU और Heatsink के बीच गर्मी स्थानांतरित करने के लिए ______ Paste लगता है।', en: '______ paste improves heat transfer between CPU and heatsink.'),
        acceptedAnswers: ['thermal'],
        explanation: BilingualText(hi: 'Thermal Paste कूलिंग दक्षता बढ़ाता है।', en: 'Thermal paste fills microscopic air gaps for cooling.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'BIOS और UEFI में अंतर बताएँ।', en: 'BIOS vs UEFI?'), answer: BilingualText(hi: 'UEFI आधुनिक माउस-सक्षम तेज़ फर्मवेयर है जो 2TB+ डिस्क और Secure Boot सपोर्ट करता है।', en: 'UEFI is modern, faster, mouse-friendly, supports >2TB drives and Secure Boot.')),
      ShortQuestion(question: BilingualText(hi: 'No Display आने पर दो पहली जाँच लिखें।', en: 'First two checks for No Display?'), answer: BilingualText(hi: '1. केबल/मॉनिटर इनपुट जाँचें। 2. RAM स्लॉट साफ़ कर दोबारा लगाएँ।', en: '1. Verify display cable/input. 2. Reseat/clean RAM modules.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'एक डेस्कटॉप PC असेंबल करने के चरण और सुरक्षा सावधानियाँ लिखें।', en: 'Outline safe step-by-step desktop PC assembly.'), outlineAnswer: BilingualText(hi: 'ESD सुरक्षा, CPU+Cooler+RAM, Stand-offs, Motherboard mount, SSD, SMPS केबल, Front panel और POST जांच।', en: 'Cover grounding, socket alignment, thermal paste, mounting, PSU cabling, and first boot BIOS check.')),
    ],
  ),
  Chapter(
    id: 'adca_10', courseId: 'adca', number: 10,
    title: BilingualText(hi: 'कंप्यूटर नेटवर्किंग (OSI और TCP/IP)', en: 'Networking (OSI & TCP/IP)'),
    summary: BilingualText(hi: '7-Layer OSI मॉडल, IPv4/IPv6, DHCP, Subnetting और केबलिंग।', en: '7-Layer OSI model, IPv4/IPv6, DHCP, subnetting, and cabling.'),
    durationMinutes: 50,
    shortcuts: ['OSI: 7 Layers', 'IPv4: 32-bit | IPv6: 128-bit', 'Port 80: HTTP | 443: HTTPS'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'OSI की 7 परतें', en: 'The 7 Layers of OSI Model'),
        content: BilingualText(
          hi: 'डेटा नेटवर्क पर कैसे पैकेट होकर चलता है, यह 7 परतों के मानक मॉडल से समझा जाता है।',
          en: 'The OSI model breaks network communication into 7 clean layers from physical cables up to apps.',
        ),
        codeSnippet: '7. Application (HTTP, DNS, SMTP)\n6. Presentation (SSL/TLS, Encoding)\n5. Session\n4. Transport (TCP, UDP)\n3. Network (IP, Router)\n2. Data Link (MAC, Switch)\n1. Physical (Cable, Wi-Fi)',
        keyPoints: [
          BilingualText(hi: 'TCP विश्वसनीय (Reliable) है; UDP तेज़ पर कनेक्शन-लेस है।', en: 'TCP guarantees delivery; UDP prioritizes low latency.'),
          BilingualText(hi: 'DHCP डिवाइसों को ऑटोमैटिक IP पता देता है।', en: 'DHCP automatically assigns IP configuration.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'IPv4 बनाम IPv6', en: 'IPv4 vs IPv6'),
        content: BilingualText(
          hi: 'IPv4 32-बिट पता (192.168.1.1) है; IPv6 128-बिट पता है जो अरबों नए उपकरणों का समर्थन करता है।',
          en: 'IPv4 uses 32-bit dotted decimals; IPv6 uses 128-bit hexadecimal addresses to prevent exhaustion.',
        ),
        keyPoints: [
          BilingualText(hi: 'HTTP पोर्ट 80 | HTTPS पोर्ट 443 | SSH पोर्ट 22।', en: 'Common ports: HTTP 80, HTTPS 443, SSH 22.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr10',
        title: BilingualText(hi: '20-PC कंप्यूटर लैब नेटवर्क प्लान', en: '20-PC Institute Lab Network Plan'),
        summary: BilingualText(hi: '20 कंप्यूटरों, 1 प्रिंटर, स्विच और राउटर के लिए IP स्कीम व डायग्राम बनाएँ।', en: 'Plan addressing, cabling, DHCP scope, and security layout for a 20-PC training lab.'),
        difficulty: 'Advanced', estimatedHours: '4 hrs',
        technologies: ['TCP/IP', 'DHCP', 'Cat6', 'Subnetting'],
        deliverables: [
          BilingualText(hi: 'नेटवर्क टोपोलॉजी डायग्राम (Star Topology)।', en: 'Labeled Star Topology diagram.'),
          BilingualText(hi: 'Static बनाम DHCP IP आवंटन तालिका।', en: 'Static vs DHCP IP allocation sheet.'),
        ],
        steps: [
          BilingualText(hi: 'Router/Printer को Static IP दें (जैसे .1 और .10)।', en: 'Reserve static IPs for gateway (.1) and shared printer (.10).'),
          BilingualText(hi: 'छात्र PC के लिए DHCP रेंज (.50–.100) सेट करें।', en: 'Assign DHCP pool .50–.100 for student machines.'),
          BilingualText(hi: 'Cat6 केबल और 24-Port Switch क्षमता जोड़ें।', en: 'Specify Cat6 cabling and a 24-port Gigabit switch.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_10_q1', courseId: 'adca', chapterId: 'adca_10',
        prompt: BilingualText(hi: 'OSI मॉडल में कुल कितनी परतें होती हैं?', en: 'How many layers are in the OSI model?'),
        options: [BilingualText(hi: '4', en: '4'), BilingualText(hi: '5', en: '5'), BilingualText(hi: '7', en: '7'), BilingualText(hi: '8', en: '8')],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'OSI मॉडल की 7 मानक परतें हैं।', en: 'OSI defines 7 distinct networking layers.'),
      ),
      ExamQuestion(
        id: 'adca_10_q2', courseId: 'adca', chapterId: 'adca_10',
        prompt: BilingualText(hi: 'HTTPS का डिफ़ॉल्ट पोर्ट नंबर क्या है?', en: 'Default port number for HTTPS?'),
        options: [BilingualText(hi: '80', en: '80'), BilingualText(hi: '443', en: '443'), BilingualText(hi: '21', en: '21'), BilingualText(hi: '25', en: '25')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'HTTP=80, HTTPS=443।', en: 'HTTPS uses encrypted TCP port 443.'),
      ),
      ExamQuestion(
        id: 'adca_10_q3', courseId: 'adca', chapterId: 'adca_10',
        prompt: BilingualText(hi: 'IPv4 एड्रेस कितने बिट का होता है?', en: 'How many bits is an IPv4 address?'),
        options: [BilingualText(hi: '16', en: '16'), BilingualText(hi: '32', en: '32'), BilingualText(hi: '64', en: '64'), BilingualText(hi: '128', en: '128')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'IPv4 = 32-bit, IPv6 = 128-bit।', en: 'IPv4 uses 32 bits; IPv6 uses 128 bits.'),
      ),
      ExamQuestion(
        id: 'adca_10_q4', courseId: 'adca', chapterId: 'adca_10', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'ऑटोमैटिक IP पता बाँटने वाले प्रोटोकॉल को ______ कहते हैं।', en: 'The protocol that auto-assigns IP addresses is ______.'),
        acceptedAnswers: ['dhcp'],
        explanation: BilingualText(hi: 'DHCP = Dynamic Host Configuration Protocol।', en: 'DHCP configures clients dynamically.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'TCP और UDP में एक अंतर लिखें।', en: 'TCP vs UDP?'), answer: BilingualText(hi: 'TCP डेटा पहुँचने की पुष्टि करता है; UDP तेज़ स्ट्रीमिंग/गेमिंग में बिना पुष्टि भेजता है।', en: 'TCP ensures reliable ordered delivery; UDP sends low-latency datagrams.')),
      ShortQuestion(question: BilingualText(hi: 'MAC Address क्या होता है?', en: 'What is a MAC Address?'), answer: BilingualText(hi: 'नेटवर्क कार्ड का 48-बिट स्थायी भौतिक पता।', en: 'A unique 48-bit physical hardware address burned onto the NIC.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'OSI की सातों परतों के नाम, कार्य और प्रत्येक का एक प्रोटोकॉल/डिवाइस लिखें।', en: 'List all 7 OSI layers with functions and one protocol or device each.'), outlineAnswer: BilingualText(hi: 'Physical से Application तक क्रमवार तालिका और उदाहरण।', en: 'Provide a clear 7-layer mapping from Physical (cables) to Application (HTTP/DNS).')),
    ],
  ),
  Chapter(
    id: 'adca_11', courseId: 'adca', number: 11,
    title: BilingualText(hi: 'फुल वेब और ऑफिस कैपस्टोन प्रोजेक्ट', en: 'Web & Office Capstone Projects'),
    summary: BilingualText(hi: 'एंड-टू-एंड पोर्टफोलियो वेबसाइट और बिजनेस सिस्टम डॉक्यूमेंटेशन।', en: 'End-to-end portfolio web project and business documentation.'),
    durationMinutes: 65,
    shortcuts: ['Plan → Build → Test → Document', 'Mobile-First', 'Git Versioning'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'कैपस्टोन प्रोजेक्ट जीवन-चक्र', en: 'Capstone Lifecycle'),
        content: BilingualText(
          hi: 'एक वास्तविक प्रोजेक्ट में केवल कोडिंग नहीं बल्कि Requirements, Design, Implementation, Testing और Documentation सभी शामिल होते हैं।',
          en: 'Real-world projects blend planning, UI design, clean implementation, cross-device testing, and clear documentation.',
        ),
        keyPoints: [
          BilingualText(hi: 'हमेशा README.md लिखकर सेटअप और फीचर्स समझाएँ।', en: 'Include a clear README explaining features and usage.'),
          BilingualText(hi: 'छोटी स्क्रीन और बिना इंटरनेट के व्यवहार अवश्य परखें।', en: 'Test responsiveness and offline fallbacks thoroughly.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'पोर्टफोलियो प्रस्तुति', en: 'Presenting Your Portfolio'),
        content: BilingualText(
          hi: 'प्रत्येक प्रोजेक्ट में समस्या, अपना समाधान, उपयोग तकनीक और स्क्रीनशॉट्स संक्षेप में दिखाएँ।',
          en: 'Highlight problem statement, architecture, tech stack, and crisp screenshots for each portfolio piece.',
        ),
        keyPoints: [
          BilingualText(hi: 'साफ़ फ़ोल्डर संरचना पेशेवर पहचान बनाती है।', en: 'Neat folder layouts signal engineering discipline.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr11',
        title: BilingualText(hi: 'ADCA कैपस्टोन: कोचिंग सेंटर पोर्टल', en: 'Capstone: Coaching Institute Portal'),
        summary: BilingualText(hi: 'HTML/CSS वेबसाइट + Excel फ़ीस ट्रैकर + SQL स्कीमा + पोस्टर किट — पूरा पोर्टफोलियो पैक।', en: 'Deliver a full institute launch kit: responsive site, Excel tracker, SQL schema, and brand graphics.'),
        difficulty: 'Capstone', estimatedHours: '10 hrs',
        technologies: ['HTML5', 'CSS3', 'Excel', 'SQL', 'Photoshop'],
        deliverables: [
          BilingualText(hi: '4-पेज रिस्पॉन्सिव वेबसाइट।', en: '4-page responsive static website.'),
          BilingualText(hi: 'SQL डेटाबेस स्कीमा + Excel KPI शीट।', en: 'SQL schema + Excel fee dashboard.'),
          BilingualText(hi: 'प्रमोशनल बैनर और README रिपोर्ट।', en: 'Marketing banner + project summary PDF.'),
        ],
        steps: [
          BilingualText(hi: 'डिज़ाइन और फ़ोल्डर संरचना तैयार करें।', en: 'Plan wireframe and folder architecture.'),
          BilingualText(hi: 'वेबसाइट, डेटाबेस और Excel ट्रैकर बनाएँ।', en: 'Implement web UI, SQL schema, and Excel tracker.'),
          BilingualText(hi: 'बग जांच कर अंतिम PDF केस स्टडी बनाएँ।', en: 'QA-test everything and compile final PDF case study.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_11_q1', courseId: 'adca', chapterId: 'adca_11',
        prompt: BilingualText(hi: 'सॉफ्टवेयर प्रोजेक्ट की पहली अवस्था क्या होती है?', en: 'Which phase typically comes first in a project lifecycle?'),
        options: [BilingualText(hi: 'Requirement Planning', en: 'Requirement Planning'), BilingualText(hi: 'Deletion', en: 'Deletion'), BilingualText(hi: 'Marketing Only', en: 'Marketing Only'), BilingualText(hi: 'None', en: 'None')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'स्पष्ट आवश्यकता और योजना से समय व री-वर्क बचता है।', en: 'Clear planning prevents wasted rework later.'),
      ),
      ExamQuestion(
        id: 'adca_11_q2', courseId: 'adca', chapterId: 'adca_11',
        prompt: BilingualText(hi: 'प्रोजेक्ट का परिचय और चलाने की विधि किस फ़ाइल में होती है?', en: 'Which file documents project setup and overview?'),
        options: [BilingualText(hi: 'README.md', en: 'README.md'), BilingualText(hi: 'temp.tmp', en: 'temp.tmp'), BilingualText(hi: 'icon.ico', en: 'icon.ico'), BilingualText(hi: 'blank.txt', en: 'blank.txt')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'README.md हर प्रोजेक्ट की मानक गाइड फ़ाइल है।', en: 'README.md is the universal project guide.'),
      ),
      ExamQuestion(
        id: 'adca_11_q3', courseId: 'adca', chapterId: 'adca_11',
        prompt: BilingualText(hi: 'डिज़ाइन पहले छोटे मोबाइल स्क्रीन के लिए बनाना कहलाता है:', en: 'Designing for small screens first is called:'),
        options: [BilingualText(hi: 'Mobile-First', en: 'Mobile-First'), BilingualText(hi: 'Print-Only', en: 'Print-Only'), BilingualText(hi: 'Hard-Coded', en: 'Hard-Coded'), BilingualText(hi: 'Static-Only', en: 'Static-Only')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Mobile-First से UI हर आकार में सहज फैलता है।', en: 'Mobile-first scales cleanly up to desktop.'),
      ),
      ExamQuestion(
        id: 'adca_11_q4', courseId: 'adca', chapterId: 'adca_11', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'सॉफ्टवेयर में त्रुटि या दोष को ______ कहते हैं।', en: 'A flaw or defect in a software program is called a ______.'),
        acceptedAnswers: ['bug'],
        explanation: BilingualText(hi: 'Bug खोजकर ठीक करना Debugging कहलाता है।', en: 'Fixing bugs is called debugging.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'QA Testing का क्या महत्व है?', en: 'Why is QA testing vital?'), answer: BilingualText(hi: 'यूज़र तक पहुँचने से पहले लेआउट व लॉजिक की गलतियाँ पकड़ने के लिए।', en: 'Catches defects before delivery to users.')),
      ShortQuestion(question: BilingualText(hi: 'Version Control (जैसे Git) का लाभ लिखें।', en: 'Benefit of Version Control (Git)?'), answer: BilingualText(hi: 'हर बदलाव का इतिहास सुरक्षित और टीम के साथ सुरक्षित काम।', en: 'Tracks full edit history and enables safe rollback.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'अपने कैपस्टोन प्रोजेक्ट की योजना, तकनीक, चुनौतियों और सीखों पर संक्षिप्त रिपोर्ट लिखें।', en: 'Write a concise case study for your capstone project.'), outlineAnswer: BilingualText(hi: 'उद्देश्य, Architecture, Tech Stack, मुख्य फीचर्स, Testing परिणाम और भविष्य सुधार।', en: 'Cover goal, architecture, tech stack, features, QA, and future roadmap.')),
    ],
  ),
  Chapter(
    id: 'adca_12', courseId: 'adca', number: 12,
    title: BilingualText(hi: 'ADCA फाइनल परीक्षा और करियर', en: 'ADCA Final Exam & Career'),
    summary: BilingualText(hi: 'फाइनल तैयारी, करियर रास्ते और इंटरव्यू गाइड।', en: 'Final certification readiness, career paths, and interview guide.'),
    durationMinutes: 45,
    shortcuts: ['Excel + Tally + SQL + Web', 'Portfolio Ready', 'Mock Test 80%+'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'ADCA के बाद करियर अवसर', en: 'Career Paths After ADCA'),
        content: BilingualText(
          hi: 'ADCA पूर्ण करने के बाद आप Office Executive, MIS/Excel Analyst, Tally Accountant, Junior Web Designer, Graphic Designer या IT Support भूमिकाओं के लिए तैयार हैं।',
          en: 'ADCA prepares learners for roles like MIS Analyst, Tally Accountant, Office Executive, Junior Web Designer, Graphic Designer, and IT Support.',
        ),
        keyPoints: [
          BilingualText(hi: 'एक मजबूत रिज़्यूमे + 3–4 प्रोजेक्ट्स + आत्मविश्वास भरी वाइवा।', en: 'Pair a sharp resume with 3–4 finished portfolio projects.'),
          BilingualText(hi: 'ऑफलाइन Exams टैब से Full ADCA Mock Test दें।', en: 'Attempt the Full ADCA Mock Test in the Exams tab.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'इंटरव्यू त्वरित चेकलिस्ट', en: 'Interview Quick Checklist'),
        content: BilingualText(
          hi: 'अंतिम परीक्षा और जॉब इंटरव्यू से पहले VLOOKUP/Pivot, GST वाउचर, SQL JOIN और Flexbox अभ्यास पक्का रखें।',
          en: 'Revise VLOOKUP/Pivot, GST rules, SQL JOINs, and responsive CSS before interviews.',
        ),
        keyPoints: [
          BilingualText(hi: 'अपना Progress Backup समय-समय पर Profile टैब से सुरक्षित रखें।', en: 'Keep periodic JSON backups from the Profile tab.'),
        ],
      ),
    ],
    projects: [
      ProjectTask(
        id: 'adca_pr12',
        title: BilingualText(hi: 'करियर-रेडी डिजिटल पोर्टफोलियो', en: 'Career-Ready Digital Portfolio'),
        summary: BilingualText(hi: 'ADCA के 3 सर्वश्रेष्ठ प्रोजेक्ट, रिज़्यूमे PDF और कवर लेटर संकलित करें।', en: 'Assemble your best 3 ADCA projects, resume PDF, and tailored cover letter.'),
        difficulty: 'Capstone', estimatedHours: '3 hrs',
        technologies: ['Resume', 'Portfolio', 'Presentation'],
        deliverables: [
          BilingualText(hi: '1-पेज ATS-फ्रेंडली रिज़्यूमे PDF।', en: '1-page clean resume PDF.'),
          BilingualText(hi: '3 प्रोजेक्ट के लिंक्स/स्क्रीनशॉट्स।', en: 'Showcase pack with 3 featured projects.'),
        ],
        steps: [
          BilingualText(hi: 'अपने सबसे मजबूत 3 प्रोजेक्ट चुनकर विवरण लिखें।', en: 'Pick your strongest 3 projects with impact summaries.'),
          BilingualText(hi: 'स्किल्स को Office/Accounts/Web/Data में बाँटें।', en: 'Group skills under Office, Accounting, Web, and Data.'),
          BilingualText(hi: 'फाइनल मोक इंटरव्यू और ADCA Mock Exam पूरा करें।', en: 'Complete a mock interview and full ADCA mock test.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'adca_12_q1', courseId: 'adca', chapterId: 'adca_12',
        prompt: BilingualText(hi: 'MIS का पूरा नाम क्या है?', en: 'What does MIS stand for in corporate offices?'),
        options: [BilingualText(hi: 'Management Information System', en: 'Management Information System'), BilingualText(hi: 'Modern Input Sheet', en: 'Modern Input Sheet'), BilingualText(hi: 'Memory Index Store', en: 'Memory Index Store'), BilingualText(hi: 'Multi Internet Slot', en: 'Multi Internet Slot')],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'MIS रिपोर्टिंग में Advanced Excel व SQL प्रमुख हैं।', en: 'MIS stands for Management Information System.'),
      ),
      ExamQuestion(
        id: 'adca_12_q2', courseId: 'adca', chapterId: 'adca_12',
        prompt: BilingualText(hi: 'निम्न में से कौन सा Relational Database नहीं है?', en: 'Which of the following is NOT a relational database?'),
        options: [BilingualText(hi: 'MySQL', en: 'MySQL'), BilingualText(hi: 'SQLite', en: 'SQLite'), BilingualText(hi: 'PostgreSQL', en: 'PostgreSQL'), BilingualText(hi: 'MS Paint', en: 'MS Paint')],
        correctOptionIndex: 3,
        explanation: BilingualText(hi: 'MS Paint एक इमेज एडिटिंग टूल है, डेटाबेस नहीं।', en: 'MS Paint is a raster graphics editor, not an RDBMS.'),
      ),
      ExamQuestion(
        id: 'adca_12_q3', courseId: 'adca', chapterId: 'adca_12',
        prompt: BilingualText(hi: 'Tally में Receipt Voucher की शॉर्टकट कुंजी क्या है?', en: 'Shortcut key for Receipt Voucher in Tally?'),
        options: [BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'F6', en: 'F6'), BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'F8', en: 'F8')],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'F5 Payment, F6 Receipt, F7 Journal, F8 Sales।', en: 'F6 records incoming cash/bank receipts.'),
      ),
      ExamQuestion(
        id: 'adca_12_q4', courseId: 'adca', chapterId: 'adca_12', type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'IPv6 पता कुल ______ बिट्स का होता है।', en: 'An IPv6 address is ______ bits long.'),
        acceptedAnswers: ['128'],
        explanation: BilingualText(hi: 'IPv6 = 128-bit hexadecimal addressing।', en: 'IPv6 uses 128-bit addresses.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(question: BilingualText(hi: 'ATS-फ्रेंडली रिज़्यूमे की दो खूबियाँ लिखें।', en: 'Two traits of an ATS-friendly resume?'), answer: BilingualText(hi: 'साफ़ हेडिंग्स/कीवर्ड्स और अनावश्यक जटिल ग्राफिक्स से दूरी।', en: 'Clear headings/keywords and clean single-column readable layout.')),
      ShortQuestion(question: BilingualText(hi: 'SQL और NoSQL का एक अंतर बताएँ।', en: 'SQL vs NoSQL difference?'), answer: BilingualText(hi: 'SQL टेबल-आधारित (Fixed Schema) है; NoSQL डॉक्यूमेंट/की-वैल्यू (Flexible) है।', en: 'SQL uses structured tables; NoSQL stores flexible documents/key-values.')),
    ],
    longQuestions: [
      LongQuestion(question: BilingualText(hi: 'ADCA के बाद अपनी पसंदीदा करियर भूमिका चुनकर 90-दिन की कौशल विकास योजना बनाएँ।', en: 'Create a 90-day skill roadmap for your chosen role after ADCA.'), outlineAnswer: BilingualText(hi: 'महीना 1: कोर टूल अभ्यास | महीना 2: 2 प्रोजेक्ट | महीना 3: मॉक इंटरव्यू व आवेदन।', en: 'Split into Month 1 foundations, Month 2 portfolio builds, Month 3 interviews & mock tests.')),
    ],
  ),
];
