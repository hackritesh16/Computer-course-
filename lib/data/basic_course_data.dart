import 'package:flutter/material.dart';

import '../models/course_models.dart';

final Course basicCourse = Course(
  id: 'basic',
  code: '01',
  name: 'Basic Computer Course',
  subtitle: const BilingualText(
    hi: 'कंप्यूटर की मजबूत शुरुआत',
    en: 'Strong foundation in computing',
  ),
  levelLabel: const BilingualText(
    hi: 'शुरुआती स्तर • हिंदी + English',
    en: 'Beginner • Hindi + English',
  ),
  duration: const BilingualText(hi: '3 महीने', en: '3 Months'),
  description: const BilingualText(
    hi: 'इस कोर्स में कंप्यूटर की मूल जानकारी, इनपुट-आउटपुट, मेमोरी, Windows, Paint, Notepad, MS Word, इंटरनेट, ईमेल और साइबर सुरक्षा को आसान भाषा में सिखाया गया है।',
    en: 'Covers core computer basics, I/O devices, memory, Windows, Paint, Notepad, MS Word, internet, email, and cyber safety in simple bilingual lessons.',
  ),
  icon: Icons.computer,
  chapters: _basicChapters,
);

const List<Chapter> _basicChapters = [
  Chapter(
    id: 'basic_1',
    courseId: 'basic',
    number: 1,
    title: BilingualText(hi: 'कंप्यूटर का परिचय', en: 'Introduction to Computer'),
    summary: BilingualText(
      hi: 'कंप्यूटर की परिभाषा, इतिहास, पीढ़ियाँ और दैनिक जीवन में उपयोग।',
      en: 'Definition, history, generations, and everyday uses of computers.',
    ),
    durationMinutes: 30,
    shortcuts: ['Ctrl + S : Save / सेव', 'Alt + F4 : Close Window / बंद करें', 'Win + D : Show Desktop / डेस्कटॉप'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'कंप्यूटर क्या है?', en: 'What is a Computer?'),
        content: BilingualText(
          hi: 'कंप्यूटर एक इलेक्ट्रॉनिक मशीन है जो यूज़र से डेटा (Input) लेती है, उसे प्रोसेस करती है और उपयोगी जानकारी (Output) देती है। यह तेज़ गति, उच्च सटीकता और बड़ी स्टोरेज क्षमता के लिए जानी जाती है।',
          en: 'A computer is an electronic device that accepts raw data (input), processes it using instructions, and produces meaningful information (output). It is known for speed, accuracy, diligence, and huge storage.',
        ),
        keyPoints: [
          BilingualText(hi: 'Input → Process → Output चक्र (IPO Cycle)।', en: 'Follows the Input → Process → Output (IPO) cycle.'),
          BilingualText(hi: 'चार्ल्स बैबेज को कंप्यूटर का जनक कहा जाता है।', en: 'Charles Babbage is known as the Father of the Computer.'),
          BilingualText(hi: 'प्रमुख उपयोग: शिक्षा, बैंक, अस्पताल, ऑफिस और इंटरनेट।', en: 'Key uses: education, banking, healthcare, offices, and internet.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'कंप्यूटर की पीढ़ियाँ (Generations)', en: 'Generations of Computers'),
        content: BilingualText(
          hi: 'तकनीकी विकास के आधार पर कंप्यूटर की पाँच पीढ़ियाँ हैं — पहली पीढ़ी से आज के AI-आधारित कंप्यूटर तक हर चरण में आकार छोटा और गति तेज़ हुई है।',
          en: 'Computers evolved across five generations based on core hardware technology, becoming smaller, faster, and more reliable in each era.',
        ),
        keyPoints: [
          BilingualText(hi: '1st Gen: Vacuum Tubes | 2nd Gen: Transistors', en: '1st Gen: Vacuum Tubes | 2nd Gen: Transistors'),
          BilingualText(hi: '3rd Gen: IC (Integrated Circuit) | 4th Gen: Microprocessor', en: '3rd Gen: IC (Integrated Circuit) | 4th Gen: Microprocessor'),
          BilingualText(hi: '5th Gen: Artificial Intelligence (AI) और आधुनिक प्रोसेसर', en: '5th Gen: Artificial Intelligence (AI) and modern processors'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_1_q1',
        courseId: 'basic',
        chapterId: 'basic_1',
        prompt: BilingualText(hi: 'कंप्यूटर का जनक किसे कहा जाता है?', en: 'Who is known as the Father of the Computer?'),
        options: [
          BilingualText(hi: 'एलन ट्यूरिंग', en: 'Alan Turing'),
          BilingualText(hi: 'चार्ल्स बैबेज', en: 'Charles Babbage'),
          BilingualText(hi: 'बिल गेट्स', en: 'Bill Gates'),
          BilingualText(hi: 'स्टीव जॉब्स', en: 'Steve Jobs'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'चार्ल्स बैबेज ने Analytical Engine की परिकल्पना की थी।', en: 'Charles Babbage designed the Analytical Engine, earning him the title.'),
      ),
      ExamQuestion(
        id: 'basic_1_q2',
        courseId: 'basic',
        chapterId: 'basic_1',
        prompt: BilingualText(hi: 'कंप्यूटर की पहली पीढ़ी में किस तकनीक का उपयोग हुआ?', en: 'Which technology was used in first-generation computers?'),
        options: [
          BilingualText(hi: 'माइक्रोप्रोसेसर', en: 'Microprocessor'),
          BilingualText(hi: 'ट्रांजिस्टर', en: 'Transistor'),
          BilingualText(hi: 'वैक्यूम ट्यूब', en: 'Vacuum Tube'),
          BilingualText(hi: 'इंटीग्रेटेड सर्किट', en: 'Integrated Circuit'),
        ],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'पहली पीढ़ी के कंप्यूटर (जैसे ENIAC) वैक्यूम ट्यूब पर आधारित थे।', en: 'First-generation machines like ENIAC used vacuum tubes.'),
      ),
      ExamQuestion(
        id: 'basic_1_q3',
        courseId: 'basic',
        chapterId: 'basic_1',
        prompt: BilingualText(hi: 'IPO का पूरा नाम क्या है?', en: 'What does IPO stand for in computing?'),
        options: [
          BilingualText(hi: 'Input Process Output', en: 'Input Process Output'),
          BilingualText(hi: 'Internal Power Office', en: 'Internal Power Office'),
          BilingualText(hi: 'Internet Program Order', en: 'Internet Program Order'),
          BilingualText(hi: 'Input Print Output', en: 'Input Print Output'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'डेटा इनपुट होता है, CPU उसे प्रोसेस करता है और आउटपुट मिलता है।', en: 'Data is entered (Input), processed by CPU (Process), and shown as Output.'),
      ),
      ExamQuestion(
        id: 'basic_1_q4',
        courseId: 'basic',
        chapterId: 'basic_1',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'CPU का पूरा नाम ______ है। (Central Processing Unit)', en: 'The full form of CPU is ______ (3 words).'),
        acceptedAnswers: ['central processing unit'],
        explanation: BilingualText(hi: 'CPU को कंप्यूटर का मस्तिष्क कहते हैं — Central Processing Unit।', en: 'CPU stands for Central Processing Unit, the brain of the computer.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'कंप्यूटर की दो प्रमुख विशेषताएँ लिखें।', en: 'Write two key characteristics of a computer.'),
        answer: BilingualText(hi: '1. गति (Speed): लाखों गणनाएँ सेकंड में। 2. सटीकता (Accuracy): बिना गलती के सही परिणाम।', en: '1. Speed: performs millions of calculations per second. 2. Accuracy: produces error-free output when given valid input.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'डेटा और इन्फॉर्मेशन में क्या अंतर है?', en: 'What is the difference between data and information?'),
        answer: BilingualText(hi: 'डेटा कच्चे तथ्य होते हैं, जबकि प्रोसेस किया हुआ अर्थपूर्ण डेटा इन्फॉर्मेशन कहलाता है।', en: 'Data consists of raw facts, while processed and meaningful data is information.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'कंप्यूटर की पाँचों पीढ़ियों को उदाहरण सहित समझाएँ।', en: 'Explain all five generations of computers with their core technologies.'),
        outlineAnswer: BilingualText(hi: '1st: Vacuum Tubes (ENIAC) • 2nd: Transistors (IBM 1401) • 3rd: Integrated Circuits (IBM 360) • 4th: Microprocessors (PC/Laptop) • 5th: AI, Parallel Processing और आधुनिक क्लाउड सिस्टम।', en: 'Describe hardware shift, size reduction, heat/power drop, and speed gains across 1st (Vacuum Tubes), 2nd (Transistors), 3rd (ICs), 4th (Microprocessors), and 5th (AI/Quantum-ready) generations.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_2',
    courseId: 'basic',
    number: 2,
    title: BilingualText(hi: 'कंप्यूटर फंडामेंटल्स', en: 'Computer Fundamentals'),
    summary: BilingualText(
      hi: 'हार्डवेयर, सॉफ्टवेयर, सिस्टम सॉफ्टवेयर और एप्लिकेशन सॉफ्टवेयर।',
      en: 'Hardware, software, system software, and application software.',
    ),
    durationMinutes: 35,
    shortcuts: ['Ctrl + Shift + Esc : Task Manager', 'Win + I : Settings / सेटिंग्स', 'Win + E : File Explorer'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'हार्डवेयर और सॉफ्टवेयर', en: 'Hardware vs Software'),
        content: BilingualText(
          hi: 'हार्डवेयर कंप्यूटर के वे भौतिक भाग हैं जिन्हें हम छू सकते हैं (कीबोर्ड, मॉनिटर, CPU)। सॉफ्टवेयर निर्देशों का समूह है जो हार्डवेयर को काम करना सिखाता है।',
          en: 'Hardware refers to physical components you can touch (keyboard, monitor, CPU). Software is a set of programs/instructions that tells hardware what to do.',
        ),
        keyPoints: [
          BilingualText(hi: 'सिस्टम सॉफ्टवेयर: Windows, Linux, Android।', en: 'System Software: Windows, Linux, Android.'),
          BilingualText(hi: 'एप्लिकेशन सॉफ्टवेयर: MS Word, Excel, Chrome, Paint।', en: 'Application Software: MS Word, Excel, Chrome, Paint.'),
          BilingualText(hi: 'यूटिलिटी सॉफ्टवेयर: Antivirus, Disk Cleanup, WinZip।', en: 'Utility Software: Antivirus, Disk Cleanup, WinZip.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'CPU के तीन मुख्य भाग', en: 'Three Main Units of CPU'),
        content: BilingualText(
          hi: 'CPU के अंदर ALU, CU और Registers मिलकर गणनाएँ और नियंत्रण कार्य करते हैं।',
          en: 'Inside the CPU, the ALU, CU, and Registers collaborate to calculate and coordinate every task.',
        ),
        keyPoints: [
          BilingualText(hi: 'ALU (Arithmetic Logic Unit): जोड़, घटाना और तुलना।', en: 'ALU: performs arithmetic and logical comparisons.'),
          BilingualText(hi: 'CU (Control Unit): सभी डिवाइसों का संचालन नियंत्रण।', en: 'CU: directs data flow between memory, ALU, and I/O.'),
          BilingualText(hi: 'Registers: CPU के अंदर सबसे तेज़ अस्थायी मेमोरी।', en: 'Registers: ultra-fast temporary storage inside the CPU.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_2_q1',
        courseId: 'basic',
        chapterId: 'basic_2',
        prompt: BilingualText(hi: 'निम्न में से कौन सा सिस्टम सॉफ्टवेयर है?', en: 'Which of the following is system software?'),
        options: [
          BilingualText(hi: 'MS Paint', en: 'MS Paint'),
          BilingualText(hi: 'Windows 11', en: 'Windows 11'),
          BilingualText(hi: 'MS Word', en: 'MS Word'),
          BilingualText(hi: 'Notepad', en: 'Notepad'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Windows एक ऑपरेटिंग सिस्टम (सिस्टम सॉफ्टवेयर) है।', en: 'Windows is an operating system, which falls under system software.'),
      ),
      ExamQuestion(
        id: 'basic_2_q2',
        courseId: 'basic',
        chapterId: 'basic_2',
        prompt: BilingualText(hi: 'गणितीय और तार्किक गणनाएँ कौन करता है?', en: 'Which unit performs arithmetic and logic operations?'),
        options: [
          BilingualText(hi: 'CU', en: 'CU'),
          BilingualText(hi: 'ALU', en: 'ALU'),
          BilingualText(hi: 'ROM', en: 'ROM'),
          BilingualText(hi: 'UPS', en: 'UPS'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'ALU = Arithmetic Logic Unit।', en: 'ALU stands for Arithmetic Logic Unit.'),
      ),
      ExamQuestion(
        id: 'basic_2_q3',
        courseId: 'basic',
        chapterId: 'basic_2',
        prompt: BilingualText(hi: 'कंप्यूटर के भौतिक हिस्से क्या कहलाते हैं?', en: 'Physical parts of a computer are called:'),
        options: [
          BilingualText(hi: 'Software', en: 'Software'),
          BilingualText(hi: 'Hardware', en: 'Hardware'),
          BilingualText(hi: 'Data', en: 'Data'),
          BilingualText(hi: 'Browser', en: 'Browser'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'जिसे देखा और छुआ जा सके वह हार्डवेयर है।', en: 'Tangible physical components are hardware.'),
      ),
      ExamQuestion(
        id: 'basic_2_q4',
        courseId: 'basic',
        chapterId: 'basic_2',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'कंप्यूटर में डेटा प्रोसेस करने वाले मुख्य भाग को ______ कहते हैं।', en: 'The main processing chip of a computer is called the ______.'),
        acceptedAnswers: ['cpu', 'processor', 'microprocessor'],
        explanation: BilingualText(hi: 'CPU / Processor सभी निर्देश प्रोसेस करता है।', en: 'The CPU / processor executes instructions.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'यूटिलिटी सॉफ्टवेयर के दो उदाहरण दें।', en: 'Give two examples of utility software.'),
        answer: BilingualText(hi: 'Antivirus और Disk Cleanup / Backup टूल।', en: 'Antivirus software and Disk Cleanup / backup tools.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'ALU और CU का पूरा नाम लिखें।', en: 'Write the full forms of ALU and CU.'),
        answer: BilingualText(hi: 'ALU: Arithmetic Logic Unit, CU: Control Unit।', en: 'ALU: Arithmetic Logic Unit, CU: Control Unit.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'हार्डवेयर और सॉफ्टवेयर के बीच संबंध और प्रकार समझाएँ।', en: 'Explain the relationship and types of hardware and software.'),
        outlineAnswer: BilingualText(hi: 'हार्डवेयर बिना सॉफ्टवेयर अधूरा है। System, Application और Utility सॉफ्टवेयर तथा Input/Output/Processing/Storage हार्डवेयर की व्याख्या करें।', en: 'Cover mutual dependency, System vs Application vs Utility software, and the main hardware categories with examples.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_3',
    courseId: 'basic',
    number: 3,
    title: BilingualText(hi: 'इनपुट और आउटपुट डिवाइस', en: 'Input and Output Devices'),
    summary: BilingualText(
      hi: 'कीबोर्ड, माउस, स्कैनर, मॉनिटर, प्रिंटर और स्पीकर का परिचय।',
      en: 'Keyboard, mouse, scanner, monitor, printer, and speakers.',
    ),
    durationMinutes: 30,
    shortcuts: ['Ctrl + P : Print / प्रिंट', 'PrtScn : Screenshot / स्क्रीनशॉट', 'F2 : Rename / नाम बदलें'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'इनपुट डिवाइस (Input Devices)', en: 'Input Devices'),
        content: BilingualText(
          hi: 'जिन उपकरणों की मदद से डेटा या निर्देश कंप्यूटर में भेजे जाते हैं उन्हें इनपुट डिवाइस कहते हैं।',
          en: 'Devices used to enter data, text, sound, or commands into a computer are input devices.',
        ),
        keyPoints: [
          BilingualText(hi: 'Keyboard: टाइपिंग और शॉर्टकट के लिए (आमतौर पर 104 कुंजियाँ)।', en: 'Keyboard: typing and shortcuts (typically 104 keys).'),
          BilingualText(hi: 'Mouse: Pointing, Clicking, Drag & Drop के लिए।', en: 'Mouse: pointing, clicking, scrolling, drag & drop.'),
          BilingualText(hi: 'Scanner, Microphone, Webcam, Barcode Reader।', en: 'Scanner, Microphone, Webcam, Barcode Reader.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'आउटपुट डिवाइस (Output Devices)', en: 'Output Devices'),
        content: BilingualText(
          hi: 'आउटपुट डिवाइस प्रोसेस हुए परिणाम को स्क्रीन (Soft Copy) या कागज़ (Hard Copy) या ध्वनि के रूप में दिखाते हैं।',
          en: 'Output devices present processed results as soft copy (screen), hard copy (paper), or audio.',
        ),
        keyPoints: [
          BilingualText(hi: 'Monitor (LED/LCD): Soft copy आउटपुट।', en: 'Monitor (LED/LCD): Soft copy display output.'),
          BilingualText(hi: 'Printer (Inkjet/Laser/Thermal): Hard copy आउटपुट।', en: 'Printer (Inkjet/Laser/Thermal): Hard copy output.'),
          BilingualText(hi: 'Speaker & Projector: ऑडियो और बड़े पर्दे का आउटपुट।', en: 'Speaker & Projector: audio and large-screen display.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_3_q1',
        courseId: 'basic',
        chapterId: 'basic_3',
        prompt: BilingualText(hi: 'निम्न में से कौन सा इनपुट डिवाइस है?', en: 'Which of the following is an input device?'),
        options: [
          BilingualText(hi: 'प्रिंटर', en: 'Printer'),
          BilingualText(hi: 'स्कैनर', en: 'Scanner'),
          BilingualText(hi: 'मॉनिटर', en: 'Monitor'),
          BilingualText(hi: 'स्पीकर', en: 'Speaker'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'स्कैनर कागज़ के चित्र/दस्तावेज़ को कंप्यूटर के अंदर भेजता है।', en: 'A scanner digitizes physical documents into the computer.'),
      ),
      ExamQuestion(
        id: 'basic_3_q2',
        courseId: 'basic',
        chapterId: 'basic_3',
        prompt: BilingualText(hi: 'हार्ड कॉपी आउटपुट किससे प्राप्त होता है?', en: 'Hard copy output is produced by a:'),
        options: [
          BilingualText(hi: 'मॉनिटर', en: 'Monitor'),
          BilingualText(hi: 'प्रिंटर', en: 'Printer'),
          BilingualText(hi: 'स्पीकर', en: 'Speaker'),
          BilingualText(hi: 'माउस', en: 'Mouse'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'प्रिंटर कागज़ पर स्थायी (Hard copy) प्रिंट निकालता है।', en: 'A printer creates physical hard copies on paper.'),
      ),
      ExamQuestion(
        id: 'basic_3_q3',
        courseId: 'basic',
        chapterId: 'basic_3',
        prompt: BilingualText(hi: 'कौन सा डिवाइस इनपुट और आउटपुट दोनों है?', en: 'Which device works as both input and output?'),
        options: [
          BilingualText(hi: 'कीबोर्ड', en: 'Keyboard'),
          BilingualText(hi: 'टच स्क्रीन', en: 'Touch Screen'),
          BilingualText(hi: 'स्पीकर', en: 'Speaker'),
          BilingualText(hi: 'माइक', en: 'Microphone'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'टच स्क्रीन पर हम देख भी सकते हैं और स्पर्श से इनपुट भी देते हैं।', en: 'A touch screen displays output and receives touch input.'),
      ),
      ExamQuestion(
        id: 'basic_3_q4',
        courseId: 'basic',
        chapterId: 'basic_3',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'प्रिंट करने के लिए शॉर्टकट कुंजी ______ है।', en: 'The shortcut key for Print is Ctrl + ______.'),
        acceptedAnswers: ['p', 'ctrl+p', 'ctrl + p'],
        explanation: BilingualText(hi: 'Ctrl + P से प्रिंट डायलॉग खुलता है।', en: 'Pressing Ctrl + P opens the print dialog.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Soft Copy और Hard Copy में अंतर बताएँ।', en: 'Differentiate between Soft Copy and Hard Copy.'),
        answer: BilingualText(hi: 'स्क्रीन पर दिखने वाला आउटपुट Soft Copy और कागज़ पर प्रिंट आउटपुट Hard Copy है।', en: 'Digital output shown on screen is Soft Copy; printed output on paper is Hard Copy.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Inkjet और Laser प्रिंटर का एक अंतर लिखें।', en: 'State one difference between Inkjet and Laser printers.'),
        answer: BilingualText(hi: 'Inkjet तरल स्याही स्प्रे करता है जबकि Laser टोनर पाउडर से तेज़ प्रिंटिंग करता है।', en: 'Inkjet sprays liquid ink; Laser uses toner powder for faster, high-volume printing.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'प्रमुख इनपुट और आउटपुट डिवाइसों का वर्गीकरण करें।', en: 'Classify major input and output devices with practical uses.'),
        outlineAnswer: BilingualText(hi: 'Pointing, Typing, Scanning, Audio इनपुट तथा Display, Print, Audio आउटपुट डिवाइसों को उदाहरण सहित लिखें।', en: 'Group input devices (typing, pointing, scanning, audio) and output devices (monitors, impact/non-impact printers, audio, plotters).'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_4',
    courseId: 'basic',
    number: 4,
    title: BilingualText(hi: 'मेमोरी और स्टोरेज', en: 'Memory and Storage'),
    summary: BilingualText(
      hi: 'RAM, ROM, Cache, HDD, SSD, पेन ड्राइव और मेमोरी यूनिट्स।',
      en: 'RAM, ROM, Cache, HDD, SSD, flash drives, and storage units.',
    ),
    durationMinutes: 35,
    shortcuts: ['1 Byte = 8 Bits', '1 KB = 1024 Bytes', '1 GB = 1024 MB'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'प्राइमरी मेमोरी (RAM और ROM)', en: 'Primary Memory (RAM & ROM)'),
        content: BilingualText(
          hi: 'RAM अस्थायी (Volatile) मेमोरी है जिसमें चालू प्रोग्राम रहते हैं। ROM स्थायी (Non-volatile) मेमोरी है जो बूटिंग निर्देश रखती है।',
          en: 'RAM is volatile working memory for active apps. ROM is non-volatile memory storing startup firmware (BIOS/UEFI).',
        ),
        keyPoints: [
          BilingualText(hi: 'RAM: बिजली जाते ही डेटा मिट जाता है।', en: 'RAM loses its data when power is turned off.'),
          BilingualText(hi: 'ROM: डेटा स्थायी रहता है।', en: 'ROM retains instructions permanently.'),
          BilingualText(hi: 'Cache: RAM और CPU के बीच अत्यंत तेज़ मेमोरी।', en: 'Cache: ultra-fast bridge between CPU and RAM.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'सेकेंडरी स्टोरेज और यूनिट्स', en: 'Secondary Storage & Units'),
        content: BilingualText(
          hi: 'फ़ाइलें लंबे समय तक सेव रखने के लिए HDD, SSD, पेन ड्राइव और क्लाउड स्टोरेज उपयोग होते हैं।',
          en: 'Long-term storage uses HDD, SSD, USB flash drives, memory cards, and cloud drives.',
        ),
        keyPoints: [
          BilingualText(hi: 'SSD, HDD से कई गुना तेज़ और टिकाऊ होती है।', en: 'SSD is much faster and shock-resistant compared to HDD.'),
          BilingualText(hi: 'क्रम: Bit < Byte < KB < MB < GB < TB < PB।', en: 'Order: Bit < Byte < KB < MB < GB < TB < PB.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_4_q1',
        courseId: 'basic',
        chapterId: 'basic_4',
        prompt: BilingualText(hi: 'कौन सी मेमोरी अस्थायी (Volatile) होती है?', en: 'Which memory is volatile?'),
        options: [
          BilingualText(hi: 'ROM', en: 'ROM'),
          BilingualText(hi: 'RAM', en: 'RAM'),
          BilingualText(hi: 'Hard Disk', en: 'Hard Disk'),
          BilingualText(hi: 'Pen Drive', en: 'Pen Drive'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'बिजली बंद होने पर RAM का डेटा हट जाता है।', en: 'RAM requires continuous power to hold data.'),
      ),
      ExamQuestion(
        id: 'basic_4_q2',
        courseId: 'basic',
        chapterId: 'basic_4',
        prompt: BilingualText(hi: '1 बाइट में कितने बिट होते हैं?', en: 'How many bits make 1 Byte?'),
        options: [
          BilingualText(hi: '4', en: '4'),
          BilingualText(hi: '8', en: '8'),
          BilingualText(hi: '16', en: '16'),
          BilingualText(hi: '1024', en: '1024'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: '8 बिट मिलकर 1 बाइट बनता है।', en: '1 Byte = 8 Bits (4 Bits = 1 Nibble).'),
      ),
      ExamQuestion(
        id: 'basic_4_q3',
        courseId: 'basic',
        chapterId: 'basic_4',
        prompt: BilingualText(hi: 'HDD की तुलना में कौन अधिक तेज़ है?', en: 'Which drive is faster than an HDD?'),
        options: [
          BilingualText(hi: 'Floppy Disk', en: 'Floppy Disk'),
          BilingualText(hi: 'SSD', en: 'SSD'),
          BilingualText(hi: 'CD-ROM', en: 'CD-ROM'),
          BilingualText(hi: 'Magnetic Tape', en: 'Magnetic Tape'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'SSD में कोई घूमने वाला भाग नहीं होता, इसलिए यह बहुत तेज़ होती है।', en: 'SSDs use flash memory with no moving parts, making them much faster.'),
      ),
      ExamQuestion(
        id: 'basic_4_q4',
        courseId: 'basic',
        chapterId: 'basic_4',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: '1 GB में ______ MB होते हैं।', en: '1 GB equals ______ MB.'),
        acceptedAnswers: ['1024'],
        explanation: BilingualText(hi: 'बाइनरी गणना में 1 GB = 1024 MB।', en: 'In binary measurement, 1 GB = 1024 MB.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'ROM का पूरा नाम और कार्य लिखें।', en: 'Write the full form and purpose of ROM.'),
        answer: BilingualText(hi: 'Read Only Memory; कंप्यूटर चालू करने (Booting) के स्थायी निर्देश सुरक्षित रखती है।', en: 'Read Only Memory; stores permanent boot instructions like BIOS.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Cache मेमोरी क्या है?', en: 'What is Cache memory?'),
        answer: BilingualText(hi: 'यह बार-बार उपयोग होने वाले डेटा को तेज़ी से CPU तक पहुँचाती है।', en: 'Small, super-fast memory holding frequently accessed CPU data.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'प्राइमरी और सेकेंडरी मेमोरी में तुलना करते हुए स्टोरेज यूनिट्स लिखें।', en: 'Compare primary and secondary memory and list storage units.'),
        outlineAnswer: BilingualText(hi: 'RAM/ROM/Cache बनाम HDD/SSD/USB/Optical। गति, कीमत, क्षमता और volatility के आधार पर अंतर बताएँ।', en: 'Compare volatility, speed, cost, capacity, and examples; conclude with Bit to Petabyte table.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_5',
    courseId: 'basic',
    number: 5,
    title: BilingualText(hi: 'ऑपरेटिंग सिस्टम', en: 'Operating System'),
    summary: BilingualText(
      hi: 'Windows डेस्कटॉप, टास्कबार, फ़ाइल व फ़ोल्डर मैनेजमेंट।',
      en: 'Windows desktop, taskbar, icons, and file/folder management.',
    ),
    durationMinutes: 35,
    shortcuts: ['Ctrl + C / V : Copy / Paste', 'Ctrl + X : Cut', 'Ctrl + Shift + N : New Folder'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'ऑपरेटिंग सिस्टम का कार्य', en: 'Role of an Operating System'),
        content: BilingualText(
          hi: 'OS यूज़र और हार्डवेयर के बीच पुल (Interface) का काम करता है। यह मेमोरी, फ़ाइल, सुरक्षा और सभी प्रोग्रामों को संभालता है।',
          en: 'An OS acts as a bridge between the user and hardware, managing memory, files, devices, security, and multitasking.',
        ),
        keyPoints: [
          BilingualText(hi: 'GUI (Graphical User Interface): Windows, macOS, Android।', en: 'GUI examples: Windows, macOS, Android.'),
          BilingualText(hi: 'CUI (Character User Interface): MS-DOS, Linux Terminal।', en: 'CUI examples: MS-DOS, Linux Terminal.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'फ़ाइल और फ़ोल्डर प्रबंधन', en: 'File & Folder Management'),
        content: BilingualText(
          hi: 'फ़ोल्डर की मदद से दस्तावेज़, फ़ोटो और वीडियो व्यवस्थित रहते हैं। डिलीट की गई फ़ाइलें पहले Recycle Bin में जाती हैं।',
          en: 'Folders organize documents, photos, and videos neatly. Deleted items normally move to the Recycle Bin before permanent deletion.',
        ),
        keyPoints: [
          BilingualText(hi: 'Shift + Delete: फ़ाइल स्थायी रूप से डिलीट होती है।', en: 'Shift + Delete bypasses the Recycle Bin.'),
          BilingualText(hi: 'एक्सटेंशन: .docx (Word), .xlsx (Excel), .jpg (Image), .pdf।', en: 'Extensions identify file types: .docx, .xlsx, .jpg, .pdf.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_5_q1',
        courseId: 'basic',
        chapterId: 'basic_5',
        prompt: BilingualText(hi: 'डिलीट की गई फ़ाइल अस्थायी रूप से कहाँ जाती है?', en: 'Where do deleted files temporarily go in Windows?'),
        options: [
          BilingualText(hi: 'Downloads', en: 'Downloads'),
          BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
          BilingualText(hi: 'Desktop', en: 'Desktop'),
          BilingualText(hi: 'Control Panel', en: 'Control Panel'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Recycle Bin से फ़ाइल को वापस Restore किया जा सकता है।', en: 'Files can be restored from the Recycle Bin until emptied.'),
      ),
      ExamQuestion(
        id: 'basic_5_q2',
        courseId: 'basic',
        chapterId: 'basic_5',
        prompt: BilingualText(hi: 'नया फ़ोल्डर बनाने की शॉर्टकट कुंजी कौन सी है?', en: 'Which shortcut creates a new folder in Windows?'),
        options: [
          BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
          BilingualText(hi: 'Ctrl + Shift + N', en: 'Ctrl + Shift + N'),
          BilingualText(hi: 'Alt + N', en: 'Alt + N'),
          BilingualText(hi: 'Win + N', en: 'Win + N'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'File Explorer में Ctrl + Shift + N नया फ़ोल्डर बनाता है।', en: 'Ctrl + Shift + N creates a new folder inside File Explorer.'),
      ),
      ExamQuestion(
        id: 'basic_5_q3',
        courseId: 'basic',
        chapterId: 'basic_5',
        prompt: BilingualText(hi: 'GUI का पूरा नाम क्या है?', en: 'What does GUI stand for?'),
        options: [
          BilingualText(hi: 'General User Index', en: 'General User Index'),
          BilingualText(hi: 'Graphical User Interface', en: 'Graphical User Interface'),
          BilingualText(hi: 'Global Utility Icon', en: 'Global Utility Icon'),
          BilingualText(hi: 'Graphic Unit Input', en: 'Graphic Unit Input'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'GUI में आइकन, विंडो और बटन का उपयोग होता है।', en: 'GUI lets users interact via icons, windows, and buttons.'),
      ),
      ExamQuestion(
        id: 'basic_5_q4',
        courseId: 'basic',
        chapterId: 'basic_5',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'फ़ाइल का नाम बदलने के लिए फ़ंक्शन कुंजी ______ दबाई जाती है।', en: 'Press function key ______ to rename a selected file.'),
        acceptedAnswers: ['f2'],
        explanation: BilingualText(hi: 'F2 Windows में Rename शॉर्टकट है।', en: 'F2 triggers Rename in Windows Explorer.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'टास्कबार कहाँ होता है और इसके भाग लिखें।', en: 'Where is the taskbar and what does it contain?'),
        answer: BilingualText(hi: 'स्क्रीन के नीचे; Start button, Search, Pinned Apps और System Tray (Clock/Wi-Fi)।', en: 'Usually at the bottom: Start button, search, pinned apps, and system tray.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Booting किसे कहते हैं?', en: 'What is booting?'),
        answer: BilingualText(hi: 'कंप्यूटर ऑन होने पर OS का मेमोरी में लोड होना Booting कहलाता है।', en: 'Loading the operating system into memory when starting a computer.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'ऑपरेटिंग सिस्टम के प्रमुख कार्यों की व्याख्या करें।', en: 'Explain the major functions of an Operating System.'),
        outlineAnswer: BilingualText(hi: 'Process, Memory, File, Device, Security और User Interface management को उदाहरण सहित लिखें।', en: 'Detail process scheduling, memory allocation, file management, device drivers, security, and UI.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_6',
    courseId: 'basic',
    number: 6,
    title: BilingualText(hi: 'MS Paint', en: 'MS Paint'),
    summary: BilingualText(
      hi: 'ड्राइंग टूल्स, शेप्स, कलर पिकर, क्रॉप और रीसाइज़।',
      en: 'Drawing tools, shapes, color picker, crop, and resize.',
    ),
    durationMinutes: 25,
    shortcuts: ['Ctrl + Z : Undo', 'Ctrl + Y : Redo', 'Ctrl + W : Resize / Skew'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'MS Paint के मुख्य टूल्स', en: 'Core MS Paint Tools'),
        content: BilingualText(
          hi: 'MS Paint आसान चित्रकारी और इमेज एडिटिंग टूल है जो Windows में पहले से मिलता है।',
          en: 'MS Paint is a built-in Windows raster graphics app ideal for simple drawings and basic photo edits.',
        ),
        keyPoints: [
          BilingualText(hi: 'Pencil, Brushes, Fill with Color (Bucket), Eraser।', en: 'Pencil, Brushes, Fill with Color (Bucket), Eraser.'),
          BilingualText(hi: 'Shapes (Circle, Rectangle, Arrow) और Text Tool।', en: 'Shapes (Circle, Rectangle, Arrow) and Text Tool.'),
          BilingualText(hi: 'Crop, Rotate, Resize और PNG/JPEG में सेव करना।', en: 'Crop, Rotate, Resize, and saving as PNG/JPEG.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'पिक्सेल और इमेज फ़ॉर्मेट', en: 'Pixels & Image Formats'),
        content: BilingualText(
          hi: 'PNG उच्च गुणवत्ता और स्पष्ट टेक्स्ट के लिए बेहतर है, जबकि JPEG फ़ोटो को कम साइज़ में सेव करता है।',
          en: 'PNG keeps sharp edges and graphics lossless, while JPEG compresses photographs to smaller sizes.',
        ),
        keyPoints: [
          BilingualText(hi: 'BMP: अनकंप्रेस्ड बड़ी फ़ाइल।', en: 'BMP: uncompressed bitmap image.'),
          BilingualText(hi: 'PNG: लोगो और स्क्रीनशॉट के लिए उत्तम।', en: 'PNG: ideal for logos and screenshots.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_6_q1',
        courseId: 'basic',
        chapterId: 'basic_6',
        prompt: BilingualText(hi: 'आकृति में रंग भरने के लिए कौन सा टूल उपयोग होता है?', en: 'Which tool fills a closed shape with solid color?'),
        options: [
          BilingualText(hi: 'Eraser', en: 'Eraser'),
          BilingualText(hi: 'Fill with Color', en: 'Fill with Color'),
          BilingualText(hi: 'Magnifier', en: 'Magnifier'),
          BilingualText(hi: 'Select', en: 'Select'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'बकेट आइकन वाला Fill with Color टूल बंद हिस्से को रंगता है।', en: 'Fill with Color (bucket) fills enclosed regions.'),
      ),
      ExamQuestion(
        id: 'basic_6_q2',
        courseId: 'basic',
        chapterId: 'basic_6',
        prompt: BilingualText(hi: 'ग़लती वापस लेने के लिए कौन सी शॉर्टकट कुंजी है?', en: 'Which shortcut performs Undo in MS Paint?'),
        options: [
          BilingualText(hi: 'Ctrl + U', en: 'Ctrl + U'),
          BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
          BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
          BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Ctrl + Z अंतिम बदलाव को पूर्ववत करता है।', en: 'Ctrl + Z undoes the most recent action.'),
      ),
      ExamQuestion(
        id: 'basic_6_q3',
        courseId: 'basic',
        chapterId: 'basic_6',
        prompt: BilingualText(hi: 'MS Paint में Resize खोलने की शॉर्टकट कुंजी क्या है?', en: 'Shortcut to open Resize & Skew in MS Paint?'),
        options: [
          BilingualText(hi: 'Ctrl + W', en: 'Ctrl + W'),
          BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
          BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
          BilingualText(hi: 'Ctrl + Q', en: 'Ctrl + Q'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Ctrl + W से प्रतिशत या पिक्सेल में साइज़ बदल सकते हैं।', en: 'Ctrl + W opens Resize and Skew dialog.'),
      ),
      ExamQuestion(
        id: 'basic_6_q4',
        courseId: 'basic',
        chapterId: 'basic_6',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'डिजिटल इमेज के सबसे छोटे बिंदु को ______ कहते हैं।', en: 'The smallest dot of a digital image is called a ______.'),
        acceptedAnswers: ['pixel'],
        explanation: BilingualText(hi: 'चित्र छोटे-छोटे Pixels से मिलकर बनता है।', en: 'Raster images are composed of tiny squares called pixels.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Color Picker टूल का उपयोग क्या है?', en: 'What is the use of Color Picker tool?'),
        answer: BilingualText(hi: 'इमेज के किसी हिस्से से ठीक वही रंग चुनने के लिए।', en: 'To sample an exact color already present in the canvas.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Crop और Resize में अंतर लिखें।', en: 'Differentiate Crop and Resize.'),
        answer: BilingualText(hi: 'Crop किनारे काटता है; Resize पूरी इमेज का आकार बदलता है।', en: 'Crop trims outer edges; Resize scales the entire image.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'MS Paint में पोस्टर बनाने की पूरी प्रक्रिया चरणबद्ध लिखें।', en: 'Write step-by-step instructions to design a simple poster in MS Paint.'),
        outlineAnswer: BilingualText(hi: 'Canvas size सेट करें, Background रंग, Shapes, Text styling, Alignment और PNG/JPEG Export।', en: 'Cover canvas setup, shapes, color harmony, text placement, cropping, and saving format.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_7',
    courseId: 'basic',
    number: 7,
    title: BilingualText(hi: 'Notepad', en: 'Notepad'),
    summary: BilingualText(
      hi: 'प्लेन टेक्स्ट एडिटिंग, Word Wrap, Find/Replace और .txt फ़ाइलें।',
      en: 'Plain text editing, Word Wrap, Find/Replace, and .txt files.',
    ),
    durationMinutes: 25,
    shortcuts: ['Ctrl + F : Find', 'Ctrl + H : Replace', 'F5 : Insert Time/Date'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'Notepad क्यों उपयोगी है?', en: 'Why Use Notepad?'),
        content: BilingualText(
          hi: 'Notepad हल्का और तेज़ टेक्स्ट एडिटर है। यह केवल सादा टेक्स्ट (.txt) बिना भारी फ़ॉर्मेटिंग के सेव करता है — कोडिंग व त्वरित नोट्स के लिए बेहतरीन।',
          en: 'Notepad is a lightweight plain-text editor (.txt). Without heavy formatting, it is great for quick notes, config files, and beginner HTML.',
        ),
        keyPoints: [
          BilingualText(hi: 'Word Wrap: लंबी लाइन को विंडो के भीतर मोड़ देता है।', en: 'Word Wrap keeps long lines visible inside the window.'),
          BilingualText(hi: 'F5 दबाने से वर्तमान समय व तारीख जुड़ जाती है।', en: 'Pressing F5 inserts the current time and date.'),
          BilingualText(hi: '.html के रूप में सेव कर वेब पेज भी बनाया जा सकता है।', en: 'You can save plain HTML pages with the .html extension.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Find, Replace और Encoding', en: 'Find, Replace & Encoding'),
        content: BilingualText(
          hi: 'बड़े नोट में कोई शब्द ढूँढने के लिए Ctrl+F और बदलने के लिए Ctrl+H उपयोग करें। हिंदी लिखने के लिए UTF-8 एन्कोडिंग चुनें।',
          en: 'Use Ctrl+F to find and Ctrl+H to replace text. Choose UTF-8 encoding so Hindi/Unicode characters save safely.',
        ),
        keyPoints: [
          BilingualText(hi: 'UTF-8 सभी भाषाओं (हिंदी सहित) का समर्थन करता है।', en: 'UTF-8 supports Hindi and global Unicode scripts.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_7_q1',
        courseId: 'basic',
        chapterId: 'basic_7',
        prompt: BilingualText(hi: 'Notepad फ़ाइल का डिफ़ॉल्ट एक्सटेंशन क्या है?', en: 'Default extension of a Notepad file is:'),
        options: [
          BilingualText(hi: '.docx', en: '.docx'),
          BilingualText(hi: '.txt', en: '.txt'),
          BilingualText(hi: '.pdf', en: '.pdf'),
          BilingualText(hi: '.rtf', en: '.rtf'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Notepad टेक्स्ट फ़ाइलों को .txt में सेव करता है।', en: 'Notepad saves plain text files with .txt.'),
      ),
      ExamQuestion(
        id: 'basic_7_q2',
        courseId: 'basic',
        chapterId: 'basic_7',
        prompt: BilingualText(hi: 'Notepad में तारीख और समय डालने की कुंजी है:', en: 'Which key inserts current Time/Date in Notepad?'),
        options: [
          BilingualText(hi: 'F2', en: 'F2'),
          BilingualText(hi: 'F5', en: 'F5'),
          BilingualText(hi: 'F7', en: 'F7'),
          BilingualText(hi: 'F12', en: 'F12'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'F5 वर्तमान Time और Date जोड़ता है।', en: 'F5 inserts the system timestamp in Notepad.'),
      ),
      ExamQuestion(
        id: 'basic_7_q3',
        courseId: 'basic',
        chapterId: 'basic_7',
        prompt: BilingualText(hi: 'शब्द बदलने (Replace) की शॉर्टकट कुंजी क्या है?', en: 'Shortcut key for Replace in Notepad?'),
        options: [
          BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
          BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'),
          BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'),
          BilingualText(hi: 'Ctrl + K', en: 'Ctrl + K'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Ctrl + H Find & Replace बॉक्स खोलता है।', en: 'Ctrl + H opens Find and Replace.'),
      ),
      ExamQuestion(
        id: 'basic_7_q4',
        courseId: 'basic',
        chapterId: 'basic_7',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'हिंदी व यूनिकोड टेक्स्ट के लिए ______ एन्कोडिंग सुरक्षित है।', en: '______ encoding safely saves Hindi and Unicode text.'),
        acceptedAnswers: ['utf-8', 'utf8'],
        explanation: BilingualText(hi: 'UTF-8 मानक बहुभाषी एन्कोडिंग है।', en: 'UTF-8 is the universal Unicode text encoding.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Notepad और WordPad में एक अंतर बताएँ।', en: 'Give one difference between Notepad and WordPad.'),
        answer: BilingualText(hi: 'Notepad में चित्र/बोल्ड कलर फ़ॉर्मेटिंग नहीं होती, WordPad में होती है।', en: 'Notepad is plain text only; WordPad supports rich formatting and images.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Word Wrap चालू करने से क्या होता है?', en: 'What does enabling Word Wrap do?'),
        answer: BilingualText(hi: 'लंबी पंक्तियाँ हॉरिजॉन्टल स्क्रॉल के बिना अगली लाइन में दिखती हैं।', en: 'Long lines automatically wrap to the next visible line.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'Notepad से सरल HTML पेज बनाकर ब्राउज़र में चलाने की विधि लिखें।', en: 'Describe how to create and run a simple HTML page using Notepad.'),
        outlineAnswer: BilingualText(hi: '<!DOCTYPE html> कोड टाइप करें → Save As "index.html" → Save as type: All Files → UTF-8 → ब्राउज़र में खोलें।', en: 'Write basic HTML tags, save as index.html using All Files and UTF-8, and double-click to preview in a browser.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_8',
    courseId: 'basic',
    number: 8,
    title: BilingualText(hi: 'MS Word', en: 'MS Word'),
    summary: BilingualText(
      hi: 'डॉक्यूमेंट बनाना, फ़ॉर्मेटिंग, टेबल, हेडर-फुटर और प्रिंटिंग।',
      en: 'Creating documents, formatting, tables, headers/footers, and printing.',
    ),
    durationMinutes: 45,
    shortcuts: ['Ctrl + B / I / U : Bold / Italic / Underline', 'Ctrl + E : Center Align', 'Ctrl + J : Justify'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'डॉक्यूमेंट फ़ॉर्मेटिंग', en: 'Document Formatting'),
        content: BilingualText(
          hi: 'MS Word पत्र, बायोडाटा, आवेदन, रिपोर्ट और नोट्स बनाने का लोकप्रिय वर्ड प्रोसेसर है।',
          en: 'MS Word is the standard word processor for letters, resumes, applications, reports, and printable notes.',
        ),
        keyPoints: [
          BilingualText(hi: 'Alignment: Left (Ctrl+L), Center (Ctrl+E), Right (Ctrl+R), Justify (Ctrl+J)।', en: 'Alignment: Left (Ctrl+L), Center (Ctrl+E), Right (Ctrl+R), Justify (Ctrl+J).'),
          BilingualText(hi: 'Bullets & Numbering सूची को साफ़ बनाती हैं।', en: 'Bullets and Numbering improve readability.'),
          BilingualText(hi: 'Page Layout: Margins, Orientation (Portrait/Landscape), Size (A4)।', en: 'Page Layout controls margins, orientation, and paper size (A4).'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'Insert और Review टूल्स', en: 'Insert & Review Tools'),
        content: BilingualText(
          hi: 'Insert टैब से टेबल, चित्र, शेप, पेज नंबर और हेडर-फुटर जोड़ें। F7 से स्पेलिंग व ग्रामर जांचें।',
          en: 'Use Insert for tables, pictures, shapes, headers, footers, and page numbers. Press F7 for Spelling & Grammar check.',
        ),
        keyPoints: [
          BilingualText(hi: 'Save As PDF: फाइल को किसी भी डिवाइस पर समान रूप में खोलने के लिए।', en: 'Export to PDF to preserve exact formatting across devices.'),
          BilingualText(hi: 'डिफ़ॉल्ट फ़ाइल एक्सटेंशन: .docx।', en: 'Default file extension: .docx.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_8_q1',
        courseId: 'basic',
        chapterId: 'basic_8',
        prompt: BilingualText(hi: 'MS Word दस्तावेज़ का डिफ़ॉल्ट एक्सटेंशन है:', en: 'Default extension of a modern MS Word file is:'),
        options: [
          BilingualText(hi: '.xlsx', en: '.xlsx'),
          BilingualText(hi: '.pptx', en: '.pptx'),
          BilingualText(hi: '.docx', en: '.docx'),
          BilingualText(hi: '.txt', en: '.txt'),
        ],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'MS Word 2007 और उसके बाद .docx डिफ़ॉल्ट है।', en: 'Word 2007+ saves documents as .docx.'),
      ),
      ExamQuestion(
        id: 'basic_8_q2',
        courseId: 'basic',
        chapterId: 'basic_8',
        prompt: BilingualText(hi: 'टेक्स्ट को दोनों ओर से बराबर करने (Justify) की शॉर्टकट कुंजी:', en: 'Shortcut key to Justify a paragraph in MS Word?'),
        options: [
          BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
          BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
          BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
          BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Ctrl + J दोनों मार्जिन पर टेक्स्ट बराबर करता है।', en: 'Ctrl + J aligns text flush to both margins.'),
      ),
      ExamQuestion(
        id: 'basic_8_q3',
        courseId: 'basic',
        chapterId: 'basic_8',
        prompt: BilingualText(hi: 'Spelling & Grammar जांचने के लिए कौन सी कुंजी दबाते हैं?', en: 'Which function key runs Spelling & Grammar check?'),
        options: [
          BilingualText(hi: 'F1', en: 'F1'),
          BilingualText(hi: 'F5', en: 'F5'),
          BilingualText(hi: 'F7', en: 'F7'),
          BilingualText(hi: 'F12', en: 'F12'),
        ],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'F7 स्पेलिंग और ग्रामर डायलॉग खोलता है।', en: 'F7 launches Spelling & Grammar check.'),
      ),
      ExamQuestion(
        id: 'basic_8_q4',
        courseId: 'basic',
        chapterId: 'basic_8',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'Save As डायलॉग खोलने की फ़ंक्शन कुंजी ______ है।', en: 'Press ______ to open the Save As dialog in MS Word.'),
        acceptedAnswers: ['f12'],
        explanation: BilingualText(hi: 'F12 सीधे Save As खोलता है।', en: 'F12 directly triggers Save As.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Header और Footer का उपयोग बताएँ।', en: 'Explain Header and Footer.'),
        answer: BilingualText(hi: 'हर पेज के ऊपर (Header) और नीचे (Footer) शीर्षक, तारीख या पेज नंबर दिखाने के लिए।', en: 'Repeated top/bottom page areas for titles, dates, and page numbers.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Portrait और Landscape Orientation में क्या अंतर है?', en: 'Difference between Portrait and Landscape orientation?'),
        answer: BilingualText(hi: 'Portrait लंबा (ऊँचा) पेज है; Landscape चौड़ा पेज है।', en: 'Portrait is vertical/tall; Landscape is horizontal/wide.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'MS Word में प्रोफ़ेशनल बायोडाटा (Resume) बनाने के चरण लिखें।', en: 'Explain steps to create a clean professional Resume in MS Word.'),
        outlineAnswer: BilingualText(hi: 'A4 पेज, Margins, Header (नाम/संपर्क), Objective, Education टेबल, Skills बुलेट, Font Consistency और PDF Export।', en: 'Detail page layout, typography hierarchy, tables for academics, bullet lists, proofreading (F7), and exporting to PDF.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_9',
    courseId: 'basic',
    number: 9,
    title: BilingualText(hi: 'इंटरनेट और ईमेल', en: 'Internet and Email'),
    summary: BilingualText(
      hi: 'ब्राउज़र, सर्च इंजन, URL, ईमेल भेजना, CC/BCC और अटैचमेंट।',
      en: 'Browsers, search engines, URLs, email composition, CC/BCC, and attachments.',
    ),
    durationMinutes: 35,
    shortcuts: ['Ctrl + T : New Tab', 'Ctrl + L : Address Bar', 'Ctrl + Shift + T : Reopen Closed Tab'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'इंटरनेट और वेब ब्राउज़र', en: 'Internet & Web Browsers'),
        content: BilingualText(
          hi: 'इंटरनेट दुनिया भर के कंप्यूटरों का नेटवर्क है। वेब पेज देखने के लिए ब्राउज़र (Chrome, Edge, Firefox) और जानकारी खोजने के लिए सर्च इंजन (Google) उपयोग होते हैं।',
          en: 'The internet connects computers globally. Browsers (Chrome, Edge, Firefox) open websites, while search engines (Google, Bing) help find information.',
        ),
        keyPoints: [
          BilingualText(hi: 'URL: वेबसाइट का पता (जैसे https://example.com)।', en: 'URL: Uniform Resource Locator (web address).'),
          BilingualText(hi: 'HTTPS (ताला आइकन) सुरक्षित एन्क्रिप्टेड कनेक्शन दर्शाता है।', en: 'HTTPS indicates an encrypted, secure connection.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'ईमेल शिष्टाचार (Email Basics)', en: 'Email Basics (To, CC, BCC)'),
        content: BilingualText(
          hi: 'ईमेल से दुनिया में कहीं भी तुरंत संदेश और फ़ाइलें भेजी जा सकती हैं।',
          en: 'Email sends messages and attachments instantly anywhere in the world.',
        ),
        keyPoints: [
          BilingualText(hi: 'To: मुख्य प्राप्तकर्ता | CC: कॉपी (सबको दिखता है)।', en: 'To: primary recipient | CC: visible Carbon Copy.'),
          BilingualText(hi: 'BCC: Blind Carbon Copy — अन्य लोगों को पता नहीं दिखता।', en: 'BCC: Blind Carbon Copy — hides recipient email addresses.'),
          BilingualText(hi: 'Spam फ़ोल्डर में अवांछित/संदिग्ध मेल रहते हैं।', en: 'Spam folder collects unwanted or suspicious emails.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_9_q1',
        courseId: 'basic',
        chapterId: 'basic_9',
        prompt: BilingualText(hi: 'निम्न में से कौन सा वेब ब्राउज़र है?', en: 'Which of the following is a web browser?'),
        options: [
          BilingualText(hi: 'MS Excel', en: 'MS Excel'),
          BilingualText(hi: 'Google Chrome', en: 'Google Chrome'),
          BilingualText(hi: 'Photoshop', en: 'Photoshop'),
          BilingualText(hi: 'Tally', en: 'Tally'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Google Chrome एक लोकप्रिय वेब ब्राउज़र है।', en: 'Google Chrome renders websites on the web.'),
      ),
      ExamQuestion(
        id: 'basic_9_q2',
        courseId: 'basic',
        chapterId: 'basic_9',
        prompt: BilingualText(hi: 'किस विकल्प में अन्य प्राप्तकर्ता एक-दूसरे का ईमेल पता नहीं देख सकते?', en: 'Which email field hides recipients from each other?'),
        options: [
          BilingualText(hi: 'To', en: 'To'),
          BilingualText(hi: 'CC', en: 'CC'),
          BilingualText(hi: 'BCC', en: 'BCC'),
          BilingualText(hi: 'Subject', en: 'Subject'),
        ],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'BCC (Blind Carbon Copy) गोपनीयता बनाए रखता है।', en: 'BCC hides recipient addresses for privacy.'),
      ),
      ExamQuestion(
        id: 'basic_9_q3',
        courseId: 'basic',
        chapterId: 'basic_9',
        prompt: BilingualText(hi: 'WWW का पूरा नाम क्या है?', en: 'What does WWW stand for?'),
        options: [
          BilingualText(hi: 'World Wide Web', en: 'World Wide Web'),
          BilingualText(hi: 'Wide World Window', en: 'Wide World Window'),
          BilingualText(hi: 'Web Work Wire', en: 'Web Work Wire'),
          BilingualText(hi: 'World Web Width', en: 'World Web Width'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'टिम बर्नर्स-ली ने World Wide Web (WWW) का आविष्कार किया।', en: 'Tim Berners-Lee invented the World Wide Web.'),
      ),
      ExamQuestion(
        id: 'basic_9_q4',
        courseId: 'basic',
        chapterId: 'basic_9',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'सुरक्षित वेबसाइट का पता ______:// से शुरू होता है।', en: 'A secure encrypted website URL begins with ______://.'),
        acceptedAnswers: ['https'],
        explanation: BilingualText(hi: 'HTTPS (HyperText Transfer Protocol Secure) डेटा एन्क्रिप्ट करता है।', en: 'HTTPS encrypts browser-to-server traffic.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Download और Upload में अंतर बताएँ।', en: 'Difference between Download and Upload?'),
        answer: BilingualText(hi: 'इंटरनेट से अपने डिवाइस पर लाना Download है; अपने डिवाइस से इंटरनेट पर भेजना Upload है।', en: 'Download pulls files from internet to device; Upload sends files to the internet.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'ईमेल Attachment क्या होता है?', en: 'What is an email attachment?'),
        answer: BilingualText(hi: 'ईमेल संदेश के साथ भेजी जाने वाली फ़ाइल (PDF, फोटो, डॉक्यूमेंट)।', en: 'Any file (PDF, image, document) sent along with an email message.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'ईमेल अकाउंट बनाने से लेकर अटैचमेंट सहित प्रोफ़ेशनल ईमेल भेजने की प्रक्रिया लिखें।', en: 'Explain how to compose and send a professional email with attachments.'),
        outlineAnswer: BilingualText(hi: 'To/CC/BCC, स्पष्ट Subject, अभिवादन, संक्षिप्त मुख्य संदेश, Attachment जाँच, Sign-off और Proofreading।', en: 'Explain recipients, clear subject line, greeting, concise body, verifying attachments, and polite closing.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_10',
    courseId: 'basic',
    number: 10,
    title: BilingualText(hi: 'कंप्यूटर सुरक्षा', en: 'Computer Security'),
    summary: BilingualText(
      hi: 'वायरस, मालवेयर, फ़िशिंग, मज़बूत पासवर्ड और ऑनलाइन सुरक्षा।',
      en: 'Viruses, malware, phishing, strong passwords, and cyber safety.',
    ),
    durationMinutes: 30,
    shortcuts: ['Win + L : Lock PC / लॉक करें', '2FA : Two-Factor Auth', '3-2-1 Backup Rule'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'प्रमुख साइबर ख़तरे', en: 'Common Cyber Threats'),
        content: BilingualText(
          hi: 'कंप्यूटर और व्यक्तिगत डेटा की रक्षा के लिए सामान्य खतरों को पहचानना जरूरी है।',
          en: 'Recognizing everyday threats helps protect your computer, money, and personal identity.',
        ),
        keyPoints: [
          BilingualText(hi: 'Virus/Malware: सिस्टम को नुकसान पहुँचाने वाले प्रोग्राम।', en: 'Virus/Malware: malicious programs that harm files or privacy.'),
          BilingualText(hi: 'Phishing: नक़ली कॉल/लिंक/OTP द्वारा ठगी।', en: 'Phishing: fake links or messages designed to steal passwords/OTPs.'),
          BilingualText(hi: 'Ransomware: फ़ाइलों को लॉक करके फिरौती माँगना।', en: 'Ransomware: locks files and demands payment.'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'सुरक्षा के सुनहरे नियम', en: 'Golden Safety Rules'),
        content: BilingualText(
          hi: 'किसी को भी अपना OTP, PIN या पासवर्ड न बताएँ और एंटीवायरस व Windows हमेशा अपडेट रखें।',
          en: 'Never share OTPs, PINs, or passwords. Keep your OS and antivirus updated regularly.',
        ),
        keyPoints: [
          BilingualText(hi: 'मज़बूत पासवर्ड: 12+ अक्षर (A-Z, a-z, 0-9, @#\$%)।', en: 'Strong password: 12+ chars mixing upper, lower, digits, symbols.'),
          BilingualText(hi: 'Two-Factor Authentication (2FA) चालू रखें।', en: 'Always enable Two-Factor Authentication (2FA).'),
          BilingualText(hi: 'अज्ञात पेन ड्राइव स्कैन करके ही खोलें।', en: 'Scan unknown USB drives before opening files.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_10_q1',
        courseId: 'basic',
        chapterId: 'basic_10',
        prompt: BilingualText(hi: 'नक़ली ईमेल या लिंक से पासवर्ड चुराने की तकनीक कहलाती है:', en: 'Stealing passwords through fake links or emails is called:'),
        options: [
          BilingualText(hi: 'Printing', en: 'Printing'),
          BilingualText(hi: 'Phishing', en: 'Phishing'),
          BilingualText(hi: 'Formatting', en: 'Formatting'),
          BilingualText(hi: 'Booting', en: 'Booting'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Phishing में हमलावर विश्वसनीय बैंक या ऐप का नक़ली रूप बनाता है।', en: 'Phishing tricks users using spoofed trustworthy brands.'),
      ),
      ExamQuestion(
        id: 'basic_10_q2',
        courseId: 'basic',
        chapterId: 'basic_10',
        prompt: BilingualText(hi: 'कंप्यूटर को वायरस से बचाने के लिए क्या उपयोग करते हैं?', en: 'Which software protects a computer from viruses?'),
        options: [
          BilingualText(hi: 'MS Paint', en: 'MS Paint'),
          BilingualText(hi: 'Antivirus', en: 'Antivirus'),
          BilingualText(hi: 'Notepad', en: 'Notepad'),
          BilingualText(hi: 'Calculator', en: 'Calculator'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'Antivirus (जैसे Windows Defender) मालवेयर पकड़ता और हटाता है।', en: 'Antivirus detects, quarantines, and removes malware.'),
      ),
      ExamQuestion(
        id: 'basic_10_q3',
        courseId: 'basic',
        chapterId: 'basic_10',
        prompt: BilingualText(hi: 'सबसे सुरक्षित पासवर्ड कौन सा है?', en: 'Which password is the strongest?'),
        options: [
          BilingualText(hi: '12345678', en: '12345678'),
          BilingualText(hi: 'password', en: 'password'),
          BilingualText(hi: 'R@jesh_2026!kP', en: 'R@jesh_2026!kP'),
          BilingualText(hi: 'abcdef', en: 'abcdef'),
        ],
        correctOptionIndex: 2,
        explanation: BilingualText(hi: 'अक्षर, संख्या और विशेष चिह्नों का मिश्रण सबसे मजबूत होता है।', en: 'Long mixed-character passwords resist guessing attacks.'),
      ),
      ExamQuestion(
        id: 'basic_10_q4',
        courseId: 'basic',
        chapterId: 'basic_10',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: 'OTP का पूरा नाम One Time ______ है।', en: 'OTP stands for One Time ______.'),
        acceptedAnswers: ['password'],
        explanation: BilingualText(hi: 'One Time Password कभी किसी के साथ साझा न करें।', en: 'Never share your One Time Password with anyone.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: '2FA (Two-Factor Authentication) क्या है?', en: 'What is Two-Factor Authentication (2FA)?'),
        answer: BilingualText(hi: 'पासवर्ड के अलावा दूसरी पुष्टि (जैसे OTP/Authenticator ऐप) की सुरक्षा परत।', en: 'An extra security layer requiring a second proof beyond a password.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'बैकअप लेना क्यों ज़रूरी है?', en: 'Why is regular backup important?'),
        answer: BilingualText(hi: 'हार्ड ड्राइव खराब होने या वायरस अटैक में डेटा वापस पाने के लिए।', en: 'To recover important files after hardware failure or ransomware.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'घर और ऑफिस कंप्यूटर को सुरक्षित रखने के 6 उपाय लिखें।', en: 'List and explain 6 practical measures to keep a PC cyber-safe.'),
        outlineAnswer: BilingualText(hi: 'Antivirus/Updates, Strong Passwords, 2FA, Phishing जागरूकता, नियमित Backup और सुरक्षित Wi-Fi।', en: 'Cover updates, antivirus, passwords/2FA, avoiding phishing links, safe USB habits, and routine backups.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_11',
    courseId: 'basic',
    number: 11,
    title: BilingualText(hi: 'रिवीज़न और शॉर्टकट्स', en: 'Revision & Shortcuts'),
    summary: BilingualText(
      hi: 'पूरे Basic Computer सिलेबस का त्वरित दोहराव और ज़रूरी कीबोर्ड शॉर्टकट्स।',
      en: 'Quick revision of the entire Basic Computer syllabus and essential shortcuts.',
    ),
    durationMinutes: 30,
    shortcuts: ['Ctrl + A : Select All', 'Ctrl + S : Save', 'Alt + Tab : Switch Apps', 'Win + L : Lock'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'टॉप 10 परीक्षा मुख्य बिंदु', en: 'Top 10 Exam Highlights'),
        content: BilingualText(
          hi: 'फाइनल परीक्षा से पहले इन प्रमुख तथ्यों और शॉर्टकट्स को अवश्य याद रखें।',
          en: 'Memorize these high-frequency exam facts and universal Windows shortcuts before the final exam.',
        ),
        keyPoints: [
          BilingualText(hi: 'IPO Cycle: Input → Process → Output।', en: 'IPO Cycle: Input → Process → Output.'),
          BilingualText(hi: 'RAM अस्थायी (Volatile), ROM स्थायी (Non-volatile)।', en: 'RAM is volatile; ROM is non-volatile.'),
          BilingualText(hi: 'फ़ाइल एक्सटेंशन: .txt, .docx, .xlsx, .pptx, .pdf।', en: 'File extensions: .txt, .docx, .xlsx, .pptx, .pdf.'),
          BilingualText(hi: 'F2 (Rename), F5 (Refresh/Date), F7 (Spelling), F12 (Save As)।', en: 'F2 (Rename), F5 (Refresh/Date), F7 (Spelling), F12 (Save As).'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'परीक्षा की स्मार्ट रणनीति', en: 'Smart Exam Strategy'),
        content: BilingualText(
          hi: 'पहले आसान प्रश्न हल करें, समय का ध्यान रखें और Submit से पहले चिह्नित प्रश्नों की जाँच करें।',
          en: 'Answer easy questions first, watch the timer, and revisit flagged questions before submitting.',
        ),
        keyPoints: [
          BilingualText(hi: 'लक्ष्य: प्रत्येक अध्याय के टेस्ट में कम से कम 80% अंक।', en: 'Target at least 80% in every chapter quiz.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_11_q1',
        courseId: 'basic',
        chapterId: 'basic_11',
        prompt: BilingualText(hi: 'सभी आइटम एक साथ चुनने (Select All) की शॉर्टकट कुंजी:', en: 'Shortcut key for Select All?'),
        options: [
          BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
          BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
          BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
          BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Ctrl + A से सभी टेक्स्ट या फ़ाइलें चुन ली जाती हैं।', en: 'Ctrl + A selects all content in the active area.'),
      ),
      ExamQuestion(
        id: 'basic_11_q2',
        courseId: 'basic',
        chapterId: 'basic_11',
        prompt: BilingualText(hi: 'चल रहे दो प्रोग्रामों के बीच स्विच करने की कुंजी:', en: 'Shortcut to switch between open applications?'),
        options: [
          BilingualText(hi: 'Alt + Tab', en: 'Alt + Tab'),
          BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'),
          BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
          BilingualText(hi: 'Shift + Del', en: 'Shift + Del'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Alt + Tab से खुली हुई विंडो बदल सकते हैं।', en: 'Alt + Tab cycles through running apps.'),
      ),
      ExamQuestion(
        id: 'basic_11_q3',
        courseId: 'basic',
        chapterId: 'basic_11',
        prompt: BilingualText(hi: 'कौन सा एक्सटेंशन पोर्टेबल डॉक्यूमेंट का है?', en: 'Which extension represents a Portable Document Format file?'),
        options: [
          BilingualText(hi: '.pdf', en: '.pdf'),
          BilingualText(hi: '.mp3', en: '.mp3'),
          BilingualText(hi: '.png', en: '.png'),
          BilingualText(hi: '.zip', en: '.zip'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'PDF = Portable Document Format।', en: 'PDF stands for Portable Document Format.'),
      ),
      ExamQuestion(
        id: 'basic_11_q4',
        courseId: 'basic',
        chapterId: 'basic_11',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: '1 Kilobyte में ______ Bytes होते हैं।', en: '1 Kilobyte equals ______ Bytes.'),
        acceptedAnswers: ['1024'],
        explanation: BilingualText(hi: '1 KB = 1024 Bytes।', en: '1 KB = 1024 Bytes.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'Copy और Cut में अंतर स्पष्ट करें।', en: 'Clarify Copy vs Cut.'),
        answer: BilingualText(hi: 'Copy मूल स्थान पर रखता है और नक़ल बनाता है; Cut मूल स्थान से हटाकर दूसरी जगह ले जाता है।', en: 'Copy duplicates while keeping the original; Cut moves the item.'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'Wi-Fi और LAN क्या हैं?', en: 'What are Wi-Fi and LAN?'),
        answer: BilingualText(hi: 'LAN तार से जुड़ा स्थानीय नेटवर्क है; Wi-Fi बिना तार (Wireless) नेटवर्क है।', en: 'LAN is a wired local network; Wi-Fi is a wireless local network.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'बेसिक कंप्यूटर के 10 सबसे महत्वपूर्ण शॉर्टकट्स और उनके उपयोग की सूची बनाएँ।', en: 'List 10 essential keyboard shortcuts with their functions.'),
        outlineAnswer: BilingualText(hi: 'Ctrl+C/V/X/Z/Y/S/P/A/F और Alt+Tab/F4/Win+L का उपयोग उदाहरण सहित।', en: 'Include editing, saving, printing, navigation, renaming, and locking shortcuts.'),
      ),
    ],
  ),
  Chapter(
    id: 'basic_12',
    courseId: 'basic',
    number: 12,
    title: BilingualText(hi: 'फाइनल परीक्षा तैयारी', en: 'Final Examination'),
    summary: BilingualText(
      hi: 'मॉडल प्रश्न-पत्र, ग्रेड नियम और फाइनल सर्टिफिकेशन अभ्यास।',
      en: 'Mock exam guide, grading rubric, and final certification practice.',
    ),
    durationMinutes: 40,
    shortcuts: ['Pass Marks: 40%', 'Grade A: 80%+', 'Grade A+: 90%+'],
    notes: [
      NoteSection(
        heading: BilingualText(hi: 'परीक्षा पैटर्न और ग्रेड सिस्टम', en: 'Exam Pattern & Grading Rubric'),
        content: BilingualText(
          hi: 'ऑफलाइन एग्जाम इंजन में MCQ और Fill-in-the-blank दोनों प्रकार के प्रश्न शामिल हैं। पास होने के लिए न्यूनतम 40% अंक आवश्यक हैं।',
          en: 'The offline exam engine mixes MCQs and fill-in-the-blank items. Scoring 40% or above is required to pass.',
        ),
        keyPoints: [
          BilingualText(hi: '90–100% : A+ | 80–89% : A | 70–79% : B+', en: '90–100%: A+ | 80–89%: A | 70–79%: B+'),
          BilingualText(hi: '60–69% : B | 50–59% : C | 40–49% : D | <40% : F', en: '60–69%: B | 50–59%: C | 40–49%: D | <40%: F'),
        ],
      ),
      NoteSection(
        heading: BilingualText(hi: 'प्रैक्टिकल चेकलिस्ट', en: 'Practical Checklist'),
        content: BilingualText(
          hi: 'फाइनल पास होने से पहले ये 4 बुनियादी कार्य खुद करके देखें:',
          en: 'Confirm you can complete these 4 foundational tasks independently:',
        ),
        keyPoints: [
          BilingualText(hi: '1. डेस्कटॉप पर फ़ोल्डर बनाएँ और नाम बदलें।', en: '1. Create and rename nested folders.'),
          BilingualText(hi: '2. MS Word में एक आवेदन पत्र लिखकर PDF सेव करें।', en: '2. Type and export an application letter to PDF in MS Word.'),
          BilingualText(hi: '3. MS Paint में पोस्टर बनाकर PNG में सेव करें।', en: '3. Design and save a PNG graphic in MS Paint.'),
          BilingualText(hi: '4. सुरक्षित पासवर्ड और 2FA के साथ ईमेल भेजने की समझ।', en: '4. Draft a proper email and follow strong password/2FA habits.'),
        ],
      ),
    ],
    questions: [
      ExamQuestion(
        id: 'basic_12_q1',
        courseId: 'basic',
        chapterId: 'basic_12',
        prompt: BilingualText(hi: 'कंप्यूटर को तुरंत लॉक करने की शॉर्टकट कुंजी क्या है?', en: 'Shortcut key to lock a Windows computer instantly?'),
        options: [
          BilingualText(hi: 'Win + L', en: 'Win + L'),
          BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
          BilingualText(hi: 'Alt + L', en: 'Alt + L'),
          BilingualText(hi: 'Win + K', en: 'Win + K'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Win + L तुरंत स्क्रीन लॉक करके सुरक्षा देता है।', en: 'Win + L secures the session immediately.'),
      ),
      ExamQuestion(
        id: 'basic_12_q2',
        courseId: 'basic',
        chapterId: 'basic_12',
        prompt: BilingualText(hi: 'BIOS किस मेमोरी में सुरक्षित रहता है?', en: 'In which memory is BIOS firmware stored?'),
        options: [
          BilingualText(hi: 'RAM', en: 'RAM'),
          BilingualText(hi: 'ROM', en: 'ROM'),
          BilingualText(hi: 'Cache', en: 'Cache'),
          BilingualText(hi: 'Register', en: 'Register'),
        ],
        correctOptionIndex: 1,
        explanation: BilingualText(hi: 'BIOS स्थायी रूप से ROM / Flash chip में सेव होता है।', en: 'BIOS resides in non-volatile ROM/flash memory.'),
      ),
      ExamQuestion(
        id: 'basic_12_q3',
        courseId: 'basic',
        chapterId: 'basic_12',
        prompt: BilingualText(hi: 'किसी प्रोग्राम को बंद करने की शॉर्टकट कुंजी:', en: 'Shortcut key to close the active window?'),
        options: [
          BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
          BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
          BilingualText(hi: 'F2', en: 'F2'),
          BilingualText(hi: 'Win + E', en: 'Win + E'),
        ],
        correctOptionIndex: 0,
        explanation: BilingualText(hi: 'Alt + F4 सक्रिय विंडो को बंद करता है।', en: 'Alt + F4 closes the active application window.'),
      ),
      ExamQuestion(
        id: 'basic_12_q4',
        courseId: 'basic',
        chapterId: 'basic_12',
        type: QuestionType.fillBlank,
        prompt: BilingualText(hi: '1 TB में ______ GB होते हैं।', en: '1 TB equals ______ GB.'),
        acceptedAnswers: ['1024'],
        explanation: BilingualText(hi: '1 TB (Terabyte) = 1024 GB।', en: '1 TB equals 1024 GB.'),
      ),
    ],
    shortQuestions: [
      ShortQuestion(
        question: BilingualText(hi: 'मॉनिटर की स्पष्टता किस यूनिट से मापते हैं?', en: 'How is monitor sharpness measured?'),
        answer: BilingualText(hi: 'Resolution (जैसे 1920×1080 Pixels / Full HD)।', en: 'By Resolution measured in pixels (e.g., 1920×1080 Full HD).'),
      ),
      ShortQuestion(
        question: BilingualText(hi: 'MS Word में Undo और Redo की कुंजियाँ लिखें।', en: 'Write Undo and Redo shortcuts in MS Word.'),
        answer: BilingualText(hi: 'Undo: Ctrl + Z, Redo: Ctrl + Y।', en: 'Undo: Ctrl + Z, Redo: Ctrl + Y.'),
      ),
    ],
    longQuestions: [
      LongQuestion(
        question: BilingualText(hi: 'Basic Computer Course में आपने कौन से मुख्य कौशल सीखे? संक्षिप्त सारांश लिखें।', en: 'Summarize the core practical skills mastered in Basic Computer Course.'),
        outlineAnswer: BilingualText(hi: 'Hardware/Software समझ, Windows फाइल प्रबंधन, Paint/Notepad/Word उपयोग, इंटरनेट/ईमेल और साइबर सुरक्षा।', en: 'Cover hardware fundamentals, OS file management, documents, communication, and safe browsing.'),
      ),
    ],
  ),
];
