import '../../../models/course_models.dart';

const Chapter basicCh12 = Chapter(
  id: 'basic_12',
  courseId: 'basic',
  number: 12,
  title: BilingualText(
    hi: 'फाइनल परीक्षा तैयारी (मॉडल पेपर व रणनीति)',
    en: 'Final Examination Preparation',
  ),
  summary: BilingualText(
    hi: 'संपूर्ण Basic Computer Course की अंतिम परीक्षा रणनीति, समय प्रबंधन, सभी महत्वपूर्ण Full Forms बैंक, प्रैक्टिकल व मौखिक (Viva) टिप्स, सामान्य गलतियों से बचाव और मिश्रित मॉडल प्रश्न-पत्र।',
    en: 'Comprehensive final exam preparation kit for the Basic Computer Course covering exam strategy, time management, master full-forms bank, practical & viva tips, common mistakes, and a full mixed mock question set.',
  ),
  introduction: BilingualText(
    hi: 'बधाई हो! आप Basic Computer Course के अंतिम बारहवें अध्याय तक पहुँच चुके हैं। अब तक आपने कंप्यूटर का इतिहास, हार्डवेयर-सॉफ्टवेयर, इनपुट-आउटपुट, मेमोरी, Windows, MS Paint, Notepad, MS Word, इंटरनेट, ईमेल, साइबर सुरक्षा और शॉर्टकट्स विस्तार से सीख लिए हैं। अंतिम परीक्षा में शानदार अंक लाने के लिए केवल याद करना पर्याप्त नहीं, बल्कि सही समय प्रबंधन, स्पष्ट प्रस्तुति, Full Forms पर पकड़ और आत्मविश्वासपूर्ण प्रैक्टिकल प्रदर्शन भी उतना ही महत्वपूर्ण है। यह अध्याय आपको पूरी तरह परीक्षा के लिए तैयार करने हेतु एक संपूर्ण मॉडल सेट और रणनीति प्रदान करता है।',
    en: 'Congratulations on reaching the twelfth and final chapter of the Basic Computer Course! Across previous chapters, you have built a solid command over computer fundamentals, hardware/software, I/O devices, memory, Windows, MS Paint, Notepad, MS Word, Internet, Email, Cyber Safety, and shortcuts. Scoring top marks in the final exam combines concept clarity with smart time management, strong full-form recall, neat presentation, and calm practical execution. This chapter delivers your complete exam blueprint and mixed mock assessment.',
    simpleHi: 'वाह! बधाई हो — आपने पूरा Basic Computer Course पार करके बारहवें और आखिरी अध्याय तक कदम रख दिया है। अब तक आपने कंप्यूटर की नींव, हार्डवेयर-सॉफ्टवेयर, Windows, Paint, Notepad, MS Word, इंटरनेट, ईमेल, साइबर सुरक्षा और शॉर्टकट्स सब सीख लिए हैं। अब बस आखिरी कदम है शांति और आत्मविश्वास के साथ परीक्षा देना। यहाँ हम आपके लिए आसान टाइम मैनेजमेंट, ज़रूरी Full Forms, Practical और Viva के टिप्स, और आखिरी 7 दिनों की स्मार्ट तैयारी लेकर आए हैं।',
    simpleEn: 'Congratulations — you have made it all the way to the twelfth and final chapter of the Basic Computer Course! You already know the fundamentals, Windows, Paint, Notepad, MS Word, Internet, Email, Cyber Safety, and everyday shortcuts. All that is left is walking into the exam calmly and scoring what you deserve. Here you will find simple pacing tips, high-yield Full Forms, Practical and Viva guidance, and a clear 7-day revision plan.',
  ),
  durationMinutes: 90,
  notes: [
    NoteSection(
      id: 'basic_12_n1',
      tag: BilingualText(hi: 'परीक्षा पैटर्न', en: 'Exam Pattern'),
      heading: BilingualText(
        hi: '1. Basic Computer Course परीक्षा का सामान्य प्रारूप',
        en: '1. Typical Structure of the Final Computer Exam',
      ),
      content: BilingualText(
        hi: 'अधिकांश संस्थानों में बेसिक कंप्यूटर की अंतिम परीक्षा दो भागों में होती है: Theory (लिखित/ऑनलाइन) और Practical + Viva। Theory भाग में वस्तुनिष्ठ प्रश्न (MCQ, Fill in the Blanks, True/False) और वर्णनात्मक प्रश्न (Short और Long Answers) शामिल रहते हैं। Practical में कंप्यूटर पर वास्तविक कार्य (जैसे Word में पत्र, Paint में चित्र, Notepad में .txt फ़ाइल या ईमेल ड्राफ्ट) कराया जाता है।',
        en: 'Most institutes evaluate Basic Computer learners through two sections: Theory (written or online) and Practical + Viva. Theory combines objective items (MCQs, Fill-in-the-Blanks, True/False) with descriptive Short and Long Answer questions. The Practical round assesses real hands-on tasks such as formatting a letter in MS Word, drawing in MS Paint, or composing an email draft.',
        simpleHi: 'डरने की बिल्कुल ज़रूरत नहीं — लगभग हर इंस्टीट्यूट की बेसिक कंप्यूटर परीक्षा दो आसान हिस्सों में बँटी होती है। पहला Theory (लिखित या ऑनलाइन), जिसमें छोटे MCQ/True-False और कुछ Short/Long सवाल आते हैं। और दूसरा Practical + Viva, जहाँ आपसे कंप्यूटर पर कोई असल काम कराया जाता है (जैसे Word में लेटर, Paint में ड्राइंग या Notepad फ़ाइल) और कुछ आसान मौखिक सवाल पूछे जाते हैं।',
        simpleEn: 'Exam day feels much less scary once you know the format. Almost every institute splits the Basic Computer exam into two straightforward parts: Theory (MCQs, Fill-in-the-Blanks, True/False, plus Short/Long answers) and Practical + Viva (a hands-on task in Word, Paint, or Notepad followed by a short friendly oral check).',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Objective (MCQ/Blank/TF): सटीकता और Full Forms से पूरे अंक आसानी से मिलते हैं।',
          en: 'Objective (MCQ/Blank/TF): Full accuracy here builds a strong base score.',
        ),
        BilingualText(
          hi: 'Descriptive (Short/Long): बुलेट पॉइंट्स, आरेख और उदाहरण लिखने से अच्छे अंक मिलते हैं।',
          en: 'Descriptive (Short/Long): Bullet points, neat diagrams, and examples maximize marks.',
        ),
        BilingualText(
          hi: 'Practical & Viva: फ़ाइल को सही नाम व सही फ़ोल्डर में सेव करना और मौखिक प्रश्नों का संक्षिप्त स्पष्ट उत्तर देना।',
          en: 'Practical & Viva: Saving files cleanly in the requested folder and answering viva questions concisely.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_12_n2',
      tag: BilingualText(hi: 'समय प्रबंधन', en: 'Time Management'),
      heading: BilingualText(
        hi: '2. परीक्षा हॉल में स्मार्ट समय प्रबंधन रणनीति',
        en: '2. Smart Time Management Inside the Exam Hall',
      ),
      content: BilingualText(
        hi: 'कई विद्यार्थी प्रश्नों का उत्तर जानते हुए भी समय कम पड़ने के कारण अंतिम दीर्घ प्रश्न छोड़ देते हैं। 100 मिनट या 2 घंटे के पेपर के लिए पहले से समय बाँटना बहुत लाभदायक है। हमेशा पहले उन प्रश्नों को हल करें जो आपको 100% आते हैं — इससे आत्मविश्वास बढ़ता है।',
        en: 'Even well-prepared students occasionally leave long answers unfinished due to poor pacing. Planning your time split before writing prevents panic and keeps handwriting neat. Always complete the questions you know best first to build momentum and confidence.',
        simpleHi: 'कई अच्छे स्टूडेंट सवाल आते हुए भी आखिरी के बड़े सवाल छोड़ देते हैं क्योंकि वे शुरू में ही ज़्यादा टाइम लगा देते हैं। पेपर हाथ में आते ही एक मिनट रुकिए और दिमाग़ में समय बाँट लीजिए। हमेशा पहले वो सवाल लिखिए जो आपको 100% पक्के आते हैं — इससे स्पीड भी बनती है और आत्मविश्वास भी बढ़ता है। आखिरी 5–10 मिनट अपनी कॉपी दोबारा चेक करने के लिए बचाइए।',
        simpleEn: 'Good students sometimes lose easy marks not because they do not know the answers, but because they run out of time on the long questions. Spend one calm minute splitting your time before writing, answer the easiest sure-shot questions first to build confidence, and keep the last 5–10 minutes to double-check for skipped blanks.',
      ),
      steps: [
        BilingualText(
          hi: 'पहले 5 मिनट: पूरा प्रश्न-पत्र शांति से पढ़ें और आसान प्रश्न चिह्नित करें।',
          en: 'First 5 mins: Read the entire paper calmly and identify high-confidence questions.',
        ),
        BilingualText(
          hi: 'अगले 25–30 मिनट: सभी MCQ, Fill in the Blanks और True/False निपटाएँ।',
          en: 'Next 25–30 mins: Complete all MCQs, Fill-in-the-Blanks, and True/False items.',
        ),
        BilingualText(
          hi: 'बीच के 40–45 मिनट: Short Answers संक्षिप्त बिंदुओं में लिखें और Long Answers हेडिंग व उदाहरण सहित लिखें।',
          en: 'Middle 40–45 mins: Answer Short questions concisely and structure Long answers with clear headings.',
        ),
        BilingualText(
          hi: 'अंतिम 10 मिनट: छूटे प्रश्न, रोल नंबर, प्रश्न संख्या और वर्तनी की अंतिम जाँच (revision) करें।',
          en: 'Final 10 mins: Double-check roll number, question numbering, unanswered blanks, and spelling.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_12_n3',
      tag: BilingualText(hi: 'Full Forms 1', en: 'Full Forms I'),
      heading: BilingualText(
        hi: '3. मास्टर Full Forms बैंक — हार्डवेयर एवं मेमोरी',
        en: '3. Master Full Forms Bank: Hardware, CPU & Memory',
      ),
      content: BilingualText(
        hi: 'हर कंप्यूटर परीक्षा में कम से कम 3 से 5 प्रश्न Full Forms से पूछे जाते हैं। नीचे दिए गए हार्डवेयर और मेमोरी संक्षिप्ताक्षर पूरी तरह याद कर लें।',
        en: 'Nearly every beginner computer exam features 3–5 questions testing full forms. Memorize these essential hardware and memory abbreviations carefully.',
        simpleHi: 'कंप्यूटर परीक्षा में Full Forms बिल्कुल बोनस अंकों की तरह होते हैं — 3 से 5 सवाल तो लगभग पक्के मानिए! हार्डवेयर और मेमोरी वाले संक्षिप्त रूप (जैसे CPU, ALU, CU, RAM, ROM, HDD, SSD, USB) एक बार बोल-बोलकर और लिखकर पक्के कर लीजिए, ताकि स्पेलिंग में भी ज़रा गलती न हो।',
        simpleEn: 'Full Forms are basically free bonus marks — expect at least 3 to 5 of them in nearly every beginner exam. Say and write the hardware and memory ones aloud (like CPU, ALU, CU, RAM, ROM, HDD, SSD, USB) so the exact spelling comes out automatically without hesitation.',
      ),
      keyPoints: [
        BilingualText(hi: 'CPU — Central Processing Unit | ALU — Arithmetic Logic Unit | CU — Control Unit।', en: 'CPU — Central Processing Unit | ALU — Arithmetic Logic Unit | CU — Control Unit.'),
        BilingualText(hi: 'RAM — Random Access Memory | ROM — Read Only Memory।', en: 'RAM — Random Access Memory | ROM — Read Only Memory.'),
        BilingualText(hi: 'HDD — Hard Disk Drive | SSD — Solid State Drive | USB — Universal Serial Bus।', en: 'HDD — Hard Disk Drive | SSD — Solid State Drive | USB — Universal Serial Bus.'),
        BilingualText(hi: 'BIOS — Basic Input Output System | PSU — Power Supply Unit | UPS — Uninterruptible Power Supply।', en: 'BIOS — Basic Input Output System | PSU — Power Supply Unit | UPS — Uninterruptible Power Supply.'),
        BilingualText(hi: 'DPI — Dots Per Inch (प्रिंटर) | LCD — Liquid Crystal Display | LED — Light Emitting Diode।', en: 'DPI — Dots Per Inch | LCD — Liquid Crystal Display | LED — Light Emitting Diode.'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n4',
      tag: BilingualText(hi: 'Full Forms 2', en: 'Full Forms II'),
      heading: BilingualText(
        hi: '4. मास्टर Full Forms बैंक — इंटरनेट, ईमेल व सुरक्षा',
        en: '4. Master Full Forms Bank: Internet, Email & Security',
      ),
      content: BilingualText(
        hi: 'इंटरनेट और साइबर सुरक्षा अध्याय से जुड़े संक्षिप्ताक्षर भी परीक्षा में बेहद लोकप्रिय हैं। खासकर HTTPS, URL, ISP, SMTP और OTP की सटीक स्पेलिंग अभ्यास करें।',
        en: 'Abbreviations from Internet, Email, and Cyber Safety appear frequently across exams and viva rounds. Practice spelling HTTPS, URL, ISP, SMTP, and OTP accurately.',
        simpleHi: 'इंटरनेट, ईमेल और साइबर सुरक्षा वाले Full Forms आजकल हर पेपर और Viva के फ़ेवरेट बन चुके हैं। खासतौर से HTTPS, URL, ISP, WWW, SMTP, IMAP, POP3 और OTP की सही स्पेलिंग एक बार हाथ से लिखकर दोहरा लीजिए — जल्दीबाज़ी में "HyperText" या "Transfer" की स्पेलिंग गड़बड़ मत कर दीजिएगा।',
        simpleEn: 'Internet, email, and security full forms show up constantly in both written exams and viva interviews. Practice spelling HTTPS, URL, ISP, WWW, SMTP, IMAP, POP3, and OTP carefully so a tiny typo never costs you an easy mark.',
      ),
      keyPoints: [
        BilingualText(hi: 'WWW — World Wide Web | URL — Uniform Resource Locator | ISP — Internet Service Provider।', en: 'WWW — World Wide Web | URL — Uniform Resource Locator | ISP — Internet Service Provider.'),
        BilingualText(hi: 'HTTP — HyperText Transfer Protocol | HTTPS — HTTP Secure | HTML — HyperText Markup Language।', en: 'HTTP — HyperText Transfer Protocol | HTTPS — HTTP Secure | HTML — HyperText Markup Language.'),
        BilingualText(hi: 'LAN — Local Area Network | WAN — Wide Area Network | Wi-Fi — Wireless Fidelity।', en: 'LAN — Local Area Network | WAN — Wide Area Network | Wi-Fi — Wireless Fidelity.'),
        BilingualText(hi: 'SMTP — Simple Mail Transfer Protocol | IMAP — Internet Message Access Protocol | POP3 — Post Office Protocol v3।', en: 'SMTP — Simple Mail Transfer Protocol | IMAP — Internet Message Access Protocol | POP3 — Post Office Protocol v3.'),
        BilingualText(hi: 'OTP — One-Time Password | 2FA — Two-Factor Authentication | UPI — Unified Payments Interface | PDF — Portable Document Format।', en: 'OTP — One-Time Password | 2FA — Two-Factor Authentication | UPI — Unified Payments Interface | PDF — Portable Document Format.'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n5',
      tag: BilingualText(hi: 'मुख्य अंतर', en: 'Key Differences'),
      heading: BilingualText(
        hi: '5. परीक्षा के 6 सबसे लोकप्रिय "अंतर लिखिए" प्रश्न',
        en: '5. Top 6 "Differentiate Between" Exam Favorites',
      ),
      content: BilingualText(
        hi: 'दीर्घ और लघु प्रश्नों में तुलनात्मक प्रश्न लगभग हर साल दोहराए जाते हैं। इन्हें हमेशा दो कॉलम वाली तालिका बनाकर लिखने से परीक्षक को जाँचना आसान होता है और पूरे अंक मिलते हैं।',
        en: 'Comparison questions appear in nearly every final exam. Presenting differences neatly inside a two-column table helps examiners award full marks easily.',
        simpleHi: '"अंतर लिखिए" वाले सवालों का एक गोल्डन सीक्रेट है: उन्हें कभी लंबे पैराग्राफ में मत लिखिए! हमेशा बीच में लाइन खींचकर दो कॉलम की साफ़ तालिका (Table) बनाइए — जैसे एक तरफ़ RAM, दूसरी तरफ़ ROM। परीक्षक को एक नज़र में सही पॉइंट दिख जाते हैं और लगभग हर बार पूरे अंक मिल जाते हैं।',
        simpleEn: 'Here is a classic exam secret for "Differentiate Between" questions: skip long paragraphs and always draw a neat two-column table instead (for example, RAM on the left, ROM on the right). Examiners spot your key points in seconds and gladly award full marks.',
      ),
      keyPoints: [
        BilingualText(hi: '1. Hardware बनाम Software | 2. RAM बनाम ROM।', en: '1. Hardware vs Software | 2. RAM vs ROM.'),
        BilingualText(hi: '3. Input बनाम Output Devices | 4. Notepad बनाम MS Word।', en: '3. Input vs Output Devices | 4. Notepad vs MS Word.'),
        BilingualText(hi: '5. Web Browser बनाम Search Engine | 6. Virus बनाम Worm।', en: '5. Web Browser vs Search Engine | 6. Virus vs Worm.'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n6',
      tag: BilingualText(hi: 'प्रैक्टिकल गाइड', en: 'Practical Guide'),
      heading: BilingualText(
        hi: '6. Practical Exam में पूरे अंक पाने के नियम',
        en: '6. Rules for Scoring Full Marks in Practical Exams',
      ),
      content: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में केवल काम पूरा करना काफ़ी नहीं, बल्कि साफ़ प्रस्तुति और सही सेविंग भी देखी जाती है। निर्देशों को ध्यान से पढ़ें कि फ़ाइल किस फ़ोल्डर में और किस नाम/एक्सटेंशन से सेव करने को कहा गया है।',
        en: 'Practical examiners grade both visual quality and proper file handling. Read carefully where to save your output and which exact filename or file format is requested.',
        simpleHi: 'Practical परीक्षा में जल्दीबाज़ी में एक आम गलती मत करिएगा — बढ़िया लेटर या ड्राइंग बनाकर भी बच्चे गलत फ़ोल्डर में या बिना नाम के सेव कर देते हैं! ध्यान से पढ़िए कि फ़ाइल कहाँ सेव करनी है (जैसे Desktop पर अपने Roll Number वाले फ़ोल्डर में) और किस एक्सटेंशन से। काम पूरा होने पर Ctrl + S दबाना मत भूलिए और लेआउट को साफ़-सुथरा रखिए।',
        simpleEn: 'In a Practical exam, clean work matters — and following the save instructions matters just as much! Read carefully which folder, exact filename, and file format the examiner asked for. Keep alignment neat, save regularly with Ctrl + S, and verify your saved file actually opens before raising your hand.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Word प्रैक्टिकल: सही A4 पेज, हेडिंग Bold/Center, पैराग्राफ Justify, F7 Spell Check और स्वच्छ टेबल।',
          en: 'Word tasks: A4 layout, centered bold titles, justified body, F7 spell check, and neat tables.',
        ),
        BilingualText(
          hi: 'Paint प्रैक्टिकल: Shapes और Fill Color से साफ़ चित्र बनाएँ और .png या .jpg में सेव करें।',
          en: 'Paint tasks: Crisp shapes, clean fill boundaries, and proper .png/.jpg export.',
        ),
        BilingualText(
          hi: 'हर 2 मिनट में Ctrl + S दबाएँ ताकि बिजली जाने या ऐप बंद होने पर मेहनत व्यर्थ न हो।',
          en: 'Press Ctrl + S every couple of minutes to guard against power cuts or crashes.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_12_n7',
      tag: BilingualText(hi: 'Viva तैयारी', en: 'Viva Prep'),
      heading: BilingualText(
        hi: '7. Viva (मौखिक परीक्षा) में आत्मविश्वास कैसे रखें?',
        en: '7. Mastering the Viva (Oral Examination)',
      ),
      content: BilingualText(
        hi: 'Viva के दौरान परीक्षक आपका मूल व्यावहारिक ज्ञान और आत्मविश्वास जाँचते हैं। वे अक्सर सामान्य सवाल पूछते हैं — जैसे कंप्यूटर को किसने बनाया, RAM/ROM क्या है, Save बनाम Save As, या आप साइबर ठगी से कैसे बचते हैं। यदि कोई उत्तर न आए तो गलत अनुमान लगाने की बजाय विनम्रता से अगली बात सुनें।',
        en: 'During a Viva, examiners test clear practical understanding and composure. Expect everyday fundamentals: CPU parts, RAM vs ROM, Save vs Save As, Notepad vs Word, or how you handle a phishing SMS. If unsure about a specific detail, stay calm and answer honestly rather than guessing wildly.',
        simpleHi: 'Viva का मतलब कोई मुश्किल जाँच नहीं, बस एक दोस्ताना बातचीत है। परीक्षक अक्सर सीधी-सादी बातें पूछते हैं — जैसे कंप्यूटर के हिस्से, RAM/ROM का फ़र्क़, Save बनाम Save As, या फ़ोन पर नकली OTP आए तो क्या करेंगे। साफ़ आवाज़ में मुस्कुराकर जवाब दीजिए। और अगर कोई एक सवाल सच में न आए, तो मन से गलत कहानी बनाने के बजाय विनम्रता से "Sorry Sir/Ma\'am, मुझे अभी याद नहीं आ रहा" कहना ज़्यादा अच्छा इम्प्रेशन डालता है।',
        simpleEn: 'Think of the Viva as a calm, friendly conversation rather than an interrogation. Examiners usually check everyday basics: CPU parts, RAM vs ROM, Save vs Save As, or how you handle a fake OTP call. Speak clearly and stay relaxed — and if you genuinely blank on one question, saying honestly "I am not sure, Sir/Ma\'am" always looks far better than guessing wildly.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'सीधे बैठें, आँख मिलाकर विनम्रता से बोलें और संक्षिप्त सटीक उत्तर दें।',
          en: 'Sit upright, speak politely, and keep responses crisp and accurate.',
        ),
        BilingualText(
          hi: 'आपने प्रैक्टिकल में जो टूल व शॉर्टकट इस्तेमाल किए, उनके नाम ज़रूर याद रखें।',
          en: 'Know the exact tools and shortcuts you just used in your practical task.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_12_n8',
      tag: BilingualText(hi: 'सामान्य गलतियाँ', en: 'Common Mistakes'),
      heading: BilingualText(
        hi: '8. परीक्षा में विद्यार्थियों की 7 सबसे सामान्य गलतियाँ',
        en: '8. Seven Common Exam Mistakes to Avoid',
      ),
      content: BilingualText(
        hi: 'अक्सर छोटे भ्रम की वजह से आसान अंक कट जाते हैं। परीक्षा से एक दिन पहले इन सात गलतियों को ज़रूर दोहरा लें।',
        en: 'Easily earned marks are frequently lost to avoidable slips. Review these seven classic mix-ups the night before your exam.',
        simpleHi: 'परीक्षा के एक दिन पहले नीचे दी गई 7 छोटी-छोटी गलतियों को ज़रूर पढ़ लीजिएगा — जैसे KB और Kb में फ़र्क़, Chrome को Search Engine लिख देना, या Delete और Shift + Delete को एक समझ लेना। इन्हीं मासूम कन्फ़्यूज़न से अक्सर हाथ आए नंबर फिसल जाते हैं।',
        simpleEn: 'Read through these seven classic mix-ups the night before your test — things like confusing Save with Save As, calling Chrome a search engine, or mixing up Delete with Shift + Delete. Catching them early keeps your easily earned marks safely in your pocket.',
      ),
      keyPoints: [
        BilingualText(hi: '1. Center Align को Ctrl + C लिखना — सही उत्तर Ctrl + E है।', en: '1. Writing Ctrl + C for Center Align — correct is Ctrl + E.'),
        BilingualText(hi: '2. Google Chrome को Search Engine बताना — Chrome ब्राउज़र है।', en: '2. Calling Chrome a search engine — Chrome is a browser.'),
        BilingualText(hi: '3. Word 2007+ एक्सटेंशन .doc लिखना — सही उत्तर .docx है।', en: '3. Writing .doc for modern Word — correct is .docx.'),
        BilingualText(hi: '4. RAM को स्थायी बताना — RAM अस्थायी (volatile) है।', en: '4. Calling RAM permanent — RAM is volatile.'),
        BilingualText(hi: '5. SMTP को ईमेल रिसीव करने वाला लिखना — SMTP केवल भेजता है।', en: '5. Saying SMTP receives mail — SMTP only sends.'),
        BilingualText(hi: '6. .html फ़ाइल बिना All Files बदले सेव करना — इससे .html.txt बन जाता है।', en: '6. Saving .html without All Files — becomes .html.txt.'),
        BilingualText(hi: '7. रोल नंबर या नाम/प्रश्न संख्या जाँचना भूल जाना।', en: '7. Forgetting to verify roll number or question numbering.'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n9',
      tag: BilingualText(hi: 'उत्तर लेखन', en: 'Answer Writing'),
      heading: BilingualText(
        hi: '9. उच्च अंक लाने के लिए उत्तर प्रस्तुति तकनीक',
        en: '9. Presentation Techniques for Higher Theory Marks',
      ),
      content: BilingualText(
        hi: 'लंबे 5 या 10 अंक के प्रश्न को एक लगातार पैराग्राफ में लिखने के बजाय उसे परिभाषा, मुख्य बिंदु, तुलना तालिका या सरल ब्लॉक आरेख में विभाजित करें। परीक्षक साफ-सुथरे और व्यवस्थित उत्तर को पढ़कर सहज ही बेहतर अंक देते हैं।',
        en: 'Break long descriptive answers into clear segments: Definition → Core Points → Simple Block Diagram/Table → Example. Examiners reward clean visual structure because key points stand out immediately.',
        simpleHi: '5 या 10 अंक के बड़े सवाल का उत्तर अगर दीवार जैसा एक लंबा पैराग्राफ हो, तो पढ़ने वाले का मन उचट जाता है। उसकी जगह अपने जवाब को साफ़ हिस्सों में सजाइए: छोटी परिभाषा → पॉइंट्स में मुख्य बातें → छोटा सा बॉक्स डायग्राम या टेबल → एक आसान उदाहरण। बस इतना करते ही आपका पेपर बाकियों से अलग चमक उठता है!',
        simpleEn: 'A giant wall of text hides even great answers. Break long 5- or 10-mark questions into clear breathing blocks: short Definition → bullet points → a quick Table or simple box diagram → one everyday Example. Neat presentation quietly turns average-looking answers into top-scoring ones.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'महत्वपूर्ण कीवर्ड्स (जैसे Volatile, Encryption, .docx) को अंडरलाइन करें।',
          en: 'Underline key technical terms such as Volatile, Encryption, and .docx.',
        ),
        BilingualText(
          hi: 'दो प्रश्नों के बीच स्पष्ट खाली जगह छोड़ें।',
          en: 'Leave clean spacing between consecutive answers.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_12_n10',
      tag: BilingualText(hi: '7-दिन योजना', en: '7-Day Plan'),
      heading: BilingualText(
        hi: '10. अंतिम 7 दिनों की स्मार्ट रिवीज़न समय-सारिणी',
        en: '10. Focused 7-Day Final Revision Schedule',
      ),
      content: BilingualText(
        hi: 'परीक्षा से पहले अंतिम सप्ताह में नया भारी विषय पढ़ने की बजाय सभी 12 अध्यायों का संतुलित दोहराव और मॉक टेस्ट अभ्यास करें।',
        en: 'During the final week, prioritize structured revision and timed mock quizzes across all 12 chapters instead of cramming unfamiliar material.',
        simpleHi: 'परीक्षा से ठीक पहले आखिरी हफ्ते में नए भारी टॉपिक रटने की कोशिश करेंगे तो सिर्फ़ टेंशन बढ़ेगी। इससे कहीं बेहतर है शांति से सभी 12 अध्यायों का हल्का-फुल्का दोहराव करना, Full Forms देखना और 1–2 टाइम लगाकर मॉक टेस्ट हल करना। साथ में अच्छी नींद भी लीजिए — थका दिमाग़ आसान सवाल भी भूल जाता है!',
        simpleEn: 'In the final week before exams, cramming heavy brand-new topics only adds stress. Follow a calm 7-day plan instead: lightly revise chapters you already know, drill key full forms, take a couple of timed practice quizzes, and get proper sleep so your brain stays sharp on exam morning.',
      ),
      keyPoints: [
        BilingualText(hi: 'दिन 1–2: अध्याय 1–4 (मूल सिद्धांत, हार्डवेयर, I/O, मेमोरी इकाइयाँ)।', en: 'Days 1–2: Chapters 1–4 (Fundamentals, Hardware, I/O, Memory).'),
        BilingualText(hi: 'दिन 3: अध्याय 5–6 (Windows व MS Paint प्रैक्टिकल)।', en: 'Day 3: Chapters 5–6 (Windows & MS Paint hands-on).'),
        BilingualText(hi: 'दिन 4: अध्याय 7–8 (Notepad व MS Word फ़ॉर्मेटिंग/टेबल)।', en: 'Day 4: Chapters 7–8 (Notepad & MS Word documents).'),
        BilingualText(hi: 'दिन 5: अध्याय 9–10 (इंटरनेट, ईमेल, HTTPS, साइबर सेफ्टी व 1930)।', en: 'Day 5: Chapters 9–10 (Internet, Email & Cyber Safety).'),
        BilingualText(hi: 'दिन 6–7: अध्याय 11–12 (शॉर्टकट्स, Full Forms, 2 मॉक टेस्ट व पूरी नींद)।', en: 'Days 6–7: Chapters 11–12 (Shortcuts, Full Forms, 2 Mock Tests & good rest).'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n11',
      tag: BilingualText(hi: 'मिश्रित अभ्यास', en: 'Quick Check'),
      heading: BilingualText(
        hi: '11. त्वरित परीक्षा-पूर्व चेकलिस्ट (Self-Check)',
        en: '11. Pre-Exam Readiness Self-Checklist',
      ),
      content: BilingualText(
        hi: 'यदि आप नीचे दिए गए प्रमुख कथनों के उत्तर बिना देखे दे सकते हैं, तो आप अंतिम परीक्षा में उत्कृष्ट प्रदर्शन करने के लिए तैयार हैं।',
        en: 'If you can comfortably answer each checkpoint below from memory, you are genuinely prepared for your final assessment.',
        simpleHi: 'खुद को परखने का सबसे अच्छा तरीका है ये छोटी-सी चेकलिस्ट। अगर आप बिना किताब देखे इन आसान सवालों का जवाब मन ही मन दे पा रहे हैं, तो समझ जाइए आप पूरी तरह तैयार हैं — अब बेफ़िक्र होकर परीक्षा दीजिए!',
        simpleEn: 'Use this quick self-check like a quiet mirror. If you can answer each checkpoint comfortably from memory without peeking, trust your preparation — you are ready to walk in calmly and do great!',
      ),
      keyPoints: [
        BilingualText(hi: 'क्या मैं CPU के तीनों भाग (ALU, CU, Registers) समझा सकता हूँ?', en: 'Can I explain ALU, CU, and Registers inside the CPU?'),
        BilingualText(hi: 'क्या मुझे MS Paint, Notepad और MS Word के एक्सटेंशन व Run कमांड याद हैं?', en: 'Do I recall extensions and Run commands for Paint, Notepad, and Word?'),
        BilingualText(hi: 'क्या मैं बिना हिचके To, Cc, Bcc और HTTP बनाम HTTPS बता सकता हूँ?', en: 'Can I clearly explain To, Cc, Bcc and HTTP vs HTTPS?'),
        BilingualText(hi: 'क्या मुझे 1930 हेल्पलाइन, 2FA, Ransomware और 3-2-1 बैकअप स्पष्ट है?', en: 'Do I know 1930 helpline, 2FA, Ransomware, and 3-2-1 backups?'),
      ],
    ),
    NoteSection(
      id: 'basic_12_n12',
      tag: BilingualText(hi: 'अगला कदम', en: 'Next Steps'),
      heading: BilingualText(
        hi: '12. Basic Course के बाद आगे सीखने की राह',
        en: '12. Career Path After Completing Basic Computer Course',
      ),
      content: BilingualText(
        hi: 'Basic Computer Course आपकी डिजिटल यात्रा की मजबूत नींव है। इस आधार पर आगे बढ़कर आप DCA (Diploma in Computer Applications) या ADCA करके MS Excel (फ़ॉर्मूले, चार्ट, पिवट), MS PowerPoint, Tally Prime (अकाउंटिंग व GST), डेटाबेस और वेब डिज़ाइनिंग में दक्षता हासिल कर सकते हैं।',
        en: 'Completing the Basic Computer Course lays a rock-solid foundation. From here, progressing into DCA (Diploma in Computer Applications) or ADCA lets you master MS Excel formulas and charts, PowerPoint presentations, Tally Prime accounting & GST, databases, and web design.',
        simpleHi: 'और हाँ, Basic Computer Course अंत नहीं बल्कि आपकी डिजिटल यात्रा की मज़बूत शुरुआत है! अब आपको कंप्यूटर का डर नहीं रहा। आगे आप चाहें तो अपनी रुचि और नौकरी के लक्ष्य के हिसाब से DCA या ADCA करके MS Excel (फ़ॉर्मूले, चार्ट, रिपोर्ट), PowerPoint, Tally Prime (अकाउंटिंग व GST), डेटाबेस या वेब डिज़ाइनिंग सीख सकते हैं। सीखते रहिए, प्रैक्टिस करते रहिए — ऑल द बेस्ट!',
        simpleEn: 'Best of all, finishing this Basic Computer Course is not the finish line — it is your launchpad! Once the basics feel natural, you can step comfortably into DCA or ADCA to master MS Excel formulas and charts, PowerPoint presentations, Tally Prime accounting and GST, databases, or web design. Keep practicing every day, and all the very best for your exam!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'नियमित हिंदी और अंग्रेज़ी टाइपिंग अभ्यास से सरकारी व निजी कार्यालय की नौकरियों में बड़ा लाभ मिलता है।',
          en: 'Regular Hindi and English typing practice strengthens eligibility for office and government roles.',
        ),
        BilingualText(
          hi: 'सीखने की सबसे अच्छी कुंजी है: रोज़ थोड़ा प्रैक्टिकल अभ्यास करते रहना।',
          en: 'Consistent small daily hands-on practice turns knowledge into lasting skill.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Mock Test (मॉक टेस्ट)', en: 'Mock Test'),
      definition: BilingualText(
        hi: 'असली परीक्षा से पहले समय-सीमा के भीतर दिया जाने वाला अभ्यास प्रश्न-पत्र।',
        en: 'A timed practice exam replicating real test format to build speed and accuracy.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Viva Voce (मौखिक परीक्षा)', en: 'Viva Voce'),
      definition: BilingualText(
        hi: 'प्रैक्टिकल कार्य के साथ परीक्षक द्वारा आमने-सामने पूछे जाने वाले मौखिक प्रश्न।',
        en: 'An oral face-to-face questioning session assessing genuine practical understanding.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Acronym / Full Form', en: 'Acronym / Full Form'),
      definition: BilingualText(
        hi: 'संक्षिप्त शब्दों (जैसे CPU, RAM, URL) का पूरा विस्तृत रूप।',
        en: 'The complete expanded phrase represented by an abbreviation like CPU, RAM, or URL.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Objective Question', en: 'Objective Question'),
      definition: BilingualText(
        hi: 'एकल सटीक उत्तर वाला प्रश्न (MCQ, Fill in the Blank, True/False)।',
        en: 'A question with a single exact answer such as MCQ, Fill-in-the-Blank, or True/False.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Descriptive Question', en: 'Descriptive Question'),
      definition: BilingualText(
        hi: 'विस्तृत लिखित उत्तर वाले Short व Long प्रश्न जिनमें समझ व प्रस्तुति देखी जाती है।',
        en: 'Written Short or Long answer questions testing explanation depth and structure.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'PDF (Portable Document Format)', en: 'PDF'),
      definition: BilingualText(
        hi: 'ऐसा सर्वमान्य फ़ाइल फ़ॉर्मेट जो हर कंप्यूटर व मोबाइल पर बिल्कुल एक जैसा दिखता और प्रिंट होता है।',
        en: 'A universal read-ready format that preserves layout identically across devices and printers.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Peripheral Device', en: 'Peripheral Device'),
      definition: BilingualText(
        hi: 'कंप्यूटर से बाहर से जुड़े सहायक उपकरण जैसे Printer, Scanner, Mouse और Webcam।',
        en: 'External hardware devices attached to a computer such as printers, scanners, and mice.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Operating System (OS)', en: 'Operating System (OS)'),
      definition: BilingualText(
        hi: 'मुख्य सिस्टम सॉफ़्टवेयर (जैसे Windows, Linux) जो पूरे कंप्यूटर हार्डवेयर व ऐप्स को संचालित करता है।',
        en: 'Core system software managing hardware resources, files, and user applications.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'अंतिम परीक्षा हेतु 4 महत्वपूर्ण तुलनाएँ (Quick Revision)',
        en: 'Four High-Yield Final Exam Comparisons',
      ),
      headers: [
        BilingualText(hi: 'तुलना विषय', en: 'Topic'),
        BilingualText(hi: 'पहला पक्ष', en: 'Side A'),
        BilingualText(hi: 'दूसरा पक्ष', en: 'Side B'),
      ],
      rows: [
        [
          BilingualText(hi: 'RAM बनाम ROM', en: 'RAM vs ROM'),
          BilingualText(hi: 'RAM: अस्थायी (Volatile), पढ़ना-लिखना', en: 'RAM: Volatile, Read/Write'),
          BilingualText(hi: 'ROM: स्थायी (Non-volatile), बूट डेटा', en: 'ROM: Non-volatile, Boot firmware'),
        ],
        [
          BilingualText(hi: 'Hardware बनाम Software', en: 'Hardware vs Software'),
          BilingualText(hi: 'भौतिक पुर्ज़े (Keyboard, CPU)', en: 'Physical parts (Keyboard, CPU)'),
          BilingualText(hi: 'प्रोग्राम व निर्देश (Windows, Word)', en: 'Programs (Windows, Word)'),
        ],
        [
          BilingualText(hi: 'HDD बनाम SSD', en: 'HDD vs SSD'),
          BilingualText(hi: 'घूमने वाली डिस्क, धीमी पर सस्ती', en: 'Spinning platter, slower'),
          BilingualText(hi: 'फ्लैश चिप, बहुत तेज़ व शांत', en: 'Flash chips, ultra-fast & quiet'),
        ],
        [
          BilingualText(hi: 'LAN बनाम WAN', en: 'LAN vs WAN'),
          BilingualText(hi: 'छोटा क्षेत्र (कमरा/ऑफिस)', en: 'Small area (office/lab)'),
          BilingualText(hi: 'विशाल क्षेत्र (देश/विश्व — Internet)', en: 'Global scale (Internet)'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'आदर्श समय विभाजन (100 मिनट Theory मॉक परीक्षा)',
        en: 'Recommended Time Split (100-Min Theory Exam)',
      ),
      headers: [
        BilingualText(hi: 'खंड', en: 'Section'),
        BilingualText(hi: 'प्रश्न प्रकार', en: 'Question Type'),
        BilingualText(hi: 'अनुशंसित समय', en: 'Target Time'),
      ],
      rows: [
        [
          BilingualText(hi: 'प्रारंभ', en: 'Start'),
          BilingualText(hi: 'पूरा प्रश्न-पत्र पढ़ना', en: 'Read paper calmly'),
          BilingualText(hi: '5 मिनट', en: '5 mins'),
        ],
        [
          BilingualText(hi: 'खंड A', en: 'Section A'),
          BilingualText(hi: '20 MCQ + 10 Blank + 10 T/F', en: '20 MCQ + 10 Blank + 10 T/F'),
          BilingualText(hi: '30 मिनट', en: '30 mins'),
        ],
        [
          BilingualText(hi: 'खंड B', en: 'Section B'),
          BilingualText(hi: 'Short व Long उत्तर (आरेख सहित)', en: 'Short & Long answers'),
          BilingualText(hi: '55 मिनट', en: '55 mins'),
        ],
        [
          BilingualText(hi: 'अंतिम जाँच', en: 'Final Review'),
          BilingualText(hi: 'रोल नं., छूटे प्रश्न, वर्तनी', en: 'Check roll no., gaps, typos'),
          BilingualText(hi: '10 मिनट', en: '10 mins'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'Basic Computer Course — 12 अध्यायों का पूर्ण रोडमैप',
        en: 'Complete 12-Chapter Basic Computer Course Roadmap',
      ),
      ascii: r'''  [Ch 1-2: Intro & Hardware/SW] --> [Ch 3-4: I/O & Memory]
                                             |
                                             v
  [Ch 7-8: Notepad & MS Word]   <-- [Ch 5-6: Windows & Paint]
               |
               v
  [Ch 9-10: Internet & Safety]  --> [Ch 11-12: Shortcuts & Final Exam]''',
      caption: BilingualText(
        hi: 'बुनियादी हार्डवेयर समझ से लेकर ऑफिस डॉक्यूमेंट, इंटरनेट, सुरक्षा और अंतिम परीक्षा तक की संपूर्ण यात्रा।',
        en: 'The full learning progression from core hardware concepts to office skills, web safety, and exam readiness.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'उत्कृष्ट दीर्घ उत्तर लेखन संरचना',
        en: 'High-Scoring Long Answer Blueprint',
      ),
      ascii: r'''  +-------------------------------------------------+
  |  1. Definition / Intro (2 crisp lines)          |
  +-------------------------------------------------+
  |  2. Key Points / Bullet List (Underlined terms) |
  +-------------------------------------------------+
  |  3. Simple Diagram OR 2-Column Comparison Table |
  +-------------------------------------------------+
  |  4. Real-World Example + 1-Line Conclusion      |
  +-------------------------------------------------+''',
      caption: BilingualText(
        hi: 'दीर्घ वर्णनात्मक प्रश्नों में साफ़-सुथरे अधिकतम अंक पाने की प्रभावी प्रस्तुति विधि।',
        en: 'Structured writing blueprint that helps examiners spot key concepts effortlessly.',
      ),
    ),
  ],
  shortcuts: [
    'Read Paper First — First 5 minutes calm overview',
    'Attempt Objective First — Build quick momentum',
    'Ctrl + S Every 2 Mins — Essential Practical Exam habit',
    'Underline Keywords — Helps descriptive answer clarity',
    'Avoid Guessing Ctrl+C for Center — Remember Ctrl+E',
    'Remember SMTP = Send, IMAP = Sync, POP3 = Download',
    'Remember RAM = Volatile, ROM = Non-Volatile',
    'Final 10 Mins — Check roll number, numbering & skipped blanks',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'अंतिम परीक्षा में Theory (Objective + Descriptive) और Practical + Viva दोनों शामिल होते हैं।',
      en: 'Final assessment combines Theory (Objective + Descriptive) with Practical + Viva.',
    ),
    BilingualText(
      hi: 'Full Forms (CPU, RAM, ROM, URL, ISP, HTTPS, SMTP, IMAP, OTP, 2FA, PDF) से सीधे पक्के अंक मिलते हैं।',
      en: 'Mastering core full forms guarantees quick, reliable marks.',
    ),
    BilingualText(
      hi: 'तुलनात्मक प्रश्नों का उत्तर हमेशा 2-कॉलम तालिका बनाकर लिखना चाहिए।',
      en: 'Present "Differentiate Between" questions cleanly inside a 2-column table.',
    ),
    BilingualText(
      hi: 'प्रैक्टिकल परीक्षा में फ़ाइल को सही फ़ोल्डर में सही नाम से सेव करना व नियमित Ctrl + S दबाना अनिवार्य है।',
      en: 'During practicals, save to the exact requested folder/name and press Ctrl + S regularly.',
    ),
    BilingualText(
      hi: 'Viva में संक्षिप्त, सटीक और आत्मविश्वासपूर्ण उत्तर दें; बिना आधार अनुमान न लगाएँ।',
      en: 'Keep viva responses concise, honest, and confident.',
    ),
    BilingualText(
      hi: 'अक्सर होने वाली गलतियों (जैसे Chrome = ब्राउज़र, Word = .docx, Center = Ctrl+E) से सतर्क रहें।',
      en: 'Watch out for classic traps (Chrome = browser, Word = .docx, Center = Ctrl+E).',
    ),
    BilingualText(
      hi: 'अंतिम 10 मिनट हमेशा छूटे हुए प्रश्नों, रोल नंबर और वर्तनी की जाँच के लिए रखें।',
      en: 'Reserve the final 10 minutes strictly for checking roll number, blanks, and numbering.',
    ),
    BilingualText(
      hi: 'Basic Course पूरा करने के बाद DCA या ADCA आपका अगला बेहतरीन करियर कदम है।',
      en: 'After Basic Computer Course, advancing to DCA or ADCA builds full job-ready office skills.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_12_p1',
      title: BilingualText(
        hi: 'फाइनल मॉडल प्रैक्टिकल (Paint + Notepad + Word संयोजन)',
        en: 'Full Final Model Practical: Paint, Notepad & Word Combo',
      ),
      objective: BilingualText(
        hi: 'असली अंतिम प्रैक्टिकल परीक्षा की तरह 30 मिनट के समय में तीनों मुख्य प्रोग्रामों का एकीकृत कार्य पूरा करना।',
        en: 'Simulate a timed 30-minute final practical integrating MS Paint, Notepad, and MS Word.',
      ),
      toolName: 'Windows, Paint, Notepad & MS Word',
      duration: '30 mins',
      steps: [
        BilingualText(
          hi: 'Win + E से Documents में "FinalExam_<RollNo>" नाम का एक नया फ़ोल्डर (Ctrl + Shift + N) बनाएँ।',
          en: 'Open File Explorer (Win + E) and create a folder named "FinalExam_Practice" inside Documents.',
        ),
        BilingualText(
          hi: 'MS Paint में अपने संस्थान का साधारण लोगो या घर का चित्र बनाकर इस फ़ोल्डर में logo.png नाम से सेव करें।',
          en: 'Draw a clean simple logo or icon in MS Paint and save it inside the folder as logo.png.',
        ),
        BilingualText(
          hi: 'Notepad में 3 लाइन का छोटा परिचय (UTF-8 में) लिखकर intro.txt नाम से सेव करें और F5 से तारीख जोड़ें।',
          en: 'Write a 3-line introduction in Notepad (UTF-8), add date via F5, and save as intro.txt.',
        ),
        BilingualText(
          hi: 'MS Word खोलें, logo.png इन्सर्ट करें (Wrap Text: Square), नीचे intro.txt का टेक्स्ट पेस्ट कर हेडिंग व 2×3 टेबल जोड़ें और F7 से जाँचें।',
          en: 'In MS Word, insert logo.png (Wrap Text: Square), paste your intro text, add a centered heading and a small 2×3 summary table, and run F7.',
        ),
        BilingualText(
          hi: 'फ़ाइल को Report.docx और Report.pdf दोनों रूपों में उसी फ़ोल्डर में सेव करें।',
          en: 'Save the final document as both Report.docx and Report.pdf inside the same folder.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'एक ही व्यवस्थित फ़ोल्डर में logo.png, intro.txt, Report.docx और Report.pdf चारों फ़ाइलें सही सलामत तैयार मिलती हैं।',
        en: 'One tidy submission folder containing logo.png, intro.txt, Report.docx, and Report.pdf.',
      ),
    ),
    PracticalTask(
      id: 'basic_12_p2',
      title: BilingualText(
        hi: '40-प्रश्न समयबद्ध मॉक टेस्ट अभ्यास',
        en: 'Timed 40-Question Mock Exam Simulation',
      ),
      objective: BilingualText(
        hi: 'इस अध्याय के सभी 40 वस्तुनिष्ठ प्रश्नों को 25 मिनट की समय-सीमा में हल करके अपनी तैयारी का मूल्यांकन करना।',
        en: 'Complete all 40 objective questions in this chapter within a 25-minute timer to benchmark readiness.',
      ),
      toolName: 'Exam Module / Paper & Pen',
      duration: '25 mins',
      steps: [
        BilingualText(
          hi: 'घड़ी या टाइमर को 25 मिनट पर सेट करें और बिना नोट्स देखे शुरुआत करें।',
          en: 'Set a 25-minute timer and put away all notes and textbooks.',
        ),
        BilingualText(
          hi: 'सभी 20 MCQ, 10 Fill-in-the-Blanks और 10 True/False बिना समय बर्बाद किए हल करें।',
          en: 'Attempt all 20 MCQs, 10 Fill-in-the-Blanks, and 10 True/False questions steadily.',
        ),
        BilingualText(
          hi: 'समय पूरा होने पर प्रत्येक गलत उत्तर की व्याख्या ध्यानपूर्वक पढ़ें।',
          en: 'When time finishes, carefully review the bilingual explanation for every missed question.',
        ),
        BilingualText(
          hi: 'जिस अध्याय के प्रश्न गलत हुए हों, केवल उसी अध्याय के नोट्स दोबारा दोहराएँ।',
          en: 'Revisit the notes strictly for any chapter where you made mistakes.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: '32/40 (80%+) या अधिक अंक मिलने पर आपकी तैयारी उत्कृष्ट स्तर की मानी जाती है।',
        en: 'Scoring 32/40 (80%+) or higher indicates strong final exam readiness.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में बिजली जाने या कंप्यूटर बंद होने से अपना काम खोने से कैसे बचेंगे?',
        en: 'How will you protect your practical exam work against sudden power failure or app crashes?',
      ),
      answer: BilingualText(
        hi: 'फ़ाइल खोलते ही पहले 1 मिनट के अंदर ही सही फ़ोल्डर व नाम से Save कर लें। उसके बाद काम के दौरान हर 2 मिनट में Ctrl + S दबाने की आदत बनाए रखें।',
        en: 'Save your blank file into the target folder with the exact requested filename within the first minute, then press Ctrl + S every 2 minutes throughout the exam.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Viva में परीक्षक पूछें कि "Word में फ़ाइल बनाने के बाद PDF में क्यों भेजते हैं?" — तो क्या सटीक उत्तर देंगे?',
        en: 'During a Viva, the examiner asks why we export Word files to PDF before sending — what concise answer will you give?',
      ),
      answer: BilingualText(
        hi: 'PDF (Portable Document Format) हर मोबाइल, कंप्यूटर और प्रिंटर पर बिल्कुल एक समान लेआउट व फ़ॉन्ट में खुलता है और सामने वाला आसानी से उसमें अनचाहा बदलाव नहीं कर सकता।',
        en: 'PDF (Portable Document Format) preserves exact fonts, tables, and layout across every device and printer, and prevents accidental edits by the recipient.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'प्रैक्टिकल जमा करने से पहले अंतिम 2 मिनट में कौन सी 3 चीज़ें जाँचनी चाहिए?',
        en: 'Which 3 checks should you run during the last 2 minutes before submitting your practical?',
      ),
      answer: BilingualText(
        hi: '(1) फ़ाइल सही फ़ोल्डर और निर्देशित नाम/एक्सटेंशन में सेव है। (2) अंतिम बदलाव Save (Ctrl + S) हो चुके हैं और फ़ाइल दोबारा खुलती है। (3) Word में F7 द्वारा कोई बड़ी स्पेलिंग गलती नहीं बची।',
        en: '(1) File sits inside the exact folder with the requested name/extension. (2) Latest edits are saved (Ctrl + S) and reopen cleanly. (3) No glaring spelling mistakes remain after F7.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 Mixed Mock MCQs covering entire Basic Computer Course (all unique EN prompts!)
    ExamQuestion(
      id: 'basic_12_q1',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'आधुनिक कंप्यूटर के जनक (Father of Computer) किसे माना जाता है?',
        en: 'Who is widely recognized as the Father of Computers?',
      ),
      options: [
        BilingualText(hi: 'Charles Babbage', en: 'Charles Babbage'),
        BilingualText(hi: 'Tim Berners-Lee', en: 'Tim Berners-Lee'),
        BilingualText(hi: 'Alan Turing', en: 'Alan Turing'),
        BilingualText(hi: 'Dennis Ritchie', en: 'Dennis Ritchie'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Charles Babbage ने Analytical Engine की परिकल्पना की थी।',
        en: 'Charles Babbage conceptualized the mechanical Analytical Engine.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q2',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कंप्यूटर को "मस्तिष्क" (Brain of Computer) किस घटक को कहा जाता है?',
        en: 'Which component is popularly called the brain of the computer?',
      ),
      options: [
        BilingualText(hi: 'Monitor', en: 'Monitor'),
        BilingualText(hi: 'CPU', en: 'CPU'),
        BilingualText(hi: 'Printer', en: 'Printer'),
        BilingualText(hi: 'UPS', en: 'UPS'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'CPU (Central Processing Unit) सभी गणनाएँ व नियंत्रण कार्य करता है।',
        en: 'The CPU executes all arithmetic, logic, and control operations.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q3',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सा एक Output Device है?',
        en: 'Which of the following is an Output Device?',
      ),
      options: [
        BilingualText(hi: 'Keyboard', en: 'Keyboard'),
        BilingualText(hi: 'Scanner', en: 'Scanner'),
        BilingualText(hi: 'Projector', en: 'Projector'),
        BilingualText(hi: 'Microphone', en: 'Microphone'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Projector दृश्य आउटपुट देता है; बाकी तीनों इनपुट डिवाइस हैं।',
        en: 'A Projector displays output; the other three gather input.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q4',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'फाइनल परीक्षा के लिए पहचानें: निम्न में से कौन हार्डवेयर और यूज़र के बीच चलने वाला सिस्टम सॉफ्टवेयर है?',
        en: 'In final exam identification, which option represents system software bridging hardware and user?',
      ),
      options: [
        BilingualText(hi: 'MS Word', en: 'MS Word'),
        BilingualText(hi: 'Windows 11 Operating System', en: 'Windows 11 Operating System'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
        BilingualText(hi: 'Google Chrome', en: 'Google Chrome'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Operating System हार्डवेयर व अन्य ऐप्स को चलाने वाला सिस्टम सॉफ़्टवेयर है।',
        en: 'Windows 11 is an operating system (system software).',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q5',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '1 Byte में कुल कितने Bits होते हैं?',
        en: 'How many Bits are contained in 1 Byte?',
      ),
      options: [
        BilingualText(hi: '2 Bits', en: '2 Bits'),
        BilingualText(hi: '4 Bits', en: '4 Bits'),
        BilingualText(hi: '8 Bits', en: '8 Bits'),
        BilingualText(hi: '16 Bits', en: '16 Bits'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '8 Bits = 1 Byte (और 4 Bits = 1 Nibble)।',
        en: '1 Byte consists of exactly 8 Bits.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q6',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'बिजली चले जाने पर कंप्यूटर को कुछ मिनट तक चालू रखने वाला बैकअप उपकरण कौन सा है?',
        en: 'Which power device keeps a desktop running briefly during a sudden electricity cut?',
      ),
      options: [
        BilingualText(hi: 'USB', en: 'USB'),
        BilingualText(hi: 'UPS', en: 'UPS'),
        BilingualText(hi: 'ALU', en: 'ALU'),
        BilingualText(hi: 'Modem', en: 'Modem'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'UPS (Uninterruptible Power Supply) फ़ाइल सेव कर सुरक्षित शटडाउन का समय देता है।',
        en: 'UPS stands for Uninterruptible Power Supply.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q7',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सी मेमोरी बिजली बंद होने पर अपना डेटा खो देती है?',
        en: 'Which memory loses all stored contents the moment power turns off?',
      ),
      options: [
        BilingualText(hi: 'SSD', en: 'SSD'),
        BilingualText(hi: 'HDD', en: 'HDD'),
        BilingualText(hi: 'ROM', en: 'ROM'),
        BilingualText(hi: 'RAM', en: 'RAM'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'RAM अस्थायी (Volatile) कार्यशील मेमोरी होती है।',
        en: 'RAM is volatile memory; SSD, HDD, and ROM retain data without power.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q8',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PDF का पूरा नाम क्या होता है?',
        en: 'What is the full form of PDF?',
      ),
      options: [
        BilingualText(hi: 'Personal Data File', en: 'Personal Data File'),
        BilingualText(hi: 'Portable Document Format', en: 'Portable Document Format'),
        BilingualText(hi: 'Print Display Form', en: 'Print Display Form'),
        BilingualText(hi: 'Public Digital Folder', en: 'Public Digital Folder'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'PDF हर डिवाइस पर एक समान रूप से खुलने वाला पोर्टेबल फ़ॉर्मेट है।',
        en: 'PDF stands for Portable Document Format.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q9',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक ही कमरे या ऑफिस में जुड़े छोटे कंप्यूटर नेटवर्क को क्या कहते हैं?',
        en: 'What is a small network connecting computers within one room or office called?',
      ),
      options: [
        BilingualText(hi: 'LAN', en: 'LAN'),
        BilingualText(hi: 'WAN', en: 'WAN'),
        BilingualText(hi: 'URL', en: 'URL'),
        BilingualText(hi: 'DPI', en: 'DPI'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'LAN = Local Area Network; विश्वव्यापी नेटवर्क WAN (जैसे Internet) कहलाता है।',
        en: 'LAN stands for Local Area Network.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q10',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'प्रिंटर की गुणवत्ता (Print Resolution) सामान्यतः किस इकाई में मापी जाती है?',
        en: 'Printer output resolution quality is commonly measured in:',
      ),
      options: [
        BilingualText(hi: 'Mbps', en: 'Mbps'),
        BilingualText(hi: 'DPI', en: 'DPI'),
        BilingualText(hi: 'GB', en: 'GB'),
        BilingualText(hi: 'Hz', en: 'Hz'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'DPI (Dots Per Inch) जितना अधिक होगा, प्रिंट उतना ही साफ़ दिखेगा।',
        en: 'DPI stands for Dots Per Inch.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q11',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सा एक सही ईमेल पता (Valid Email Address) है?',
        en: 'Which of the following is a properly formatted valid email address?',
      ),
      options: [
        BilingualText(hi: 'rahul gmail.com', en: 'rahul gmail.com'),
        BilingualText(hi: 'rahul@@gmail.com', en: 'rahul@@gmail.com'),
        BilingualText(hi: 'rahul.k@gmail.com', en: 'rahul.k@gmail.com'),
        BilingualText(hi: 'www.rahul.com', en: 'www.rahul.com'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'सही ईमेल पते में बिना स्पेस के बिल्कुल एक @ और एक डोमेन होता है।',
        en: 'A valid email contains zero spaces, exactly one @, and a valid domain.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q12',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सामान्य रूप से Delete की गई फ़ाइलें कहाँ जाकर रुकती हैं?',
        en: 'Where do normally deleted Windows files temporarily rest?',
      ),
      options: [
        BilingualText(hi: 'Control Panel', en: 'Control Panel'),
        BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
        BilingualText(hi: 'Taskbar', en: 'Taskbar'),
        BilingualText(hi: 'BIOS', en: 'BIOS'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Recycle Bin से फ़ाइलें गलती होने पर Restore की जा सकती हैं।',
        en: 'Deleted items stay recoverable inside the Recycle Bin until emptied.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q13',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Paint में बने चित्र को पारदर्शी या स्पष्ट वेब गुणवत्ता के लिए प्रायः किस एक्सटेंशन में सेव किया जाता है?',
        en: 'Which extension is commonly used by default in modern MS Paint for crisp saved graphics?',
      ),
      options: [
        BilingualText(hi: '.png', en: '.png'),
        BilingualText(hi: '.txt', en: '.txt'),
        BilingualText(hi: '.docx', en: '.docx'),
        BilingualText(hi: '.mp3', en: '.mp3'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'आधुनिक MS Paint डिफ़ॉल्ट रूप से .png इमेज फ़ॉर्मेट उपयोग करता है।',
        en: 'Modern MS Paint defaults to lossless .png format.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q14',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'BIOS का पूरा नाम क्या होता है?',
        en: 'What is the full form of BIOS?',
      ),
      options: [
        BilingualText(hi: 'Basic Input Output System', en: 'Basic Input Output System'),
        BilingualText(hi: 'Binary Internal OS', en: 'Binary Internal OS'),
        BilingualText(hi: 'Base Internet Online Service', en: 'Base Internet Online Service'),
        BilingualText(hi: 'Backup Index OS', en: 'Backup Index OS'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'BIOS कंप्यूटर चालू होते समय हार्डवेयर की प्रारंभिक जाँच (POST) करता है।',
        en: 'BIOS runs initial startup hardware checks when a PC boots.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q15',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पेन ड्राइव, कीबोर्ड और माउस को कंप्यूटर से जोड़ने वाले मानक पोर्ट का नाम क्या है?',
        en: 'What is the standard port used to connect keyboards, mice, and flash drives?',
      ),
      options: [
        BilingualText(hi: 'HDMI', en: 'HDMI'),
        BilingualText(hi: 'USB', en: 'USB'),
        BilingualText(hi: 'VGA', en: 'VGA'),
        BilingualText(hi: 'RJ-45', en: 'RJ-45'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'USB (Universal Serial Bus) सर्वाधिक प्रचलित प्लग-एंड-प्ले पोर्ट है।',
        en: 'USB stands for Universal Serial Bus.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q16',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'UPI का पूरा नाम क्या है?',
        en: 'What does UPI stand for in digital Indian payments?',
      ),
      options: [
        BilingualText(hi: 'Unified Payments Interface', en: 'Unified Payments Interface'),
        BilingualText(hi: 'Universal Phone Internet', en: 'Universal Phone Internet'),
        BilingualText(hi: 'Unique Pay Index', en: 'Unique Pay Index'),
        BilingualText(hi: 'User Portal ID', en: 'User Portal ID'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'UPI तुरंत 24×7 बैंक-टू-बैंक डिजिटल भुगतान प्रणाली है।',
        en: 'UPI stands for Unified Payments Interface.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q17',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कागज़ पर छपी तस्वीर या दस्तावेज़ को कंप्यूटर में डिजिटल कॉपी के रूप में बदलने वाला उपकरण कौन सा है?',
        en: 'Which device converts printed paper pages into digital image files on a computer?',
      ),
      options: [
        BilingualText(hi: 'Speaker', en: 'Speaker'),
        BilingualText(hi: 'Plotter', en: 'Plotter'),
        BilingualText(hi: 'Scanner', en: 'Scanner'),
        BilingualText(hi: 'Monitor', en: 'Monitor'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Scanner हार्ड कॉपी को सॉफ्ट कॉपी (डिजिटल छवि/PDF) में बदलता है।',
        en: 'A Scanner digitizes physical hard copies into soft copies.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q18',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'HTML का पूरा नाम क्या होता है?',
        en: 'What is the full form of HTML?',
      ),
      options: [
        BilingualText(hi: 'HyperText Markup Language', en: 'HyperText Markup Language'),
        BilingualText(hi: 'High Transfer Mail Link', en: 'High Transfer Mail Link'),
        BilingualText(hi: 'Home Text Main Layout', en: 'Home Text Main Layout'),
        BilingualText(hi: 'Hyper Tool Machine Logic', en: 'Hyper Tool Machine Logic'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'HTML वेबपेज बनाने की आधारभूत मार्कअप भाषा है।',
        en: 'HTML is the standard markup language for structuring web pages.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q19',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कंप्यूटर स्क्रीन पर दिखने वाली सबसे छोटी चमकती इकाई (बिंदु) क्या कहलाती है?',
        en: 'What is the smallest single illuminated dot forming an image on a monitor?',
      ),
      options: [
        BilingualText(hi: 'Byte', en: 'Byte'),
        BilingualText(hi: 'Pixel', en: 'Pixel'),
        BilingualText(hi: 'Cursor', en: 'Cursor'),
        BilingualText(hi: 'Folder', en: 'Folder'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Pixel (Picture Element) से मिलकर पूरी डिजिटल छवि बनती है।',
        en: 'Pixels combine together to render digital displays and photos.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_q20',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'दीर्घ वर्णनात्मक उत्तर लिखते समय कौन सी विधि सबसे अच्छे अंक दिलाती है?',
        en: 'Which writing style earns the strongest marks in long descriptive exam questions?',
      ),
      options: [
        BilingualText(hi: 'बिना स्पेस का एक बड़ा पैराग्राफ', en: 'One unbroken dense paragraph'),
        BilingualText(hi: 'हेडिंग, बुलेट पॉइंट्स, आरेख व उदाहरण सहित', en: 'Clear headings, bullets, diagram & example'),
        BilingualText(hi: 'केवल एक पंक्ति का उत्तर', en: 'A single-line reply'),
        BilingualText(hi: 'प्रश्न संख्या न लिखना', en: 'Omitting question numbers'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'व्यवस्थित हेडिंग, तालिका और आरेख परीक्षक को स्पष्ट मूल्यांकन में सहायता देते हैं।',
        en: 'Structured answers make grading clear and highlight understanding immediately.',
      ),
    ),
    // 10 Fill in the Blanks (all unique EN prompts!)
    ExamQuestion(
      id: 'basic_12_fb1',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CPU का पूरा नाम ________ है।',
        en: 'The full form of CPU is ________.',
      ),
      acceptedAnswers: ['central processing unit'],
      explanation: BilingualText(
        hi: 'CPU कंप्यूटर का मुख्य प्रोसेसिंग मस्तिष्क है।',
        en: 'CPU stands for Central Processing Unit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb2',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'RAM का पूरा नाम ________ है।',
        en: 'The full form of RAM is ________.',
      ),
      acceptedAnswers: ['random access memory'],
      explanation: BilingualText(
        hi: 'RAM एक अस्थायी मुख्य मेमोरी है।',
        en: 'RAM stands for Random Access Memory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb3',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ROM का पूरा नाम ________ है।',
        en: 'The full form of ROM is ________.',
      ),
      acceptedAnswers: ['read only memory', 'read-only memory'],
      explanation: BilingualText(
        hi: 'ROM स्थायी बूट निर्देश सहेजती है।',
        en: 'ROM stands for Read Only Memory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb4',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '1024 Megabytes (MB) बराबर 1 ________ होता है।',
        en: '1024 Megabytes (MB) equal 1 ________.',
      ),
      acceptedAnswers: ['gb', 'gigabyte', 'gigabytes'],
      explanation: BilingualText(
        hi: '1024 MB = 1 GB और 1024 GB = 1 TB।',
        en: '1024 MB make 1 Gigabyte (GB).',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb5',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर को सुरक्षित रूप से बंद करने के लिए ________ विकल्प चुनते हैं।',
        en: 'To safely power off a computer via software, choose ________.',
      ),
      acceptedAnswers: ['shut down', 'shutdown'],
      explanation: BilingualText(
        hi: 'हमेशा Start Menu → Power → Shut down से ही बंद करें।',
        en: 'Always power off cleanly using Shut down.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb6',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रिंटर द्वारा कागज़ पर छपी प्रति को ________ कॉपी कहा जाता है।',
        en: 'A printed physical copy produced on paper is called a ________ copy.',
      ),
      acceptedAnswers: ['hard'],
      explanation: BilingualText(
        hi: 'स्क्रीन पर दिखने वाली Soft Copy और कागज़ पर छपी Hard Copy।',
        en: 'Printed output is hard copy; screen output is soft copy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb7',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'LAN का पूरा नाम ________ है।',
        en: 'The full form of LAN is ________.',
      ),
      acceptedAnswers: ['local area network'],
      explanation: BilingualText(
        hi: 'LAN एक सीमित भवन या लैब के नेटवर्क को जोड़ता है।',
        en: 'LAN stands for Local Area Network.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb8',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word में चयनित टेक्स्ट को Bold करने का शॉर्टकट ________ है।',
        en: 'The shortcut to make selected text Bold in MS Word is ________.',
      ),
      acceptedAnswers: ['ctrl+b', 'ctrl + b'],
      explanation: BilingualText(
        hi: 'Ctrl + B से Bold, I से Italic और U से Underline होता है।',
        en: 'Ctrl + B toggles Bold formatting.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb9',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'USB का पूरा नाम ________ है।',
        en: 'The full form of USB is ________.',
      ),
      acceptedAnswers: ['universal serial bus'],
      explanation: BilingualText(
        hi: 'USB मानक प्लग-एंड-प्ले इंटरफ़ेस है।',
        en: 'USB stands for Universal Serial Bus.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_fb10',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक दस्तावेज़ में अंतिम 10 मिनट हमेशा रोल नंबर व उत्तर ________ के लिए रखने चाहिए।',
        en: 'Always reserve the final 10 minutes of an exam for ________.',
      ),
      acceptedAnswers: ['revision', 'review', 'checking'],
      explanation: BilingualText(
        hi: 'अंतिम रिवीज़न से छोटी गलतियाँ और छूटे प्रश्न पकड़े जाते हैं।',
        en: 'Final revision catches accidental skips and numbering errors.',
      ),
    ),
    // 10 True / False (all unique EN prompts!)
    ExamQuestion(
      id: 'basic_12_tf1',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Keyboard और Mouse दोनों इनपुट डिवाइस के उदाहरण हैं।',
        en: 'Both Keyboard and Mouse are examples of input devices.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — ये यूज़र से निर्देश लेकर कंप्यूटर में भेजते हैं।',
        en: 'True — both supply commands and data into the computer.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf2',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Software को हाथों से छूकर महसूस किया जा सकता है।',
        en: 'Computer software can be physically touched with your hands.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — केवल Hardware को छुआ जा सकता है; Software प्रोग्रामों का समूह है।',
        en: 'False — Hardware is tangible; Software consists of digital instructions.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf3',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '1 Terabyte (TB) में 1024 Gigabytes (GB) होते हैं।',
        en: '1 Terabyte (TB) equals 1024 Gigabytes (GB).',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — बाइनरी स्टोरेज क्रम में 1 TB = 1024 GB।',
        en: 'True — 1024 GB make 1 TB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf4',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अंतिम परीक्षा में "Center Align" का सही शॉर्टकट Ctrl + C होता है।',
        en: 'The correct shortcut for Center Align in MS Word is Ctrl + C.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Ctrl + C Copy करता है; Center Align का सही शॉर्टकट Ctrl + E है।',
        en: 'False — Ctrl + C copies; Center Align is Ctrl + E.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf5',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Basic Computer Course पूरा करने के बाद DCA या ADCA आगे का उन्नत पाठ्यक्रम है।',
        en: 'DCA and ADCA are natural next-level courses after completing Basic Computer Course.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इनमें Excel, PowerPoint, Tally Prime और डेटाबेस आदि शामिल होते हैं।',
        en: 'True — they build deeper skills in Excel, PowerPoint, Tally, and databases.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf6',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'PDF फ़ाइल अलग-अलग डिवाइसों पर खोलने पर अपना पेज लेआउट हमेशा बदल लेती है।',
        en: 'PDF files routinely scramble their page layout when opened on different devices.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — PDF का मुख्य लाभ ही यही है कि वह हर जगह एक समान दिखती है।',
        en: 'False — PDF specifically preserves identical layout across devices.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf7',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में हर 2 मिनट पर Ctrl + S दबाना एक सुरक्षित आदत है।',
        en: 'Pressing Ctrl + S every couple of minutes during a practical exam is a smart habit.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इससे अचानक बिजली या क्रैश होने पर काम सुरक्षित रहता है।',
        en: 'True — regular saving prevents losing finished work.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf8',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'WAN का अर्थ Local Area Network होता है।',
        en: 'WAN stands for Local Area Network.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — WAN का अर्थ Wide Area Network होता है।',
        en: 'False — WAN stands for Wide Area Network.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf9',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Viva में संक्षिप्त, विनम्र और सटीक उत्तर देना अच्छा प्रभाव डालता है।',
        en: 'Giving concise, polite, and accurate answers leaves a strong impression in a Viva.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — अनावश्यक भटकाव या गलत अनुमान से बचना चाहिए।',
        en: 'True — clarity and honesty always score best.',
      ),
    ),
    ExamQuestion(
      id: 'basic_12_tf10',
      courseId: 'basic',
      chapterId: 'basic_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Desktop के ऊपर सीधे हार्डवेयर पुर्ज़े लगे होते हैं।',
        en: 'A Windows Desktop is a physical hardware part attached inside the CPU cabinet.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Desktop Windows की पहली मुख्य सॉफ्टवेयर स्क्रीन होती है।',
        en: 'False — Desktop is the main graphical home screen of the OS.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. Hardware और Software में दो अंतर लिखिए।',
        en: '1. State two differences between Hardware and Software.',
      ),
      answer: BilingualText(
        hi: '(1) Hardware कंप्यूटर के भौतिक भाग हैं जिन्हें छू सकते हैं (CPU, Mouse); Software प्रोग्रामों का समूह है जिन्हें छू नहीं सकते (Windows, Word)। (2) Hardware खराब होने पर मरम्मत/बदलना पड़ता है; Software री-इंस्टॉल या अपडेट हो सकता है।',
        en: '(1) Hardware is tangible physical gear (CPU, Mouse); Software is intangible code/programs (Windows, Word). (2) Hardware requires physical repair/replacement; Software can be updated or reinstalled.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. RAM और ROM में मुख्य अंतर स्पष्ट कीजिए।',
        en: '2. Differentiate clearly between RAM and ROM.',
      ),
      answer: BilingualText(
        hi: 'RAM (Random Access Memory) अस्थायी/Volatile मेमोरी है जिसमें चालू काम रहता है और बिजली बंद होने पर मिट जाता है। ROM (Read Only Memory) स्थायी/Non-volatile है जो बूट निर्देश सुरक्षित रखती है।',
        en: 'RAM (Random Access Memory) is volatile temporary memory holding active tasks. ROM (Read Only Memory) is non-volatile permanent memory storing boot firmware.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. परीक्षा में लिखने हेतु 5 प्रमुख Full Forms लिखिए।',
        en: '3. Write five important exam full forms (CPU, URL, HTTP, SMTP, PDF).',
      ),
      answer: BilingualText(
        hi: 'CPU: Central Processing Unit | URL: Uniform Resource Locator | HTTP: HyperText Transfer Protocol | SMTP: Simple Mail Transfer Protocol | PDF: Portable Document Format।',
        en: 'CPU: Central Processing Unit | URL: Uniform Resource Locator | HTTP: HyperText Transfer Protocol | SMTP: Simple Mail Transfer Protocol | PDF: Portable Document Format.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. LAN और WAN में क्या अंतर है?',
        en: '4. Differentiate between LAN and WAN.',
      ),
      answer: BilingualText(
        hi: 'LAN (Local Area Network) एक कमरे, लैब या ऑफिस जैसे सीमित क्षेत्र को जोड़ता है। WAN (Wide Area Network) शहरों, देशों और पूरी दुनिया (जैसे Internet) को जोड़ता है।',
        en: 'LAN (Local Area Network) connects devices in a small area like an office or lab. WAN (Wide Area Network) spans cities, countries, and the entire globe (e.g., the Internet).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. Hard Copy और Soft Copy से आप क्या समझते हैं?',
        en: '5. What is meant by Hard Copy and Soft Copy?',
      ),
      answer: BilingualText(
        hi: 'मॉनिटर पर दिखने वाली या फ़ाइल के रूप में सेव डिजिटल कॉपी Soft Copy कहलाती है। प्रिंटर से कागज़ पर निकली भौतिक कॉपी Hard Copy कहलाती है।',
        en: 'Digital files viewed on screen are Soft Copies. Physical printed pages produced by a printer are Hard Copies.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. 100 मिनट की थ्योरी परीक्षा के लिए समय कैसे बाँटेंगे?',
        en: '6. How would you divide your time during a 100-minute theory exam?',
      ),
      answer: BilingualText(
        hi: 'पहले 5 मिनट प्रश्न-पत्र पढ़ने, 30 मिनट Objective (MCQ/Blank/TF), 55 मिनट Short और Long उत्तर, तथा अंतिम 10 मिनट रोल नंबर, प्रश्न संख्या और छूटे उत्तरों की जाँच में।',
        en: 'Spend 5 mins reading calmly, 30 mins on Objective items, 55 mins on Short/Long answers, and the final 10 mins reviewing roll number, blanks, and numbering.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. प्रैक्टिकल परीक्षा के दौरान कौन सी 3 बातें ध्यान में रखनी चाहिए?',
        en: '7. State three rules to keep in mind during a practical exam.',
      ),
      answer: BilingualText(
        hi: '(1) दिए गए निर्देशानुसार सही फ़ोल्डर व नाम से फ़ाइल सेव करें। (2) हर 2 मिनट पर Ctrl + S दबाएँ। (3) जमा करने से पहले फ़ाइल की वर्तनी व साफ़ लेआउट जाँच लें।',
        en: '(1) Save in the exact requested folder and filename. (2) Press Ctrl + S every 2 minutes. (3) Check spelling and neat layout before submission.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. विद्यार्थियों द्वारा की जाने वाली कोई 3 सामान्य परीक्षा गलतियाँ लिखिए।',
        en: '8. Mention any three common student mistakes in basic computer exams.',
      ),
      answer: BilingualText(
        hi: '(1) Center Align को Ctrl + C लिखना (सही: Ctrl + E)। (2) Google Chrome को Search Engine लिखना (सही: Web Browser)। (3) MS Word का आधुनिक एक्सटेंशन .doc लिखना (सही: .docx)।',
        en: '(1) Writing Ctrl + C for Center Align (correct: Ctrl + E). (2) Calling Chrome a search engine (correct: browser). (3) Writing .doc for modern Word (correct: .docx).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. UPS क्या होता है और डेस्कटॉप के लिए यह क्यों आवश्यक है?',
        en: '9. What is a UPS and why is it vital for desktop PCs?',
      ),
      answer: BilingualText(
        hi: 'UPS (Uninterruptible Power Supply) बिजली जाते ही बैटरी से तुरंत पावर देता है। यह डेस्कटॉप यूज़र को काम सेव करके सुरक्षित Shut down करने का समय देता है।',
        en: 'A UPS (Uninterruptible Power Supply) delivers instant battery power during outages, giving users time to save work and shut down safely.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. Basic Computer Course के बाद आप आगे क्या सीख सकते हैं?',
        en: '10. What courses or skills can you pursue next after Basic Computer Course?',
      ),
      answer: BilingualText(
        hi: 'अगले चरण में DCA या ADCA करके MS Excel (फ़ॉर्मूले, चार्ट), MS PowerPoint, Tally Prime (अकाउंटिंग व GST), डेटाबेस व हिंदी/अंग्रेज़ी टाइपिंग में निपुणता पाई जा सकती है।',
        en: 'You can progress to DCA or ADCA to master MS Excel formulas and charts, PowerPoint, Tally Prime with GST, databases, and fast bilingual typing.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. Basic Computer Course की अंतिम परीक्षा के लिए पूर्ण तैयारी रणनीति (Theory, Practical, Viva एवं समय प्रबंधन) लिखिए।',
        en: '1. Write a complete final exam preparation strategy covering Theory, Practical, Viva, and Time Management.',
      ),
      outlineAnswer: BilingualText(
        hi: 'Theory रणनीति: (1) Objective प्रश्नों के लिए Full Forms, एक्सटेंशन, Run कमांड व शॉर्टकट पक्के करें। (2) Short/Long उत्तर हमेशा हेडिंग, बुलेट, 2-कॉलम तालिका और सरल ब्लॉक आरेख से लिखें।\nसमय प्रबंधन (100 मि.): 5 मि. पेपर पढ़ना → 30 मि. Objective → 55 मि. वर्णनात्मक → 10 मि. अंतिम जाँच।\nPractical रणनीति: फ़ाइल को शुरू में ही सही फ़ोल्डर में नाम देकर सेव करें, हर 2 मि. पर Ctrl + S दबाएँ, और Word में F7 Spell Check अवश्य चलाएँ।\nViva रणनीति: सीधे बैठें, संक्षिप्त व सटीक उत्तर दें, और प्रैक्टिकल में प्रयुक्त टूल्स के नाम स्पष्ट रखें।',
        en: 'Theory Strategy: (1) Drill Full Forms, extensions, Run commands, and shortcuts for objective accuracy. (2) Structure descriptive answers with headings, bullets, 2-column tables, and crisp diagrams.\nTime Split (100 mins): 5 mins read → 30 mins objective → 55 mins descriptive → 10 mins final check.\nPractical Strategy: Save immediately into the specified folder/name, press Ctrl + S every 2 mins, and run F7 spell check.\nViva Strategy: Stay calm, respond concisely and honestly, and recall the tools used during your task.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. परीक्षा में सर्वाधिक पूछे जाने वाले 15 महत्वपूर्ण Full Forms और उनके संक्षिप्त कार्य लिखिए।',
        en: '2. List 15 high-frequency exam Full Forms along with their brief one-line meanings.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. CPU — Central Processing Unit (मस्तिष्क)।\n2. ALU — Arithmetic Logic Unit (गणना/तर्क)।\n3. RAM — Random Access Memory (अस्थायी मेमोरी)।\n4. ROM — Read Only Memory (स्थायी मेमोरी)।\n5. SSD — Solid State Drive (तेज़ स्टोरेज)।\n6. USB — Universal Serial Bus (मानक पोर्ट)।\n7. BIOS — Basic Input Output System (बूट जाँच)।\n8. UPS — Uninterruptible Power Supply (पावर बैकअप)।\n9. WWW — World Wide Web (वेबपेज सेवा)।\n10. URL — Uniform Resource Locator (वेब पता)।\n11. ISP — Internet Service Provider (कनेक्शन कंपनी)।\n12. HTTPS — HyperText Transfer Protocol Secure।\n13. SMTP — Simple Mail Transfer Protocol (ईमेल भेजना)।\n14. PDF — Portable Document Format।\n15. OTP / 2FA — One-Time Password / Two-Factor Authentication।',
        en: '1. CPU — Central Processing Unit.\n2. ALU — Arithmetic Logic Unit.\n3. RAM — Random Access Memory (volatile).\n4. ROM — Read Only Memory (non-volatile).\n5. SSD — Solid State Drive.\n6. USB — Universal Serial Bus.\n7. BIOS — Basic Input Output System.\n8. UPS — Uninterruptible Power Supply.\n9. WWW — World Wide Web.\n10. URL — Uniform Resource Locator.\n11. ISP — Internet Service Provider.\n12. HTTPS — HyperText Transfer Protocol Secure.\n13. SMTP — Simple Mail Transfer Protocol.\n14. PDF — Portable Document Format.\n15. OTP / 2FA — One-Time Password / Two-Factor Authentication.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. कंप्यूटर के चार प्रमुख तुलनात्मक जोड़ों (RAM vs ROM, Hardware vs Software, Notepad vs MS Word, Browser vs Search Engine) को संक्षेप में समझाइए।',
        en: '3. Compare four essential exam pairs: RAM vs ROM, Hardware vs Software, Notepad vs MS Word, and Browser vs Search Engine.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. RAM बनाम ROM: RAM अस्थायी (volatile) व read-write है; ROM स्थायी (non-volatile) व बूट निर्देश रखती है।\n2. Hardware बनाम Software: Hardware भौतिक छूने योग्य उपकरण (CPU, Monitor); Software डिजिटल प्रोग्राम व निर्देश (Windows, Word)।\n3. Notepad बनाम MS Word: Notepad (.txt) केवल प्लेन टेक्स्ट व तेज़ कोडिंग हेतु; MS Word (.docx) बोल्ड, टेबल, चित्र, लेआउट व मेल मर्ज युक्त पूर्ण वर्ड प्रोसेसर।\n4. Browser बनाम Search Engine: Browser (Chrome, Edge) कंप्यूटर पर इंस्टॉल ऐप जो साइट खोलता है; Search Engine (Google, Bing) वेबसाइट जो कीवर्ड से जानकारी खोजती है।',
        en: '1. RAM vs ROM: RAM is volatile read/write workspace; ROM is non-volatile startup firmware.\n2. Hardware vs Software: Hardware is tangible equipment; Software consists of executable programs.\n3. Notepad vs MS Word: Notepad (.txt) handles fast plain text; MS Word (.docx) provides full formatting, tables, images, and Mail Merge.\n4. Browser vs Search Engine: A Browser (Chrome, Edge) is an installed app opening pages; a Search Engine (Google, Bing) is a website locating relevant links.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. विद्यार्थियों द्वारा परीक्षा में अक्सर की जाने वाली 7 सामान्य गलतियों और उनके सही समाधान लिखिए।',
        en: '4. Explain seven common student mistakes in Basic Computer exams and state the correct answer for each.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Center Align = Ctrl + C → सही: Ctrl + E (Ctrl + C Copy करता है)।\n2. Chrome = Search Engine → सही: Chrome Web Browser है, Google Search सर्च इंजन है।\n3. MS Word एक्सटेंशन = .doc → सही: Word 2007+ का डिफ़ॉल्ट .docx है।\n4. RAM = स्थायी मेमोरी → सही: RAM अस्थायी (Volatile) और ROM स्थायी है।\n5. SMTP = ईमेल प्राप्त करना → सही: SMTP भेजता है; IMAP/POP3 प्राप्त करते हैं।\n6. .html बिना All Files सेव करना → सही: "All Files (*.*)" चुनें ताकि .html.txt न बने।\n7. UPI PIN पैसे पाने में डालना → सही: पैसे प्राप्त करने में कभी PIN नहीं लगता।',
        en: '1. Center Align = Ctrl + C → Correct: Ctrl + E (Ctrl + C copies).\n2. Chrome = Search Engine → Correct: Chrome is a browser; Google Search is a search engine.\n3. Modern Word extension = .doc → Correct: .docx since Word 2007.\n4. RAM = permanent → Correct: RAM is volatile; ROM is non-volatile.\n5. SMTP = receive mail → Correct: SMTP sends; IMAP/POP3 receive.\n6. Saving .html without All Files → Correct: Choose "All Files (*.*)" to avoid .html.txt.\n7. Entering UPI PIN to receive money → Correct: Never enter UPI PIN to receive funds.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. अंतिम सप्ताह (7-दिन) की रिवीज़न योजना और Basic Course के बाद आगे के करियर/पाठ्यक्रम विकल्पों का वर्णन कीजिए।',
        en: '5. Outline the 7-day final revision plan and describe next-step courses and career skills after Basic Computer Course.',
      ),
      outlineAnswer: BilingualText(
        hi: '7-दिन की रिवीज़न योजना:\n- दिन 1–2: अध्याय 1–4 (इतिहास, हार्डवेयर, I/O, मेमोरी इकाइयाँ)।\n- दिन 3: अध्याय 5–6 (Windows, File Explorer व MS Paint प्रैक्टिकल)।\n- दिन 4: अध्याय 7–8 (Notepad UTF-8/.LOG व MS Word पत्र/टेबल)।\n- दिन 5: अध्याय 9–10 (इंटरनेट, HTTPS, ईमेल Bcc, मैलवेयर, 2FA व 1930)।\n- दिन 6: अध्याय 11–12 (Function Keys, Windows शॉर्टकट्स, Full Forms और समयबद्ध मॉक टेस्ट)।\n- दिन 7: हल्का दोहराव, प्रैक्टिकल चेकलिस्ट और परीक्षा से पहले अच्छी नींद।\n\nआगे की राह: DCA (6 महीने) या ADCA (1 वर्ष) करके MS Excel, PowerPoint, Tally Prime (GST), डेटाबेस व हिंदी-अंग्रेज़ी टाइपिंग सीखें — ये कौशल कंप्यूटर ऑपरेटर, डेटा एंट्री, अकाउंटिंग सहायक व सरकारी परीक्षाओं में सीधे काम आते हैं।',
        en: '7-Day Revision Plan:\n- Days 1–2: Chapters 1–4 (Fundamentals, Hardware, I/O, Memory units).\n- Day 3: Chapters 5–6 (Windows, File Explorer & MS Paint hands-on).\n- Day 4: Chapters 7–8 (Notepad UTF-8/.LOG & MS Word formatting/tables).\n- Day 5: Chapters 9–10 (Internet, HTTPS, Bcc email, malware, 2FA & 1930).\n- Day 6: Chapters 11–12 (Function keys, shortcuts, Full Forms & timed mock test).\n- Day 7: Light recap, practical checklist, and proper rest before exam day.\n\nNext Steps: Advance into DCA or ADCA covering MS Excel, PowerPoint, Tally Prime (GST), databases, and bilingual typing — preparing directly for office, accounting, and government job roles.',
      ),
    ),
  ],
);
