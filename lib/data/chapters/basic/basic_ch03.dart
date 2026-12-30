import '../../../models/course_models.dart';

const Chapter basicCh03 = Chapter(
  id: 'basic_3',
  courseId: 'basic',
  number: 3,
  title: BilingualText(
    hi: 'इनपुट और आउटपुट डिवाइस',
    en: 'Input and Output Devices',
  ),
  summary: BilingualText(
    hi: 'कीबोर्ड, माउस, स्कैनर, OMR/OCR/MICR, मॉनिटर (CRT/LCD/LED), प्रिंटर के प्रकार, प्लॉटर, प्रोजेक्टर और स्पीकर।',
    en: 'Keyboard, mouse, scanners, OMR/OCR/MICR, monitors (CRT/LCD/LED), printer types, plotters, projectors, and speakers.',
  ),
  introduction: BilingualText(
    hi: 'कंप्यूटर स्वयं हमारे शब्द या इशारे तब तक नहीं समझ सकता जब तक इनपुट डिवाइस उन्हें डिजिटल रूप में न बदलें। इसी तरह प्रोसेसिंग पूरी होने के बाद परिणाम देखने, सुनने या कागज पर प्रिंट करने के लिए हमें आउटपुट डिवाइस की जरूरत पड़ती है। इस अध्याय में हम दैनिक जीवन में प्रयोग होने वाले सभी प्रमुख इनपुट और आउटपुट उपकरणों, उनकी कार्यप्रणाली और सही चयन के बारे में विस्तार से जानेंगे।',
    en: 'A computer cannot understand our words, clicks, or drawings until input devices convert them into digital signals. Likewise, once processing finishes, output devices let us see, hear, or print the results. In this chapter, we examine every major input and output device used in classrooms, offices, banks, and homes — including how each works and when to choose it.',
    simpleHi: 'हम कंप्यूटर को अपना काम कैसे बताते हैं और वो हमें जवाब कैसे दिखाता है? इसी का नाम Input और Output डिवाइस है! इस चैप्टर में हम Keyboard, Mouse, Scanner, Monitor, Printer और Speaker जैसे हर रोज़ दिखने वाले उपकरणों को पहचानेंगे और ये भी जानेंगे कि आजकल कौन से प्रिंटर या स्कैनर सच में काम के हैं और कौन से पुराने हो चुके हैं।',
    simpleEn: 'How do you give instructions to a computer, and how does it show you the answer? Through Input and Output devices! In this chapter, we meet everyday gear like keyboards, mice, scanners, monitors, printers, and speakers — and also clearly point out which older devices are rarely used today.',
  ),
  durationMinutes: 85,
  notes: [
    NoteSection(
      id: 'basic_3_n1',
      tag: BilingualText(hi: 'इनपुट परिचय', en: 'Input Basics'),
      heading: BilingualText(
        hi: '1. इनपुट डिवाइस क्या हैं? (What are Input Devices?)',
        en: '1. What are Input Devices?',
      ),
      content: BilingualText(
        hi: 'इनपुट डिवाइस वे हार्डवेयर उपकरण हैं जिनकी मदद से उपयोगकर्ता कंप्यूटर में कच्चा डेटा, निर्देश, चित्र या ध्वनि दर्ज करता है। ये उपकरण मानवीय भाषा और क्रियाओं (जैसे बटन दबाना, माउस हिलाना या बोलना) को कंप्यूटर की बाइनरी भाषा (0 और 1) में परिवर्तित करके CPU तक भेजते हैं।',
        en: 'Input devices are hardware peripherals that allow users to feed raw data, commands, images, or sound into a computer. They convert human actions — such as pressing keys, moving a pointer, or speaking — into binary signals (0 and 1) that the CPU can process.',
        simpleHi: 'जिस भी चीज से आप कंप्यूटर के अंदर कुछ भेजते हो — जैसे कीबोर्ड से टाइप करना, माउस से क्लिक करना, या माइक में बोलना — वो सब Input Device है! ये आपकी बात को कंप्यूटर की समझ में आने वाले 0 और 1 सिग्नल में बदल देते हैं।',
        simpleEn: 'Anything you use to put information into a computer — typing on a keyboard, clicking a mouse, or speaking into a mic — is an Input Device! It translates your actions into signals the CPU understands.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'सबसे आम इनपुट डिवाइस: कीबोर्ड और माउस।',
          en: 'Most common input devices: keyboard and mouse.',
        ),
        BilingualText(
          hi: 'ये टेक्स्ट, पॉइंटिंग, स्कैन किए गए दस्तावेज, ऑडियो और वीडियो के रूप में डेटा लेते हैं।',
          en: 'They capture text, pointing coordinates, scanned pages, audio, and video.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n2',
      tag: BilingualText(hi: 'टेक्स्ट इनपुट', en: 'Keyboard'),
      heading: BilingualText(
        hi: '2. कीबोर्ड और इसकी कुंजियों के प्रकार',
        en: '2. Keyboard and Categories of Keys',
      ),
      content: BilingualText(
        hi: 'कीबोर्ड सबसे प्रमुख टेक्स्ट इनपुट डिवाइस है, जिसका मानक लेआउट QWERTY कहलाता है (यह पहली पंक्ति के छह अक्षरों से बना है)। एक सामान्य डेस्कटॉप कीबोर्ड में लगभग 104 से 108 कुंजियां होती हैं, जिन्हें उपयोग के अनुसार अलग-अलग समूहों में बांटा जाता है।',
        en: 'The keyboard is the primary text input device, commonly built with the QWERTY layout (named after the first six letters on the top letter row). A standard full-size keyboard contains roughly 104 to 108 keys grouped logically by function.',
        simpleHi: 'अपने कीबोर्ड की पहली अक्षर वाली लाइन देखिए — Q-W-E-R-T-Y! इसीलिए इसे QWERTY कीबोर्ड कहते हैं। पूरे कीबोर्ड में करीब 104 से 108 बटन होते हैं: A–Z व 0–9 टाइप करने के लिए, F1–F12 शॉर्टकट के लिए, Ctrl/Alt/Shift साथ में दबाने के लिए, और Arrow बटन इधर-उधर जाने के लिए।',
        simpleEn: 'Look at the top letter row of your keyboard — Q-W-E-R-T-Y! That is why it is called a QWERTY layout. Standard keyboards pack 104–108 keys in handy groups: letters and numbers, F1–F12 shortcut keys, helper keys (Ctrl, Alt, Shift), lock keys, and arrow keys for moving around.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Alphanumeric Keys: A–Z अक्षर, 0–9 अंक और विराम चिह्न।',
          en: 'Alphanumeric Keys: Letters A–Z, digits 0–9, and punctuation symbols.',
        ),
        BilingualText(
          hi: 'Function Keys (F1–F12): विशेष शॉर्टकट (जैसे F1 = Help, F2 = Rename, F5 = Refresh)।',
          en: 'Function Keys (F1–F12): Quick actions like F1 Help, F2 Rename, and F5 Refresh.',
        ),
        BilingualText(
          hi: 'Modifier Keys: Ctrl, Alt और Shift — अन्य कुंजियों के साथ मिलकर शॉर्टकट बनाती हैं।',
          en: 'Modifier Keys: Ctrl, Alt, and Shift — combined with other keys for shortcuts.',
        ),
        BilingualText(
          hi: 'Toggle Keys: Caps Lock, Num Lock और Scroll Lock — ऑन/ऑफ स्थिति बदलती हैं।',
          en: 'Toggle Keys: Caps Lock, Num Lock, and Scroll Lock — switch modes on or off.',
        ),
        BilingualText(
          hi: 'Navigation Keys: Arrow कुंजियां, Home, End, Page Up और Page Down।',
          en: 'Navigation Keys: Arrow keys, Home, End, Page Up, and Page Down.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n3',
      tag: BilingualText(hi: 'पॉइंटिंग डिवाइस', en: 'Mouse & Pointers'),
      heading: BilingualText(
        hi: '3. माउस और अन्य पॉइंटिंग डिवाइस',
        en: '3. Mouse and Other Pointing Devices',
      ),
      content: BilingualText(
        hi: 'माउस एक हाथ से चलने वाला पॉइंटिंग डिवाइस है जो स्क्रीन पर कर्सर (पॉइंटर) की स्थिति नियंत्रित करता है। आधुनिक ऑप्टिकल माउस LED सेंसर से सतह की गति पहचानता है। इसमें बायां बटन (चयन/ओपन), दायां बटन (कॉन्टेक्स्ट मेन्यू) और स्क्रॉल व्हील (पेज ऊपर-नीचे) होता है।',
        en: 'A mouse is a handheld pointing device that controls the cursor on screen. Modern optical mice track movement across a surface using an LED sensor. A standard mouse includes a left button (select/open), right button (context menu), and a scroll wheel (scroll pages smoothly).',
        simpleHi: 'माउस स्क्रीन के तीर (Pointer) को घुमाने का काम करता है। बायां बटन चीजों को चुनने और खोलने के लिए, दायां बटन एक्स्ट्रा ऑप्शन मेन्यू खोलने के लिए, और बीच का पहिया (Scroll Wheel) पेज ऊपर-नीचे करने के लिए होता है। लैपटॉप में यही काम उंगली से Touchpad पर करते हैं।',
        simpleEn: 'A mouse moves the pointer arrow around your screen. Left-click selects or opens things, right-click opens a quick options menu, and the scroll wheel moves pages up and down. On laptops, you do the same job with your finger on the Touchpad.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Touchpad: लैपटॉप में कीबोर्ड के नीचे लगी स्पर्श-संवेदनशील सतह।',
          en: 'Touchpad: Touch-sensitive flat surface built below laptop keyboards.',
        ),
        BilingualText(
          hi: 'Trackball: गेंद घुमाकर पॉइंटर चलाने वाला उपकरण (सीमित स्थान हेतु)।',
          en: 'Trackball: Stationary device where you roll a ball to move the pointer.',
        ),
        BilingualText(
          hi: 'Joystick: वीडियो गेम और फ्लाइट सिम्युलेटर नियंत्रित करने हेतु।',
          en: 'Joystick: Lever-based controller widely used for gaming and simulators.',
        ),
        BilingualText(
          hi: 'Light Pen / Stylus: सीधे स्क्रीन या ग्राफिक्स टैबलेट पर चित्र बनाने हेतु।',
          en: 'Light Pen / Stylus: Pen-shaped tool for drawing directly on screens or tablets.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n4',
      tag: BilingualText(hi: 'स्कैनिंग तकनीक', en: 'Scanners'),
      heading: BilingualText(
        hi: '4. स्कैनर, बारकोड रीडर, OMR, OCR और MICR',
        en: '4. Scanners, Barcode Reader, OMR, OCR, and MICR',
      ),
      content: BilingualText(
        hi: 'बड़े पैमाने पर डेटा को तेज और बिना टाइपिंग गलती के दर्ज करने के लिए विशेष स्कैनिंग उपकरण प्रयोग होते हैं। सामान्य फ्लैटबेड स्कैनर कागज के दस्तावेज और फोटो को डिजिटल छवि में बदलता है। वहीं सुपरमार्केट में बारकोड रीडर, परीक्षा कॉपी जांचने में OMR, छपे टेक्स्ट को संपादन योग्य बनाने में OCR और बैंक चेक पढ़ने में MICR उपयोग होता है।',
        en: 'Specialized scanning devices speed up data entry while eliminating typing errors. A flatbed scanner digitizes printed documents and photos. Supermarkets rely on barcode readers, exams rely on OMR sheets, document digitization uses OCR, and banks clear cheques swiftly with MICR.',
        simpleHi: 'हर चीज टाइप करनी पड़े तो कितना वक्त लगे! इसीलिए मॉल में दुकानदार तुरंत Barcode Reader से कीमत स्कैन कर लेते हैं, और कागज या फोटो कंप्यूटर में डालने के लिए Scanner या मोबाइल स्कैन ऐप चलता है। OMR गोले वाली परीक्षा शीट जांचता है और OCR फोटो वाले शब्दों को एडिट करने लायक बनाता है। हाँ, MICR सिर्फ बैंक के चेक पढ़ने के लिए एक खास मशीन है — आम घरों या दफ्तरों में ये नहीं दिखती।',
        simpleEn: 'Typing everything by hand takes forever, so scanners do it in a snap! Flatbed scanners digitize paper forms, Barcode Readers beep prices at supermarkets, OMR checks exam bubble sheets, and OCR turns photo text into editable typing. Note that MICR is a very specialized machine used mainly inside banks to read cheques — you won\'t see it in normal homes or offices.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Barcode Reader (BCR): वस्तुओं की काली-सफेद रेखाओं से कीमत व ID पढ़ता है।',
          en: 'Barcode Reader (BCR): Scans black-and-white bars to read product IDs instantly.',
        ),
        BilingualText(
          hi: 'OMR (Optical Mark Reader): प्रतियोगी परीक्षाओं की गोले भरी उत्तर-पत्रक जांचता है।',
          en: 'OMR (Optical Mark Reader): Grades filled bubble answer sheets in exams.',
        ),
        BilingualText(
          hi: 'OCR (Optical Character Recognition): स्कैन की गई इमेज के अक्षरों को एडिटेबल टेक्स्ट में बदलता है।',
          en: 'OCR (Optical Character Recognition): Converts scanned text images into editable text.',
        ),
        BilingualText(
          hi: 'MICR (Magnetic Ink Character Recognition): बैंक चेक के निचले चुंबकीय स्याही वाले अंक पढ़ता है।',
          en: 'MICR (Magnetic Ink Character Recognition): Reads magnetic-ink codes on bank cheques.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n5',
      tag: BilingualText(hi: 'मल्टीमीडिया इनपुट', en: 'Audio & Video Input'),
      heading: BilingualText(
        hi: '5. माइक्रोफोन, वेबकैम और बायोमेट्रिक डिवाइस',
        en: '5. Microphone, Webcam, and Biometric Devices',
      ),
      content: BilingualText(
        hi: 'आजकल टेक्स्ट के अलावा आवाज, चेहरे और उंगलियों के निशान भी महत्वपूर्ण इनपुट हैं। माइक्रोफोन ध्वनि तरंगों को डिजिटल ऑडियो में बदलता है (वॉयस कॉल, रिकॉर्डिंग)। वेबकैम ऑनलाइन मीटिंग और फोटो कैप्चर के काम आता है। बायोमेट्रिक फिंगरप्रिंट स्कैनर सुरक्षा लॉगिन, आधार सत्यापन और दफ्तर में उपस्थिति दर्ज करने में उपयोग होता है।',
        en: 'Modern computing relies on voice, video, and biometric input beyond text. A microphone converts sound waves into digital audio for calls and voice typing. A webcam captures live video for meetings and snapshots. Biometric scanners verify fingerprints or iris patterns for secure logins, attendance, and ID verification.',
        simpleHi: 'अब सिर्फ टाइप करना काफी नहीं है! माइक (Microphone) आपकी आवाज लेता है — जैसे ऑनलाइन क्लास या वॉयस टाइपिंग में। Webcam वीडियो कॉल के लिए चेहरा दिखाता है। और Fingerprint / Biometric स्कैनर आपने दफ्तर, आधार सेंटर या अपने फोन के लॉक पर जरूर देखा होगा — ये भी एक तरह का इनपुट डिवाइस है।',
        simpleEn: 'Input isn\'t just typing anymore! A microphone takes in your voice for calls and voice typing, a webcam captures your video for online meetings, and biometric fingerprint scanners (just like unlocking your phone or office attendance) read your thumbprint safely.',
      ),
    ),
    NoteSection(
      id: 'basic_3_n6',
      tag: BilingualText(hi: 'आउटपुट परिचय', en: 'Output Basics'),
      heading: BilingualText(
        hi: '6. आउटपुट डिवाइस: सॉफ्ट कॉपी बनाम हार्ड कॉपी',
        en: '6. Output Devices: Soft Copy vs Hard Copy',
      ),
      content: BilingualText(
        hi: 'आउटपुट डिवाइस प्रोसेस किए गए बाइनरी परिणामों को मनुष्य के समझने योग्य रूप (टेक्स्ट, चित्र, वीडियो या आवाज) में प्रस्तुत करते हैं। आउटपुट दो रूपों में मिलता है: सॉफ्ट कॉपी (जो स्क्रीन या स्पीकर पर अस्थायी रूप से दिखती/सुनाई देती है) और हार्ड कॉपी (जो कागज पर स्थायी रूप से प्रिंट होती है)।',
        en: 'Output devices translate processed binary results back into human-friendly formats such as text, graphics, video, or sound. Output takes two primary forms: Soft Copy (electronic output viewed on a screen or heard via speakers) and Hard Copy (tangible permanent output printed on paper).',
        simpleHi: 'Output मतलब कंप्यूटर का रिजल्ट आप तक पहुंचना! ये दो रूपों में मिलता है: जब तक फाइल स्क्रीन पर दिख रही है (या आवाज स्पीकर से आ रही है), उसे Soft Copy कहते हैं — छू नहीं सकते। जैसे ही आप उसे कागज पर प्रिंट निकाल लेते हैं, वो पक्की Hard Copy बन जाती है!',
        simpleEn: 'Output is simply how the computer shows you the result! If you just view a resume on screen or hear audio from speakers, that is a Soft Copy. Once you print that resume onto paper you can hold in your hand, it becomes a Hard Copy.',
      ),
      example: BilingualText(
        hi: 'मॉनिटर पर खुला आपका रिज्यूमे सॉफ्ट कॉपी है, जबकि प्रिंटर से कागज पर निकला वही रिज्यूमे हार्ड कॉपी है।',
        en: 'A resume displayed on your monitor is a soft copy, whereas the same resume printed on A4 paper is a hard copy.',
      ),
    ),
    NoteSection(
      id: 'basic_3_n7',
      tag: BilingualText(hi: 'डिस्प्ले', en: 'Monitors'),
      heading: BilingualText(
        hi: '7. मॉनिटर / VDU (CRT, LCD, LED, OLED)',
        en: '7. Monitors / VDU (CRT, LCD, LED, OLED)',
      ),
      content: BilingualText(
        hi: 'मॉनिटर को VDU (Visual Display Unit) भी कहते हैं। यह सबसे महत्वपूर्ण सॉफ्ट कॉपी आउटपुट डिवाइस है। स्क्रीन पर दिखने वाली तस्वीर छोटे-छोटे बिंदुओं से बनती है जिन्हें पिक्सेल (Pixel) कहते हैं। पिक्सेल की संख्या जितनी अधिक होती है, तस्वीर उतनी ही साफ दिखती है — इसे रेज़ोल्यूशन (जैसे 1920 × 1080 Full HD) कहते हैं।',
        en: 'A monitor, also called a VDU (Visual Display Unit), is the primary soft-copy output device. Images on screen are built from thousands or millions of tiny dots called pixels. The total pixel grid determines clarity and is known as resolution (for example, 1920 × 1080 Full HD).',
        simpleHi: 'Monitor आपकी स्क्रीन है — जिसे VDU भी बोलते हैं। तस्वीर लाखों नन्हे बिंदुओं (Pixels) से बनती है; जितने ज्यादा Pixels, उतनी ही साफ पिक्चर (जैसे Full HD या 4K)। पुराने मोटे डिब्बे वाले CRT मॉनिटर अब बंद हो चुके हैं — आजकल हल्के और बिजली बचाने वाले LED व शानदार रंगों वाले OLED स्क्रीन ही चलते हैं।',
        simpleEn: 'Your monitor is simply your visual screen (also called VDU). Every picture is built from millions of tiny dots called pixels — more pixels means a sharper screen (like Full HD). Bulky old box CRT monitors are gone now; today we use slim, power-saving LED screens and vibrant OLED displays.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'CRT: पुराने भारी बॉक्स जैसे मॉनिटर — अधिक बिजली व जगह लेते थे।',
          en: 'CRT: Older bulky box-shaped monitors consuming heavy power and desk space.',
        ),
        BilingualText(
          hi: 'LCD: पतली लिक्विड क्रिस्टल स्क्रीन — हल्की और कम बिजली खपत।',
          en: 'LCD: Slim liquid-crystal display offering lightweight efficiency.',
        ),
        BilingualText(
          hi: 'LED: LCD जैसी परंतु LED बैकलाइट — अधिक चमकदार और ऊर्जा-कुशल।',
          en: 'LED: LED-backlit LCD panels delivering brighter visuals with low power use.',
        ),
        BilingualText(
          hi: 'OLED: प्रत्येक पिक्सेल स्वयं प्रकाश देता है — गहरे काले रंग व बेहतरीन गुणवत्ता।',
          en: 'OLED: Self-lit pixels producing true blacks, rich contrast, and vivid color.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n8',
      tag: BilingualText(hi: 'प्रिंटर परिचय', en: 'Printers Overview'),
      heading: BilingualText(
        hi: '8. प्रिंटर क्या है? (Impact vs Non-Impact)',
        en: '8. Printers Overview: Impact vs Non-Impact',
      ),
      content: BilingualText(
        hi: 'प्रिंटर डिजिटल दस्तावेजों और चित्रों को कागज पर हार्ड कॉपी में बदलता है। प्रिंट गुणवत्ता को DPI (Dots Per Inch) और गति को PPM (Pages Per Minute) में मापा जाता है। कार्य तकनीक के आधार पर प्रिंटर दो प्रकार के होते हैं: Impact (जिसमें प्रिंट हेड स्याही रिबन व कागज से टकराता है) और Non-Impact (जो बिना टकराए शांत व तेज प्रिंटिंग करते हैं)।',
        en: 'A printer produces permanent hard copies of digital documents and images on paper. Print sharpness is measured in DPI (Dots Per Inch), while speed is measured in PPM (Pages Per Minute). Printers fall into two families: Impact (physically striking an inked ribbon) and Non-Impact (contactless, quieter, and sharper printing).',
        simpleHi: 'प्रिंटर कंप्यूटर की फाइल को कागज पर उतारता है। दो बातें खरीदते वक्त काम आती हैं: DPI (छपाई कितनी साफ है) और PPM (1 मिनट में कितने पन्ने निकलते हैं)। पुराने Impact प्रिंटर टाइपराइटर की तरह कागज पर ठक-ठक मारकर छपते थे; आज के Non-Impact प्रिंटर बिल्कुल शांत, तेज और साफ प्रिंट देते हैं।',
        simpleEn: 'A printer puts your screen work onto paper. Two quick numbers matter: DPI (how sharp the print looks) and PPM (how many pages come out per minute). Old Impact printers tapped against the paper noisily; modern Non-Impact printers print quietly, fast, and crystal clear.',
      ),
    ),
    NoteSection(
      id: 'basic_3_n9',
      tag: BilingualText(hi: 'इम्पैक्ट प्रिंटर', en: 'Impact Printers'),
      heading: BilingualText(
        hi: '9. इम्पैक्ट प्रिंटर: डॉट मैट्रिक्स और डेज़ी व्हील',
        en: '9. Impact Printers: Dot Matrix and Daisy Wheel',
      ),
      content: BilingualText(
        hi: 'डॉट मैट्रिक्स प्रिंटर (DMP) छोटे पिनों से रिबन पर प्रहार करके बिंदुओं द्वारा अक्षर छापता है। यह शोर तो करता है और ग्राफिक्स गुणवत्ता साधारण होती है, लेकिन एक साथ कार्बन कॉपी निकालने में बहुत सस्ता है — इसलिए रेलवे टिकट, बैंक रसीद और थोक बिलिंग में आज भी उपयोग होता है।',
        en: 'A Dot Matrix Printer (DMP) fires tiny metal pins against an inked ribbon to form characters out of dots. Although noisy with modest graphic quality, it prints multi-part carbon copies cheaply, making it popular for railway counters, bank receipts, and wholesale billing.',
        simpleHi: 'ये पुराने ज़माने की प्रिंटिंग तकनीक है जो आजकल बहुत कम या खास जगहों पर ही दिखती है! Daisy Wheel प्रिंटर तो लगभग बंद हो चुका है। और Dot Matrix प्रिंटर (जो पिन से रिबन पर टकराकर आवाज करता है) सिर्फ रेलवे टिकट काउंटर या थोक बिलिंग जैसी जगहों पर बचा है क्योंकि इससे कार्बन कॉपी सस्ती निकलती है।',
        simpleEn: 'Both of these are older printer styles that are rare today! Daisy Wheel printers are practically obsolete. Dot Matrix printers (noisy pin-based machines) still survive only in special counters like railway tickets or wholesale billing because they print cheap carbon copies.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Dot Matrix Printer: बहुत कम प्रिंट लागत और कार्बन कॉपी समर्थन।',
          en: 'Dot Matrix Printer: Very low running cost and multi-copy carbon support.',
        ),
        BilingualText(
          hi: 'Daisy Wheel Printer: पहिये जैसी पंखुड़ियों पर अक्षर — केवल टेक्स्ट हेतु, धीमा।',
          en: 'Daisy Wheel Printer: Letter petals on a spinning wheel; text-only and slow.',
        ),
        BilingualText(
          hi: 'Line Printer: एक बार में पूरी पंक्ति छापने वाला तेज औद्योगिक प्रिंटर।',
          en: 'Line Printer: Industrial printer outputting an entire line of text at once.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n10',
      tag: BilingualText(hi: 'नॉन-इम्पैक्ट प्रिंटर', en: 'Non-Impact Printers'),
      heading: BilingualText(
        hi: '10. नॉन-इम्पैक्ट प्रिंटर: इंकजेट, लेजर, थर्मल और 3D',
        en: '10. Non-Impact Printers: Inkjet, Laser, Thermal, and 3D',
      ),
      content: BilingualText(
        hi: 'घरों और दफ्तरों में आज सबसे अधिक नॉन-इम्पैक्ट प्रिंटर प्रयुक्त होते हैं। इंकजेट प्रिंटर तरल स्याही की सूक्ष्म बूंदें छिड़कता है और रंगीन फोटो के लिए बढ़िया है। लेजर प्रिंटर सूखे टोनर पाउडर और लेजर बीम का उपयोग करता है तथा बड़ी मात्रा में तेज व सस्ते टेक्स्ट दस्तावेज छापता है। थर्मल प्रिंटर बिना स्याही के खास कागज पर मॉल/ATM की रसीदें निकालता है।',
        en: 'Non-impact printers dominate modern homes and offices. Inkjet printers spray tiny droplets of liquid ink, excelling at colorful photos and small jobs. Laser printers fuse dry toner powder with heat for fast, sharp, economical office printing. Thermal printers generate ATM and retail receipts silently using heat-sensitive paper without ink.',
        simpleHi: 'असली काम के प्रिंटर यही हैं जो आज हर जगह दिखते हैं! घर में रंगीन फोटो व थोड़े प्रिंट के लिए Inkjet (गीली स्याही वाला)। ऑफिस या दुकान में ढेर सारे तेज व सस्ते टेक्स्ट पेज के लिए Laser (सूखे पाउडर/टोनर वाला)। और ATM या मॉल की पर्ची के लिए बिना स्याही वाला Thermal प्रिंटर!',
        simpleEn: 'These are the printers you actually see everywhere today! Inkjet (liquid ink) is great for home use and color photos. Laser (dry toner powder) is the king of offices for super-fast, low-cost text pages. And Thermal printers quietly print ATM and store receipts on heat-sensitive paper without any ink.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Inkjet Printer: रंगीन फोटो के लिए श्रेष्ठ; मशीन सस्ती पर स्याही कार्ट्रिज महंगी।',
          en: 'Inkjet: Great for color photos; affordable printer but pricier ink cartridges.',
        ),
        BilingualText(
          hi: 'Laser Printer: दफ्तरों हेतु सबसे तेज, शांत व प्रति पेज सबसे सस्ता टेक्स्ट प्रिंट।',
          en: 'Laser: Fastest, quietest, and lowest cost-per-page for high-volume text.',
        ),
        BilingualText(
          hi: 'Thermal Printer: ATM, बस टिकट और दुकानों की रसीद प्रिंट करने हेतु।',
          en: 'Thermal: Prints receipts quickly at ATMs, buses, and retail counters.',
        ),
        BilingualText(
          hi: '3D Printer: प्लास्टिक परत दर परत जमा कर वास्तविक 3D मॉडल बनाता है।',
          en: '3D Printer: Builds real physical prototypes layer by layer.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_3_n11',
      tag: BilingualText(hi: 'विशेष आउटपुट', en: 'Plotter & Projector'),
      heading: BilingualText(
        hi: '11. प्लॉटर, प्रोजेक्टर और ऑडियो आउटपुट डिवाइस',
        en: '11. Plotter, Projector, and Audio Output Devices',
      ),
      content: BilingualText(
        hi: 'जब सामान्य A4 प्रिंटर से बड़े और अत्यंत सटीक नक्शे या इंजीनियरिंग ब्लूप्रिंट छापने हों, तो प्लॉटर (Plotter) का उपयोग किया जाता है। क्लासरूम व मीटिंग में स्क्रीन को बड़ी दीवार पर दिखाने के लिए प्रोजेक्टर काम आता है। स्पीकर व हेडफोन डिजिटल डेटा को ध्वनि तरंगों में बदलकर सुनाते हैं।',
        en: 'For oversized, ultra-precise architectural blueprints, maps, and CAD drawings beyond A4 size, professionals rely on a Plotter. Projectors enlarge the computer screen onto a wall or white screen for classrooms and seminars. Speakers and headphones turn digital audio signals into sound.',
        simpleHi: 'बड़े घर का नक्शा या फ्लेक्स बैनर आम प्रिंटर में नहीं छपता — उसके लिए Plotter (बड़ा स्पेशल प्रिंटर) लगता है। क्लास या मीटिंग में दीवार पर बड़ी स्क्रीन दिखाने के लिए Projector, और गाना या क्लास की आवाज सुनने के लिए Speaker या Headphone काम आते हैं।',
        simpleEn: 'Need a giant building blueprint or flex banner? That calls for a Plotter — a huge specialty printer. Projectors throw your laptop screen onto a big classroom wall, and speakers or headphones let you hear the audio.',
      ),
    ),
    NoteSection(
      id: 'basic_3_n12',
      tag: BilingualText(hi: 'सही चयन', en: 'Choosing Devices'),
      heading: BilingualText(
        hi: '12. जरूरत के अनुसार सही इनपुट/आउटपुट डिवाइस का चयन',
        en: '12. Selecting the Right Input/Output Device',
      ),
      content: BilingualText(
        hi: 'सही उपकरण चुनने से समय और पैसा दोनों बचता है। जैसे, फोटो स्टूडियो के लिए उच्च-रेज़ोल्यूशन कलर इंकजेट प्रिंटर और बड़ा रंग-सटीक LED/OLED मॉनिटर श्रेष्ठ है, जबकि कॉलेज दफ्तर के रोजाना सैकड़ों नोट्स के लिए ब्लैक-एंड-व्हाइट लेजर प्रिंटर सबसे किफायती रहता है। टचस्क्रीन एक ऐसा उपकरण है जो इनपुट और आउटपुट दोनों का काम एक साथ करता है।',
        en: 'Choosing the right peripheral saves both money and time. A photo studio benefits from a color inkjet printer and a sharp LED/OLED monitor, while a college office printing hundreds of handouts daily saves heavily with a monochrome laser printer. Notably, a touchscreen acts as both an input and an output device at the same time.',
        simpleHi: 'सही चीज चुनेंगे तो पैसे बचेंगे! रोज़ सैकड़ों नोट्स छापने हैं तो सस्ता ब्लैक-एंड-व्हाइट Laser प्रिंटर लीजिए। कभी-कभार रंगीन फोटो छापने हैं तो Inkjet बढ़िया है। और हाँ, आपके फोन की Touchscreen को याद रखिए — वो छूने से Input लेती है और दिखाने से Output भी देती है, यानी डबल रोल!',
        simpleEn: 'Pick the right tool and save money! Printing hundreds of black-and-white notes? Grab a Laser printer. Printing occasional color photos at home? Go with an Inkjet. And remember your phone\'s Touchscreen — it works as both Input (when you tap) and Output (when it displays)!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Touchscreen, All-in-One Printer और Headset (माइक सहित) Dual (I/O) डिवाइस हैं।',
          en: 'Touchscreens, All-in-One printers, and headsets (with mic) serve dual I/O roles.',
        ),
        BilingualText(
          hi: 'प्रिंटर खरीदते समय DPI, PPM और प्रति पेज स्याही/टोनर लागत जरूर जांचें।',
          en: 'Always check DPI, PPM, and ink/toner cost-per-page before buying a printer.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'इनपुट डिवाइस (Input Device)', en: 'Input Device'),
      definition: BilingualText(
        hi: 'कंप्यूटर में डेटा और निर्देश दर्ज करने के लिए उपयोग किए जाने वाले हार्डवेयर उपकरण।',
        en: 'Hardware peripherals used to send data and instructions into a computer.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'आउटपुट डिवाइस (Output Device)', en: 'Output Device'),
      definition: BilingualText(
        hi: 'प्रोसेस किए गए परिणामों को दृश्य, ध्वनि या मुद्रित रूप में देने वाले उपकरण।',
        en: 'Hardware devices that present processed results visually, audibly, or on paper.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'पिक्सेल (Pixel)', en: 'Pixel'),
      definition: BilingualText(
        hi: 'स्क्रीन पर चित्र बनाने वाला सबसे छोटा बिंदु (Picture Element)।',
        en: 'The smallest individual glowing dot (Picture Element) forming a screen image.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सॉफ्ट कॉपी (Soft Copy)', en: 'Soft Copy'),
      definition: BilingualText(
        hi: 'मॉनिटर पर दिखने वाला या डिजिटल फाइल में सुरक्षित अस्थायी इलेक्ट्रॉनिक आउटपुट।',
        en: 'Electronic output viewed on a screen or stored digitally without paper.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'हार्ड कॉपी (Hard Copy)', en: 'Hard Copy'),
      definition: BilingualText(
        hi: 'प्रिंटर या प्लॉटर द्वारा कागज पर निकाला गया स्थायी भौतिक आउटपुट।',
        en: 'Permanent physical output printed on paper using a printer or plotter.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'OMR', en: 'OMR'),
      definition: BilingualText(
        hi: 'Optical Mark Reader — परीक्षा उत्तर-पत्रक पर भरे हुए गोलों को पढ़ने वाला उपकरण।',
        en: 'Optical Mark Reader — detects filled bubbles or pencil marks on exam sheets.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'MICR', en: 'MICR'),
      definition: BilingualText(
        hi: 'Magnetic Ink Character Recognition — बैंक चेक के नीचे चुंबकीय स्याही के कोड पढ़ता है।',
        en: 'Magnetic Ink Character Recognition — reads magnetic-ink numbers on bank cheques.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'DPI व PPM', en: 'DPI & PPM'),
      definition: BilingualText(
        hi: 'DPI (Dots Per Inch) प्रिंट गुणवत्ता और PPM (Pages Per Minute) प्रिंट गति मापता है।',
        en: 'DPI measures print sharpness; PPM measures printing speed per minute.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'इम्पैक्ट बनाम नॉन-इम्पैक्ट प्रिंटर',
        en: 'Impact vs Non-Impact Printers',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'इम्पैक्ट प्रिंटर', en: 'Impact Printer'),
        BilingualText(hi: 'नॉन-इम्पैक्ट प्रिंटर', en: 'Non-Impact Printer'),
      ],
      rows: [
        [
          BilingualText(hi: 'कार्यविधि', en: 'Mechanism'),
          BilingualText(hi: 'पिन रिबन व कागज से टकराता है', en: 'Pins strike ribbon & paper'),
          BilingualText(hi: 'बिना स्पर्श स्याही/लेजर तकनीक', en: 'Contactless ink or laser'),
        ],
        [
          BilingualText(hi: 'ध्वनि', en: 'Noise'),
          BilingualText(hi: 'अधिक शोर करता है', en: 'Noisy during operation'),
          BilingualText(hi: 'अत्यंत शांत', en: 'Very quiet'),
        ],
        [
          BilingualText(hi: 'प्रिंट गुणवत्ता', en: 'Quality'),
          BilingualText(hi: 'सामान्य (कम DPI)', en: 'Basic (lower DPI)'),
          BilingualText(hi: 'उच्च व साफ (अधिक DPI)', en: 'Sharp & high quality'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Examples'),
          BilingualText(hi: 'Dot Matrix, Daisy Wheel', en: 'Dot Matrix, Daisy Wheel'),
          BilingualText(hi: 'Inkjet, Laser, Thermal', en: 'Inkjet, Laser, Thermal'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'प्रमुख मॉनिटर तकनीकों की तुलना',
        en: 'Comparison of Monitor Technologies',
      ),
      headers: [
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'आकार व वजन', en: 'Size & Weight'),
        BilingualText(hi: 'बिजली खपत', en: 'Power Use'),
        BilingualText(hi: 'मुख्य विशेषता', en: 'Key Feature'),
      ],
      rows: [
        [
          BilingualText(hi: 'CRT', en: 'CRT'),
          BilingualText(hi: 'बड़ा व भारी', en: 'Bulky & heavy'),
          BilingualText(hi: 'बहुत अधिक', en: 'High'),
          BilingualText(hi: 'पुरानी ट्यूब तकनीक', en: 'Legacy cathode-ray tube'),
        ],
        [
          BilingualText(hi: 'LCD', en: 'LCD'),
          BilingualText(hi: 'पतला व हल्का', en: 'Slim & light'),
          BilingualText(hi: 'कम', en: 'Low'),
          BilingualText(hi: 'फ्लैट लिक्विड क्रिस्टल स्क्रीन', en: 'Flat liquid crystal display'),
        ],
        [
          BilingualText(hi: 'LED', en: 'LED'),
          BilingualText(hi: 'बहुत पतला', en: 'Very slim'),
          BilingualText(hi: 'सबसे किफायती', en: 'Very efficient'),
          BilingualText(hi: 'उजली व साफ तस्वीर', en: 'Bright, energy-saving backlight'),
        ],
        [
          BilingualText(hi: 'OLED', en: 'OLED'),
          BilingualText(hi: 'अति पतला', en: 'Ultra-thin'),
          BilingualText(hi: 'कम से मध्यम', en: 'Low to moderate'),
          BilingualText(hi: 'गहरे काले रंग व बेहतरीन कॉन्ट्रास्ट', en: 'Self-lit pixels & rich contrast'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'इनपुट और आउटपुट डिवाइस वर्गीकरण',
        en: 'Classification of Input and Output Devices',
      ),
      ascii: r'''
 [ INPUT DEVICES ]                [ CPU ]                [ OUTPUT DEVICES ]
 - Keyboard (Text)                 +---+                 - Monitor / VDU (Soft Copy)
 - Mouse / Touchpad  ---------->   |   |   ---------->   - Printer / Plotter (Hard Copy)
 - Scanner / OMR / OCR             |ALU|                 - Projector (Large Screen)
 - Mic / Webcam / Biometric        +---+                 - Speakers / Headphones (Audio)

          [ DUAL I/O DEVICES: Touchscreen, Headset, All-in-One Printer ]
''',
      caption: BilingualText(
        hi: 'चित्र 3.1: इनपुट, CPU और आउटपुट उपकरणों के बीच डेटा का प्रवाह एवं दोहरी भूमिका वाले उपकरण।',
        en: 'Fig 3.1: Flow of data across input devices, the CPU, output devices, and dual I/O peripherals.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'मानक कीबोर्ड लेआउट खंड (Key Groups)',
        en: 'Standard Keyboard Layout Zones',
      ),
      ascii: r'''
+--------------------------------------------------------+  +-----------+
| Esc | F1 F2 F3 F4 | F5 F6 F7 F8 | F9 F10 F11 F12      |  | PrtSc Scr |
+--------------------------------------------------------+  +-----------+
| ~ 1 2 3 4 5 6 7 8 9 0 - = Bksp | Ins Hom PgU |  Num / * -  |
| Tab Q W E R T Y U I O P [ ] \  | Del End PgD |  7  8  9  + |
| Caps A S D F G H J K L ; ' Ent |             |  4  5  6    |
| Shift Z X C V B N M , . / Shft |     [^]     |  1  2  3  E |
| Ctrl Win Alt  [ Space ] Alt C  | [<] [v] [>] |  0     .    |
+--------------------------------------------------------+  +-----------+
''',
      caption: BilingualText(
        hi: 'चित्र 3.2: मानक 104-कुंजी QWERTY कीबोर्ड में विभिन्न कुंजी समूहों की स्थिति।',
        en: 'Fig 3.2: Key zones on a standard 104-key QWERTY desktop keyboard.',
      ),
    ),
  ],
  shortcuts: [
    'QWERTY is the most widely used keyboard layout.',
    'Toggle keys: Caps Lock, Num Lock, and Scroll Lock.',
    'Modifier keys: Ctrl, Alt, and Shift (used in shortcut combinations).',
    'F1 opens Help; F2 renames a selected file; F5 refreshes.',
    'OMR reads exam bubble sheets; MICR reads bank cheque codes; OCR converts image text to editable text.',
    'Monitor clarity is measured in resolution (Pixels); Printer clarity in DPI (Dots Per Inch).',
    'PPM stands for Pages Per Minute (printer speed).',
    'A touchscreen works as both an Input and an Output device.',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'इनपुट डिवाइस मानवीय डेटा व निर्देशों को डिजिटल बाइनरी रूप में बदलते हैं।',
      en: 'Input devices convert human data and actions into digital binary signals.',
    ),
    BilingualText(
      hi: 'कीबोर्ड में अल्फान्यूमेरिक, फंक्शन, मॉडिफायर, टॉगल और नेविगेशन कुंजियां होती हैं।',
      en: 'Keyboards group keys into alphanumeric, function, modifier, toggle, and navigation sets.',
    ),
    BilingualText(
      hi: 'OMR, OCR, MICR और बारकोड रीडर तेज व त्रुटिहीन डेटा एंट्री करते हैं।',
      en: 'OMR, OCR, MICR, and barcode readers enable fast, error-free automated input.',
    ),
    BilingualText(
      hi: 'आउटपुट दो रूपों में मिलता है: सॉफ्ट कॉपी (स्क्रीन/ऑडियो) और हार्ड कॉपी (कागज)।',
      en: 'Output comes in two forms: soft copy (screen/sound) and hard copy (printed paper).',
    ),
    BilingualText(
      hi: 'मॉनिटर तकनीकें CRT से विकसित होकर LCD, LED और OLED तक पहुंची हैं।',
      en: 'Monitor displays evolved from CRT to slim LCD, LED, and OLED panels.',
    ),
    BilingualText(
      hi: 'प्रिंटर Impact (Dot Matrix) और Non-Impact (Inkjet, Laser, Thermal) होते हैं।',
      en: 'Printers are categorized into Impact (Dot Matrix) and Non-Impact (Inkjet, Laser, Thermal).',
    ),
    BilingualText(
      hi: 'बड़े इंजीनियरिंग नक्शों के लिए प्लॉटर और प्रस्तुति के लिए प्रोजेक्टर प्रयोग होते हैं।',
      en: 'Plotters print large technical plans, while projectors display content on big screens.',
    ),
    BilingualText(
      hi: 'टचस्क्रीन इनपुट और आउटपुट दोनों की भूमिका एक साथ निभाता है।',
      en: 'A touchscreen functions simultaneously as both an input and an output device.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_3_p1',
      title: BilingualText(
        hi: 'कीबोर्ड कुंजी समूहों और माउस क्रियाओं का अभ्यास',
        en: 'Practicing Keyboard Key Groups & Mouse Actions',
      ),
      objective: BilingualText(
        hi: 'Notepad में टाइपिंग करके Caps Lock, Shift, Backspace, Delete और माउस क्लिक/राइट-क्लिक/डबल-क्लिक का अभ्यास करना।',
        en: 'Practice Caps Lock, Shift, Backspace, Delete, and mouse actions (click, right-click, double-click, drag).',
      ),
      toolName: 'Windows Notepad & Mouse',
      duration: '20 min',
      steps: [
        BilingualText(
          hi: 'Start Menu से Notepad खोलें और अपना पूरा नाम Caps Lock चालू करके बड़े अक्षरों में लिखें।',
          en: 'Open Notepad from Start Menu, enable Caps Lock, and type your full name in uppercase.',
        ),
        BilingualText(
          hi: 'Caps Lock बंद करें और Shift दबाकर एक नया वाक्य (पहला अक्षर बड़ा) टाइप करें।',
          en: 'Turn Caps Lock off and type a short sentence using Shift for the first capital letter.',
        ),
        BilingualText(
          hi: 'Backspace और Delete कुंजी का अंतर जांचें (कर्सर से बाईं ओर बनाम दाईं ओर का अक्षर हटाना)।',
          en: 'Test the difference between Backspace (deletes left) and Delete (deletes right).',
        ),
        BilingualText(
          hi: 'माउस से किसी शब्द पर डबल-क्लिक करके उसे चुनें और राइट-क्लिक से Copy/Paste आजमाएं।',
          en: 'Double-click any word to select it, then right-click to practice Copy and Paste.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'छात्र बिना हिचकिचाहट कीबोर्ड की मुख्य कुंजियों और माउस क्रियाओं का सही उपयोग कर पाएंगे।',
        en: 'Confident usage of core keyboard modifier/toggle keys and mouse selection actions.',
      ),
    ),
    PracticalTask(
      id: 'basic_3_p2',
      title: BilingualText(
        hi: 'अपने कंप्यूटर का स्क्रीन रेज़ोल्यूशन और ऑडियो आउटपुट जांचना',
        en: 'Inspecting Display Resolution and Sound Output Settings',
      ),
      objective: BilingualText(
        hi: 'Windows में मॉनिटर का वर्तमान पिक्सेल रेज़ोल्यूशन और जुड़े हुए स्पीकर/हेडफोन आउटपुट की पहचान करना।',
        en: 'View the monitor\'s active pixel resolution and audio output device in Windows Settings.',
      ),
      toolName: 'Windows Display & Sound Settings',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'डेस्कटॉप के खाली स्थान पर राइट-क्लिक करें और "Display settings" चुनें।',
          en: 'Right-click an empty area on the desktop and choose "Display settings".',
        ),
        BilingualText(
          hi: 'Display resolution (जैसे 1920 × 1080) और Scale % नोट करें।',
          en: 'Record the current Display resolution (e.g., 1920 × 1080) and Scale percentage.',
        ),
        BilingualText(
          hi: 'Settings के बाएं पैनल से Sound खोलें और Output व Input डिवाइस की सूची देखें।',
          en: 'Open Sound in Settings and inspect the active Output (speakers) and Input (mic) devices.',
        ),
        BilingualText(
          hi: 'सत्यापित करें कि कौन-सा डिवाइस सिस्टम द्वारा डिफ़ॉल्ट रूप से चुना गया है।',
          en: 'Verify which device is currently set as default for audio playback.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'लैब मॉनिटर का रेज़ोल्यूशन और सक्रिय ऑडियो I/O उपकरणों की लिखित जानकारी।',
        en: 'Accurate notes showing display pixel resolution and active sound I/O devices.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'Backspace और Delete कुंजी में व्यावहारिक अंतर क्या है?',
        en: 'What is the practical difference between Backspace and Delete keys?',
      ),
      answer: BilingualText(
        hi: 'Backspace कर्सर के ठीक बाईं ओर (पीछे) वाला अक्षर हटाती है, जबकि Delete कर्सर के ठीक दाईं ओर (आगे) वाला अक्षर या चयनित फाइल हटाती है।',
        en: 'Backspace removes the character immediately to the left of the cursor, whereas Delete removes the character to the right (or deletes a selected item).',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'किसी स्कूल में रोजाना 500 प्रश्नपत्र प्रिंट करने के लिए कौन-सा प्रिंटर सही रहेगा और क्यों?',
        en: 'Which printer is best for a school printing 500 question papers daily, and why?',
      ),
      answer: BilingualText(
        hi: 'मोनोक्रोम लेजर प्रिंटर सबसे उपयुक्त रहेगा क्योंकि इसकी गति (PPM) बहुत तेज है, अक्षर स्पष्ट होते हैं और प्रति पेज टोनर लागत सबसे कम होती है।',
        en: 'A monochrome laser printer is ideal because it prints at high PPM, delivers crisp text, and achieves the lowest cost per page.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'दो ऐसे उपकरणों के नाम बताइए जो इनपुट और आउटपुट दोनों का काम करते हैं।',
        en: 'Name two devices that perform both input and output functions.',
      ),
      answer: BilingualText(
        hi: '1) टचस्क्रीन (आउटपुट दिखाता भी है और स्पर्श से इनपुट लेता भी है)। 2) माइक सहित हेडसेट / ऑल-इन-वन प्रिंटर-स्कैनर।',
        en: '1) Touchscreen (displays output and accepts touch input). 2) Headset with microphone, or an All-in-One printer/scanner.',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_3_q1',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'सामान्य कीबोर्ड का सबसे लोकप्रिय लेआउट कौन-सा है?',
        en: 'What is the most widely used standard keyboard layout?',
      ),
      options: [
        BilingualText(hi: 'ABCDE', en: 'ABCDE'),
        BilingualText(hi: 'QWERTY', en: 'QWERTY'),
        BilingualText(hi: 'ZXCVB', en: 'ZXCVB'),
        BilingualText(hi: 'ASDFG', en: 'ASDFG'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'पहली अक्षर पंक्ति के शुरुआती छह अक्षरों के आधार पर इसे QWERTY कहते हैं।',
        en: 'Named after the first six letters on the top alphabetic row.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q2',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'प्रतियोगी परीक्षाओं की गोले भरी उत्तर-पत्रक जांचने में किस उपकरण का उपयोग होता है?',
        en: 'Which device is used to evaluate filled bubble answer sheets in exams?',
      ),
      options: [
        BilingualText(hi: 'OMR', en: 'OMR'),
        BilingualText(hi: 'MICR', en: 'MICR'),
        BilingualText(hi: 'Plotter', en: 'Plotter'),
        BilingualText(hi: 'Joystick', en: 'Joystick'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'OMR (Optical Mark Reader) उत्तर-पत्रक के चिह्नित गोलों को तेजी से पढ़ता है।',
        en: 'OMR stands for Optical Mark Reader.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q3',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'बैंक चेक के नीचे छपे चुंबकीय स्याही वाले अंकों को कौन पढ़ता है?',
        en: 'Which input device reads magnetic-ink characters printed on bank cheques?',
      ),
      options: [
        BilingualText(hi: 'OCR', en: 'OCR'),
        BilingualText(hi: 'Barcode Reader', en: 'Barcode Reader'),
        BilingualText(hi: 'MICR', en: 'MICR'),
        BilingualText(hi: 'Webcam', en: 'Webcam'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'MICR बैंक चेक की सुरक्षित व तेज प्रोसेसिंग के लिए प्रयुक्त होता है।',
        en: 'MICR (Magnetic Ink Character Recognition) processes bank cheques.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q4',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'मॉनिटर को किस अन्य नाम से भी जाना जाता है?',
        en: 'A monitor is also commonly known as:',
      ),
      options: [
        BilingualText(hi: 'CPU', en: 'CPU'),
        BilingualText(hi: 'ALU', en: 'ALU'),
        BilingualText(hi: 'UPS', en: 'UPS'),
        BilingualText(hi: 'VDU', en: 'VDU'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'VDU का पूर्ण रूप Visual Display Unit होता है।',
        en: 'VDU stands for Visual Display Unit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q5',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'स्क्रीन पर चित्र बनाने वाले सबसे छोटे बिंदु को क्या कहते हैं?',
        en: 'What is the smallest dot that forms an image on a screen?',
      ),
      options: [
        BilingualText(hi: 'पिक्सेल (Pixel)', en: 'Pixel'),
        BilingualText(hi: 'टोनर (Toner)', en: 'Toner'),
        BilingualText(hi: 'बाइट (Byte)', en: 'Byte'),
        BilingualText(hi: 'रिबन (Ribbon)', en: 'Ribbon'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'हजारों-लाखों पिक्सेल मिलकर स्क्रीन पर चित्र बनाते हैं।',
        en: 'Images on monitors are made from grids of pixels.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q6',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी Toggle Key है?',
        en: 'Which of the following is a toggle key?',
      ),
      options: [
        BilingualText(hi: 'Spacebar', en: 'Spacebar'),
        BilingualText(hi: 'Caps Lock', en: 'Caps Lock'),
        BilingualText(hi: 'Enter', en: 'Enter'),
        BilingualText(hi: 'Esc', en: 'Esc'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Caps Lock, Num Lock और Scroll Lock ऑन/ऑफ स्थिति बदलती हैं।',
        en: 'Caps Lock toggles uppercase mode on and off.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q7',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'कर्सर के बाईं ओर का अक्षर हटाने के लिए कौन-सी कुंजी दबाई जाती है?',
        en: 'Which key deletes the character immediately to the left of the cursor?',
      ),
      options: [
        BilingualText(hi: 'Delete', en: 'Delete'),
        BilingualText(hi: 'Tab', en: 'Tab'),
        BilingualText(hi: 'Backspace', en: 'Backspace'),
        BilingualText(hi: 'Shift', en: 'Shift'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Backspace बाईं ओर और Delete दाईं ओर का अक्षर हटाती है।',
        en: 'Backspace erases to the left of the cursor.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q8',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'प्रिंटर से कागज पर प्राप्त आउटपुट क्या कहलाता है?',
        en: 'Printed output obtained on paper from a printer is called:',
      ),
      options: [
        BilingualText(hi: 'सॉफ्ट कॉपी', en: 'Soft copy'),
        BilingualText(hi: 'हार्ड कॉपी', en: 'Hard copy'),
        BilingualText(hi: 'लाइव कॉपी', en: 'Live copy'),
        BilingualText(hi: 'डिजिटल कॉपी', en: 'Digital copy'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'कागज पर स्थायी मुद्रित आउटपुट हार्ड कॉपी कहलाता है।',
        en: 'Physical paper output is known as a hard copy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q9',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा Impact प्रिंटर का उदाहरण है?',
        en: 'Which of the following is an example of an impact printer?',
      ),
      options: [
        BilingualText(hi: 'लेजर प्रिंटर', en: 'Laser printer'),
        BilingualText(hi: 'इंकजेट प्रिंटर', en: 'Inkjet printer'),
        BilingualText(hi: 'थर्मल प्रिंटर', en: 'Thermal printer'),
        BilingualText(hi: 'डॉट मैट्रिक्स प्रिंटर', en: 'Dot matrix printer'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'डॉट मैट्रिक्स में पिन स्याही रिबन से टकराकर प्रिंट करते हैं।',
        en: 'Dot matrix printers strike an inked ribbon using pins.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q10',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'लेजर प्रिंटर में प्रिंटिंग के लिए किसका उपयोग होता है?',
        en: 'Laser printers use which substance to form printed text on paper?',
      ),
      options: [
        BilingualText(hi: 'सूखा टोनर पाउडर', en: 'Dry toner powder'),
        BilingualText(hi: 'पेंसिल लेड', en: 'Pencil lead'),
        BilingualText(hi: 'स्याही रिबन', en: 'Cloth ink ribbon'),
        BilingualText(hi: 'कार्बन शीट', en: 'Carbon sheet'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'लेजर प्रिंटर सूखे टोनर पाउडर को ताप द्वारा कागज पर चिपकाता है।',
        en: 'Laser printers fuse dry toner powder onto paper using heat.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q11',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'ATM मशीन की रसीदें आमतौर पर किस प्रिंटर से निकलती हैं?',
        en: 'ATM receipts are typically printed using which type of printer?',
      ),
      options: [
        BilingualText(hi: '3D प्रिंटर', en: '3D printer'),
        BilingualText(hi: 'थर्मल प्रिंटर', en: 'Thermal printer'),
        BilingualText(hi: 'डेज़ी व्हील प्रिंटर', en: 'Daisy wheel printer'),
        BilingualText(hi: 'प्लॉटर', en: 'Plotter'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'थर्मल प्रिंटर बिना स्याही के ताप-संवेदनशील कागज पर तेज रसीद छापता है।',
        en: 'Thermal printers heat special paper without ink for quiet receipts.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q12',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'प्रिंटर की गुणवत्ता किस इकाई में मापी जाती है?',
        en: 'Print quality of a printer is measured in:',
      ),
      options: [
        BilingualText(hi: 'GHz', en: 'GHz'),
        BilingualText(hi: 'MB', en: 'MB'),
        BilingualText(hi: 'DPI', en: 'DPI'),
        BilingualText(hi: 'RPM', en: 'RPM'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'DPI (Dots Per Inch) जितना अधिक होगा, प्रिंट उतना ही साफ होगा।',
        en: 'DPI stands for Dots Per Inch and indicates print sharpness.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q13',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'बड़े इंजीनियरिंग ब्लूप्रिंट और भवन नक्शे छापने हेतु कौन-सा डिवाइस श्रेष्ठ है?',
        en: 'Which output device is best suited for large engineering blueprints and maps?',
      ),
      options: [
        BilingualText(hi: 'प्लॉटर (Plotter)', en: 'Plotter'),
        BilingualText(hi: 'वेबकैम', en: 'Webcam'),
        BilingualText(hi: 'जॉयस्टिक', en: 'Joystick'),
        BilingualText(hi: 'माइक्रोफोन', en: 'Microphone'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'प्लॉटर बड़े आकार के सटीक वेक्टर नक्शे व बैनर प्रिंट करने में माहिर है।',
        en: 'Plotters specialize in large, high-precision architectural and CAD prints.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q14',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'वीडियो गेम नियंत्रित करने के लिए मुख्य रूप से कौन-सा इनपुट डिवाइस प्रयोग होता है?',
        en: 'Which input device is primarily designed for controlling video games and simulators?',
      ),
      options: [
        BilingualText(hi: 'प्रिंटर', en: 'Printer'),
        BilingualText(hi: 'स्कैनर', en: 'Scanner'),
        BilingualText(hi: 'MICR', en: 'MICR'),
        BilingualText(hi: 'जॉयस्टिक (Joystick)', en: 'Joystick'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'जॉयस्टिक दिशा और गति नियंत्रण के लिए गेम व सिम्युलेटर में प्रयुक्त होता है।',
        en: 'Joysticks offer directional stick control for games and flight simulators.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q15',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा उपकरण इनपुट और आउटपुट दोनों का काम करता है?',
        en: 'Which device functions as both an input and an output device?',
      ),
      options: [
        BilingualText(hi: 'सामान्य कीबोर्ड', en: 'Standard keyboard'),
        BilingualText(hi: 'टचस्क्रीन (Touchscreen)', en: 'Touchscreen'),
        BilingualText(hi: 'सामान्य स्पीकर', en: 'Basic speaker'),
        BilingualText(hi: 'माइक्रोफोन', en: 'Microphone'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'टचस्क्रीन आउटपुट दिखाता है और उंगली के स्पर्श से इनपुट भी लेता है।',
        en: 'A touchscreen displays visuals and captures touch input simultaneously.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q16',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'स्कैन किए गए दस्तावेज़ के अक्षरों को एडिट करने योग्य टेक्स्ट में कौन बदलता है?',
        en: 'Which technology converts scanned text images into editable text?',
      ),
      options: [
        BilingualText(hi: 'OCR', en: 'OCR'),
        BilingualText(hi: 'VDU', en: 'VDU'),
        BilingualText(hi: 'CRT', en: 'CRT'),
        BilingualText(hi: 'DPI', en: 'DPI'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'OCR (Optical Character Recognition) छवि में लिखे अक्षरों को पहचानकर टेक्स्ट बनाता है।',
        en: 'OCR recognizes printed characters inside scanned images.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q17',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा आउटपुट डिवाइस नहीं है?',
        en: 'Which of the following is NOT an output device?',
      ),
      options: [
        BilingualText(hi: 'मॉनिटर', en: 'Monitor'),
        BilingualText(hi: 'प्रोजेक्टर', en: 'Projector'),
        BilingualText(hi: 'वेबकैम', en: 'Webcam'),
        BilingualText(hi: 'स्पीकर', en: 'Speaker'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'वेबकैम वीडियो कैप्चर करके अंदर भेजने वाला इनपुट डिवाइस है।',
        en: 'A webcam captures live video and acts as an input device.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q18',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'सुपरमार्केट में वस्तुओं की काली-सफेद धारियां किस उपकरण से स्कैन की जाती हैं?',
        en: 'Which device reads black-and-white product stripes at supermarket checkouts?',
      ),
      options: [
        BilingualText(hi: 'प्लॉटर', en: 'Plotter'),
        BilingualText(hi: 'बारकोड रीडर', en: 'Barcode reader'),
        BilingualText(hi: 'प्रोजेक्टर', en: 'Projector'),
        BilingualText(hi: 'LED मॉनिटर', en: 'LED monitor'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'बारकोड रीडर धारियों को स्कैन कर तुरंत वस्तु का मूल्य व ID दिखाता है।',
        en: 'Barcode readers decode product stripes rapidly for billing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q19',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'निम्न में से किस मॉनिटर तकनीक में प्रत्येक पिक्सेल स्वयं प्रकाश उत्पन्न करता है?',
        en: 'In which monitor technology does each pixel emit its own light?',
      ),
      options: [
        BilingualText(hi: 'CRT', en: 'CRT'),
        BilingualText(hi: 'LCD', en: 'LCD'),
        BilingualText(hi: 'OLED', en: 'OLED'),
        BilingualText(hi: 'डॉट मैट्रिक्स', en: 'Dot Matrix'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'OLED पिक्सेल स्व-प्रकाशित होते हैं जिससे गहरा काला रंग व बेहतरीन कॉन्ट्रास्ट मिलता है।',
        en: 'OLED uses self-lit organic pixels for deep blacks and vivid contrast.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_q20',
      courseId: 'basic',
      chapterId: 'basic_3',
      prompt: BilingualText(
        hi: 'Windows में चयनित फाइल का नाम बदलने (Rename) के लिए किस Function कुंजी का उपयोग होता है?',
        en: 'Which Function key renames a selected file or folder in Windows?',
      ),
      options: [
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'F2 Rename करने के लिए शॉर्टकट कुंजी है (F1 Help, F5 Refresh)।',
        en: 'F2 triggers Rename, F1 opens Help, and F5 refreshes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb1',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'मॉनिटर को ________ (Visual Display Unit) भी कहा जाता है।',
        en: 'A monitor is also referred to as a ________.',
      ),
      acceptedAnswers: ['vdu', 'visual display unit'],
      explanation: BilingualText(
        hi: 'VDU का पूरा नाम Visual Display Unit है।',
        en: 'VDU expands to Visual Display Unit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb2',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'मानक कीबोर्ड की ऊपरी अक्षर पंक्ति से बने लेआउट का नाम ________ है।',
        en: 'The standard keyboard layout named after its top six letter keys is ________.',
      ),
      acceptedAnswers: ['qwerty'],
      explanation: BilingualText(
        hi: 'QWERTY विश्व का सबसे प्रचलित कीबोर्ड लेआउट है।',
        en: 'QWERTY is the globally dominant keyboard layout.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb3',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रिंटिंग की गति को सामान्यतः ________ (Pages Per Minute) में मापा जाता है।',
        en: 'Printer speed is commonly measured in ________ (Pages Per Minute).',
      ),
      acceptedAnswers: ['ppm'],
      explanation: BilingualText(
        hi: 'PPM बताता है कि प्रिंटर एक मिनट में कितने पेज छाप सकता है।',
        en: 'PPM indicates pages printed per minute.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb4',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Ctrl, Alt और Shift कुंजियों को ________ कुंजियां कहते हैं।',
        en: 'Ctrl, Alt, and Shift are known as ________ keys.',
      ),
      acceptedAnswers: ['modifier', 'modifier keys'],
      explanation: BilingualText(
        hi: 'ये अकेले नहीं, बल्कि दूसरी कुंजियों के साथ शॉर्टकट बनाती हैं।',
        en: 'Modifier keys combine with other keys to run commands.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb5',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डिजिटल आवाज को कंप्यूटर में रिकॉर्ड करने के लिए ________ इनपुट डिवाइस प्रयोग होता है।',
        en: 'A ________ is used as an input device to record sound into a computer.',
      ),
      acceptedAnswers: ['microphone', 'mic'],
      explanation: BilingualText(
        hi: 'माइक्रोफोन ध्वनि को डिजिटल ऑडियो सिग्नल में बदलता है।',
        en: 'Microphones convert sound waves into digital audio.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb6',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बड़े इंजीनियरिंग नक्शे प्रिंट करने के लिए ________ का उपयोग किया जाता है।',
        en: 'A ________ is used for printing oversized engineering blueprints and maps.',
      ),
      acceptedAnswers: ['plotter'],
      explanation: BilingualText(
        hi: 'प्लॉटर उच्च सटीकता वाले बड़े ग्राफिक्स छापता है।',
        en: 'Plotters produce crisp large-format technical drawings.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb7',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'स्क्रीन पर प्रदर्शित अस्थायी इलेक्ट्रॉनिक आउटपुट को ________ कॉपी कहते हैं।',
        en: 'Temporary electronic output shown on a monitor is called a ________ copy.',
      ),
      acceptedAnswers: ['soft', 'soft copy'],
      explanation: BilingualText(
        hi: 'स्क्रीन व ऑडियो आउटपुट सॉफ्ट कॉपी और कागज पर प्रिंट आउटपुट हार्ड कॉपी है।',
        en: 'Visual screen output is soft copy; printed paper is hard copy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb8',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बैंक चेक को पढ़ने के लिए ________ तकनीक प्रयोग होती है।',
        en: 'Banks use ________ technology to read cheque routing codes.',
      ),
      acceptedAnswers: ['micr'],
      explanation: BilingualText(
        hi: 'MICR का पूर्ण रूप Magnetic Ink Character Recognition है।',
        en: 'MICR stands for Magnetic Ink Character Recognition.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb9',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ प्रिंटर तरल स्याही की सूक्ष्म बूंदें कागज पर छिड़ककर रंगीन फोटो छापता है।',
        en: 'An ________ printer sprays tiny droplets of liquid ink to print color photos.',
      ),
      acceptedAnswers: ['inkjet'],
      explanation: BilingualText(
        hi: 'इंकजेट प्रिंटर फोटो और कम मात्रा के रंगीन कार्य हेतु लोकप्रिय है।',
        en: 'Inkjet printers are widely used for colorful photo printing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_fb10',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक सामान्य डेस्कटॉप कीबोर्ड में F1 से F12 तक कुल ________ फंक्शन कुंजियां होती हैं।',
        en: 'A standard keyboard has ________ function keys labeled F1 through F12.',
      ),
      acceptedAnswers: ['12', 'twelve'],
      explanation: BilingualText(
        hi: 'शीर्ष पंक्ति में F1 से F12 तक 12 फंक्शन कुंजियां होती हैं।',
        en: 'There are 12 function keys across the top row.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf1',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'स्पीकर एक इनपुट डिवाइस है।',
        en: 'A speaker is an input device.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — स्पीकर आवाज सुनाने वाला आउटपुट डिवाइस है।',
        en: 'False — speakers deliver audio output to the user.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf2',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'डॉट मैट्रिक्स प्रिंटर से कार्बन कॉपी एक साथ निकाली जा सकती है।',
        en: 'A dot matrix printer can produce multiple carbon copies at once.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — भौतिक प्रभाव (impact) के कारण यह मल्टी-पार्ट रसीदें छाप सकता है।',
        en: 'True — physical striking allows multi-part carbon printing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf3',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'CRT मॉनिटर आधुनिक LED मॉनिटर की तुलना में पतले और हल्के होते हैं।',
        en: 'CRT monitors are slimmer and lighter than modern LED monitors.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — CRT बहुत भारी व बड़े बॉक्स जैसे होते हैं।',
        en: 'False — CRT monitors are bulky and heavy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf4',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'OMR का उपयोग प्रतियोगी परीक्षाओं की उत्तर-पत्रक जांचने के लिए होता है।',
        en: 'OMR is used for grading bubble answer sheets in competitive exams.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — OMR भरे हुए गोलों को तेजी व सटीकता से स्कैन करता है।',
        en: 'True — Optical Mark Readers accurately scan filled marks.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf5',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'थर्मल प्रिंटर को प्रिंटिंग के लिए महंगे लिक्विड इंक कार्ट्रिज की आवश्यकता होती है।',
        en: 'Thermal printers require expensive liquid ink cartridges to print receipts.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — थर्मल प्रिंटर ताप-संवेदनशील कागज का उपयोग करते हैं, स्याही नहीं।',
        en: 'False — thermal printers use heat on special coated paper without ink.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf6',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'प्रोजेक्टर एक सॉफ्ट कॉपी आउटपुट डिवाइस है।',
        en: 'A projector is a soft-copy output device.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह स्क्रीन की छवि को दीवार पर अस्थायी रूप से प्रदर्शित करता है।',
        en: 'True — projectors cast temporary electronic visuals onto surfaces.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf7',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'लैपटॉप में माउस की जगह लगा सपाट सेंसर टचपैड कहलाता है।',
        en: 'The built-in flat pointing pad on a laptop is called a touchpad.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — टचपैड से बिना बाहरी माउस के कर्सर चलाया जा सकता है।',
        en: 'True — a touchpad lets users navigate without an external mouse.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf8',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'DPI जितना कम होगा, प्रिंटर की छपाई उतनी ही अधिक साफ होगी।',
        en: 'Lower DPI values produce sharper printed output.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — अधिक DPI का अर्थ प्रति इंच अधिक बिंदु अर्थात साफ प्रिंट गुणवत्ता।',
        en: 'False — higher DPI means denser dots and sharper print detail.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf9',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'बायोमेट्रिक फिंगरप्रिंट स्कैनर एक आउटपुट डिवाइस है।',
        en: 'A biometric fingerprint scanner is an output device.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — यह उंगली का निशान स्कैन करके सिस्टम को देता है, अतः इनपुट डिवाइस है।',
        en: 'False — it captures fingerprint data for verification, so it is an input device.',
      ),
    ),
    ExamQuestion(
      id: 'basic_3_tf10',
      courseId: 'basic',
      chapterId: 'basic_3',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'लेजर प्रिंटर नॉन-इम्पैक्ट श्रेणी के अंतर्गत आता है।',
        en: 'A laser printer belongs to the non-impact category.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह बिना कागज पर चोट किए टोनर व लेजर से प्रिंट करता है।',
        en: 'True — laser printing is contactless and non-impact.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'इनपुट डिवाइस की परिभाषा एवं दो उदाहरण लिखिए।',
        en: 'Define input devices and give two examples.',
      ),
      answer: BilingualText(
        hi: 'वे हार्डवेयर उपकरण जो उपयोगकर्ता से डेटा व निर्देश लेकर कंप्यूटर को डिजिटल रूप में देते हैं, इनपुट डिवाइस कहलाते हैं। उदाहरण: कीबोर्ड और माउस।',
        en: 'Hardware devices that feed user data and instructions into a computer in digital form are input devices. Examples: keyboard and mouse.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'मॉडिफायर और टॉगल कुंजियों में क्या अंतर है?',
        en: 'Differentiate between modifier keys and toggle keys.',
      ),
      answer: BilingualText(
        hi: 'मॉडिफायर कुंजियां (Ctrl, Alt, Shift) दूसरी कुंजी के साथ मिलकर शॉर्टकट बनाती हैं। टॉगल कुंजियां (Caps Lock, Num Lock) किसी मोड को ऑन या ऑफ करती हैं।',
        en: 'Modifier keys (Ctrl, Alt, Shift) modify another key\'s action for shortcuts. Toggle keys (Caps Lock, Num Lock) turn modes on or off.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'OMR और OCR में एक मुख्य अंतर बताइए।',
        en: 'State one major difference between OMR and OCR.',
      ),
      answer: BilingualText(
        hi: 'OMR केवल पूर्व-निर्धारित भरे हुए गोलों या निशानों को पहचानता है (जैसे परीक्षा शीट), जबकि OCR छपे हुए अक्षरों को पढ़कर एडिट करने योग्य टेक्स्ट में बदलता है।',
        en: 'OMR detects filled bubbles or marks on forms, whereas OCR recognizes printed text images and turns them into editable text.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'सॉफ्ट कॉपी और हार्ड कॉपी में अंतर लिखिए।',
        en: 'Differentiate between soft copy and hard copy.',
      ),
      answer: BilingualText(
        hi: 'मॉनिटर पर दिखने वाला या डिजिटल रूप में सेव आउटपुट सॉफ्ट कॉपी है। प्रिंटर से कागज पर छपा स्थायी भौतिक आउटपुट हार्ड कॉपी कहलाता है।',
        en: 'Soft copy is electronic output viewed on screen or stored digitally; hard copy is permanent physical output printed on paper.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'पिक्सेल और स्क्रीन रेज़ोल्यूशन क्या हैं?',
        en: 'What are pixels and screen resolution?',
      ),
      answer: BilingualText(
        hi: 'पिक्सेल स्क्रीन का सबसे छोटा प्रकाश बिंदु है। स्क्रीन पर क्षैतिज और ऊर्ध्वाधर पिक्सेल की कुल संख्या रेज़ोल्यूशन कहलाती है (जैसे 1920 × 1080)।',
        en: 'A pixel is the smallest glowing dot on screen. The total horizontal by vertical pixel count is called resolution (e.g., 1920 × 1080).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डॉट मैट्रिक्स प्रिंटर आज भी कहां और क्यों उपयोग होता है?',
        en: 'Where and why is a dot matrix printer still used today?',
      ),
      answer: BilingualText(
        hi: 'बैंक, रेलवे काउंटर और थोक दुकानों में रसीद/बिल छापने हेतु, क्योंकि यह सबसे सस्ता पड़ता है और एक साथ कार्बन कॉपी निकालता है।',
        en: 'At railway counters, banks, and wholesale shops for receipts/invoices because it prints multi-part carbon copies cheaply.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'इंकजेट और लेजर प्रिंटर में दो अंतर बताइए।',
        en: 'Write two differences between inkjet and laser printers.',
      ),
      answer: BilingualText(
        hi: 'इंकजेट तरल स्याही से रंगीन फोटो अच्छे छापता है पर धीमा होता है; लेजर सूखे टोनर पाउडर से बहुत तेज व सस्ते टेक्स्ट प्रिंट निकालता है।',
        en: 'Inkjets spray liquid ink for vivid photos at slower speeds; laser printers use dry toner for fast, economical text output.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MICR का पूरा नाम और उपयोग लिखिए।',
        en: 'Write the full form and use of MICR.',
      ),
      answer: BilingualText(
        hi: 'Magnetic Ink Character Recognition — बैंकों में चेक के नीचे छपे विशेष चुंबकीय स्याही कोड को सुरक्षित व तेजी से पढ़ने हेतु।',
        en: 'Magnetic Ink Character Recognition — used by banks to scan magnetic-ink routing codes on cheques securely.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'प्लॉटर सामान्य प्रिंटर से कैसे भिन्न है?',
        en: 'How is a plotter different from a standard printer?',
      ),
      answer: BilingualText(
        hi: 'प्लॉटर A4 से बहुत बड़े कागज पर सटीक इंजीनियरिंग नक्शे, भवन ब्लूप्रिंट और CAD डिजाइन उच्च गुणवत्ता में छापता है।',
        en: 'A plotter prints oversized, ultra-precise CAD plans, maps, and architectural blueprints beyond standard A4 paper.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'दो ऐसे उपकरणों के नाम लिखिए जो इनपुट व आउटपुट दोनों का कार्य करते हैं।',
        en: 'Name two dual-role (both input and output) devices.',
      ),
      answer: BilingualText(
        hi: '1) टचस्क्रीन और 2) माइक युक्त हेडसेट (या ऑल-इन-वन प्रिंटर-स्कैनर)।',
        en: '1) Touchscreen and 2) Headset with microphone (or an All-in-One printer/scanner).',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'कीबोर्ड की विभिन्न प्रकार की कुंजियों (Keys) का विस्तार से वर्णन कीजिए।',
        en: 'Explain in detail the various categories of keys on a standard keyboard.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Alphanumeric Keys: A–Z अक्षर, 0–9 अंक और विराम चिह्न (सबसे बड़ा भाग)।\n2. Function Keys (F1–F12): त्वरित कार्य (F1 Help, F2 Rename, F5 Refresh)।\n3. Modifier Keys: Ctrl, Alt, Shift — शॉर्टकट बनाने के लिए अन्य कुंजी के साथ प्रयोग।\n4. Toggle Keys: Caps Lock, Num Lock, Scroll Lock — मोड ऑन/ऑफ करती हैं।\n5. Navigation Keys: Arrow कुंजियां, Home, End, Page Up, Page Down।\n6. Special / Editing Keys: Enter, Spacebar, Backspace, Delete, Tab, Esc।\n7. Numeric Keypad: दाईं ओर अंकों की त्वरित गणना व डेटा एंट्री के लिए।',
        en: '1. Alphanumeric Keys: Letters A–Z, numbers 0–9, and punctuation marks.\n2. Function Keys (F1–F12): Dedicated shortcuts (F1 Help, F2 Rename, F5 Refresh).\n3. Modifier Keys: Ctrl, Alt, Shift — combined with other keys for commands.\n4. Toggle Keys: Caps Lock, Num Lock, Scroll Lock — toggle modes on/off.\n5. Navigation Keys: Arrow keys, Home, End, Page Up, Page Down.\n6. Special / Editing Keys: Enter, Spacebar, Backspace, Delete, Tab, Esc.\n7. Numeric Keypad: Right-side pad for rapid numeric entry.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'विभिन्न स्वचालित स्कैनिंग इनपुट उपकरणों (Scanner, BCR, OMR, OCR, MICR) को समझाइए।',
        en: 'Explain automated scanning input devices: Scanner, BCR, OMR, OCR, and MICR.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Flatbed Scanner: फोटो या कागज को डिजिटल छवि (JPG/PDF) में बदलता है।\n2. Barcode Reader (BCR): दुकानों में काली-सफेद रेखाओं से वस्तु की ID व कीमत पढ़ता है।\n3. OMR (Optical Mark Reader): प्रतियोगी परीक्षाओं के गोलों वाली उत्तर-पत्रक जांचता है।\n4. OCR (Optical Character Recognition): स्कैन की गई छवि के अक्षरों को संपादन योग्य टेक्स्ट में बदलता है।\n5. MICR (Magnetic Ink Character Recognition): बैंक चेक पर चुंबकीय स्याही कोड को सुरक्षित रूप से पढ़ता है।',
        en: '1. Flatbed Scanner: Converts paper documents and photos into digital files.\n2. Barcode Reader (BCR): Decodes black-and-white product bars rapidly at checkout.\n3. OMR (Optical Mark Reader): Evaluates filled bubble sheets in objective exams.\n4. OCR (Optical Character Recognition): Converts scanned text images into editable text.\n5. MICR (Magnetic Ink Character Recognition): Reads magnetic-ink codes on bank cheques securely.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Impact और Non-Impact प्रिंटर का वर्गीकरण करते हुए प्रमुख प्रिंटर प्रकारों की व्याख्या कीजिए।',
        en: 'Classify printers into Impact and Non-Impact and explain the major types of each.',
      ),
      outlineAnswer: BilingualText(
        hi: 'Impact Printers (रिबन पर चोट करके प्रिंट):\n- Dot Matrix: पिन से बिंदुओं द्वारा छपाई, कार्बन कॉपी व सस्ती रसीदों हेतु।\n- Daisy Wheel: केवल टेक्स्ट हेतु अक्षर पंखुड़ियां, धीमा।\n\nNon-Impact Printers (बिना स्पर्श, शांत व तेज):\n- Inkjet: तरल स्याही छिड़काव, रंगीन फोटो हेतु श्रेष्ठ।\n- Laser: सूखा टोनर व लेजर बीम, दफ्तरों हेतु सबसे तेज व सस्ता टेक्स्ट प्रिंट।\n- Thermal: बिना स्याही ताप से रसीद (ATM/शॉपिंग मॉल)।\n- 3D Printer: परत दर परत प्लास्टिक से वास्तविक मॉडल निर्माण।',
        en: 'Impact Printers (strike ribbon against paper):\n- Dot Matrix: Metal pins form dotted text; cheap multi-copy receipts.\n- Daisy Wheel: Character petals; text-only and slow.\n\nNon-Impact Printers (contactless, quiet, sharp):\n- Inkjet: Liquid ink spray; ideal for vivid color photos.\n- Laser: Dry toner and laser beam; fastest and cheapest per page for offices.\n- Thermal: Heat-sensitive receipt paper without ink (ATMs/stores).\n- 3D Printer: Builds physical 3D prototypes layer by layer.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'मॉनिटर की चारों प्रमुख तकनीकों (CRT, LCD, LED, OLED) की तुलना कीजिए।',
        en: 'Compare the four major monitor technologies: CRT, LCD, LED, and OLED.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. CRT: कैथोड रे ट्यूब, भारी व बड़ा बॉक्स, बहुत अधिक बिजली खपत (अब लगभग बंद)।\n2. LCD: लिक्विड क्रिस्टल डिस्प्ले, पतला व हल्का, कम बिजली खर्च।\n3. LED: LCD पैनल में LED बैकलाइट — अधिक चमकदार, लंबी आयु और ऊर्जा-कुशल।\n4. OLED: ऑर्गेनिक LED — हर पिक्सेल स्वयं प्रकाश देता है, गहरे काले रंग व बेहतरीन कॉन्ट्रास्ट (प्रीमियम स्क्रीन)।',
        en: '1. CRT: Cathode-ray tube — bulky, heavy, power-hungry (largely obsolete).\n2. LCD: Liquid crystal display — slim, light, lower energy consumption.\n3. LED: LCD panel with LED backlight — brighter, longer-lasting, very efficient.\n4. OLED: Organic LED — self-lit pixels delivering true blacks and premium contrast.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'आउटपुट डिवाइस किसे कहते हैं? मॉनिटर, प्रिंटर, प्लॉटर, प्रोजेक्टर और स्पीकर की भूमिका स्पष्ट करें।',
        en: 'What are output devices? Explain the roles of monitors, printers, plotters, projectors, and speakers.',
      ),
      outlineAnswer: BilingualText(
        hi: 'प्रोसेस किए गए बाइनरी परिणामों को मानव के समझने योग्य रूप में प्रस्तुत करने वाले उपकरण आउटपुट डिवाइस हैं।\n1. मॉनिटर (VDU): टेक्स्ट व ग्राफिक्स की सॉफ्ट कॉपी दिखाता है।\n2. प्रिंटर: सामान्य दस्तावेज व फोटो की हार्ड कॉपी निकालता है।\n3. प्लॉटर: बड़े इंजीनियरिंग ब्लूप्रिंट व नक्शों की सटीक छपाई करता है।\n4. प्रोजेक्टर: कक्षा व मीटिंग के लिए स्क्रीन को बड़ी सतह पर दिखाता है।\n5. स्पीकर/हेडफोन: डिजिटल ऑडियो को ध्वनि तरंगों में बदलकर सुनाते हैं।',
        en: 'Output devices convert processed binary results into human-readable visuals, printouts, or audio.\n1. Monitor (VDU): Displays soft-copy text, graphics, and video.\n2. Printer: Produces hard-copy documents and photos on paper.\n3. Plotter: Prints oversized, precise blueprints and maps.\n4. Projector: Enlarges visuals on a wall or screen for groups.\n5. Speakers/Headphones: Output sound and audio playback.',
      ),
    ),
  ],
);
