import '../../../models/course_models.dart';

const Chapter basicCh05 = Chapter(
  id: 'basic_5',
  courseId: 'basic',
  number: 5,
  title: BilingualText(
    hi: 'ऑपरेटिंग सिस्टम और Windows',
    en: 'Operating System & Windows Basics',
  ),
  summary: BilingualText(
    hi: 'ऑपरेटिंग सिस्टम के कार्य व प्रकार, CLI बनाम GUI, Windows डेस्कटॉप, फाइल/फोल्डर, Recycle Bin, Settings, शॉर्टकट और सुरक्षित Shut Down।',
    en: 'OS functions & types, CLI vs GUI, Windows desktop, files & folders, Recycle Bin, Settings, utilities, shortcuts, and power options.',
  ),
  introduction: BilingualText(
    hi: 'ऑपरेटिंग सिस्टम (OS) किसी भी कंप्यूटर या स्मार्टफोन का सबसे महत्वपूर्ण सिस्टम सॉफ्टवेयर है। बिना OS के कंप्यूटर हार्डवेयर सिर्फ बिजली से चलने वाले पुर्जों का ढेर है। इस अध्याय में हम समझेंगे कि OS उपयोगकर्ता और हार्डवेयर के बीच सेतु की तरह कैसे काम करता है, और विश्व के सबसे लोकप्रिय डेस्कटॉप ऑपरेटिंग सिस्टम Windows में डेस्कटॉप, फाइल, फोल्डर, Recycle Bin व प्रमुख टूल्स का उपयोग कैसे करते हैं।',
    en: 'The operating system (OS) is the most essential system software on any computer or smartphone. Without an OS, hardware is simply a silent collection of electronic parts. In this chapter, we learn how an OS bridges users and hardware, compare CLI and GUI interfaces, and master everyday Windows skills — including the desktop, files, folders, File Explorer, Recycle Bin, and core utilities.',
    simpleHi: 'अब मजेदार हिस्सा शुरू होता है — कंप्यूटर असल में चलाना! जैसे फोन में Android या iPhone में iOS होता है, वैसे ही कंप्यूटर में Windows ऑपरेटिंग सिस्टम होता है। इस चैप्टर में हम साथ-साथ स्टेप-बाय-स्टेप सीखेंगे कि Desktop क्या है, File और Folder कैसे बनाते-सजाते हैं, गलती से डिलीट हुई फाइल Recycle Bin से वापस कैसे लाएं, और Windows के छोटे-बड़े शॉर्टकट कैसे काम आते हैं।',
    simpleEn: 'Now for the fun hands-on part — actually using a computer! Just as your phone runs Android or iOS, most PCs run Windows. Step by step, we will explore the Desktop, organize Files and Folders, rescue deleted files from the Recycle Bin, and learn handy everyday Windows tricks and shortcuts.',
  ),
  durationMinutes: 85,
  notes: [
    NoteSection(
      id: 'basic_5_n1',
      tag: BilingualText(hi: 'OS परिचय', en: 'OS Concept'),
      heading: BilingualText(
        hi: '1. ऑपरेटिंग सिस्टम (OS) क्या है?',
        en: '1. What is an Operating System (OS)?',
      ),
      content: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम (OS) एक मुख्य सिस्टम सॉफ्टवेयर है जो कंप्यूटर के सभी हार्डवेयर और एप्लीकेशन प्रोग्रामों को नियंत्रित करता है। यह उपयोगकर्ता और कंप्यूटर हार्डवेयर के बीच एक मध्यस्थ (Interface) के रूप में काम करता है। Windows, macOS, Linux, Android और iOS आज के सबसे लोकप्रिय ऑपरेटिंग सिस्टम हैं।',
        en: 'An operating system (OS) is core system software that manages all computer hardware and application programs. It acts as an intermediary interface between the user and the machine. Microsoft Windows, macOS, Linux, Android, and iOS are among the most popular operating systems today.',
        simpleHi: 'ऑपरेटिंग सिस्टम (OS) आपके कंप्यूटर का असली बॉस है! जब आप माउस हिलाते हैं या कोई ऐप खोलते हैं, तो OS ही पीछे से सारी बात हार्डवेयर को समझाता है। इसके बिना कंप्यूटर बस खाली डिब्बा है। Windows, Linux, macOS, Android और iOS — ये सब OS के ही अलग-अलग नाम हैं।',
        simpleEn: 'The Operating System (OS) is the friendly boss of your computer! Whenever you click an icon or open an app, the OS tells the hardware what to do behind the scenes. Windows, macOS, Linux, Android, and iOS are the most popular operating systems you see today.',
      ),
      example: BilingualText(
        hi: 'एक स्कूल के प्रधानाचार्य की तरह OS सभी शिक्षकों (ऐप्स) और संसाधनों (हार्डवेयर) का सही तालमेल बनाए रखता है।',
        en: 'Like a school principal, an OS coordinates teachers (apps) and classrooms (hardware) so everything runs smoothly.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n2',
      tag: BilingualText(hi: 'मुख्य कार्य', en: 'Core Functions'),
      heading: BilingualText(
        hi: '2. ऑपरेटिंग सिस्टम के प्रमुख कार्य',
        en: '2. Core Functions of an Operating System',
      ),
      content: BilingualText(
        hi: 'एक आधुनिक OS पीछे रहकर लगातार कई महत्वपूर्ण कार्य संभालता है। जब आप एक साथ गाना सुनते हैं, फाइल डाउनलोड करते हैं और नोट्स लिखते हैं, तो OS ही CPU का समय, RAM की जगह, प्रिंटर जैसे उपकरणों की पहुंच और फाइलों की सुरक्षा का बंटवारा बिना टकराव के करता है।',
        en: 'A modern OS quietly handles dozens of vital duties behind the scenes. While you play music, download a file, and type notes together, the OS divides CPU time, allocates RAM, controls printers and storage, and enforces file security without conflicts.',
        simpleHi: 'सोचिए आप एक साथ गाना सुन रहे हैं, टाइप कर रहे हैं और नेट से फाइल भी डाउनलोड हो रही है — सब कुछ आराम से कैसे चल रहा है? इसका क्रेडिट OS को जाता है! वही हर ऐप को बारी-बारी CPU और RAM देता है, आपकी फाइलें सही जगह रखता है, प्रिंटर चलवाता है और पासवर्ड से सुरक्षा भी करता है।',
        simpleEn: 'Ever wonder how you can listen to music, type notes, and download a file all at once without chaos? That is your OS juggling behind the scenes — giving each app CPU time and RAM, keeping files organized, running printers, and guarding your login password.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Process Management: चलने वाले प्रोग्रामों को CPU समय बांटना।',
          en: 'Process Management: Schedules CPU time across running apps.',
        ),
        BilingualText(
          hi: 'Memory Management: प्रत्येक ऐप को RAM में सुरक्षित स्थान देना व खाली करना।',
          en: 'Memory Management: Allocates and frees RAM safely for each program.',
        ),
        BilingualText(
          hi: 'File Management: फाइलों व फोल्डरों को ड्राइव पर व्यवस्थित रखना।',
          en: 'File Management: Organizes files and folders cleanly on storage drives.',
        ),
        BilingualText(
          hi: 'Device Management: ड्राइवरों के माध्यम से कीबोर्ड, माउस, प्रिंटर चलाना।',
          en: 'Device Management: Coordinates peripherals via device drivers.',
        ),
        BilingualText(
          hi: 'Security & UI: पासवर्ड सुरक्षा और आसान ग्राफिकल इंटरफेस प्रदान करना।',
          en: 'Security & UI: Enforces login protection and presents a clear interface.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_5_n3',
      tag: BilingualText(hi: 'OS के प्रकार', en: 'Types of OS'),
      heading: BilingualText(
        hi: '3. ऑपरेटिंग सिस्टम के प्रमुख प्रकार',
        en: '3. Major Types of Operating Systems',
      ),
      content: BilingualText(
        hi: 'उपयोग और क्षमता के अनुसार OS विभिन्न प्रकार के होते हैं। मल्टी-टास्किंग OS (जैसे Windows) एक समय में कई ऐप चलाने देता है। मल्टी-यूज़र OS (जैसे Linux सर्वर) एक साथ अनेक उपयोगकर्ताओं को संसाधन देता है। रियल-टाइम OS (RTOS) हवाई जहाज या मेडिकल मशीनों में सटीक तुरंत प्रतिक्रिया देता है। मोबाइल OS (Android, iOS) टचस्क्रीन और बैटरी बचत हेतु बने हैं।',
        en: 'Operating systems vary based on purpose. Multitasking OSs (like Windows) run several apps simultaneously. Multi-user OSs (like Linux servers) serve many accounts together. Real-Time OSs (RTOS) respond instantaneously for medical devices and aviation. Mobile OSs (Android, iOS) optimize for touchscreens and battery life.',
        simpleHi: 'अलग-अलग काम के लिए अलग OS होते हैं। आपके लैपटॉप वाला Windows एक साथ कई काम (Multitasking) कराता है। बड़े ऑफिस सर्वर पर Linux (Multi-user) एक साथ कई लोगों को जोड़ता है। अस्पताल या हवाई जहाज में तुरंत काम करने वाला Real-Time OS लगता है। और आपके फोन में बैटरी बचाने वाला Mobile OS (Android/iOS) चलता है।',
        simpleEn: 'Different devices need different OS styles: Windows handles multiple apps at once (Multitasking), Linux servers serve many people together (Multi-user), planes and medical gear use instant Real-Time OSs, and smartphones run touch-friendly Mobile OSs like Android and iOS.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n4',
      tag: BilingualText(hi: 'इंटरफेस', en: 'CLI vs GUI'),
      heading: BilingualText(
        hi: '4. CLI बनाम GUI यूजर इंटरफेस',
        en: '4. CLI vs GUI User Interfaces',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर को कमांड देने के दो मुख्य तरीके हैं। CLI (Command Line Interface) में उपयोगकर्ता कीबोर्ड से टेक्स्ट कमांड टाइप करता है (जैसे MS-DOS, Command Prompt)। वहीं GUI (Graphical User Interface) में आइकन, मेन्यू, बटन और माउस क्लिक की मदद से काम होता है (जैसे Windows), जिसे शुरुआती व्यक्ति भी मिनटों में सीख सकता है।',
        en: 'Users interact with an OS through two primary interface styles. A CLI (Command Line Interface) requires typing exact text commands (e.g., MS-DOS, Command Prompt). A GUI (Graphical User Interface) displays visual windows, icons, menus, and buttons controlled with a mouse (e.g., Windows), making computing friendly for beginners.',
        simpleHi: 'कंप्यूटर से बात करने के दो रास्ते हैं! CLI में सिर्फ काली स्क्रीन पर कमांड टाइप करके काम करना पड़ता था (जैसे पुराना DOS) — याद करना मुश्किल! और GUI (जैसे Windows) में साफ-सुथरे आइकन, बटन और फोटो दिखते हैं — बस माउस से क्लिक करो और काम हो जाए। इसीलिए GUI सीखना सबसे आसान है!',
        simpleEn: 'There are two ways to tell a PC what to do: CLI means typing exact text commands on a plain screen (tricky for beginners!). GUI (like Windows) gives you colorful icons, buttons, and menus you just click with a mouse — super easy to pick up in minutes!',
      ),
    ),
    NoteSection(
      id: 'basic_5_n5',
      tag: BilingualText(hi: 'Windows परिचय', en: 'Windows Desktop'),
      heading: BilingualText(
        hi: '5. Windows डेस्कटॉप के मुख्य भाग',
        en: '5. Key Elements of the Windows Desktop',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर बूट होने के बाद पहली मुख्य स्क्रीन को डेस्कटॉप (Desktop) कहते हैं। इसकी पृष्ठभूमि पर लगी तस्वीर वॉलपेपर (Wallpaper) है। बाईं ओर मौजूद छोटे चित्र आइकन (Icons) हैं जो फाइलों या ऐप्स के शॉर्टकट हैं। नीचे की लंबी पट्टी टास्कबार (Taskbar) कहलाती है, जिस पर Start बटन, सर्च बॉक्स, खुले ऐप्स और दाईं ओर घड़ी/वॉल्यूम/वाई-फाई (Notification Area / System Tray) होते हैं।',
        en: 'The primary screen shown after Windows finishes booting is the Desktop. Its background image is called the wallpaper. The small labeled symbols are icons linking to apps, files, or folders. Along the bottom runs the Taskbar holding the Start button, search bar, pinned/open apps, and the Notification Area (System Tray) showing clock, Wi-Fi, battery, and volume.',
        simpleHi: 'कंप्यूटर खुलते ही जो पहली स्क्रीन दिखे, वही Desktop है! पीछे वाली फोटो को Wallpaper, छोटे-छोटे बटन वाले चित्रों को Icons, और नीचे वाली लंबी पट्टी को Taskbar कहते हैं। Taskbar के बाईं ओर Start बटन (जहां से सारे ऐप्स खुलते हैं) और दाईं ओर घड़ी, Wi-Fi व वॉल्यूम का निशान होता है।',
        simpleEn: 'The first screen after turning on your PC is your Desktop. The pretty background photo is Wallpaper, the tiny clickable shortcuts are Icons, and the strip along the bottom is the Taskbar — with the Start button to open apps and the clock, Wi-Fi, and volume icons tucked on the right.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n6',
      tag: BilingualText(hi: 'फाइल प्रबंधन', en: 'Files & Folders'),
      heading: BilingualText(
        hi: '6. फाइल, फोल्डर और फाइल एक्सटेंशन',
        en: '6. Files, Folders, and File Extensions',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर में हर दस्तावेज, फोटो, गीत या वीडियो एक "फाइल" के रूप में सेव होता है। संबंधित फाइलों को व्यवस्थित रखने के लिए बनाए गए डिजिटल डिब्बे को "फोल्डर" (या डायरेक्टरी) कहते हैं। किसी फाइल के नाम के अंत में डॉट (.) के बाद लगे छोटे अक्षर फाइल एक्सटेंशन कहलाते हैं, जो बताते हैं कि फाइल किस प्रकार की है।',
        en: 'Every document, photo, song, or video is saved as a "file". A "folder" (directory) works like a digital container keeping related files neatly grouped. The short letters after the dot at the end of a filename form its file extension, telling Windows which app opens it.',
        simpleHi: 'जैसे आप कागज के पन्ने अलग-अलग लिफाफे या फाइल बॉक्स में सजाकर रखते हैं, वैसे ही कंप्यूटर में हर फोटो/लेटर एक File है और उन्हें रखने वाला डिब्बा Folder है। नाम के आखिर में डॉट (.) के बाद वाले अक्षर (जैसे .jpg, .pdf, .docx) Extension कहलाते हैं — इन्हीं से Windows समझता है कि फाइल फोटो है, PDF है या Word डॉक्यूमेंट!',
        simpleEn: 'Just like putting papers neatly inside a labeled box, each photo or letter is a File, and the container holding them together is a Folder. The short letters after the dot (like .jpg, .pdf, or .docx) are File Extensions — telling Windows which app should open that file!',
      ),
      keyPoints: [
        BilingualText(
          hi: '.txt — साधारण टेक्स्ट फाइल (Notepad) | .docx — MS Word दस्तावेज।',
          en: '.txt — plain text (Notepad) | .docx — MS Word document.',
        ),
        BilingualText(
          hi: '.xlsx — Excel स्प्रेडशीट | .pptx — PowerPoint प्रेजेंटेशन।',
          en: '.xlsx — Excel spreadsheet | .pptx — PowerPoint presentation.',
        ),
        BilingualText(
          hi: '.jpg / .png — छवि (Image) | .mp3 — ऑडियो | .mp4 — वीडियो | .pdf — PDF दस्तावेज।',
          en: '.jpg / .png — image | .mp3 — audio | .mp4 — video | .pdf — PDF document.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_5_n7',
      tag: BilingualText(hi: 'File Explorer', en: 'File Operations'),
      heading: BilingualText(
        hi: '7. File Explorer से फाइल व फोल्डर प्रबंधन',
        en: '7. Managing Files and Folders with File Explorer',
      ),
      content: BilingualText(
        hi: 'File Explorer (शॉर्टकट: Windows + E) Windows का मुख्य फाइल प्रबंधक है। यहां से आप नया फोल्डर बना सकते हैं (Ctrl + Shift + N), नाम बदल सकते हैं (F2), फाइल कॉपी (Ctrl + C), कट/मूव (Ctrl + X), पेस्ट (Ctrl + V), और डिलीट (Delete) कर सकते हैं। नाम रखते समय कुछ विशेष चिह्नों (/ \\ : * ? " < > |) का उपयोग मना है।',
        en: 'File Explorer (shortcut: Windows + E) is Windows\' built-in file manager. Inside it, you can create a new folder (Ctrl + Shift + N), rename (F2), copy (Ctrl + C), move/cut (Ctrl + X), paste (Ctrl + V), and delete files. Windows forbids special characters (/ \\ : * ? " < > |) inside filenames.',
        simpleHi: 'आइए रोज़ काम आने वाले शॉर्टकट याद कर लें! Win + E दबाते ही File Explorer खुल जाता है। अब किसी भी फाइल/फोल्डर पर बस ये दबाएं: Ctrl + Shift + N (नया फोल्डर), F2 (नाम बदलना), Ctrl + C (कॉपी), Ctrl + X (कट/एक जगह से दूसरी जगह ले जाना), और Ctrl + V (पेस्ट)। नाम में / \\ : * ? जैसे चिह्न मत डालिएगा, Windows मना कर देगा।',
        simpleEn: 'Here are the everyday shortcuts you will love: press Win + E to open File Explorer. Inside, hit Ctrl + Shift + N for a new folder, F2 to rename, Ctrl + C to copy, Ctrl + X to move (cut), and Ctrl + V to paste. Just skip symbols like / \\ : * ? in filenames — Windows won\'t allow them!',
      ),
      steps: [
        BilingualText(
          hi: 'नया फोल्डर बनाने के लिए राइट-क्लिक -> New -> Folder चुनें (या Ctrl + Shift + N)।',
          en: 'To create a folder, right-click -> New -> Folder (or press Ctrl + Shift + N).',
        ),
        BilingualText(
          hi: 'फोल्डर का अर्थपूर्ण नाम लिखें (जैसे "Class_Notes") और Enter दबाएं।',
          en: 'Type a clear name (e.g., "Class_Notes") and press Enter.',
        ),
        BilingualText(
          hi: 'कॉपी करने पर मूल फाइल वहीं रहती है; कट/मूव करने पर फाइल नए स्थान पर चली जाती है।',
          en: 'Copy keeps the original file in place; Cut/Move transfers it to the destination.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_5_n8',
      tag: BilingualText(hi: 'रिकवरी', en: 'Recycle Bin'),
      heading: BilingualText(
        hi: '8. Recycle Bin और Permanent Delete',
        en: '8. Recycle Bin and Permanent Deletion',
      ),
      content: BilingualText(
        hi: 'जब आप सामान्य रूप से किसी फाइल को Delete कुंजी से हटाते हैं, तो वह तुरंत नष्ट नहीं होती बल्कि Recycle Bin में चली जाती है। यदि गलती से जरूरी फाइल डिलीट हो जाए, तो Recycle Bin खोलकर उसे Restore (वापस पाना) कर सकते हैं। वहीं Shift + Delete दबाने पर फाइल बिना Recycle Bin में जाए स्थायी रूप से डिलीट हो जाती है।',
        en: 'When you press Delete normally, Windows moves the file into the Recycle Bin instead of erasing it immediately. You can open Recycle Bin and click Restore to recover accidental deletions. However, pressing Shift + Delete bypasses the Recycle Bin and permanently removes the file.',
        simpleHi: 'गलती से कोई फाइल डिलीट हो गई? घबराइए मत! आम Delete दबाने पर फाइल पहले घर के डस्टबिन यानी Recycle Bin में जाती है — उसे खोलकर राइट-क्लिक → Restore दबाइए, फाइल वापस आ जाएगी! हाँ, Shift + Delete सोच-समझकर दबाइएगा, क्योंकि उससे फाइल हमेशा के लिए उड़ जाती है।',
        simpleEn: 'Accidentally deleted an important file? Don\'t panic! Normal Delete drops it into the Recycle Bin — like your desk wastebasket. Open Recycle Bin, right-click the file, and hit Restore to bring it right back. Be careful with Shift + Delete though — that erases it for good!',
      ),
    ),
    NoteSection(
      id: 'basic_5_n9',
      tag: BilingualText(hi: 'नियंत्रण केंद्र', en: 'Settings & Panel'),
      heading: BilingualText(
        hi: '9. Control Panel और Windows Settings ऐप',
        en: '9. Control Panel and the Windows Settings App',
      ),
      content: BilingualText(
        hi: 'Windows को अपनी जरूरत के हिसाब से सेट करने के लिए दो केंद्र हैं: आधुनिक Settings ऐप (Windows + I) और पारंपरिक Control Panel। यहां से आप वॉलपेपर, भाषा, कीबोर्ड, वाई-फाई, ब्लूटूथ, डिस्प्ले ब्राइटनेस, यूजर अकाउंट, तारीख-समय और इंस्टॉल किए गए प्रोग्रामों को जोड़ या हटा सकते हैं।',
        en: 'Windows provides two hubs for customization: the modern Settings app (Windows + I) and the classic Control Panel. From here, you manage wallpapers, language, Wi-Fi, Bluetooth, screen brightness, date/time, user accounts, and installed applications.',
        simpleHi: 'स्क्रीन की चमक कम करनी हो, Wi-Fi जोड़ना हो, वॉलपेपर बदलना हो या कोई ऐप हटाना हो — बस Win + I दबाकर Settings खोल लीजिए! यह बिल्कुल फोन की Settings जैसा आसान है। कुछ पुराने ऑप्शन Control Panel में भी मिलते हैं, जो Start मेन्यू में सर्च करने से खुल जाता है।',
        simpleEn: 'Want to connect Wi-Fi, dim your screen, change wallpaper, or uninstall an app? Just press Win + I to open Settings — it feels just like your phone\'s settings menu! Some classic options also live in Control Panel if you search for it.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n10',
      tag: BilingualText(hi: 'सिस्टम टूल्स', en: 'Built-in Utilities'),
      heading: BilingualText(
        hi: '10. उपयोगी बिल्ट-इन Windows टूल्स',
        en: '10. Helpful Built-in Windows Utilities',
      ),
      content: BilingualText(
        hi: 'Windows में दैनिक कार्य को आसान बनाने वाले कई मुफ्त टूल्स पहले से आते हैं। Task Manager (Ctrl + Shift + Esc) बताता है कि कौन-सा ऐप कितना CPU व RAM ले रहा है और हैंग हुए ऐप को बंद करता है। Snipping Tool से स्क्रीनशॉट लेते हैं। Disk Cleanup अनावश्यक अस्थायी फाइलें हटाकर स्टोरेज खाली करता है।',
        en: 'Windows ships with practical free utilities. Task Manager (Ctrl + Shift + Esc) monitors CPU and RAM usage and closes frozen apps. Snipping Tool (Windows + Shift + S) captures screenshots cleanly. Disk Cleanup removes temporary junk files to reclaim storage space.',
        simpleHi: 'Windows के साथ 3 बड़े काम के मुफ्त टूल मिलते हैं: 1) कोई ऐप हैंग हो जाए तो Ctrl + Shift + Esc दबाकर Task Manager खोलिए और End Task कर दीजिए। 2) स्क्रीन का फोटो (स्क्रीनशॉट) लेना हो तो Win + Shift + S दबाइए (Snipping Tool)। 3) फालतू कचरा फाइलें हटाने के लिए Disk Cleanup चलाइए।',
        simpleEn: 'Three free built-in lifesavers in Windows: 1) App frozen? Press Ctrl + Shift + Esc for Task Manager and hit End Task. 2) Need a screenshot? Press Win + Shift + S (Snipping Tool). 3) Low on space? Run Disk Cleanup to clear temporary junk files.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n11',
      tag: BilingualText(hi: 'सुरक्षा व खाते', en: 'User Accounts'),
      heading: BilingualText(
        hi: '11. यूजर अकाउंट और बेसिक Windows सुरक्षा',
        en: '11. User Accounts and Basic Windows Security',
      ),
      content: BilingualText(
        hi: 'यदि एक ही कंप्यूटर का उपयोग घर या लैब में कई लोग करते हैं, तो अलग-अलग User Accounts बनाना सुरक्षित रहता है ताकि सभी की फाइलें और सेटिंग अलग रहें। Administrator खाता सॉफ्टवेयर इंस्टॉल व सिस्टम सेटिंग बदल सकता है, जबकि Standard खाता सामान्य सुरक्षित उपयोग के लिए होता है। काम छोड़ते समय Windows + L से स्क्रीन लॉक करें।',
        en: 'When multiple people share one PC, separate user accounts keep each person\'s files and preferences private. An Administrator account can install software and alter system settings, while a Standard account offers safer daily access. Press Windows + L whenever stepping away to lock the screen.',
        simpleHi: 'घर में एक ही PC कई लोग चलाते हैं तो अलग-अलग User Account बना लीजिए — सबकी फाइलें और पासवर्ड अलग-अलग सुरक्षित रहेंगे। Administrator अकाउंट को सब कुछ बदलने का हक होता है, जबकि Standard अकाउंट रोज़ के काम के लिए सुरक्षित है। और हां, कुर्सी से उठते समय Win + L दबाकर स्क्रीन लॉक करने की आदत डाल लीजिए!',
        simpleEn: 'Sharing one PC with family or classmates? Separate User Accounts keep everyone\'s files private! Administrator accounts can install apps and change system settings; Standard accounts are safer for everyday work. Always tap Win + L to lock the screen when you step away.',
      ),
    ),
    NoteSection(
      id: 'basic_5_n12',
      tag: BilingualText(hi: 'पावर विकल्प', en: 'Power Options'),
      heading: BilingualText(
        hi: '12. Windows स्विचिंग और पावर विकल्प (Sleep, Restart, Shut Down)',
        en: '12. Window Multitasking and Power Options',
      ),
      content: BilingualText(
        hi: 'खुले हुए ऐप्स के बीच तुरंत बदलने के लिए Alt + Tab दबाएं और सभी विंडो मिनिमाइज कर डेस्कटॉप देखने के लिए Windows + D दबाएं। काम खत्म होने पर सही पावर विकल्प चुनें: Lock (स्क्रीन सुरक्षा), Sleep (कम बिजली में कार्य रोकना ताकि तुरंत वापस आ सकें), Restart (वॉर्म बूट, अपडेट के बाद उपयोगी) और Shut Down (पूर्ण सुरक्षित बंद)।',
        en: 'Switch rapidly between open windows using Alt + Tab, and reveal the desktop immediately with Windows + D. Choose the right power option when pausing or finishing: Lock (secure screen), Sleep (low-power pause preserving open work), Restart (warm boot after updates), and Shut Down (complete safe power off).',
        simpleHi: 'जल्दी काम करना हो तो Alt + Tab से एक ऐप से दूसरे ऐप पर कूदिए, और Win + D दबाकर एक झटके में Desktop देखिए। काम बंद करते समय सही बटन चुनें: थोड़ी देर के लिए उठ रहे हैं तो Lock या Sleep; PC धीमा चल रहा है या अपडेट हुआ है तो Restart; और दिन भर का काम खत्म हो गया तो हमेशा Shut Down!',
        simpleEn: 'Jump between open apps quickly with Alt + Tab, or peek at the Desktop instantly with Win + D. When stepping away, pick the right option: Lock or Sleep for a quick break, Restart if the PC acts sluggish or updates, and Shut Down when you are completely done for the day!',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'ऑपरेटिंग सिस्टम (OS)', en: 'Operating System (OS)'),
      definition: BilingualText(
        hi: 'मुख्य सिस्टम सॉफ्टवेयर जो हार्डवेयर संसाधनों का प्रबंधन करता है और ऐप्स को चलाने का मंच देता है।',
        en: 'Core system software managing hardware resources and providing a platform for apps.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'GUI', en: 'GUI'),
      definition: BilingualText(
        hi: 'Graphical User Interface — आइकन, विंडो और माउस क्लिक पर आधारित सरल इंटरफेस।',
        en: 'Graphical User Interface — visual icons, windows, and menus navigated with a mouse.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'CLI', en: 'CLI'),
      definition: BilingualText(
        hi: 'Command Line Interface — कीबोर्ड से टेक्स्ट कमांड लिखकर कंप्यूटर संचालित करने की विधि।',
        en: 'Command Line Interface — controlling the computer by typing text commands.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'टास्कबार (Taskbar)', en: 'Taskbar'),
      definition: BilingualText(
        hi: 'डेस्कटॉप के निचले हिस्से की पट्टी जिस पर Start बटन, खुले ऐप्स और सिस्टम ट्रे होते हैं।',
        en: 'The bottom bar on Windows showing the Start button, running apps, and system tray.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'फाइल एक्सटेंशन (Extension)', en: 'File Extension'),
      definition: BilingualText(
        hi: 'फाइल नाम के अंत में डॉट के बाद के अक्षर जो उसका प्रकार दर्शाते हैं (जैसे .pdf, .jpg, .docx)।',
        en: 'Letters after the dot in a filename indicating its format (e.g., .pdf, .jpg, .docx).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
      definition: BilingualText(
        hi: 'डिलीट की गई फाइलों का अस्थायी संग्रह स्थान जहां से उन्हें Restore किया जा सकता है।',
        en: 'Temporary holding folder for deleted items so they can be restored if needed.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Task Manager', en: 'Task Manager'),
      definition: BilingualText(
        hi: 'सक्रिय ऐप्स, CPU/RAM उपयोग देखने और अटके प्रोग्राम बंद करने वाला टूल।',
        en: 'Utility displaying running apps, CPU/RAM load, and options to end frozen tasks.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Sleep Mode', en: 'Sleep Mode'),
      definition: BilingualText(
        hi: 'कम बिजली खपत वाली विराम अवस्था जिसमें खुले कार्य सुरक्षित रहते हैं और तुरंत शुरू होते हैं।',
        en: 'Low-power pause keeping open work in RAM for instant wake-up.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'CLI बनाम GUI',
        en: 'CLI vs GUI',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'CLI (Command Line)', en: 'CLI (Command Line)'),
        BilingualText(hi: 'GUI (Graphical)', en: 'GUI (Graphical)'),
      ],
      rows: [
        [
          BilingualText(hi: 'नियंत्रण विधि', en: 'Interaction'),
          BilingualText(hi: 'टेक्स्ट कमांड टाइप करके', en: 'Typing text commands'),
          BilingualText(hi: 'आइकन व माउस क्लिक से', en: 'Icons, menus, and mouse clicks'),
        ],
        [
          BilingualText(hi: 'सीखने में आसानी', en: 'Ease of Use'),
          BilingualText(hi: 'कमांड याद रखने पड़ते हैं', en: 'Requires memorizing commands'),
          BilingualText(hi: 'शुरुआती के लिए बहुत सरल', en: 'Very intuitive for beginners'),
        ],
        [
          BilingualText(hi: 'मेमोरी खपत', en: 'Memory Usage'),
          BilingualText(hi: 'बहुत कम', en: 'Very low'),
          BilingualText(hi: 'तुलनात्मक अधिक', en: 'Moderate to higher'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Examples'),
          BilingualText(hi: 'MS-DOS, Command Prompt', en: 'MS-DOS, Command Prompt'),
          BilingualText(hi: 'Windows, macOS, Android', en: 'Windows, macOS, Android'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Delete बनाम Shift + Delete',
        en: 'Delete vs Shift + Delete',
      ),
      headers: [
        BilingualText(hi: 'क्रिया', en: 'Action'),
        BilingualText(hi: 'Delete कुंजी', en: 'Delete Key'),
        BilingualText(hi: 'Shift + Delete', en: 'Shift + Delete'),
      ],
      rows: [
        [
          BilingualText(hi: 'कहां जाती है', en: 'Destination'),
          BilingualText(hi: 'Recycle Bin में जाती है', en: 'Moves to Recycle Bin'),
          BilingualText(hi: 'Recycle Bin को बायपास करती है', en: 'Bypasses Recycle Bin'),
        ],
        [
          BilingualText(hi: 'वापस लाना', en: 'Recovery'),
          BilingualText(hi: 'आसानी से Restore संभव', en: 'Easily restorable'),
          BilingualText(hi: 'सामान्यतः स्थायी रूप से नष्ट', en: 'Permanently deleted'),
        ],
        [
          BilingualText(hi: 'सावधानी', en: 'Safety'),
          BilingualText(hi: 'शुरुआती हेतु सुरक्षित', en: 'Safer for everyday use'),
          BilingualText(hi: 'सावधानीपूर्वक उपयोग करें', en: 'Use only when certain'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'उपयोगकर्ता, OS और हार्डवेयर का संबंध',
        en: 'Layered Relationship: User, OS, and Hardware',
      ),
      ascii: r'''
+-------------------------------------+
|        User (उपयोगकर्ता)            |
+-------------------------------------+
|   Application Software (Word/Paint) |
+-------------------------------------+
|   Operating System (Windows/Linux)  |
+-------------------------------------+
|   Hardware (CPU / RAM / Disk / I/O) |
+-------------------------------------+
''',
      caption: BilingualText(
        hi: 'चित्र 5.1: ऑपरेटिंग सिस्टम हार्डवेयर और एप्लीकेशन सॉफ्टवेयर के बीच एक पुल का कार्य करता है।',
        en: 'Fig 5.1: The operating system sits between application software and physical hardware.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Windows फाइल व फोल्डर पदानुक्रम (Folder Tree)',
        en: 'Windows File and Folder Hierarchy',
      ),
      ascii: r'''
 Local Disk (C:) / (D:)
  +-- Users
  |    +-- Student
  |         +-- Desktop
  |         +-- Documents
  |         |    +-- BasicCourse
  |         |         +-- notes.docx
  |         |         +-- drawing.png
  |         +-- Downloads
''',
      caption: BilingualText(
        hi: 'चित्र 5.2: एक वृक्ष (Tree) संरचना में ड्राइव, फोल्डर, सब-फोल्डर और फाइलों का व्यवस्थित संगठन।',
        en: 'Fig 5.2: Tree structure showing how drives, folders, subfolders, and files stay organized.',
      ),
    ),
  ],
  shortcuts: [
    'Windows + E: Open File Explorer.',
    'Windows + I: Open Windows Settings.',
    'Windows + D: Show/Hide Desktop (minimize all windows).',
    'Windows + L: Lock your PC instantly.',
    'Windows + Shift + S: Take a screenshot using Snipping Tool.',
    'Ctrl + Shift + N: Create a new folder in File Explorer.',
    'Ctrl + Shift + Esc: Open Task Manager directly.',
    'Alt + Tab: Switch between open apps/windows.',
    'Shift + Delete: Permanently delete without moving to Recycle Bin.',
    'F2: Rename selected file or folder.',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'ऑपरेटिंग सिस्टम उपयोगकर्ता, ऐप्स और हार्डवेयर के बीच मुख्य प्रबंधक है।',
      en: 'An operating system bridges users, applications, and hardware.',
    ),
    BilingualText(
      hi: 'OS प्रोसेस, मेमोरी, फाइल, डिवाइस प्रबंधन और सुरक्षा की जिम्मेदारी निभाता है।',
      en: 'OS duties include process, memory, file, device management, and security.',
    ),
    BilingualText(
      hi: 'Windows एक लोकप्रिय GUI आधारित मल्टी-टास्किंग ऑपरेटिंग सिस्टम है।',
      en: 'Windows is a widely used GUI-based multitasking operating system.',
    ),
    BilingualText(
      hi: 'डेस्कटॉप पर वॉलपेपर, आइकन, स्टार्ट मेन्यू, टास्कबार और सिस्टम ट्रे होते हैं।',
      en: 'The Windows desktop features wallpaper, icons, Start menu, taskbar, and system tray.',
    ),
    BilingualText(
      hi: 'फाइल एक्सटेंशन (.docx, .jpg, .pdf, .mp4) फाइल के प्रकार की पहचान कराते हैं।',
      en: 'File extensions (.docx, .jpg, .pdf, .mp4) identify the format of a file.',
    ),
    BilingualText(
      hi: 'Delete फाइल को Recycle Bin में भेजता है; Shift + Delete स्थायी रूप से हटाता है।',
      en: 'Delete sends files to Recycle Bin; Shift + Delete permanently erases them.',
    ),
    BilingualText(
      hi: 'Task Manager, Snipping Tool और Disk Cleanup उपयोगी बिल्ट-इन टूल्स हैं।',
      en: 'Task Manager, Snipping Tool, and Disk Cleanup are handy built-in utilities.',
    ),
    BilingualText(
      hi: 'Alt + Tab, Windows + E, Windows + D और Windows + L काम की गति बढ़ाते हैं।',
      en: 'Alt + Tab, Windows + E, Windows + D, and Windows + L speed up daily work.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_5_p1',
      title: BilingualText(
        hi: 'फोल्डर बनाना, नाम बदलना, कॉपी करना और Restore अभ्यास',
        en: 'Creating, Renaming, Copying, and Restoring Folders',
      ),
      objective: BilingualText(
        hi: 'File Explorer में व्यवस्थित फोल्डर संरचना बनाना और डिलीट की गई फाइल को Recycle Bin से वापस पाना।',
        en: 'Build a neat folder structure in File Explorer and recover a deleted file from Recycle Bin.',
      ),
      toolName: 'Windows File Explorer & Recycle Bin',
      duration: '20 min',
      steps: [
        BilingualText(
          hi: 'Windows + E से File Explorer खोलें और Documents फोल्डर में जाएं।',
          en: 'Open File Explorer (Windows + E) and navigate to Documents.',
        ),
        BilingualText(
          hi: 'Ctrl + Shift + N दबाकर "My_Basic_Course" नाम का नया फोल्डर बनाएं।',
          en: 'Press Ctrl + Shift + N and name the new folder "My_Basic_Course".',
        ),
        BilingualText(
          hi: 'उसके अंदर "Notes" और "Practice" दो सब-फोल्डर बनाएं।',
          en: 'Inside it, create two subfolders named "Notes" and "Practice".',
        ),
        BilingualText(
          hi: 'Notepad में एक छोटी फाइल "test.txt" बनाकर "Notes" में सेव करें और F2 से उसका नाम "intro.txt" करें।',
          en: 'Save a quick Notepad file "test.txt" inside "Notes", then press F2 to rename it "intro.txt".',
        ),
        BilingualText(
          hi: '"intro.txt" को Delete कुंजी से हटाएं, फिर डेस्कटॉप पर Recycle Bin खोलकर उसे Restore करें।',
          en: 'Delete "intro.txt" normally, then open Recycle Bin and click Restore to bring it back.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'व्यवस्थित फोल्डर ट्री और Recycle Bin से सफलतापूर्वक वापस प्राप्त की गई "intro.txt" फाइल।',
        en: 'Clean folder hierarchy with "intro.txt" successfully restored to its original folder.',
      ),
    ),
    PracticalTask(
      id: 'basic_5_p2',
      title: BilingualText(
        hi: 'Task Manager और Snipping Tool का व्यावहारिक उपयोग',
        en: 'Exploring Task Manager and Snipping Tool',
      ),
      objective: BilingualText(
        hi: 'सक्रिय CPU/RAM खपत देखना और डेस्कटॉप का स्क्रीनशॉट लेना सीखना।',
        en: 'Inspect live CPU/RAM usage and capture a clean screenshot with Snipping Tool.',
      ),
      toolName: 'Task Manager & Snipping Tool',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'Ctrl + Shift + Esc दबाकर Task Manager खोलें।',
          en: 'Press Ctrl + Shift + Esc to launch Task Manager.',
        ),
        BilingualText(
          hi: 'Processes और Performance टैब देखकर वर्तमान CPU % और Memory % नोट करें।',
          en: 'Check the Processes and Performance tabs and note current CPU % and Memory %.',
        ),
        BilingualText(
          hi: 'Windows + Shift + S दबाकर स्क्रीन का एक छोटा हिस्सा स्क्रीनशॉट के रूप में कैप्चर करें।',
          en: 'Press Windows + Shift + S and capture a small rectangular screenshot.',
        ),
        BilingualText(
          hi: 'अंत में Task Manager बंद करें और काम के बीच Alt + Tab से विंडो बदलकर देखें।',
          en: 'Close Task Manager and test switching between open windows with Alt + Tab.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'लाइव सिस्टम प्रदर्शन का अवलोकन और सही तरीके से लिया गया स्क्रीनशॉट।',
        en: 'Understanding of live resource usage and a captured rectangular screenshot.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि कोई जरूरी फाइल गलती से Delete हो जाए तो उसे तुरंत कैसे वापस पाएंगे?',
        en: 'How can you immediately recover an important file deleted by mistake?',
      ),
      answer: BilingualText(
        hi: 'डेस्कटॉप पर Recycle Bin आइकन पर डबल-क्लिक करें, अपनी फाइल खोजें, उस पर राइट-क्लिक करें और "Restore" चुनें। फाइल अपने पुराने स्थान पर वापस आ जाएगी।',
        en: 'Open the Recycle Bin on the desktop, locate your deleted file, right-click it, and click "Restore" to return it to its original folder.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'जब कोई एप्लीकेशन पूरी तरह हैंग (Not Responding) हो जाए, तो उसे कैसे बंद करें?',
        en: 'How do you close an application that has frozen (Not Responding) in Windows?',
      ),
      answer: BilingualText(
        hi: 'Ctrl + Shift + Esc दबाकर Task Manager खोलें, अटके हुए ऐप को चुनें और नीचे दाईं ओर "End task" बटन पर क्लिक करें।',
        en: 'Press Ctrl + Shift + Esc to open Task Manager, select the frozen application, and click "End task".',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'फाइल का नाम रखते समय किन विशेष चिह्नों का उपयोग नहीं किया जा सकता?',
        en: 'Which special characters are not allowed inside Windows filenames?',
      ),
      answer: BilingualText(
        hi: 'Windows में फाइल या फोल्डर नाम में ये नौ चिह्न उपयोग नहीं कर सकते: \\ / : * ? " < > | ।',
        en: 'Windows forbids these nine characters in filenames: \\ / : * ? " < > | .',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_5_q1',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम किस प्रकार का सॉफ्टवेयर है?',
        en: 'An operating system belongs to which category of software?',
      ),
      options: [
        BilingualText(hi: 'सिस्टम सॉफ्टवेयर', en: 'System Software'),
        BilingualText(hi: 'एप्लीकेशन सॉफ्टवेयर', en: 'Application Software'),
        BilingualText(hi: 'केवल गेमिंग टूल', en: 'Only Gaming Tool'),
        BilingualText(hi: 'हार्डवेयर पोर्ट', en: 'Hardware Port'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम मुख्य सिस्टम सॉफ्टवेयर है जो पूरे कंप्यूटर को चलाता है।',
        en: 'An OS is core system software managing hardware and apps.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q2',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'GUI का पूर्ण रूप क्या है?',
        en: 'What is the full form of GUI?',
      ),
      options: [
        BilingualText(hi: 'General User Index', en: 'General User Index'),
        BilingualText(hi: 'Graphical User Interface', en: 'Graphical User Interface'),
        BilingualText(hi: 'Global Utility Icon', en: 'Global Utility Icon'),
        BilingualText(hi: 'Guided Unit Input', en: 'Guided Unit Input'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'GUI में आइकन, बटन और विंडो द्वारा सरल काम होता है।',
        en: 'GUI stands for Graphical User Interface.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q3',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा मोबाइल ऑपरेटिंग सिस्टम है?',
        en: 'Which of the following is a mobile operating system?',
      ),
      options: [
        BilingualText(hi: 'MS-DOS', en: 'MS-DOS'),
        BilingualText(hi: 'Windows XP', en: 'Windows XP'),
        BilingualText(hi: 'Android', en: 'Android'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Android और iOS स्मार्टफोन व टैबलेट के प्रमुख मोबाइल OS हैं।',
        en: 'Android and iOS are leading mobile operating systems.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q4',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'सामान्य रूप से Delete की गई फाइलें कहां जाती हैं?',
        en: 'Where do files normally go when you press the Delete key in Windows?',
      ),
      options: [
        BilingualText(hi: 'Taskbar', en: 'Taskbar'),
        BilingualText(hi: 'Control Panel', en: 'Control Panel'),
        BilingualText(hi: 'Start Menu', en: 'Start Menu'),
        BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'सामान्य Delete फाइलों को सुरक्षित रूप से Recycle Bin में भेजता है।',
        en: 'Normal deletion sends files to the Recycle Bin for recovery.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q5',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'किसी फाइल को बिना Recycle Bin में भेजे स्थायी रूप से हटाने का शॉर्टकट क्या है?',
        en: 'Which shortcut permanently deletes a file without sending it to Recycle Bin?',
      ),
      options: [
        BilingualText(hi: 'Shift + Delete', en: 'Shift + Delete'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Alt + Delete', en: 'Alt + Delete'),
        BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Shift + Delete Recycle Bin को बायपास करके स्थायी डिलीट करता है।',
        en: 'Shift + Delete bypasses the Recycle Bin.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q6',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Windows में खुले हुए ऐप्स के बीच स्विच करने के लिए कौन-सा शॉर्टकट प्रयोग होता है?',
        en: 'Which shortcut switches between open apps in Windows?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Alt + Tab', en: 'Alt + Tab'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Windows + R', en: 'Windows + R'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Alt + Tab सभी खुली विंडो के बीच तेजी से स्विच करने देता है।',
        en: 'Alt + Tab lets you flip quickly between open windows.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q7',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Windows स्क्रीन को तुरंत लॉक करने के लिए कौन-सा शॉर्टकट है?',
        en: 'Which shortcut locks your Windows screen immediately?',
      ),
      options: [
        BilingualText(hi: 'Windows + D', en: 'Windows + D'),
        BilingualText(hi: 'Windows + E', en: 'Windows + E'),
        BilingualText(hi: 'Windows + L', en: 'Windows + L'),
        BilingualText(hi: 'Windows + M', en: 'Windows + M'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Windows + L सुरक्षित लॉक स्क्रीन चालू करता है।',
        en: 'Windows + L locks the computer immediately.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q8',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Windows में नया फोल्डर बनाने का शॉर्टकट क्या है?',
        en: 'Which shortcut creates a new folder inside File Explorer?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
        BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'Ctrl + Shift + N', en: 'Ctrl + Shift + N'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + N वर्तमान लोकेशन पर तुरंत नया फोल्डर बनाता है।',
        en: 'Ctrl + Shift + N creates a new folder instantly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q9',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Task Manager सीधे खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut opens Task Manager directly in Windows?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Shift + Esc', en: 'Ctrl + Shift + Esc'),
        BilingualText(hi: 'Ctrl + Alt + P', en: 'Ctrl + Alt + P'),
        BilingualText(hi: 'Alt + F1', en: 'Alt + F1'),
        BilingualText(hi: 'Windows + P', en: 'Windows + P'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + Esc सीधे Task Manager विंडो खोलता है।',
        en: 'Ctrl + Shift + Esc launches Task Manager immediately.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q10',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'MS Word दस्तावेज का मानक फाइल एक्सटेंशन क्या होता है?',
        en: 'What is the standard file extension of an MS Word document?',
      ),
      options: [
        BilingualText(hi: '.xlsx', en: '.xlsx'),
        BilingualText(hi: '.docx', en: '.docx'),
        BilingualText(hi: '.pptx', en: '.pptx'),
        BilingualText(hi: '.mp3', en: '.mp3'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'आधुनिक Word फाइलें .docx एक्सटेंशन से सेव होती हैं।',
        en: 'Modern Word documents use the .docx extension.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q11',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा CLI (Command Line Interface) का उदाहरण है?',
        en: 'Which of the following is an example of a CLI interface?',
      ),
      options: [
        BilingualText(hi: 'Windows Desktop', en: 'Windows Desktop'),
        BilingualText(hi: 'Android Home', en: 'Android Home'),
        BilingualText(hi: 'MS-DOS / Command Prompt', en: 'MS-DOS / Command Prompt'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'MS-DOS में केवल टेक्स्ट कमांड टाइप करके काम किया जाता था।',
        en: 'MS-DOS and Command Prompt operate through typed text commands.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q12',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'डेस्कटॉप पर सबसे नीचे की लंबी पट्टी क्या कहलाती है?',
        en: 'What is the long horizontal bar at the bottom of the Windows desktop called?',
      ),
      options: [
        BilingualText(hi: 'Title Bar', en: 'Title Bar'),
        BilingualText(hi: 'Menu Bar', en: 'Menu Bar'),
        BilingualText(hi: 'Scroll Bar', en: 'Scroll Bar'),
        BilingualText(hi: 'Taskbar', en: 'Taskbar'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Taskbar में Start बटन, सर्च, खुले ऐप्स और Notification Area रहता है।',
        en: 'The Taskbar hosts the Start button, open apps, and system tray.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q13',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Windows में सभी खुली विंडो छिपाकर तुरंत डेस्कटॉप दिखाने का शॉर्टकट क्या है?',
        en: 'Which shortcut minimizes/hides open windows to reveal the Desktop immediately?',
      ),
      options: [
        BilingualText(hi: 'Windows + D', en: 'Windows + D'),
        BilingualText(hi: 'Windows + I', en: 'Windows + I'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Alt + E', en: 'Alt + E'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Windows + D डेस्कटॉप दिखाने व वापस विंडो लाने हेतु टॉगल करता है।',
        en: 'Windows + D toggles between your open apps and the desktop.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q14',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'Snipping Tool से स्क्रीनशॉट लेने का आधुनिक Windows शॉर्टकट क्या है?',
        en: 'Which modern Windows shortcut captures a screenshot with Snipping Tool?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Shift + P', en: 'Ctrl + Shift + P'),
        BilingualText(hi: 'Windows + Shift + S', en: 'Windows + Shift + S'),
        BilingualText(hi: 'Alt + Shift + D', en: 'Alt + Shift + D'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Windows + Shift + S सीधे स्क्रीन कैप्चर ओवरले खोलता है।',
        en: 'Windows + Shift + S opens the Snipping Tool capture bar.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q15',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'कौन-सा पावर विकल्प खुले काम को बचाकर कम बिजली में कंप्यूटर रोक देता है?',
        en: 'Which power option pauses the PC in low-power mode while keeping open work ready?',
      ),
      options: [
        BilingualText(hi: 'Shut Down', en: 'Shut Down'),
        BilingualText(hi: 'Format', en: 'Format'),
        BilingualText(hi: 'Sleep', en: 'Sleep'),
        BilingualText(hi: 'Uninstall', en: 'Uninstall'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Sleep मोड खुले ऐप्स को RAM में सुरक्षित रखकर बिजली बचाता है।',
        en: 'Sleep saves energy while retaining your open session for fast resume.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q16',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा Windows ऑपरेटिंग सिस्टम का कार्य नहीं है?',
        en: 'Which of the following is NOT a function of an operating system?',
      ),
      options: [
        BilingualText(hi: 'मेमोरी प्रबंधन', en: 'Memory management'),
        BilingualText(hi: 'फाइल प्रबंधन', en: 'File management'),
        BilingualText(hi: 'प्रोसेस शेड्यूलिंग', en: 'Process scheduling'),
        BilingualText(hi: 'कमरे का तापमान बदलना', en: 'Changing room temperature'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'OS केवल कंप्यूटर संसाधनों और सॉफ्टवेयर का प्रबंधन करता है।',
        en: 'An OS manages software and hardware resources, not physical rooms.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q17',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'अस्थायी जंक फाइलों को साफ कर ड्राइव में जगह खाली करने वाला टूल कौन-सा है?',
        en: 'Which built-in Windows tool clears temporary junk files to free disk space?',
      ),
      options: [
        BilingualText(hi: 'Disk Cleanup', en: 'Disk Cleanup'),
        BilingualText(hi: 'Notepad', en: 'Notepad'),
        BilingualText(hi: 'Calculator', en: 'Calculator'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Disk Cleanup पुरानी टेम्प फाइलें हटाकर स्टोरेज खाली करता है।',
        en: 'Disk Cleanup safely deletes unnecessary temporary files.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q18',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: '.mp4 एक्सटेंशन सामान्यतः किस प्रकार की फाइल दर्शाता है?',
        en: 'The .mp4 file extension typically represents which file type?',
      ),
      options: [
        BilingualText(hi: 'साधारण टेक्स्ट', en: 'Plain text'),
        BilingualText(hi: 'वीडियो फाइल', en: 'Video file'),
        BilingualText(hi: 'एक्सेल शीट', en: 'Spreadsheet'),
        BilingualText(hi: 'सिस्टम ड्राइवर', en: 'System driver'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '.mp4 एक लोकप्रिय डिजिटल वीडियो फाइल प्रारूप है।',
        en: '.mp4 is a widely used video format.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q19',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'एक ही PC पर सॉफ्टवेयर इंस्टॉल करने का पूरा अधिकार किस खाते को होता है?',
        en: 'Which account type holds full permission to install software and change system settings?',
      ),
      options: [
        BilingualText(hi: 'Guest खाता', en: 'Guest account'),
        BilingualText(hi: 'केवल Viewer', en: 'Viewer only'),
        BilingualText(hi: 'Administrator खाता', en: 'Administrator account'),
        BilingualText(hi: 'अस्थायी टैब', en: 'Temporary tab'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Administrator खाते के पास संपूर्ण सिस्टम नियंत्रण अधिकार होते हैं।',
        en: 'Administrator accounts can install apps and configure system-wide settings.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_q20',
      courseId: 'basic',
      chapterId: 'basic_5',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा एक प्रसिद्ध ओपन-सोर्स ऑपरेटिंग सिस्टम है?',
        en: 'Which of the following is a well-known open-source operating system?',
      ),
      options: [
        BilingualText(hi: 'Linux', en: 'Linux'),
        BilingualText(hi: 'Windows 11', en: 'Windows 11'),
        BilingualText(hi: 'macOS', en: 'macOS'),
        BilingualText(hi: 'iOS', en: 'iOS'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Linux एक लोकप्रिय मुफ्त और ओपन-सोर्स ऑपरेटिंग सिस्टम है।',
        en: 'Linux is the most famous free, open-source operating system.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb1',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CLI का पूर्ण रूप ________ Interface है।',
        en: 'CLI stands for ________ Interface.',
      ),
      acceptedAnswers: ['command line', 'command-line'],
      explanation: BilingualText(
        hi: 'CLI का अर्थ Command Line Interface होता है।',
        en: 'CLI expands to Command Line Interface.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb2',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डेस्कटॉप की पृष्ठभूमि छवि को ________ कहा जाता है।',
        en: 'The background image displayed behind desktop icons is called a ________.',
      ),
      acceptedAnswers: ['wallpaper'],
      explanation: BilingualText(
        hi: 'डेस्कटॉप बैकग्राउंड तस्वीर वॉलपेपर कहलाती है।',
        en: 'The desktop background picture is the wallpaper.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb3',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डिलीट की गई फाइलों को वापस लाने के लिए Recycle Bin में ________ विकल्प चुनते हैं।',
        en: 'To recover a deleted file from Recycle Bin, click the ________ option.',
      ),
      acceptedAnswers: ['restore'],
      explanation: BilingualText(
        hi: 'Restore विकल्प फाइल को उसके मूल फोल्डर में लौटाता है।',
        en: 'Restore returns the deleted item to its original path.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb4',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'संबंधित फाइलों को एक साथ व्यवस्थित रखने के कंटेनर को ________ कहते हैं।',
        en: 'A digital container used to organize related files is called a ________.',
      ),
      acceptedAnswers: ['folder', 'directory'],
      explanation: BilingualText(
        hi: 'फोल्डर (डायरेक्टरी) में अनेक फाइलें व सब-फोल्डर रखे जाते हैं।',
        en: 'Folders (directories) group related files neatly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb5',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'साधारण Notepad टेक्स्ट फाइल का एक्सटेंशन ________ होता है।',
        en: 'The default file extension for a plain Notepad text file is ________.',
      ),
      acceptedAnswers: ['.txt', 'txt'],
      explanation: BilingualText(
        hi: 'Notepad फाइलें .txt एक्सटेंशन के साथ सेव होती हैं।',
        en: 'Notepad saves plain text files as .txt.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb6',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows में खुले प्रोग्रामों और CPU/RAM उपयोग की निगरानी ________ से की जाती है।',
        en: 'Running apps and CPU/RAM usage are monitored using ________ Manager.',
      ),
      acceptedAnswers: ['task', 'task manager'],
      explanation: BilingualText(
        hi: 'Task Manager (Ctrl + Shift + Esc) प्रदर्शन निगरानी हेतु उपयोगी है।',
        en: 'Task Manager displays live processes and performance stats.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb7',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर को अपडेट के बाद पुनः चालू करने के लिए ________ विकल्प चुना जाता है।',
        en: 'After installing updates, you choose ________ to reboot the PC.',
      ),
      acceptedAnswers: ['restart'],
      explanation: BilingualText(
        hi: 'Restart (वॉर्म बूट) सिस्टम को साफ तौर पर पुनः लोड करता है।',
        en: 'Restart performs a clean reboot so updates apply.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb8',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ ऑपरेटिंग सिस्टम उपयोगकर्ता और हार्डवेयर के बीच मध्यस्थ का काम करता है।',
        en: 'An ________ system acts as an interface between the user and computer hardware.',
      ),
      acceptedAnswers: ['operating', 'operating system'],
      explanation: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम हार्डवेयर व यूजर के बीच पुल बनाता है।',
        en: 'The operating system bridges users and hardware.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb9',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'टास्कबार के दाएं कोने में घड़ी, वाई-फाई व वॉल्यूम वाला भाग ________ Area कहलाता है।',
        en: 'The taskbar corner showing clock, Wi-Fi, and volume is the ________ Area.',
      ),
      acceptedAnswers: ['notification', 'system tray'],
      explanation: BilingualText(
        hi: 'इसे Notification Area या System Tray कहा जाता है।',
        en: 'This section is called the Notification Area or System Tray.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_fb10',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक साथ अनेक कार्य (जैसे संगीत व टाइपिंग) चलाने की क्षमता ________ कहलाती है।',
        en: 'Running multiple applications at the same time is called ________.',
      ),
      acceptedAnswers: ['multitasking', 'multi-tasking'],
      explanation: BilingualText(
        hi: 'मल्टी-टास्किंग OS कई प्रोग्रामों को समानांतर चलाने की सुविधा देता है।',
        en: 'Multitasking lets users run several apps together seamlessly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf1',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कोई कंप्यूटर ऑपरेटिंग सिस्टम के बिना सामान्य उपयोगकर्ता के लिए आसानी से चल सकता है।',
        en: 'A desktop PC works easily for regular users without an operating system.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — बिना OS के एप्लीकेशन सॉफ्टवेयर और हार्डवेयर प्रबंधन संभव नहीं।',
        en: 'False — an OS is required to manage hardware and run apps.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf2',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Windows में GUI इंटरफेस होता है जिसमें आइकन और माउस का उपयोग होता है।',
        en: 'Windows provides a GUI interface using icons, menus, and a mouse.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Windows सबसे लोकप्रिय GUI आधारित डेस्कटॉप OS है।',
        en: 'True — Windows is built around an intuitive GUI.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf3',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Shift + Delete दबाकर हटाई गई फाइल आसानी से Recycle Bin से Restore हो जाती है।',
        en: 'A file deleted with Shift + Delete goes into the Recycle Bin for easy restore.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Shift + Delete Recycle Bin को बायपास करके स्थायी रूप से हटा देता है।',
        en: 'False — Shift + Delete skips the Recycle Bin and permanently removes it.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf4',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक फोल्डर के अंदर दूसरा फोल्डर (सब-फोल्डर) बनाया जा सकता है।',
        en: 'You can create another folder (subfolder) inside an existing folder.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इससे फाइलें वृक्ष (Tree) पदानुक्रम में व्यवस्थित रहती हैं।',
        en: 'True — subfolders help build clean hierarchical organization.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf5',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Linux एक महंगा मालिकाना (closed-source) ऑपरेटिंग सिस्टम है।',
        en: 'Linux is a paid closed-source proprietary operating system.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Linux एक मुफ्त और ओपन-सोर्स ऑपरेटिंग सिस्टम है।',
        en: 'False — Linux is free and open-source.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf6',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Windows + L दबाने से कंप्यूटर स्क्रीन लॉक हो जाती है।',
        en: 'Pressing Windows + L locks your Windows screen.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — सीट छोड़ते समय यह सबसे अच्छी सुरक्षा आदत है।',
        en: 'True — Windows + L protects your session whenever you step away.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf7',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'आप Windows फाइल के नाम में प्रश्नचिह्न (?) या स्लैश (/) का उपयोग कर सकते हैं।',
        en: 'Windows allows question marks (?) and slashes (/) inside filenames.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — \\ / : * ? " < > | चिह्न फाइल नामों में निषिद्ध हैं।',
        en: 'False — those reserved characters are disallowed in Windows filenames.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf8',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Copy करने से मूल फाइल अपने स्थान पर बनी रहती है जबकि Cut/Move करने से वह हट जाती है।',
        en: 'Copy keeps the original file in place, whereas Cut/Move transfers it.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Copy डुप्लिकेट बनाता है और Cut/Move स्थान बदलता है।',
        en: 'True — Copy duplicates; Cut/Move relocates the item.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf9',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Task Manager का उपयोग अटके (Not Responding) ऐप को बंद करने में हो सकता है।',
        en: 'Task Manager can be used to close a frozen (Not Responding) application.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — End task विकल्प से हैंग हुए ऐप को बंद किया जाता है।',
        en: 'True — selecting End task closes unresponsive apps.',
      ),
    ),
    ExamQuestion(
      id: 'basic_5_tf10',
      courseId: 'basic',
      chapterId: 'basic_5',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Android और iOS डेस्कटॉप सर्वरों के पुराने CLI सिस्टम हैं।',
        en: 'Android and iOS are legacy CLI systems built for mainframe servers.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Android और iOS आधुनिक टचस्क्रीन मोबाइल ऑपरेटिंग सिस्टम हैं।',
        en: 'False — they are modern touchscreen mobile operating systems.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम की परिभाषा व दो उदाहरण लिखिए।',
        en: 'Define an operating system and give two examples.',
      ),
      answer: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम वह सिस्टम सॉफ्टवेयर है जो हार्डवेयर संसाधनों का प्रबंधन करता है और उपयोगकर्ता व कंप्यूटर के बीच इंटरफेस प्रदान करता है। उदाहरण: Windows, Linux।',
        en: 'An operating system is system software that manages hardware resources and bridges users with the computer. Examples: Windows, Linux.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'OS के कोई चार प्रमुख कार्य बताइए।',
        en: 'List any four core functions of an operating system.',
      ),
      answer: BilingualText(
        hi: '1) Process Management, 2) Memory Management, 3) File Management, 4) Device Management और Security।',
        en: '1) Process Management, 2) Memory Management, 3) File Management, and 4) Device Management/Security.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'CLI और GUI में मुख्य अंतर क्या है?',
        en: 'What is the main difference between CLI and GUI?',
      ),
      answer: BilingualText(
        hi: 'CLI में कीबोर्ड से टेक्स्ट कमांड टाइप किए जाते हैं (MS-DOS), जबकि GUI में आइकन, मेन्यू और माउस क्लिक द्वारा आसानी से काम होता है (Windows)।',
        en: 'CLI operates via typed text commands (MS-DOS), whereas GUI uses visual icons, windows, and mouse clicks (Windows).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Windows डेस्कटॉप के प्रमुख चार भागों के नाम लिखिए।',
        en: 'Name four key components of the Windows desktop.',
      ),
      answer: BilingualText(
        hi: 'वॉलपेपर, आइकन, टास्कबार (Start बटन सहित) और Notification Area (सिस्टम ट्रे)।',
        en: 'Wallpaper, desktop icons, taskbar (with Start button), and the Notification Area (system tray).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'फाइल एक्सटेंशन क्या होते हैं? चार उदाहरण दें।',
        en: 'What are file extensions? Give four examples.',
      ),
      answer: BilingualText(
        hi: 'फाइल नाम में डॉट (.) के बाद लगे अक्षर फाइल का प्रकार दर्शाते हैं। उदाहरण: .docx (Word), .jpg (इमेज), .pdf (PDF), .mp4 (वीडियो)।',
        en: 'Letters after the dot in a filename indicating its format. Examples: .docx, .jpg, .pdf, .mp4.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Recycle Bin का क्या उपयोग है?',
        en: 'What is the purpose of the Recycle Bin?',
      ),
      answer: BilingualText(
        hi: 'यह सामान्य रूप से Delete की गई फाइलों को अस्थायी रूप से सुरक्षित रखता है ताकि गलती होने पर उन्हें वापस Restore किया जा सके।',
        en: 'It temporarily stores deleted items so accidentally removed files can be restored safely.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Copy और Cut/Move में अंतर स्पष्ट कीजिए।',
        en: 'Distinguish between Copy and Cut/Move operations.',
      ),
      answer: BilingualText(
        hi: 'Copy फाइल की एक अतिरिक्त प्रतिलिपि बनाता है और मूल फाइल वहीं रहती है; Cut/Move फाइल को पुराने स्थान से हटाकर नए स्थान पर ले जाता है।',
        en: 'Copy duplicates a file leaving the original intact, while Cut/Move relocates it to a new destination.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Task Manager कब और कैसे खोलते हैं?',
        en: 'When and how do you open Task Manager?',
      ),
      answer: BilingualText(
        hi: 'CPU/RAM उपयोग देखने या अटके ऐप को बंद करने के लिए Ctrl + Shift + Esc दबाकर Task Manager खोला जाता है।',
        en: 'Press Ctrl + Shift + Esc to monitor CPU/RAM usage or close frozen apps.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Sleep और Shut Down में क्या अंतर है?',
        en: 'Differentiate between Sleep and Shut Down.',
      ),
      answer: BilingualText(
        hi: 'Sleep में कम बिजली में खुले ऐप्स सुरक्षित रहते हैं और PC तुरंत चालू हो जाता है। Shut Down में सभी ऐप बंद होकर बिजली पूरी तरह बंद होती है।',
        en: 'Sleep pauses the PC in low power keeping open work ready; Shut Down closes everything and powers off fully.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Administrator और Standard यूजर अकाउंट में एक अंतर लिखिए।',
        en: 'Write one difference between Administrator and Standard user accounts.',
      ),
      answer: BilingualText(
        hi: 'Administrator सॉफ्टवेयर इंस्टॉल व सिस्टम सेटिंग बदल सकता है, जबकि Standard खाता सुरक्षित दैनिक उपयोग तक सीमित रहता है।',
        en: 'Administrators can install apps and alter system settings, whereas Standard accounts are restricted for safer daily use.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम क्या है? इसके पांच प्रमुख कार्यों और विभिन्न प्रकारों का वर्णन कीजिए।',
        en: 'What is an operating system? Explain its five core functions and major types.',
      ),
      outlineAnswer: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम मुख्य सिस्टम सॉफ्टवेयर है जो हार्डवेयर और उपयोगकर्ता के बीच सेतु बनता है।\nप्रमुख कार्य:\n1. Process Management: CPU समय का वितरण।\n2. Memory Management: RAM आवंटन व मुक्ति।\n3. File Management: फोल्डर, नाम, एक्सटेंशन व सुरक्षा।\n4. Device Management: ड्राइवरों के जरिये उपकरण संचालन।\n5. Security & UI: लॉगिन सुरक्षा व GUI प्रदान करना।\n\nप्रमुख प्रकार:\n- Multitasking (Windows, macOS)\n- Multi-User (Linux सर्वर)\n- Real-Time (RTOS — मेडिकल/विमानन)\n- Mobile OS (Android, iOS)।',
        en: 'An OS is core system software connecting users, apps, and hardware.\nCore Functions:\n1. Process Management: Schedules CPU time.\n2. Memory Management: Allocates/frees RAM.\n3. File Management: Organizes folders and permissions.\n4. Device Management: Manages hardware via drivers.\n5. Security & UI: Protects accounts and renders interfaces.\n\nMajor Types:\n- Multitasking (Windows, macOS)\n- Multi-User (Linux servers)\n- Real-Time OS (medical/aviation)\n- Mobile OS (Android, iOS).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'CLI और GUI में विस्तृत तुलना कीजिए। शुरुआती विद्यार्थियों के लिए कौन-सा बेहतर है और क्यों?',
        en: 'Compare CLI and GUI in detail. Which is better for beginners and why?',
      ),
      outlineAnswer: BilingualText(
        hi: '1. CLI (Command Line Interface): टेक्स्ट कमांड टाइप करके काम (MS-DOS, CMD); कम मेमोरी खर्च, तेज विशेषज्ञ स्क्रिप्टिंग, परंतु कमांड याद रखना जरूरी।\n2. GUI (Graphical User Interface): आइकन, विंडो, मेन्यू व माउस से नियंत्रण (Windows, macOS, Android); सीखने में अत्यंत सरल, दृश्य प्रतिक्रिया व मल्टी-विंडो कार्य।\n\nनिष्कर्ष: शुरुआती विद्यार्थियों के लिए GUI बेहतर है क्योंकि बिना जटिल कमांड रटे वे तुरंत फाइल प्रबंधन व ऐप्स का उपयोग सीख सकते हैं।',
        en: '1. CLI (Command Line Interface): Controlled via typed text commands (MS-DOS, CMD); tiny memory footprint and great for experts, but steep memorization.\n2. GUI (Graphical User Interface): Uses icons, menus, windows, and mouse clicks (Windows, macOS, Android); visually intuitive and easy to learn.\n\nConclusion: GUI is far better for beginners because they can navigate apps and files immediately without memorizing commands.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Windows डेस्कटॉप के प्रमुख घटकों तथा File Explorer में फाइल प्रबंधन क्रियाओं को समझाइए।',
        en: 'Explain the key parts of the Windows desktop and file management actions in File Explorer.',
      ),
      outlineAnswer: BilingualText(
        hi: 'डेस्कटॉप घटक:\n- Wallpaper: पृष्ठभूमि चित्र।\n- Icons: ऐप्स, फाइलों व Recycle Bin के शॉर्टकट।\n- Start Menu: ऐप्स खोजना, सेटिंग व पावर विकल्प।\n- Taskbar: खुले ऐप्स, सर्च व पिन किए गए प्रोग्राम।\n- Notification Area: घड़ी, वाई-फाई, बैटरी व वॉल्यूम।\n\nFile Explorer (Windows + E) क्रियाएं:\n- New Folder (Ctrl + Shift + N)\n- Rename (F2)\n- Copy (Ctrl + C), Cut (Ctrl + X), Paste (Ctrl + V)\n- Delete (Recycle Bin) बनाम Shift + Delete (स्थायी हटाना)।',
        en: 'Desktop Components:\n- Wallpaper: Background image.\n- Icons: Shortcuts to apps, files, and Recycle Bin.\n- Start Menu: Launches apps, settings, and power menu.\n- Taskbar: Pinned/open apps and search bar.\n- Notification Area: Clock, Wi-Fi, battery, and volume.\n\nFile Explorer (Windows + E) Actions:\n- New Folder (Ctrl + Shift + N)\n- Rename (F2)\n- Copy (Ctrl + C), Cut (Ctrl + X), Paste (Ctrl + V)\n- Delete (to Recycle Bin) vs Shift + Delete (permanent).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'फाइल एक्सटेंशन का क्या महत्व है? आठ सामान्य फाइल एक्सटेंशन और उनके उपयोग लिखिए।',
        en: 'Why are file extensions important? List eight common file extensions and their uses.',
      ),
      outlineAnswer: BilingualText(
        hi: 'फाइल एक्सटेंशन Windows को बताते हैं कि किसी फाइल में किस प्रकार का डेटा है और उसे किस एप्लीकेशन में खोलना है।\nआठ सामान्य उदाहरण:\n1. .txt — Notepad टेक्स्ट फाइल\n2. .docx — MS Word दस्तावेज\n3. .xlsx — MS Excel स्प्रेडशीट\n4. .pptx — PowerPoint प्रेजेंटेशन\n5. .pdf — पोर्टेबल दस्तावेज (पढ़ने व प्रिंट हेतु)\n6. .jpg / .png — फोटो और ग्राफिक्स इमेज\n7. .mp3 — ऑडियो / संगीत फाइल\n8. .mp4 — डिजिटल वीडियो फाइल।',
        en: 'File extensions tell Windows the format of data inside a file and which program should open it.\nEight Common Examples:\n1. .txt — Plain Notepad text\n2. .docx — MS Word document\n3. .xlsx — MS Excel spreadsheet\n4. .pptx — PowerPoint presentation\n5. .pdf — Portable read-only document\n6. .jpg / .png — Image/photo files\n7. .mp3 — Audio/music file\n8. .mp4 — Video file.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Windows के प्रमुख बिल्ट-इन यूटिलिटी टूल्स और पावर विकल्पों (Lock, Sleep, Restart, Shut Down) की व्याख्या करें।',
        en: 'Explain key built-in Windows utilities and power options (Lock, Sleep, Restart, Shut Down).',
      ),
      outlineAnswer: BilingualText(
        hi: 'बिल्ट-इन टूल्स:\n1. Task Manager (Ctrl + Shift + Esc): CPU/RAM निगरानी और अटके ऐप बंद करना।\n2. Snipping Tool (Windows + Shift + S): स्क्रीनशॉट लेना।\n3. Disk Cleanup: जंक फाइलें हटाकर जगह खाली करना।\n4. Settings (Windows + I) / Control Panel: सिस्टम कस्टमाइजेशन।\n\nपावर विकल्प:\n- Lock (Windows + L): सुरक्षा हेतु स्क्रीन लॉक करना।\n- Sleep: कम बिजली में काम रोकना, तुरंत वापसी।\n- Restart: वॉर्म बूट (अपडेट या समस्या हल हेतु)।\n- Shut Down: सभी ऐप बंद कर सुरक्षित पूर्ण पावर ऑफ।',
        en: 'Built-in Utilities:\n1. Task Manager (Ctrl + Shift + Esc): Monitors CPU/RAM and closes frozen apps.\n2. Snipping Tool (Windows + Shift + S): Captures screenshots.\n3. Disk Cleanup: Clears temporary junk files.\n4. Settings (Windows + I) / Control Panel: System configuration.\n\nPower Options:\n- Lock (Windows + L): Secures the screen instantly.\n- Sleep: Low-power pause preserving open work.\n- Restart: Warm boot for updates/fixes.\n- Shut Down: Safely closes everything and turns off power.',
      ),
    ),
  ],
);
