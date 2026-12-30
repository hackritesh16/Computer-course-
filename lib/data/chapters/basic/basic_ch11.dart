import '../../../models/course_models.dart';

const Chapter basicCh11 = Chapter(
  id: 'basic_11',
  courseId: 'basic',
  number: 11,
  title: BilingualText(
    hi: 'रिवीज़न और कीबोर्ड शॉर्टकट्स',
    en: 'Revision & Productivity Shortcuts',
  ),
  summary: BilingualText(
    hi: 'अध्याय 1 से 10 तक का त्वरित पुनरावलोकन, Windows, File Explorer, टेक्स्ट एडिटिंग, MS Word, ब्राउज़र, Virtual Desktop और Function Keys (F1–F12) के सभी उपयोगी उत्पादकता शॉर्टकट्स।',
    en: 'High-speed revision of Chapters 1–10 paired with categorized productivity shortcuts for Windows, File Explorer, text editing, MS Word, browsers, virtual desktops, and Function keys F1–F12.',
  ),
  introduction: BilingualText(
    hi: 'एक सामान्य कंप्यूटर उपयोगकर्ता और एक तेज़, स्मार्ट व कुशल कंप्यूटर ऑपरेटर के बीच सबसे बड़ा अंतर होता है — कीबोर्ड शॉर्टकट्स और व्यवस्थित कार्यप्रणाली। जब आप बार-बार माउस ढूँढने के बजाय सीधे कीबोर्ड से Cut, Copy, Paste, Switch Window, Screenshot और Search करते हैं, तो आपका समय आधा हो जाता है और काम अधिक सटीक बनता है। यह अध्याय पूरे पाठ्यक्रम के मुख्य सिद्धांतों का तेज़ रिवीज़न कराता है और सभी प्रमुख शॉर्टकट्स को याद रखने योग्य समूहों में प्रस्तुत करता है।',
    en: 'The biggest difference between a casual beginner and a fast, confident computer operator is mastery of keyboard shortcuts and clean workflows. Executing actions like switching apps, capturing screenshots, organizing files, and formatting text straight from the keyboard can easily double your daily speed. This chapter serves as both a crisp revision of Chapters 1–10 and a structured master reference of everyday productivity shortcuts.',
    simpleHi: 'क्या आपने कभी ऑफिस या दुकान पर किसी को बिना माउस छुए बिजली की रफ़्तार से काम करते देखा है? असली राज़ कोई जादू नहीं — बस कुछ काम के कीबोर्ड शॉर्टकट्स और साफ़ आदतें हैं! जब आप माउस ढूँढने के बजाय सीधे कीबोर्ड से Copy-Paste, विंडो बदलना, स्क्रीन लॉक करना और स्क्रीनशॉट लेना सीख जाते हैं, तो काम आधा टाइम लेता है और आत्मविश्वास दोगुना हो जाता है। इस अध्याय में हम पिछले 10 अध्यायों का बढ़िया रिवीज़न भी करेंगे और सबसे काम के शॉर्टकट्स एक जगह याद कर लेंगे।',
    simpleEn: 'Ever watched a seasoned operator fly across Windows without barely touching the mouse? There is no magic trick — just a few daily shortcuts and tidy habits. When you switch windows, take screenshots, and organize files straight from the keyboard, everything feels smoother and twice as fast. This chapter gives you both a crisp recap of Chapters 1–10 and the shortcut toolkit you will actually use.',
  ),
  durationMinutes: 60,
  notes: [
    NoteSection(
      id: 'basic_11_n1',
      tag: BilingualText(hi: 'त्वरित रिवीज़न', en: 'Core Recap'),
      heading: BilingualText(
        hi: '1. कंप्यूटर मूलभूत तथ्य — त्वरित पुनरावलोकन',
        en: '1. Quick Recap: Computer Fundamentals & Architecture',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर एक इलेक्ट्रॉनिक मशीन है जो IPO (Input → Process → Output) चक्र पर कार्य करती है। CPU को कंप्यूटर का मस्तिष्क कहा जाता है जिसके तीन भाग होते हैं: ALU (गणना व तर्क), CU (नियंत्रण) और Registers (अति तीव्र अस्थायी स्टोरेज)। Charles Babbage को "Father of Computer" माना जाता है।',
        en: 'A computer is an electronic system operating on the IPO (Input → Process → Output) cycle. The CPU acts as the brain with three main parts: ALU (arithmetic & logic), CU (control & coordination), and Registers (ultra-fast internal storage). Charles Babbage is celebrated as the Father of Computers.',
        simpleHi: 'परीक्षा के लिए कंप्यूटर की बुनियादी बात एक लाइन में याद रखिए: कंप्यूटर IPO (Input → Process → Output) के नियम पर चलता है। इसका दिमाग है CPU, जिसके तीन हिस्से होते हैं — ALU (सारा गणित और फ़ैसले), CU (सभी हिस्सों को ऑर्डर देना) और Registers (तुरंत काम आने वाली सुपर-फ़ास्ट याददाश्त)। और हाँ, Charles Babbage को "Father of Computer" कहा जाता है — ये तो लगभग हर पेपर में आता है।',
        simpleEn: 'Here is computer basics in one breath: everything runs on the IPO cycle (Input → Process → Output). The CPU is the brain, built from ALU (math and logic), CU (directing traffic), and Registers (ultra-fast scratch memory). And do keep Charles Babbage ("Father of Computer") in mind — exams still love that classic question.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Hardware वे भौतिक भाग हैं जिन्हें छू सकते हैं; Software प्रोग्रामों का समूह है।',
          en: 'Hardware consists of physical parts; Software consists of programs and instructions.',
        ),
        BilingualText(
          hi: 'सिस्टम सॉफ़्टवेयर (OS: Windows, Linux) और एप्लिकेशन सॉफ़्टवेयर (MS Word, Chrome)।',
          en: 'System Software (Windows, Linux OS) runs the machine; Application Software serves users.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n2',
      tag: BilingualText(hi: 'मेमोरी व डिवाइस', en: 'Memory & I/O'),
      heading: BilingualText(
        hi: '2. इनपुट-आउटपुट डिवाइस और मेमोरी इकाइयों का रिवीज़न',
        en: '2. Quick Recap: I/O Devices and Memory Hierarchy',
      ),
      content: BilingualText(
        hi: 'Keyboard, Mouse, Scanner, Microphone और Webcam इनपुट डिवाइस हैं; Monitor, Printer, Speaker और Projector आउटपुट डिवाइस हैं। RAM अस्थायी (volatile) मुख्य मेमोरी है जबकि ROM स्थायी (non-volatile) है। स्टोरेज इकाइयों का क्रम समझना हर परीक्षा में आवश्यक है।',
        en: 'Keyboard, Mouse, Scanner, Microphone, and Webcam are input devices; Monitor, Printer, Speaker, and Projector are output devices. RAM is volatile working memory while ROM is non-volatile firmware storage. Mastering memory units is essential for every computer exam.',
        simpleHi: 'सीधी सी पहचान याद रखिए: जिस चीज़ से हम कंप्यूटर को कुछ देते हैं (Keyboard, Mouse, Scanner, Mic, Webcam) वो Input डिवाइस है, और जहाँ से कंप्यूटर हमें जवाब दिखाता या निकालता है (Monitor, Printer, Speaker, Projector) वो Output है। मेमोरी में बस इतना पकड़िए: RAM बिजली जाने पर खाली हो जाती है (अस्थायी), जबकि ROM में लिखा डेटा सुरक्षित रहता है (स्थायी)।',
        simpleEn: 'Keep I/O crystal simple: if you use it to send stuff INTO the computer (Keyboard, Mouse, Scanner, Mic, Webcam), it is Input; if the computer sends results OUT to you (Monitor, Printer, Speaker, Projector), it is Output. For memory, just remember RAM forgets when power goes off (volatile), while ROM remembers permanently (non-volatile).',
      ),
      keyPoints: [
        BilingualText(
          hi: '1 Bit (0 या 1) → 4 Bits = 1 Nibble → 8 Bits = 1 Byte।',
          en: '1 Bit (0 or 1) → 4 Bits = 1 Nibble → 8 Bits = 1 Byte.',
        ),
        BilingualText(
          hi: '1024 Bytes = 1 KB → 1024 KB = 1 MB → 1024 MB = 1 GB → 1024 GB = 1 TB।',
          en: '1024 Bytes = 1 KB → 1024 KB = 1 MB → 1024 MB = 1 GB → 1024 GB = 1 TB.',
        ),
        BilingualText(
          hi: 'SSD, पारंपरिक HDD से कहीं अधिक तेज़, शांत और झटका-रोधी होती है।',
          en: 'SSDs are dramatically faster, quieter, and more shock-resistant than HDDs.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n3',
      tag: BilingualText(hi: 'ऐप्स रिवीज़न', en: 'Apps Recap'),
      heading: BilingualText(
        hi: '3. MS Paint, Notepad और MS Word — फ़ाइल एक्सटेंशन पुनरावलोकन',
        en: '3. Quick Recap: MS Paint, Notepad & MS Word Extensions',
      ),
      content: BilingualText(
        hi: 'परीक्षाओं में विभिन्न प्रोग्रामों के डिफ़ॉल्ट फ़ाइल एक्सटेंशन और Run कमांड सीधे पूछे जाते हैं। इन्हें एक साथ दोहराने से भ्रम की कोई गुंजाइश नहीं रहती।',
        en: 'Exams frequently ask for default file extensions and Run commands across core Windows apps. Reviewing them side by side removes any chance of confusion.',
        simpleHi: 'MS Paint, Notepad और MS Word — इन तीनों के डिफ़ॉल्ट फ़ाइल एक्सटेंशन (.png, .txt, .docx) और इन्हें सीधे खोलने वाले Run कमांड (mspaint, notepad, winword) परीक्षा में सीधे एक-दो नंबर दिलाते हैं। नीचे वाली तालिका को एक बार ध्यान से देख लीजिए ताकि इनमें कभी आपस में उलझन न हो।',
        simpleEn: 'Default extensions (.png, .txt, .docx) and Run commands (mspaint, notepad, winword) are easy guaranteed marks in beginner exams. Glance over the side-by-side table below once and you will never mix them up.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'MS Paint: रन कमांड mspaint | सामान्य एक्सटेंशन .png / .jpg / .bmp।',
          en: 'MS Paint: Run command mspaint | Common extensions .png / .jpg / .bmp.',
        ),
        BilingualText(
          hi: 'Notepad: रन कमांड notepad | डिफ़ॉल्ट एक्सटेंशन .txt।',
          en: 'Notepad: Run command notepad | Default extension .txt.',
        ),
        BilingualText(
          hi: 'MS Word: रन कमांड winword | डिफ़ॉल्ट एक्सटेंशन .docx (PDF निर्यात भी संभव)।',
          en: 'MS Word: Run command winword | Default extension .docx (also exports to .pdf).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n4',
      tag: BilingualText(hi: 'Modifier Keys', en: 'Modifier Keys'),
      heading: BilingualText(
        hi: '4. Modifier Keys और Shortcut कैसे याद रखें?',
        en: '4. Understanding Modifier Keys & Memory Tricks',
      ),
      content: BilingualText(
        hi: 'कीबोर्ड पर अकेले काम न करने वाली सहायक कुंजियाँ — Ctrl (Control), Alt (Alternate), Shift, और Windows Key (Win) — Modifier Keys कहलाती हैं। इन्हें किसी अक्षर या फ़ंक्शन कुंजी के साथ दबाकर विशेष कमांड चलाए जाते हैं। अधिकतर Ctrl शॉर्टकट अंग्रेज़ी शब्द के पहले अक्षर से मेल खाते हैं, जैसे S = Save, P = Print, F = Find, B = Bold।',
        en: 'Keys that alter the behavior of other keys — Ctrl (Control), Alt (Alternate), Shift, and the Windows Key (Win) — are called Modifier Keys. Most common Ctrl shortcuts match the first letter of their command: S = Save, P = Print, F = Find, B = Bold. Remembering the mnemonic pattern makes memorizing dozens of shortcuts effortless.',
        simpleHi: 'शॉर्टकट रटने से ज़्यादा मज़ेदार है उनका लॉजिक समझना! Ctrl, Alt, Shift और Windows कुंजी अकेले कुछ नहीं करतीं — ये दूसरी कुंजियों के साथ जुड़कर काम करती हैं, इसलिए इन्हें Modifier Keys कहते हैं। ज़्यादातर Ctrl शॉर्टकट उनके अंग्रेज़ी नाम के पहले अक्षर पर ही होते हैं: S = Save, P = Print, F = Find, B = Bold, O = Open। बस एक बार पैटर्न पकड़िए, दर्जनों शॉर्टकट खुद याद रहेंगे!',
        simpleEn: 'Do not memorize shortcuts blindly — spot the pattern! Ctrl, Alt, Shift, and Win are Modifier Keys that team up with other keys. Most Ctrl shortcuts simply borrow the first letter of the action: S = Save, P = Print, F = Find, B = Bold, O = Open. Once that clicks, dozens of shortcuts stick naturally.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'आसान तर्क: X कैंची जैसा दिखता है (Cut), C = Copy, V = पेस्ट (X के ठीक बगल में)।',
          en: 'Easy visual trick: X looks like scissors (Cut), C = Copy, and V sits right beside them (Paste).',
        ),
        BilingualText(
          hi: 'Z = Undo और Y = Redo (ज़्यादातर ऐप्स में)।',
          en: 'Z = Undo and Y = Redo across most desktop applications.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n5',
      tag: BilingualText(hi: 'Windows शॉर्टकट्स', en: 'Windows Keys'),
      heading: BilingualText(
        hi: '5. Windows नेविगेशन और विंडो प्रबंधन शॉर्टकट्स',
        en: '5. Windows Navigation & Window Management Shortcuts',
      ),
      content: BilingualText(
        hi: 'एक साथ कई प्रोग्राम खुले होने पर माउस से बार-बार Taskbar क्लिक करना समय लेता है। Windows की शॉर्टकट्स आपको कुछ मिलीसेकंड में Desktop देखने, स्क्रीन लॉक करने, विंडोज़ को आधा-आधा बाँटने (Snap) और सेटिंग्स खोलने देती हैं।',
        en: 'When juggling multiple apps, clicking Taskbar icons repeatedly slows you down. Windows key combinations let you peek at the Desktop, lock your PC, snap windows side-by-side, and launch system utilities in milliseconds.',
        simpleHi: 'एक साथ 5–6 ऐप खुले हों तो बार-बार नीचे Taskbar पर माउस घुमाने से अच्छा है कुछ प्यारे Windows शॉर्टकट याद कर लीजिए। Alt + Tab से तुरंत पिछली विंडो पर कूद जाइए, Win + D से एक क्लिक में पूरा Desktop साफ़ दिखाइए, Win + Arrow से दो विंडो अगल-बगल सेट कीजिए, और सीट से उठते वक्त Win + L दबाकर स्क्रीन लॉक कर दीजिए!',
        simpleEn: 'When five apps are open at once, hunting on the Taskbar wastes rhythm. Try these daily lifesavers instead: Alt + Tab bounces straight between apps, Win + D peeks at your Desktop, Win + Left/Right snaps two windows neatly side by side, and Win + L locks your screen in a heartbeat.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Win + D: सभी विंडोज़ छिपाकर तुरंत Desktop दिखाना (दोबारा दबाने पर वापस)।',
          en: 'Win + D: Minimize all windows to show Desktop (toggle).',
        ),
        BilingualText(
          hi: 'Win + E: तुरंत File Explorer खोलना।',
          en: 'Win + E: Launch File Explorer instantly.',
        ),
        BilingualText(
          hi: 'Win + I: Windows Settings खोलना।',
          en: 'Win + I: Open Windows Settings.',
        ),
        BilingualText(
          hi: 'Win + R: Run डायलॉग बॉक्स खोलना।',
          en: 'Win + R: Open the Run dialog box.',
        ),
        BilingualText(
          hi: 'Win + Left / Right Arrow: विंडो को स्क्रीन के बाएँ या दाएँ आधे हिस्से में Snap करना।',
          en: 'Win + Left / Right Arrow: Snap active window to left or right half of screen.',
        ),
        BilingualText(
          hi: 'Alt + Tab: खुले हुए प्रोग्रामों के बीच तेज़ी से बदलना।',
          en: 'Alt + Tab: Switch swiftly between open applications.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n6',
      tag: BilingualText(hi: 'फ़ाइल एक्सप्लोरर', en: 'File Explorer'),
      heading: BilingualText(
        hi: '6. File Explorer और फ़ाइल प्रबंधन शॉर्टकट्स',
        en: '6. File Explorer & Smart File Organization Shortcuts',
      ),
      content: BilingualText(
        hi: 'फ़ाइलों और फ़ोल्डरों को व्यवस्थित रखने के लिए File Explorer के ये शॉर्टकट रोज़ाना बेहद काम आते हैं। यदि कोई फ़ाइल Delete दबाने से हटती है तो वह Recycle Bin में जाती है, लेकिन Shift + Delete दबाने पर वह Recycle Bin को छोड़कर सीधे स्थायी रूप से हट जाती है।',
        en: 'Managing folders and files becomes effortless with these File Explorer shortcuts. Remember that plain Delete moves items safely into the Recycle Bin, whereas Shift + Delete permanently erases them bypassing the Recycle Bin.',
        simpleHi: 'फ़ाइल और फ़ोल्डर संभालते समय एक बहुत ज़रूरी अंतर याद रखिए — ये प्रैक्टिकल और परीक्षा दोनों में काम आता है। साधारण Delete दबाने पर फ़ाइल Recycle Bin में जाती है (यानी गलती हो जाए तो वापस ला सकते हैं)। लेकिन Shift + Delete दबाने पर फ़ाइल Recycle Bin को छोड़कर सीधे हमेशा के लिए गायब हो जाती है! इसलिए Shift + Delete दबाने से पहले एक बार ज़रूर सोचिए।',
        simpleEn: 'Here is a File Explorer habit worth memorizing: tapping plain Delete drops files safely into the Recycle Bin so you can rescue them if you change your mind. Holding Shift + Delete bypasses the Recycle Bin and wipes them permanently — so pause for one second before using it!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Ctrl + Shift + N: किसी भी फ़ोल्डर में तुरंत New Folder बनाना।',
          en: 'Ctrl + Shift + N: Create a brand-new folder immediately.',
        ),
        BilingualText(
          hi: 'F2: चयनित फ़ाइल या फ़ोल्डर का नाम बदलना (Rename)।',
          en: 'F2: Rename the selected file or folder.',
        ),
        BilingualText(
          hi: 'Alt + Enter: चयनित फ़ाइल या फ़ोल्डर की Properties (आकार, तारीख) देखना।',
          en: 'Alt + Enter: Display Properties dialog for the selected item.',
        ),
        BilingualText(
          hi: 'Shift + Delete: फ़ाइल को स्थायी रूप से (बिना Recycle Bin) हटाना।',
          en: 'Shift + Delete: Permanently delete bypassing the Recycle Bin.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n7',
      tag: BilingualText(hi: 'क्लिपबोर्ड व स्क्रीनशॉट', en: 'Clipboard & Snip'),
      heading: BilingualText(
        hi: '7. आधुनिक Windows Productivity — Win + V और स्क्रीनशॉट',
        en: '7. Modern Windows Boosters: Clipboard History & Screenshots',
      ),
      content: BilingualText(
        hi: 'Windows 10 और 11 में कई स्मार्ट उत्पादकता टूल छिपे हैं जो नए विद्यार्थी कम जानते हैं। Win + V दबाकर आप Clipboard History चालू कर सकते हैं जिससे पिछले कई Copy किए गए टेक्स्ट एक सूची में मिलते हैं। इसी तरह Win + Shift + S से स्क्रीन के किसी भी मनचाहे हिस्से का साफ़ स्क्रीनशॉट तुरंत ले सकते हैं।',
        en: 'Modern Windows hides powerful time-savers that many beginners overlook. Pressing Win + V activates Clipboard History so you can paste from your last several copied items. Pressing Win + Shift + S launches Snipping Tool to capture any custom region of your screen cleanly.',
        simpleHi: 'Windows 10 और 11 के दो ऐसे स्मार्ट शॉर्टकट हैं जिन्हें जानकर दोस्त भी पूछेंगे "अरे ये कैसे किया?" पहला है Win + V — इससे आप सिर्फ़ आखिरी Copy किया गया टेक्स्ट ही नहीं, बल्कि पिछले कई Copy किए गए टेक्स्ट की पूरी लिस्ट में से कोई भी Paste कर सकते हैं। दूसरा है Win + Shift + S — इससे स्क्रीन के किसी भी मनचाहे हिस्से का साफ़-सुथरा स्क्रीनशॉट तुरंत ले सकते हैं।',
        simpleEn: 'Two hidden Windows gems instantly make you feel like a pro: press Win + V to open Clipboard History and paste from your last several copied items instead of just the latest one. And press Win + Shift + S to grab a crisp screenshot of any exact box on your screen — zero extra apps needed.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Win + V: Clipboard History पैनल खोलना (मल्टी-पेस्ट के लिए)।',
          en: 'Win + V: Open Clipboard History to pick from multiple recent copies.',
        ),
        BilingualText(
          hi: 'Win + Shift + S: स्क्रीन के चुने हुए भाग का Screenshot लेना।',
          en: 'Win + Shift + S: Capture a rectangular, window, or full-screen snip.',
        ),
        BilingualText(
          hi: 'Win + Period (.) : किसी भी टेक्स्ट बॉक्स में इमोजी व स्पेशल चिह्न पैनल खोलना।',
          en: 'Win + Period (.): Launch the Emoji & Symbols picker anywhere.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n8',
      tag: BilingualText(hi: 'टेक्स्ट नेविगेशन', en: 'Text Selection'),
      heading: BilingualText(
        hi: '8. तेज़ टेक्स्ट नेविगेशन और सिलेक्शन शॉर्टकट्स',
        en: '8. Fast Cursor Navigation & Text Selection Tricks',
      ),
      content: BilingualText(
        hi: 'टाइपिंग के दौरान हर अक्षर को एक-एक कर पार करने में समय लगता है। Arrow कुंजियों के साथ Ctrl जोड़ने पर कर्सर पूरा-पूरा शब्द कूदता है, और Shift जोड़ने पर वही टेक्स्ट साथ-साथ सेलेक्ट होता चला जाता है।',
        en: 'Stepping character-by-character across long paragraphs wastes effort. Combining Ctrl with arrow keys jumps word-by-word, while adding Shift simultaneously highlights text cleanly without touching the mouse.',
        simpleHi: 'लंबे पैराग्राफ में कर्सर को एक-एक अक्षर घसीटकर पीछे ले जाने की कोई ज़रूरत नहीं। Arrow कुंजी के साथ बस Ctrl दबाकर देखिए — कर्सर सीधा पूरा-पूरा शब्द कूदता है! और अगर उसी के साथ Shift भी जोड़ दें (Ctrl + Shift + Arrow), तो आप बिना माउस छुए पूरा शब्द या लाइन फटाफट Select करते जाएंगे। एक बार आज़माइए, आदत लग जाएगी।',
        simpleEn: 'Tapping the Left/Right arrow one letter at a time feels painfully slow once you learn this trick: hold Ctrl with an arrow key to hop whole words at once, and add Shift (Ctrl + Shift + Arrow) to highlight whole words cleanly without lifting your hands off the keyboard.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Ctrl + Left / Right Arrow: कर्सर को पूरे एक शब्द बाएँ/दाएँ ले जाना।',
          en: 'Ctrl + Left / Right Arrow: Move cursor one whole word left or right.',
        ),
        BilingualText(
          hi: 'Ctrl + Shift + Arrow: शब्द-दर-शब्द टेक्स्ट सेलेक्ट करना।',
          en: 'Ctrl + Shift + Arrow: Highlight text word-by-word.',
        ),
        BilingualText(
          hi: 'Home / End: वर्तमान लाइन की शुरुआत या अंत में तुरंत जाना।',
          en: 'Home / End: Jump instantly to start or end of current line.',
        ),
        BilingualText(
          hi: 'Ctrl + Home / End: पूरे डॉक्यूमेंट के सबसे ऊपर या सबसे नीचे पहुँचना।',
          en: 'Ctrl + Home / End: Jump straight to the top or bottom of the document.',
        ),
        BilingualText(
          hi: 'Ctrl + Backspace: कर्सर के ठीक पहले वाला पूरा शब्द एक साथ मिटाना।',
          en: 'Ctrl + Backspace: Delete the entire preceding word at once.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n9',
      tag: BilingualText(hi: 'फ़ंक्शन कीज़', en: 'Function Keys'),
      heading: BilingualText(
        hi: '9. सभी 12 Function Keys (F1 से F12) का मुख्य कार्य',
        en: '9. Master Overview of Function Keys (F1 to F12)',
      ),
      content: BilingualText(
        hi: 'कीबोर्ड की सबसे ऊपरी पंक्ति में F1 से F12 तक बारह Function Keys होती हैं। हर प्रोग्राम में इनका थोड़ा अलग उपयोग हो सकता है, लेकिन Windows और MS Office में इनके कुछ मानक कार्य परीक्षाओं में बार-बार पूछे जाते हैं।',
        en: 'The top keyboard row houses twelve Function Keys labeled F1 through F12. While apps can assign custom roles, their standard Windows and MS Office functions appear constantly in exams and everyday office work.',
        simpleHi: 'कीबोर्ड की सबसे ऊपरी लाइन वाली F1 से F12 कुंजियाँ देखने में रहस्यमयी लगती हैं, पर हर रोज़ सबसे ज़्यादा काम सिर्फ़ कुछ गिनी-चुनी आती हैं — जैसे F1 (Help), F2 (फ़ाइल Rename करना), F5 (Refresh), F7 (Word में Spelling Check), और F12 (Save As)। बाकी एक नज़र नीचे की टेबल में देख लीजिए ताकि परीक्षा में कोई भी फंक्शन कुंजी पूछी जाए तो आप तुरंत बता दें।',
        simpleEn: 'That top row of F1–F12 keys looks mysterious until you pull out the everyday stars: F1 for Help, F2 to Rename a file fast, F5 to Refresh, F7 for Spell Check in Word, and F12 for Save As. Skim the quick table below once to keep the rest ready for exams.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'F1: Help विंडो | F2: Rename | F3: Search / Find Next | F4 (Alt + F4): सक्रिय विंडो बंद।',
          en: 'F1: Help | F2: Rename | F3: Search/Find Next | Alt + F4: Close active app.',
        ),
        BilingualText(
          hi: 'F5: Refresh / Reload (Notepad में Time/Date) | F7: MS Word Spelling Check।',
          en: 'F5: Refresh / Reload (Time/Date in Notepad) | F7: Spell Check in MS Word.',
        ),
        BilingualText(
          hi: 'F11: Browser Full Screen | F12: MS Office में Save As डायलॉग बॉक्स।',
          en: 'F11: Full Screen in Browsers | F12: Save As dialog in MS Office.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n10',
      tag: BilingualText(hi: 'सिस्टम नियंत्रण', en: 'System Controls'),
      heading: BilingualText(
        hi: '10. हैंग होने पर Task Manager और Power Shortcuts',
        en: '10. Troubleshooting Freezes with Task Manager & Power Keys',
      ),
      content: BilingualText(
        hi: 'यदि कोई प्रोग्राम "Not Responding" होकर अटक जाए तो तुरंत कंप्यूटर का पावर बटन दबाकर बंद करने की गलती कभी न करें — इससे डेटा खराब हो सकता है। इसके बजाय सीधे Task Manager खोलकर केवल उसी अटके हुए प्रोग्राम को End Task करें।',
        en: 'If an application freezes with "Not Responding", resist forcing the PC off with the physical power button — that risks file corruption. Open Task Manager instead and safely close just the frozen application using End Task.',
        simpleHi: 'काम करते वक्त कभी कोई प्रोग्राम अचानक अटक जाए ("Not Responding") तो घबराकर सीधा कंप्यूटर का पावर बटन मत दबा बैठिए — इससे आपकी बिना सेव फ़ाइल और Windows खराब हो सकते हैं। स्मार्ट तरीका ये है: Ctrl + Shift + Esc दबाकर सीधा Task Manager खोलिए, उस अटके हुए प्रोग्राम को चुनिए और नीचे End Task दबा दीजिए। बाकी पूरा कंप्यूटर आराम से चलता रहेगा!',
        simpleEn: 'If one app freezes with "Not Responding", never slam the physical power button — that risks corrupting open files or Windows itself. Instead press Ctrl + Shift + Esc to jump straight into Task Manager, pick the frozen app, and click End Task. Everything else stays safe and running.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Ctrl + Shift + Esc: बिना अतिरिक्त मेनू के सीधे Task Manager खोलना।',
          en: 'Ctrl + Shift + Esc: Open Task Manager directly in one stroke.',
        ),
        BilingualText(
          hi: 'Ctrl + Alt + Delete: सुरक्षा स्क्रीन खोलना (Lock, Sign Out, Task Manager)।',
          en: 'Ctrl + Alt + Delete: Open Windows security menu.',
        ),
        BilingualText(
          hi: 'Win + X: Power User मेनू (Device Manager, Terminal, Shut down विकल्प)।',
          en: 'Win + X: Open Quick Link / Power User menu.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n11',
      tag: BilingualText(hi: 'ब्राउज़र गति', en: 'Browser Speed'),
      heading: BilingualText(
        hi: '11. स्मार्ट वेब ब्राउज़िंग और Virtual Desktop',
        en: '11. Smart Web Browsing & Virtual Desktops',
      ),
      content: BilingualText(
        hi: 'यदि आपको एक स्क्रीन पर पढ़ाई और दूसरी स्क्रीन पर ऑफिस काम अलग रखना हो, तो Windows की Virtual Desktop सुविधा एक ही मॉनिटर पर कई साफ़ डेस्कटॉप बना देती है। साथ ही ब्राउज़र में Shift और Ctrl के साथ टैब प्रबंधन समय बचाता है।',
        en: 'Windows Virtual Desktops let you separate study windows from office work cleanly on a single monitor. Combined with fast browser tab switching, multitasking becomes calm and uncluttered.',
        simpleHi: 'अगर आप एक ही लैपटॉप पर कभी पढ़ाई करते हैं और कभी घर/ऑफिस का दूसरा काम, तो सारी विंडो एक साथ बिखेरने के बजाय Windows का Virtual Desktop आज़माइए — एक स्क्रीन पर पढ़ाई के टैब, दूसरी साफ़ स्क्रीन पर दूसरा काम! साथ ही ब्राउज़र में Ctrl + Tab से अगले टैब पर और Ctrl + Shift + T से गलती से बंद हुए टैब को तुरंत वापस लाना बहुत काम आता है।',
        simpleEn: 'Juggling study tabs and personal work on one messy screen gets tiring fast. Virtual Desktops let you keep clean separate workspaces on a single monitor. Inside your browser, remember Ctrl + Tab to cycle tabs and the true lifesaver Ctrl + Shift + T to reopen a tab you closed by mistake!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Win + Ctrl + D: नया Virtual Desktop बनाना; Win + Ctrl + Left/Right से बदलना।',
          en: 'Win + Ctrl + D: Create new Virtual Desktop; Win + Ctrl + Left/Right to switch.',
        ),
        BilingualText(
          hi: 'Ctrl + Tab / Ctrl + Shift + Tab: अगले या पिछले ब्राउज़र टैब पर जाना।',
          en: 'Ctrl + Tab / Ctrl + Shift + Tab: Cycle forward or backward through browser tabs.',
        ),
        BilingualText(
          hi: 'Win + Tab: Task View खोलकर सभी खुली विंडोज़ व डेस्कटॉप एक साथ देखना।',
          en: 'Win + Tab: Open Task View showing all windows and desktops.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_11_n12',
      tag: BilingualText(hi: 'उत्पादकता आदतें', en: 'Productivity Habits'),
      heading: BilingualText(
        hi: '12. दैनिक कार्य में 5 स्वर्णिम उत्पादकता आदतें',
        en: '12. Five Golden Habits for Daily Computer Productivity',
      ),
      content: BilingualText(
        hi: 'सिर्फ़ शॉर्टकट जानना काफ़ी नहीं, उन्हें व्यवस्थित आदतों में बदलना ज़रूरी है। साफ़ फ़ोल्डर संरचना, नियमित Ctrl + S और सुरक्षित लॉकिंग से आपका काम तेज़, तनावमुक्त और त्रुटिहीन रहता है।',
        en: 'Knowing shortcuts works best alongside disciplined digital habits. Clean folder organization, frequent saving, and deliberate backups keep everyday computing smooth, fast, and stress-free.',
        simpleHi: 'आखिर में एक सच्ची बात: सिर्फ़ 50 शॉर्टकट याद कर लेने से काम अच्छा नहीं होता, बल्कि कुछ छोटी-सी अच्छी आदतें आपको सच में स्मार्ट बनाती हैं — साफ़ नाम से फ़ोल्डर बनाना, हर 5–10 मिनट में आदतन Ctrl + S दबाना, ज़रूरी डेटा का बैकअप रखना, और काम खत्म करके कंप्यूटर सही तरीके से Shut Down करना। यही आदतें आपको एक भरोसेमंद कंप्यूटर यूज़र बनाती हैं।',
        simpleEn: 'Shortcuts feel great, yet simple daily habits carry you the furthest: name folders clearly so files are easy to find, tap Ctrl + S almost on autopilot every few minutes, back up anything you cannot afford to lose, and shut down cleanly. Put those together and daily computing becomes genuinely stress-free.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Desktop पर बिखरी फ़ाइलें न रखें — विषय के अनुसार Documents में फ़ोल्डर बनाएँ।',
          en: 'Avoid cluttering the Desktop — organize files by subject inside Documents.',
        ),
        BilingualText(
          hi: 'फ़ाइल का नाम स्पष्ट रखें, जैसे Resume_2026_Final.docx (final1, final2 से बचें)।',
          en: 'Use descriptive filenames like Resume_2026_Final.docx instead of newdoc1.',
        ),
        BilingualText(
          hi: 'हर 2 मिनट में Ctrl + S दबाएँ और हफ्ते में एक बार महत्वपूर्ण काम का बैकअप लें।',
          en: 'Press Ctrl + S every couple of minutes and back up vital work weekly.',
        ),
        BilingualText(
          hi: 'अभ्यास नियम: दिन में कोई 2 नए शॉर्टकट चुनें और पूरे दिन माउस की जगह उन्हीं का प्रयोग करें।',
          en: 'Practice rule: Pick 2 new shortcuts each day and use them consistently instead of the mouse.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Shortcut Key (शॉर्टकट कुंजी)', en: 'Shortcut Key'),
      definition: BilingualText(
        hi: 'दो या अधिक कुंजियों का संयोजन जो किसी मेनू कमांड को बिना माउस के तुरंत चलाता है।',
        en: 'A combination of two or more keys triggering a software command rapidly without using the mouse.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Modifier Key (मॉडिफायर की)', en: 'Modifier Key'),
      definition: BilingualText(
        hi: 'ऐसी सहायक कुंजी (Ctrl, Alt, Shift, Win) जो अन्य कुंजियों के साथ मिलकर उनका कार्य बदलती है।',
        en: 'A key (Ctrl, Alt, Shift, Win) held down with another key to modify its normal action.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Task Manager', en: 'Task Manager'),
      definition: BilingualText(
        hi: 'Windows का सिस्टम टूल (Ctrl + Shift + Esc) जो चल रहे ऐप्स, CPU/RAM उपयोग और अटके प्रोग्रामों को नियंत्रित करता है।',
        en: 'Built-in Windows tool showing active apps, CPU/RAM load, and options to terminate frozen tasks.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Window Snap', en: 'Window Snap'),
      definition: BilingualText(
        hi: 'Win + Left/Right से दो अलग विंडोज़ को एक ही स्क्रीन पर आधे-आधे हिस्से में साथ सजाने की सुविधा।',
        en: 'Docking two open windows side-by-side neatly using Win + Left or Right Arrow.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Clipboard History', en: 'Clipboard History'),
      definition: BilingualText(
        hi: 'Win + V पैनल जो केवल अंतिम नहीं बल्कि पिछले कई Copy किए गए टेक्स्ट को चुनने देता है।',
        en: 'Windows panel (Win + V) storing multiple recent copied items for quick re-pasting.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Virtual Desktop', en: 'Virtual Desktop'),
      definition: BilingualText(
        hi: 'एक ही मॉनिटर पर अलग-अलग कार्यों (पढ़ाई/ऑफिस) हेतु कई स्वतंत्र कार्यक्षेत्र बनाना।',
        en: 'Multiple virtual workspaces on one screen keeping separate tasks neatly grouped.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Function Keys (F1–F12)', en: 'Function Keys (F1–F12)'),
      definition: BilingualText(
        hi: 'कीबोर्ड की सबसे ऊपरी पंक्ति की 12 विशेष कुंजियाँ जो त्वरित प्रोग्राम कमांड चलाती हैं।',
        en: 'The top-row keys labeled F1 through F12 performing quick specialized tasks.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Permanent Delete', en: 'Permanent Delete'),
      definition: BilingualText(
        hi: 'Shift + Delete द्वारा Recycle Bin को छोड़कर फ़ाइल को सीधे हटाना।',
        en: 'Removing a file directly via Shift + Delete without moving it into the Recycle Bin.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Function Keys (F1–F12) त्वरित संदर्भ तालिका',
        en: 'Function Keys (F1–F12) Quick Reference Table',
      ),
      headers: [
        BilingualText(hi: 'कुंजी', en: 'Key'),
        BilingualText(hi: 'Windows / सामान्य कार्य', en: 'Windows / General'),
        BilingualText(hi: 'Notepad / MS Word / Browser', en: 'App-Specific Role'),
      ],
      rows: [
        [
          BilingualText(hi: 'F1', en: 'F1'),
          BilingualText(hi: 'Help खोलना', en: 'Open Help'),
          BilingualText(hi: 'सभी प्रोग्रामों में सहायता', en: 'Help across apps'),
        ],
        [
          BilingualText(hi: 'F2', en: 'F2'),
          BilingualText(hi: 'फ़ाइल/फ़ोल्डर Rename', en: 'Rename file/folder'),
          BilingualText(hi: 'Excel सेल एडिट (बोनस तथ्य)', en: 'Edit cell in Excel'),
        ],
        [
          BilingualText(hi: 'F3', en: 'F3'),
          BilingualText(hi: 'Search बॉक्स सक्रिय', en: 'Search files'),
          BilingualText(hi: 'Notepad में Find Next', en: 'Find Next in Notepad'),
        ],
        [
          BilingualText(hi: 'F4', en: 'F4'),
          BilingualText(hi: 'Alt + F4: विंडो बंद', en: 'Alt + F4: Close window'),
          BilingualText(hi: 'File Explorer Address Bar', en: 'Focus Address Bar'),
        ],
        [
          BilingualText(hi: 'F5', en: 'F5'),
          BilingualText(hi: 'Refresh डेस्कटॉप/फ़ोल्डर', en: 'Refresh'),
          BilingualText(hi: 'Notepad: Time/Date; Browser: Reload', en: 'Time/Date (Notepad); Reload (Web)'),
        ],
        [
          BilingualText(hi: 'F7', en: 'F7'),
          BilingualText(hi: '—', en: '—'),
          BilingualText(hi: 'MS Word: Spelling & Grammar', en: 'Spell Check (MS Word)'),
        ],
        [
          BilingualText(hi: 'F11', en: 'F11'),
          BilingualText(hi: 'Full Screen टॉगल', en: 'Toggle Full Screen'),
          BilingualText(hi: 'Chrome/Edge पूर्ण स्क्रीन', en: 'Browser Full Screen'),
        ],
        [
          BilingualText(hi: 'F12', en: 'F12'),
          BilingualText(hi: '—', en: '—'),
          BilingualText(hi: 'MS Word: Save As डायलॉग', en: 'Save As (MS Office)'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'मुख्य ऐप्स: Run Command एवं फ़ाइल एक्सटेंशन',
        en: 'Core Apps: Run Command & File Extension Summary',
      ),
      headers: [
        BilingualText(hi: 'सॉफ़्टवेयर', en: 'Application'),
        BilingualText(hi: 'Run Command', en: 'Run Command'),
        BilingualText(hi: 'डिफ़ॉल्ट एक्सटेंशन', en: 'Default Extension'),
      ],
      rows: [
        [
          BilingualText(hi: 'MS Paint', en: 'MS Paint'),
          BilingualText(hi: 'mspaint', en: 'mspaint'),
          BilingualText(hi: '.png / .jpg / .bmp', en: '.png / .jpg / .bmp'),
        ],
        [
          BilingualText(hi: 'Notepad', en: 'Notepad'),
          BilingualText(hi: 'notepad', en: 'notepad'),
          BilingualText(hi: '.txt', en: '.txt'),
        ],
        [
          BilingualText(hi: 'MS Word', en: 'MS Word'),
          BilingualText(hi: 'winword', en: 'winword'),
          BilingualText(hi: '.docx', en: '.docx'),
        ],
        [
          BilingualText(hi: 'Calculator', en: 'Calculator'),
          BilingualText(hi: 'calc', en: 'calc'),
          BilingualText(hi: '—', en: '—'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'IPO चक्र और CPU के मुख्य घटक (रिवीज़न आरेख)',
        en: 'IPO Cycle & CPU Components Recap Diagram',
      ),
      ascii: r'''  +----------+      +-------------------------------+      +-----------+
  |  INPUT   | ---> |         CPU (Brain)           | ---> |  OUTPUT   |
  | Keyboard |      |  +------+  +------+  +-----+  |      | Monitor   |
  | Mouse    |      |  |  CU  |  | ALU  |  | Reg |  |      | Printer   |
  +----------+      |  +------+  +------+  +-----+  |      +-----------+
                    +-------------------------------+
                                   ^
                                   |
                                   v
                      +-------------------------+
                      | MEMORY (RAM / ROM / SSD)|
                      +-------------------------+''',
      caption: BilingualText(
        hi: 'अध्याय 1–4 का सार: इनपुट डेटा CPU व मेमोरी द्वारा प्रोसेस होकर आउटपुट में बदलता है।',
        en: 'Summary of Chapters 1–4: Input travels through CPU and memory to become meaningful output.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'कीबोर्ड Shortcut ज़ोन मानचित्र',
        en: 'Keyboard Shortcut Zone Map',
      ),
      ascii: r'''  [F1-F12: Help, Rename, Refresh, Spell Check, Save As]
  +----------------------------------------------------------+
  | Esc |       1 2 3 4 5 ... (Spacing / Browser Zoom)       |
  | Tab |   Q W E R T Y ... (Alt+Tab Switch Apps)            |
  | Shift  | A S D F ... (Select All / Find / Word Nav)      |
  | Ctrl | Win | Alt |   Spacebar   | Arrow Keys (Snap/Move) |
  +----------------------------------------------------------+
     ^      ^     ^
     |      |     +-- Alt+Tab, Alt+F4, Alt+Enter
     |      +-------- Win+D, Win+E, Win+L, Win+V, Win+Shift+S
     +--------------- Ctrl+C/V/X/Z/S/P/F/H, Ctrl+Shift+Esc''',
      caption: BilingualText(
        hi: 'चार प्रमुख कंट्रोल ज़ोन: Function Keys, Ctrl, Win और Alt संयोजन।',
        en: 'Four essential shortcut zones: Function Keys, Ctrl, Windows key, and Alt combinations.',
      ),
    ),
  ],
  shortcuts: [
    'Win + D — Show / Hide Desktop',
    'Win + E — Open File Explorer',
    'Win + V — Open Clipboard History',
    'Win + Shift + S — Take Custom Screenshot',
    'Ctrl + Shift + Esc — Open Task Manager Directly',
    'Alt + Tab — Switch Open Applications',
    'Alt + F4 — Close Active Window / Shut Down Menu',
    'F2 — Rename Selected File or Folder',
    'Shift + Delete — Permanent Delete (Skip Recycle Bin)',
    'F12 — Save As Dialog in MS Office',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कंप्यूटर IPO चक्र (Input → Process → Output) पर काम करता है; CPU में ALU, CU और Registers होते हैं।',
      en: 'Computers follow the IPO cycle; the CPU contains ALU, CU, and Registers.',
    ),
    BilingualText(
      hi: 'मेमोरी क्रम: Bit → Nibble → Byte → KB → MB → GB → TB (प्रत्येक चरण पर 1024 गुणा)।',
      en: 'Memory units scale by 1024: Byte → KB → MB → GB → TB.',
    ),
    BilingualText(
      hi: 'Run कमांड्स याद रखें: mspaint, notepad, winword, calc।',
      en: 'Key Run commands: mspaint, notepad, winword, and calc.',
    ),
    BilingualText(
      hi: 'Modifier Keys (Ctrl, Alt, Shift, Win) अन्य कुंजियों के साथ मिलकर तेज़ कमांड चलाती हैं।',
      en: 'Modifier keys (Ctrl, Alt, Shift, Win) combine with other keys to trigger fast commands.',
    ),
    BilingualText(
      hi: 'Win + D (Desktop), Win + E (Explorer), Win + L (Lock) और Win + V (Clipboard History) सबसे उपयोगी Windows शॉर्टकट हैं।',
      en: 'Win + D, Win + E, Win + L, and Win + V dramatically speed up daily Windows tasks.',
    ),
    BilingualText(
      hi: 'Shift + Delete फ़ाइल को Recycle Bin में भेजे बिना स्थायी रूप से हटा देता है।',
      en: 'Shift + Delete erases files permanently without sending them to the Recycle Bin.',
    ),
    BilingualText(
      hi: 'Ctrl + Shift + Esc सीधे Task Manager खोलकर अटके हुए ऐप्स बंद करने की सुविधा देता है।',
      en: 'Ctrl + Shift + Esc opens Task Manager instantly to resolve frozen applications.',
    ),
    BilingualText(
      hi: 'प्रतिदिन 2 नए शॉर्टकट बिना माउस अभ्यास करने से कुछ ही हफ़्तों में गति दोगुनी हो जाती है।',
      en: 'Practicing 2 shortcuts daily without the mouse doubles speed within weeks.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_11_p1',
      title: BilingualText(
        hi: 'बिना माउस शॉर्टकट चैलेंज (File + Snap + Screenshot)',
        en: 'Zero-Mouse Shortcut Challenge: Folders, Snap & Snip',
      ),
      objective: BilingualText(
        hi: 'माउस छुए बिना File Explorer, नया फ़ोल्डर, Notepad, Window Snap और Screenshot अभ्यास करना।',
        en: 'Chain Windows shortcuts smoothly to organize folders, snap apps side-by-side, and capture a snip.',
      ),
      toolName: 'Windows Desktop & File Explorer',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'Win + E से File Explorer खोलें और Desktop या Documents चुनकर Ctrl + Shift + N से नया फ़ोल्डर बनाएँ।',
          en: 'Press Win + E for File Explorer, navigate to Documents, and create a folder using Ctrl + Shift + N.',
        ),
        BilingualText(
          hi: 'फ़ोल्डर चुनें, F2 दबाकर उसका नाम "ShortcutPractice" रखें और Enter दबाएँ।',
          en: 'Press F2 to rename the folder to "ShortcutPractice" and hit Enter.',
        ),
        BilingualText(
          hi: 'Win + R → notepad → Enter दबाकर Notepad खोलें और Win + Left Arrow से उसे बाएँ आधे हिस्से में Snap करें।',
          en: 'Launch Notepad via Win + R → notepad → Enter, then snap it left using Win + Left Arrow.',
        ),
        BilingualText(
          hi: 'Ctrl + Shift + Esc दबाकर Task Manager देखें और Alt + F4 से बंद करें।',
          en: 'Inspect Task Manager using Ctrl + Shift + Esc, then close it via Alt + F4.',
        ),
        BilingualText(
          hi: 'अंत में Win + Shift + S दबाकर अपनी Snap की गई स्क्रीन का स्क्रीनशॉट लें।',
          en: 'Finish by taking a clean screenshot using Win + Shift + S.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सभी कार्य बिना माउस के केवल कीबोर्ड संयोजनों से तेज़ी और सटीकता के साथ पूरे हो जाते हैं।',
        en: 'Every file, window, and capture task finishes swiftly purely via keyboard shortcuts.',
      ),
    ),
    PracticalTask(
      id: 'basic_11_p2',
      title: BilingualText(
        hi: 'Clipboard History (Win + V) और शब्द-दर-शब्द एडिटिंग',
        en: 'Multi-Paste with Clipboard History & Word Navigation',
      ),
      objective: BilingualText(
        hi: 'Win + V के उपयोग और Ctrl + Shift + Arrow द्वारा तेज़ टेक्स्ट चयन का अभ्यास करना।',
        en: 'Practice multi-item pasting via Win + V and word-by-word selection with Ctrl + Shift + Arrows.',
      ),
      toolName: 'Windows Notepad / MS Word',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'Notepad में तीन अलग-अलग लाइनें लिखें: नाम, कोर्स का नाम और आज की तारीख (F5)।',
          en: 'Type three separate lines in Notepad: your name, course title, and today\'s date (F5).',
        ),
        BilingualText(
          hi: 'तीनों लाइनों को अलग-अलग सिलेक्ट करके बारी-बारी Ctrl + C से कॉपी करें।',
          en: 'Highlight and press Ctrl + C on each of the three lines one after another.',
        ),
        BilingualText(
          hi: 'Win + V दबाएँ (पहली बार Turn On पर क्लिक करें) और सूची में तीनों कॉपी आइटम देखें।',
          en: 'Press Win + V (click Turn On if prompted) and verify all three entries sit in history.',
        ),
        BilingualText(
          hi: 'नीचे जाकर Win + V की सूची से पहली लाइन को दोबारा Paste करें।',
          en: 'Move down a few lines and paste the earliest copied line directly from Win + V.',
        ),
        BilingualText(
          hi: 'Ctrl + Home दबाकर सबसे ऊपर जाएँ और Ctrl + Shift + Right Arrow से शब्द चुनकर अभ्यास करें।',
          en: 'Press Ctrl + Home to jump to the top and practice highlighting words via Ctrl + Shift + Right Arrow.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'Clipboard History से एक साथ कई कॉपी की गई सामग्री तुरंत वापस Paste की जा सकती है।',
        en: 'Multiple previously copied entries paste effortlessly on demand via Win + V.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक प्रोग्राम अचानक "Not Responding" होकर जम गया है — बिना PC रीस्टार्ट किए इसे कैसे बंद करेंगे?',
        en: 'A program suddenly freezes showing "Not Responding" — how do you close it without restarting the PC?',
      ),
      answer: BilingualText(
        hi: 'Ctrl + Shift + Esc दबाकर सीधे Task Manager खोलें, अटके हुए ऐप को चुनें और नीचे दाईं ओर "End task" बटन पर क्लिक करें। बाकी सभी खुले काम सुरक्षित रहेंगे।',
        en: 'Press Ctrl + Shift + Esc to launch Task Manager directly, select the frozen application, and click "End task". All other open apps remain safe.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि आपने 3 अलग पैराग्राफ Copy किए हैं तो क्या केवल Ctrl + V से तीनों को एक साथ वापस चुना जा सकता है?',
        en: 'If you copied 3 separate paragraphs one after another, can plain Ctrl + V let you pick the first one?',
      ),
      answer: BilingualText(
        hi: 'सामान्य Ctrl + V केवल सबसे अंतिम कॉपी किए गए आइटम को Paste करता है। पहले वाले कॉपी आइटम चुनने के लिए Win + V दबाकर Clipboard History का उपयोग करना होता है।',
        en: 'No — plain Ctrl + V pastes only the most recent copied item. Press Win + V to open Clipboard History and pick any earlier copied entry.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'साधारण Delete और Shift + Delete में व्यावहारिक अंतर क्या है?',
        en: 'What is the practical difference between pressing Delete versus Shift + Delete on a file?',
      ),
      answer: BilingualText(
        hi: 'साधारण Delete फ़ाइल को Recycle Bin में भेज देता है जहाँ से गलती होने पर उसे Restore किया जा सकता है। Shift + Delete Recycle Bin को छोड़कर फ़ाइल को सीधे स्थायी रूप से हटा देता है।',
        en: 'Plain Delete moves files safely into the Recycle Bin where they can be restored later. Shift + Delete bypasses the Recycle Bin and deletes the file permanently.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'basic_11_q1',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में बिना किसी अतिरिक्त स्क्रीन के सीधे Task Manager खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut launches Windows Task Manager directly?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Shift + Esc', en: 'Ctrl + Shift + Esc'),
        BilingualText(hi: 'Ctrl + Tab', en: 'Ctrl + Tab'),
        BilingualText(hi: 'Win + M', en: 'Win + M'),
        BilingualText(hi: 'Alt + F2', en: 'Alt + F2'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + Esc सीधे Task Manager विंडो खोलता है।',
        en: 'Ctrl + Shift + Esc opens Task Manager immediately without an intermediate screen.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q2',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'File Explorer में किसी फ़ाइल या फ़ोल्डर का नाम बदलने (Rename) की फ़ंक्शन कुंजी क्या है?',
        en: 'Which function key renames a selected file or folder in File Explorer?',
      ),
      options: [
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'F2 दबाते ही फ़ाइल का नाम संपादन के लिए हाईलाइट हो जाता है।',
        en: 'F2 enables instant renaming of selected items.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q3',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Recycle Bin को छोड़कर फ़ाइल को स्थायी रूप से हटाने का शॉर्टकट क्या है?',
        en: 'Which combination permanently deletes a file bypassing the Recycle Bin?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Delete', en: 'Ctrl + Delete'),
        BilingualText(hi: 'Shift + Delete', en: 'Shift + Delete'),
        BilingualText(hi: 'Alt + Delete', en: 'Alt + Delete'),
        BilingualText(hi: 'Win + Delete', en: 'Win + Delete'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Shift + Delete से फ़ाइल Recycle Bin में नहीं जाती।',
        en: 'Shift + Delete permanently removes files instead of moving them to Recycle Bin.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q4',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में Clipboard History पैनल खोलने के लिए क्या दबाते हैं?',
        en: 'Which shortcut opens the Windows Clipboard History panel?',
      ),
      options: [
        BilingualText(hi: 'Win + C', en: 'Win + C'),
        BilingualText(hi: 'Win + V', en: 'Win + V'),
        BilingualText(hi: 'Win + P', en: 'Win + P'),
        BilingualText(hi: 'Win + H', en: 'Win + H'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Win + V कई हालिया Copy किए गए आइटम्स की सूची दिखाता है।',
        en: 'Win + V displays previously copied entries stored in Clipboard History.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q5',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'खुले हुए ऐप्स के बीच तेज़ी से स्विच करने के लिए कौन सा शॉर्टकट उपयोग होता है?',
        en: 'Which shortcut cycles quickly between currently open applications?',
      ),
      options: [
        BilingualText(hi: 'Alt + Tab', en: 'Alt + Tab'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Shift + Tab', en: 'Shift + Tab'),
        BilingualText(hi: 'Win + R', en: 'Win + R'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Alt + Tab से सक्रिय विंडोज़ की सूची दिखती है और तुरंत स्विच होता है।',
        en: 'Alt + Tab switches smoothly between active windows.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q6',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'स्क्रीन के मनचाहे हिस्से का स्क्रीनशॉट लेने का आधुनिक Windows शॉर्टकट क्या है?',
        en: 'Which modern Windows shortcut captures a custom screen region screenshot?',
      ),
      options: [
        BilingualText(hi: 'Win + Shift + S', en: 'Win + Shift + S'),
        BilingualText(hi: 'Ctrl + Alt + S', en: 'Ctrl + Alt + S'),
        BilingualText(hi: 'Shift + F5', en: 'Shift + F5'),
        BilingualText(hi: 'Win + F1', en: 'Win + F1'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Win + Shift + S Snipping Tool का स्निप ओवरले खोलता है।',
        en: 'Win + Shift + S activates the Snipping Tool capture bar.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q7',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में File Explorer खोलने का शॉर्टकट कौन सा है?',
        en: 'Which shortcut opens File Explorer directly in Windows?',
      ),
      options: [
        BilingualText(hi: 'Win + F', en: 'Win + F'),
        BilingualText(hi: 'Win + E', en: 'Win + E'),
        BilingualText(hi: 'Win + X', en: 'Win + X'),
        BilingualText(hi: 'Win + I', en: 'Win + I'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Win + E File Explorer, और Win + I Settings खोलता है।',
        en: 'Win + E opens File Explorer, while Win + I opens Settings.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q8',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Office प्रोग्रामों में F12 कुंजी दबाने पर कौन सा डायलॉग बॉक्स खुलता है?',
        en: 'Which dialog opens when pressing F12 in Microsoft Office apps?',
      ),
      options: [
        BilingualText(hi: 'Print', en: 'Print'),
        BilingualText(hi: 'Open', en: 'Open'),
        BilingualText(hi: 'Save As', en: 'Save As'),
        BilingualText(hi: 'Font', en: 'Font'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'MS Word, Excel आदि में F12 सीधे Save As डायलॉग खोलता है।',
        en: 'F12 directly launches the Save As dialog in MS Office.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q9',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '1 Kilobyte (KB) कितने Bytes के बराबर होता है?',
        en: 'How many Bytes equal 1 Kilobyte (KB) in binary storage notation?',
      ),
      options: [
        BilingualText(hi: '512 Bytes', en: '512 Bytes'),
        BilingualText(hi: '1000 Bytes', en: '1000 Bytes'),
        BilingualText(hi: '1024 Bytes', en: '1024 Bytes'),
        BilingualText(hi: '2048 Bytes', en: '2048 Bytes'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'कंप्यूटर मेमोरी में 1 KB = 1024 Bytes (2¹⁰) माना जाता है।',
        en: 'In binary computer exams, 1 KB equals 1024 Bytes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q10',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सभी खुली विंडोज़ को तुरंत छिपाकर Desktop देखने का शॉर्टकट क्या है?',
        en: 'Which shortcut minimizes all open windows to show the Desktop instantly?',
      ),
      options: [
        BilingualText(hi: 'Win + D', en: 'Win + D'),
        BilingualText(hi: 'Win + S', en: 'Win + S'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Alt + D', en: 'Alt + D'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Win + D दोबारा दबाने पर वही विंडोज़ वापस आ जाती हैं।',
        en: 'Pressing Win + D toggles Desktop visibility.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q11',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पूरे डॉक्यूमेंट की सबसे पहली शुरुआत (Top) में पहुँचने का शॉर्टकट क्या है?',
        en: 'Which shortcut moves the cursor to the very beginning of a document?',
      ),
      options: [
        BilingualText(hi: 'Home', en: 'Home'),
        BilingualText(hi: 'Ctrl + Home', en: 'Ctrl + Home'),
        BilingualText(hi: 'Page Up', en: 'Page Up'),
        BilingualText(hi: 'Alt + Home', en: 'Alt + Home'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Home केवल लाइन की शुरुआत में ले जाता है; Ctrl + Home पूरे दस्तावेज़ के आरंभ में।',
        en: 'Home moves to the start of a line; Ctrl + Home jumps to the start of the document.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q12',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कर्सर से ठीक पहले वाला पूरा एक शब्द एक साथ मिटाने के लिए क्या दबाएँ?',
        en: 'Which shortcut deletes the entire word immediately before the cursor?',
      ),
      options: [
        BilingualText(hi: 'Backspace', en: 'Backspace'),
        BilingualText(hi: 'Ctrl + Backspace', en: 'Ctrl + Backspace'),
        BilingualText(hi: 'Alt + Backspace', en: 'Alt + Backspace'),
        BilingualText(hi: 'Shift + Space', en: 'Shift + Space'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Backspace अक्षर-दर-अक्षर की जगह पूरा शब्द मिटाता है।',
        en: 'Ctrl + Backspace removes a whole word to the left in one keystroke.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q13',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में नया Virtual Desktop बनाने का शॉर्टकट कौन सा है?',
        en: 'Which shortcut creates a brand-new Virtual Desktop in Windows?',
      ),
      options: [
        BilingualText(hi: 'Win + Ctrl + D', en: 'Win + Ctrl + D'),
        BilingualText(hi: 'Win + Shift + D', en: 'Win + Shift + D'),
        BilingualText(hi: 'Ctrl + Alt + N', en: 'Ctrl + Alt + N'),
        BilingualText(hi: 'Alt + Shift + D', en: 'Alt + Shift + D'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Win + Ctrl + D नया वर्चुअल डेस्कटॉप जोड़ता है।',
        en: 'Win + Ctrl + D creates a fresh Virtual Desktop.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q14',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ब्राउज़र में Full Screen मोड चालू या बंद करने की फ़ंक्शन कुंजी क्या है?',
        en: 'Which function key toggles Full Screen mode in web browsers?',
      ),
      options: [
        BilingualText(hi: 'F8', en: 'F8'),
        BilingualText(hi: 'F9', en: 'F9'),
        BilingualText(hi: 'F10', en: 'F10'),
        BilingualText(hi: 'F11', en: 'F11'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Chrome और Edge में F11 फुल-स्क्रीन मोड टॉगल करता है।',
        en: 'F11 toggles full-screen browsing in Chrome and Edge.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q15',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सी एक Modifier Key नहीं है?',
        en: 'Which of the following is NOT a Modifier Key?',
      ),
      options: [
        BilingualText(hi: 'Ctrl', en: 'Ctrl'),
        BilingualText(hi: 'Alt', en: 'Alt'),
        BilingualText(hi: 'Shift', en: 'Shift'),
        BilingualText(hi: 'Enter', en: 'Enter'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Ctrl, Alt, Shift और Win Modifier Keys हैं; Enter स्वतंत्र कमांड कुंजी है।',
        en: 'Ctrl, Alt, Shift, and Win are modifiers; Enter executes actions directly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q16',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'File Explorer में किसी फ़ाइल की Properties (आकार व स्थान) देखने का शॉर्टकट क्या है?',
        en: 'Which shortcut opens the Properties window for a selected file in File Explorer?',
      ),
      options: [
        BilingualText(hi: 'Alt + Enter', en: 'Alt + Enter'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Shift + P', en: 'Shift + P'),
        BilingualText(hi: 'Win + P', en: 'Win + P'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Alt + Enter चयनित आइटम का Properties डायलॉग खोलता है।',
        en: 'Alt + Enter displays file size, type, and location properties.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q17',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'File Explorer रिवीज़न में नया फ़ोल्डर तुरंत बनाने के लिए कौन सी कुंजी दबाएँगे?',
        en: 'For quick File Explorer organization, which shortcut creates a new folder?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'),
        BilingualText(hi: 'Ctrl + Shift + N', en: 'Ctrl + Shift + N'),
        BilingualText(hi: 'Alt + N', en: 'Alt + N'),
        BilingualText(hi: 'Win + N', en: 'Win + N'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + N तुरंत एक New Folder बना देता है।',
        en: 'Ctrl + Shift + N creates a new folder right inside the active directory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q18',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सक्रिय विंडो को बंद करने या डेस्कटॉप पर Shut Down मेनू खोलने का शॉर्टकट क्या है?',
        en: 'Which classic shortcut closes the active window or brings up Shut Down on Desktop?',
      ),
      options: [
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
        BilingualText(hi: 'Ctrl + F4', en: 'Ctrl + F4'),
        BilingualText(hi: 'Shift + F4', en: 'Shift + F4'),
        BilingualText(hi: 'Win + F4', en: 'Win + F4'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Alt + F4 चालू प्रोग्राम को तुरंत बंद करता है।',
        en: 'Alt + F4 closes the active application window.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q19',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किसी भी Windows टेक्स्ट बॉक्स में Emoji पैनल खोलने के लिए क्या दबाते हैं?',
        en: 'Which shortcut opens the Windows Emoji and Symbols picker?',
      ),
      options: [
        BilingualText(hi: 'Win + Period (.)', en: 'Win + Period (.)'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Alt + M', en: 'Alt + M'),
        BilingualText(hi: 'Shift + E', en: 'Shift + E'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Win + . (डॉट) इमोजी और विशेष चिह्नों का पैनल खोलता है।',
        en: 'Win + Period (.) displays emojis, GIFs, and special symbols.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_q20',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'CPU का वह भाग जो जोड़-घटाव और तार्किक तुलनाएँ करता है, क्या कहलाता है?',
        en: 'Which CPU unit performs arithmetic calculations and logical comparisons?',
      ),
      options: [
        BilingualText(hi: 'ALU', en: 'ALU'),
        BilingualText(hi: 'CU', en: 'CU'),
        BilingualText(hi: 'ROM', en: 'ROM'),
        BilingualText(hi: 'PSU', en: 'PSU'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ALU (Arithmetic Logic Unit) सभी गणितीय व तार्किक कार्य करता है।',
        en: 'ALU stands for Arithmetic Logic Unit.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'basic_11_fb1',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '4 Bits मिलकर एक ________ बनाते हैं।',
        en: '4 Bits combine to form one ________.',
      ),
      acceptedAnswers: ['nibble'],
      explanation: BilingualText(
        hi: '4 Bits = 1 Nibble और 8 Bits = 1 Byte।',
        en: '4 Bits equal 1 Nibble; 8 Bits equal 1 Byte.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb2',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows Settings खोलने के लिए ________ शॉर्टकट दबाया जाता है।',
        en: 'Press ________ to open Windows Settings.',
      ),
      acceptedAnswers: ['win+i', 'win + i', 'windows+i', 'windows + i'],
      explanation: BilingualText(
        hi: 'Win + I सीधे Settings ऐप खोलता है।',
        en: 'Win + I launches Windows Settings directly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb3',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Undo के ठीक विपरीत कार्य (Redo) करने का सामान्य शॉर्टकट ________ है।',
        en: 'The common shortcut to Redo an undone action is ________.',
      ),
      acceptedAnswers: ['ctrl+y', 'ctrl + y'],
      explanation: BilingualText(
        hi: 'Ctrl + Z Undo और Ctrl + Y Redo करता है।',
        en: 'Ctrl + Z undoes; Ctrl + Y redoes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb4',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Paint खोलने का Run कमांड ________ है।',
        en: 'The Run command to launch MS Paint is ________.',
      ),
      acceptedAnswers: ['mspaint'],
      explanation: BilingualText(
        hi: 'Win + R में mspaint लिखकर Enter दबाएँ।',
        en: 'Type mspaint in the Run dialog to launch MS Paint.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb5',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Help विंडो खोलने के लिए मानक फ़ंक्शन कुंजी ________ है।',
        en: 'The universal Help function key across programs is ________.',
      ),
      acceptedAnswers: ['f1'],
      explanation: BilingualText(
        hi: 'F1 लगभग सभी प्रोग्रामों में Help खोलता है।',
        en: 'F1 invokes Help inside most Windows apps.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb6',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Task View खोलकर सभी विंडोज़ व डेस्कटॉप देखने का शॉर्टकट ________ है।',
        en: 'Press ________ to open Task View and see all open desktops.',
      ),
      acceptedAnswers: ['win+tab', 'win + tab', 'windows+tab', 'windows + tab'],
      explanation: BilingualText(
        hi: 'Win + Tab से Task View खुलता है।',
        en: 'Win + Tab opens the Task View overview.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb7',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'वर्तमान लाइन के बिल्कुल अंत में जाने की कुंजी ________ है।',
        en: 'The key that jumps to the end of the current line is ________.',
      ),
      acceptedAnswers: ['end'],
      explanation: BilingualText(
        hi: 'Home शुरुआत और End अंत में ले जाता है।',
        en: 'End moves the cursor to the line ending.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb8',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'RAM एक ________ (अस्थायी) मेमोरी होती है।',
        en: 'RAM is a ________ type of temporary working memory.',
      ),
      acceptedAnswers: ['volatile'],
      explanation: BilingualText(
        hi: 'बिजली बंद होते ही RAM का डेटा मिट जाता है।',
        en: 'RAM loses its contents when power is turned off.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb9',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Run डायलॉग बॉक्स खोलने के लिए ________ दबाया जाता है।',
        en: 'Press ________ to open the Windows Run dialog box.',
      ),
      acceptedAnswers: ['win+r', 'win + r', 'windows+r', 'windows + r'],
      explanation: BilingualText(
        hi: 'Win + R से notepad, mspaint, winword, calc तेज़ी से खुलते हैं।',
        en: 'Win + R opens the Run box for launching utilities rapidly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_fb10',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर में डेटा प्रोसेस करने वाले मुख्य चक्र का नाम ________ है।',
        en: 'The core Input → Process → Output cycle is abbreviated as ________.',
      ),
      acceptedAnswers: ['ipo'],
      explanation: BilingualText(
        hi: 'IPO = Input, Process, Output।',
        en: 'IPO stands for Input, Process, Output.',
      ),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'basic_11_tf1',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Win + E दबाने से Microsoft Edge ब्राउज़र खुलता है।',
        en: 'Pressing Win + E launches the Microsoft Edge browser.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Win + E File Explorer खोलता है, Edge नहीं।',
        en: 'False — Win + E launches File Explorer.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf2',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Shift + Delete से हटाई गई फ़ाइल सामान्य रूप से Recycle Bin में नहीं जाती।',
        en: 'Files deleted using Shift + Delete bypass the Recycle Bin.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह स्थायी रूप से डिलीट करती है।',
        en: 'True — Shift + Delete permanently removes items.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf3',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Ctrl + Home दबाने से कर्सर पूरे डॉक्यूमेंट के अंतिम अंत (Bottom) में चला जाता है।',
        en: 'Pressing Ctrl + Home jumps the cursor to the very bottom of a document.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Ctrl + Home सबसे ऊपर (Top) और Ctrl + End सबसे नीचे ले जाता है।',
        en: 'False — Ctrl + Home jumps to the top; Ctrl + End jumps to the bottom.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf4',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Alt + F4 किसी भी सक्रिय विंडो को बंद करने के लिए उपयोग किया जाता है।',
        en: 'Alt + F4 is used to close the currently active window.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — डेस्कटॉप पर इसे दबाने से Shut Down विकल्प खुलता है।',
        en: 'True — on the empty Desktop it also opens the Shut Down dialog.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf5',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'SSD पारंपरिक हार्ड डिस्क (HDD) से धीमी होती है।',
        en: 'An SSD is slower than a traditional spinning HDD.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — SSD में कोई घूमने वाला भाग नहीं होता और यह HDD से कई गुना तेज़ है।',
        en: 'False — SSDs have no moving platters and are dramatically faster than HDDs.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf6',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Windows में F2 कुंजी चयनित फ़ाइल या फ़ोल्डर को Rename करने के काम आती है।',
        en: 'The F2 key renames a selected file or folder in Windows.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह File Explorer में समय बचाने वाला प्रमुख शॉर्टकट है।',
        en: 'True — F2 is the standard rename shortcut in Windows.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf7',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Office में F12 कुंजी Print डायलॉग बॉक्स खोलती है।',
        en: 'Pressing F12 inside MS Office opens the Print dialog.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — F12 Save As खोलता है; Print के लिए Ctrl + P दबाते हैं।',
        en: 'False — F12 opens Save As; Ctrl + P opens Print.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf8',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Win + Left या Right Arrow से दो विंडोज़ को एक स्क्रीन पर आधा-आधा रखा जा सकता है।',
        en: 'Win + Left/Right Arrow snaps two windows side-by-side on one screen.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इससे नोट्स पढ़ते हुए टाइप करना बहुत आसान हो जाता है।',
        en: 'True — Window Snap boosts side-by-side study and editing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf9',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ROM एक अस्थायी (Volatile) मेमोरी है।',
        en: 'ROM is a volatile (temporary) memory.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — ROM स्थायी (non-volatile) होती है; RAM अस्थायी है।',
        en: 'False — ROM is non-volatile; RAM is volatile.',
      ),
    ),
    ExamQuestion(
      id: 'basic_11_tf10',
      courseId: 'basic',
      chapterId: 'basic_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Win + Shift + S स्क्रीन के किसी भी चुने हुए भाग का स्क्रीनशॉट लेने की सुविधा देता है।',
        en: 'Win + Shift + S lets you capture a selected region screenshot in Windows.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Snipping Tool का ओवरले तुरंत खुलता है।',
        en: 'True — it launches the built-in Snipping Tool overlay.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. Modifier Keys क्या होती हैं? इनके नाम लिखिए।',
        en: '1. What are Modifier Keys? Name them.',
      ),
      answer: BilingualText(
        hi: 'Modifier Keys वे सहायक कुंजियाँ हैं जो अन्य कुंजियों के साथ दबने पर विशेष कमांड सक्रिय करती हैं। मुख्य नाम: Ctrl, Alt, Shift और Windows Key (Win)।',
        en: 'Modifier Keys alter the function of other keys when pressed together. The four main ones are Ctrl, Alt, Shift, and Windows Key (Win).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. कंप्यूटर की मेमोरी इकाइयों को बढ़ते क्रम में Bit से TB तक लिखिए।',
        en: '2. Write computer memory units in ascending order from Bit to TB.',
      ),
      answer: BilingualText(
        hi: 'Bit → Nibble (4 Bits) → Byte (8 Bits) → KB (1024 Bytes) → MB (1024 KB) → GB (1024 MB) → TB (1024 GB)।',
        en: 'Bit → Nibble (4 Bits) → Byte (8 Bits) → KB (1024 Bytes) → MB (1024 KB) → GB (1024 MB) → TB (1024 GB).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. Win + D, Win + E, Win + L और Win + I के कार्य लिखिए।',
        en: '3. State the actions of Win + D, Win + E, Win + L, and Win + I.',
      ),
      answer: BilingualText(
        hi: 'Win + D: Desktop दिखाना/छिपाना। Win + E: File Explorer खोलना। Win + L: कंप्यूटर स्क्रीन लॉक करना। Win + I: Windows Settings खोलना।',
        en: 'Win + D: Show/Hide Desktop. Win + E: Open File Explorer. Win + L: Lock screen. Win + I: Open Windows Settings.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. साधारण Delete और Shift + Delete में क्या अंतर है?',
        en: '4. Differentiate between Delete and Shift + Delete.',
      ),
      answer: BilingualText(
        hi: 'Delete फ़ाइल को Recycle Bin में रखता है जहाँ से उसे वापस लाया जा सकता है। Shift + Delete Recycle Bin को छोड़कर फ़ाइल को सीधे स्थायी रूप से हटा देता है।',
        en: 'Delete moves files to the Recycle Bin so they can be restored. Shift + Delete bypasses the Recycle Bin and deletes them permanently.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. Win + V (Clipboard History) क्यों उपयोगी है?',
        en: '5. Why is Win + V (Clipboard History) useful?',
      ),
      answer: BilingualText(
        hi: 'सामान्य Ctrl + V केवल अंतिम Copy किया गया आइटम पेस्ट करता है, जबकि Win + V पिछले कई कॉपी आइटम्स की सूची दिखाता है जिससे कोई भी पुराना टेक्स्ट दोबारा पेस्ट किया जा सकता है।',
        en: 'Plain Ctrl + V pastes only the latest copied item, while Win + V lets you pick and re-paste from multiple recent copied items.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. हैंग हो चुके प्रोग्राम को Task Manager से कैसे बंद करते हैं?',
        en: '6. How do you close a frozen app via Task Manager?',
      ),
      answer: BilingualText(
        hi: 'Ctrl + Shift + Esc दबाकर Task Manager खोलें, अटके हुए (Not Responding) प्रोग्राम को चुनें और "End task" पर क्लिक करें।',
        en: 'Press Ctrl + Shift + Esc to open Task Manager, select the unresponsive application, and click "End task".',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. Home/End और Ctrl + Home/End में अंतर बताइए।',
        en: '7. Distinguish between Home/End and Ctrl + Home/End.',
      ),
      answer: BilingualText(
        hi: 'Home/End कर्सर को वर्तमान लाइन की शुरुआत या अंत में ले जाता है। Ctrl + Home/End पूरे डॉक्यूमेंट के सबसे ऊपर या सबसे नीचे ले जाता है।',
        en: 'Home/End jumps to the start or end of the current line. Ctrl + Home/End jumps to the very top or bottom of the entire document.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. MS Paint, Notepad और MS Word के Run कमांड व एक्सटेंशन लिखिए।',
        en: '8. Write the Run commands and default extensions for Paint, Notepad, and MS Word.',
      ),
      answer: BilingualText(
        hi: 'MS Paint: mspaint (.png/.jpg/.bmp) | Notepad: notepad (.txt) | MS Word: winword (.docx)।',
        en: 'MS Paint: mspaint (.png/.jpg/.bmp) | Notepad: notepad (.txt) | MS Word: winword (.docx).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. Virtual Desktop क्या होता है और इसका लाभ क्या है?',
        en: '9. What is a Virtual Desktop and what is its benefit?',
      ),
      answer: BilingualText(
        hi: 'Virtual Desktop (Win + Ctrl + D) एक ही मॉनिटर पर कई अलग कार्यक्षेत्र बनाने देता है, जिससे पढ़ाई और ऑफिस के खुले ऐप्स आपस में उलझते नहीं।',
        en: 'A Virtual Desktop (Win + Ctrl + D) creates extra workspaces on one screen so study and work apps stay neatly separated.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. फ़ाइल का नाम रखने की दो अच्छी आदतें लिखिए।',
        en: '10. Write two good habits for naming computer files.',
      ),
      answer: BilingualText(
        hi: '(1) स्पष्ट व अर्थपूर्ण नाम रखें जैसे Project_Report_2026.docx। (2) Desktop पर ढेर न लगाकर Documents में विषय के अनुसार फ़ोल्डर बनाएँ।',
        en: '(1) Choose descriptive filenames like Project_Report_2026.docx. (2) Group files into subject folders inside Documents rather than cluttering the Desktop.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. Basic Computer Course के अध्याय 1 से 10 तक के मुख्य स्तंभों (IPO, Hardware/Software, Memory, OS, Apps, Internet, Security) का समेकित पुनरावलोकन लिखिए।',
        en: '1. Write an integrated summary reviewing Chapters 1–10 (IPO, Hardware/Software, Memory, OS, Apps, Internet, Security).',
      ),
      outlineAnswer: BilingualText(
        hi: '- अध्याय 1–2 (मूल सिद्धांत): IPO चक्र, CPU (ALU, CU, Registers), Hardware बनाम Software, सिस्टम व एप्लिकेशन सॉफ़्टवेयर।\n- अध्याय 3–4 (I/O व मेमोरी): इनपुट (Keyboard, Mouse, Scanner), आउटपुट (Monitor, Printer), RAM (अस्थायी) बनाम ROM (स्थायी), SSD बनाम HDD, Bit→TB माप।\n- अध्याय 5–6 (Windows व Paint): Desktop, File Explorer, Recycle Bin, और MS Paint चित्रकला (.png/.jpg)।\n- अध्याय 7–8 (Notepad व MS Word): प्लेन टेक्स्ट (.txt, UTF-8, .LOG) और प्रोफ़ेशनल वर्ड प्रोसेसिंग (.docx, Alignment, Tables, Page Setup, Mail Merge)।\n- अध्याय 9–10 (इंटरनेट, ईमेल व सुरक्षा): Browser बनाम Search Engine, URL/HTTPS, To/Cc/Bcc, SMTP/IMAP, मैलवेयर से बचाव, 2FA, 3-2-1 बैकअप और 1930 हेल्पलाइन।',
        en: '- Ch 1–2 (Fundamentals): IPO cycle, CPU (ALU, CU, Registers), Hardware vs Software, System vs Application software.\n- Ch 3–4 (I/O & Memory): Input/Output devices, RAM (volatile) vs ROM (non-volatile), SSD vs HDD, Bit to TB units.\n- Ch 5–6 (Windows & Paint): Desktop, File Explorer, Recycle Bin, and MS Paint graphics (.png/.jpg).\n- Ch 7–8 (Notepad & Word): Plain text (.txt, UTF-8, .LOG) and rich formatting (.docx, tables, layout, Mail Merge).\n- Ch 9–10 (Internet, Email & Safety): Browser vs Search Engine, URL/HTTPS, To/Cc/Bcc, SMTP/IMAP, malware defense, 2FA, 3-2-1 backups, and 1930 helpline.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. Windows और File Explorer के कोई 10 सबसे उपयोगी कीबोर्ड शॉर्टकट्स और उनके कार्य लिखिए।',
        en: '2. List any 10 highly useful Windows and File Explorer keyboard shortcuts with their actions.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Win + D — Desktop दिखाना/छिपाना।\n2. Win + E — File Explorer खोलना।\n3. Win + L — स्क्रीन तुरंत लॉक करना।\n4. Win + I — Windows Settings खोलना।\n5. Win + R — Run डायलॉग खोलना।\n6. Win + V — Clipboard History खोलना।\n7. Win + Shift + S — Custom Screenshot लेना।\n8. Ctrl + Shift + Esc — सीधे Task Manager खोलना।\n9. Ctrl + Shift + N — New Folder बनाना।\n10. F2 — फ़ाइल/फ़ोल्डर Rename करना (अथवा Shift + Delete स्थायी डिलीट)।',
        en: '1. Win + D — Toggle Desktop view.\n2. Win + E — Open File Explorer.\n3. Win + L — Lock PC screen immediately.\n4. Win + I — Open Windows Settings.\n5. Win + R — Launch Run dialog.\n6. Win + V — Open Clipboard History.\n7. Win + Shift + S — Capture region screenshot.\n8. Ctrl + Shift + Esc — Open Task Manager directly.\n9. Ctrl + Shift + N — Create New Folder.\n10. F2 — Rename selected file/folder (bonus: Shift + Delete for permanent delete).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. Function Keys (F1, F2, F3, F4, F5, F7, F11, F12) के मानक उपयोग उदाहरण सहित लिखिए।',
        en: '3. Explain the standard uses of Function Keys (F1, F2, F3, F4, F5, F7, F11, F12) with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '- F1: लगभग हर ऐप में Help विंडो खोलता है।\n- F2: Windows में फ़ाइल या फ़ोल्डर का नाम बदलता (Rename) है।\n- F3: फ़ाइल सर्च या Notepad में Find Next करता है।\n- F4 (Alt + F4): सक्रिय प्रोग्राम बंद करता है; File Explorer में Address Bar पर ले जाता है।\n- F5: Windows/Browser Refresh और Notepad में वर्तमान Time/Date डालता है।\n- F7: MS Word में Spelling & Grammar चेक चलाता है।\n- F11: वेब ब्राउज़र में Full Screen टॉगल करता है।\n- F12: MS Word/Office में Save As डायलॉग खोलता है।',
        en: '- F1: Opens Help across most software.\n- F2: Renames selected files/folders in Windows.\n- F3: Activates Search or Find Next in Notepad.\n- F4 (Alt + F4): Closes active window; plain F4 focuses File Explorer Address Bar.\n- F5: Refreshes Desktop/Browser; inserts Time/Date in Notepad.\n- F7: Launches Spelling & Grammar check in MS Word.\n- F11: Toggles Full Screen mode in browsers.\n- F12: Opens Save As dialog inside MS Office.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. बिना माउस टेक्स्ट एडिटिंग और चयन के शॉर्टकट्स समझाते हुए बताइए कि वे कार्यगति कैसे बढ़ाते हैं।',
        en: '4. Explain keyboard-only text navigation and selection shortcuts and how they improve typing speed.',
      ),
      outlineAnswer: BilingualText(
        hi: 'हाथ को बार-बार कीबोर्ड से हटाकर माउस तक ले जाने में हर बार 1–2 सेकंड खर्च होते हैं। मुख्य शॉर्टकट्स:\n- Ctrl + Left/Right: शब्द-दर-शब्द कर्सर मूव।\n- Ctrl + Shift + Left/Right: शब्द-दर-शब्द सिलेक्शन।\n- Home / End: लाइन की शुरुआत या अंत।\n- Ctrl + Home / Ctrl + End: पूरे दस्तावेज़ का आरंभ या अंत।\n- Ctrl + Backspace: पिछला पूरा शब्द मिटाना।\n- Ctrl + A / X / C / V / Z / Y: पूरा सिलेक्शन, मूव, कॉपी, पेस्ट, अनडू व रीडू।\nनियमित अभ्यास से टाइपिंग और संपादन गति आसानी से दोगुनी हो जाती है।',
        en: 'Moving your hand repeatedly between keyboard and mouse wastes seconds every minute. Essential combos:\n- Ctrl + Left/Right: Jump word-by-word.\n- Ctrl + Shift + Left/Right: Select text word-by-word.\n- Home / End: Jump to line start or end.\n- Ctrl + Home / End: Jump to top or bottom of document.\n- Ctrl + Backspace: Erase the previous word in one stroke.\n- Ctrl + A / X / C / V / Z / Y: Select All, Cut, Copy, Paste, Undo, Redo.\nConsistent practice easily doubles editing efficiency.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. एक शुरुआती कंप्यूटर ऑपरेटर के लिए दैनिक कार्यस्थल पर 5 स्वर्णिम उत्पादकता और समस्या-समाधान आदतों का वर्णन कीजिए।',
        en: '5. Describe five golden productivity and troubleshooting habits for a beginner computer operator.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. व्यवस्थित फ़ाइल प्रबंधन: विषय/तारीख के अनुसार Documents में स्पष्ट फ़ोल्डर और अर्थपूर्ण नाम रखें; Desktop साफ़ रखें।\n2. निरंतर सेव व बैकअप: हर 2–3 मिनट में Ctrl + S दबाएँ और 3-2-1 नियम से बैकअप रखें।\n3. मल्टीटास्किंग मास्टरी: Window Snap (Win + Left/Right), Alt + Tab और Virtual Desktop (Win + Ctrl + D) से साफ़ कार्यक्षेत्र रखें।\n4. सुरक्षित हैंग समाधान: ऐप अटकने पर पावर बटन न दबाएँ; Ctrl + Shift + Esc से Task Manager खोलकर End Task करें।\n5. क्रमिक अभ्यास व सुरक्षा: रोज़ 2 नए शॉर्टकट अपनाएँ और सीट छोड़ते समय हमेशा Win + L से स्क्रीन लॉक करें।',
        en: '1. Clean File Structure: Organize work inside Documents using clear folders and descriptive names instead of cluttering Desktop.\n2. Save & Back Up: Press Ctrl + S every 2–3 minutes and follow the 3-2-1 backup habit.\n3. Clean Multitasking: Use Window Snap, Alt + Tab, and Virtual Desktops to stay focused.\n4. Safe Freeze Handling: Avoid hard power-offs; use Ctrl + Shift + Esc → Task Manager → End task.\n5. Daily Growth & Security: Adopt 2 new shortcuts daily and always lock your screen using Win + L when stepping away.',
      ),
    ),
  ],
);
