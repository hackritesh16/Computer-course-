import '../../../models/course_models.dart';

const Chapter basicCh07 = Chapter(
  id: 'basic_7',
  courseId: 'basic',
  number: 7,
  title: BilingualText(
    hi: 'नोटपैड (Notepad) — सरल टेक्स्ट एडिटर',
    en: 'Notepad — Simple Plain Text Editor',
  ),
  summary: BilingualText(
    hi: 'Windows के बिल्ट-इन टेक्स्ट एडिटर Notepad का परिचय, इंटरफ़ेस, फ़ाइल प्रबंधन, संपादन, Word Wrap, Find/Replace, फ़ॉन्ट, एनकोडिंग, शॉर्टकट्स और व्यावहारिक उपयोग।',
    en: 'Complete beginner guide to Windows built-in plain text editor Notepad, covering its interface, file operations, editing, Word Wrap, Find/Replace, fonts, encoding, shortcuts, and practical uses.',
  ),
  introduction: BilingualText(
    hi: 'Notepad Microsoft Windows के साथ पहले से इंस्टॉल आने वाला एक हल्का और तेज़ प्लेन टेक्स्ट एडिटर (plain text editor) है। इसमें बिना किसी जटिल फ़ॉर्मेटिंग के सामान्य नोट्स, टू-डू लिस्ट, लॉग फ़ाइलें और बेसिक प्रोग्रामिंग कोड (जैसे HTML, CSS, batch scripts) आसानी से लिखे जाते हैं। क्योंकि यह केवल शुद्ध टेक्स्ट को सहेजता है, इसकी फ़ाइलें बहुत छोटी होती हैं और लगभग हर कंप्यूटर तथा मोबाइल डिवाइस पर खुल जाती हैं। इस अध्याय में आप Notepad के सभी मेनू, उपयोगी कमांड, शॉर्टकट्स और वास्तविक प्रैक्टिकल कार्य सीखेंगे।',
    en: 'Notepad is a lightweight and fast plain text editor pre-installed with Microsoft Windows. It allows users to write simple notes, to-do lists, log files, and basic code (such as HTML, CSS, or batch scripts) without complex formatting. Because it saves only raw text characters, its files stay tiny and open smoothly on virtually every computer and operating system. In this chapter, you will master Notepad menus, essential commands, keyboard shortcuts, and real-world practical tasks.',
    simpleHi: 'मान लीजिए आपके पास एक सफ़ेद रफ़ कॉपी है — न कोई सजावट, न रंगीन पेन, बस जो मन में आया या जल्दी में जो ज़रूरी बात याद आई, फ़ौरन लिख लिया। Windows का Notepad बिल्कुल वैसी ही डिजिटल रफ़ कॉपी है। ये हल्का-फुल्का और तेज़ होता है, इसलिए तुरंत खुलता है और छोटी-मोटी लिस्ट, फ़ोन नंबर, पासवर्ड हिंट (सावधानी से!), या शुरुआती HTML कोड लिखने के काम आता है। इस अध्याय में हम बिल्कुल आराम से देखेंगे कि Notepad के मेनू कैसे काम करते हैं, फ़ाइल कैसे सेव व प्रिंट करते हैं, और वो कौन-से स्मार्ट शॉर्टकट हैं जो रोज़ का काम आसान बना देते हैं।',
    simpleEn: 'Think of Notepad as a plain rough notebook sitting on your desk — no fancy colors, no stickers, just a clean page where you jot things down the second you think of them. Because it keeps things super simple, it opens in a flash and works great for quick notes, to-do lists, or your very first lines of HTML code. In this chapter, we will walk comfortably through every menu, useful trick, shortcut, and real-life task you actually need.',
  ),
  durationMinutes: 65,
  notes: [
    NoteSection(
      id: 'basic_7_n1',
      tag: BilingualText(hi: 'परिचय', en: 'Introduction'),
      heading: BilingualText(
        hi: '1. Notepad क्या है?',
        en: '1. What is Notepad?',
      ),
      content: BilingualText(
        hi: 'Notepad एक बेसिक टेक्स्ट एडिटर प्रोग्राम है जो Windows ऑपरेटिंग सिस्टम में शामिल रहता है। यह केवल प्लेन टेक्स्ट (plain text) पर काम करता है, यानी इसमें आप अलग-अलग शब्दों को अलग रंग, बोल्ड, इटैलिक या चित्र नहीं जोड़ सकते। इसी सरलता के कारण यह तुरंत खुलता है और सिस्टम की बहुत कम मेमोरी उपयोग करता है।',
        en: 'Notepad is a basic text editing application bundled with the Windows operating system. It handles only plain text, meaning individual words cannot have separate colors, bold, italics, or embedded images. This simplicity makes it launch instantaneously and consume minimal system memory.',
        simpleHi: 'सीधी भाषा में कहें तो Notepad एक बिल्कुल सादा लिखने वाला ऐप है जो Windows में पहले से फ्री मिलता है। यहाँ न कोई Bold होता है, न फोटो लगती है, न रंग-बिरंगी हेडिंग — बस साफ़-सुथरा टेक्स्ट (.txt)। फायदा ये है कि ये पलक झपकते ही खुल जाता है और इसकी फ़ाइलें इतनी छोटी होती हैं कि किसी भी कंप्यूटर या फ़ोन में बिना झंझट खुल जाती हैं।',
        simpleEn: 'In simple words, Notepad is Windows\' built-in plain-text pad. You cannot add bold text, colors, tables, or photos here — just pure text saved as .txt. That simplicity is its superpower: it opens instantaneously, creates tiny files, and opens almost anywhere without compatibility headaches.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'डिफ़ॉल्ट फ़ाइल एक्सटेंशन .txt होता है।',
          en: 'The default file extension is .txt.',
        ),
        BilingualText(
          hi: 'यह Windows के सभी संस्करणों में पहले से उपलब्ध है।',
          en: 'It comes pre-installed on all versions of Windows.',
        ),
        BilingualText(
          hi: 'यह प्लेन टेक्स्ट, HTML, CSS, JSON और .bat फ़ाइलें बनाने के लिए उपयुक्त है।',
          en: 'Suitable for plain text, HTML, CSS, JSON, and .bat script files.',
        ),
        BilingualText(
          hi: 'Word processor (जैसे MS Word) की तुलना में इसमें बहुत कम फ़ीचर्स होते हैं लेकिन गति अधिक होती है।',
          en: 'Offers fewer features than word processors like MS Word, but delivers much faster speed.',
        ),
      ],
      advantages: [
        BilingualText(
          hi: 'मुफ़्त और तुरंत खुलने वाला प्रोग्राम।',
          en: 'Free and launches instantly.',
        ),
        BilingualText(
          hi: 'फ़ाइल आकार बहुत कम और यूनिवर्सल कम्पैटिबिलिटी।',
          en: 'Very small file size with universal compatibility.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'बोल्ड, इटैलिक, रंग, टेबल या इमेज जोड़ने की सुविधा नहीं।',
          en: 'No support for bold, italic, colors, tables, or images.',
        ),
        BilingualText(
          hi: 'डिफ़ॉल्ट रूप से स्पेलिंग चेक या उन्नत पेज लेआउट नहीं मिलता।',
          en: 'No built-in advanced page layout or rich formatting tools.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n2',
      tag: BilingualText(hi: 'प्रारंभ करना', en: 'Launching'),
      heading: BilingualText(
        hi: '2. Notepad को खोलने के तरीके',
        en: '2. Ways to Open Notepad',
      ),
      content: BilingualText(
        hi: 'Windows में Notepad को कई आसान तरीकों से शुरू किया जा सकता है। परीक्षा और दैनिक कार्य दोनों में Run बॉक्स से notepad कमांड टाइप करना सबसे तेज़ तरीका माना जाता है। आप चाहें तो Start Menu या Taskbar Search का उपयोग भी कर सकते हैं।',
        en: 'Windows provides multiple quick methods to launch Notepad. Using the Run dialog with the notepad command is considered the fastest technique for both exams and daily work. You can also launch it via the Start Menu or Taskbar Search.',
        simpleHi: 'Notepad खोलने के कई आसान रास्ते हैं, लेकिन एक ट्रिक ज़रूर याद रखिए — Windows + R दबाइए, छोटा सा Run बॉक्स खुलेगा, उसमें notepad लिखिए और Enter मार दीजिए। बस, एक सेकंड में काम शुरू! ये तरीका परीक्षा में भी खूब पूछा जाता है और रोज़ के काम में भी सबसे तेज़ है। वैसे आप Start या Search में Notepad टाइप करके भी इसे खोल सकते हैं।',
        simpleEn: 'You can open Notepad in several ways, though one trick beats them all: press Windows + R, type notepad, and hit Enter. Boom — it opens in a second! Teachers love asking this in exams, and it saves time every single day. Of course, Taskbar Search or the Start Menu work just as well.',
      ),
      steps: [
        BilingualText(
          hi: 'तरीका 1 (Search): Taskbar पर Search आइकन पर क्लिक करें, Notepad टाइप करें और Enter दबाएँ।',
          en: 'Method 1 (Search): Click the Taskbar Search icon, type Notepad, and press Enter.',
        ),
        BilingualText(
          hi: 'तरीका 2 (Run Dialog): Windows + R दबाएँ, notepad लिखें और Enter दबाएँ।',
          en: 'Method 2 (Run Dialog): Press Windows + R, type notepad, and press Enter.',
        ),
        BilingualText(
          hi: 'तरीका 3 (Start Menu): Start → All Apps → Windows Accessories → Notepad (Windows 10) या सीधे Notepad (Windows 11)।',
          en: 'Method 3 (Start Menu): Start → All Apps → Windows Accessories → Notepad (Windows 10) or directly Notepad (Windows 11).',
        ),
        BilingualText(
          hi: 'तरीका 4 (Right-Click): Desktop पर Right-click → New → Text Document चुनकर नई .txt फ़ाइल बनाएँ।',
          en: 'Method 4 (Right-Click): Right-click on the Desktop → New → Text Document to create a new .txt file.',
        ),
      ],
      example: BilingualText(
        hi: 'तेज़ उपयोग: Win + R → notepad → Enter दबाने से 1 सेकंड में नई विंडो खुल जाती है।',
        en: 'Quick tip: Pressing Win + R → notepad → Enter opens a fresh window within a second.',
      ),
    ),
    NoteSection(
      id: 'basic_7_n3',
      tag: BilingualText(hi: 'इंटरफ़ेस', en: 'Interface'),
      heading: BilingualText(
        hi: '3. Notepad विंडो के मुख्य भाग',
        en: '3. Main Parts of the Notepad Window',
      ),
      content: BilingualText(
        hi: 'Notepad का इंटरफ़ेस बेहद साफ़ और सरल है ताकि नए विद्यार्थी बिना भ्रमित हुए टाइपिंग शुरू कर सकें। सबसे ऊपर Title Bar होता है जहाँ फ़ाइल का नाम और विंडो बटन दिखते हैं, उसके नीचे Menu Bar और बीच में बड़ा सफेद Text Area होता है। सबसे नीचे Status Bar लाइन नंबर, कॉलम नंबर, ज़ूम प्रतिशत और एनकोडिंग दिखाता है।',
        en: 'The Notepad interface is clean and minimal so beginners can start typing immediately without confusion. At the top lies the Title Bar displaying the filename and window buttons, followed by the Menu Bar and the large white Text Area. At the bottom, the Status Bar shows line number, column number, zoom level, and encoding.',
        simpleHi: 'जब पहली बार Notepad खुलेगा, तो डरने जैसा कुछ नहीं है — स्क्रीन बहुत साफ़ है। सबसे ऊपर Title Bar पर फ़ाइल का नाम दिखता है (सेव न हो तो Untitled)। उसके ठीक नीचे File, Edit, View जैसे मेनू होते हैं, बीच में बड़ा सफ़ेद पन्ना लिखने के लिए, और बिल्कुल नीचे Status Bar जो चुपचाप बताती रहती है कि आपका कर्सर किस लाइन पर है और टेक्स्ट UTF-8 में है या नहीं।',
        simpleEn: 'Opening Notepad for the first time feels refreshingly calm because there is hardly any clutter. At the top, the Title Bar shows the file name ("Untitled" until you save). Below that sit the menus, then the big white page where you type. Along the bottom, the Status Bar quietly tracks your line number, column, zoom level, and encoding.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Title Bar: बिना सेव की गई फ़ाइल का नाम "Untitled - Notepad" दिखाता है (Windows 11 में टैब भी होते हैं)।',
          en: 'Title Bar: Displays "Untitled - Notepad" for unsaved files (Windows 11 also supports multiple tabs).',
        ),
        BilingualText(
          hi: 'Window Controls: Minimize (-), Maximize/Restore (□), और Close (×) बटन।',
          en: 'Window Controls: Minimize (-), Maximize/Restore (□), and Close (×) buttons.',
        ),
        BilingualText(
          hi: 'Menu Bar: File, Edit, Format, View, और Help मेनू (Windows 11 में File, Edit, View व Settings आइकन)।',
          en: 'Menu Bar: File, Edit, Format, View, and Help menus (Windows 11 groups Format inside View and Settings gear).',
        ),
        BilingualText(
          hi: 'Text Area (Workspace): जहाँ यूज़र टेक्स्ट टाइप और एडिट करता है और ब्लिंकिंग कर्सर दिखता है।',
          en: 'Text Area (Workspace): The white region containing the blinking cursor where users type and edit text.',
        ),
        BilingualText(
          hi: 'Scrollbars: लंबा या चौड़ा टेक्स्ट देखने के लिए Vertical और Horizontal स्क्रॉल बार।',
          en: 'Scrollbars: Vertical and Horizontal scrollbars for navigating long or wide text.',
        ),
        BilingualText(
          hi: 'Status Bar: Ln (Line), Col (Column), Zoom %, Line Ending (CRLF), और UTF-8 एनकोडिंग दिखाता है।',
          en: 'Status Bar: Shows Ln (Line), Col (Column), Zoom %, Line Ending (CRLF), and UTF-8 encoding.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n4',
      tag: BilingualText(hi: 'File मेनू', en: 'File Menu'),
      heading: BilingualText(
        hi: '4. File मेनू के सभी महत्वपूर्ण विकल्प',
        en: '4. Essential Options in the File Menu',
      ),
      content: BilingualText(
        hi: 'File मेनू दस्तावेज़ के जीवनचक्र से जुड़े सभी कार्य संभालता है, जैसे नया डॉक्यूमेंट बनाना, पहले से बनी फ़ाइल खोलना, सहेजना, प्रिंट करना और प्रोग्राम बंद करना। यदि आप फ़ाइल में कुछ बदलाव करके बिना सेव किए Exit करते हैं, तो Notepad आपको Save, Don\'t Save या Cancel का विकल्प देकर डेटा सुरक्षित रखता है।',
        en: 'The File menu handles the complete lifecycle of a text file, including creating a new file, opening an existing file, saving, printing, and exiting. If you try to close after editing without saving, Notepad prompts you with Save, Don\'t Save, or Cancel to prevent accidental data loss.',
        simpleHi: 'File मेनू वो जगह है जहाँ आपकी फ़ाइल का पूरा सफ़र चलता है — नई फ़ाइल बनाना, पुरानी खोलना, सेव करना, प्रिंट निकालना और बाहर निकलना। और हाँ, एक बहुत अच्छी बात: अगर आप कुछ लिखकर गलती से बंद (Exit) करने लगें, तो Notepad तुरंत रोककर पूछता है कि Save करना है या नहीं। यानी आपकी मेहनत आसानी से बर्बाद नहीं होती।',
        simpleEn: 'Think of the File menu as the front desk for your document: starting fresh, opening saved files, saving your work, printing, and closing. Better yet, if you forget to save and click Close, Notepad politely stops and asks Save, Don\'t Save, or Cancel so your typing does not vanish by accident.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'New (Ctrl + N): वर्तमान टैब/विंडो में नया खाली नोट बनाता है।',
          en: 'New (Ctrl + N): Creates a blank new document in the current window/tab.',
        ),
        BilingualText(
          hi: 'New Window (Ctrl + Shift + N): एक नई अलग Notepad विंडो खोलता है।',
          en: 'New Window (Ctrl + Shift + N): Opens a separate new Notepad window.',
        ),
        BilingualText(
          hi: 'Open (Ctrl + O): कंप्यूटर में सेव टेक्स्ट फ़ाइल को खोलता है।',
          en: 'Open (Ctrl + O): Opens an existing text file from disk.',
        ),
        BilingualText(
          hi: 'Save (Ctrl + S) व Save As (Ctrl + Shift + S): फ़ाइल को सहेजना या नए नाम/स्थान/एक्सटेंशन से सहेजना।',
          en: 'Save (Ctrl + S) & Save As (Ctrl + Shift + S): Save changes or save under a new name, location, or extension.',
        ),
        BilingualText(
          hi: 'Page Setup और Print (Ctrl + P): पेपर आकार, मार्जिन, हेडर/फ़ुटर तय करके प्रिंट निकालना।',
          en: 'Page Setup and Print (Ctrl + P): Configure paper size, margins, header/footer, and print the document.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n5',
      tag: BilingualText(hi: 'Save बनाम Save As', en: 'Save vs Save As'),
      heading: BilingualText(
        hi: '5. Save और Save As में अंतर',
        en: '5. Difference Between Save and Save As',
      ),
      content: BilingualText(
        hi: 'नए विद्यार्थी अक्सर Save और Save As के बीच भ्रमित होते हैं। पहली बार किसी अनटाइटल फ़ाइल को सहेजते समय दोनों विकल्प एक ही डायलॉग बॉक्स खोलते हैं। लेकिन फ़ाइल एक बार सेव हो जाने के बाद Save उसी फ़ाइल को अपडेट करता है, जबकि Save As उसकी एक नई कॉपी अलग नाम, फ़ोल्डर या एक्सटेंशन के साथ बनाने देता है।',
        en: 'Beginners often confuse Save and Save As. When saving an untitled file for the very first time, both options open the same dialog box. Once saved, Save silently overwrites the existing file with new changes, whereas Save As creates a separate copy under a new filename, folder, or extension.',
        simpleHi: 'Save और Save As में अक्सर लोग अटकते हैं, तो एक आसान उदाहरण समझिए। पहली बार जब आप नई फ़ाइल सेव करते हैं, तो दोनों एक जैसे लगते हैं क्योंकि नाम तो देना ही पड़ेगा। लेकिन एक बार फ़ाइल बन गई, तो Save का मतलब है "उसी कॉपी में नया लिखा हुआ जोड़ दो", और Save As का मतलब है "इसकी एक अलग कॉपी नए नाम या नए फ़ोल्डर में बना दो" — जैसे notes_old.txt के साथ notes_final.txt बनाना।',
        simpleEn: 'Students mix up Save and Save As all the time, so here is an easy way to remember. On a brand-new file, both ask for a name and location. After that, Save simply updates the same file, whereas Save As lets you keep the original safe and create a fresh copy with a new name, folder, or extension — super handy for drafts and backups.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Save (Ctrl + S): पहले से सेव फ़ाइल को बिना पूछे अपडेट करता है।',
          en: 'Save (Ctrl + S): Updates the already saved file without prompting for a new name.',
        ),
        BilingualText(
          hi: 'Save As (Ctrl + Shift + S): हमेशा नया नाम, लोकेशन या फ़ाइल प्रकार (जैसे .html) चुनने का बॉक्स खोलता है।',
          en: 'Save As (Ctrl + Shift + S): Always opens the dialog to pick a new name, folder, or file type (such as .html).',
        ),
        BilingualText(
          hi: 'फ़ाइल का नाम बदलकर बैकअप कॉपी रखने के लिए Save As बहुत उपयोगी है।',
          en: 'Save As is ideal for creating a backup copy or converting a file extension.',
        ),
      ],
      example: BilingualText(
        hi: 'यदि notes.txt में बदलाव करके उसे notes_backup.txt के रूप में रखना हो तो Save As का प्रयोग करें।',
        en: 'To keep an edited version of notes.txt as notes_backup.txt without losing the original, use Save As.',
      ),
    ),
    NoteSection(
      id: 'basic_7_n6',
      tag: BilingualText(hi: 'Edit मेनू', en: 'Edit Menu'),
      heading: BilingualText(
        hi: '6. Edit मेनू — Cut, Copy, Paste और Undo',
        en: '6. Edit Menu — Cut, Copy, Paste, and Undo',
      ),
      content: BilingualText(
        hi: 'टेक्स्ट में सुधार और पुनर्व्यवस्था करने के लिए Edit मेनू के कमांड सबसे अधिक उपयोग होते हैं। Cut किसी चुने हुए टेक्स्ट को उसके मूल स्थान से हटाकर Clipboard में रखता है, जबकि Copy उसकी एक नकल Clipboard में रखता है। Paste उस Clipboard सामग्री को कर्सर की वर्तमान स्थिति पर रख देता है।',
        en: 'Edit menu commands are the most frequently used tools for modifying and rearranging text. Cut removes selected text and places it on the Clipboard, while Copy duplicates it to the Clipboard. Paste inserts whatever is currently on the Clipboard at the cursor location.',
        simpleHi: 'लिखे हुए टेक्स्ट को एक जगह से दूसरी जगह ले जाने के लिए बार-बार मिटाकर दोबारा टाइप करने की ज़रूरत नहीं। Edit मेनू के Cut, Copy और Paste यही झंझट खत्म करते हैं। ऐसे समझिए: Cut मतलब कैंची से काटकर नई जगह चिपकाना, Copy मतलब फ़ोटोकॉपी करके दोनों जगह रखना, और Paste मतलब चिपका देना। ये तीनों अस्थायी तौर पर कंप्यूटर की Clipboard में सामान रखते हैं।',
        simpleEn: 'Never retype text just to move it! Cut, Copy, and Paste inside the Edit menu handle that effortlessly. Think of Cut as snipping text off one spot to move it elsewhere, Copy as making a photocopy while keeping the original, and Paste as dropping whatever is waiting on your Clipboard right at your cursor.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Undo (Ctrl + Z): अंतिम बदलाव को वापस (reverse) करता है।',
          en: 'Undo (Ctrl + Z): Reverses the most recent action or typing change.',
        ),
        BilingualText(
          hi: 'Cut (Ctrl + X), Copy (Ctrl + C), Paste (Ctrl + V): टेक्स्ट मूव और डुप्लिकेट करने की त्रिमूर्ति।',
          en: 'Cut (Ctrl + X), Copy (Ctrl + C), Paste (Ctrl + V): Core trio for moving and duplicating text.',
        ),
        BilingualText(
          hi: 'Delete (Del): चुना हुआ टेक्स्ट बिना Clipboard में भेजे हटा देता है।',
          en: 'Delete (Del): Removes selected text without putting it onto the Clipboard.',
        ),
        BilingualText(
          hi: 'Select All (Ctrl + A): पूरी फ़ाइल के सभी अक्षरों को एक साथ चुन लेता है।',
          en: 'Select All (Ctrl + A): Highlights the entire contents of the document at once.',
        ),
        BilingualText(
          hi: 'Time/Date (F5): कर्सर के स्थान पर वर्तमान समय और तारीख तुरंत डाल देता है।',
          en: 'Time/Date (F5): Inserts the current system time and date directly at the cursor.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n7',
      tag: BilingualText(hi: 'खोज और बदलना', en: 'Find & Replace'),
      heading: BilingualText(
        hi: '7. Find, Replace और Go To का उपयोग',
        en: '7. Using Find, Replace, and Go To',
      ),
      content: BilingualText(
        hi: 'बड़ी टेक्स्ट फ़ाइल में किसी एक शब्द को आँखों से ढूँढना समय बर्बाद करता है। Notepad का Find कमांड तुरंत उस शब्द तक पहुँचा देता है, और Replace उस शब्द को किसी दूसरे शब्द से एक-एक करके या एक ही क्लिक में सभी जगह बदल देता है। Go To कमांड सीधे किसी निश्चित लाइन नंबर पर कूदने के काम आता है।',
        en: 'Scanning a long text file manually wastes time. Notepad\'s Find command instantly locates any word or phrase, while Replace swaps matching text individually or all at once. The Go To command jumps directly to a specified line number.',
        simpleHi: 'मान लीजिए किसी लंबी लिस्ट में आपको "रमेश" नाम ढूँढना है या हर जगह "2025" की जगह "2026" करना है। आँखें गड़ाकर पढ़ेंगे तो थक जाएंगे और एक-आध छूट भी सकता है! इससे बेहतर है Find (Ctrl + F) से शब्द ढूँढिए और Replace (Ctrl + H) से एक ही बार में सब बदल दीजिए। और अगर कोई कहे "सीधे लाइन नंबर 45 पर जाओ", तो Go To (Ctrl + G) तुरंत वहाँ पहुँचा देता है।',
        simpleEn: 'Hunting through a long list with your eyes gets tiring fast, and it is easy to miss a line. Let Find (Ctrl + F) jump straight to any word, and let Replace (Ctrl + H) swap out a mistake everywhere in one click — like changing "2025" to "2026". Need a specific line fast? Go To (Ctrl + G) drops your cursor right there.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Find (Ctrl + F): किसी शब्द को ऊपर या नीचे की दिशा (Up/Down) में खोजता है; F3 से अगला परिणाम (Find Next) दिखता है।',
          en: 'Find (Ctrl + F): Searches Up or Down for a word; press F3 to jump to the next match.',
        ),
        BilingualText(
          hi: 'Match Case: ऑन रखने पर बड़े (UPPERCASE) और छोटे (lowercase) अक्षरों में अंतर रखा जाता है।',
          en: 'Match Case: Makes the search case-sensitive when checked.',
        ),
        BilingualText(
          hi: 'Replace (Ctrl + H): गलत शब्द को सही शब्द से एक बार (Replace) या सभी जगह (Replace All) बदलता है।',
          en: 'Replace (Ctrl + H): Replaces a single occurrence (Replace) or every match (Replace All).',
        ),
        BilingualText(
          hi: 'Go To (Ctrl + G): सीधे किसी लाइन संख्या पर जाने के लिए; क्लासिक Notepad में यह तभी चलता है जब Word Wrap बंद हो।',
          en: 'Go To (Ctrl + G): Jumps directly to a line number; in classic Notepad, it works only when Word Wrap is turned off.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n8',
      tag: BilingualText(hi: 'Format मेनू', en: 'Format Menu'),
      heading: BilingualText(
        hi: '8. Word Wrap और Font सेटिंग्स',
        en: '8. Word Wrap and Font Settings',
      ),
      content: BilingualText(
        hi: 'जब Word Wrap बंद रहता है, तो आप जब तक Enter नहीं दबाते तब तक पूरा पैराग्राफ एक ही लंबी लाइन में दाईं ओर निकलता रहता है। Word Wrap चालू करने पर टेक्स्ट विंडो के किनारे से अपने आप अगली लाइन में मुड़ जाता है। Font विकल्प से पूरी फ़ाइल का लिखावट शैली (Font family), स्टाइल और आकार बदला जा सकता है।',
        en: 'When Word Wrap is disabled, text runs continuously in one long horizontal line until you manually press Enter. Enabling Word Wrap automatically wraps lines visually at the window boundary. The Font setting lets you adjust the typeface, style, and size applied across the entire file.',
        simpleHi: 'अगर कभी Notepad में टाइप करते वक्त आपकी लाइन स्क्रीन से बाहर भागी जाए और दाईं तरफ़ स्क्रॉल करना पड़े, तो समझ जाइए कि Word Wrap बंद है। बस उसे ऑन कर दीजिए — लाइनें किताब की तरह अपने आप किनारे से नीचे मुड़ जाएंगी। और Font सेटिंग से आप अक्षरों की लिखावट और साइज़ थोड़ा बड़ा या साफ़ चुन सकते हैं ताकि आँखों पर ज़ोर न पड़े।',
        simpleEn: 'Ever typed a sentence in Notepad and watched it run endlessly off the right edge? That simply means Word Wrap is turned off. Switch it on and lines neatly wrap back onto the next row, just like a real page. And if the letters look tiny, head into Font to pick a comfortable style and size — remember, one font applies to the whole note.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Word Wrap ऑन होने पर Horizontal Scrollbar गायब हो जाता है।',
          en: 'Enabling Word Wrap hides the horizontal scrollbar.',
        ),
        BilingualText(
          hi: 'Word Wrap केवल स्क्रीन पर दिखने का तरीका बदलता है; यह असली Enter/Line break नहीं जोड़ता।',
          en: 'Word Wrap changes only visual display; it does not insert actual Enter/newline characters.',
        ),
        BilingualText(
          hi: 'Font बदलाव (जैसे Consolas, Arial) सेव फ़ाइल के अंदर स्टोर नहीं होता, केवल देखने के लिए होता है।',
          en: 'Font changes (e.g., Consolas, Arial) are display-only settings and are not stored inside the .txt file.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n9',
      tag: BilingualText(hi: 'View मेनू', en: 'View Menu'),
      heading: BilingualText(
        hi: '9. Zoom और Status Bar नियंत्रण',
        en: '9. Zoom and Status Bar Controls',
      ),
      content: BilingualText(
        hi: 'छोटे अक्षरों को बड़ा करके पढ़ने या एक साथ अधिक टेक्स्ट देखने के लिए View मेनू में Zoom विकल्प दिए गए हैं। इसी मेनू से नीचे का Status Bar दिखाया या छिपाया जा सकता है, जो यह बताता है कि कर्सर वर्तमान में किस लाइन और किस कॉलम पर मौजूद है।',
        en: 'The View menu offers Zoom controls to enlarge small text for comfortable reading or shrink it to view more lines at once. It also toggles the bottom Status Bar, which continuously displays the cursor\'s active line number, column number, zoom percentage, and character encoding.',
        simpleHi: 'पढ़ते समय अक्षर बहुत छोटे लगें तो आँखें सिकोड़ने की ज़रूरत नहीं — View मेनू में Zoom है (या Ctrl दबाकर + और - दबाइए)। वहीं से आप नीचे वाला Status Bar भी ऑन/ऑफ कर सकते हैं, जो आपको लाइन नंबर, कॉलम नंबर, ज़ूम % और UTF-8 जैसी जानकारी एक नज़र में दिखाता रहता है।',
        simpleEn: 'Do not squint at small text — use Zoom in the View menu (or simply hold Ctrl and tap + or -). That same menu toggles the Status Bar along the bottom, which is a quiet little helper telling you your exact line, column, zoom percentage, and file encoding at a glance.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Zoom In: Ctrl + Plus (+) या Ctrl + Mouse Scroll Up।',
          en: 'Zoom In: Ctrl + Plus (+) or Ctrl + Mouse Scroll Up.',
        ),
        BilingualText(
          hi: 'Zoom Out: Ctrl + Minus (-) या Ctrl + Mouse Scroll Down।',
          en: 'Zoom Out: Ctrl + Minus (-) or Ctrl + Mouse Scroll Down.',
        ),
        BilingualText(
          hi: 'Restore Default Zoom (100%): Ctrl + 0 (शून्य)।',
          en: 'Restore Default Zoom (100%): Ctrl + 0 (zero).',
        ),
        BilingualText(
          hi: 'Status Bar दिखाता है: Ln 1, Col 1 | 100% | Windows (CRLF) | UTF-8।',
          en: 'Status Bar displays: Ln 1, Col 1 | 100% | Windows (CRLF) | UTF-8.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n10',
      tag: BilingualText(hi: 'एनकोडिंग', en: 'Encoding'),
      heading: BilingualText(
        hi: '10. Character Encoding — ANSI और UTF-8',
        en: '10. Character Encoding — ANSI and UTF-8',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर हर अक्षर को संख्या के रूप में सेव करता है जिसे Character Encoding कहते हैं। हिंदी (देवनागरी), मराठी, तमिल, इमोजी और अन्य अंतर्राष्ट्रीय भाषाओं को सही तरह से सहेजने के लिए UTF-8 सबसे बेहतरीन मानक है। आधुनिक Windows Notepad डिफ़ॉल्ट रूप से UTF-8 में फ़ाइलें सेव करता है।',
        en: 'Computers store every character as a numeric code using a system called Character Encoding. UTF-8 is the universal standard capable of safely storing English, Hindi (Devanagari), regional scripts, symbols, and emojis together. Modern Windows Notepad saves files using UTF-8 by default.',
        simpleHi: 'ये पॉइंट रोज़ की ज़िंदगी में बहुत काम आता है! कंप्यूटर अंदर से हर अक्षर को नंबर बनाकर रखता है, जिसे Encoding कहते हैं। अगर आप कभी हिंदी, मराठी या इमोजी वाली फ़ाइल सेव करें और बाद में वो अजीब डिब्बों या कचरे जैसे अक्षरों में दिखे, तो समझ जाइए गलत Encoding चुनी गई थी। हमेशा UTF-8 रखिए — ये हिंदी, अंग्रेज़ी और दुनिया की लगभग हर भाषा को बिल्कुल सही बचाकर रखता है।',
        simpleEn: 'Here is a tip that saves real headaches: computers store letters as numbers using Character Encoding. Ever opened a Hindi note and seen weird boxes or scrambled symbols? That usually happens when the wrong encoding was used. Always stick with UTF-8 (the modern Notepad default) so English, Hindi, regional scripts, and even emojis stay crisp and intact.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ANSI: पुरानी अंग्रेज़ी-केंद्रित एनकोडिंग, हिंदी अक्षरों को प्रश्नचिह्न (?) या गड़बड़ चिह्नों में बदल सकती है।',
          en: 'ANSI: Legacy encoding suited mostly for English; Hindi text can turn into question marks (?) or corrupted symbols.',
        ),
        BilingualText(
          hi: 'UTF-8: वेब और सभी आधुनिक सिस्टम के लिए मानक, हिंदी व अंग्रेज़ी दोनों सही सुरक्षित रहते हैं।',
          en: 'UTF-8: Modern universal standard supporting Hindi, English, and global languages reliably.',
        ),
        BilingualText(
          hi: 'UTF-16 LE / BE: Unicode के अन्य स्वरूप जो विशेष सॉफ़्टवेयर आवश्यकताओं में काम आते हैं।',
          en: 'UTF-16 LE / BE: Alternative Unicode encodings used in specialized applications.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n11',
      tag: BilingualText(hi: 'प्रैक्टिकल ट्रिक्स', en: 'Practical Tricks'),
      heading: BilingualText(
        hi: '11. .LOG ऑटो-डायरी ट्रिक और कोडिंग उपयोग',
        en: '11. The .LOG Diary Trick and Basic Coding Uses',
      ),
      content: BilingualText(
        hi: 'Notepad में एक प्रसिद्ध छिपी हुई सुविधा है: यदि आप किसी फ़ाइल की पहली लाइन में बड़े अक्षरों में ठीक .LOG लिखकर सेव कर दें, तो अगली बार जब भी आप वह फ़ाइल खोलेंगे, Notepad अपने आप सबसे नीचे वर्तमान तारीख और समय जोड़ देगा। यह दैनिक उपस्थिति या कार्य लॉग रखने का बेहद सरल तरीका है। इसके अलावा विद्यार्थी HTML वेबपेज बनाने के लिए भी Notepad का उपयोग करते हैं।',
        en: 'Notepad includes a famous built-in diary feature: if you type .LOG in uppercase on the very first line of a file and save it, Notepad automatically appends the current date and time at the bottom every time you reopen the file. Beginners also use Notepad to write and save basic HTML web pages.',
        simpleHi: 'Notepad की एक मज़ेदार सीक्रेट ट्रिक आज़माइए: बिल्कुल पहली लाइन में कैपिटल अक्षरों में सिर्फ़ .LOG लिखकर फ़ाइल सेव कर दीजिए। अब जब भी आप उसे दोबारा खोलेंगे, Notepad अपने आप नीचे आज की तारीख़ और समय लिख देगा — रोज़ की छोटी डायरी या काम का हिसाब रखने के लिए कमाल की चीज़! और हाँ, इसी सादे Notepad में वेबपेज के लिए अपना पहला HTML कोड लिखना भी बहुत आसान है।',
        simpleEn: 'Try this fun built-in trick: type .LOG in capital letters on the very first line of a note and save it. Next time you open that file, Notepad automatically stamps the current date and time at the bottom — effortless for a daily work log or personal diary! It is also a classic beginner scratchpad for writing simple HTML web pages.',
      ),
      codeSnippet: '''.LOG
09:30 AM — Started Basic Computer Course practice.

<!-- Simple HTML saved as index.html (Save as type: All Files) -->
<!DOCTYPE html>
<html>
<head><title>My First Page</title></head>
<body>
  <h1>Hello from Notepad!</h1>
</body>
</html>''',
      keyPoints: [
        BilingualText(
          hi: '.LOG हमेशा सबसे पहली लाइन पर और बिल्कुल बड़े अक्षरों (UPPERCASE) में होना चाहिए।',
          en: '.LOG must appear on the very first line in uppercase letters.',
        ),
        BilingualText(
          hi: 'HTML फ़ाइल सेव करते समय "Save as type" को "All Files (*.*)" चुनकर नाम के अंत में .html लिखें।',
          en: 'When saving an HTML file, set "Save as type" to "All Files (*.*)" and add .html at the end of the filename.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_7_n12',
      tag: BilingualText(hi: 'प्रिंटिंग व सुरक्षा', en: 'Printing & Safety'),
      heading: BilingualText(
        hi: '12. Page Setup, Printing और सुरक्षित उपयोग के नियम',
        en: '12. Page Setup, Printing, and Good Habits',
      ),
      content: BilingualText(
        hi: 'Notepad में Print देने से पहले Page Setup की जाँच करना आवश्यक है ताकि टेक्स्ट पेपर से बाहर न कटे। Page Setup में आप पेपर साइज़ (जैसे A4), Portrait या Landscape ओरिएंटेशन, मार्जिन और हेडर/फ़ुटर सेट कर सकते हैं। नोटपैड की कुछ स्पेशल हेडर/फ़ुटर कोड जैसे &f फ़ाइल का नाम और &p पेज नंबर प्रिंट करती हैं।',
        en: 'Before printing from Notepad, checking Page Setup helps avoid clipped margins or unwanted page breaks. Inside Page Setup, you can configure paper size (like A4), Portrait or Landscape orientation, margins, and custom headers/footers. Notepad also supports special header/footer codes such as &f for filename and &p for page number.',
        simpleHi: 'सीधे Ctrl + P दबाकर प्रिंट निकालने से पहले एक बार Page Setup ज़रूर देख लिया कीजिए, वरना कई बार दाईं तरफ़ के शब्द पेपर से बाहर कट जाते हैं। वहाँ A4 साइज़, Portrait या Landscape, और थोड़े साफ़ मार्जिन सेट कर लीजिए। एक प्यारा शॉर्टकट कोड भी है: हेडर या फ़ुटर में &f लिखने से फ़ाइल का नाम और &p लिखने से पेज नंबर अपने आप छप जाता है।',
        simpleEn: 'Before hitting Print, take ten seconds to peek at Page Setup — it saves you from chopped-off lines and wasted paper. Pick A4 size, Portrait or Landscape, and comfortable margins. You can even drop &f in the header/footer to auto-print the filename, or &p to number every page cleanly.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Header/Footer कोड: &f (फ़ाइल नाम), &p (पेज नंबर), &d (तारीख), &t (समय)।',
          en: 'Header/Footer codes: &f (filename), &p (page number), &d (date), &t (time).',
        ),
        BilingualText(
          hi: 'बड़ी फ़ाइल टाइप करते समय हर 2–3 मिनट पर Ctrl + S दबाने की आदत डालें।',
          en: 'Build the habit of pressing Ctrl + S every 2–3 minutes while writing long notes.',
        ),
        BilingualText(
          hi: 'संवेदनशील पासवर्ड या बैंक PIN बिना एन्क्रिप्शन के साधारण .txt फ़ाइल में कभी न लिखें।',
          en: 'Never store sensitive passwords or banking PINs inside an unencrypted plain .txt file.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Plain Text (प्लेन टेक्स्ट)', en: 'Plain Text'),
      definition: BilingualText(
        hi: 'ऐसा साधारण टेक्स्ट जिसमें केवल अक्षर, संख्याएँ और चिह्न होते हैं, लेकिन कोई बोल्ड, रंग या फ़ॉन्ट फ़ॉर्मेटिंग नहीं होती।',
        en: 'Unformatted raw text consisting only of characters, numbers, and symbols without bold, colors, or embedded images.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'File Extension (.txt)', en: 'File Extension (.txt)'),
      definition: BilingualText(
        hi: 'फ़ाइल के नाम के अंत में डॉट के बाद लगा छोटा कोड जो ऑपरेटिंग सिस्टम को बताता है कि फ़ाइल किस प्रकार की है।',
        en: 'A short suffix after a dot in a filename indicating the file type and default program to open it.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Word Wrap (वर्ड रैप)', en: 'Word Wrap'),
      definition: BilingualText(
        hi: 'वह सुविधा जो लंबी लाइन को विंडो के किनारे पहुँचते ही बिना Enter दबाए स्वतः अगली पंक्ति में दिखाती है।',
        en: 'A display feature that automatically wraps long lines onto the next visual line at the window edge.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Clipboard (क्लिपबोर्ड)', en: 'Clipboard'),
      definition: BilingualText(
        hi: 'कंप्यूटर की अस्थायी मेमोरी जो Cut या Copy किए गए टेक्स्ट को Paste होने तक सहेज कर रखती है।',
        en: 'A temporary memory buffer that holds Cut or Copied content until you Paste it elsewhere.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Cursor / Insertion Point', en: 'Cursor / Insertion Point'),
      definition: BilingualText(
        hi: 'टेक्स्ट एरिया में झिलमिलाती हुई खड़ी रेखा जो बताती है कि अगला अक्षर कहाँ टाइप होगा।',
        en: 'The blinking vertical line inside the text area marking where typed characters will appear.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Encoding (UTF-8)', en: 'Encoding (UTF-8)'),
      definition: BilingualText(
        hi: 'अक्षरों को बाइनरी संख्याओं में बदलकर सहेजने की नियम प्रणाली; हिंदी के लिए UTF-8 अनिवार्य है।',
        en: 'The standard mapping that converts text characters into binary codes for storage; UTF-8 supports Hindi and global scripts.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Find and Replace', en: 'Find and Replace'),
      definition: BilingualText(
        hi: 'टेक्स्ट फ़ाइल में किसी विशिष्ट शब्द को खोजना और उसे किसी अन्य शब्द से बदलना।',
        en: 'A utility to search for a specific word or phrase and substitute it with another automatically.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Status Bar (स्टेटस बार)', en: 'Status Bar'),
      definition: BilingualText(
        hi: 'विंडो के सबसे नीचे की पट्टी जो लाइन नंबर, कॉलम नंबर, ज़ूम स्तर और एनकोडिंग दिखाती है।',
        en: 'The bottom bar displaying cursor line/column position, zoom level, line endings, and encoding.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Notepad बनाम WordPad बनाम MS Word',
        en: 'Notepad vs WordPad vs MS Word',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Notepad', en: 'Notepad'),
        BilingualText(hi: 'WordPad', en: 'WordPad'),
        BilingualText(hi: 'MS Word', en: 'MS Word'),
      ],
      rows: [
        [
          BilingualText(hi: 'डिफ़ॉल्ट एक्सटेंशन', en: 'Default Extension'),
          BilingualText(hi: '.txt', en: '.txt'),
          BilingualText(hi: '.rtf', en: '.rtf'),
          BilingualText(hi: '.docx', en: '.docx'),
        ],
        [
          BilingualText(hi: 'फ़ॉर्मेटिंग (Bold/Color)', en: 'Formatting (Bold/Color)'),
          BilingualText(hi: 'नहीं (Plain text)', en: 'No (Plain text)'),
          BilingualText(hi: 'सीमित / बेसिक', en: 'Basic'),
          BilingualText(hi: 'उन्नत / पूर्ण', en: 'Advanced / Full'),
        ],
        [
          BilingualText(hi: 'इमेज व टेबल', en: 'Images & Tables'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'इमेज हाँ, टेबल सीमित', en: 'Images yes, limited tables'),
          BilingualText(hi: 'दोनों पूर्ण रूप से', en: 'Full support'),
        ],
        [
          BilingualText(hi: 'लागत / उपलब्धता', en: 'Cost / Availability'),
          BilingualText(hi: 'Windows में मुफ़्त', en: 'Free with Windows'),
          BilingualText(hi: 'पुराने Windows में मुफ़्त', en: 'Free in older Windows'),
          BilingualText(hi: 'पेड (MS Office)', en: 'Paid (MS Office)'),
        ],
        [
          BilingualText(hi: 'सर्वोत्तम उपयोग', en: 'Best Use'),
          BilingualText(hi: 'नोट्स, कोड, लॉग', en: 'Notes, code, logs'),
          BilingualText(hi: 'सामान्य पत्र', en: 'Simple letters'),
          BilingualText(hi: 'रिपोर्ट, बुक, रिज़्यूमे', en: 'Reports, books, resumes'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Save बनाम Save As तुलना',
        en: 'Save vs Save As Comparison',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Aspect'),
        BilingualText(hi: 'Save', en: 'Save'),
        BilingualText(hi: 'Save As', en: 'Save As'),
      ],
      rows: [
        [
          BilingualText(hi: 'शॉर्टकट की', en: 'Shortcut Key'),
          BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
          BilingualText(hi: 'Ctrl + Shift + S', en: 'Ctrl + Shift + S'),
        ],
        [
          BilingualText(hi: 'पहले से सेव फ़ाइल पर प्रभाव', en: 'Effect on Saved File'),
          BilingualText(hi: 'उसी फ़ाइल को अपडेट करता है', en: 'Updates the existing file'),
          BilingualText(hi: 'नई कॉपी बनाता है', en: 'Creates a new separate copy'),
        ],
        [
          BilingualText(hi: 'डायलॉग बॉक्स खुलना', en: 'Dialog Box'),
          BilingualText(hi: 'केवल पहली बार', en: 'Only the first time'),
          BilingualText(hi: 'हर बार खुलता है', en: 'Opens every single time'),
        ],
        [
          BilingualText(hi: 'फ़ॉर्मेट/एक्सटेंशन बदलना', en: 'Change Extension'),
          BilingualText(hi: 'संभव नहीं', en: 'Not possible directly'),
          BilingualText(hi: 'आसानी से संभव (.html, .bat)', en: 'Easily possible (.html, .bat)'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'Notepad विंडो लेआउट आरेख',
        en: 'Notepad Window Layout Diagram',
      ),
      ascii: r'''+-----------------------------------------------------------+
| Untitled - Notepad                              [_] [□] [X] | <- Title Bar
+-----------------------------------------------------------+
| File   Edit   Format   View   Help                        | <- Menu Bar
+-----------------------------------------------------------+
|                                                           |
|  Hello! Welcome to Basic Computer Course.|                | <- Cursor
|  Notepad saves clean plain text files (.txt).             |
|                                                           | <- Text Area
|                                                           |
+-----------------------------------------------------------+
| Ln 1, Col 42         | 100% | Windows (CRLF) | UTF-8      | <- Status Bar
+-----------------------------------------------------------+''',
      caption: BilingualText(
        hi: 'क्लासिक Windows Notepad विंडो के मुख्य भाग: Title Bar, Menu Bar, Text Area और Status Bar।',
        en: 'Main components of classic Windows Notepad: Title Bar, Menu Bar, Text Area, and Status Bar.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Notepad फ़ाइल सेविंग वर्कफ़्लो',
        en: 'Notepad File Saving Workflow',
      ),
      ascii: r'''[Type Text in Notepad]
          |
          v
  [Press Ctrl + S] ---> (Already Saved?) -- YES --> [Updates Same .txt File]
                               |
                              NO
                               v
                   [Choose Folder & Name]
                               |
                               v
                 [Select Encoding: UTF-8]
                               |
                               v
                     [Click Save Button]''',
      caption: BilingualText(
        hi: 'Ctrl + S दबाने पर नई बनाम पहले से सेव की गई फ़ाइल के साथ Notepad का व्यवहार।',
        en: 'How Notepad handles Ctrl + S for a brand-new file versus an already saved file.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + N — New file (नई फ़ाइल)',
    'Ctrl + O — Open file (फ़ाइल खोलें)',
    'Ctrl + S — Save file (फ़ाइल सेव करें)',
    'Ctrl + Shift + S — Save As (नए नाम से सेव करें)',
    'Ctrl + P — Print document (प्रिंट करें)',
    'Ctrl + Z — Undo last action (अंतिम कार्य वापस करें)',
    'Ctrl + X / C / V — Cut / Copy / Paste',
    'Ctrl + A — Select All text (पूरा टेक्स्ट चुनें)',
    'Ctrl + F / H — Find / Replace text',
    'F5 — Insert current Time and Date (समय व तारीख जोड़ें)',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'Notepad Windows का हल्का, तेज़ और बिल्ट-इन प्लेन टेक्स्ट एडिटर है।',
      en: 'Notepad is a fast, lightweight, built-in plain text editor in Windows.',
    ),
    BilingualText(
      hi: 'इसका डिफ़ॉल्ट फ़ाइल एक्सटेंशन .txt होता है और रन कमांड notepad है।',
      en: 'Its default file extension is .txt and its Run command is notepad.',
    ),
    BilingualText(
      hi: 'यह अक्षरों पर अलग-अलग रंग, बोल्ड, इटैलिक, टेबल या इमेज सपोर्ट नहीं करता।',
      en: 'It does not support rich formatting like bold, colors, tables, or images.',
    ),
    BilingualText(
      hi: 'Save (Ctrl + S) उसी फ़ाइल को अपडेट करता है जबकि Save As (Ctrl + Shift + S) नई कॉपी या अलग एक्सटेंशन बनाता है।',
      en: 'Save (Ctrl + S) updates the current file, whereas Save As (Ctrl + Shift + S) creates a new copy or extension.',
    ),
    BilingualText(
      hi: 'Word Wrap टेक्स्ट को विंडो के किनारे से स्वतः मोड़ता है, और Font बदलाव केवल देखने के लिए होता है।',
      en: 'Word Wrap wraps text visually at the window edge, and Font changes affect display only.',
    ),
    BilingualText(
      hi: 'Find (Ctrl + F), Replace (Ctrl + H), और Go To (Ctrl + G) बड़ी फ़ाइल संपादन को बहुत तेज़ बनाते हैं।',
      en: 'Find (Ctrl + F), Replace (Ctrl + H), and Go To (Ctrl + G) speed up editing long files.',
    ),
    BilingualText(
      hi: 'हिंदी और अन्य भाषाओं को सुरक्षित रखने के लिए UTF-8 एनकोडिंग चुनना चाहिए।',
      en: 'Use UTF-8 encoding to safely store Hindi and multilingual characters.',
    ),
    BilingualText(
      hi: 'पहली लाइन में .LOG लिखकर ऑटो-टाइमस्टैम्प डायरी तथा All Files चुनकर .html वेबपेज बनाए जा सकते हैं।',
      en: 'Typing .LOG on line 1 creates an auto-timestamped diary, and choosing All Files lets you save .html web pages.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_7_p1',
      title: BilingualText(
        hi: 'दैनिक अध्ययन लॉग (.LOG डायरी) बनाना',
        en: 'Create an Auto-Timestamped Study Log (.LOG)',
      ),
      objective: BilingualText(
        hi: 'Notepad की .LOG सुविधा का उपयोग करके ऐसी फ़ाइल बनाना जो हर बार खुलने पर वर्तमान तारीख और समय जोड़ दे।',
        en: 'Use Notepad\'s .LOG feature to build a study journal that automatically records date and time on every launch.',
      ),
      toolName: 'Windows Notepad',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'Win + R दबाएँ, notepad लिखें और Enter दबाएँ।',
          en: 'Press Win + R, type notepad, and press Enter.',
        ),
        BilingualText(
          hi: 'सबसे पहली लाइन पर बिल्कुल बड़े अक्षरों में .LOG टाइप करें और Enter दबाएँ।',
          en: 'Type .LOG in uppercase on the very first line and press Enter.',
        ),
        BilingualText(
          hi: 'Ctrl + S दबाएँ, Encoding में UTF-8 जाँचें और Desktop पर StudyLog.txt नाम से सेव करें।',
          en: 'Press Ctrl + S, confirm encoding is UTF-8, and save on Desktop as StudyLog.txt.',
        ),
        BilingualText(
          hi: 'Notepad बंद करें और StudyLog.txt को डबल-क्लिक करके दोबारा खोलें।',
          en: 'Close Notepad and double-click StudyLog.txt to reopen it.',
        ),
        BilingualText(
          hi: 'आप देखेंगे कि नीचे तारीख और समय स्वतः जुड़ गया है। इसके आगे अपनी आज की पढ़ाई लिखकर सेव करें।',
          en: 'Observe the automatically added date and time at the bottom. Write today\'s topic and press Ctrl + S.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'StudyLog.txt हर बार खुलने पर नया टाइमस्टैम्प जोड़ती है और आपके अध्ययन नोट्स सुरक्षित रखती है।',
        en: 'StudyLog.txt appends a fresh timestamp on every open and stores chronological study notes.',
      ),
    ),
    PracticalTask(
      id: 'basic_7_p2',
      title: BilingualText(
        hi: 'Find/Replace और पहला HTML पेज अभ्यास',
        en: 'Find/Replace Practice and First HTML Page',
      ),
      objective: BilingualText(
        hi: 'टेक्स्ट सुधारने के लिए Replace (Ctrl + H) और All Files मोड से .html वेबपेज सेव करना सीखना।',
        en: 'Practice replacing words quickly with Ctrl + H and saving a basic .html web page using All Files mode.',
      ),
      toolName: 'Windows Notepad & Browser',
      duration: '20 mins',
      steps: [
        BilingualText(
          hi: 'Notepad खोलें और एक 4–5 लाइन का छोटा परिचय पैराग्राफ लिखें जिसमें एक शब्द "schol" कम से कम तीन बार गलत हो।',
          en: 'Open Notepad and type a 4–5 line introduction containing the misspelled word "schol" at least three times.',
        ),
        BilingualText(
          hi: 'Ctrl + H दबाएँ, Find what में schol और Replace with में school भरकर Replace All पर क्लिक करें।',
          en: 'Press Ctrl + H, enter schol in Find what and school in Replace with, then click Replace All.',
        ),
        BilingualText(
          hi: 'अब एक नई फ़ाइल (Ctrl + N) लेकर छोटा HTML कोड लिखें जिसमें <h1> में आपका नाम हो।',
          en: 'Create a new file (Ctrl + N) and type a simple HTML snippet displaying your name inside <h1> tags.',
        ),
        BilingualText(
          hi: 'Ctrl + Shift + S (Save As) दबाएँ, Save as type में "All Files (*.*)" चुनें और नाम welcome.html रखकर सेव करें।',
          en: 'Press Ctrl + Shift + S (Save As), choose "All Files (*.*)" as Save as type, and save as welcome.html.',
        ),
        BilingualText(
          hi: 'welcome.html पर डबल-क्लिक करके इसे Chrome या Edge ब्राउज़र में खोलकर देखें।',
          en: 'Double-click welcome.html to view your web page inside Chrome or Edge browser.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सभी गलत शब्द एक क्लिक में सही हो जाते हैं और welcome.html ब्राउज़र में हेडिंग के रूप में दिखता है।',
        en: 'All typos are corrected instantly and welcome.html opens cleanly in the browser showing your heading.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'आप Notepad में बिना Save as type बदले welcome.html सेव करते हैं तो क्या होता है?',
        en: 'What happens if you save welcome.html in Notepad without changing "Save as type"?',
      ),
      answer: BilingualText(
        hi: 'यह फ़ाइल welcome.html.txt के नाम से टेक्स्ट फ़ाइल के रूप में सेव हो जाएगी और ब्राउज़र में वेबपेज की तरह नहीं खुलेगी। सही .html एक्सटेंशन के लिए "Save as type" को "All Files (*.*)" चुनना ज़रूरी है।',
        en: 'It gets saved as welcome.html.txt, a plain text file that will not render as a web page in a browser. You must switch "Save as type" to "All Files (*.*)" so it saves strictly as welcome.html.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Notepad में हिंदी टाइप करके सेव करने पर प्रश्नचिह्न (?) दिख रहे हैं — इसे कैसे ठीक करेंगे?',
        en: 'Hindi characters turned into question marks (?) after saving in Notepad — how do you fix it?',
      ),
      answer: BilingualText(
        hi: 'यह समस्या ANSI एनकोडिंग चुनने से होती है। Save As डायलॉग बॉक्स में नीचे Encoding ड्रॉप-डाउन से UTF-8 चुनकर फ़ाइल को दोबारा सेव करें।',
        en: 'This happens when saving with ANSI encoding. Open Save As, change the Encoding dropdown at the bottom to UTF-8, and save the file again.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक 500 लाइन की फ़ाइल में सीधे लाइन नंबर 320 पर कैसे जाएँगे?',
        en: 'How will you jump directly to line 320 in a 500-line Notepad file?',
      ),
      answer: BilingualText(
        hi: 'पहले Format मेनू (या View) से सुनिश्चित करें कि Word Wrap बंद (unchecked) है। इसके बाद Ctrl + G दबाएँ, Line number बॉक्स में 320 लिखें और Go To पर क्लिक करें।',
        en: 'First ensure Word Wrap is unchecked in the Format (or View) menu. Then press Ctrl + G, enter 320 in the Line number box, and click Go To.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'basic_7_q1',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad का डिफ़ॉल्ट फ़ाइल एक्सटेंशन क्या होता है?',
        en: 'What is the default file extension of Notepad?',
      ),
      options: [
        BilingualText(hi: '.doc', en: '.doc'),
        BilingualText(hi: '.txt', en: '.txt'),
        BilingualText(hi: '.rtf', en: '.rtf'),
        BilingualText(hi: '.pdf', en: '.pdf'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Notepad प्लेन टेक्स्ट फ़ाइलें .txt एक्सटेंशन के साथ सेव करता है।',
        en: 'Notepad saves plain text files with the .txt extension.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q2',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Run डायलॉग (Win + R) से Notepad खोलने का कमांड क्या है?',
        en: 'Which command opens Notepad from the Run dialog (Win + R)?',
      ),
      options: [
        BilingualText(hi: 'winword', en: 'winword'),
        BilingualText(hi: 'wordpad', en: 'wordpad'),
        BilingualText(hi: 'notepad', en: 'notepad'),
        BilingualText(hi: 'mspaint', en: 'mspaint'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Run बॉक्स में notepad टाइप करके Enter दबाने से Notepad खुलता है।',
        en: 'Typing notepad in the Run dialog launches Windows Notepad.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q3',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में वर्तमान समय और तारीख जोड़ने के लिए कौन सी फ़ंक्शन की दबाते हैं?',
        en: 'Which function key inserts the current time and date in Notepad?',
      ),
      options: [
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'F3', en: 'F3'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F7', en: 'F7'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'F5 दबाने से कर्सर के स्थान पर तुरंत समय और दिनांक जुड़ जाता है।',
        en: 'Pressing F5 inserts the current system time and date at the cursor.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q4',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में Replace डायलॉग बॉक्स खोलने का शॉर्टकट क्या है?',
        en: 'What is the shortcut key to open Replace in Notepad?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'),
        BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'),
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        BilingualText(hi: 'Ctrl + G', en: 'Ctrl + G'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + H से Find and Replace बॉक्स खुलता है, जबकि Ctrl + F केवल Find खोलता है।',
        en: 'Ctrl + H opens the Replace dialog, while Ctrl + F opens Find.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q5',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सी सुविधा Notepad में उपलब्ध नहीं है?',
        en: 'Which of the following features is NOT available in Notepad?',
      ),
      options: [
        BilingualText(hi: 'Word Wrap', en: 'Word Wrap'),
        BilingualText(hi: 'Find and Replace', en: 'Find and Replace'),
        BilingualText(hi: 'चित्र (Images) जोड़ना', en: 'Inserting Images'),
        BilingualText(hi: 'Print करना', en: 'Printing'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Notepad केवल प्लेन टेक्स्ट एडिटर है, इसलिए इसमें चित्र या टेबल नहीं जोड़े जा सकते।',
        en: 'Because Notepad is a plain text editor, it cannot embed images or tables.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q6',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Word Wrap चालू करने पर कौन सा विकल्प गायब हो जाता है?',
        en: 'What disappears when Word Wrap is turned ON in Notepad?',
      ),
      options: [
        BilingualText(hi: 'Title Bar', en: 'Title Bar'),
        BilingualText(hi: 'Horizontal Scrollbar', en: 'Horizontal Scrollbar'),
        BilingualText(hi: 'Menu Bar', en: 'Menu Bar'),
        BilingualText(hi: 'Cursor', en: 'Cursor'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'टेक्स्ट विंडो की चौड़ाई में स्वतः मुड़ जाता है, इसलिए दाएँ-बाएँ स्क्रॉल करने वाले बार की ज़रूरत नहीं रहती।',
        en: 'Lines wrap inside the window width, so the horizontal scrollbar is no longer needed.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q7',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad फ़ाइल को नए नाम या नए स्थान पर सहेजने के लिए कौन सा शॉर्टकट उपयोग होता है?',
        en: 'Which shortcut saves a Notepad file under a new name or location?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + Shift + S', en: 'Ctrl + Shift + S'),
        BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
        BilingualText(hi: 'Ctrl + O', en: 'Ctrl + O'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + S Save As डायलॉग खोलता है।',
        en: 'Ctrl + Shift + S opens the Save As dialog box.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q8',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'हिंदी टेक्स्ट को सही तरह से सहेजने के लिए कौन सी एनकोडिंग चुननी चाहिए?',
        en: 'Which encoding should be selected to store Hindi text properly?',
      ),
      options: [
        BilingualText(hi: 'ANSI', en: 'ANSI'),
        BilingualText(hi: 'ASCII केवल', en: 'ASCII only'),
        BilingualText(hi: 'UTF-8', en: 'UTF-8'),
        BilingualText(hi: 'Binary Raw', en: 'Binary Raw'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'UTF-8 देवनागरी सहित दुनिया की लगभग सभी भाषाओं को सही सहेजता है।',
        en: 'UTF-8 reliably encodes Hindi (Devanagari) and global scripts.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q9',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'फ़ाइल के सबसे ऊपर क्या लिखने से Notepad खुलते ही ऑटो-डेट और टाइम जोड़ देता है?',
        en: 'Typing what on the first line makes Notepad auto-append the date and time on reopen?',
      ),
      options: [
        BilingualText(hi: '#DATE', en: '#DATE'),
        BilingualText(hi: '.LOG', en: '.LOG'),
        BilingualText(hi: '@TIME', en: '@TIME'),
        BilingualText(hi: 'AUTO.TXT', en: 'AUTO.TXT'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'पहली लाइन पर बड़े अक्षरों में .LOG लिखकर सेव करने से हर बार फ़ाइल खोलने पर टाइमस्टैम्प जुड़ता है।',
        en: 'Typing uppercase .LOG on line 1 triggers automatic timestamping whenever the file is reopened.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q10',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'क्लासिक Notepad में "Go To" (Ctrl + G) विकल्प किस स्थिति में काम करता है?',
        en: 'When does the "Go To" (Ctrl + G) option work in classic Notepad?',
      ),
      options: [
        BilingualText(hi: 'जब Font Arial हो', en: 'When Font is Arial'),
        BilingualText(hi: 'जब Word Wrap बंद (OFF) हो', en: 'When Word Wrap is OFF'),
        BilingualText(hi: 'जब Status Bar छिपा हो', en: 'When Status Bar is hidden'),
        BilingualText(hi: 'जब ज़ूम 200% हो', en: 'When Zoom is 200%'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'क्लासिक Notepad में लाइन संख्या तभी सटीक रहती है जब Word Wrap बंद हो।',
        en: 'Go To requires Word Wrap to be turned OFF in classic Notepad so physical lines map accurately.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q11',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में ज़ूम को वापस सामान्य 100% पर लाने का शॉर्टकट क्या है?',
        en: 'Which shortcut resets Notepad zoom back to default 100%?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + 1', en: 'Ctrl + 1'),
        BilingualText(hi: 'Ctrl + 0', en: 'Ctrl + 0'),
        BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
        BilingualText(hi: 'Ctrl + Esc', en: 'Ctrl + Esc'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + 0 (शून्य) ज़ूम को तुरंत 100% पर रीसेट कर देता है।',
        en: 'Ctrl + 0 (zero) resets the zoom level to 100%.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q12',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'बिना सेव की गई नई Notepad फ़ाइल के Title Bar में डिफ़ॉल्ट रूप से क्या नाम दिखता है?',
        en: 'What default name appears on the Title Bar of a new unsaved Notepad file?',
      ),
      options: [
        BilingualText(hi: 'Document1', en: 'Document1'),
        BilingualText(hi: 'Book1', en: 'Book1'),
        BilingualText(hi: 'Untitled', en: 'Untitled'),
        BilingualText(hi: 'NewText', en: 'NewText'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Notepad बिना नाम की फ़ाइल को "Untitled" कहता है, जबकि MS Word उसे Document1 कहता है।',
        en: 'Notepad uses "Untitled", whereas MS Word uses Document1.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q13',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Status Bar पर लिखा "Ln 4, Col 12" क्या दर्शाता है?',
        en: 'What does "Ln 4, Col 12" on the Notepad Status Bar indicate?',
      ),
      options: [
        BilingualText(hi: '4 पेज और 12 शब्द', en: '4 pages and 12 words'),
        BilingualText(hi: 'चौथी लाइन और 12वाँ कॉलम/अक्षर स्थान', en: 'Line 4 and Column 12 cursor position'),
        BilingualText(hi: 'फ़ाइल आकार 4.12 KB', en: 'File size 4.12 KB'),
        BilingualText(hi: '12 लाइनें और 4 पैराग्राफ', en: '12 lines and 4 paragraphs'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ln का अर्थ Line और Col का अर्थ Column होता है जो कर्सर का स्थान बताता है।',
        en: 'Ln stands for Line and Col stands for Column, tracking exact cursor position.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q14',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Find (Ctrl + F) के बाद उसी शब्द का अगला परिणाम देखने के लिए कौन सी कुंजी दबाएँगे?',
        en: 'After using Find, which key jumps directly to the next match?',
      ),
      options: [
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F3', en: 'F3'),
        BilingualText(hi: 'F4', en: 'F4'),
        BilingualText(hi: 'F8', en: 'F8'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'F3 Find Next कमांड चलाता है और अगले मिलते-जुलते शब्द को चुनता है।',
        en: 'F3 invokes Find Next to locate the following occurrence.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q15',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में पूरा टेक्स्ट एक साथ सेलेक्ट करने के लिए क्या दबाते हैं?',
        en: 'Which shortcut selects all text in Notepad at once?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ctrl + A से Select All कमांड चलता है।',
        en: 'Ctrl + A executes Select All.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q16',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad के Page Setup Header/Footer में फ़ाइल का नाम प्रिंट करने का कोड क्या है?',
        en: 'Which code prints the filename in Notepad\'s Page Setup Header or Footer?',
      ),
      options: [
        BilingualText(hi: '&f', en: '&f'),
        BilingualText(hi: '&n', en: '&n'),
        BilingualText(hi: '&p', en: '&p'),
        BilingualText(hi: '&d', en: '&d'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '&f फ़ाइल नाम, &p पेज नंबर, &d तारीख और &t समय के लिए उपयोग होता है।',
        en: '&f prints the filename, while &p is page number, &d is date, and &t is time.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q17',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Cut या Copy किया गया टेक्स्ट Paste होने से पहले कहाँ सुरक्षित रहता है?',
        en: 'Where is Cut or Copied text temporarily stored before Pasting?',
      ),
      options: [
        BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
        BilingualText(hi: 'Clipboard', en: 'Clipboard'),
        BilingualText(hi: 'Control Panel', en: 'Control Panel'),
        BilingualText(hi: 'BIOS', en: 'BIOS'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Clipboard अस्थायी मेमोरी क्षेत्र है जहाँ Cut या Copy डेटा रहता है।',
        en: 'The Clipboard is a temporary memory buffer holding Cut/Copied items.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q18',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में नई अलग विंडो खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut opens a separate new Notepad window?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
        BilingualText(hi: 'Ctrl + Shift + N', en: 'Ctrl + Shift + N'),
        BilingualText(hi: 'Ctrl + W', en: 'Ctrl + W'),
        BilingualText(hi: 'Alt + N', en: 'Alt + N'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + N से एक अलग नई Notepad विंडो खुलती है।',
        en: 'Ctrl + Shift + N opens a new separate Notepad window.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q19',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Find बॉक्स में "Match case" चुनने से क्या होता है?',
        en: 'What does checking "Match case" inside the Find dialog do?',
      ),
      options: [
        BilingualText(hi: 'सभी अक्षरों को बोल्ड करता है', en: 'Makes all text bold'),
        BilingualText(hi: 'बड़े और छोटे अक्षरों में अंतर करके खोजता है', en: 'Performs a case-sensitive search'),
        BilingualText(hi: 'फ़ाइल को सेव करता है', en: 'Saves the file'),
        BilingualText(hi: 'फ़ाइल का नाम बदलता है', en: 'Renames the file'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Match case चालू होने पर "Apple" और "apple" अलग शब्द माने जाते हैं।',
        en: 'When Match case is checked, "Apple" and "apple" are treated differently.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_q20',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Notepad में HTML फ़ाइल सेव करते समय "Save as type" क्या चुनना चाहिए?',
        en: 'When saving an HTML file in Notepad, what should "Save as type" be set to?',
      ),
      options: [
        BilingualText(hi: 'Text Documents (*.txt)', en: 'Text Documents (*.txt)'),
        BilingualText(hi: 'All Files (*.*)', en: 'All Files (*.*)'),
        BilingualText(hi: 'Rich Text (*.rtf)', en: 'Rich Text (*.rtf)'),
        BilingualText(hi: 'PDF (*.pdf)', en: 'PDF (*.pdf)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'All Files (*.*) चुनने से .txt स्वतः नहीं जुड़ता और फ़ाइल सही .html के रूप में सेव होती है।',
        en: 'Choosing All Files (*.*) prevents Notepad from appending .txt automatically.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'basic_7_fb1',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Notepad केवल ________ टेक्स्ट को सपोर्ट करता है।',
        en: 'Notepad supports only ________ text.',
      ),
      acceptedAnswers: ['plain', 'प्लेन'],
      explanation: BilingualText(
        hi: 'Notepad एक प्लेन टेक्स्ट एडिटर है।',
        en: 'Notepad is strictly a plain text editor.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb2',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Notepad फ़ाइल का डिफ़ॉल्ट एक्सटेंशन ________ होता है।',
        en: 'The default extension of a Notepad file is ________.',
      ),
      acceptedAnswers: ['.txt', 'txt'],
      explanation: BilingualText(
        hi: 'टेक्स्ट डॉक्यूमेंट .txt एक्सटेंशन से सेव होते हैं।',
        en: 'Text documents are saved with the .txt extension.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb3',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बिना सेव की गई नई Notepad फ़ाइल का शीर्षक ________ होता है।',
        en: 'An unsaved new Notepad file is named ________ in the Title Bar.',
      ),
      acceptedAnswers: ['untitled'],
      explanation: BilingualText(
        hi: 'सेव करने से पहले यह Untitled नाम दिखाता है।',
        en: 'Before saving, Notepad displays Untitled.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb4',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'टेक्स्ट को विंडो के किनारे से स्वतः अगली लाइन में मोड़ने की सुविधा ________ कहलाती है।',
        en: 'Automatically wrapping lines at the window edge is called ________.',
      ),
      acceptedAnswers: ['word wrap', 'wordwrap'],
      explanation: BilingualText(
        hi: 'Word Wrap दृश्य रूप से टेक्स्ट को विंडो के भीतर रखता है।',
        en: 'Word Wrap keeps long lines visible within the window border.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb5',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अंतिम बदलाव को वापस करने के लिए ________ शॉर्टकट दबाया जाता है।',
        en: 'The keyboard shortcut to Undo the last action is ________.',
      ),
      acceptedAnswers: ['ctrl+z', 'ctrl + z'],
      explanation: BilingualText(
        hi: 'Ctrl + Z से Undo कमांड सक्रिय होता है।',
        en: 'Ctrl + Z executes the Undo command.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb6',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'हिंदी और अन्य विश्व भाषाओं को सही सहेजने के लिए आधुनिक मानक एनकोडिंग ________ है।',
        en: 'The modern standard encoding for Hindi and global scripts is ________.',
      ),
      acceptedAnswers: ['utf-8', 'utf8'],
      explanation: BilingualText(
        hi: 'UTF-8 देवनागरी सहित सभी अंतर्राष्ट्रीय लिपियों का समर्थन करता है।',
        en: 'UTF-8 supports Devanagari and international scripts reliably.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb7',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ऑटो-टाइमस्टैम्प डायरी बनाने के लिए पहली लाइन पर ________ लिखा जाता है।',
        en: 'To create an auto-timestamped diary, type ________ on the first line.',
      ),
      acceptedAnswers: ['.log', 'log'],
      explanation: BilingualText(
        hi: 'पहली लाइन पर .LOG लिखने से हर बार फ़ाइल खुलने पर समय-तारीख जुड़ती है।',
        en: 'Writing .LOG on the first line inserts a timestamp on every reopen.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb8',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कर्सर की लाइन और कॉलम संख्या नीचे स्थित ________ बार पर दिखती है।',
        en: 'Line and column numbers are shown on the bottom ________ bar.',
      ),
      acceptedAnswers: ['status', 'status bar'],
      explanation: BilingualText(
        hi: 'Status Bar लाइन, कॉलम, ज़ूम और एनकोडिंग दिखाता है।',
        en: 'The Status Bar displays cursor line, column, zoom, and encoding.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb9',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'मौजूदा समय और तारीख डालने के लिए ________ फ़ंक्शन की दबाई जाती है।',
        en: 'Pressing function key ________ inserts the current time and date.',
      ),
      acceptedAnswers: ['f5'],
      explanation: BilingualText(
        hi: 'F5 से Time/Date कमांड चलता है।',
        en: 'F5 triggers the Time/Date command.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_fb10',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Cut या Copy किया गया टेक्स्ट अस्थायी रूप से ________ में सहेजा जाता है।',
        en: 'Cut or copied text is temporarily stored in the ________.',
      ),
      acceptedAnswers: ['clipboard'],
      explanation: BilingualText(
        hi: 'Clipboard डेटा को Paste करने तक थामे रखता है।',
        en: 'The Clipboard holds copied or cut data until pasted.',
      ),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'basic_7_tf1',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Notepad में एक ही फ़ाइल के अलग-अलग शब्दों को अलग रंग दिया जा सकता है।',
        en: 'Different words in the same Notepad file can be given different text colors.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Notepad केवल प्लेन टेक्स्ट सपोर्ट करता है और अलग-अलग रंग या बोल्ड नहीं देता।',
        en: 'False — Notepad is a plain text editor and does not support per-word colors.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf2',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Notepad में Font बदलने पर वह सेटिंग .txt फ़ाइल के अंदर सेव हो जाती है।',
        en: 'Changing the Font in Notepad saves that font choice inside the .txt file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Font सेटिंग केवल आपके स्क्रीन डिस्प्ले के लिए होती है, .txt फ़ाइल में नहीं जुड़ती।',
        en: 'False — Font settings affect display only and are not stored inside plain .txt files.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf3',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Notepad का उपयोग HTML और बैच (.bat) फ़ाइलें लिखने के लिए किया जा सकता है।',
        en: 'Notepad can be used to write HTML and batch (.bat) files.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — All Files (*.*) चुनकर आप .html, .css, .bat आदि एक्सटेंशन में सेव कर सकते हैं।',
        en: 'True — choosing All Files (*.*) lets you save code as .html, .css, or .bat.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf4',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Word Wrap चालू होने से टेक्स्ट फ़ाइल के अंदर वास्तविक Enter (newline) जुड़ जाता है।',
        en: 'Turning Word Wrap ON inserts actual Enter (newline) characters into the file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Word Wrap केवल देखने का ढंग बदलता है, असली डेटा नहीं।',
        en: 'False — Word Wrap only affects visual wrapping without modifying file contents.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf5',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Ctrl + S पहले से सेव फ़ाइल को बिना नया नाम माँगे अपडेट कर देता है।',
        en: 'Ctrl + S updates an already saved file without asking for a new name.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — नया नाम देने के लिए Save As (Ctrl + Shift + S) उपयोग होता है।',
        en: 'True — Save As (Ctrl + Shift + S) is used to specify a new name.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf6',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Delete कुंजी से हटाया गया टेक्स्ट स्वतः Clipboard में चला जाता है।',
        en: 'Text removed using the Delete key is automatically placed onto the Clipboard.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — केवल Cut (Ctrl + X) या Copy (Ctrl + C) से टेक्स्ट Clipboard में जाता है।',
        en: 'False — only Cut (Ctrl + X) and Copy (Ctrl + C) place text on the Clipboard.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf7',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Notepad में बिना सेव किए विंडो बंद करने पर वह Save करने की चेतावनी देता है।',
        en: 'Closing Notepad with unsaved changes prompts a warning to save.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — डेटा नुकसान से बचाने के लिए Save, Don\'t Save और Cancel के विकल्प मिलते हैं।',
        en: 'True — it asks whether to Save, Don\'t Save, or Cancel to prevent data loss.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf8',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ANSI एनकोडिंग हिंदी अक्षरों के लिए UTF-8 से बेहतर है।',
        en: 'ANSI encoding is better than UTF-8 for saving Hindi characters.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — हिंदी के लिए UTF-8 सर्वोत्तम है; ANSI में अक्षर खराब हो सकते हैं।',
        en: 'False — UTF-8 is far better for Hindi; ANSI can corrupt non-Latin scripts.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf9',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Notepad की फ़ाइल को Print करने के लिए Ctrl + P शॉर्टकट होता है।',
        en: 'Ctrl + P is the shortcut key to print a Notepad document.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Ctrl + P Print डायलॉग बॉक्स खोलता है।',
        en: 'True — Ctrl + P opens the Print dialog.',
      ),
    ),
    ExamQuestion(
      id: 'basic_7_tf10',
      courseId: 'basic',
      chapterId: 'basic_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Page Setup में &p कोड पेज नंबर प्रिंट करने के लिए उपयोग किया जाता है।',
        en: 'In Page Setup, the code &p prints the page number.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — &p पेज नंबर और &f फ़ाइल नाम प्रिंट करता है।',
        en: 'True — &p prints the page number and &f prints the filename.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. Notepad क्या है और इसका उपयोग कहाँ होता है?',
        en: '1. What is Notepad and where is it used?',
      ),
      answer: BilingualText(
        hi: 'Notepad Microsoft Windows का बिल्ट-इन प्लेन टेक्स्ट एडिटर है। इसका उपयोग सामान्य नोट्स, टू-डू लिस्ट, लॉग फ़ाइलें, कॉन्फ़िगरेशन फ़ाइलें और बेसिक HTML/कोडिंग लिखने में होता है।',
        en: 'Notepad is the built-in plain text editor in Microsoft Windows. It is used for quick notes, to-do lists, log files, configuration files, and basic HTML or script coding.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. Notepad खोलने के कोई तीन तरीके लिखिए।',
        en: '2. Write any three ways to open Notepad.',
      ),
      answer: BilingualText(
        hi: '(i) Taskbar Search में Notepad लिखकर Enter दबाएँ। (ii) Win + R दबाएँ, notepad लिखें और Enter दबाएँ। (iii) Desktop पर Right-click → New → Text Document चुनें।',
        en: '(i) Type Notepad in Taskbar Search and press Enter. (ii) Press Win + R, type notepad, and press Enter. (iii) Right-click on Desktop → New → Text Document.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. Save और Save As में क्या अंतर है?',
        en: '3. What is the difference between Save and Save As?',
      ),
      answer: BilingualText(
        hi: 'Save (Ctrl + S) पहले से सेव फ़ाइल में ही नए बदलाव सहेज देता है। Save As (Ctrl + Shift + S) हमेशा नया नाम, स्थान या फ़ाइल एक्सटेंशन चुनकर नई कॉपी बनाने का विकल्प देता है।',
        en: 'Save (Ctrl + S) updates the existing file in place. Save As (Ctrl + Shift + S) always opens a dialog to save a separate copy with a new name, folder, or extension.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. Word Wrap से क्या अभिप्राय है?',
        en: '4. What is meant by Word Wrap?',
      ),
      answer: BilingualText(
        hi: 'Word Wrap वह सुविधा है जो लंबी लाइन को विंडो के किनारे पहुँचते ही बिना Enter दबाए स्वतः अगली पंक्ति में मोड़कर दिखाती है। इससे Horizontal Scrollbar छिप जाता है।',
        en: 'Word Wrap automatically wraps long lines visually onto the next line at the window edge without inserting an Enter key press, hiding the horizontal scrollbar.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. Cut और Copy में क्या अंतर है?',
        en: '5. Differentiate between Cut and Copy.',
      ),
      answer: BilingualText(
        hi: 'Cut (Ctrl + X) चयनित टेक्स्ट को मूल स्थान से हटाकर Clipboard में भेजता है (Move करना)। Copy (Ctrl + C) मूल टेक्स्ट को वहीं रखकर उसकी नकल Clipboard में रखता है।',
        en: 'Cut (Ctrl + X) removes the selected text from its original location and puts it on the Clipboard (moving). Copy (Ctrl + C) leaves the original intact and places a duplicate on the Clipboard.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. Find (Ctrl + F) और Replace (Ctrl + H) का क्या कार्य है?',
        en: '6. What are the functions of Find (Ctrl + F) and Replace (Ctrl + H)?',
      ),
      answer: BilingualText(
        hi: 'Find किसी शब्द या वाक्यांश को दस्तावेज़ में तुरंत खोजता है। Replace उस खोजे गए शब्द को किसी दूसरे शब्द से एक-एक करके या एक साथ (Replace All) बदल देता है।',
        en: 'Find quickly locates a word or phrase inside a document. Replace substitutes that matched word with a new word either one at a time or all at once (Replace All).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. Notepad में .LOG ट्रिक कैसे काम करती है?',
        en: '7. How does the .LOG trick work in Notepad?',
      ),
      answer: BilingualText(
        hi: 'किसी नई फ़ाइल की सबसे पहली लाइन में बड़े अक्षरों में .LOG लिखकर सेव करें। अगली बार जब भी फ़ाइल खोलेंगे, Notepad सबसे नीचे वर्तमान समय और तारीख स्वतः जोड़ देगा।',
        en: 'Type uppercase .LOG on the very first line of a new file and save it. Every time you reopen that file, Notepad automatically appends the current date and time at the bottom.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. UTF-8 एनकोडिंग क्यों महत्वपूर्ण है?',
        en: '8. Why is UTF-8 encoding important?',
      ),
      answer: BilingualText(
        hi: 'UTF-8 हिंदी (देवनागरी), अंग्रेज़ी, क्षेत्रीय भाषाओं और चिह्नों को बिना खराब हुए सुरक्षित रखता है। ANSI एनकोडिंग में हिंदी अक्षर प्रश्नचिह्न (?) बन सकते हैं।',
        en: 'UTF-8 safely preserves Hindi (Devanagari), English, regional scripts, and symbols. Using ANSI can corrupt non-English text into question marks (?).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. Notepad का Status Bar कौन-कौन सी जानकारी दिखाता है?',
        en: '9. What information does Notepad\'s Status Bar display?',
      ),
      answer: BilingualText(
        hi: 'Status Bar कर्सर की लाइन संख्या (Ln), कॉलम संख्या (Col), ज़ूम प्रतिशत (Zoom %), लाइन एंडिंग (CRLF) और कैरेक्टर एनकोडिंग (UTF-8) दर्शाता है।',
        en: 'The Status Bar displays cursor line number (Ln), column number (Col), zoom percentage, line ending type (CRLF), and character encoding (UTF-8).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. Notepad में .txt की जगह .html फ़ाइल कैसे सेव करते हैं?',
        en: '10. How do you save an .html file instead of .txt in Notepad?',
      ),
      answer: BilingualText(
        hi: 'Save As डायलॉग में "Save as type" को "Text Documents (*.txt)" से बदलकर "All Files (*.*)" चुनें और File name में नाम के अंत में .html लिखकर सेव करें।',
        en: 'In the Save As dialog, change "Save as type" to "All Files (*.*)", enter a filename ending in .html, and click Save.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. Notepad क्या है? इसकी प्रमुख विशेषताएँ, लाभ, सीमाएँ और उपयोग विस्तार से लिखिए।',
        en: '1. What is Notepad? Explain its main features, advantages, limitations, and uses in detail.',
      ),
      outlineAnswer: BilingualText(
        hi: 'परिचय: Notepad Windows में पहले से इंस्टॉल प्लेन टेक्स्ट एडिटर है जिसका डिफ़ॉल्ट एक्सटेंशन .txt और रन कमांड notepad है।\nमुख्य विशेषताएँ: साफ़ इंटरफ़ेस, तेज़ गति, Word Wrap, Find/Replace, Go To, F5 Time/Date, Zoom, UTF-8 एनकोडिंग और .LOG ऑटो-डायरी सुविधा।\nलाभ: (1) बिल्कुल मुफ़्त और तुरंत खुलता है। (2) फ़ाइल साइज़ बहुत छोटा होता है। (3) लगभग हर ऑपरेटिंग सिस्टम पर खुलता है। (4) बिना अनावश्यक फ़ॉर्मेटिंग के शुद्ध कोड लिखने में उत्तम।\nसीमाएँ: (1) अलग-अलग शब्दों पर रंग, बोल्ड या इटैलिक नहीं लग सकता। (2) चित्र, चार्ट या टेबल जोड़ने की सुविधा नहीं। (3) उन्नत पेज लेआउट या मेल मर्ज नहीं मिलता।\nउपयोग: दैनिक नोट्स, संपर्क सूची, अध्ययन डायरी, HTML/CSS/batch स्क्रिप्ट्स और लॉग फ़ाइलें पढ़ना।',
        en: 'Introduction: Notepad is a pre-installed plain text editor in Windows with default extension .txt and Run command notepad.\nKey Features: Clean interface, fast launch, Word Wrap, Find/Replace, Go To, F5 Time/Date, Zoom, UTF-8 encoding, and .LOG auto-timestamp diary.\nAdvantages: (1) Free and launches instantly. (2) Tiny file size. (3) Universal compatibility across operating systems. (4) Ideal for clean code free of hidden formatting.\nLimitations: (1) No per-word colors, bold, or italics. (2) Cannot embed images, charts, or tables. (3) Lacks advanced page layout and mail merge tools.\nUses: Quick notes, checklists, study logs, editing HTML/CSS/batch scripts, and viewing plain logs.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. Notepad विंडो के सभी मुख्य भागों तथा इसके मेनू (File, Edit, Format, View) का वर्णन कीजिए।',
        en: '2. Describe all main parts of the Notepad window and its menus (File, Edit, Format, View).',
      ),
      outlineAnswer: BilingualText(
        hi: 'विंडो के मुख्य भाग:\n(1) Title Bar: सबसे ऊपर फ़ाइल नाम (जैसे Untitled - Notepad) व Minimize, Maximize, Close बटन।\n(2) Menu Bar: सभी कमांड मेनू की पट्टी।\n(3) Text Area: बड़ा सफेद कार्य क्षेत्र जहाँ ब्लिंकिंग कर्सर रहता है और टाइपिंग होती है।\n(4) Scrollbars: लंबे टेक्स्ट में ऊपर-नीचे व दाएँ-बाएँ जाने के लिए।\n(5) Status Bar: सबसे नीचे Ln, Col, Zoom %, CRLF और UTF-8 जानकारी।\n\nमुख्य मेनू:\n- File: New, New Window, Open, Save, Save As, Page Setup, Print, Exit।\n- Edit: Undo, Cut, Copy, Paste, Delete, Find, Replace, Go To, Select All, Time/Date।\n- Format: Word Wrap ऑन/ऑफ़ और Font (शैली/आकार)।\n- View: Zoom In, Zoom Out, Restore Default Zoom (100%) और Status Bar टॉगल।',
        en: 'Window Components:\n(1) Title Bar: Displays filename (e.g., Untitled - Notepad) plus Minimize, Maximize, and Close buttons.\n(2) Menu Bar: Organizes all application commands.\n(3) Text Area: Large white workspace containing the blinking cursor for typing.\n(4) Scrollbars: Vertical and horizontal bars for navigating large documents.\n(5) Status Bar: Displays Ln, Col, Zoom %, CRLF, and UTF-8 info at the bottom.\n\nMain Menus:\n- File: New, New Window, Open, Save, Save As, Page Setup, Print, Exit.\n- Edit: Undo, Cut, Copy, Paste, Delete, Find, Replace, Go To, Select All, Time/Date.\n- Format: Word Wrap toggle and Font family/size selection.\n- View: Zoom In, Zoom Out, Restore Default Zoom (100%), and Status Bar toggle.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. Notepad, WordPad और MS Word की तुलना पाँच मुख्य बिंदुओं के आधार पर कीजिए।',
        en: '3. Compare Notepad, WordPad, and MS Word across five key parameters.',
      ),
      outlineAnswer: BilingualText(
        hi: '(1) एक्सटेंशन: Notepad (.txt), WordPad (.rtf), MS Word (.docx)।\n(2) टेक्स्ट फ़ॉर्मेटिंग: Notepad में केवल प्लेन टेक्स्ट; WordPad में बेसिक बोल्ड/रंग/फ़ॉन्ट; MS Word में थीम, स्टाइल और पूर्ण उन्नत फ़ॉर्मेटिंग।\n(3) चित्र एवं टेबल: Notepad में बिल्कुल नहीं; WordPad में इमेज संभव पर टेबल सीमित; MS Word में चित्र, टेबल, चार्ट, SmartArt सब पूर्ण।\n(4) प्रूफिंग व लेआउट: Notepad में केवल साधारण पेज सेटअप; WordPad में बेसिक अलाइनमेंट; MS Word में स्पेल-चेक, हेडर-फ़ुटर, वॉटरमार्क व मेल मर्ज।\n(5) लागत व उपयोग: Notepad हल्के नोट्स/कोडिंग के लिए मुफ़्त; WordPad सामान्य पत्रों के लिए; MS Word प्रोफ़ेशनल रिपोर्ट, रिज़्यूमे व पुस्तकों के लिए (पेड सूट)।',
        en: '(1) Default Extension: Notepad (.txt), WordPad (.rtf), MS Word (.docx).\n(2) Text Formatting: Plain text only in Notepad; basic bold/color/font in WordPad; full styles, themes, and advanced formatting in MS Word.\n(3) Images & Tables: None in Notepad; images supported with limited tables in WordPad; complete images, tables, charts, and SmartArt in MS Word.\n(4) Proofing & Layout: Minimal Page Setup in Notepad; basic alignment in WordPad; spelling/grammar, headers/footers, watermarks, and Mail Merge in MS Word.\n(5) Cost & Best Use: Notepad is free for fast notes/code; WordPad suits simple letters; MS Word is a paid tool ideal for resumes, reports, and books.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. Find, Replace और Go To कमांड कैसे उपयोग किए जाते हैं? उदाहरण सहित स्पष्ट कीजिए।',
        en: '4. Explain how Find, Replace, and Go To commands are used, with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '(1) Find (Ctrl + F): किसी लंबे नोट में एक विशेष शब्द खोजने हेतु उपयोग होता है। Find what बॉक्स में शब्द लिखें, दिशा (Up या Down) चुनें और Find Next दबाएँ। F3 से अगला परिणाम दिखता है। Match case ऑन करने पर बड़े-छोटे अक्षरों का अंतर रखा जाता है।\n(2) Replace (Ctrl + H): यदि पूरे दस्तावेज़ में कोई शब्द बार-बार गलत लिखा गया हो, जैसे "computr" को "computer" बनाना हो, तो Find what में computr और Replace with में computer लिखकर Replace (एक-एक) या Replace All (सभी एक साथ) दबाएँ।\n(3) Go To (Ctrl + G): किसी विशिष्ट लाइन नंबर पर तुरंत पहुँचने के लिए। उदाहरण: 400 लाइन की फ़ाइल में लाइन 250 पर जाने हेतु पहले Word Wrap बंद करें, फिर Ctrl + G दबाकर 250 लिखें और Go To चुनें।',
        en: '(1) Find (Ctrl + F): Used to search for a specific word inside a long file. Enter the search term in Find what, pick direction (Up or Down), and click Find Next (press F3 for subsequent matches). Check Match case for case-sensitive search.\n(2) Replace (Ctrl + H): Fixes repeated typos automatically. For example, to change "computr" to "computer", enter computr in Find what and computer in Replace with, then press Replace (one by one) or Replace All (everywhere at once).\n(3) Go To (Ctrl + G): Jumps directly to a line number. Example: to reach line 250 in a 400-line file, turn OFF Word Wrap first, press Ctrl + G, type 250, and click Go To.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. Notepad में HTML वेबपेज बनाने से लेकर उसे ब्राउज़र में चलाने तथा Page Setup से प्रिंट करने की पूरी प्रक्रिया लिखिए।',
        en: '5. Write the complete steps to create and run an HTML page in Notepad, and explain printing via Page Setup.',
      ),
      outlineAnswer: BilingualText(
        hi: 'भाग A — HTML वेबपेज बनाना:\n1. Notepad खोलें (Win + R → notepad → Enter)।\n2. HTML कोड लिखें: <!DOCTYPE html>, <html>, <head><title>Page</title></head>, <body><h1>Welcome</h1></body></html>।\n3. Ctrl + Shift + S दबाकर Save As खोलें।\n4. Save as type को "All Files (*.*)" पर सेट करें और Encoding UTF-8 रखें।\n5. File name में mypage.html लिखकर Desktop पर Save करें।\n6. Desktop पर जाकर mypage.html को डबल-क्लिक करके Chrome/Edge में खोलें।\n\nभाग B — Page Setup व प्रिंटिंग:\n1. File → Page Setup चुनें।\n2. Paper Size (जैसे A4) और Orientation (Portrait या Landscape) सेट करें।\n3. चारों तरफ़ के Margins समायोजित करें।\n4. Header/Footer में विशेष कोड जैसे &f (फ़ाइल नाम), &p (पेज नंबर), &d (तारीख) लिखें।\n5. Ok दबाने के बाद Ctrl + P से सही प्रिंटर व कॉपियों की संख्या चुनकर Print करें।',
        en: 'Part A — Creating an HTML Page:\n1. Launch Notepad (Win + R → notepad → Enter).\n2. Type basic HTML structure: <!DOCTYPE html>, <html>, <head><title>Page</title></head>, <body><h1>Welcome</h1></body></html>.\n3. Press Ctrl + Shift + S to open Save As.\n4. Set Save as type to "All Files (*.*)" and keep Encoding as UTF-8.\n5. Name the file mypage.html and save to Desktop.\n6. Double-click mypage.html on Desktop to open it in Chrome or Edge.\n\nPart B — Page Setup and Printing:\n1. Open File → Page Setup.\n2. Select Paper Size (e.g., A4) and Orientation (Portrait or Landscape).\n3. Adjust Top, Bottom, Left, and Right margins.\n4. Add Header/Footer codes such as &f (filename), &p (page number), and &d (date).\n5. Click OK, press Ctrl + P, verify printer and copies, and click Print.',
      ),
    ),
  ],
);
