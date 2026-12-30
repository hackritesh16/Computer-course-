import '../../../models/course_models.dart';

const Chapter dcaCh09 = Chapter(
  id: 'dca_9',
  courseId: 'dca',
  number: 9,
  title: BilingualText(
    hi: 'ऑफिस ऑटोमेशन और डिजिटल संचार',
    en: 'Office Automation & Digital Communication',
  ),
  summary: BilingualText(
    hi: 'पेपरलेस ऑफिस, OCR, PDF वर्कफ़्लो, डिजिटल फ़ॉर्म, ई-सिग्नेचर, क्लिपबोर्ड हिस्ट्री, टेक्स्ट एक्सपैंशन और वीडियो कॉन्फ्रेंसिंग का व्यावहारिक अध्ययन।',
    en: 'Practical study of the paperless office, OCR, PDF workflows, digital forms, e-signatures, clipboard history, productivity shortcuts, and video conferencing.',
  ),
  introduction: BilingualText(
    hi: 'आधुनिक कार्यालयों में केवल टाइपिंग और प्रिंटिंग ही पर्याप्त नहीं है; प्रतिस्पर्धी संस्थान अब कागज़ के ढेर कम करके तेज़, खोजने योग्य (searchable) और स्वचालित डिजिटल कार्यप्रवाह अपना रहे हैं। इस अध्याय में आप पेपरलेस ऑफिस की अवधारणा, OCR तकनीक द्वारा स्कैन किए गए दस्तावेज़ों को संपादन योग्य बनाने और संपूर्ण PDF वर्कफ़्लो (Merge, Split, Compress, Annotate) का अभ्यास करेंगे। इसके साथ ही Google Forms/Microsoft Forms से डेटा संग्रह, ई-सिग्नेचर, डिजिटल शिष्टाचार, क्लिपबोर्ड हिस्ट्री और पेशेवर वीडियो कॉन्फ्रेंसिंग (Zoom, Meet, Teams) के प्रभावी संचालन में दक्ष बनेंगे।',
    en: 'Modern offices demand far more than basic typing and printing; efficient organizations replace stacks of paper with fast, searchable, and automated digital workflows. This chapter explores the paperless office model, Optical Character Recognition (OCR) for converting scanned pages into editable text, and end-to-end PDF management (merging, splitting, compressing, annotating, and securing). You will also learn how to collect structured data via digital forms, apply legally recognized electronic signatures, leverage clipboard history, and lead professional video conferences on platforms like Google Meet, Zoom, and Microsoft Teams.',
    simpleHi: 'आज के स्मार्ट ऑफिस में सिर्फ़ अच्छी टाइपिंग कर लेना काफी नहीं है—हर कंपनी कागज़ के ढेर कम करके तेज़, खोजने योग्य (searchable) और ऑटोमेटेड डिजिटल तरीके अपना रही है। इस अध्याय में हम सीखेंगे कि पेपरलेस ऑफिस कैसे काम करता है, OCR से स्कैन किए गए पन्ने को एडिट करने लायक टेक्स्ट में कैसे बदलें, और रोज़मर्रा के PDF काम (Merge, Split, Compress, सुरक्षित Redaction और PDF/A) कैसे करें। साथ ही Google Forms, ई-सिग्नेचर, `Windows + V` क्लिपबोर्ड हिस्ट्री और Zoom/Meet मीटिंग को प्रोफेशनल अंदाज़ में चलाने के सभी व्यावहारिक टिप्स कवर करेंगे।',
    simpleEn: 'Today\'s fast-moving offices expect much more than neat typing and printing—they are swapping heavy paper filing cabinets for fast, searchable digital workflows. In this chapter, you will see how the paperless office works in real life, turn scanned images back into editable text with OCR, and master everyday PDF tasks (merge, split, compress, permanent redaction, and PDF/A archiving). You will also pick up digital forms, e-signatures, Windows Clipboard History (`Win + V`), and confident video-meeting etiquette across Google Meet, Zoom, and Teams.',
  ),
  durationMinutes: 95,
  notes: [
    NoteSection(
      id: 'dca_9_n1',
      tag: BilingualText(hi: 'पेपरलेस', en: 'Paperless Office'),
      heading: BilingualText(
        hi: '1. ऑफिस ऑटोमेशन और पेपरलेस ऑफिस की अवधारणा',
        en: '1. Office Automation and the Paperless Office Concept',
      ),
      content: BilingualText(
        hi: 'ऑफिस ऑटोमेशन का अर्थ है दैनिक प्रशासनिक कार्यों—जैसे पत्र निर्माण, फ़ाइल खोज, अनुमोदन, उपस्थिति और संदेश भेजने—के लिए कंप्यूटर सॉफ्टवेयर व डिजिटल नेटवर्क का उपयोग करना। पेपरलेस ऑफिस में भौतिक कागज़ी फ़ाइलों के स्थान पर व्यवस्थित डिजिटल फ़ोल्डर, PDF दस्तावेज़, क्लाउड स्टोरेज और डिजिटल अनुमोदन (Approvals) प्रयोग किए जाते हैं। इससे कागज़, स्याही, प्रिंटिंग और अलमारी की जगह तो बचती ही है, साथ ही कोई भी पुरानी रसीद सेकंडों में सर्च द्वारा मिल जाती है।',
        en: 'Office automation uses software tools and digital networks to streamline routine administrative tasks such as drafting letters, tracking records, processing approvals, and sending notifications. A paperless office replaces bulky filing cabinets with organized cloud folders, searchable PDFs, digital forms, and electronic approvals. Beyond cutting paper, toner, and storage expenses, digital records let staff locate any historical invoice or circular in seconds.',
        simpleHi: 'किसी पुराने दफ़्तर की कल्पना कीजिए जहाँ 5 साल पुराना बिल खोजने के लिए अलमारियों में धूल भरी फ़ाइलें पलटनी पड़ती थीं—इसमें आधा दिन निकल जाता था! ऑफिस ऑटोमेशन और पेपरलेस ऑफिस में वही काम डिजिटल फ़ोल्डर, सर्च करने योग्य PDF, ऑनलाइन फ़ॉर्म और ई-मंज़ूरी से होता है। अब `Ctrl + F` से हज़ारों रिकॉर्ड के बीच एक नाम सेकंड भर में मिल जाता है, कागज़ व टोनर का भारी खर्च बचता है, और आग या नमी से भी क्लाउड पर रखी कॉपियाँ सुरक्षित रहती हैं।',
        simpleEn: 'Picture trying to hunt down a 4-year-old invoice inside dusty steel filing cabinets—half your afternoon disappears. Office automation and the paperless office turn that chaos into calm, organized cloud folders, searchable PDFs, digital forms, and online approvals. Not only do offices cut huge bills for paper, ink, and storage space, staff can also pull up any historical circular in seconds—and digital backups stay safe from fire, leaks, or misplaced folders.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'तेज़ सर्च: Ctrl + F या Windows Search से हज़ारों फ़ाइलों में तुरंत शब्द खोजें।',
          en: 'Instant search locates clauses across thousands of files within seconds.',
        ),
        BilingualText(
          hi: 'बैकअप व सुरक्षा: भौतिक आग या पानी से कागज़ नष्ट हो जाते हैं पर क्लाउड बैकअप सुरक्षित रहता है।',
          en: 'Disaster resilience: digital archives survive fire or dampness via cloud backups.',
        ),
        BilingualText(
          hi: 'पर्यावरण हितैषी: पेड़ों की कटाई और प्रिंटिंग कचरे में भारी कमी आती है।',
          en: 'Sustainability: dramatically reduces paper waste and toner cartridges.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n2',
      tag: BilingualText(hi: 'डिजिटाइज़ेशन', en: 'OCR'),
      heading: BilingualText(
        hi: '2. OCR (Optical Character Recognition) तकनीक',
        en: '2. Optical Character Recognition (OCR) Technology',
      ),
      content: BilingualText(
        hi: 'जब आप किसी छपे हुए कागज़ को सामान्य स्कैनर से स्कैन करते हैं, तो कंप्यूटर उसे केवल एक चित्र (Image/JPG या स्कैन्ड PDF) के रूप में सहेजता है जिसमें टेक्स्ट कॉपी या खोजा नहीं जा सकता। OCR (Optical Character Recognition) वह स्मार्ट तकनीक है जो उस चित्र में बने अक्षरों की आकृतियों को पहचानकर संपादन-योग्य डिजिटल टेक्स्ट में बदल देती है। इसके प्रमुख उदाहरण Google Lens, Google Drive OCR, Adobe Acrobat Pro और Microsoft OneNote हैं।',
        en: 'When you scan a printed contract with a flatbed scanner, the computer captures a flat image whose words cannot be selected, edited, or searched. OCR (Optical Character Recognition) analyzes the shapes of printed letters inside that image and converts them into real, editable, searchable digital text. Everyday OCR tools include Google Drive (Open with Google Docs), Google Lens, Microsoft OneNote, and Adobe Acrobat Pro.',
        simpleHi: 'कभी नोटिस किया है कि किसी छपे हुए कागज़ को स्कैन करने के बाद आप उसके शब्द कॉपी या एडिट नहीं कर पाते? क्योंकि कंप्यूटर के लिए वह टेक्स्ट नहीं, बस एक फ़ोटो (Image) होती है! **OCR (Optical Character Recognition)** ऐसी स्मार्ट तकनीक है जो उस फ़ोटो में बने अक्षरों की बनावट पहचानकर उसे असली, एडिट करने लायक डिजिटल टेक्स्ट में बदल देती है। मुफ्त और आसान तरीका चाहिए तो स्कैन फ़ाइल Google Drive पर डालें और `Open with → Google Docs` दबाएँ—बस! पर हाँ, तारीख और रुपये के अंकों की एक बार प्रूफ़-रीडिंग ज़रूर कर लें।',
        simpleEn: 'Ever scanned a printed notice and gotten frustrated because you could not select or copy a single word? That is because scanners only snap a flat picture of the page. **OCR (Optical Character Recognition)** reads the shapes of those printed letters inside the picture and converts them back into real, searchable, editable text! You can try it free right now by uploading a clear 300-DPI scan to Google Drive and picking `Open with → Google Docs`—just always double-check numbers, amounts, and dates afterward.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'अच्छे OCR परिणाम के लिए कम से कम 300 DPI पर सीधी और स्पष्ट स्कैनिंग करें।',
          en: 'Scan straight, well-lit pages at 300 DPI or higher for peak OCR accuracy.',
        ),
        BilingualText(
          hi: 'कम रोशनी, टेढ़े पन्ने या बहुत धुंधली हस्तलिखित कॉपी में OCR त्रुटियाँ दे सकता है।',
          en: 'Shadows, tilted scans, or messy handwriting reduce recognition accuracy.',
        ),
        BilingualText(
          hi: 'OCR के बाद हमेशा प्रूफ़-रीडिंग (विशेषकर संख्याएँ, राशि व तारीख) अनिवार्य करें।',
          en: 'Always proofread OCR output—especially figures, amounts, and dates.',
        ),
      ],
      example: BilingualText(
        hi: 'Google Drive पर एक स्कैन्ड नोटिस अपलोड करके उस पर राइट-क्लिक → Open with → Google Docs चुनने पर चित्र के नीचे पूरा संपादन-योग्य टेक्स्ट स्वतः बन जाता है।',
        en: 'Uploading a scanned circular to Google Drive and choosing Open with → Google Docs automatically extracts the editable text beneath the page image.',
      ),
    ),
    NoteSection(
      id: 'dca_9_n3',
      tag: BilingualText(hi: 'PDF प्रबंधन', en: 'PDF Workflows'),
      heading: BilingualText(
        hi: '3. संपूर्ण PDF वर्कफ़्लो (Create, Merge, Split, Compress)',
        en: '3. Complete PDF Workflows (Create, Merge, Split, Compress)',
      ),
      content: BilingualText(
        hi: 'PDF (Portable Document Format) का विकास इसलिए किया गया था कि कोई भी दस्तावेज़ Windows, Mac, Android या iPhone पर बिल्कुल एक समान लेआउट और फ़ॉन्ट में खुले। पेशेवर ऑफिस में कई अलग-अलग फ़ाइलों (आवेदन पत्र, प्रमाणपत्र, मार्कशीट) को Merge करके एक सिंगल PDF बनाया जाता है। इसके विपरीत बड़ी बुकलेट से कुछ पृष्ठ निकालने के लिए Split और ईमेल अटैचमेंट सीमा (जैसे 2 MB या 25 MB) के भीतर लाने के लिए Compress टूल का उपयोग होता है।',
        en: 'PDF (Portable Document Format) guarantees that documents preserve identical fonts, margins, and graphics across Windows, Mac, Android, and iOS. In daily office workflows, staff Merge separate documents (application letter, ID proof, marksheet) into one submission packet, Split specific pages out of large manuals, and Compress heavy image-rich PDFs to meet email or government portal size limits.',
        simpleHi: 'अक्सर Word फ़ाइल एक कंप्यूटर पर सही दिखती है, पर दूसरे पीसी या फ़ोन पर खोलते ही फ़ॉन्ट और पेज इधर-उधर खिसक जाते हैं! इसीलिए प्रोफेशनल दुनिया में भेजने से पहले **PDF** बनाई जाती है—ताकि हर डिवाइस पर दस्तावेज़ बिल्कुल हूबहू वैसा ही दिखे। ऑफिस में रोज़ तीन काम पड़ते हैं: आवेदन, आधार व मार्कशीट जैसी अलग फ़ाइलों को जोड़कर एक बनाने के लिए **Merge**, मोटी बुकलेट से ज़रूरी 2 पेज निकालने के लिए **Split**, और सरकारी पोर्टल या ईमेल की साइज़ सीमा (जैसे 2 MB) में फ़िट करने के लिए **Compress**।',
        simpleEn: 'Send a Word doc to another computer and suddenly margins shift or fonts disappear—that is the exact headache **PDF** solves, locking layout identically on Windows, Mac, Android, and iPhone. In everyday office work, three quick actions rule your week: **Merge** separate files (application, ID proof, marksheet) into one neat upload packet, **Split** out just the pages you need from a giant manual, and **Compress** bloated scans to slide under portal or email limits without making text blurry.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'MS Word/Excel में `Save As → PDF` या `Print → Microsoft Print to PDF` सीधे काम करता है।',
          en: 'Export natively from Office via `Save As → PDF` or `Microsoft Print to PDF`.',
        ),
        BilingualText(
          hi: 'Compress करते समय ध्यान रखें कि टेक्स्ट व हस्ताक्षर धुंधले न हों।',
          en: 'Verify readability of text and stamps after compressing a PDF.',
        ),
        BilingualText(
          hi: 'गोपनीय PDF (जैसे वेतन पर्ची या बैंक स्टेटमेंट) पर Open Password लगाया जा सकता है।',
          en: 'Protect confidential PDFs such as payslips with an open password.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n4',
      tag: BilingualText(hi: 'समीक्षा', en: 'PDF Annotation'),
      heading: BilingualText(
        hi: '4. PDF एनोटेशन, रेडैक्शन और PDF/A मानक',
        en: '4. PDF Annotation, Redaction, and PDF/A Archiving',
      ),
      content: BilingualText(
        hi: 'दस्तावेज़ प्रिंट किए बिना डिजिटल समीक्षा करने को PDF एनोटेशन कहते हैं। Adobe Acrobat Reader या Microsoft Edge में आप टेक्स्ट हाईलाइट कर सकते हैं, स्टिकी नोट (Comment) जोड़ सकते हैं और फ्रीहैंड चिह्न बना सकते हैं। किसी संवेदनशील हिस्से (जैसे आधार या खाता संख्या) को स्थायी रूप से हटाकर छिपाने को Redaction कहते हैं—ध्यान रखें कि केवल काला रंग चढ़ाने से नीचे का टेक्स्ट नहीं मिटता। दीर्घकालिक सरकारी व कानूनी अभिलेखागार के लिए PDF/A मानक उपयुक्त होता है क्योंकि इसमें फ़ॉन्ट स्थायी रूप से एम्बेड रहते हैं।',
        en: 'PDF annotation enables reviewing drafts directly on screen without wasting paper. Using Adobe Acrobat Reader or Microsoft Edge, reviewers can highlight clauses, attach sticky-note comments, underline corrections, or draw callouts. Redaction permanently removes sensitive information (such as bank or ID numbers) before external sharing—simply drawing a black box over text leaves selectable data hidden underneath. For multi-decade archiving, PDF/A embeds all fonts and forbids external dependencies.',
        simpleHi: 'कागज़ प्रिंट कर लाल पेन से सुधार करने की बजाय सीधे स्क्रीन पर हाईलाइट और कमेंट लगाने को PDF Annotation कहते हैं—यह Edge या Adobe Reader में तुरंत हो जाता है। अब एक बेहद ज़रूरी सावधानी समझिए: किसी गोपनीय नंबर (जैसे आधार या बैंक खाता) को छिपाने के लिए केवल उस पर काला डब्बा खींच देना सुरक्षित नहीं है, क्योंकि कोई भी नीचे का टेक्स्ट कॉपी कर सकता है! सही तरीका असली **Redaction** टूल है जो नीचे के डेटा को हमेशा के लिए मिटा देता है। और अगर किसी कानूनी या सरकारी फ़ाइल को 20–30 साल बाद भी बिल्कुल सही खोलना हो, तो **PDF/A** मानक में सेव कीजिए क्योंकि इसमें सारे फ़ॉन्ट फ़ाइल के अंदर पैक रहते हैं।',
        simpleEn: 'Marking up drafts on screen with highlights and sticky notes instead of wasting reams of paper is called PDF Annotation—Adobe Reader and Microsoft Edge handle it effortlessly. Watch out for one classic rookie trap when hiding confidential details like ID or bank numbers: simply slapping a black rectangle over text leaves the real words selectable underneath! Always use a proper **Redaction** tool to wipe the text layer permanently. And for records that must still open cleanly 20 years from now, export as **PDF/A**, which bundles every font right inside the archive file.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Redaction करने के लिए उचित Redaction टूल उपयोग करें ताकि टेक्स्ट परत स्थायी रूप से मिटे।',
          en: 'Use dedicated redaction tools so underlying text layers are permanently purged.',
        ),
        BilingualText(
          hi: 'PDF/A (Archiving) भविष्य के सॉफ्टवेयर संस्करणों में भी हूबहू खुलने की गारंटी देता है।',
          en: 'PDF/A ensures documents display identically decades in the future.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n5',
      tag: BilingualText(hi: 'डेटा संग्रह', en: 'Digital Forms'),
      heading: BilingualText(
        hi: '5. डिजिटल फ़ॉर्म और सर्वेक्षण (Google Forms / MS Forms)',
        en: '5. Digital Forms and Surveys (Google Forms / MS Forms)',
      ),
      content: BilingualText(
        hi: 'कागज़ी आवेदन फ़ॉर्म बाँटकर बाद में Excel में दोबारा टाइप करना समय की बर्बादी और त्रुटियों से भरा होता है। Google Forms और Microsoft Forms की मदद से ऑनलाइन पंजीकरण, फ़ीडबैक, क्विज़ और उपस्थिति फ़ॉर्म मिनटों में तैयार किए जाते हैं। उपयोगकर्ताओं द्वारा भरा गया प्रत्येक डेटा स्वचालित रूप से लाइव Google Sheet या Excel वर्कबुक में जुड़ता जाता है और सारांश ग्राफ़ (Charts) स्वतः तैयार होते हैं।',
        en: 'Handing out paper registration forms and retyping responses into Excel wastes hours and invites transcription errors. Google Forms and Microsoft Forms let offices create registration forms, feedback surveys, quizzes, and leave requests in minutes. Every submitted entry populates a live Google Sheet or Excel workbook automatically, complete with real-time summary charts.',
        simpleHi: 'सोचिए किसी कॉलेज या इवेंट में 300 बच्चों ने कागज़ पर रजिस्ट्रेशन फ़ॉर्म भरे और अब बाबू जी बैठकर सबको Excel में टाइप कर रहे हैं—कितना समय बर्बाद होगा और कितनी स्पेलिंग/नंबर की गलतियाँ निकलेंगी! Google Forms और Microsoft Forms से यही काम मिनटों में ऑटोमेटेड हो जाता है। लिंक या QR कोड शेयर कीजिए, लोग खुद अपना डेटा भरते हैं और हर जवाब तुरंत लाइव Sheet/Excel में साफ-सुथरा जुड़ जाता है। बस 10 अंकों का मोबाइल नंबर और सही ईमेल जैसी Validation चालू करना न भूलें।',
        simpleEn: 'Imagine collecting 300 handwritten registration slips and manually retyping every phone number into Excel—slow, boring, and guaranteed to introduce typos. Google Forms and Microsoft Forms eliminate that grunt work in minutes. Share one link or QR code, let people enter their own verified details (with Required toggles and Response Validation catching bad phone numbers or emails), and watch every single answer flow straight into a live Sheet or Excel workbook with ready-made summary charts.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'फ़ील्ड प्रकार: Short Answer, Paragraph, Multiple Choice, Dropdown, Checkbox और File Upload।',
          en: 'Field types: Short Answer, Paragraph, Multiple Choice, Dropdown, Checkboxes, and File Upload.',
        ),
        BilingualText(
          hi: 'Required विकल्प और Response Validation (जैसे 10 अंकों का मोबाइल नंबर या सही ईमेल) चालू करें।',
          en: 'Enable Required toggles and Response Validation (e.g., 10-digit phone or valid email).',
        ),
        BilingualText(
          hi: 'QR कोड बनाकर नोटिस बोर्ड या पोस्टर पर लगाएँ ताकि छात्र फोन से तुरंत फ़ॉर्म भर सकें।',
          en: 'Generate a QR code linked to the form URL for effortless mobile scanning.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n6',
      tag: BilingualText(hi: 'सत्यापन', en: 'e-Signatures'),
      heading: BilingualText(
        hi: '6. इलेक्ट्रॉनिक सिग्नेचर (e-Sign) बनाम डिजिटल सिग्नेचर',
        en: '6. Electronic Signatures vs Cryptographic Digital Signatures',
      ),
      content: BilingualText(
        hi: 'दस्तावेज़ों को बिना प्रिंट और स्कैन किए ऑनलाइन प्रमाणित करने के लिए दो शब्द अक्सर उपयोग होते हैं: इलेक्ट्रॉनिक सिग्नेचर (e-Signature) और डिजिटल सिग्नेचर (Digital Signature)। e-Signature एक व्यापक शब्द है जिसमें PDF पर हस्ताक्षर की छवि लगाना, ड्रॉ करना या नाम टाइप करना आता है। इसके विपरीत, डिजिटल सिग्नेचर (DSC) क्रिप्टोग्राफ़ी और प्रमाणित अथॉरिटी (CA) द्वारा जारी सर्टिफिकेट (जैसे USB टोकन या Aadhaar eSign) का उपयोग करता है जो प्रमाणित करता है कि हस्ताक्षर के बाद दस्तावेज़ से कोई छेड़छाड़ नहीं हुई।',
        en: 'Online document approval relies on two related concepts: Electronic Signatures (e-Signatures) and Digital Signatures. An e-Signature is a broad category covering typed names, drawn signatures, or inserted signature images placed onto a PDF. A Digital Signature (such as a DSC USB token or Aadhaar eSign) uses Public Key Infrastructure (PKI) cryptography issued by a licensed Certifying Authority to mathematically prove both the signer\'s identity and that the document was never tampered with afterward.',
        simpleHi: 'कई लोग **e-Signature** और **Digital Signature** को एक ही समझ बैठते हैं, पर दोनों में बड़ा फ़र्क है! PDF पर अपने हस्ताक्षर की PNG फ़ोटो चिपका देना या स्क्रीन पर नाम लिख देना आम **e-Signature** है—सामान्य लेटर के लिए ठीक है, पर कोई इसकी नक़ल भी कर सकता है। इसके मुकाबले असली **Digital Signature (DSC USB टोकन या Aadhaar eSign)** एक डिजिटल सील व क्रिप्टोग्राफ़ी (PKI) का उपयोग करता है। भारत के IT Act 2000 के तहत यह कानूनी रूप से मान्य है और यह गारंटी देता है कि साइन किसने किए और बाद में दस्तावेज़ में एक कॉमा भी नहीं बदला गया।',
        simpleEn: 'People often treat **e-Signature** and **Digital Signature** as twins, yet they offer very different security. Dropping a scanned signature image or typing your name onto a PDF is a simple **e-Signature**—handy for routine approvals, but easy to copy. A true **Digital Signature** (like a DSC USB token or Aadhaar eSign) uses certified PKI cryptography recognized under India\'s IT Act 2000 to mathematically prove who signed and guarantee nobody altered a single comma afterward.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'भारत में IT Act 2000 डिजिटल और आधार eSign हस्ताक्षरों को कानूनी मान्यता देता है।',
          en: 'India\'s IT Act 2000 grants legal validity to certified Digital Signatures and Aadhaar eSign.',
        ),
        BilingualText(
          hi: 'DigiLocker और e-Mudhra सरकारी व व्यावसायिक कार्यों के प्रमुख डिजिटल हस्ताक्षर माध्यम हैं।',
          en: 'Aadhaar eSign, e-Mudhra, and DigiLocker power verified Indian digital documentation.',
        ),
        BilingualText(
          hi: 'अपने हस्ताक्षर की साफ़ फ़ोटो या PNG फाइल को हमेशा सुरक्षित निजी फ़ोल्डर में रखें।',
          en: 'Keep transparent signature PNG files stored securely, never on shared desktops.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n7',
      tag: BilingualText(hi: 'त्वरित कार्य', en: 'Clipboard History'),
      heading: BilingualText(
        hi: '7. Windows क्लिपबोर्ड हिस्ट्री और उत्पादकता टूल',
        en: '7. Windows Clipboard History and Productivity Helpers',
      ),
      content: BilingualText(
        hi: 'सामान्य `Ctrl + C` केवल अंतिम कॉपी किया गया टेक्स्ट ही याद रखता है—यदि आपने दूसरा शब्द कॉपी कर लिया तो पहला मिट जाता है। Windows 10/11 की अंतर्निर्मित Clipboard History (`Windows + V`) हाल ही में कॉपी किए गए 25 टेक्स्ट और चित्रों को सहेजती है, और बार-बार काम आने वाले पते, ईमेल फ़ुटर या रोल नंबर को "Pin" करके स्थायी रखती है। इसके अलावा `Win + .` (Period) से इमोजी व विशेष चिह्न (`₹`, `©`, `™`, `°`) तुरंत डाले जा सकते हैं।',
        en: 'Standard `Ctrl + C` holds only the single latest copied item, overwriting the previous entry. Windows 10/11 Clipboard History (`Windows + V`) remembers up to 25 recent text snippets and screenshots, letting users Pin frequently reused signatures, office addresses, or reply templates. Pressing `Windows + .` (period) opens the symbol and emoji picker for instant access to `₹`, `©`, `™`, `°`, and math symbols.',
        simpleHi: 'यह छोटा-सा शॉर्टकट आपकी रोज़ की स्पीड दोगुनी कर सकता है! सामान्य `Ctrl + C` केवल आखिरी कॉपी की हुई चीज़ याद रखता है—नई चीज़ कॉपी करते ही पुरानी गायब। पर एक बार **`Windows + V`** दबाइए: Windows पिछले 25 कॉपी किए टेक्स्ट और स्क्रीनशॉट की पूरी लिस्ट खोल देगा! आप अपने ऑफिस का पता, ईमेल फ़ुटर या बार-बार लगने वाली लाइन यहाँ **Pin** करके हमेशा के लिए रख सकते हैं। और हाँ, `₹`, `©`, `™` जैसे चिह्न ढूँढने के लिए **`Windows + .`** दबाकर तुरंत ले आइए—बस पब्लिक पीसी पर काम के बाद हिस्ट्री साफ़ करना और पासवर्ड कॉपी न करना याद रखें।',
        simpleEn: 'Here is a tiny Windows shortcut that instantly upgrades your daily workflow. Regular `Ctrl + C` only remembers the single last thing you copied, wiping out the one before it. Tap **`Windows + V`** instead and Clipboard History pulls up your last 25 copied snippets and screenshots—even letting you **Pin** recurring office addresses, roll numbers, or reply lines permanently. Pair it with **`Windows + .`** (period) to drop `₹`, `©`, `™`, or math symbols anywhere without hunting through Insert menus—just avoid copying passwords and hit "Clear all" on shared PCs.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Windows + V: क्लिपबोर्ड इतिहास चालू करें और बार-बार उपयोगी टेक्स्ट को Pin करें।',
          en: 'Windows + V: activate history and Pin recurring boilerplate text.',
        ),
        BilingualText(
          hi: 'साझा या पब्लिक पीसी पर कार्य समाप्त होने पर "Clear all" से क्लिपबोर्ड साफ़ करें।',
          en: 'Click "Clear all" on shared computers so copied data cannot be viewed later.',
        ),
        BilingualText(
          hi: 'पासवर्ड कॉपी करने से बचें क्योंकि वह क्लिपबोर्ड हिस्ट्री में पठनीय रह सकता है।',
          en: 'Avoid copying sensitive passwords into persistent clipboard history.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n8',
      tag: BilingualText(hi: 'स्वचालन', en: 'Templates & Mail'),
      heading: BilingualText(
        hi: '8. ईमेल टेम्पलेट्स, ऑटो-रिप्लाई और स्मार्ट नियम',
        en: '8. Email Templates, Auto-Replies, and Inbox Rules',
      ),
      content: BilingualText(
        hi: 'प्रत्येक ऑफिस में कई ईमेल बार-बार भेजने पड़ते हैं—जैसे फीस रसीद, इंटरव्यू बुलावा या मीटिंग रिमाइंडर। हर बार नया ईमेल टाइप करने के बजाय Gmail Templates या Outlook Quick Parts में पहले से तैयार संदेश सहेजे जा सकते हैं। छुट्टी पर होने पर "Vacation Responder / Out of Office" ऑटो-रिप्लाई सेट किया जाता है। इसके अतिरिक्त फ़िल्टर (Filters/Rules) लगाकर विशिष्ट प्रेषक या विषय वाले ईमेल स्वतः अलग लेबल या फ़ोल्डर में भेजे जा सकते हैं।',
        en: 'Every office repeatedly sends similar messages—fee receipts, interview invitations, and meeting reminders. Saving reusable Email Templates (Gmail Templates or Outlook Quick Parts) ensures consistent wording and cuts drafting time. During leave, an Out-of-Office Auto-Reply notifies senders when to expect a response. Inbox Filters/Rules automatically sort incoming bills, HR circulars, and alerts into labeled folders so critical messages never get buried.',
        simpleHi: 'ऑफिस में फीस रसीद, इंटरव्यू बुलावा या मीटिंग रिमाइंडर जैसे ईमेल हर हफ्ते एक ही भाषा में भेजने पड़ते हैं—बार-बार नया टाइप करना वक़्त की बर्बादी है। इन्हें **Email Templates** (या Outlook Quick Parts) में सेव रखिए और एक क्लिक में नाम-तारीख बदलकर भेज दीजिए। छुट्टी पर जा रहे हों तो **Out-of-Office Auto-Reply** सेट कर दें ताकि भेजने वाले को पता रहे आप कब लौटेंगे। साथ ही **Filters/Rules** लगाइए ताकि बिल और HR सर्कुलर खुद-ब-खुद सही फ़ोल्डर में सज जाएँ—और सामूहिक ईमेल भेजते वक्त सबकी प्राइवेसी के लिए पते हमेशा `BCC` में ही डालें!',
        simpleEn: 'Why retype the exact same fee receipt note, interview invite, or meeting reminder fifty times a month? Save recurring messages inside **Email Templates** (or Outlook Quick Parts) and fire them off in seconds with zero typos. Going on leave? Switch on an **Out-of-Office Auto-Reply** so senders are never left wondering. Add **Inbox Filters/Rules** to auto-sort invoices and HR circulars into tidy folders—and whenever emailing a group of external people, always drop addresses into `BCC` to protect everyone\'s privacy.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ईमेल सिग्नेचर में नाम, पद, संस्था का नाम और संपर्क नंबर स्पष्ट रखें।',
          en: 'Configure a crisp email signature with name, designation, organization, and phone.',
        ),
        BilingualText(
          hi: 'फ़ॉर्मल ईमेल में स्पष्ट विषय पंक्ति (Subject Line) और उपयुक्त अभिवादन अनिवार्य है।',
          en: 'Always include a specific Subject line and polite salutation in formal emails.',
        ),
        BilingualText(
          hi: 'सामूहिक ईमेल भेजते समय गोपनीयता के लिए प्राप्तकर्ताओं के पते `BCC` में डालें।',
          en: 'Place bulk recipients in `BCC` to protect everyone\'s email privacy.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n9',
      tag: BilingualText(hi: 'ऑनलाइन मीटिंग', en: 'Video Conferencing'),
      heading: BilingualText(
        hi: '9. वीडियो कॉन्फ्रेंसिंग प्लेटफॉर्म (Zoom, Meet, MS Teams)',
        en: '9. Video Conferencing Platforms (Zoom, Meet, MS Teams)',
      ),
      content: BilingualText(
        hi: 'डिजिटल युग में टीम बैठकें, ऑनलाइन कक्षाएँ, ग्राहक डेमो और इंटरव्यू अब Google Meet, Zoom और Microsoft Teams पर होते हैं। एक सफल ऑनलाइन मीटिंग के लिए मुख्य सुविधाओं का सही ज्ञान ज़रूरी है: Mute/Unmute, Camera Toggle, Screen Sharing (पूरी स्क्रीन या केवल एक विंडो), In-Meeting Chat, Raise Hand और Live Captions/Recording। मीटिंग शुरू होने से 5 मिनट पहले ऑडियो, कैमरा और इंटरनेट स्पीड की जाँच करना पेशेवर आदत है।',
        en: 'Remote team meetings, online classes, client demos, and job interviews now happen routinely on Google Meet, Zoom, and Microsoft Teams. Smooth hosting requires fluency with Mute/Unmute, Camera toggle, selective Screen Sharing (sharing a single window rather than the entire desktop to hide private notifications), In-Meeting Chat, Raise Hand, and Recording/Live Captions. Always test audio, camera lighting, and bandwidth five minutes before joining.',
        simpleHi: 'अब टीम मीटिंग, इंटरव्यू और ऑनलाइन क्लास सब Zoom, Google Meet या MS Teams पर होती हैं—इसलिए सिर्फ़ "Join" दबा देना काफी नहीं, स्मार्ट कंट्रोल भी आने चाहिए! तीन प्रोफेशनल आदतें अपनाइए: मीटिंग शुरू होने से 5 मिनट पहले माइक-कैमरा-इंटरनेट जाँच लें; Screen Share करते समय पूरा डेस्कटॉप दिखाने की बजाय सिर्फ़ वही एक विंडो चुनें ताकि आपके निजी WhatsApp/ईमेल पॉप-अप न दिखें; और मीटिंग होस्ट करते वक्त Waiting Room चालू रखें व रिकॉर्डिंग शुरू करने से पहले सभी की अनुमति ज़रूर लें।',
        simpleEn: 'Job interviews, client demos, and team catch-ups now live on Zoom, Google Meet, and Microsoft Teams, so smooth hosting is a must-have workplace skill. Build three pro habits: test your mic, camera lighting, and internet five minutes early; share a **single app window** rather than your whole desktop so private chats or pop-ups stay hidden; and when hosting, enable the Waiting Room and always ask everyone\'s consent before hitting Record.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Waiting Room / Lobby चालू रखें ताकि अनधिकृत व्यक्ति सीधे मीटिंग में न घुस सकें।',
          en: 'Enable Waiting Room/Lobby to prevent uninvited disruptions.',
        ),
        BilingualText(
          hi: 'पूरी स्क्रीन शेयर करने से पहले निजी WhatsApp/ईमेल टैब और नोटिफिकेशन बंद करें।',
          en: 'Close private chats and silence notifications before sharing your screen.',
        ),
        BilingualText(
          hi: 'मीटिंग रिकॉर्ड करने से पहले सभी प्रतिभागियों को सूचित करके अनुमति लेना नैतिक नियम है।',
          en: 'Always inform participants and obtain consent before recording a meeting.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n10',
      tag: BilingualText(hi: 'शिष्टाचार', en: 'Netiquette'),
      heading: BilingualText(
        hi: '10. डिजिटल संचार शिष्टाचार (Digital Etiquette / Netiquette)',
        en: '10. Digital Communication Etiquette (Netiquette)',
      ),
      content: BilingualText(
        hi: 'ऑनलाइन संवाद में आवाज़ का लहज़ा और चेहरे के भाव कई बार स्पष्ट नहीं दिखते, इसलिए पेशेवर शिष्टाचार (Netiquette) का पालन ज़रूरी है। ईमेल या चैट में पूरे वाक्य CAPITAL LETTERS में लिखना चिल्लाने जैसा माना जाता है। वीडियो कॉल पर बोलने के अलावा अपना माइक Mute रखें, कैमरा आँखों के स्तर पर सेट करें और साफ़ पृष्ठभूमि (या Blur Background) चुनें। WhatsApp या Slack जैसे कार्य-समूहों में देर रात अनावश्यक संदेश भेजने से बचें।',
        en: 'Because written messages lack vocal tone and body language, digital etiquette (netiquette) prevents misunderstandings in workplace communication. Typing entire sentences in ALL CAPS reads like shouting. During video calls, keep your microphone muted while others speak, position the camera at eye level facing a light source, and use a neat or blurred background. Keep official chat groups concise and respect after-hours boundaries.',
        simpleHi: 'आमने-सामने बात करते वक्त चेहरे के भाव और आवाज़ का लहज़ा सब बता देते हैं, पर ईमेल या चैट में ऐसा नहीं होता—इसीलिए ऑनलाइन शिष्टाचार (Netiquette) बहुत ज़रूरी है। पूरे संदेश को CAPITAL LETTERS में लिखना ऑनलाइन चिल्लाने जैसा लगता है! वीडियो कॉल पर न बोल रहे हों तो माइक हमेशा Mute रखें ताकि पीछे की आवाज़ दूसरों को परेशान न करे, कैमरा आँखों के स्तर पर रखें और साफ़ या Blur बैकग्राउंड चुनें। और ऑफिस ग्रुप्स में बात संक्षिप्त व काम की रखें तथा `Reply All` बहुत सोच-समझकर दबाएँ।',
        simpleEn: 'In person, your smile and tone soften what you say—in text, readers only see cold letters on a screen, which is why **netiquette** saves teams from silly misunderstandings. Never type full sentences in ALL CAPS (it feels like shouting), keep your mic muted when others talk on video calls, and sit facing good light with a tidy or blurred background. In official chats and email, put your main point right in the first line, double-check attachments before sending, and save `Reply All` strictly for times everyone actually needs to read it.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'टू द पॉइंट संदेश: पहला वाक्य मुख्य उद्देश्य स्पष्ट करे।',
          en: 'Keep messages concise and state the purpose right in the opening line.',
        ),
        BilingualText(
          hi: 'अटैचमेंट भेजने से पहले जाँचें कि फ़ाइल सही में संलग्न हुई है और नाम स्पष्ट है।',
          en: 'Confirm attachments are actually added and clearly named before hitting Send.',
        ),
        BilingualText(
          hi: 'Reply All केवल तभी दबाएँ जब वास्तव में सभी को उत्तर की आवश्यकता हो।',
          en: 'Use Reply All sparingly—only when every recipient genuinely needs your reply.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n11',
      tag: BilingualText(hi: 'समय प्रबंधन', en: 'Digital Calendar'),
      heading: BilingualText(
        hi: '11. डिजिटल कैलेंडर, शेड्यूलिंग और मीटिंग आमंत्रण',
        en: '11. Digital Calendars, Scheduling, and Meeting Invites',
      ),
      content: BilingualText(
        hi: 'Google Calendar और Outlook Calendar केवल तारीख देखने के लिए नहीं हैं; वे पूरे कार्यालय के समय प्रबंधन के केंद्र हैं। जब आप किसी बैठक का आमंत्रण (Invite) बनाते हैं, तो उसमें शीर्षक, तारीख/समय, एजेंडा, आवश्यक PDF और Meet/Zoom लिंक स्वतः जुड़ जाता है। सभी प्रतिभागियों के कैलेंडर पर बैठक जुड़ने से पहले 10 या 15 मिनट का रिमाइंडर स्वतः बजता है और आवर्ती बैठकों (Recurring Events) के लिए हर सप्ताह नया लिंक बनाने की ज़रूरत नहीं पड़ती।',
        en: 'Google Calendar and Outlook Calendar serve as the central scheduling hub of a modern office. Creating a calendar invite automatically bundles the meeting title, date/time, agenda notes, supporting attachments, and a video-call link in one place. Automatic 10-minute alerts prevent missed appointments, and recurring rules eliminate manually scheduling weekly staff reviews.',
        simpleHi: 'WhatsApp पर सिर्फ़ "कल 4 बजे मीटिंग है" लिख देना काफी नहीं—अक्सर लोग भूल जाते हैं या Meet लिंक ढूँढते रहते हैं! Google या Outlook Calendar का Invite भेजने से एक ही जगह पर समय, छोटा एजेंडा, ज़रूरी PDF और वीडियो लिंक सब बँध जाता है। मीटिंग से 10–15 मिनट पहले सबके फ़ोन पर खुद अलार्म बजता है, और हर सोमवार वाली बैठक के लिए `Recurring` सेट कर देने से बार-बार नया लिंक बनाने का झंझट ही खत्म हो जाता है।',
        simpleEn: 'Dropping "meeting tomorrow at 4" in a busy chat group practically invites people to miss it or scramble for the link. Send a Google or Outlook Calendar Invite instead—time, quick 2-line agenda, supporting PDFs, and the video-call link all live together cleanly in one card. Automatic 10-minute reminders cut down no-shows, and Recurring Events handle weekly team reviews effortlessly with zero manual re-booking.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Find a Time / Scheduling Assistant से सबकी उपलब्धता एक साथ देखें।',
          en: 'Check attendee availability before sending a meeting invite.',
        ),
        BilingualText(
          hi: 'आमंत्रण में हमेशा एजेंडा के 2–3 बिंदु लिखें ताकि टीम तैयारी के साथ आए।',
          en: 'Attach a brief 2–3 bullet agenda so attendees arrive prepared.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_9_n12',
      tag: BilingualText(hi: 'सुरक्षा व गोपनीयता', en: 'QR & Sharing'),
      heading: BilingualText(
        hi: '12. QR कोड, DigiLocker और सुरक्षित डिजिटल दस्तावेज़ साझाकरण',
        en: '12. QR Codes, DigiLocker, and Verified Document Sharing',
      ),
      content: BilingualText(
        hi: 'भारत में डिजिटल संचार का विस्तार सरकारी मंचों जैसे DigiLocker और QR कोड सत्यापन तक पहुँच चुका है। DigiLocker में जारी किए गए आधार, पैन, ड्राइविंग लाइसेंस और मार्कशीट कानूनी रूप से मूल कागज़ के समान मान्य होते हैं और इन्हें सीधे शेयर किया जा सकता है। QR कोड द्वारा वेब फ़ॉर्म, वाई-फ़ाई पासवर्ड, वाउचर और PDF पुस्तिकाएँ बिना लंबा URL टाइप किए साझा की जा सकती हैं। लेकिन अज्ञात QR कोड स्कैन करके किसी भी पेमेंट ऐप में PIN दर्ज न करें।',
        en: 'Digital office workflows in India widely integrate verified platforms like DigiLocker alongside QR code distribution. Documents pulled from DigiLocker—such as Aadhaar, PAN, driving licenses, and academic certificates—carry the same legal validity as physical originals. QR codes let offices share registration forms, Wi-Fi access, or downloadable brochures instantaneously without typing long URLs. However, remember that scanning a QR code should never require entering a UPI PIN to receive money.',
        simpleHi: 'आजकल दफ़्तरों और सरकारी कामों में कागज़ की ओरिजिनल मार्कशीट या ड्राइविंग लाइसेंस साथ ढोने की ज़रूरत तेज़ी से कम हो रही है—**DigiLocker** में जारी दस्तावेज़ कानूनन असली कागज़ के बराबर मान्य होते हैं। इसी तरह **QR कोड** से लंबा लिंक टाइप किए बिना तुरंत फ़ॉर्म, Wi-Fi या PDF पुस्तिका शेयर की जा सकती है। पर एक सख्त सुरक्षा मंत्र हमेशा गाँठ बाँध लें: **UPI PIN हमेशा पैसे भेजने के लिए डाली जाती है, पैसे पाने के लिए कभी नहीं!** अगर कोई अनजान व्यक्ति QR स्कैन कराकर PIN डलवाए तो वह सीधे ठगी है।',
        simpleEn: 'Indian offices increasingly pair **DigiLocker** with **QR codes** to keep paperwork fast and verifiable. Official records fetched inside DigiLocker—Aadhaar, PAN, driving licenses, marksheets—carry the exact same legal weight as physical originals, while QR codes let people scan straight to a form, brochure, or Wi-Fi network without typing long URLs. Keep one rock-solid safety rule in mind at all times: scanning a QR code and entering your **UPI PIN** is strictly for *sending* money—you never enter a PIN to *receive* cash.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'DigiLocker: सुरक्षित क्लाउड वॉलेट जहाँ से सत्यापित डिजिटल प्रमाणपत्र सीधे साझा होते हैं।',
          en: 'DigiLocker: government-backed cloud wallet for legally valid digital certificates.',
        ),
        BilingualText(
          hi: 'QR कोड सुरक्षा नियम: UPI PIN केवल पैसे भेजने के लिए होता है, प्राप्त करने के लिए नहीं।',
          en: 'QR Safety: UPI PINs are only entered to send money—never to receive funds.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'OCR', en: 'OCR (Optical Character Recognition)'),
      definition: BilingualText(
        hi: 'स्कैन की गई इमेज या PDF के अक्षरों को संपादन-योग्य डिजिटल टेक्स्ट में बदलने की तकनीक।',
        en: 'Technology that extracts editable, searchable text from scanned documents or photos.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'PDF', en: 'PDF (Portable Document Format)'),
      definition: BilingualText(
        hi: 'ऐसा फ़ाइल फ़ॉर्मैट जो हर कंप्यूटर और मोबाइल पर समान फ़ॉन्ट व लेआउट में खुलता है।',
        en: 'File format preserving exact formatting, fonts, and layout across all platforms.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रेडैक्शन (Redaction)', en: 'Redaction'),
      definition: BilingualText(
        hi: 'दस्तावेज़ साझा करने से पहले संवेदनशील जानकारी को स्थायी रूप से मिटाकर छिपाने की प्रक्रिया।',
        en: 'Permanently removing confidential data from a document prior to distribution.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डिजिटल सिग्नेचर (DSC)', en: 'Digital Signature'),
      definition: BilingualText(
        hi: 'क्रिप्टोग्राफ़िक सर्टिफिकेट आधारित हस्ताक्षर जो पहचान और दस्तावेज़ की अखंडता प्रमाणित करता है।',
        en: 'Cryptographic signature verifying signer identity and ensuring tamper detection.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'PDF/A', en: 'PDF/A'),
      definition: BilingualText(
        hi: 'दीर्घकालिक सुरक्षित अभिलेखागार (Archiving) के लिए मानकीकृत PDF प्रारूप।',
        en: 'ISO-standardized PDF format built for reliable long-term digital archiving.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'क्लिपबोर्ड हिस्ट्री', en: 'Clipboard History'),
      definition: BilingualText(
        hi: 'Windows में `Win + V` द्वारा हाल ही में कॉपी किए गए कई आइटम देखने और पिन करने की सुविधा।',
        en: 'Windows feature (`Win + V`) storing multiple recent copied items and pinned snippets.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'नेटिकेट (Netiquette)', en: 'Netiquette'),
      definition: BilingualText(
        hi: 'ईमेल, चैट और ऑनलाइन मीटिंग में पालन किए जाने वाले पेशेवर डिजिटल शिष्टाचार के नियम।',
        en: 'Professional manners and standards for email, chat, and virtual meetings.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'BCC', en: 'BCC (Blind Carbon Copy)'),
      definition: BilingualText(
        hi: 'ईमेल का वह क्षेत्र जहाँ रखे गए प्राप्तकर्ताओं के पते अन्य प्राप्तकर्ताओं को दिखाई नहीं देते।',
        en: 'Email field hiding recipient addresses from all other recipients on the message.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'e-Signature बनाम Digital Signature में अंतर',
        en: 'Electronic Signature (e-Sign) vs Digital Signature',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'e-Signature (सामान्य)', en: 'Electronic Signature'),
        BilingualText(hi: 'Digital Signature (DSC/PKI)', en: 'Digital Signature'),
      ],
      rows: [
        [
          BilingualText(hi: 'आधार तकनीक', en: 'Underlying Method'),
          BilingualText(hi: 'छवि, ड्रॉ या टाइप किया नाम', en: 'Image, drawn mark, or typed name'),
          BilingualText(hi: 'PKI क्रिप्टोग्राफ़ी और CA सर्टिफिकेट', en: 'PKI cryptography & CA certificate'),
        ],
        [
          BilingualText(hi: 'छेड़छाड़ जाँच', en: 'Tamper Detection'),
          BilingualText(hi: 'नहीं (सरल परिवर्तन संभव)', en: 'None built-in'),
          BilingualText(hi: 'हाँ (तुरंत अमान्य दिखता है)', en: 'Yes (mathematically detected)'),
        ],
        [
          BilingualText(hi: 'प्रमुख उपयोग', en: 'Typical Use'),
          BilingualText(hi: 'आंतरिक अनुमति, साधारण फ़ॉर्म', en: 'Internal approvals, simple forms'),
          BilingualText(hi: 'टेंडर, GST, कानूनी अनुबंध', en: 'Gov tenders, GST, legal contracts'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'प्रमुख वीडियो कॉन्फ्रेंसिंग प्लेटफॉर्म की तुलना',
        en: 'Comparison of Popular Video Conferencing Platforms',
      ),
      headers: [
        BilingualText(hi: 'प्लेटफॉर्म', en: 'Platform'),
        BilingualText(hi: 'मुख्य विशेषता', en: 'Key Strength'),
        BilingualText(hi: 'प्रमुख उपयोग', en: 'Best Suited For'),
      ],
      rows: [
        [
          BilingualText(hi: 'Google Meet', en: 'Google Meet'),
          BilingualText(hi: 'ब्राउज़र-आधारित, Gmail से जुड़ा', en: 'Zero install, Gmail integration'),
          BilingualText(hi: 'त्वरित कॉल, ऑनलाइन कक्षाएँ', en: 'Quick calls, education'),
        ],
        [
          BilingualText(hi: 'Zoom', en: 'Zoom'),
          BilingualText(hi: 'ब्रेकआउट रूम व वेबिनार टूल', en: 'Breakout rooms & webinars'),
          BilingualText(hi: 'प्रशिक्षण, बड़े सेमिनार', en: 'Workshops, large webinars'),
        ],
        [
          BilingualText(hi: 'Microsoft Teams', en: 'Microsoft Teams'),
          BilingualText(hi: 'MS 365 फ़ाइलें व चैनल चैट', en: 'Deep MS 365 & channel hub'),
          BilingualText(hi: 'कॉर्पोरेट ऑफिस सहयोग', en: 'Enterprise team workspace'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'पेपरलेस दस्तावेज़ ऑटोमेशन वर्कफ़्लो',
        en: 'Paperless Document Automation Workflow',
      ),
      ascii: '''[ Printed Form / Paper ]
         |
   ( Scan 300 DPI )
         |
  [ OCR Engine ] ---> Editable Text / Searchable PDF
         |
  [ Annotate & e-Sign ] ---> [ Password / Compress ]
         |
  [ Cloud Archive (Google Drive / OneDrive) ]''',
      caption: BilingualText(
        hi: 'कागज़ी दस्तावेज़ को स्कैन, OCR, डिजिटल साइन और कंप्रेस करके सुरक्षित क्लाउड आर्काइव तक पहुँचाने की प्रक्रिया।',
        en: 'End-to-end digitization pipeline from physical paper to signed, searchable cloud archiving.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'डिजिटल फ़ॉर्म से ऑटोमेटेड रिपोर्टिंग पाइपलाइन',
        en: 'Digital Form to Automated Reporting Pipeline',
      ),
      ascii: '''[ Google / MS Form ]  <--- (QR Code / Share Link)
         |
  ( Auto-Submit Entry )
         |
[ Live Spreadsheet ] ---> [ Summary Charts & Filters ]
         |
  [ PDF Status Report ] ---> [ Email Distribution ]''',
      caption: BilingualText(
        hi: 'डिजिटल फ़ॉर्म द्वारा एकत्र डेटा बिना दोबारा टाइपिंग के सीधे स्प्रेडशीट व चार्ट में बदल जाता है।',
        en: 'Responses submitted via link or QR feed directly into live sheets, charts, and PDF summaries.',
      ),
    ),
  ],
  shortcuts: [
    'Windows + V : क्लिपबोर्ड हिस्ट्री खोलें और महत्वपूर्ण टेक्स्ट को Pin करें',
    'Windows + . (Period) : इमोजी और विशेष चिह्न (₹, ©, ™, °) पैनल खोलें',
    'Windows + Shift + S : स्क्रीन के किसी भाग का स्निप/स्क्रीनशॉट सीधे क्लिपबोर्ड में लें',
    'Ctrl + Shift + M (Google Meet/Teams) : कॉल में माइक तुरंत Mute/Unmute करें (Meet: Ctrl + D)',
    'Ctrl + E (Google Meet) : मीटिंग में कैमरा चालू/बंद करें (Zoom: Alt + V)',
    'Alt + A (Zoom) : ज़ूम मीटिंग में ऑडियो Mute/Unmute करें',
    'Ctrl + P → Save as PDF : किसी भी वेब पेज या दस्तावेज़ को PDF में बदलें',
    'Ctrl + F (PDF Reader/Browser) : खोजने योग्य PDF या पेज में तुरंत शब्द खोजें',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'पेपरलेस ऑफिस लागत, स्थान और समय बचाता है तथा तेज़ सर्च व सुरक्षित बैकअप संभव करता है।',
      en: 'Paperless workflows cut costs, save space, enable instant search, and simplify backups.',
    ),
    BilingualText(
      hi: 'OCR तकनीक स्कैन्ड छवि वाले अक्षरों को संपादन-योग्य व खोजने योग्य टेक्स्ट में बदलती है।',
      en: 'OCR converts scanned document images into selectable, searchable digital text.',
    ),
    BilingualText(
      hi: 'Merge, Split, Compress, Annotate और Redact आधुनिक PDF प्रबंधन के मुख्य कार्य हैं।',
      en: 'Merge, Split, Compress, Annotate, and Redact form the core PDF toolkit.',
    ),
    BilingualText(
      hi: 'Google Forms और MS Forms बिना मैनुअल डेटा एंट्री के सीधे स्प्रेडशीट में डेटा एकत्र करते हैं।',
      en: 'Digital forms eliminate manual retyping by streaming responses into live spreadsheets.',
    ),
    BilingualText(
      hi: 'e-Signature सुविधाजनक अनुमोदन देता है जबकि डिजिटल सिग्नेचर (DSC) क्रिप्टोग्राफ़िक सत्यापन देता है।',
      en: 'e-Signatures offer convenience; PKI Digital Signatures guarantee identity and integrity.',
    ),
    BilingualText(
      hi: 'Windows + V क्लिपबोर्ड हिस्ट्री और ईमेल टेम्पलेट्स दैनिक टाइपिंग समय को बहुत घटाते हैं।',
      en: 'Clipboard history (`Win + V`) and email templates accelerate repetitive office tasks.',
    ),
    BilingualText(
      hi: 'वीडियो कॉन्फ्रेंसिंग में Mute अनुशासन, Selective Screen Share और पूर्व अनुमति अनिवार्य शिष्टाचार हैं।',
      en: 'Mute discipline, selective screen sharing, and recording consent define video etiquette.',
    ),
    BilingualText(
      hi: 'सामूहिक ईमेल में गोपनीयता हेतु BCC और DigiLocker द्वारा प्रमाणित दस्तावेज़ साझा करना सर्वोत्तम अभ्यास है।',
      en: 'Use BCC for bulk emails and DigiLocker for verified digital document sharing.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_9_p1',
      title: BilingualText(
        hi: 'Google Drive द्वारा स्कैन्ड पृष्ठ का OCR और PDF संयोजन अभ्यास',
        en: 'OCR Extraction via Google Drive & PDF Packet Workflow',
      ),
      objective: BilingualText(
        hi: 'किसी स्कैन्ड नोटिस या छपे हुए पृष्ठ की फोटो से OCR द्वारा टेक्स्ट निकालकर Word/Docs में सुधारना और PDF एक्सपोर्ट करना।',
        en: 'Extract editable text from a photographed notice using OCR, proofread it, and export a polished PDF.',
      ),
      toolName: 'Google Drive / Google Docs & PDF Viewer',
      duration: '25 Minutes',
      steps: [
        BilingualText(
          hi: 'किसी साफ़ मुद्रित पैराग्राफ़ की सीधी, अच्छी रोशनी वाली फोटो लें (या स्कैन्ड इमेज चुनें)।',
          en: 'Capture a crisp, straight, well-lit photo of a printed paragraph or select a sample scan.',
        ),
        BilingualText(
          hi: 'उस इमेज को Google Drive में अपलोड करें।',
          en: 'Upload the image file to your Google Drive folder.',
        ),
        BilingualText(
          hi: 'इमेज पर राइट-क्लिक करें (तीन बिंदुओं पर) → Open with → Google Docs चुनें।',
          en: 'Click the file menu → Open with → Google Docs to trigger automatic OCR.',
        ),
        BilingualText(
          hi: 'नई खुली Docs फ़ाइल में छवि के नीचे बने टेक्स्ट की मूल कागज़ से मिलान कर प्रूफ़-रीडिंग करें।',
          en: 'Compare the extracted text below the image against the original and fix any OCR typos.',
        ),
        BilingualText(
          hi: 'छवि को हटाकर स्वच्छ शीर्षक व फ़ॉर्मैटिंग लागू करें और File → Download → PDF Document चुनें।',
          en: 'Delete the raw photo, format headings cleanly, and export via File → Download → PDF Document.',
        ),
        BilingualText(
          hi: 'बनी हुई PDF खोलकर `Ctrl + F` से एक शब्द खोजकर पुष्टि करें कि PDF अब Searchable है।',
          en: 'Open the resulting PDF and press `Ctrl + F` to verify it is fully searchable.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'मूल छवि से निर्मित एक त्रुटि-मुक्त, सुव्यवस्थित और Searchable PDF दस्तावेज़।',
        en: 'A clean, proofread, and fully searchable PDF converted from a scanned image.',
      ),
    ),
    PracticalTask(
      id: 'dca_9_p2',
      title: BilingualText(
        hi: 'Google Forms द्वारा ऑनलाइन छात्र पंजीकरण फ़ॉर्म और लाइव शीट बनाना',
        en: 'Building an Online Registration Form Linked to a Live Sheet',
      ),
      objective: BilingualText(
        hi: 'डेटा वैलिडेशन और लाइव स्प्रेडशीट लिंकिंग के साथ एक डिजिटल पंजीकरण फ़ॉर्म तैयार करना।',
        en: 'Create a validated digital registration form connected automatically to a response spreadsheet.',
      ),
      toolName: 'Google Forms & Google Sheets',
      duration: '25 Minutes',
      steps: [
        BilingualText(
          hi: 'Google Forms खोलकर "Blank form" चुनें और शीर्षक `DCA Workshop Registration` रखें।',
          en: 'Open Google Forms, start a blank form, and title it `DCA Workshop Registration`.',
        ),
        BilingualText(
          hi: 'फ़ील्ड जोड़ें: Full Name (Short Answer, Required), Email (Text validation: Email), Mobile Number (10 digits), और Course Batch (Dropdown)।',
          en: 'Add fields: Full Name (Short Answer, Required), Email (email validation), Mobile (10-digit regex/length), and Batch (Dropdown).',
        ),
        BilingualText(
          hi: 'Rating या Feedback के लिए Multiple Choice प्रश्न जोड़ें।',
          en: 'Add a Multiple Choice question asking preferred session timing.',
        ),
        BilingualText(
          hi: 'Responses टैब खोलकर "Link to Sheets" पर क्लिक करें और नई रिस्पॉन्स शीट बनाएँ।',
          en: 'Go to the Responses tab and click "Link to Sheets" to create a live linked workbook.',
        ),
        BilingualText(
          hi: 'Preview (आँख चिह्न) खोलकर स्वयं 3 अलग-अलग परीक्षण प्रविष्टियाँ जमा करें।',
          en: 'Open Preview mode and submit 3 test entries to test validation rules.',
        ),
        BilingualText(
          hi: 'लिंक की गई Google Sheet और Responses टैब के स्वतः बने चार्ट्स का सत्यापन करें।',
          en: 'Inspect the populated Google Sheet rows and automatic summary pie/bar charts.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'वैलिडेशन युक्त कार्यशील डिजिटल फ़ॉर्म, 3 रिकॉर्ड वाली लाइव Google Sheet और सारांश चार्ट।',
        en: 'A validated digital form, linked live Google Sheet with 3 entries, and auto-generated charts.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'किसी PDF में किसी व्यक्ति का आधार नंबर छुपाने के लिए उसके ऊपर काला आयत (Black Shape) खींच देना सुरक्षित क्यों नहीं है?',
        en: 'Why is simply drawing a black rectangle over an ID number in a PDF unsafe for privacy?',
      ),
      answer: BilingualText(
        hi: 'क्योंकि केवल काला आकार ऊपर लगाने से नीचे की मूल टेक्स्ट परत PDF फ़ाइल में मौज़ूद रहती है—कोई भी उसे कॉपी-पेस्ट या `Ctrl + F` से पढ़ सकता है। गोपनीय डेटा को स्थायी रूप से हटाने के लिए हमेशा समर्पित Redaction टूल का प्रयोग करना चाहिए।',
        en: 'A surface rectangle merely covers the visual display; the underlying text layer remains embedded inside the PDF and can be copied or searched. Always use a true Redaction tool that permanently purges the selected text data.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक कंपनी 50 ग्राहकों को एक साथ एक सूचना ईमेल भेजना चाहती है पर नहीं चाहती कि ग्राहक एक-दूसरे का ईमेल पता देखें। वह क्या करेगी?',
        en: 'A company wants to email 50 clients simultaneously without letting them see each other\'s addresses. How should it send the email?',
      ),
      answer: BilingualText(
        hi: 'सभी 50 ग्राहकों के ईमेल पतों को `BCC` (Blind Carbon Copy) फ़ील्ड में रखा जाएगा और `To` फ़ील्ड में स्वयं प्रेषक का आधिकारिक पता डाला जाएगा। इससे प्रत्येक ग्राहक की गोपनीयता बनी रहेगी और अनचाहे Reply All से बचाव होगा।',
        en: 'Place all 50 client email addresses inside the `BCC` (Blind Carbon Copy) field and put the company\'s own address in the `To` field. This preserves recipient privacy and prevents disruptive Reply All chains.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'ऑनलाइन वीडियो इंटरव्यू या ऑफिस प्रेजेंटेशन देते समय स्क्रीन शेयर करने से पहले कौन-सी 3 जाँच करनी चाहिए?',
        en: 'Name three essential checks to perform before sharing your screen during an online interview or presentation.',
      ),
      answer: BilingualText(
        hi: '(1) निजी चैट, बैंकिंग टैब और डेस्कटॉप नोटिफिकेशन (Do Not Disturb) बंद करें। (2) पूरी स्क्रीन (Entire Screen) के बजाय केवल आवश्यक विंडो/प्रेजेंटेशन शेयर करें। (3) पहले से स्लाइड/दस्तावेज़ खोलकर ज़ूम स्तर सही सेट रखें ताकि दर्शकों को स्पष्ट दिखे।',
        en: '(1) Close personal tabs/chats and turn on Do Not Disturb notifications. (2) Share only the specific application window rather than your entire desktop. (3) Pre-open slides/documents at a readable zoom level.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_9_q1',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'OCR का पूर्ण रूप क्या है?',
        en: 'What is the full form of OCR?',
      ),
      options: [
        BilingualText(hi: 'Optical Character Recognition', en: 'Optical Character Recognition'),
        BilingualText(hi: 'Online Code Reader', en: 'Online Code Reader'),
        BilingualText(hi: 'Office Computer Reset', en: 'Office Computer Reset'),
        BilingualText(hi: 'Output Control Register', en: 'Output Control Register'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'OCR स्कैन किए गए चित्र या पृष्ठ से डिजिटल संपादन-योग्य टेक्स्ट पहचानने की तकनीक है।',
        en: 'OCR stands for Optical Character Recognition, converting printed images into editable text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q2',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PDF का पूर्ण रूप क्या है?',
        en: 'What does PDF stand for?',
      ),
      options: [
        BilingualText(hi: 'Personal Data File', en: 'Personal Data File'),
        BilingualText(hi: 'Portable Document Format', en: 'Portable Document Format'),
        BilingualText(hi: 'Printed Design Folder', en: 'Printed Design Folder'),
        BilingualText(hi: 'Public Digital Form', en: 'Public Digital Form'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'PDF (Portable Document Format) सभी ऑपरेटिंग सिस्टम पर एक समान लेआउट प्रदर्शित करता है।',
        en: 'PDF stands for Portable Document Format, guaranteeing identical display across devices.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q3',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कई अलग-अलग PDF फ़ाइलों को जोड़कर एक सिंगल PDF बनाने की प्रक्रिया क्या कहलाती है?',
        en: 'Combining several separate PDF files into one single PDF document is called:',
      ),
      options: [
        BilingualText(hi: 'Split', en: 'Split'),
        BilingualText(hi: 'Compress', en: 'Compress'),
        BilingualText(hi: 'Merge', en: 'Merge'),
        BilingualText(hi: 'Redact', en: 'Redact'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Merge दो या अधिक PDF को एक क्रमबद्ध दस्तावेज़ में जोड़ता है।',
        en: 'Merging combines multiple PDFs into one unified sequential file.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q4',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'बड़ी PDF फ़ाइल का आकार (MB से KB) घटाने के लिए कौन-सा विकल्प प्रयुक्त होता है?',
        en: 'Which PDF action reduces file size (e.g., from MB to KB) for email or portal uploads?',
      ),
      options: [
        BilingualText(hi: 'Compress', en: 'Compress'),
        BilingualText(hi: 'Merge', en: 'Merge'),
        BilingualText(hi: 'Rotate', en: 'Rotate'),
        BilingualText(hi: 'Highlight', en: 'Highlight'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Compress टूल चित्रों और अतिरिक्त मेटाडेटा को ऑप्टिमाइज़ कर फ़ाइल का आकार छोटा करता है।',
        en: 'Compression optimizes embedded images and streams to shrink overall file size.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q5',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'साझा करने से पहले किसी PDF से संवेदनशील जानकारी स्थायी रूप से हटाने की क्रिया है:',
        en: 'Permanently removing confidential text or numbers from a PDF before sharing is called:',
      ),
      options: [
        BilingualText(hi: 'Annotation', en: 'Annotation'),
        BilingualText(hi: 'Bookmarking', en: 'Bookmarking'),
        BilingualText(hi: 'Pagination', en: 'Pagination'),
        BilingualText(hi: 'Redaction', en: 'Redaction'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Redaction संवेदनशील टेक्स्ट परत को स्थायी रूप से मिटा देता है ताकि कोई उसे कॉपी न कर सके।',
        en: 'Redaction permanently strips selected text and metadata from the PDF file.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q6',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'दीर्घकालिक कानूनी और सरकारी आर्काइविंग के लिए PDF का कौन-सा मानक बनाया गया है?',
        en: 'Which PDF standard is designed specifically for long-term digital archiving?',
      ),
      options: [
        BilingualText(hi: 'PDF/X', en: 'PDF/X'),
        BilingualText(hi: 'PDF/A', en: 'PDF/A'),
        BilingualText(hi: 'PDF/G', en: 'PDF/G'),
        BilingualText(hi: 'PDF/M', en: 'PDF/M'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'PDF/A में सभी फ़ॉन्ट एम्बेड होते हैं जिससे भविष्य में भी फ़ाइल हूबहू खुलती है।',
        en: 'PDF/A embeds fonts and resources to ensure future readability across decades.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q7',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows 10/11 में क्लिपबोर्ड हिस्ट्री खोलने की शॉर्टकट कुंजी कौन-सी है?',
        en: 'Which keyboard shortcut opens Clipboard History in Windows 10 and 11?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + V', en: 'Ctrl + V'),
        BilingualText(hi: 'Alt + V', en: 'Alt + V'),
        BilingualText(hi: 'Windows + V', en: 'Windows + V'),
        BilingualText(hi: 'Shift + V', en: 'Shift + V'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`Windows + V` हाल ही में कॉपी किए गए 25 आइटम दिखाता है और उन्हें पिन करने की सुविधा देता है।',
        en: '`Windows + V` opens Clipboard History, storing up to 25 recent copied items.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q8',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भारत में डिजिटल सिग्नेचर और इलेक्ट्रॉनिक रिकॉर्ड को कानूनी मान्यता किस अधिनियम से मिलती है?',
        en: 'Which Indian law grants legal validity to digital signatures and electronic records?',
      ),
      options: [
        BilingualText(hi: 'IT Act 2000', en: 'IT Act 2000'),
        BilingualText(hi: 'Motor Vehicles Act', en: 'Motor Vehicles Act'),
        BilingualText(hi: 'Factories Act', en: 'Factories Act'),
        BilingualText(hi: 'Stamp Act 1899', en: 'Stamp Act 1899'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Information Technology Act, 2000 भारत में ई-रिकॉर्ड और डिजिटल सिग्नेचर को कानूनी दर्जा देता है।',
        en: 'The Information Technology Act 2000 recognizes electronic records and digital signatures.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q9',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Google Forms पर एकत्र की गई सभी प्रतिक्रियाएँ (Responses) स्वचालित रूप से किसमें जोड़ी जा सकती हैं?',
        en: 'Responses collected in Google Forms can link automatically to which live spreadsheet tool?',
      ),
      options: [
        BilingualText(hi: 'Google Maps', en: 'Google Maps'),
        BilingualText(hi: 'Google Sheets', en: 'Google Sheets'),
        BilingualText(hi: 'Google Photos', en: 'Google Photos'),
        BilingualText(hi: 'Google Keep', en: 'Google Keep'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Google Forms सीधे Google Sheets से लिंक होकर हर नए फ़ॉर्म सबमिशन की पंक्ति स्वतः जोड़ता है।',
        en: 'Google Forms streams each submitted entry straight into a linked Google Sheet.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q10',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'अच्छे OCR परिणाम के लिए किसी कागज़ को कम से कम कितने DPI पर स्कैन करना चाहिए?',
        en: 'What is the recommended minimum scanning resolution for accurate OCR results?',
      ),
      options: [
        BilingualText(hi: '30 DPI', en: '30 DPI'),
        BilingualText(hi: '72 DPI', en: '72 DPI'),
        BilingualText(hi: '100 DPI', en: '100 DPI'),
        BilingualText(hi: '300 DPI', en: '300 DPI'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: '300 DPI (Dots Per Inch) या अधिक स्पष्ट स्कैन से अक्षर पहचानने की सटीकता बहुत अच्छी रहती है।',
        en: '300 DPI captures sharp character edges required for reliable OCR recognition.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q11',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सामूहिक ईमेल भेजते समय प्राप्तकर्ताओं के पतों को एक-दूसरे से छिपाने हेतु किस फ़ील्ड का उपयोग करें?',
        en: 'Which email field hides recipients\' email addresses from one another in bulk mail?',
      ),
      options: [
        BilingualText(hi: 'BCC', en: 'BCC'),
        BilingualText(hi: 'CC', en: 'CC'),
        BilingualText(hi: 'To', en: 'To'),
        BilingualText(hi: 'Subject', en: 'Subject'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'BCC (Blind Carbon Copy) में रखे गए सभी पते गोपनीय रहते हैं।',
        en: 'BCC (Blind Carbon Copy) keeps every recipient address hidden from other recipients.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q12',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ईमेल या चैट में पूरे वाक्य को CAPITAL LETTERS में लिखना क्या दर्शाता है?',
        en: 'In digital etiquette (netiquette), typing entire sentences in ALL CAPS is perceived as:',
      ),
      options: [
        BilingualText(hi: 'विनम्र निवेदन', en: 'Polite whisper'),
        BilingualText(hi: 'चिल्लाना या नाराज़गी', en: 'Shouting or aggression'),
        BilingualText(hi: 'फ़ॉन्ट त्रुटि', en: 'Font error'),
        BilingualText(hi: 'स्वचालित अनुवाद', en: 'Auto-translation'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'नेटिकेट के अनुसार पूरे संदेश को बड़े अक्षरों में लिखना चिल्लाने जैसा असभ्य माना जाता है।',
        en: 'Writing whole messages in uppercase is widely read as shouting and unprofessional.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q13',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में स्क्रीन के चुनिंदा हिस्से का तुरंत स्क्रीनशॉट लेने की शॉर्टकट कुंजी क्या है?',
        en: 'Which Windows shortcut lets you capture a selected screen region directly to the clipboard?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Shift + S', en: 'Ctrl + Shift + S'),
        BilingualText(hi: 'Alt + Shift + P', en: 'Alt + Shift + P'),
        BilingualText(hi: 'Windows + Shift + S', en: 'Windows + Shift + S'),
        BilingualText(hi: 'Windows + X', en: 'Windows + X'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`Windows + Shift + S` Snipping Tool ओवरले खोलता है जिससे चयनित भाग कॉपी होता है।',
        en: '`Windows + Shift + S` launches the Snipping overlay to copy any selected area.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q14',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑनलाइन मीटिंग में अनधिकृत लोगों को सीधे प्रवेश से रोकने के लिए कौन-सी सुविधा काम आती है?',
        en: 'Which video-meeting control prevents uninvited attendees from entering directly?',
      ),
      options: [
        BilingualText(hi: 'Waiting Room / Lobby', en: 'Waiting Room / Lobby'),
        BilingualText(hi: 'Full Screen Mode', en: 'Full Screen Mode'),
        BilingualText(hi: 'Auto-Caption', en: 'Auto-Caption'),
        BilingualText(hi: 'Speaker View', en: 'Speaker View'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Waiting Room या Lobby में होस्ट प्रत्येक व्यक्ति के नाम को देखकर ही प्रवेश देता है।',
        en: 'Waiting Rooms hold guests until the host explicitly verifies and admits them.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q15',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा मंच भारत सरकार द्वारा सत्यापित डिजिटल प्रमाणपत्र रखने के लिए बनाया गया है?',
        en: 'Which official Indian platform stores legally valid digital certificates like Aadhaar and marksheets?',
      ),
      options: [
        BilingualText(hi: 'DigiLocker', en: 'DigiLocker'),
        BilingualText(hi: 'WordPad Cloud', en: 'WordPad Cloud'),
        BilingualText(hi: 'Torrent Vault', en: 'Torrent Vault'),
        BilingualText(hi: 'Notepad Hub', en: 'Notepad Hub'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'DigiLocker में सीधे सरकारी विभागों से जारी प्रमाणपत्र मूल कागज़ के बराबर मान्य होते हैं।',
        en: 'DigiLocker issues authentic government-verified documents carrying legal equivalence.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q16',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Google Meet में माइक्रोफ़ोन Mute/Unmute करने की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut toggles microphone Mute/Unmute in Google Meet?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'),
        BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Google Meet में `Ctrl + D` माइक और `Ctrl + E` कैमरा टॉगल करता है।',
        en: 'In Google Meet, `Ctrl + D` toggles the microphone and `Ctrl + E` toggles the camera.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q17',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में `₹`, `©`, `™` और इमोजी डालने के लिए कौन-सा शॉर्टकट प्रयोग होता है?',
        en: 'Which shortcut opens the Windows emoji and special symbol picker (`₹`, `©`, `™`)?',
      ),
      options: [
        BilingualText(hi: 'Windows + . (Period)', en: 'Windows + . (Period)'),
        BilingualText(hi: 'Ctrl + .', en: 'Ctrl + .'),
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
        BilingualText(hi: 'Shift + Tab', en: 'Shift + Tab'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`Windows + .` (Period) या `Windows + ;` चिह्न व इमोजी पैनल तुरंत खोलता है।',
        en: '`Windows + .` (or `Windows + ;`) opens the built-in symbol and emoji picker.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q18',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'दस्तावेज़ की डिजिटल हस्ताक्षर (DSC) जांच में क्या प्रमाणित होता है?',
        en: 'What does a valid PKI Digital Signature (DSC) cryptographically verify?',
      ),
      options: [
        BilingualText(hi: 'केवल फ़ाइल का रंग', en: 'Only the document color'),
        BilingualText(hi: 'केवल इंटरनेट की गति', en: 'Only internet speed'),
        BilingualText(hi: 'हस्ताक्षरकर्ता की पहचान और छेड़छाड़-रहित अखंडता', en: 'Signer identity and tamper-proof integrity'),
        BilingualText(hi: 'प्रिंटर की स्याही स्तर', en: 'Printer toner level'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'डिजिटल सिग्नेचर साबित करता है कि फ़ाइल किसने साइन की और बाद में उसमें कोई बदलाव नहीं हुआ।',
        en: 'A Digital Signature proves both who signed the document and that it stayed unaltered.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q19',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑनलाइन फ़ॉर्म में गलत मोबाइल नंबर (जैसे 5 अंकों का) रोकने के लिए कौन-सा विकल्प काम आता है?',
        en: 'Which digital form feature prevents users from submitting invalid inputs like a 5-digit phone number?',
      ),
      options: [
        BilingualText(hi: 'Response Validation', en: 'Response Validation'),
        BilingualText(hi: 'Theme Color', en: 'Theme Color'),
        BilingualText(hi: 'Print Preview', en: 'Print Preview'),
        BilingualText(hi: 'Shuffle Options', en: 'Shuffle Options'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Response Validation नियमों (जैसे लंबाई, संख्या या ईमेल पैटर्न) द्वारा गलत एंट्री रोकता है।',
        en: 'Response Validation enforces length, number, or email rules before submission.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_q20',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पैसे प्राप्त करने के लिए किसी अनजान व्यक्ति द्वारा भेजा गया QR कोड स्कैन करके UPI PIN डालना चाहिए या नहीं?',
        en: 'To receive money, should you ever scan an unknown QR code and enter your UPI PIN?',
      ),
      options: [
        BilingualText(hi: 'हाँ, हमेशा', en: 'Yes, always'),
        BilingualText(hi: 'केवल रात में', en: 'Only at night'),
        BilingualText(hi: 'कदापि नहीं (PIN केवल पैसे भेजने पर लगता है)', en: 'Never (UPI PIN is only for sending money)'),
        BilingualText(hi: 'केवल बड़ी राशि पर', en: 'Only for large amounts'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'UPI में पैसे पाने के लिए कभी PIN नहीं डालना पड़ता; यह एक आम ठगी का तरीका है।',
        en: 'Receiving funds never requires a UPI PIN; such requests are fraudulent.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_9_fb1',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'भौतिक कागज़ को स्कैन करके डिजिटल व खोजने योग्य फ़ाइलों से बदलने की अवधारणा ______ ऑफिस कहलाती है।',
        en: 'Replacing physical paper files with searchable digital archives is called the ______ office.',
      ),
      acceptedAnswers: ['paperless'],
      explanation: BilingualText(
        hi: 'Paperless ऑफिस में डिजिटल दस्तावेज़, क्लाउड स्टोरेज और ई-अनुमोदन का उपयोग होता है।',
        en: 'A paperless office relies on digital storage, PDFs, and electronic approvals.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb2',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बड़ी PDF से केवल कुछ चुनिंदा पेज अलग करने की प्रक्रिया ______ कहलाती है।',
        en: 'Extracting selected pages out of a larger PDF file is called ______.',
      ),
      acceptedAnswers: ['split', 'splitting'],
      explanation: BilingualText(
        hi: 'Split टूल एक बड़ी PDF को छोटे भागों या विशिष्ट पृष्ठों में विभाजित करता है।',
        en: 'Splitting divides a multi-page PDF into smaller files or individual pages.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb3',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डिजिटल संचार में पालन किए जाने वाले ऑनलाइन शिष्टाचार को ______ कहा जाता है।',
        en: 'Polite and professional behavior in online emails, chats, and meetings is called ______.',
      ),
      acceptedAnswers: ['netiquette', 'digital etiquette'],
      explanation: BilingualText(
        hi: 'Network + Etiquette से बना शब्द Netiquette ऑनलाइन व्यवहार के नियम तय करता है।',
        en: 'Netiquette defines courteous standards for digital communication.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb4',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows क्लिपबोर्ड हिस्ट्री अधिकतम ______ हाल ही में कॉपी किए गए आइटम सहेजती है।',
        en: 'Windows Clipboard History stores up to ______ recently copied items.',
      ),
      acceptedAnswers: ['25', 'twenty five', 'twenty-five'],
      explanation: BilingualText(
        hi: 'Windows 10/11 क्लिपबोर्ड हिस्ट्री अंतिम 25 टेक्स्ट व इमेज आइटम रखती है।',
        en: 'Windows keeps a rolling history of the 25 latest copied text/image items.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb5',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'छुट्टी पर होने के दौरान आने वाले ईमेल का स्वतः उत्तर भेजने वाली सेटिंग ______ कहलाती है।',
        en: 'An automated email reply sent while you are on leave is called a ______ responder or out-of-office reply.',
      ),
      acceptedAnswers: ['vacation', 'auto', 'auto-reply', 'out of office'],
      explanation: BilingualText(
        hi: 'Gmail में Vacation Responder और Outlook में Automatic Replies इसे नियंत्रित करते हैं।',
        en: 'Vacation Responder / Out-of-Office auto-replies inform senders of your absence.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb6',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'PDF में किसी शब्द या पैराग्राफ को खोजने के लिए कीबोर्ड शॉर्टकट ______ दबाते हैं।',
        en: 'To search for text inside a searchable PDF, press ______.',
      ),
      acceptedAnswers: ['ctrl+f', 'ctrl + f'],
      explanation: BilingualText(
        hi: '`Ctrl + F` लगभग सभी PDF रीडर और ब्राउज़र में Find बॉक्स खोलता है।',
        en: '`Ctrl + F` opens the Find search box in PDF viewers and browsers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb7',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Google Forms में किसी प्रश्न को बिना भरे सबमिट न करने देने हेतु ______ विकल्प चालू किया जाता है।',
        en: 'In Google Forms, toggling ______ prevents users from submitting without answering a question.',
      ),
      acceptedAnswers: ['required'],
      explanation: BilingualText(
        hi: 'Required चालू करने पर प्रश्न के आगे लाल तारांकन (*) दिखता है और उत्तर अनिवार्य हो जाता है।',
        en: 'Marking a field Required adds a red asterisk (*) and blocks blank submissions.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb8',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ईमेल में `BCC` का पूर्ण रूप Blind Carbon ______ है।',
        en: 'In email addressing, `BCC` stands for Blind Carbon ______.',
      ),
      acceptedAnswers: ['copy'],
      explanation: BilingualText(
        hi: 'BCC का अर्थ Blind Carbon Copy है जो प्राप्तकर्ताओं की सूची छिपाता है।',
        en: 'BCC stands for Blind Carbon Copy, keeping recipient lists confidential.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb9',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बिना लंबा URL टाइप किए मोबाइल कैमरे से सीधे फ़ॉर्म या लिंक खोलने वाला चौकोर कोड ______ कोड कहलाता है।',
        en: 'A scannable square barcode that opens a web link or form directly on phones is a ______ code.',
      ),
      acceptedAnswers: ['qr', 'qr code'],
      explanation: BilingualText(
        hi: 'QR (Quick Response) कोड लिंक, भुगतान या Wi-Fi विवरण तुरंत स्कैन करने में काम आता है।',
        en: 'A QR (Quick Response) code encodes links or data for instant smartphone scanning.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_fb10',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'PDF दस्तावेज़ पर डिजिटल रूप से हाईलाइट, स्टिकी नोट या टिप्पणी जोड़ने को PDF ______ कहते हैं।',
        en: 'Adding highlights, sticky notes, or markup comments onto a PDF is called ______.',
      ),
      acceptedAnswers: ['annotation', 'annotating'],
      explanation: BilingualText(
        hi: 'Annotation की मदद से बिना प्रिंट निकाले दस्तावेज़ की समीक्षा की जाती है।',
        en: 'Annotation enables paperless review directly inside a PDF viewer.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_9_tf1',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'सामान्य स्कैन्ड PDF को बिना OCR चलाए सीधे Microsoft Word की तरह एडिट और सर्च किया जा सकता है।',
        en: 'A flat scanned image PDF is automatically searchable and editable without running OCR.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। स्कैन्ड PDF में टेक्स्ट एक चित्र होता है; खोजने व बदलने हेतु OCR आवश्यक है।',
        en: 'False. Scanned PDFs store images of pages; OCR is needed to produce editable text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf2',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'किसी संवेदनशील PDF टेक्स्ट पर केवल काला आयत खींच देना सुरक्षित Redaction माना जाता है।',
        en: 'Drawing a plain black box over sensitive words in a PDF is considered secure redaction.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। नीचे का टेक्स्ट फिर भी कॉपी किया जा सकता है; सही Redaction टूल उपयोग करना चाहिए।',
        en: 'False. Underlying text remains recoverable unless purged with a dedicated redaction tool.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf3',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'OCR द्वारा निकाले गए टेक्स्ट में संख्याओं, तारीखों और राशियों की प्रूफ़-रीडिंग करना आवश्यक होता है।',
        en: 'Proofreading numbers, dates, and amounts after running OCR is essential.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। OCR कभी-कभी `0` को `O` या `1` को `l` समझ सकता है।',
        en: 'True. OCR can confuse similar glyphs like `0`/`O` or `1`/`l`, so proofreading is vital.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf4',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ऑनलाइन मीटिंग में दूसरों के बोलते समय अपना माइक्रोफ़ोन Mute रखना अच्छा शिष्टाचार है।',
        en: 'Keeping your microphone muted while others speak is good video-meeting etiquette.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। इससे पृष्ठभूमि का शोर व इको मीटिंग में बाधा नहीं डालते।',
        en: 'True. Muting prevents background noise and echo from disrupting speakers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf5',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'किसी वीडियो कॉल को बिना अन्य प्रतिभागियों को बताए गुप्त रूप से रिकॉर्ड करना उचित अभ्यास है।',
        en: 'Secretly recording a video meeting without informing participants is good office etiquette.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। रिकॉर्डिंग शुरू करने से पहले प्रतिभागियों की सूचना और अनुमति लेना अनिवार्य शिष्टाचार है।',
        en: 'False. Always notify attendees and obtain consent prior to recording.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf6',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Windows + V क्लिपबोर्ड हिस्ट्री में बार-बार काम आने वाले संदेशों को Pin किया जा सकता है।',
        en: 'Frequently reused text snippets can be pinned permanently inside Windows Clipboard History.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। Pin किए गए आइटम पीसी रीस्टार्ट होने के बाद भी सुरक्षित रहते हैं।',
        en: 'True. Pinned items survive clearing history and system restarts.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf7',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Google Forms से एकत्रित डेटा देखने के लिए हर उत्तर को कागज़ से दोबारा Excel में टाइप करना पड़ता है।',
        en: 'Google Forms responses must be manually retyped row by row into spreadsheets.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। प्रतिक्रियाएँ सीधे लाइव Google Sheet में स्वतः जुड़ती हैं।',
        en: 'False. Entries populate linked Google Sheets automatically in real time.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf8',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'DigiLocker से प्राप्त प्रमाणपत्र IT Act के अंतर्गत मूल दस्तावेज़ के बराबर मान्य होते हैं।',
        en: 'Issued certificates in DigiLocker hold legal equivalence to physical originals in India.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। DigiLocker भारत सरकार का अधिकृत डिजिटल दस्तावेज़ वॉलेट है।',
        en: 'True. DigiLocker issued documents are legally equivalent to original paper certificates.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf9',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'मीटिंग में निजी चैट और सूचनाओं को छिपाने के लिए पूरी स्क्रीन शेयर करने के बजाय केवल एक विंडो शेयर करना बेहतर है।',
        en: 'Sharing a single app window instead of your entire screen helps keep private notifications hidden.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। विंडो शेयरिंग से केवल चयनित प्रस्तुति ही दर्शकों को दिखती है।',
        en: 'True. Selective window sharing prevents exposing unrelated tabs or pop-ups.',
      ),
    ),
    ExamQuestion(
      id: 'dca_9_tf10',
      courseId: 'dca',
      chapterId: 'dca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'PDF/A मानक मुख्य रूप से गेम ग्राफ़िक्स बनाने के लिए उपयोग होता है।',
        en: 'The PDF/A standard is designed primarily for creating 3D video game graphics.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। PDF/A दीर्घकालिक सुरक्षित दस्तावेज़ अभिलेखागार (Archiving) के लिए है।',
        en: 'False. PDF/A is strictly for long-term digital document archiving.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'पेपरलेस ऑफिस के कोई दो मुख्य लाभ लिखिए।',
        en: 'Write any two key advantages of a paperless office.',
      ),
      answer: BilingualText(
        hi: '(1) कागज़, स्याही व भौतिक अलमारियों की लागत बचती है। (2) किसी भी पुरानी फ़ाइल या रसीद को सेकंडों में खोजा जा सकता है और क्लाउड बैकअप से वह सुरक्षित रहती है।',
        en: '(1) Cuts paper, toner, and physical storage expenses. (2) Enables instant digital searching and reliable cloud backup protection.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'OCR तकनीक क्या है? इसके दो व्यावहारिक उपयोग बताइए।',
        en: 'What is OCR technology? Give two practical office uses.',
      ),
      answer: BilingualText(
        hi: 'OCR (Optical Character Recognition) छपे या स्कैन्ड चित्र के अक्षरों को संपादन-योग्य टेक्स्ट में बदलता है। उपयोग: (1) पुराने कागज़ी अनुबंधों को Searchable PDF बनाना। (2) रसीदों या फॉर्म से टेक्स्ट स्वतः निकालना।',
        en: 'OCR turns scanned images of text into editable digital text. Uses: (1) turning printed archives into searchable PDFs, (2) extracting text from receipts and forms.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'PDF में Merge और Split के बीच क्या अंतर है?',
        en: 'Differentiate between Merge and Split in PDF workflows.',
      ),
      answer: BilingualText(
        hi: 'Merge कई अलग-अलग PDF फ़ाइलों को जोड़कर एक सिंगल फ़ाइल बनाता है। Split एक बड़ी PDF से चुनिंदा पेज अलग करके नई छोटी फ़ाइलें बनाता है।',
        en: 'Merge combines multiple PDFs into one file; Split divides a large PDF into separate files or selected page ranges.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'PDF Redaction क्या होता है?',
        en: 'What is PDF Redaction?',
      ),
      answer: BilingualText(
        hi: 'किसी दस्तावेज़ को बाहरी व्यक्ति से साझा करने से पहले संवेदनशील जानकारी (जैसे खाता या आधार संख्या) को टेक्स्ट परत सहित स्थायी रूप से मिटा देना Redaction है।',
        en: 'Redaction permanently purges confidential information from both visual and underlying text layers before sharing a PDF.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'e-Signature और डिजिटल सिग्नेचर में मुख्य अंतर लिखिए।',
        en: 'State the key difference between an e-Signature and a Digital Signature.',
      ),
      answer: BilingualText(
        hi: 'e-Signature केवल हस्ताक्षर की छवि, ड्रॉ या टाइप किया नाम हो सकता है। डिजिटल सिग्नेचर (DSC) क्रिप्टोग्राफ़ी और प्रमाणित अथॉरिटी (CA) सर्टिफिकेट से पहचान व छेड़छाड़-रोधी सुरक्षा साबित करता है।',
        en: 'An e-Signature can be a drawn mark or image, whereas a Digital Signature uses PKI cryptography and CA certificates to verify identity and prevent tampering.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Google Forms में Response Validation क्यों उपयोगी है?',
        en: 'Why is Response Validation useful in Google Forms?',
      ),
      answer: BilingualText(
        hi: 'यह सुनिश्चित करता है कि भरने वाला व्यक्ति सही प्रारूप में डेटा दे (जैसे केवल 10 अंकों का मोबाइल नंबर या वैध ईमेल), जिससे डेटा की गुणवत्ता बनी रहती है।',
        en: 'It ensures respondents submit properly formatted data (such as valid emails or 10-digit numbers), keeping collected datasets clean.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Windows में क्लिपबोर्ड हिस्ट्री (`Win + V`) का क्या लाभ है?',
        en: 'What is the benefit of Windows Clipboard History (`Win + V`)?',
      ),
      answer: BilingualText(
        hi: 'यह हाल ही में कॉपी किए गए 25 टेक्स्ट व इमेज आइटम सहेजती है और बार-बार उपयोग होने वाले संदेशों/पतों को Pin करके स्थायी रखने की सुविधा देती है।',
        en: 'It stores up to 25 recent copied snippets/screenshots and lets users Pin recurring addresses or templates permanently.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'ईमेल भेजते समय `CC` और `BCC` में क्या अंतर है?',
        en: 'Differentiate between `CC` and `BCC` in email.',
      ),
      answer: BilingualText(
        hi: '`CC` (Carbon Copy) में सभी प्राप्तकर्ता एक-दूसरे का ईमेल पता देख सकते हैं। `BCC` (Blind Carbon Copy) में रखे गए पते दूसरों से गोपनीय रहते हैं।',
        en: '`CC` addresses are visible to every recipient; `BCC` addresses remain hidden from all other recipients.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'वीडियो कॉन्फ्रेंसिंग में स्क्रीन शेयरिंग के दो सुरक्षित नियम बताइए।',
        en: 'Give two safe screen-sharing rules for video meetings.',
      ),
      answer: BilingualText(
        hi: '(1) पूरी स्क्रीन के बजाय केवल आवश्यक ऐप विंडो शेयर करें। (2) पहले निजी ब्राउज़र टैब बंद करें और नोटिफिकेशन साइलेंट (Do Not Disturb) करें।',
        en: '(1) Share only the target application window rather than the whole desktop. (2) Close private tabs and silence notifications beforehand.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डिजिटल कैलेंडर में मीटिंग आमंत्रण (Invite) भेजने से क्या सुविधा मिलती है?',
        en: 'What advantage does sending a digital calendar meeting invite offer?',
      ),
      answer: BilingualText(
        hi: 'इसमें समय, एजेंडा, अटैचमेंट और वीडियो लिंक एक साथ रहते हैं तथा बैठक से पूर्व सभी प्रतिभागियों को स्वतः रिमाइंडर मिल जाता है।',
        en: 'It bundles time, agenda, attachments, and meeting links while sending automatic reminders to every attendee.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'पेपरलेस ऑफिस से आप क्या समझते हैं? OCR और PDF वर्कफ़्लो एक कागज़ी दफ़्तर को डिजिटल बनाने में कैसे मदद करते हैं?',
        en: 'What is a paperless office? Explain how OCR and PDF workflows transform traditional paper-based offices.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. पेपरलेस ऑफिस: कागज़ी फ़ाइलों के स्थान पर व्यवस्थित क्लाउड फ़ोल्डर, Searchable PDF और डिजिटल अनुमोदन का उपयोग।\n2. मुख्य लाभ: प्रिंटिंग व स्थान की बचत, सेकंडों में सर्च, सुरक्षित बैकअप और पर्यावरण संरक्षण।\n3. OCR की भूमिका: 300 DPI पर स्कैन की गई छवि के अक्षरों को संपादन-योग्य और खोजने योग्य डिजिटल टेक्स्ट में बदलना (प्रूफ़-रीडिंग सहित)।\n4. PDF वर्कफ़्लो: Word/Excel से सीधे PDF बनाना, एकाधिक फ़ाइलों को Merge करना, पृष्ठ Split करना, ईमेल हेतु Compress करना, एनोटेशन द्वारा समीक्षा और Redaction से गोपनीय हिस्सा हटाना।\n5. अभिलेखागार: दीर्घकालिक संरक्षण हेतु PDF/A मानक का प्रयोग।',
        en: '1. Paperless Office: substituting paper filing cabinets with organized cloud folders, searchable PDFs, and electronic approvals.\n2. Benefits: lowers printing/storage costs, allows instant search, protects against physical loss, and cuts waste.\n3. Role of OCR: converts 300 DPI scanned page images into selectable, searchable digital text (always proofread numbers/dates).\n4. PDF Lifecycle: native export, Merge packets, Split chapters, Compress for portal limits, Annotate for review, and Redact confidential fields.\n5. Long-term Storage: PDF/A embeds fonts for multi-decade reliability.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'डिजिटल फ़ॉर्म (Google Forms/MS Forms) की विशेषताएँ और लाभ लिखिए। ये मैनुअल डेटा एंट्री से बेहतर क्यों हैं?',
        en: 'Describe the features and benefits of digital forms (Google/MS Forms) and explain why they outperform manual data entry.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. डिजिटल फ़ॉर्म संरचना: Short Answer, Paragraph, Multiple Choice, Checkbox, Dropdown और File Upload जैसे फ़ील्ड।\n2. डेटा गुणवत्ता नियंत्रण: Required विकल्प और Response Validation (जैसे वैध ईमेल या 10 अंकों का फोन नंबर) गलत प्रविष्टि रोकते हैं।\n3. लाइव एकीकरण: हर जमा उत्तर बिना दोबारा टाइपिंग के सीधे Google Sheet/Excel में जुड़ता जाता है।\n4. स्वचालित विश्लेषण: रियल-टाइम पाई/बार चार्ट स्वतः बन जाते हैं।\n5. आसान वितरण: एक लिंक या QR कोड से हज़ारों लोगों से तुरंत जानकारी एकत्र करना संभव है, जिससे समय और मानवीय त्रुटि दोनों घटती हैं।',
        en: '1. Form Controls: Short Answer, Paragraph, Multiple Choice, Checkboxes, Dropdowns, and File Uploads.\n2. Data Quality: Required toggles and Response Validation prevent blank or malformed entries (phone/email formats).\n3. Live Integration: submissions populate Google Sheets or Excel automatically without manual retyping.\n4. Instant Analytics: real-time summary charts visualize survey patterns immediately.\n5. Reach: distributing via URL or QR code scales effortlessly while eliminating paper printing and entry errors.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'इलेक्ट्रॉनिक सिग्नेचर और डिजिटल सिग्नेचर (DSC) में विस्तृत अंतर स्पष्ट करते हुए भारत में इनकी वैधता समझाइए।',
        en: 'Compare electronic signatures and cryptographic digital signatures in detail, including their legal validity in India.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. इलेक्ट्रॉनिक सिग्नेचर (e-Sign): दस्तावेज़ पर हस्ताक्षर की इमेज, ड्रॉ किया गया चिह्न या टाइप नाम; सामान्य आंतरिक अनुमोदन के लिए सरल पर इसमें क्रिप्टोग्राफ़िक छेड़छाड़ जाँच नहीं होती।\n2. डिजिटल सिग्नेचर (DSC): PKI क्रिप्टोग्राफ़ी और लाइसेंस प्राप्त Certifying Authority (CA) द्वारा जारी सर्टिफिकेट (USB टोकन या Aadhaar eSign)।\n3. सुरक्षा प्रमाण: पहचान की पुष्टि और दस्तावेज़ की अखंडता (हस्ताक्षर के बाद एक अक्षर बदलने पर सिग्नेचर अमान्य दिखता है)।\n4. कानूनी मान्यता: भारत में IT Act 2000 दोनों को उपयुक्त परिस्थिति में मान्यता देता है; सरकारी टेंडर, GST व आयकर रिटर्न में DSC अनिवार्य है।\n5. DigiLocker समन्वय: सत्यापित डिजिटल प्रमाणपत्र सुरक्षित रूप से साझा करने में सहायक।',
        en: '1. e-Signature: broad umbrella including typed names, drawn marks, or pasted signature PNGs; convenient for routine internal approvals.\n2. Digital Signature (DSC): uses PKI public/private keys and CA certificates (USB token or Aadhaar eSign).\n3. Integrity Check: mathematically verifies signer identity and detects even a single-byte edit after signing.\n4. Legal Status: India\'s IT Act 2000 validates digital signatures; DSC is mandatory for GST, MCA filings, and e-tenders.\n5. Verified Ecosystem: pairs with DigiLocker for legally equivalent government documentation.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'वीडियो कॉन्फ्रेंसिंग प्लेटफॉर्म (Zoom, Google Meet, Microsoft Teams) की प्रमुख सुविधाओं और ऑनलाइन मीटिंग शिष्टाचार का वर्णन कीजिए।',
        en: 'Explain key features of video conferencing platforms and outline professional virtual meeting etiquette.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. प्लेटफॉर्म: Google Meet (ब्राउज़र-आधारित, Gmail एकीकरण), Zoom (ब्रेकआउट रूम व वेबिनार), MS Teams (ऑफिस चैनल व MS 365 फ़ाइल सहयोग)।\n2. मुख्य उपकरण: Mute/Unmute, Camera Control, Screen Share, Chat, Raise Hand, Live Captions और Recording।\n3. सुरक्षा नियंत्रण: Waiting Room/Lobby और मीटिंग पासकोड द्वारा अनधिकृत प्रवेश रोकना।\n4. तकनीकी तैयारी: 5 मिनट पहले ऑडियो/कैमरा जांच, आँखों के स्तर पर कैमरा, अच्छी रोशनी और शांत पृष्ठभूमि।\n5. शिष्टाचार: दूसरों के बोलते समय Mute रहें, निजी टैब बंद कर केवल लक्षित विंडो शेयर करें और रिकॉर्डिंग से पूर्व अनुमति लें।',
        en: '1. Platforms: Google Meet (browser-first, Gmail sync), Zoom (breakout rooms, webinars), and Microsoft Teams (channel hub, MS 365 integration).\n2. Core Features: Mute/Unmute, Camera toggle, Screen Sharing, Chat, Raise Hand, Captions, and Recording.\n3. Security: enable Waiting Room/Lobby and passcodes to avoid unauthorized intrusions.\n4. Setup: join 5 minutes early to test audio/lighting, keep camera at eye level, and use neat backgrounds.\n5. Etiquette: mute when listening, share individual windows with notifications off, and announce before recording.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'एक ऑफिस सहायक अपनी दैनिक उत्पादकता बढ़ाने के लिए Windows क्लिपबोर्ड हिस्ट्री, ईमेल टेम्पलेट्स, फ़िल्टर और डिजिटल कैलेंडर का उपयोग कैसे कर सकता है?',
        en: 'How can an office assistant boost daily productivity using Clipboard History, email templates, inbox filters, and digital calendars?',
      ),
      outlineAnswer: BilingualText(
        hi: '1. क्लिपबोर्ड हिस्ट्री (`Win + V`): बार-बार उपयोग होने वाले पते, फ़ुटर और मानक उत्तर Pin करके हर बार दोबारा टाइपिंग से बचना (`Win + .` से ₹ व © चिह्न)।\n2. ईमेल टेम्पलेट्स: आवर्ती संदेश (रसीद, मीटिंग बुलावा, फ़ॉलो-अप) पहले से तैयार रखकर 1 क्लिक में भेजना; Vacation Responder द्वारा अवकाश सूचना।\n3. इनबॉक्स फ़िल्टर/लेबल: बैंक अलर्ट, HR परिपत्र और बिल स्वतः अलग फ़ोल्डरों में छँटना ताकि मुख्य इनबॉक्स साफ़ रहे।\n4. डिजिटल कैलेंडर: मीटिंग एजेंडा, PDF व वीडियो लिंक को एक आमंत्रण में जोड़ना, Recurring बैठकें सेट करना और 10 मिनट पहले रिमाइंडर पाना।\n5. परिणाम: त्रुटियों में कमी, तेज़ प्रतिक्रिया समय और व्यवस्थित डिजिटल कार्यशैली।',
        en: '1. Clipboard History (`Win + V`): store 25 recent items and Pin frequently reused addresses/signatures; use `Win + .` for symbols like `₹`.\n2. Email Templates & Auto-Reply: save recurring replies (receipts, invites) for one-click drafting and set Vacation Responders during leave.\n3. Inbox Filters: automatically route bills, HR notices, and client updates into labeled folders to prevent clutter.\n4. Digital Calendars: bundle agendas, attachments, and video links inside invites, schedule recurring reviews, and rely on automated reminders.\n5. Outcome: fewer repetitive errors, faster response times, and calm organized workflows.',
      ),
      marks: 5,
    ),
  ],
);
