import '../../../models/course_models.dart';

const Chapter dcaCh10 = Chapter(
  id: 'dca_10',
  courseId: 'dca',
  number: 10,
  title: BilingualText(
    hi: 'एकीकृत ऑफिस प्रैक्टिकल लैब्स',
    en: 'Integrated Office Practical Labs',
  ),
  summary: BilingualText(
    hi: 'MS Access, Excel, Word और PowerPoint को आपस में जोड़ना, फ़ाइल नेमिंग/वर्ज़निंग मानक, रिपोर्टिंग गुणवत्ता जाँच (QA) और प्रस्तुति वितरण।',
    en: 'Connecting MS Access, Excel, Word, and PowerPoint into end-to-end pipelines, file naming and versioning standards, reporting QA, and presentation delivery.',
  ),
  introduction: BilingualText(
    hi: 'वास्तविक कार्यालयों में MS Word, Excel, PowerPoint और Access अलग-अलग द्वीपों की तरह नहीं, बल्कि एक-दूसरे से जुड़े हुए कार्यप्रवाह के रूप में काम करते हैं। डेटा अक्सर Access डेटाबेस या CSV में संकलित होता है, Excel में विश्लेषण व चार्ट तैयार होते हैं, Word में औपचारिक रिपोर्ट या मेल मर्ज पत्र बनते हैं और PowerPoint में प्रबंधन के लिए सारगर्भित प्रस्तुति दी जाती है। यह अध्याय आपको इन चारों एप्लिकेशन को जोड़ने, पेशेवर फ़ाइल नेमिंग व वर्ज़निंग नियम अपनाने, अंतिम भेजने से पहले गुणवत्ता जाँच (QA) करने और आत्मविश्वास के साथ प्रस्तुति देने की संपूर्ण व्यावहारिक क्षमता प्रदान करता है।',
    en: 'In real workplaces, MS Access, Excel, Word, and PowerPoint never operate as isolated silos; they function as a unified productivity pipeline. Raw records often originate in an Access database or CSV export, flow into Excel for formulas, PivotTables, and charts, feed into Word for formal reports and Mail Merge letters, and culminate in PowerPoint for executive briefings. This chapter walks you through integrating all four apps cleanly, applying disciplined file naming and versioning standards, executing pre-delivery quality assurance (QA), and delivering polished presentations.',
    simpleHi: 'असली ऑफिस में Word, Excel, PowerPoint और Access चार अलग-अलग कमरों में बंद नहीं रहते—वे एक फैक्ट्री की असेंबली लाइन की तरह मिलकर काम करते हैं! कच्चा डेटा Access में सुरक्षित जमा होता है, Excel में फ़ॉर्मूलों व चार्ट से उसका विश्लेषण होता है, Word में उसकी औपचारिक रिपोर्ट या Mail Merge पत्र छपते हैं और PowerPoint में बॉस के सामने संक्षिप्त स्लाइड शो पेश होता है। इस अध्याय में हम इन चारों ऐप को आपस में जोड़ना, साफ़ फ़ाइल नेमिंग व वर्ज़निंग, भेजने से पहले की गुणवत्ता जाँच (QA) और आत्मविश्वास के साथ प्रेजेंटेशन देना सीखेंगे।',
    simpleEn: 'In a real workplace, Access, Excel, Word, and PowerPoint never live in separate silos—they work like an assembly line. Clean raw records sit inside Access, flow into Excel for formulas and charts, turn into formal reports and Mail Merge letters inside Word, and finish as crisp slides in PowerPoint for decision-makers. In this chapter, you will connect all four apps cleanly, adopt professional file naming and version habits, run a smart pre-send QA check, and deliver presentations with confidence.',
  ),
  durationMinutes: 120,
  notes: [
    NoteSection(
      id: 'dca_10_n1',
      tag: BilingualText(hi: 'पाइपलाइन', en: 'Integration Flow'),
      heading: BilingualText(
        hi: '1. चार-ऐप ऑफिस इंटीग्रेशन पाइपलाइन (Access → Excel → Word → PPT)',
        en: '1. The Four-App Integration Pipeline (Access → Excel → Word → PPT)',
      ),
      content: BilingualText(
        hi: 'प्रत्येक MS Office प्रोग्राम एक विशेष कार्य में सर्वश्रेष्ठ होता है। MS Access हजारों संबंधपरक (Relational) रिकॉर्ड को त्रुटिरहित स्टोर व क्वेरी करता है; MS Excel गणनाएँ, `XLOOKUP`/`VLOOKUP`, पिवट टेबल और चार्ट बनाता है; MS Word औपचारिक रिपोर्ट, हेडर-फ़ुटर और Mail Merge पत्र तैयार करता है; और MS PowerPoint उन निष्कर्षों को दृश्य स्लाइड्स में संक्षेप में दिखाता है। सही टूल को सही चरण में प्रयोग करने से दोहराव और त्रुटियाँ लगभग समाप्त हो जाती हैं।',
        en: 'Each Microsoft Office tool excels at one distinct stage of business reporting. MS Access stores and queries thousands of relational records cleanly; MS Excel runs calculations, lookups, PivotTables, and analytical charts; MS Word crafts formal reports and personalized Mail Merge letters; and MS PowerPoint condenses key insights into visual slides for decision-makers. Assigning each task to the right tool eliminates manual retyping and prevents inconsistency.',
        simpleHi: 'हर काम के लिए सही औज़ार चुनना ही स्मार्ट वर्कर की पहचान है! जैसे घर बनाने में राजमिस्त्री, बढ़ई और पेंटर के अलग काम होते हैं, वैसे ही ऑफिस में चार ऐप की पक्की भूमिका है: **Access** = हज़ारों रिकॉर्ड का मजबूत गोदाम, **Excel** = हिसाब-किताब और चार्ट की लैब, **Word** = औपचारिक रिपोर्ट और Mail Merge पत्रों की मशीन, और **PowerPoint** = कहानी दिखाने का मंच। जब डेटा एक ही "Single Source of Truth" से बहता है, तो बार-बार टाइप करने की मेहनत और गलती की गुंजाइश—दोनों खत्म हो जाती हैं।',
        simpleEn: 'A true office pro uses the right tool for each job instead of stuffing everything into one messy spreadsheet. Think of it like a kitchen crew: **Access** is the organized pantry storing thousands of relational records, **Excel** is the prep station running formulas, lookups, and charts, **Word** writes up polished reports and Mail Merge letters, and **PowerPoint** plates the highlights visually for managers. Keep one Single Source of Truth so you fix a number once instead of chasing mismatched copies everywhere.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Access (डेटा स्रोत) → Excel (विश्लेषण) → Word (रिपोर्ट/पत्र) → PowerPoint (प्रस्तुति)।',
          en: 'Access (Storage) → Excel (Analysis) → Word (Formal Report) → PowerPoint (Briefing).',
        ),
        BilingualText(
          hi: 'एक ही "Single Source of Truth" रखें—आंकड़े एक स्थान पर सुधारें ताकि हर जगह अपडेट हों।',
          en: 'Maintain a Single Source of Truth so updating raw figures refreshes downstream outputs.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n2',
      tag: BilingualText(hi: 'डेटा प्रवाह', en: 'Access to Excel'),
      heading: BilingualText(
        hi: '2. MS Access से Excel में डेटा एक्सपोर्ट और लिंकिंग',
        en: '2. Exporting and Linking Data from MS Access to Excel',
      ),
      content: BilingualText(
        hi: 'जब MS Access में छात्र, बिक्री या कर्मचारी टेबल तैयार हो जाती है, तो उसे `External Data → Export → Excel` द्वारा `.xlsx` फ़ाइल में भेजा जा सकता है। अधिक उन्नत कार्य में Excel के `Data → Get Data → From Database → From Microsoft Access Database` (Power Query) का प्रयोग होता है। इससे एक लाइव कनेक्शन बनता है—जैसे ही Access में नए रिकॉर्ड जुड़ेंगे, Excel में केवल `Refresh All` दबाते ही पूरी टेबल व चार्ट स्वतः अपडेट हो जाएँगे।',
        en: 'Once records reside inside MS Access tables or queries, you can export a static snapshot via `External Data → Export → Excel`. For recurring monthly reporting, Excel\'s `Data → Get Data → From Database → From Microsoft Access Database` (Power Query) builds a live link instead. Whenever clerks add new entries to Access, clicking `Refresh All` in Excel updates formulas, PivotTables, and summary charts instantly.',
        simpleHi: 'Access से Excel में डेटा लाने के दो रास्ते हैं—एक "फ़ोटो" वाला और एक "लाइव टीवी" वाला! अगर आपको सिर्फ़ एक बार की रिपोर्ट बनानी है तो `External Data → Export → Excel` से स्टैटिक कॉपी निकाल लीजिए (पुरानी फ़ाइल बदलने पर यह नहीं बदलेगी)। लेकिन अगर हर महीने वही बिक्री या छात्र रिपोर्ट बनानी पड़ती है, तो Excel में **Power Query (`Get Data → From Access`)** से लाइव लिंक बनाइए। इसके बाद जैसे ही Access में नया डेटा डलेगा, Excel में बस एक बार **`Refresh All`** दबाते ही सारी गणना और चार्ट चुटकी में ताज़ा हो जाएँगे!',
        simpleEn: 'Bringing MS Access records into Excel works either like snapping a photo or tuning into live TV. If you only need a one-time report, use `External Data → Export → Excel` for a static snapshot. For recurring monthly reports, wire up a live connection via Excel\'s **Power Query (`Data → Get Data → From Microsoft Access Database`)**. Every time staff enter new records in Access, hitting **`Refresh All`** inside Excel pulls the fresh numbers straight into your formulas, PivotTables, and charts automatically.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Static Export: एक बार की कॉपी (मूल DB बदलने पर Excel नहीं बदलता)।',
          en: 'Static Export creates a one-time snapshot disconnected from future DB edits.',
        ),
        BilingualText(
          hi: 'Live Connection / Power Query: `Refresh All` (Ctrl + Alt + F5) से ताज़ा डेटा प्राप्त होता है।',
          en: 'Live Power Query link updates seamlessly with `Refresh All` (Ctrl + Alt + F5).',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n3',
      tag: BilingualText(hi: 'सफाई', en: 'Excel Prep'),
      heading: BilingualText(
        hi: '3. रिपोर्टिंग से पहले Excel डेटा की सफाई (Data Cleaning)',
        en: '3. Preparing and Cleaning Excel Data Before Integration',
      ),
      content: BilingualText(
        hi: 'कच्चे डेटा में अक्सर अतिरिक्त स्पेस, डुप्लिकेट प्रविष्टियाँ, गलत तारीख प्रारूप या खाली सेल होते हैं। Word या PowerPoint में चार्ट भेजने से पहले Excel में डेटा साफ करना अनिवार्य है। `TRIM()` अतिरिक्त स्पेस हटाता है, `PROPER()` नामों के पहले अक्षर को बड़ा करता है, `Remove Duplicates` दोहरी पंक्तियाँ हटाता है और `IFERROR()` त्रुटि कोड (`#N/A`, `#DIV/0!`) को साफ़ संदेश में बदलता है। साथ ही, टेबल रेंज के लिए `\$A\$1:\$D\$20` जैसे Absolute Reference का सही उपयोग गणना त्रुटियाँ रोकता है।',
        en: 'Raw imported spreadsheets frequently contain extra spaces, duplicate rows, inconsistent casing, and mixed date formats. Always clean the dataset inside Excel before linking it to Word or PowerPoint. Use `TRIM()` to remove stray spaces, `PROPER()` to standardize name capitalization, `Remove Duplicates` to eliminate repeated entries, and `IFERROR()` to handle `#N/A` or `#DIV/0!` cleanly. Use absolute cell references like `\$A\$1:\$D\$20` in lookup ranges so formulas never drift when copied down.',
        simpleHi: 'खाना परोसने से पहले जैसे सब्ज़ी धोकर काटी जाती है, ठीक वैसे ही Word या PowerPoint में चार्ट भेजने से पहले Excel डेटा की सफाई ज़रूरी है! बाहर से आए डेटा में अक्सर एक्स्ट्रा स्पेस, दो-दो बार नाम या `#N/A` एरर छुपे रहते हैं। इसके लिए चार जादुई औज़ार याद रखें: **`TRIM()`** फालतू स्पेस हटाता है, **`PROPER()`** नामों का पहला अक्षर बड़ा करता है, **`Remove Duplicates`** दोहरी लाइनें साफ करता है और **`IFERROR()`** भद्दे एरर को सलीके से छिपाता है। और हाँ, फ़ॉर्मूला नीचे ड्रैग करते वक्त रेंज खिसके नहीं, इसलिए **`\$A\$1:\$D\$20`** जैसा लॉक (Absolute Reference) लगाना कभी न भूलें!',
        simpleEn: 'You would never serve raw vegetables unwashed—and you should never drop raw, messy spreadsheets straight into a boss\'s presentation. Imported data almost always sneaks in stray spaces, duplicate rows, awkward casing, or `#N/A` errors. Run a quick cleanup pass in Excel first: **`TRIM()`** clears extra spaces, **`PROPER()`** fixes capitalization, **`Remove Duplicates`** drops repeat entries, and **`IFERROR()`** replaces ugly errors gracefully. Also lock lookup ranges with dollar signs like **`\$A\$1:\$D\$20`** so dragging formulas down never shifts your table.',
      ),
      keyPoints: [
        BilingualText(
          hi: '`TRIM()` और `CLEAN()` छिपे स्पेस व नॉन-प्रिंटिंग अक्षर हटाते हैं।',
          en: '`TRIM()` and `CLEAN()` eliminate hidden spaces and non-printing characters.',
        ),
        BilingualText(
          hi: 'डेटा को `Ctrl + T` द्वारा आधिकारिक Excel Table में बदलने से रेंज स्वतः बढ़ती है।',
          en: 'Convert ranges to structured Excel Tables (`Ctrl + T`) for auto-expanding charts.',
        ),
        BilingualText(
          hi: 'मुख्य योग और प्रतिशत का क्रॉस-चेक करें (जैसे कुल पंक्तियाँ = Access रिकॉर्ड संख्या)।',
          en: 'Reconcile record counts and grand totals against the source database.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n4',
      tag: BilingualText(hi: 'लिंक बनाम एम्बेड', en: 'Paste Special'),
      heading: BilingualText(
        hi: '4. Word/PPT में Excel चार्ट: Embed बनाम Link (Paste Special)',
        en: '4. Embedding vs Linking Excel Charts into Word & PowerPoint',
      ),
      content: BilingualText(
        hi: 'जब आप Excel से कोई टेबल या चार्ट कॉपी करके Word या PowerPoint में पेस्ट करते हैं, तो आपके पास दो मुख्य विकल्प होते हैं। `Embed` (एम्बेड करना) चार्ट की एक स्वतंत्र कॉपी Word/PPT फ़ाइल के अंदर सुरक्षित रख लेता है—इससे फ़ाइल किसी को ईमेल करने पर भी सही दिखती है। `Link` (लिंक करना) केवल मूल Excel फ़ाइल का रास्ता जोड़ता है—इससे Excel में अंक बदलते ही Word/PPT का चार्ट स्वतः अपडेट हो जाता है, बशर्ते दोनों फ़ाइलें एक साथ उसी फ़ोल्डर में रखी जाएँ।',
        en: 'When transferring an Excel table or chart into Word or PowerPoint, choose deliberately between Embedding and Linking. Embedding stores a self-contained copy inside the Word/PPT file, making it safe to email solo because it never depends on external file paths. Linking keeps a live pointer to the source `.xlsx` workbook so updating figures in Excel automatically refreshes the slide or report—provided both files remain accessible at the expected folder path.',
        simpleHi: 'Excel का चार्ट Word या PPT में डालते वक्त एक स्मार्ट फ़ैसला लेना पड़ता है—**Embed** करें या **Link**? अगर वह फ़ाइल आपको किसी बाहरी क्लाइंट को अकेले ईमेल करनी है, तो **Embed** चुनिए (चार्ट की अपनी कॉपी फ़ाइल के भीतर सुरक्षित पैक हो जाएगी और कहीं भी नहीं टूटेगी)। लेकिन अगर वही रिपोर्ट हर महीने अपने ऑफिस के उसी फ़ोल्डर में अपडेट होनी है, तो **Link** चुनिए—जैसे ही आप Excel में कोई अंक बदलेंगे, Word/PPT का चार्ट अपने-आप अपडेट हो जाएगा! बस ध्यान रहे, लिंक वाली दोनों फ़ाइलों को हमेशा एक ही प्रोजेक्ट फ़ोल्डर में साथ रखें।',
        simpleEn: 'Every time you paste an Excel chart into Word or PowerPoint, pick **Embed** or **Link** on purpose. Choose **Embed** when emailing a standalone file to an outside client—the chart travels safely tucked inside the document with zero broken paths. Choose **Link** for recurring internal reports where both files stay side by side inside the same folder: update a single figure in Excel and your report or slide deck reflects it automatically.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Word/PPT किसी बाहरी क्लाइंट को अकेले ईमेल करनी हो तो Embed या Picture चुनें।',
          en: 'Use Embed or Paste as Picture when emailing a standalone deck to external clients.',
        ),
        BilingualText(
          hi: 'मासिक आंतरिक रिपोर्टों के लिए Link Data चुनें और दोनों फ़ाइलें एक ही प्रोजेक्ट फ़ोल्डर में रखें।',
          en: 'Use Link Data for recurring internal reports kept inside one shared folder.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n5',
      tag: BilingualText(hi: 'स्वचालन', en: 'Mail Merge'),
      heading: BilingualText(
        hi: '5. Excel डेटाबेस के साथ Word Mail Merge एकीकरण',
        en: '5. Word Mail Merge Powered by an Excel Data Source',
      ),
      content: BilingualText(
        hi: 'एक साथ 200 छात्रों के लिए परीक्षा प्रवेश-पत्र, प्रमाणपत्र या शुल्क नोटिस बनाना हो तो Mail Merge सबसे शक्तिशाली ऑफिस टूल है। Word में `Mailings → Start Mail Merge` द्वारा मुख्य टेम्पलेट तैयार होता है और `Select Recipients → Use an Existing List` से Excel शीट जोड़ी जाती है। `<<Name>>`, `<<RollNo>>`, `<<Batch>>` जैसे मर्ज फ़ील्ड डालकर `Finish & Merge` दबाने पर कुछ ही सेकंड में सभी व्यक्तिगत पत्र अलग-अलग तैयार या सीधे PDF/प्रिंट हो जाते हैं।',
        en: 'Mail Merge is the classic office time-saver for producing 200 personalized admit cards, certificates, offer letters, or fee notices at once. You draft one master layout inside Word, attach the cleaned Excel sheet via `Mailings → Select Recipients → Use an Existing List`, insert dynamic merge fields like `<<Name>>` and `<<RollNo>>`, preview records for formatting glitches, and execute `Finish & Merge` to output individual documents or print directly.',
        simpleHi: 'ज़रा सोचिए, 200 छात्रों के प्रवेश-पत्र या ऑफर लेटर एक-एक करके नाम बदलकर टाइप करने बैठें तो पूरा दिन निकल जाए—ऊपर से किसी के नाम की गलती का डर अलग! **Mail Merge** यही काम 2 मिनट में निपटा देता है। Word में एक सुंदर मास्टर लेटर बनाइए, `Mailings → Select Recipients` से अपनी साफ़ Excel लिस्ट जोड़िए, जहाँ नाम-रोल नंबर चाहिए वहाँ `<<Name>>` और `<<RollNo>>` फ़ील्ड डालिए। प्रिंट मारने से पहले सबसे लंबे नाम वाले रिकॉर्ड का **Preview** ज़रूर देख लें ताकि लाइन न बिगड़े—फिर `Finish & Merge` दबाइए और सारे 200 पत्र एक झटके में तैयार!',
        simpleEn: 'Hand-typing 200 separate admit cards, certificates, or offer letters takes all day and almost guarantees a stray name typo. **Mail Merge** knocks it out in two minutes flat: build one polished master layout in Word, connect your cleaned Excel sheet under `Mailings → Select Recipients`, drop in placeholders like `<<Name>>` and `<<RollNo>>`, and always hit **Preview Results** on the longest name in your list to make sure nothing wraps awkwardly. Then click `Finish & Merge` and watch every personalized copy generate cleanly.',
      ),
      steps: [
        BilingualText(
          hi: 'Excel की पहली पंक्ति में साफ़ कॉलम हेडर (बिना मर्ज किए सेल) तैयार रखें।',
          en: 'Ensure Row 1 of Excel holds clean column headers with zero merged cells.',
        ),
        BilingualText(
          hi: 'Word में मुख्य पत्र टाइप करें और `Mailings → Select Recipients` से Excel फ़ाइल जोड़ें।',
          en: 'Open the master Word letter and link the Excel workbook under Mailings.',
        ),
        BilingualText(
          hi: '`Insert Merge Field` से आवश्यक नाम, पता और राशि के फ़ील्ड डालें।',
          en: 'Insert dynamic merge fields for names, IDs, dates, and balances.',
        ),
        BilingualText(
          hi: '`Preview Results` दबाकर सबसे लंबे नाम वाले रिकॉर्ड की जाँच करें ताकि लाइन न टूटे।',
          en: 'Use `Preview Results` and check the longest name to verify wrapping.',
        ),
        BilingualText(
          hi: '`Finish & Merge → Edit Individual Documents` से अंतिम जाँच कर PDF बनाएँ।',
          en: 'Click `Finish & Merge → Edit Individual Documents` and export final PDFs.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n6',
      tag: BilingualText(hi: 'प्रस्तुति निर्माण', en: 'Word to PPT'),
      heading: BilingualText(
        hi: '6. Word आउटलाइन से PowerPoint स्लाइड्स तैयार करना',
        en: '6. Converting a Structured Word Outline into PowerPoint Slides',
      ),
      content: BilingualText(
        hi: 'यदि आपने MS Word में रिपोर्ट को उचित `Heading 1` (स्लाइड शीर्षक) और `Heading 2` (बुलेट पॉइंट) शैलियों से लिखा है, तो PowerPoint में पूरा टेक्स्ट दोबारा टाइप करने की ज़रूरत नहीं। PowerPoint में `Home → New Slide → Slides from Outline` पर क्लिक करके वह `.docx` फ़ाइल चुनें—तुरंत हर `Heading 1` नई स्लाइड और `Heading 2` उसके बुलेट बिंदु बन जाते हैं। इसके बाद केवल थीम, आइकन और लिंक किए गए चार्ट जोड़ने होते हैं।',
        en: 'When a MS Word report uses proper `Heading 1` (slide title) and `Heading 2` (bullet point) styles, you never need to retype content inside PowerPoint. Choose `Home → New Slide → Slides from Outline` in PowerPoint and select the `.docx` document—every `Heading 1` automatically generates a fresh slide title with `Heading 2` items as its bullets. You then simply apply a clean theme, visuals, and linked Excel charts.',
        simpleHi: 'अच्छी बात सुनिए—अगर आपने MS Word में रिपोर्ट लिखते वक्त `Heading 1` और `Heading 2` स्टाइल का सही इस्तेमाल किया है, तो PowerPoint में पूरा मैटर दोबारा कॉपी-पेस्ट करने की बिल्कुल ज़रूरत नहीं! सीधे PowerPoint में `Home → New Slide → Slides from Outline` दबाकर अपनी `.docx` फ़ाइल चुन लीजिए—हर `Heading 1` तुरंत नई स्लाइड का टाइटल बन जाएगा और `Heading 2` उसके बुलेट पॉइंट! बस उसके बाद एक साफ़ थीम लगाकर लंबे वाक्यों को छोटा कर दीजिए और अपने चार्ट जोड़ दीजिए।',
        simpleEn: 'Here is one of Office\'s best hidden time-savers: if your MS Word report uses proper `Heading 1` and `Heading 2` styles instead of just bolded big text, you never have to retype your presentation. Inside PowerPoint, click `Home → New Slide → Slides from Outline` and pick the `.docx` file—every `Heading 1` turns into a brand-new slide title with `Heading 2` items neatly stacked as bullets. Trim them down into crisp 5–7 word lines, apply your theme, and drop in your charts.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Word के Style पैनल का उपयोग हमेशा केवल फ़ॉन्ट बड़ा करने से बेहतर होता है।',
          en: 'Using built-in Word Heading styles unlocks both Table of Contents and PPT Outline import.',
        ),
        BilingualText(
          hi: 'आयात के बाद लंबे पैराग्राफ़ को संक्षिप्त 5–7 शब्दों के बुलेट पॉइंट में छोटा करें।',
          en: 'Trim imported sentences into punchy 5–7 word visual bullets on each slide.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n7',
      tag: BilingualText(hi: 'अनुशासन', en: 'File Naming'),
      heading: BilingualText(
        hi: '7. पेशेवर फ़ाइल नेमिंग और फ़ोल्डर संरचना मानक',
        en: '7. Professional File Naming and Folder Hierarchy Standards',
      ),
      content: BilingualText(
        hi: '`final.docx`, `final_new.docx`, `really_final_v2.docx` जैसे नाम पूरे ऑफिस में भ्रम पैदा करते हैं। एक पेशेवर फ़ाइल नेमिंग नियम में बिना स्पेस के Underscore (`_`) या Hyphen (`-`) का प्रयोग, ISO दिनांक प्रारूप (`YYYY-MM-DD`), प्रोजेक्ट/विभाग कोड और वर्ज़न नंबर (`v01`, `v02`, `FINAL`) शामिल होता है। जैसे: `2026-12-30_DCA_SalesReport_v02.xlsx`। इससे कंप्यूटर फ़ाइलों को स्वतः सही कालानुक्रम (Chronological order) में सजाता है।',
        en: 'Filenames like `final.docx`, `final_new.docx`, and `final_REAL.docx` cause costly mistakes when teams share reports. Adopt a disciplined naming convention combining ISO date (`YYYY-MM-DD`), department/project tag, clear document description, and version code (`v01`, `v02`, `FINAL`) without spaces: e.g., `2026-12-30_DCA_SalesReport_v02.xlsx`. ISO dates force File Explorer and cloud drives to sort files chronologically automatically.',
        simpleHi: 'हर ऑफिस में कभी न कभी यह मज़ाकिया पर खतरनाक सीन ज़रूर होता है—डेस्कटॉप पर `report_final.docx`, `report_final2.docx` और `report_pakka_final.docx` पड़ी हैं और बॉस को गलत कॉपी चली जाती है! इससे बचने के लिए एक साफ़ नियम बना लीजिए: शुरुआत में ISO तारीख (`YYYY-MM-DD`), फिर विभाग/प्रोजेक्ट का नाम, स्पष्ट विषय और अंत में वर्ज़न (`v01`, `v02`, `FINAL`)—जैसे `2026-12-30_DCA_SalesReport_v02.xlsx`। साथ ही फ़ोल्डर नंबर से सजाइए (`01_RawData`, `02_Analysis`… `99_Archive`) ताकि हर फ़ाइल सेकंड में मिल जाए!',
        simpleEn: 'We have all laughed—and panicked—at folders stuffed with `report_final.docx`, `report_final2.docx`, and `report_ACTUALLY_FINAL.docx`. Kill that guesswork forever with one crisp convention: ISO date first (`YYYY-MM-DD`), project tag, short title, and version number (`v01`, `v02`, `FINAL`) joined with underscores—like `2026-12-30_DCA_SalesReport_v02.xlsx`. ISO dates auto-sort chronologically in Explorer and Drive, and numbered subfolders (`01_RawData`, `02_Analysis`, `05_FinalPDF`, `99_Archive`) keep every project effortlessly tidy.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'फ़ाइल नाम में `/ \\ : * ? " < > |` जैसे विशेष चिह्न कभी उपयोग न करें।',
          en: 'Never include illegal characters (`/ \\ : * ? " < > |`) in filenames.',
        ),
        BilingualText(
          hi: 'सुव्यवस्थित फ़ोल्डर क्रम: `01_RawData`, `02_Analysis`, `03_Reports`, `04_Slides`, `05_FinalPDF`।',
          en: 'Number subfolders logically: `01_RawData`, `02_Analysis`, `03_Reports`, `04_Slides`, `05_FinalPDF`.',
        ),
        BilingualText(
          hi: 'पुरानी ड्राफ़्ट फ़ाइलें डिलीट न करें; उन्हें `99_Archive` फ़ोल्डर में सुरक्षित रखें।',
          en: 'Move superseded drafts into `99_Archive` instead of deleting them prematurely.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n8',
      tag: BilingualText(hi: 'वर्ज़न कंट्रोल', en: 'Versioning'),
      heading: BilingualText(
        hi: '8. वर्ज़न कंट्रोल, Track Changes और डॉक्यूमेंट समीक्षा चक्र',
        en: '8. Version Control, Track Changes, and Review Cycles',
      ),
      content: BilingualText(
        hi: 'जब कोई रिपोर्ट मैनेजर या टीम लीड के पास समीक्षा (Review) के लिए जाती है, तो Word में `Review → Track Changes` चालू कर देना चाहिए। इससे हर जोड़ा गया शब्द लाल/रंगीन रेखांकन से और हर हटाया गया शब्द कट कर (Strikethrough) स्पष्ट दिखता है। छोटे संशोधनों को `v01.1`, `v01.2` और प्रमुख स्वीकृत संस्करण को `v02_APPROVED` चिह्नित किया जाता है। अंतिम वितरण से पहले सभी बदलाव `Accept` करके Track Changes बंद करना अनिवार्य है।',
        en: 'Whenever circulating a draft report for supervisor review, enable `Review → Track Changes` in Word. Every inserted word appears colored/underlined and deletions show as strikethroughs, accompanied by reviewer initials and comments. Label minor draft tweaks `v01.1`, `v01.2` and major approved milestones `v02_APPROVED`. Prior to releasing the final copy, accept/reject all edits, resolve comments, and turn Track Changes off.',
        simpleHi: 'जब आपकी रिपोर्ट मैनेजर के पास चेक होने जाए, तो `Review → Track Changes` चालू करके भेजिए! इससे उन्होंने जहाँ भी एक शब्द जोड़ा या काटा, वह रंगीन लाइन और कट-मार्क से साफ़ दिख जाएगा—बिल्कुल टीचर की लाल पेन वाली कॉपी की तरह, ताकि कुछ भी चुपचाप न बदले। छोटे बदलावों को `v01.1`, `v01.2` लिखिए और मंज़ूर फ़ाइल को `v02_APPROVED`। बस एक ज़रूरी बात: ग्राहक या बॉस को अंतिम कॉपी भेजने से पहले सारे बदलाव `Accept` करके Track Changes बंद करना न भूलें और असली `.docx/.xlsx` फ़ाइल भी सँभालकर रखें।',
        simpleEn: 'Before sending any draft report to a supervisor for review, flick on `Review → Track Changes` in Word. Every single tweak shows up clearly—new words underlined in color, cuts struck through—right alongside reviewer comments, so nothing shifts silently behind your back. Tag minor edits `v01.1` / `v01.2` and approved milestones `v02_APPROVED`. Just remember before distributing the finished document: accept or reject all edits, clear comment threads, and switch Track Changes off!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'क्लाउड (OneDrive/Google Drive) पर काम करने से Auto-Save और Version History स्वतः मिलते हैं।',
          en: 'OneDrive and Google Drive automatically record timestamped Version History.',
        ),
        BilingualText(
          hi: 'फाइलों को अंतिम PDF में एक्सपोर्ट करने के बाद मूल संपादन-योग्य `.docx/.xlsx` भी सुरक्षित रखें।',
          en: 'Always archive editable source files alongside distributed PDFs.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n9',
      tag: BilingualText(hi: 'गुणवत्ता जाँच', en: 'Reporting QA'),
      heading: BilingualText(
        hi: '9. रिपोर्टिंग गुणवत्ता जाँच (QA Checklist) — भेजने से पहले',
        en: '9. Pre-Delivery Reporting Quality Assurance (QA) Checklist',
      ),
      content: BilingualText(
        hi: 'एक छोटी-सी वर्तनी गलती, `#REF!` त्रुटि या कटा हुआ प्रिंट टेबल पूरी मेहनत की विश्वसनीयता घटा सकता है। इसलिए हर रिपोर्ट या प्रेजेंटेशन भेजने से पहले 5-बिंदु QA चेकलिस्ट अनिवार्य है: (1) वर्तनी व व्याकरण (F7), (2) सभी Excel फ़ॉर्मूले व योग का क्रॉस-चेक (कोई `#DIV/0!`, `#N/A`, `###` न हो), (3) पेज लेआउट व प्रिंट प्रिव्यू (`Ctrl + P`), (4) अपडेटेड तारीख व पेज नंबर (हेडर/फ़ुटर) और (5) सही प्राप्तकर्ता व फ़ाइल लिंक सत्यापन।',
        en: 'A single broken `#REF!` error, misaligned chart label, or clipped print margin can undermine hours of solid analytical work. Before sending any deliverable, run a disciplined 5-point QA check: (1) Spellcheck & proofreading (`F7`), (2) Formula audit verifying zero `#N/A`, `#DIV/0!`, `#VALUE!`, or `###` displays and matching source totals, (3) Print Preview (`Ctrl + P`) checking margins and page breaks, (4) Headers/footers showing updated dates and page numbers, and (5) Checking hyperlinks and final PDF rendering.',
        simpleHi: 'ज़रा सोचिए—आपने 4 घंटे लगाकर शानदार रिपोर्ट बनाई, पर बॉस के सामने खुलते ही उसमें एक `#REF!` एरर या कटा हुआ प्रिंट टेबल दिख जाए तो सारी मेहनत फीकी पड़ जाती है! इसलिए "Send" दबाने से पहले 2 मिनट की **5-पॉइंट QA जाँच** अपनी आदत बनाइए: (1) `F7` से स्पेलिंग चेक, (2) Excel में कोई `#N/A`, `#DIV/0!` या `###` न हो और कुल योग सही मिले, (3) `Ctrl + P` से Print Preview और पेज ब्रेक जाँचें, (4) हेडर-फ़ुटर में सही तारीख व पेज नंबर हों, और (5) अंतिम बनी PDF का पहला, बीच का व आखिरी पन्ना खोलकर खुद देख लें।',
        simpleEn: 'Nothing ruins four hours of sharp analysis faster than an executive spotting a lone `#REF!` error, a `###` overflow, or half a table chopped off on page 2. Run a quick 2-minute **5-point QA check** before hitting Send: (1) run Spellcheck (`F7`), (2) scan every formula for errors and verify grand totals match source records, (3) check `Ctrl + P` Print Preview (plus Print Titles on long tables), (4) verify headers, footers, and updated dates, and (5) actually open the exported PDF to eyeball the first, middle, and last pages.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'बड़ी संख्या वाले कॉलम में `###` दिखने का अर्थ है कॉलम संकरा है—चौड़ाई बढ़ाएँ।',
          en: '`###` in Excel indicates a column is too narrow to display the formatted number.',
        ),
        BilingualText(
          hi: 'Print Titles (`Rows to repeat at top`) सेट करें ताकि हर पेज पर टेबल हेडर छपे।',
          en: 'Enable Print Titles so multi-page Excel tables repeat column headers on every sheet.',
        ),
        BilingualText(
          hi: 'अंतिम PDF को स्वयं खोलकर पहला, बीच का और आखिरी पेज अवश्य जाँचें।',
          en: 'Open the exported PDF and visually inspect the first, middle, and final pages.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n10',
      tag: BilingualText(hi: 'डैशबोर्ड डिज़ाइन', en: 'Visual Storytelling'),
      heading: BilingualText(
        hi: '10. डेटा को स्पष्ट कहानी में बदलना: चार्ट और KPI कार्ड',
        en: '10. Visual Storytelling: Choosing Right Charts & KPI Summaries',
      ),
      content: BilingualText(
        hi: 'अधिकारियों के पास 500 पंक्तियों की कच्ची टेबल पढ़ने का समय नहीं होता। उन्हें संक्षिप्त निष्कर्ष चाहिए—जैसे कुल बिक्री, मासिक वृद्धि दर (%) और शीर्ष प्रदर्शन करने वाली शाखाएँ। समय के साथ बदलाव दिखाने के लिए Line Chart, विभिन्न श्रेणियों की तुलना हेतु Bar/Column Chart और कुल के हिस्सों के लिए Pie/Donut Chart (अधिकतम 4–5 भाग) चुनें। प्रत्येक चार्ट पर स्पष्ट शीर्षक, डेटा लेबल और इकाइयाँ (₹, %, यूनिट) अवश्य जोड़ें।',
        en: 'Senior managers rarely have time to read 500 raw table rows; they need concise KPIs—total revenue, growth percentage, and top-performing branches. Pick a Line Chart to display trends over time, Bar/Column Charts to compare categories, and Pie/Donut Charts sparingly (4–5 slices maximum) for simple proportions. Every visual needs a descriptive action title, clean data labels, and explicit units (₹, %, units).',
        simpleHi: 'सच मानिए, किसी मैनेजर के पास 500 पंक्तियों की टेबल घूरने का समय नहीं होता—वे 10 सेकंड में तस्वीर देखकर समझना चाहते हैं कि काम ऊपर जा रहा है या नीचे! इसलिए कच्चे नंबरों को सही चार्ट में बदलिए: महीनों/सालों का उतार-चढ़ाव दिखाना हो तो **Line Chart**, अलग-अलग शाखाओं की तुलना करनी हो तो **Bar/Column Chart**, और कुल के छोटे हिस्से (ज़्यादा-से-ज़्यादा 4–5 टुकड़े) दिखाने हों तो **Pie Chart**। 3D चार्ट से दूर रहिए क्योंकि वे अनुपात भ्रमित करते हैं, और हर चार्ट पर साफ़ शीर्षक व इकाई (`₹`, `%`) लिखना न भूलें।',
        simpleEn: 'Let\'s be honest—busy managers rarely read 500 rows of raw spreadsheet numbers; they want the headline story in ten seconds flat. Match the chart to the question: **Line Chart** for trends over time, **Bar/Column Chart** for comparing departments or products, and **Pie/Donut Chart** sparingly (4–5 slices max) for simple shares of a whole. Skip flashy 3D charts that distort sizes, stick to a calm 2-color palette, and always label titles and units (`₹`, `%`, units) cleanly.',
      ),
      keyPoints: [
        BilingualText(
          hi: '3D चार्ट से बचें क्योंकि वे आँकड़ों के अनुपात को भ्रमित कर सकते हैं।',
          en: 'Avoid 3D charts since tilted perspective distorts visual proportions.',
        ),
        BilingualText(
          hi: 'सीमित रंग पैलेट (1 मुख्य + 1 हाइलाइट + न्यूट्रल ग्रे) से स्लाइड पेशेवर दिखती है।',
          en: 'Stick to a cohesive palette: 1 primary color, 1 accent, and neutral grays.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n11',
      tag: BilingualText(hi: 'स्लाइड नियम', en: 'Presentation Design'),
      heading: BilingualText(
        hi: '11. पेशेवर PowerPoint डिज़ाइन और 6×6 नियम',
        en: '11. Professional Slide Design and the 6×6 Rule',
      ),
      content: BilingualText(
        hi: 'अच्छी स्लाइड दस्तावेज़ की तरह पढ़ी नहीं जाती, बल्कि वक्ता के कथन को सहारा देती है। "6×6 नियम" के अनुसार एक स्लाइड पर अधिकतम 6 बुलेट बिंदु और हर बिंदु में लगभग 6–7 शब्द होने चाहिए। फ़ॉन्ट साइज़ मुख्य शीर्षक के लिए 28–36 pt और बॉडी टेक्स्ट के लिए न्यूनतम 18–22 pt रखें ताकि पीछे बैठा श्रोता भी आसानी से पढ़ सके। अतिरिक्त विवरण स्लाइड पर भरने के बजाय Speaker Notes में लिखें।',
        en: 'Slides are visual anchors supporting the speaker—not dense reading handouts. Under the 6×6 guideline, aim for no more than 6 short bullets per slide and roughly 6 words per bullet. Keep titles at 28–36 pt and body text at 18–22 pt minimum so viewers in the back row read effortlessly. Move detailed talking points and citations into Speaker Notes instead of crowding the canvas.',
        simpleHi: 'ज़्यादातर लोग स्लाइड को निबंध की तरह ठूँसकर भर देते हैं, और फिर दर्शक सुनना छोड़कर सिर्फ़ पढ़ने में लग जाते हैं! याद रखिए—स्लाइड पोस्टर है, किताब नहीं। आसान सा **6×6 नियम** मानिए: एक स्लाइड पर ज़्यादा-से-ज़्यादा 6 बुलेट और हर बुलेट में करीब 6–7 शब्द! फ़ॉन्ट साइज़ हेडलाइन में 28–36 pt और बाकी टेक्स्ट में कम से कम 18–22 pt रखिए ताकि सबसे पीछे बैठा व्यक्ति भी आराम से पढ़ सके। ज़्यादा बोलने वाले पॉइंट्स स्लाइड पर भरने की बजाय नीचे **Speaker Notes** में छुपाइए और एकसमान लुक के लिए **Slide Master** इस्तेमाल कीजिए।',
        simpleEn: 'Nothing loses a room faster than slides crammed wall-to-wall with tiny paragraphs—people start reading instead of listening to you. Slides are billboards, not Word docs! Follow the easy **6×6 rule**: aim for max 6 short bullets per slide and roughly 6 words per line. Keep titles around 28–36 pt and body text at 18–22 pt minimum so the back row reads effortlessly. Tuck detailed talking points into **Speaker Notes**, skip dizzying animations, and lock logos/fonts cleanly inside **Slide Master**.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ज़्यादा फ़्लैशी एनीमेशन ध्यान भटकाते हैं—सरल Fade या Appear पर्याप्त हैं।',
          en: 'Skip distracting spin/bounce animations; subtle Fade or Appear feels polished.',
        ),
        BilingualText(
          hi: 'Slide Master का उपयोग करने से सभी स्लाइडों पर लोगो, फ़ॉन्ट और फ़ुटर एक समान रहते हैं।',
          en: 'Edit the Slide Master to keep logos, footers, and typography uniform across the deck.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_10_n12',
      tag: BilingualText(hi: 'वितरण', en: 'Presentation Delivery'),
      heading: BilingualText(
        hi: '12. प्रस्तुति वितरण (Presentation Delivery) और Presenter View',
        en: '12. Confident Presentation Delivery and Presenter View',
      ),
      content: BilingualText(
        hi: 'प्रस्तुति वाले दिन तैयारी उतनी ही महत्वपूर्ण है जितना स्लाइड डिज़ाइन। `Alt + F5` (Presenter View) चालू करने पर आपके लैपटॉप स्क्रीन पर Speaker Notes, अगली स्लाइड का प्रीव्यू और टाइमर दिखता है जबकि प्रोजेक्टर पर दर्शकों को केवल स्वच्छ स्लाइड दिखाई देती है। दर्शकों से आँख मिलाएँ (स्लाइड से पढ़कर न बोलें), आवाज़ स्पष्ट रखें और अंत में प्रश्नोत्तर (Q&A) के लिए 5 मिनट आरक्षित करें। सुरक्षा के लिए फ़ाइल की एक PDF प्रति व USB बैकअप हमेशा साथ रखें।',
        en: 'Smooth delivery matters just as much as well-built slides. Launching Presenter View (`Alt + F5`) lets you view Speaker Notes, the upcoming slide thumbnail, and a live timer on your laptop while audiences see only the crisp full-screen slide. Maintain eye contact rather than reading verbatim off the wall, project your voice calmly, and reserve the final 5 minutes for Q&A. Always carry both a USB backup and a static PDF copy in case of missing fonts or software glitches.',
        simpleHi: 'शानदार स्लाइड बनाना आधी जीत है—उन्हें आत्मविश्वास से पेश करना असली कमाल है! प्रोजेक्टर जोड़कर **`Alt + F5` (Presenter View)** चालू कीजिए: आपके लैपटॉप पर नोट्स, अगली स्लाइड का प्रीव्यू और टाइमर दिखेगा, जबकि सामने दर्शकों को सिर्फ़ साफ़ स्लाइड दिखाई देगी। स्क्रीन से चिपककर रटा-रटाया पढ़ने के बजाय लोगों से आँख मिलाकर बात कीजिए। चर्चा के दौरान ध्यान अपनी तरफ़ खींचने के लिए `B` दबाकर स्क्रीन काली कर सकते हैं। और हाँ, किसी भी तकनीकी झंझट से बचने के लिए USB पेन ड्राइव और एक **PDF बैकअप** हमेशा जेब में रखिए!',
        simpleEn: 'Great slides are only half the win—smooth delivery seals the deal. Plug into the projector and hit **`Alt + F5` (Presenter View)**: your laptop privately displays Speaker Notes, the next slide preview, and a timer while the audience sees only the clean full-screen slide. Talk *to* the people instead of reading straight off the wall, tap `B` to blank the screen whenever pausing for discussion, save 5 minutes for Q&A, and always carry both a USB copy and a backup PDF in case a venue PC lacks your fonts.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'प्रस्तुति के दौरान `B` दबाने से स्क्रीन काली और `W` दबाने से सफ़ेद हो जाती है (ध्यान केंद्रित करने हेतु)।',
          en: 'Press `B` during a slideshow to blank the screen black (or `W` for white) during discussions.',
        ),
        BilingualText(
          hi: 'अंतिम समय के प्रोजेक्टर परीक्षण में 16:9 बनाम 4:3 आस्पेक्ट रेश्यो और ऑडियो आउटपुट अवश्य जाँचें।',
          en: 'Test projector resolution, aspect ratio (16:9), and audio speakers before guests arrive.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Single Source of Truth', en: 'Single Source of Truth'),
      definition: BilingualText(
        hi: 'एक ही केंद्रीय प्रमाणित डेटा फ़ाइल या डेटाबेस जहाँ से सभी रिपोर्ट और स्लाइडें आँकड़े लेती हैं।',
        en: 'One authoritative central dataset from which all downstream reports and charts pull values.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Embed (एम्बेड करना)', en: 'Embed'),
      definition: BilingualText(
        hi: 'चार्ट या ऑब्जेक्ट की स्वतंत्र कॉपी दस्तावेज़ के भीतर स्थायी रूप से सहेज देना।',
        en: 'Storing an independent self-contained copy of an object directly inside a document.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Link (लिंक करना)', en: 'Link'),
      definition: BilingualText(
        hi: 'मूल फ़ाइल से लाइव संदर्भ बनाए रखना ताकि स्रोत बदलने पर रिपोर्ट स्वतः अपडेट हो।',
        en: 'Maintaining a live reference to an external source file so edits propagate automatically.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
      definition: BilingualText(
        hi: 'एक Word टेम्पलेट और Excel सूची को जोड़कर सैकड़ों व्यक्तिगत पत्र या प्रमाणपत्र बनाना।',
        en: 'Generating bulk personalized letters, badges, or certificates from one template and data list.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Track Changes', en: 'Track Changes'),
      definition: BilingualText(
        hi: 'MS Word का समीक्षा मोड जो प्रत्येक जोड़े या हटाए गए शब्द को रंगीन चिह्नों से दिखाता है।',
        en: 'Word review mode marking all insertions, deletions, and edits for approval.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Slide Master', en: 'Slide Master'),
      definition: BilingualText(
        hi: 'PowerPoint की मास्टर लेआउट स्लाइड जो पूरे डेक के फ़ॉन्ट, रंग, लोगो व फ़ुटर नियंत्रित करती है।',
        en: 'Master template controlling consistent fonts, colors, logos, and footers across all slides.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Presenter View', en: 'Presenter View'),
      definition: BilingualText(
        hi: 'वक्ता को लैपटॉप पर नोट्स, टाइमर व अगली स्लाइड दिखाने वाला विशेष स्लाइड-शो मोड।',
        en: 'Dual-screen mode showing speaker notes, timer, and next slide privately to the presenter.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'QA (गुणवत्ता जाँच)', en: 'Quality Assurance (QA)'),
      definition: BilingualText(
        hi: 'अंतिम रिपोर्ट भेजने से पहले डेटा, फ़ॉर्मूला, वर्तनी और लेआउट की व्यवस्थित जाँच प्रक्रिया।',
        en: 'Systematic verification of figures, formulas, spelling, and formatting before delivery.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Excel ऑब्जेक्ट को Word/PPT में Embed बनाम Link करने की तुलना',
        en: 'Embedding vs Linking Excel Objects in Word/PowerPoint',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'Embed (एम्बेड)', en: 'Embed'),
        BilingualText(hi: 'Link (लिंक)', en: 'Link'),
      ],
      rows: [
        [
          BilingualText(hi: 'स्वतः अपडेट', en: 'Auto Updates'),
          BilingualText(hi: 'नहीं (स्वतंत्र कॉपी)', en: 'No (static copy inside file)'),
          BilingualText(hi: 'हाँ (स्रोत Excel बदलने पर)', en: 'Yes (refreshes from source)'),
        ],
        [
          BilingualText(hi: 'फ़ाइल आकार', en: 'Document File Size'),
          BilingualText(hi: 'अधिक बड़ा', en: 'Larger'),
          BilingualText(hi: 'छोटा व हल्का', en: 'Smaller'),
        ],
        [
          BilingualText(hi: 'अकेले ईमेल भेजना', en: 'Emailing Standalone'),
          BilingualText(hi: 'पूरी तरह सुरक्षित', en: 'Safe and self-contained'),
          BilingualText(hi: 'लिंक टूटने का जोखिम', en: 'Risk of broken external link'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'डेटा प्रकार के अनुसार सही चार्ट का चयन',
        en: 'Selecting the Right Chart for Your Data',
      ),
      headers: [
        BilingualText(hi: 'विश्लेषण उद्देश्य', en: 'Analytical Goal'),
        BilingualText(hi: 'सर्वोत्तम चार्ट', en: 'Best Chart Type'),
        BilingualText(hi: 'बचने योग्य बात', en: 'What to Avoid'),
      ],
      rows: [
        [
          BilingualText(hi: 'समय के साथ रुझान', en: 'Trend Over Time'),
          BilingualText(hi: 'Line Chart', en: 'Line Chart'),
          BilingualText(hi: 'Pie Chart का प्रयोग', en: 'Using a Pie Chart'),
        ],
        [
          BilingualText(hi: 'विभाग/शाखा तुलना', en: 'Category Comparison'),
          BilingualText(hi: 'Bar / Column Chart', en: 'Bar / Column Chart'),
          BilingualText(hi: '3D झुके हुए स्तंभ', en: 'Distorted 3D bars'),
        ],
        [
          BilingualText(hi: 'कुल का प्रतिशत भाग', en: 'Part-to-Whole Share'),
          BilingualText(hi: 'Pie / Donut (≤5 स्लाइस)', en: 'Pie / Donut (≤5 slices)'),
          BilingualText(hi: '10+ छोटी स्लाइसें', en: '10+ tiny crowded slices'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'चार-ऐप इंटीग्रेटेड ऑफिस पाइपलाइन',
        en: 'Four-App Integrated Office Reporting Pipeline',
      ),
      ascii: '''[ MS Access DB ]  ---(Export / Power Query)--->  [ MS Excel ]
  (Raw Records)                               (Clean + Pivot + Chart)
                                                   /           \\
                                     (Mail Merge) /             \\ (Link/Embed Chart)
                                                 v               v
                                          [ MS Word ]    [ MS PowerPoint ]
                                        (Report/Letters)  (Executive Slides)''',
      caption: BilingualText(
        hi: 'केंद्रीय डेटाबेस से लेकर अंतिम प्रस्तुति तक सभी चार एप्लिकेशन एक बिना-दोहराव वाली पाइपलाइन में कार्य करते हैं।',
        en: 'Data flows smoothly from Access storage through Excel analytics into Word reports and PowerPoint slides.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'मानक प्रोजेक्ट फ़ोल्डर व फ़ाइल नेमिंग वृक्ष',
        en: 'Standard Project Folder & Naming Hierarchy',
      ),
      ascii: '''DCA_Q4_Project/
  ├── 01_RawData/     -> 2026-12-01_SalesDB_v01.accdb
  ├── 02_Analysis/    -> 2026-12-10_SalesAnalysis_v02.xlsx
  ├── 03_Reports/     -> 2026-12-18_QuarterlyReport_v02.docx
  ├── 04_Slides/      -> 2026-12-20_ExecDeck_v01.pptx
  ├── 05_FinalPDF/    -> 2026-12-22_QuarterlyPack_FINAL.pdf
  └── 99_Archive/     -> (superseded drafts)''',
      caption: BilingualText(
        hi: 'संख्यांकित फ़ोल्डर और ISO दिनांक वाले नाम टीम को हर समय सही संस्करण तुरंत ढूँढने में मदद करते हैं।',
        en: 'Numbered folders paired with ISO dates prevent duplicate confusion and keep archives tidy.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + Alt + F5 (Excel) : सभी जुड़े हुए डेटा कनेक्शन और PivotTable एक साथ Refresh करें',
    'Ctrl + T (Excel) : सामान्य सेल रेंज को डायनामिक Excel Table में बदलें',
    'F7 (Word/Excel/PPT) : दस्तावेज़ की वर्तनी व व्याकरण (Spelling & Grammar) जाँचें',
    'Ctrl + Shift + E (Word) : Track Changes तुरंत चालू या बंद करें',
    'F5 (PowerPoint) : स्लाइड शो पहली स्लाइड से प्रारंभ करें',
    'Shift + F5 (PowerPoint) : स्लाइड शो वर्तमान स्लाइड से प्रारंभ करें',
    'Alt + F5 (PowerPoint) : Speaker Notes सहित Presenter View प्रारंभ करें',
    'B / W (Slideshow के दौरान) : दर्शकों का ध्यान केंद्रित करने हेतु स्क्रीन ब्लैक या व्हाइट करें',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'Access भंडारण, Excel विश्लेषण, Word औपचारिक रिपोर्ट और PowerPoint दृश्य प्रस्तुति का सर्वश्रेष्ठ टूल है।',
      en: 'Access handles storage, Excel runs analysis, Word builds reports, and PowerPoint presents insights.',
    ),
    BilingualText(
      hi: 'Power Query लाइव लिंक द्वारा Excel में केवल `Refresh All` से Access का ताज़ा डेटा आता है।',
      en: 'Live Power Query connections pull fresh Access data into Excel with one `Refresh All`.',
    ),
    BilingualText(
      hi: 'डेटा साफ करने में `TRIM()`, `PROPER()`, `Remove Duplicates` और `IFERROR()` अनिवार्य हैं।',
      en: 'Clean data first using `TRIM()`, `PROPER()`, duplicate removal, and `IFERROR()`.',
    ),
    BilingualText(
      hi: 'अकेले ईमेल करने वाली फ़ाइल में ऑब्जेक्ट Embed करें और साझा आंतरिक फ़ोल्डर में Link उपयोग करें।',
      en: 'Embed charts for standalone emails; Link charts inside shared internal project folders.',
    ),
    BilingualText(
      hi: 'Excel सूची और Word Mail Merge से सैकड़ों व्यक्तिगत पत्र सेकंडों में बन जाते हैं।',
      en: 'Mail Merge combines Excel lists with Word templates for effortless bulk personalization.',
    ),
    BilingualText(
      hi: '`YYYY-MM-DD_Project_Doc_v01` नेमिंग मानक और `99_Archive` फ़ोल्डर वर्ज़न भ्रम रोकते हैं।',
      en: 'ISO-dated filenames and numbered folders keep versions clear and chronologically sorted.',
    ),
    BilingualText(
      hi: 'भेजने से पूर्व वर्तनी, फ़ॉर्मूला, प्रिंट प्रिव्यू, हेडर/फ़ुटर और PDF लिंक की 5-बिंदु QA जाँच करें।',
      en: 'Always run a 5-point QA audit covering spelling, formulas, print preview, headers, and PDF checks.',
    ),
    BilingualText(
      hi: '6×6 नियम, Slide Master, Presenter View और PDF बैकअप प्रभावी प्रस्तुति वितरण के स्तंभ हैं।',
      en: 'Combine the 6×6 rule, Slide Master, Presenter View, and a PDF backup for confident delivery.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_10_p1',
      title: BilingualText(
        hi: 'एकीकृत मासिक बिक्री पैक (Excel → Word Mail Merge + Linked Chart → PPT)',
        en: 'Integrated Monthly Pack: Excel → Word Report & Mail Merge → PPT',
      ),
      objective: BilingualText(
        hi: 'एक ही Excel स्रोत से साफ़ विश्लेषण, Word रिपोर्ट/पत्र और 5-स्लाइड PowerPoint प्रस्तुति तैयार करना।',
        en: 'Build a cleaned Excel analysis feeding both a Word summary/Mail Merge and a 5-slide PowerPoint briefing.',
      ),
      toolName: 'MS Excel, MS Word & MS PowerPoint',
      duration: '45 Minutes',
      steps: [
        BilingualText(
          hi: 'प्रोजेक्ट फ़ोल्डर `DCA_Lab10` बनाएँ जिसमें `01_Data`, `02_Reports`, `03_Slides` और `04_FinalPDF` सबफ़ोल्डर हों।',
          en: 'Create folder `DCA_Lab10` with subfolders `01_Data`, `02_Reports`, `03_Slides`, and `04_FinalPDF`.',
        ),
        BilingualText(
          hi: 'Excel में 10 शाखाओं की बिक्री शीट बनाएँ, `TRIM`/`PROPER` से नाम सुधारें, कुल व % शेयर निकालें और एक Column Chart तैयार करें।',
          en: 'Create a 10-branch sales sheet in Excel, clean names using `TRIM`/`PROPER`, add totals and `% Share`, and build a Column Chart.',
        ),
        BilingualText(
          hi: 'MS Word में `Heading 1`/`Heading 2` से एक पृष्ठ की सारांश रिपोर्ट लिखें और Excel चार्ट को Paste Special द्वारा Link करें।',
          en: 'Draft a 1-page Word executive summary using `Heading 1`/`Heading 2` and link the Excel chart via Paste Special.',
        ),
        BilingualText(
          hi: 'Word के Mailings टैब से उसी Excel शीट को जोड़कर सभी 10 शाखा प्रबंधकों के लिए बधाई/लक्ष्य पत्र (Mail Merge) तैयार करें।',
          en: 'Run Word Mail Merge against the Excel workbook to generate 10 personalized branch manager memos.',
        ),
        BilingualText(
          hi: 'PowerPoint में `Slides from Outline` द्वारा Word रिपोर्ट आयात करें, एक स्वच्छ थीम लगाएँ और मुख्य KPI जोड़ें।',
          en: 'Import the Word outline into PowerPoint (`Slides from Outline`), apply a crisp theme, and add KPI callouts.',
        ),
        BilingualText(
          hi: 'QA चेकलिस्ट (F7, फ़ॉर्मूला, Print Preview) पूर्ण करके सभी अंतिम संस्करण `YYYY-MM-DD_Lab10_FINAL.pdf` में एक्सपोर्ट करें।',
          en: 'Complete QA (spellcheck, formula audit, print preview) and export final deliverables as ISO-dated PDFs.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सुव्यवस्थित प्रोजेक्ट फ़ोल्डर, लिंक्ड चार्ट सहित Word रिपोर्ट, 10 व्यक्तिगत Mail Merge पत्र और 5-स्लाइड PDF डेक।',
        en: 'Organized folder hierarchy, linked Word report, 10 personalized Mail Merge memos, and a polished 5-slide PDF deck.',
      ),
    ),
    PracticalTask(
      id: 'dca_10_p2',
      title: BilingualText(
        hi: 'MS Access छात्र तालिका से Excel लाइव क्वेरी डैशबोर्ड बनाना',
        en: 'Live MS Access to Excel Query Dashboard Refresh Lab',
      ),
      objective: BilingualText(
        hi: 'MS Access के डेटा को Excel में लाइव कनेक्शन द्वारा जोड़कर `Refresh All` स्वचालन सत्यापित करना।',
        en: 'Connect an MS Access database directly to Excel and verify automatic updates via `Refresh All`.',
      ),
      toolName: 'MS Access & MS Excel',
      duration: '30 Minutes',
      steps: [
        BilingualText(
          hi: 'MS Access में `StudentDB.accdb` खोलें या `Students` टेबल बनाएँ (ID, Name, Course, FeesPaid)।',
          en: 'Open/create `StudentDB.accdb` with a `Students` table (ID, Name, Course, FeesPaid) and add 8 records.',
        ),
        BilingualText(
          hi: 'Excel खोलें और `Data → Get Data → From Database → From Microsoft Access Database` चुनें।',
          en: 'Open Excel and select `Data → Get Data → From Database → From Microsoft Access Database`.',
        ),
        BilingualText(
          hi: '`Students` टेबल चुनकर `Load` पर क्लिक करें जिससे डेटा लाइव टेबल के रूप में शीट में आए।',
          en: 'Pick the `Students` table and click `Load` to populate a connected Excel Table.',
        ),
        BilingualText(
          hi: 'इस टेबल पर एक PivotTable बनाकर कोर्स-वार कुल `FeesPaid` की गणना करें।',
          en: 'Insert a PivotTable summing `FeesPaid` grouped by `Course`.',
        ),
        BilingualText(
          hi: 'Access में वापस जाकर 2 नए छात्रों की प्रविष्टि जोड़ें और टेबल सेव करें।',
          en: 'Return to Access, append 2 new student records, and save the table.',
        ),
        BilingualText(
          hi: 'Excel में `Ctrl + Alt + F5` (Refresh All) दबाकर पुष्टि करें कि कुल छात्र संख्या 8 से 10 हो गई है।',
          en: 'Press `Ctrl + Alt + F5` (Refresh All) in Excel and confirm totals update from 8 to 10 students.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'एक लाइव Access-लिंक्ड Excel वर्कबुक और ऑटो-अपडेटिंग PivotTable डैशबोर्ड।',
        en: 'A live Access-linked Excel dashboard whose PivotTable updates instantly on Refresh All.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'आपने अपनी PowerPoint स्लाइड में Excel चार्ट "Link" किया है और फिर केवल `.pptx` फ़ाइल ईमेल पर बॉस को भेज दी। दूसरे कंप्यूटर पर क्या समस्या आ सकती है?',
        en: 'You linked an Excel chart inside PowerPoint and emailed only the `.pptx` file to your manager. What issue may occur?',
      ),
      answer: BilingualText(
        hi: 'चूँकि `.xlsx` स्रोत फ़ाइल साथ नहीं भेजी गई, इसलिए बॉस के कंप्यूटर पर लिंक टूट जाएगा और चार्ट अपडेट नहीं हो पाएगा या त्रुटि/पुरानी छवि दिखेगी। बाहरी ईमेल के लिए हमेशा चार्ट को `Embed` करें या साथ में PDF प्रति भेजें।',
        en: 'Because the linked `.xlsx` source stayed on your computer, the external path breaks on your manager\'s PC and cannot refresh. Embed objects or send a flattened PDF when emailing standalone decks.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Excel में तैयार रिपोर्ट प्रिंट करते समय अंतिम दो कॉलम अगले पृष्ठ पर कट कर जा रहे हैं। आप इसे कैसे ठीक करेंगे?',
        en: 'While printing an Excel report, the last two columns spill onto a separate page. How do you fix it?',
      ),
      answer: BilingualText(
        hi: '`Page Layout` टैब में जाकर Orientation को `Landscape` करें, Margins को `Narrow` चुनें और `Scale to Fit → Width: 1 page` सेट करें। इसके बाद `Ctrl + P` प्रिंट प्रिव्यू में पुष्टि करें कि सभी कॉलम पठनीय आकार में एक पृष्ठ पर फिट हो गए हैं।',
        en: 'Switch Orientation to `Landscape`, set Margins to `Narrow`, and choose `Scale to Fit → Width: 1 page`. Confirm readability inside `Ctrl + P` Print Preview before printing.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'किसी प्रस्तुति से ठीक पहले पता चला कि ऑफिस के दूसरे कंप्यूटर में आपकी डिज़ाइन वाला फ़ॉन्ट इंस्टॉल नहीं है। आप क्या उपाय अपनाएँगे?',
        en: 'Minutes before presenting, you realize the venue PC lacks your custom presentation font. What prevents layout breakage?',
      ),
      answer: BilingualText(
        hi: 'PowerPoint में `File → Options → Save → Embed fonts in the file` चालू करके सेव करें। साथ ही सुरक्षा हेतु पूरे डेक की एक PDF प्रति और USB बैकअप हमेशा साथ रखें ताकि हर कंप्यूटर पर लेआउट हूबहू दिखे।',
        en: 'Enable `File → Options → Save → Embed fonts in the file` inside PowerPoint, and always carry a static PDF backup on USB so typography never shifts unexpectedly.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_10_q1',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'चार-ऐप ऑफिस पाइपलाइन में हजारों संबंधपरक (Relational) रिकॉर्ड स्टोर करने के लिए सर्वश्रेष्ठ टूल कौन-सा है?',
        en: 'In the four-app office pipeline, which tool is best for storing structured relational records?',
      ),
      options: [
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
        BilingualText(hi: 'MS Access', en: 'MS Access'),
        BilingualText(hi: 'MS PowerPoint', en: 'MS PowerPoint'),
        BilingualText(hi: 'Notepad', en: 'Notepad'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'MS Access संबंधपरक डेटाबेस प्रबंधन प्रणाली (RDBMS) है जो बड़े संरचित रिकॉर्ड सुरक्षित रखती है।',
        en: 'MS Access is designed for relational storage, keys, and structured database queries.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q2',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में जुड़े हुए बाहरी Access डेटा को एक साथ अपडेट करने की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut refreshes all external data connections and PivotTables in Excel?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Alt + F5', en: 'Ctrl + Alt + F5'),
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`Ctrl + Alt + F5` (Refresh All) Power Query और PivotTables को ताज़ा डेटा से अपडेट करता है।',
        en: '`Ctrl + Alt + F5` executes Refresh All across linked queries and PivotTables.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q3',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में टेक्स्ट से अतिरिक्त अनावश्यक स्पेस हटाने के लिए कौन-सा फ़ंक्शन उपयोग होता है?',
        en: 'Which Excel function strips extra leading, trailing, and repeated spaces from text?',
      ),
      options: [
        BilingualText(hi: 'SUM()', en: 'SUM()'),
        BilingualText(hi: 'NOW()', en: 'NOW()'),
        BilingualText(hi: 'TRIM()', en: 'TRIM()'),
        BilingualText(hi: 'COUNT()', en: 'COUNT()'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`TRIM()` शब्दों के बीच एक स्पेस छोड़कर बाकी सभी अनावश्यक स्पेस हटा देता है।',
        en: '`TRIM()` cleans unwanted spaces so lookups and merges match accurately.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q4',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किसी Excel चार्ट को अकेले ईमेल की जाने वाली Word रिपोर्ट में डालने हेतु कौन-सा तरीका सुरक्षित है?',
        en: 'Which method is safest when placing an Excel chart inside a standalone Word report sent via email?',
      ),
      options: [
        BilingualText(hi: 'Embed करना', en: 'Embed'),
        BilingualText(hi: 'केवल शॉर्टकट पथ लिखना', en: 'Write folder path only'),
        BilingualText(hi: 'बाहरी लिंक छोड़कर Excel डिलीट करना', en: 'Link and delete Excel'),
        BilingualText(hi: 'स्क्रीन फोटो बिना शीर्षक लगाना', en: 'Uncropped screenshot'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Embed करने से चार्ट की स्वतंत्र प्रति Word फ़ाइल के अंदर सेव हो जाती है और लिंक नहीं टूटता।',
        en: 'Embedding stores a self-contained copy inside the Word document.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q5',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Word के किस फ़ीचर से Excel की छात्र सूची जोड़कर 100 व्यक्तिगत प्रमाणपत्र एक साथ बनाए जाते हैं?',
        en: 'Which MS Word feature merges an Excel student list to produce 100 personalized certificates at once?',
      ),
      options: [
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
        BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
        BilingualText(hi: 'Watermark', en: 'Watermark'),
        BilingualText(hi: 'Macros View', en: 'Macros View'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Mail Merge एक मास्टर दस्तावेज़ में Excel के प्रत्येक रिकॉर्ड को स्वतः भर देता है।',
        en: 'Mail Merge populates one master layout automatically with each row from an Excel source.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q6',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Word की कौन-सी स्टाइल PowerPoint के `Slides from Outline` में नई स्लाइड का शीर्षक बन जाती है?',
        en: 'Which Word style automatically becomes a new slide title when imported via `Slides from Outline`?',
      ),
      options: [
        BilingualText(hi: 'Normal Text', en: 'Normal Text'),
        BilingualText(hi: 'Footnote', en: 'Footnote'),
        BilingualText(hi: 'Heading 1', en: 'Heading 1'),
        BilingualText(hi: 'Caption', en: 'Caption'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'PowerPoint में आयात करते समय `Heading 1` स्लाइड शीर्षक और `Heading 2` बुलेट पॉइंट बनते हैं।',
        en: '`Heading 1` generates slide titles and `Heading 2` becomes bulleted body text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q7',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'फ़ाइल नाम में कालानुक्रम (Chronological sorting) के लिए सबसे अच्छा दिनांक प्रारूप कौन-सा है?',
        en: 'Which date format ensures automatic chronological sorting inside filenames?',
      ),
      options: [
        BilingualText(hi: 'DD-MM-YYYY', en: 'DD-MM-YYYY'),
        BilingualText(hi: 'MM-DD-YYYY', en: 'MM-DD-YYYY'),
        BilingualText(hi: 'YYYY-MM-DD', en: 'YYYY-MM-DD'),
        BilingualText(hi: 'Friday_Dec', en: 'Friday_Dec'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'ISO मानक `YYYY-MM-DD` वर्ष, माह और दिन के क्रम से सही वर्णमाला/कालानुक्रम सॉर्ट देता है।',
        en: 'ISO format `YYYY-MM-DD` sorts files perfectly in chronological order.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q8',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा फ़ाइल नाम सबसे पेशेवर और मानक के अनुरूप है?',
        en: 'Which of the following filenames follows professional naming standards?',
      ),
      options: [
        BilingualText(hi: 'final final report.docx', en: 'final final report.docx'),
        BilingualText(hi: '2026-12-30_SalesReport_v02.docx', en: '2026-12-30_SalesReport_v02.docx'),
        BilingualText(hi: 'new doc (3)!!.docx', en: 'new doc (3)!!.docx'),
        BilingualText(hi: 'report/dec:2026.docx', en: 'report/dec:2026.docx'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'इसमें ISO तारीख, स्पष्ट विषय, Underscore सेपरेशन और वर्ज़न कोड (`v02`) है।',
        en: 'It includes an ISO date, clean label, underscores instead of spaces, and version code.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q9',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में समीक्षक द्वारा किए गए हर बदलाव को रंगीन चिह्नों में दिखाने वाली सुविधा है:',
        en: 'Which Word feature highlights every insertion and deletion made during review?',
      ),
      options: [
        BilingualText(hi: 'Track Changes', en: 'Track Changes'),
        BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
        BilingualText(hi: 'WordArt', en: 'WordArt'),
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Track Changes (`Ctrl + Shift + E`) बदलावों को Accept या Reject करने की सुविधा देता है।',
        en: 'Track Changes logs revisions so authors can Accept or Reject each edit cleanly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q10',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel सेल में `###` दिखने का क्या अर्थ होता है?',
        en: 'What does `###` displayed inside an Excel numeric cell indicate?',
      ),
      options: [
        BilingualText(hi: 'वायरस संक्रमण', en: 'Virus infection'),
        BilingualText(hi: 'गलत पासवर्ड', en: 'Wrong password'),
        BilingualText(hi: 'फ़ॉर्मूला डिलीट हो गया', en: 'Deleted formula'),
        BilingualText(hi: 'कॉलम की चौड़ाई संख्या दिखाने हेतु कम है', en: 'Column is too narrow to display the value'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'कॉलम बॉर्डर पर डबल-क्लिक करके चौड़ाई बढ़ाते ही संख्या तुरंत सामान्य दिखाई देने लगती है।',
        en: 'Auto-fitting or widening the column immediately restores the numeric display.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q11',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'समय के साथ मासिक बिक्री में वृद्धि या गिरावट दिखाने के लिए कौन-सा चार्ट सर्वश्रेष्ठ है?',
        en: 'Which chart type is best suited to show monthly sales trends over time?',
      ),
      options: [
        BilingualText(hi: 'Line Chart', en: 'Line Chart'),
        BilingualText(hi: 'Pie Chart', en: 'Pie Chart'),
        BilingualText(hi: 'Radar Chart', en: 'Radar Chart'),
        BilingualText(hi: 'Doughnut 3D', en: 'Doughnut 3D'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Line Chart क्रमिक समय-बिंदुओं के रुझान (Trend) को सबसे स्पष्ट दर्शाता है।',
        en: 'Line Charts clearly depict continuous rises and dips over time periods.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q12',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PowerPoint के "6×6 नियम" का मुख्य उद्देश्य क्या है?',
        en: 'What is the goal of the "6×6 rule" in PowerPoint slide design?',
      ),
      options: [
        BilingualText(hi: 'हर स्लाइड पर 6 चार्ट लगाना', en: 'Place 6 charts per slide'),
        BilingualText(hi: 'स्लाइड को साफ़, संक्षिप्त व पढ़ने योग्य रखना', en: 'Keep slides uncluttered and scannable'),
        BilingualText(hi: 'केवल 6 रंगों से टेक्स्ट रंगना', en: 'Use 6 bright text colors'),
        BilingualText(hi: 'केवल 6 स्लाइड ही बनाना', en: 'Limit decks strictly to 6 slides'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'लगभग 6 बुलेट और प्रति बुलेट 6 शब्दों से दर्शक आसानी से मुख्य बिंदु समझ पाते हैं।',
        en: 'Limiting bullets to ~6 short lines prevents wall-of-text slides.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q13',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PowerPoint में सभी स्लाइडों पर एक समान लोगो, फ़ॉन्ट और फ़ुटर एक साथ लगाने के लिए किसे संपादित करें?',
        en: 'Where should you place a company logo and footer so they appear uniformly on every slide?',
      ),
      options: [
        BilingualText(hi: 'Speaker Notes', en: 'Speaker Notes'),
        BilingualText(hi: 'Transitions Tab', en: 'Transitions Tab'),
        BilingualText(hi: 'Slide Master', en: 'Slide Master'),
        BilingualText(hi: 'Comments Pane', en: 'Comments Pane'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'View → Slide Master पूरे प्रेजेंटेशन की एकरूप डिज़ाइन नियंत्रित करता है।',
        en: 'Slide Master governs global layout, fonts, logos, and footers centrally.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q14',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PowerPoint में Speaker Notes और टाइमर के साथ Presenter View खोलने की शॉर्टकट कुंजी है:',
        en: 'Which shortcut launches Presenter View showing notes and timer on the speaker\'s laptop?',
      ),
      options: [
        BilingualText(hi: 'Alt + F5', en: 'Alt + F5'),
        BilingualText(hi: 'Ctrl + F5', en: 'Ctrl + F5'),
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'Esc', en: 'Esc'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`Alt + F5` Presenter View खोलता है जिसमें वक्ता को नोट्स व अगली स्लाइड दिखती है।',
        en: '`Alt + F5` opens Presenter View privately on the presenter\'s monitor.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q15',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'स्लाइड शो के दौरान दर्शकों का ध्यान पूरी तरह वक्ता पर लाने हेतु स्क्रीन को काला करने की कुंजी क्या है?',
        en: 'During an active slideshow, pressing which key temporarily blanks the screen to black?',
      ),
      options: [
        BilingualText(hi: 'X', en: 'X'),
        BilingualText(hi: 'B', en: 'B'),
        BilingualText(hi: 'P', en: 'P'),
        BilingualText(hi: 'D', en: 'D'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`B` से स्क्रीन काली और `W` से सफ़ेद हो जाती है; दोबारा दबाने पर स्लाइड लौट आती है।',
        en: 'Pressing `B` turns the slide black (and `W` white) to refocus audience attention.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q16',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में किसी सूत्र को नीचे कॉपी करते समय रेंज `\$A\$1:\$D\$20` को स्थिर रखने हेतु क्या प्रयुक्त होता है?',
        en: 'What does putting dollar signs in `\$A\$1:\$D\$20` achieve in Excel formulas?',
      ),
      options: [
        BilingualText(hi: 'इसे करेंसी बनाता है', en: 'Formats as currency'),
        BilingualText(hi: 'टेक्स्ट को बड़ा करता है', en: 'Uppercases text'),
        BilingualText(hi: 'रेंज को Absolute Reference बनाता है', en: 'Locks it as an Absolute Reference'),
        BilingualText(hi: 'कॉलम छिपा देता है', en: 'Hides the column'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`\$` चिह्न पंक्ति व कॉलम को लॉक करता है ताकि फ़ॉर्मूला कॉपी करते समय संदर्भ न खिसके।',
        en: 'Dollar signs anchor row/column references during AutoFill copying.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q17',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Word/Excel में वर्तनी और व्याकरण की जाँच (Spelling & Grammar) के लिए कौन-सी फंक्शन कुंजी है?',
        en: 'Which function key launches Spelling & Grammar check across Microsoft Office apps?',
      ),
      options: [
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F7', en: 'F7'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`F7` Word, Excel और PowerPoint में वर्तनी जाँच खोलता है।',
        en: '`F7` invokes Spell Check as part of final reporting QA.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q18',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में किसी सूत्र से आने वाले `#DIV/0!` या `#N/A` त्रुटि संदेश को स्वच्छ आउटपुट से ढकने वाला फ़ंक्शन है:',
        en: 'Which Excel function replaces `#DIV/0!` or `#N/A` errors with a clean fallback message?',
      ),
      options: [
        BilingualText(hi: 'IFERROR()', en: 'IFERROR()'),
        BilingualText(hi: 'UPPER()', en: 'UPPER()'),
        BilingualText(hi: 'LEN()', en: 'LEN()'),
        BilingualText(hi: 'MID()', en: 'MID()'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`IFERROR(formula, 0)` या `IFERROR(formula, "Not Found")` रिपोर्ट को साफ़ बनाता है।',
        en: '`IFERROR()` catches formula errors cleanly so dashboards never look broken.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q19',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'प्रोजेक्ट फ़ोल्डर में पुरानी ड्राफ़्ट फ़ाइलों को बिना हटाए अलग व्यवस्थित रखने के लिए किस फ़ोल्डर में रखें?',
        en: 'Where should superseded draft files be stored so active working folders stay uncluttered?',
      ),
      options: [
        BilingualText(hi: 'Recycle Bin', en: 'Recycle Bin'),
        BilingualText(hi: '99_Archive फ़ोल्डर', en: '99_Archive folder'),
        BilingualText(hi: 'Desktop शॉर्टकट', en: 'Desktop root'),
        BilingualText(hi: 'Downloads फ़ोल्डर', en: 'Downloads folder'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'पुराने ड्राफ़्ट `99_Archive` में रखने से ऑडिट व पुनर्प्राप्ति सुरक्षित रहती है।',
        en: 'Keeping outdated drafts in `99_Archive` preserves history without cluttering current finals.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_q20',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'PowerPoint में बॉडी टेक्स्ट का पठनीय न्यूनतम फ़ॉन्ट आकार सामान्यतः कितना होना चाहिए?',
        en: 'What is a recommended minimum readable body font size for PowerPoint slides?',
      ),
      options: [
        BilingualText(hi: '8–10 pt', en: '8–10 pt'),
        BilingualText(hi: '11–12 pt', en: '11–12 pt'),
        BilingualText(hi: '18–22 pt', en: '18–22 pt'),
        BilingualText(hi: '6 pt', en: '6 pt'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '18–22 pt से छोटा टेक्स्ट कक्षा या मीटिंग हॉल में पीछे बैठे श्रोताओं के लिए पढ़ना कठिन होता है।',
        en: 'Keeping body text at 18–22 pt ensures clear legibility across meeting rooms.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_10_fb1',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Excel डेटा से सामान्य रेंज को स्वतः बढ़ने वाली आधिकारिक टेबल में बदलने की शॉर्टकट कुंजी ______ है।',
        en: 'The shortcut to convert a plain Excel range into a structured dynamic Table is ______.',
      ),
      acceptedAnswers: ['ctrl+t', 'ctrl + t'],
      explanation: BilingualText(
        hi: '`Ctrl + T` टेबल फ़ॉर्मैट बनाता है जो नए रिकॉर्ड जुड़ने पर सूत्र व चार्ट रेंज स्वतः बढ़ाता है।',
        en: '`Ctrl + T` creates an Excel Table whose range auto-expands with new rows.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb2',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Word में सभी नामों का पहला अक्षर बड़ा करने के लिए Excel में ______ फ़ंक्शन प्रयुक्त होता है।',
        en: 'To capitalize the first letter of every word in messy text names inside Excel, use the ______ function.',
      ),
      acceptedAnswers: ['proper', 'proper()'],
      explanation: BilingualText(
        hi: '`PROPER("rahul sharma")` का परिणाम `Rahul Sharma` होता है।',
        en: '`PROPER()` converts lowercase or mixed-case names to Title Case.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb3',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Word में `Track Changes` चालू या बंद करने की शॉर्टकट कुंजी ______ है।',
        en: 'In Microsoft Word, the shortcut to toggle Track Changes on or off is ______.',
      ),
      acceptedAnswers: ['ctrl+shift+e', 'ctrl + shift + e'],
      explanation: BilingualText(
        hi: '`Ctrl + Shift + E` तुरंत रिव्यू मोड चालू या बंद करता है।',
        en: '`Ctrl + Shift + E` toggles Track Changes directly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb4',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'PowerPoint स्लाइड शो को पहली स्लाइड से प्रारंभ करने के लिए ______ कुंजी दबाई जाती है।',
        en: 'To start a PowerPoint presentation from Slide 1, press ______.',
      ),
      acceptedAnswers: ['f5'],
      explanation: BilingualText(
        hi: '`F5` पहली स्लाइड से और `Shift + F5` वर्तमान स्लाइड से शो शुरू करता है।',
        en: '`F5` launches the slideshow from the beginning; `Shift + F5` from current slide.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb5',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Excel वर्कशीट में प्रत्येक मुद्रित पेज के ऊपर टेबल हेडर दोहराने के लिए ______ सेटिंग उपयोग होती है।',
        en: 'To repeat header rows at the top of every printed Excel page, configure Print ______.',
      ),
      acceptedAnswers: ['titles', 'print titles'],
      explanation: BilingualText(
        hi: '`Page Layout → Print Titles` बहु-पृष्ठ प्रिंटआउट में कॉलम हेडर दोहराता है।',
        en: '`Print Titles` repeats selected rows across all printed sheets.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb6',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'स्लाइड पर भरे हुए अतिरिक्त विवरण को वक्ता के लिए नीचे ______ भाग में लिखना चाहिए।',
        en: 'Extra talking points kept off the visual slide belong inside PowerPoint ______ Notes.',
      ),
      acceptedAnswers: ['speaker', 'speaker notes'],
      explanation: BilingualText(
        hi: 'Speaker Notes केवल वक्ता को Presenter View में दिखते हैं, दर्शकों को नहीं।',
        en: 'Speaker Notes stay visible privately in Presenter View.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb7',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Office फ़ाइलों में "Save As" डायलॉग खोलने के लिए ______ फ़ंक्शन कुंजी दबाई जाती है।',
        en: 'Pressing ______ opens the Save As dialog box across MS Word, Excel, and PowerPoint.',
      ),
      acceptedAnswers: ['f12'],
      explanation: BilingualText(
        hi: '`F12` नए वर्ज़न नाम (`v02`) से तुरंत फ़ाइल सहेजने का तेज़ तरीका है।',
        en: '`F12` is the universal shortcut for Save As in Microsoft Office.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb8',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Word Mail Merge में प्रत्येक प्राप्तकर्ता को अलग-अलग देखने हेतु `______ Results` बटन दबाया जाता है।',
        en: 'Before completing a Word Mail Merge, click `______ Results` to inspect merged entries.',
      ),
      acceptedAnswers: ['preview'],
      explanation: BilingualText(
        hi: '`Preview Results` से लंबे नाम व लेआउट की पूर्व-जाँच हो जाती है।',
        en: '`Preview Results` catches wrapping or field alignment issues before printing.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb9',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'रिपोर्टिंग में सभी डाउनस्ट्रीम आउटपुट के लिए एक ही विश्वसनीय केंद्रीय डेटा स्रोत को Single ______ of Truth कहते हैं।',
        en: 'Keeping one authoritative central file that feeds all reports is called a Single ______ of Truth.',
      ),
      acceptedAnswers: ['source'],
      explanation: BilingualText(
        hi: 'Single Source of Truth अलग-अलग फ़ाइलों में परस्पर विरोधी आँकड़े बनने से रोकता है।',
        en: 'Single Source of Truth eliminates conflicting figures across deliverables.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_fb10',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'संपूर्ण की तुलना में भागों (≤5 श्रेणियाँ) का अनुपात दिखाने हेतु ______ चार्ट उपयुक्त होता है।',
        en: 'To show part-to-whole proportions with 5 or fewer slices, use a ______ chart.',
      ),
      acceptedAnswers: ['pie', 'donut', 'doughnut'],
      explanation: BilingualText(
        hi: 'कम श्रेणियों में प्रतिशत भाग दर्शाने के लिए Pie या Donut चार्ट स्पष्ट रहता है।',
        en: 'Pie or Donut charts work best when illustrating a handful of percentage shares.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_10_tf1',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Excel में बनाए गए चार्ट को PowerPoint में Link करने पर Excel के अंक बदलते ही स्लाइड अपडेट हो सकती है।',
        en: 'Linking an Excel chart into PowerPoint allows updates in Excel to refresh the slide chart.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। बशर्ते दोनों फ़ाइलें सही पाथ पर उपलब्ध हों, लिंक किया चार्ट स्वतः अपडेट हो जाता है।',
        en: 'True. Linked charts reflect source workbook edits as long as the file path remains intact.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf2',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Word Mail Merge के लिए Excel शीट की पहली पंक्ति में Merged Cells होना अनिवार्य है।',
        en: 'Excel source sheets for Word Mail Merge should contain merged cells in Row 1 headers.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। मर्ज किए गए हेडर Mail Merge को भ्रमित करते हैं; पहली पंक्ति में साफ़ एकल हेडर होने चाहिए।',
        en: 'False. Merged cells break field mapping; keep Row 1 as plain individual column headers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf3',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'पेशेवर रिपोर्ट में `final_new_last_ok.docx` की तुलना में `2026-12-30_Report_v02.docx` बेहतर नाम है।',
        en: '`2026-12-30_Report_v02.docx` is a better filename standard than `final_new_last_ok.docx`.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। ISO दिनांक और वर्ज़न कोड फ़ाइलों को व्यवस्थित व भ्रम-मुक्त रखते हैं।',
        en: 'True. ISO dates and version suffixes sort chronologically and avoid confusion.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf4',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'डेटा अनुपात को अधिक सटीक दर्शाने के लिए हमेशा 3D Pie चार्ट का उपयोग करना चाहिए।',
        en: '3D Pie charts should always be chosen because they display proportions more accurately.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। 3D परिप्रेक्ष्य आगे की स्लाइसों को वास्तविकता से बड़ा दिखाकर पाठक को भ्रमित करता है।',
        en: 'False. 3D tilt distorts perceived slice sizes; flat 2D charts are more accurate.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf5',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अंतिम Word रिपोर्ट भेजने से पहले सभी Track Changes स्वीकार/अस्वीकार कर देने चाहिए।',
        en: 'All Track Changes edits should be accepted or rejected before issuing a final report.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। अधूरे लाल-रेखांकित ड्राफ़्ट बदलाव भेजना अव्यवसायिक माना जाता है।',
        en: 'True. Distributing raw redlines looks careless unless specifically requested.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf6',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'प्रस्तुति के दौरान दर्शकों के सामने हर स्लाइड का एक-एक शब्द पढ़कर सुनाना सर्वोत्तम तकनीक है।',
        en: 'Reading every single word verbatim off the projected slides is the best delivery style.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। स्लाइड मुख्य संकेतों के लिए हैं; वक्ता को आँख मिलाकर अपनी भाषा में व्याख्या करनी चाहिए।',
        en: 'False. Slides highlight anchors while the presenter speaks naturally with eye contact.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf7',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर पर यदि custom फ़ॉन्ट न हो, तो PDF बैकअप प्रति लेआउट को हूबहू सुरक्षित रखती है।',
        en: 'Carrying a PDF backup preserves exact presentation layout if a venue PC lacks custom fonts.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। PDF में फ़ॉन्ट और स्थान स्थायी रूप से लॉक रहते हैं।',
        en: 'True. PDF locks typography and positioning across all devices.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf8',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'PowerPoint में `Ctrl + F5` से Speaker Notes के साथ Presenter View खुलता है।',
        en: 'In PowerPoint, `Ctrl + F5` opens Presenter View with Speaker Notes.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Presenter View के लिए सही शॉर्टकट `Alt + F5` है।',
        en: 'False. The shortcut for Presenter View is `Alt + F5`.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf9',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Excel से Word रिपोर्ट में भेजी गई संख्याओं का मूल MS Access डेटाबेस योग से मिलान करना QA का हिस्सा है।',
        en: 'Reconciling report totals back against the original MS Access database is part of QA.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। क्रॉस-चेक से पता चलता है कि कोई पंक्ति छूटी या दो बार नहीं गिनी गई।',
        en: 'True. Reconciliation catches dropped rows or double-counted entries.',
      ),
    ),
    ExamQuestion(
      id: 'dca_10_tf10',
      courseId: 'dca',
      chapterId: 'dca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Word के `Heading 1` और `Heading 2` उपयोग किए बिना `Slides from Outline` सही से काम करता है।',
        en: 'PowerPoint `Slides from Outline` works best even if the Word doc uses no Heading styles.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। PowerPoint केवल `Heading` शैलियों के आधार पर ही स्लाइड और बुलेट विभाजित करता है।',
        en: 'False. Outline import relies strictly on Heading 1/Heading 2 structural styles.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Access, Excel, Word और PowerPoint की एकीकृत भूमिका संक्षेप में बताइए।',
        en: 'Summarize the integrated roles of Access, Excel, Word, and PowerPoint.',
      ),
      answer: BilingualText(
        hi: 'Access संरचित डेटा स्टोर करता है, Excel फ़ॉर्मूले व चार्ट से विश्लेषण करता है, Word औपचारिक रिपोर्ट व Mail Merge पत्र बनाता है और PowerPoint दृश्य प्रस्तुति देता है।',
        en: 'Access stores structured records, Excel analyzes data with formulas/charts, Word creates formal reports and Mail Merge letters, and PowerPoint presents summaries.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Excel ऑब्जेक्ट को Embed और Link करने में क्या अंतर है?',
        en: 'What is the difference between Embedding and Linking an Excel object?',
      ),
      answer: BilingualText(
        hi: 'Embed करने से चार्ट की स्वतंत्र प्रति Word/PPT में सेव हो जाती है (अकेले ईमेल के लिए सुरक्षित)। Link करने से मूल Excel फ़ाइल के बदलने पर रिपोर्ट/स्लाइड स्वतः अपडेट हो जाती है।',
        en: 'Embedding saves a self-contained copy inside the target file; Linking points to the source Excel file for live updates.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डेटा सफाई (Data Cleaning) के कोई तीन Excel टूल लिखिए।',
        en: 'List three Excel tools used for data cleaning.',
      ),
      answer: BilingualText(
        hi: '(1) `TRIM()` — अतिरिक्त स्पेस हटाने के लिए, (2) `PROPER()` — नामों की कैपिटलाइज़ेशन ठीक करने हेतु, (3) `Remove Duplicates` — दोहरी पंक्तियाँ हटाने हेतु।',
        en: '(1) `TRIM()` removes stray spaces, (2) `PROPER()` fixes name capitalization, (3) `Remove Duplicates` deletes repeated rows.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'एक पेशेवर फ़ाइल नाम का उदाहरण और उसकी विशेषताएँ लिखिए।',
        en: 'Give an example of a professional filename and note its components.',
      ),
      answer: BilingualText(
        hi: 'उदाहरण: `2026-12-30_DCA_SalesReport_v02.xlsx`। इसमें ISO तारीख, बिना स्पेस के Underscore, स्पष्ट विषय और वर्ज़न संख्या शामिल है।',
        en: 'Example: `2026-12-30_DCA_SalesReport_v02.xlsx`. It features an ISO date, underscores, clear subject, and version tag.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Word में `Track Changes` का उपयोग कब किया जाता है?',
        en: 'When should `Track Changes` be used in MS Word?',
      ),
      answer: BilingualText(
        hi: 'जब कोई दस्तावेज़ सहकर्मियों या मैनेजर की समीक्षा के लिए जाता है ताकि जोड़े व हटाए गए प्रत्येक शब्द की पारदर्शी निगरानी हो सके।',
        en: 'During collaborative editing or supervisor review so every insertion and deletion stays visible for approval.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Word रिपोर्ट से PowerPoint स्लाइड सीधे कैसे आयात की जा सकती है?',
        en: 'How can a Word report outline be imported directly into PowerPoint?',
      ),
      answer: BilingualText(
        hi: 'Word में `Heading 1` व `Heading 2` लागू कर सेव करें; फिर PowerPoint में `Home → New Slide → Slides from Outline` से वह `.docx` फ़ाइल चुनें।',
        en: 'Format Word titles with `Heading 1` and bullets with `Heading 2`, then click `New Slide → Slides from Outline` inside PowerPoint.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'रिपोर्टिंग QA में Print Preview जाँचना क्यों ज़रूरी है?',
        en: 'Why is checking Print Preview vital during reporting QA?',
      ),
      answer: BilingualText(
        hi: 'Print Preview (`Ctrl + P`) से पता चलता है कि कोई कॉलम कटा तो नहीं, पेज ब्रेक सही जगह है या नहीं और हर पेज पर हेडर छप रहा है या नहीं।',
        en: 'It catches clipped columns, awkward page breaks, and missing headers before paper printing or PDF export.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'PowerPoint में 6×6 नियम क्या है?',
        en: 'What is the 6×6 rule in PowerPoint?',
      ),
      answer: BilingualText(
        hi: 'एक स्लाइड पर अधिकतम 6 बुलेट पॉइंट और प्रति बिंदु लगभग 6 शब्द रखने का सुझाव ताकि स्लाइड साफ़ व पठनीय बनी रहे।',
        en: 'A design guideline suggesting ~6 concise bullets per slide with ~6 words per bullet to maintain visual clarity.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'प्रस्तुति देते समय Presenter View (`Alt + F5`) के क्या लाभ हैं?',
        en: 'What benefits does Presenter View (`Alt + F5`) provide?',
      ),
      answer: BilingualText(
        hi: 'यह केवल वक्ता के लैपटॉप पर Speaker Notes, अगली स्लाइड का प्रीव्यू और लाइव टाइमर दिखाता है जबकि दर्शकों को साफ़ फुल-स्क्रीन स्लाइड दिखती है।',
        en: 'It privately displays Speaker Notes, next-slide preview, and a timer on the laptop while audiences view clean slides.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'किसी प्रस्तुति से पहले PDF बैकअप साथ रखना क्यों समझदारी है?',
        en: 'Why is carrying a PDF backup smart before delivering a presentation?',
      ),
      answer: BilingualText(
        hi: 'यदि कार्यक्रम स्थल के कंप्यूटर में PowerPoint का पुराना संस्करण हो या कस्टम फ़ॉन्ट न मिलें, तब भी PDF हर जगह हूबहू खुलती है।',
        en: 'If the venue PC lacks matching Office versions or custom fonts, a PDF preserves exact layout reliably.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'MS Access → Excel → Word → PowerPoint एकीकृत ऑफिस पाइपलाइन की संपूर्ण प्रक्रिया चरण-दर-चरण समझाइए।',
        en: 'Explain the step-by-step workflow of the integrated Access → Excel → Word → PowerPoint office pipeline.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. चरण 1 (MS Access): प्राथमिक कुंजी और सत्यापन नियमों के साथ कच्चे डेटा को संबंधपरक टेबल में सहेजना।\n2. चरण 2 (MS Excel): Power Query से लाइव लिंक या Export करके `TRIM`/`PROPER`/`IFERROR` से सफाई, PivotTable विश्लेषण और KPI चार्ट निर्माण।\n3. चरण 3 (MS Word): `Heading 1/2` शैलियों के साथ औपचारिक रिपोर्ट बनाना, Excel चार्ट Link/Embed करना और Mail Merge द्वारा व्यक्तिगत पत्र तैयार करना।\n4. चरण 4 (MS PowerPoint): `Slides from Outline` द्वारा संरचना आयात कर 6×6 नियम, Slide Master और स्पष्ट चार्टों से प्रबंधन प्रस्तुति बनाना।\n5. चरण 5 (वितरण): QA जाँच के बाद ISO नामित PDF एक्सपोर्ट।',
        en: '1. Step 1 (Access): capture structured relational records cleanly with keys and validation rules.\n2. Step 2 (Excel): pull data via Export or live Power Query, clean using `TRIM`/`PROPER`/`IFERROR`, analyze via PivotTables, and build charts.\n3. Step 3 (Word): compose formal reports with Heading styles, Embed/Link Excel charts, and generate bulk Mail Merge letters.\n4. Step 4 (PowerPoint): import outlines (`Slides from Outline`), style via Slide Master, apply the 6×6 rule, and insert KPI visuals.\n5. Step 5 (Release): complete QA checks and export ISO-named final PDFs.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Excel और Word/PowerPoint के बीच Embed बनाम Link तथा Mail Merge एकीकरण का विस्तार से वर्णन कीजिए।',
        en: 'Discuss Embedding vs Linking charts between Excel and Word/PPT, plus integrating Excel lists with Word Mail Merge.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Embed: स्वतंत्र कॉपी लक्ष्य फ़ाइल में सेव होती है; फ़ाइल बड़ी बनती है पर बाहरी ईमेल भेजने पर कभी टूटती नहीं।\n2. Link: मूल Excel फ़ाइल का लाइव पता जुड़ता है; डेटा अपडेट होते ही Word/PPT चार्ट बदल जाता है, बशर्ते फ़ोल्डर पाथ न बदले।\n3. Mail Merge तैयारी: Excel की पहली पंक्ति साफ़ हेडर बिना मर्ज किए सेल के होनी चाहिए।\n4. मर्ज प्रक्रिया: Word → Mailings → Select Recipients → Insert Merge Field (`<<Name>>`) → Preview Results (सबसे लंबे नाम की जाँच) → Finish & Merge।\n5. लाभ: सैकड़ों व्यक्तिगत प्रमाणपत्र व नोटिस बिना त्रुटि मिनटों में तैयार।',
        en: '1. Embed: saves an independent snapshot inside Word/PPT; heavier file size but safe to email standalone.\n2. Link: connects to the external Excel workbook so updates reflect live; requires keeping folder paths intact.\n3. Mail Merge Prep: Row 1 holds plain unique column headers with zero merged cells.\n4. Execution: Mailings → Select Recipients → Insert Merge Field → Preview Results (check longest entries) → Finish & Merge.\n5. Value: generates hundreds of error-free personalized memos or certificates rapidly.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'पेशेवर फ़ाइल नेमिंग, फ़ोल्डर संरचना और वर्ज़न कंट्रोल (Track Changes सहित) के मानकों की व्याख्या कीजिए।',
        en: 'Explain standards for professional file naming, folder hierarchy, and version control including Track Changes.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. नेमिंग सूत्र: `YYYY-MM-DD_Department_Document_v01.ext` (स्पेस के बिना Underscore और अमान्य चिह्नों से परहेज़)।\n2. कालानुक्रम लाभ: ISO तारीख से सिस्टम फ़ाइलों को स्वतः सही क्रम में लगाता है।\n3. फ़ोल्डर संरचना: `01_RawData`, `02_Analysis`, `03_Reports`, `04_Slides`, `05_FinalPDF` और पुराने ड्राफ़्ट हेतु `99_Archive`।\n4. वर्ज़न नियम: छोटे सुधार `v01.1`/`v01.2`, स्वीकृत प्रमुख मील का पत्थर `v02_APPROVED`।\n5. Track Changes: समीक्षा चक्र में `Ctrl + Shift + E` द्वारा हर संशोधन ट्रैक करें और अंतिम PDF से पूर्व सभी बदलाव Accept कर लें।',
        en: '1. Naming Pattern: `YYYY-MM-DD_Dept_Doc_v01.ext` using underscores instead of spaces and avoiding illegal characters.\n2. Chronological Sorting: ISO dates organize versions cleanly automatically.\n3. Folder Layout: numbered workflow stages (`01_RawData` through `05_FinalPDF`) plus `99_Archive` for old drafts.\n4. Version Tags: minor tweaks `v01.1/v01.2`; approved milestones `v02_APPROVED`.\n5. Track Changes: log redlines (`Ctrl + Shift + E`) during review, then accept/reject all edits before finalizing.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'किसी महत्वपूर्ण रिपोर्ट या प्रस्तुति को भेजने से पहले की जाने वाली 5-बिंदु गुणवत्ता जाँच (QA Checklist) समझाइए।',
        en: 'Describe the 5-point Quality Assurance (QA) checklist to execute before releasing any report or presentation.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. वर्तनी व व्याकरण: `F7` दबाकर भाषा, नामों की वर्तनी और विराम चिह्नों की जाँच।\n2. सूत्र व आँकड़ा ऑडिट: Excel में कोई `#N/A`, `#DIV/0!`, `#REF!` या `###` न दिखे; योग और रिकॉर्ड संख्या Access/कच्चे डेटा से मिलें।\n3. प्रिंट व लेआउट जाँच: `Ctrl + P` Print Preview में Orientation, Narrow Margins, Scale to Fit और `Print Titles` जाँचना।\n4. संदर्भ व तिथि: हेडर/फ़ुटर में सही रिपोर्टिंग अवधि, पेज नंबर और कार्यशील हाइपरलिंक सत्यापित करना।\n5. अंतिम PDF निरीक्षण: एक्सपोर्ट की गई PDF को स्वयं खोलकर पहला, मध्य और अंतिम पृष्ठ देखकर सही फाइल नाम सहित भेजना।',
        en: '1. Spelling & Language: run `F7` and proofread proper nouns and punctuation.\n2. Formula & Data Reconciliation: confirm zero `#N/A`, `#DIV/0!`, `#REF!`, or `###` displays and reconcile totals back to raw sources.\n3. Print Preview: verify Landscape/Margins, Scale to Fit, page breaks, and `Print Titles`.\n4. Metadata & Links: check headers, footers, page numbers, reporting dates, and hyperlinks.\n5. Final PDF Spot-Check: open the exported PDF to inspect start, middle, and end pages before sending.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'एक प्रभावशाली PowerPoint प्रस्तुति बनाने (डिज़ाइन व चार्ट) और आत्मविश्वास के साथ वितरित करने के सिद्धांत लिखिए।',
        en: 'Outline core principles for designing impactful PowerPoint decks and delivering them confidently.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. स्लाइड डिज़ाइन व 6×6 नियम: अधिकतम 6 छोटे बुलेट, न्यूनतम 18–22 pt बॉडी टेक्स्ट, 28–36 pt शीर्षक और सीमित रंग पैलेट।\n2. एकरूपता: `Slide Master` से लोगो, फ़ॉन्ट व फ़ुटर नियंत्रित करना और भारी एनीमेशन से बचना।\n3. सही चार्ट चयन: रुझान हेतु Line, तुलना हेतु Bar/Column, हिस्सेदारी हेतु Pie/Donut (≤5 भाग), 3D चार्ट से परहेज़।\n4. Presenter View (`Alt + F5`): Speaker Notes, टाइमर व अगली स्लाइड का उपयोग, `B`/`W` कुंजी से ध्यान केंद्रन।\n5. मंच तैयारी: दर्शकों से आँख मिलाना, अंत में 5 मिनट Q&A, और सुरक्षा हेतु Embed Fonts + USB PDF बैकअप।',
        en: '1. Slide Clarity: follow 6×6 limits, keep body fonts ≥18–22 pt, titles 28–36 pt, and stick to a restrained color palette.\n2. Consistency: enforce typography, logos, and footers through Slide Master with subtle Fade/Appear motion.\n3. Visuals: match chart type to data (Line/Bar/2D Pie ≤5 slices) with crisp units and labels.\n4. Presenter Tools: rely on Presenter View (`Alt + F5`), Speaker Notes, timer, and `B`/`W` blanking keys.\n5. Delivery & Backup: maintain eye contact, avoid reading verbatim, reserve Q&A time, and carry USB PDF backups.',
      ),
      marks: 5,
    ),
  ],
);
