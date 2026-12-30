import '../../../models/course_models.dart';

const Chapter dcaCh12 = Chapter(
  id: 'dca_12',
  courseId: 'dca',
  number: 12,
  title: BilingualText(
    hi: 'DCA अंतिम परीक्षा मार्गदर्शिका',
    en: 'DCA Final Examination Guide',
  ),
  summary: BilingualText(
    hi: 'थ्योरी और प्रैक्टिकल परीक्षा का ब्लूप्रिंट, समय प्रबंधन, मूल्यांकन रूब्रिक, परीक्षा दिवस की जाँच सूची, पूर्ण मॉक तत्परता और DCA के बाद करियर मार्ग।',
    en: 'Theory and practical exam blueprint, time management plan, grading rubric, exam-day checklist, mock readiness guide, and career pathways after DCA.',
  ),
  introduction: BilingualText(
    hi: 'सफल परीक्षा प्रदर्शन केवल कठिन अध्ययन से ही नहीं, बल्कि स्मार्ट रणनीति, समय प्रबंधन और मूल्यांकन के मानदंडों की स्पष्ट समझ से आता है। यह अंतिम अध्याय आपके DCA डिप्लोमा की लिखित (Theory) और प्रायोगिक (Practical + Viva) परीक्षा के संपूर्ण ब्लूप्रिंट, अंक वितरण और ग्रेडिंग रूब्रिक को विस्तार से समझाता है। इसके साथ ही आप 3 घंटे की परीक्षा के लिए मिनट-दर-मिनट समय योजना, अंतिम मॉक टेस्ट तत्परता रणनीति और परीक्षा दिवस की जाँच सूची सीखेंगे। अंत में, हम यह भी जानेंगे कि DCA पूरा करने के बाद आप किन सरकारी व निजी नौकरियों, फ्रीलांसिंग अवसरों और ADCA/PGDCA जैसे उच्च पाठ्यक्रमों में आगे बढ़ सकते हैं।',
    en: 'Outstanding examination scores combine solid subject mastery with smart strategy, disciplined pacing, and a clear understanding of how examiners award marks. This final guide presents the complete blueprint for both the DCA theory paper and the practical lab/viva exam, including typical weightings and grading rubrics. You will learn a minute-by-minute time management plan for a 3-hour paper, structured mock-test readiness techniques, and a practical exam-day checklist. Finally, the chapter maps out career opportunities, government exam eligibility, freelancing options, and higher-study pathways after earning your DCA diploma.',
    simpleHi: 'बढ़िया नंबर लाना सिर्फ़ रात-दिन पढ़ने का खेल नहीं है—इसमें स्मार्ट प्लानिंग, समय का सही बँटवारा और यह समझ भी ज़रूरी है कि परीक्षक अंक कहाँ देते और कहाँ काटते हैं। इस आखिरी अध्याय में हम पूरा रोडमैप खोलकर देखेंगे: लिखित पेपर व प्रैक्टिकल का पैटर्न, 3 घंटे के पेपर की मिनट-दर-मिनट योजना, आखिरी 7 दिनों की तैयारी, परीक्षा वाले दिन की चेकलिस्ट और सबसे बढ़िया बात—DCA पूरा करने के बाद नौकरी, सरकारी परीक्षाओं, फ्रीलांसिंग और ADCA/PGDCA जैसे आगे के करियर रास्ते!',
    simpleEn: 'Top exam scores take two things: knowing your syllabus well and playing the exam smartly. In this final guide, we walk through the entire blueprint—how theory and practical/viva marks break down, a realistic minute-by-minute plan for a 3-hour paper, a stress-free 7-day sprint, and your exam-day checklist. Then we zoom out to what really matters next: real job roles, government exam eligibility, freelancing ideas, and smart next steps like ADCA or PGDCA after earning your DCA.',
  ),
  durationMinutes: 90,
  notes: [
    NoteSection(
      id: 'dca_12_n1',
      tag: BilingualText(hi: 'ब्लूप्रिंट', en: 'Exam Blueprint'),
      heading: BilingualText(
        hi: '1. DCA अंतिम परीक्षा का समग्र ब्लूप्रिंट',
        en: '1. Overall DCA Final Examination Blueprint',
      ),
      content: BilingualText(
        hi: 'अधिकांश भारतीय कंप्यूटर प्रशिक्षण संस्थानों और विश्वविद्यालयों में DCA अंतिम मूल्यांकन दो मुख्य भागों में बँटा होता है: लिखित सिद्धांत परीक्षा (Theory Exam) और प्रायोगिक परीक्षा व वाइवा (Practical + Viva Exam)। सामान्य मानक 100 या 200 अंकों का होता है—उदाहरण के लिए 60% भारांक लिखित सिद्धांत प्रश्नपत्र (वस्तुनिष्ठ MCQ, रिक्त स्थान, सही/गलत, लघु व दीर्घ उत्तरीय) और 40% भारांक प्रैक्टिकल लैब कार्य, प्रैक्टिकल रिकॉर्ड फ़ाइल तथा मौखिक वाइवा पर निर्धारित होता है। प्रत्येक भाग में न्यूनतम उत्तीर्ण अंक लाना अनिवार्य होता है।',
        en: 'Across most Indian computer institutes and universities, the final DCA assessment splits into two complementary components: a written Theory examination and a hands-on Practical Lab + Viva examination. A common benchmark allocates roughly 60% weightage to Theory (MCQs, Fill-in-the-Blanks, True/False, Short Answers, and Long Essays) and 40% weightage to Practical execution, signed lab record files, and the oral viva. Students must typically clear minimum passing thresholds in both components independently.',
        simpleHi: 'इसे दो-पार्ट के मैच की तरह समझिए: पहला है लिखित **Theory Exam** (अक्सर लगभग 60% अंक—MCQ, खाली स्थान, सही/गलत, लघु व दीर्घ प्रश्न) और दूसरा है कंप्यूटर पर लाइव **Practical + Viva** (अक्सर लगभग 40% अंक—लैब काम, रिकॉर्ड फ़ाइल और मौखिक सवाल)। एक जरूरी बात याद रखिए—दोनों हिस्सों में अलग-अलग पास होना पड़ता है! इसलिए सिर्फ़ कॉपी में रट्टा मारने से नहीं चलेगा, माउस-कीबोर्ड पर हाथ भी उतना ही साफ़ रखना होगा।',
        simpleEn: 'Think of your final DCA result as a two-half match: **Theory** (typically ~60% weight—MCQs, blanks, True/False, short and long answers) and **Practical + Viva** (typically ~40% weight—live PC tasks, your signed record file, and oral Q&A). Remember you usually have to pass *both* halves separately, so do not fall into the trap of memorizing definitions while skipping keyboard practice.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'थ्योरी खंड: फंडामेंटल्स, नंबर सिस्टम, OS/CLI, MS Office, नेटवर्किंग, सुरक्षा और ऑटोमेशन।',
          en: 'Theory covers fundamentals, number systems, OS/CLI, MS Office, networking, security, and automation.',
        ),
        BilingualText(
          hi: 'प्रैक्टिकल खंड: दिए गए समय में लाइव Word/Excel/PPT/Access/CMD कार्य पूरा कर सेव करना।',
          en: 'Practical evaluates live hands-on execution in Word, Excel, PPT, Access, and CMD.',
        ),
        BilingualText(
          hi: 'आंतरिक मूल्यांकन/उपस्थिति: कई संस्थान 75%+ उपस्थिति और नियमित लैब कार्य को भी जोड़ते हैं।',
          en: 'Many institutes also count attendance (75%+) and continuous lab assessments.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n2',
      tag: BilingualText(hi: 'प्रश्नपत्र पैटर्न', en: 'Theory Structure'),
      heading: BilingualText(
        hi: '2. लिखित प्रश्नपत्र (Theory Paper) का संरचनात्मक प्रारूप',
        en: '2. Structural Breakdown of the Written Theory Paper',
      ),
      content: BilingualText(
        hi: 'एक आदर्श 100 अंकों के मॉक थ्योरी पेपर को चार अनुभागों में बाँटा जा सकता है: खंड A में 20 वस्तुनिष्ठ बहुविकल्पीय प्रश्न (20 अंक), खंड B में 10 रिक्त स्थान व 10 सही/गलत प्रश्न (20 अंक), खंड C में 10 लघु उत्तरीय प्रश्न (20–30 अंक) और खंड D में 4 से 5 दीर्घ उत्तरीय वर्णनात्मक प्रश्न (30–40 अंक)। वस्तुनिष्ठ प्रश्नों में पूरे 100% अंक पाए जा सकते हैं बशर्ते आप प्रश्न के \'नहीं\' (NOT), \'अलावा\' (EXCEPT) और इकाइयों (Bit बनाम Byte) को ध्यान से पढ़ें।',
        en: 'A balanced 100-mark DCA theory paper generally follows four sections: Section A with 20 MCQs (20 marks), Section B with 10 Fill-in-the-Blanks and 10 True/False items (20 marks), Section C with Short Answer questions (20–30 marks), and Section D with 4–5 detailed Long Answer questions (30–40 marks). Objective sections yield full marks quickly when you read qualifiers like "NOT", "EXCEPT", and unit distinctions (Bit vs Byte) carefully.',
        simpleHi: 'एक मानक 100 अंकों का थ्योरी पेपर चार हिस्सों में आता है—पहले 20 MCQ, फिर 20 खाली स्थान व सही/गलत (यहीं से सीधे 40 पक्के अंक!), फिर लघु उत्तरीय और आखिर में बड़े दीर्घ उत्तरीय सवाल। वस्तुनिष्ठ खंड में पूरे अंक पाने का बस एक ही मंत्र है: प्रश्न को धीरे से पूरा पढ़ो और **"नहीं" (NOT)** या **"अलावा" (EXCEPT)** जैसे छोटे शब्दों पर पेन से गोला लगा लो—ज़्यादातर गलतियाँ जल्दबाज़ी में इन्हीं को मिस करने से होती हैं! और हाँ, नेगेटिव मार्किंग न हो तो एक भी सवाल खाली मत छोड़िए।',
        simpleEn: 'A classic 100-mark DCA paper hands you four clear sections—and those first 40 objective marks (MCQs, blanks, True/False) are pure gold if you stay alert. Slow down just enough to circle sneaky words like **"NOT"**, **"EXCEPT"**, and `Bit` vs `Byte` so rushing never steals easy points. Then score strong marks on Short and Long answers using clean headings and quick box diagrams—and when there is no negative marking, never leave a single question blank.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'नकारात्मक अंकन (Negative Marking) सामान्यतः DCA बोर्ड परीक्षाओं में नहीं होती—कोई प्रश्न खाली न छोड़ें।',
          en: 'Check instructions for negative marking; when none applies, attempt every question.',
        ),
        BilingualText(
          hi: 'दीर्घ उत्तरीय प्रश्न में शीर्षक, बुलेट पॉइंट, उदाहरण और एक साफ़ बॉक्स आरेख अतिरिक्त प्रभाव डालते हैं।',
          en: 'Structured headings, bullet lists, examples, and a clean diagram earn top essay marks.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n3',
      tag: BilingualText(hi: 'प्रैक्टिकल प्रारूप', en: 'Practical Blueprint'),
      heading: BilingualText(
        hi: '3. प्रायोगिक परीक्षा (Practical Lab) के प्रमुख कार्य क्षेत्र',
        en: '3. Typical Practical Lab Exam Task Areas',
      ),
      content: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में प्रायः 2 या 3 मुख्य कार्य दिए जाते हैं। MS Word से औपचारिक पत्र, तालिका, हेडर-फ़ुटर या Mail Merge तैयार करने को कहा जा सकता है। MS Excel से मार्कशीट/वेतन शीट (`SUM`, `AVERAGE`, `IF`, `VLOOKUP`, चार्ट और प्रिंट सेटिंग) सबसे लोकप्रिय प्रश्न है। MS PowerPoint में 5-स्लाइड प्रस्तुति, MS Access में टेबल/रिलेशनशिप/फ़ॉर्म/रिपोर्ट या CMD से बेसिक नेटवर्क जांच (`ipconfig`, `ping`) दी जाती है।',
        en: 'Practical lab assessments typically assign two or three timed hands-on tasks. MS Word tasks test formal formatting, tables, headers/footers, or Mail Merge. MS Excel is the top favorite—expect marksheets or payroll sheets requiring `SUM`, `AVERAGE`, `IF`, `VLOOKUP`, charts, and Print Preview fit. Additional stations may assign a 5-slide PowerPoint deck, an MS Access table/query/report, or basic CMD diagnostics (`ipconfig`, `ping`).',
        simpleHi: 'लैब वाले दिन आमतौर पर 2 या 3 लाइव टास्क मिलते हैं—और सबसे ज़्यादा बार **MS Excel** में मार्कशीट या सैलरी शीट बनाने को आती है (`SUM`, `AVERAGE`, `IF`, `VLOOKUP` और एक चार्ट + Print Preview)! इसके साथ Word में कोई लेटर/टेबल या Mail Merge, PowerPoint में 5 साफ़ स्लाइड, Access में छोटी टेबल-रिपोर्ट या CMD में `ipconfig`/`ping` आ सकता है। लैब की सबसे बड़ी आदत: हर 5 मिनट पर **`Ctrl + S`** दबाते रहिए और फ़ाइल ठीक अपने Roll Number फ़ोल्डर में सेव कीजिए!',
        simpleEn: 'Expect two or three timed live tasks on practical day—and bet on **MS Excel** leading the pack (usually a marksheet or payroll sheet with `SUM`, `AVERAGE`, `IF`, `VLOOKUP`, a chart, and clean Print Preview). Word letters or Mail Merge, a tight 5-slide PowerPoint deck, a simple Access table/report, or quick CMD checks (`ipconfig`, `ping`) round out the usual lineup. Build one lifesaving lab reflex: hit **`Ctrl + S`** every five minutes and save strictly inside your Roll Number folder.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'हर 5 मिनट बाद `Ctrl + S` दबाने की आदत डालें ताकि बिजली कटने पर मेहनत न जाए।',
          en: 'Press `Ctrl + S` every five minutes to protect against accidental crashes or power cuts.',
        ),
        BilingualText(
          hi: 'फ़ाइल को हमेशा परीक्षक द्वारा बताए गए रोल नंबर फ़ोल्डर में सही नाम से सेव करें।',
          en: 'Save every deliverable strictly inside your assigned Roll Number folder.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n4',
      tag: BilingualText(hi: 'समय प्रबंधन', en: 'Time Management'),
      heading: BilingualText(
        hi: '4. 3 घंटे (180 मिनट) के प्रश्नपत्र हेतु समय प्रबंधन योजना',
        en: '4. Minute-by-Minute Time Management Plan (180 Minutes)',
      ),
      content: BilingualText(
        hi: 'कई छात्र ज्ञान होने के बावजूद आखिरी के 15 अंकों का दीर्घ उत्तरीय प्रश्न समय समाप्त होने से छोड़ आते हैं। 180 मिनट के पेपर को सख्त समय खंडों में बाँटें: पहले 10 मिनट प्रश्नपत्र ध्यान से पढ़ने व आसान प्रश्न चुनने में लगाएँ। अगले 30 मिनट में सभी MCQ, Fill-in-the-Blanks और True/False निपटाएँ। अगले 45 मिनट लघु उत्तरीय प्रश्नों को दें। अगले 75 मिनट दीर्घ उत्तरीय प्रश्नों (15 मिनट प्रति प्रश्न) पर लगाएँ। अंतिम 20 मिनट अनिवार्य रूप से पुनरीक्षण, रोल नंबर, छूटे हुए भाग और अंडरलाइनिंग के लिए रखें।',
        en: 'Too many students lose 15+ easy marks simply because they run out of time on the last long question. Split a 180-minute paper strictly: dedicate minutes 0–10 to reading the paper and circling comfortable choices; minutes 10–40 to objective MCQs, blanks, and True/False; minutes 40–85 to concise Short Answers; minutes 85–160 to detailed Long Answers (~15 min each); and guard the final 20 minutes (160–180) strictly for proofreading, question numbering, and neat underlining.',
        simpleHi: 'हर साल कितने ही काबिल छात्र आखिरी का 15 नंबर का आसान सवाल इसलिए छोड़ आते हैं क्योंकि घंटी बज जाती है! 3 घंटे (180 मिनट) का सीधा टाइम-टेबल बनाइए: पहले **10 मिनट** शांत मन से पूरा पेपर पढ़ने के लिए, अगले **30 मिनट** सारे MCQ व खाली स्थान निपटाने के लिए, अगले **45 मिनट** लघु सवालों को, अगले **75 मिनट** दीर्घ सवालों को (हर बड़े सवाल को लगभग 15 मिनट), और आखिर के **20 मिनट** बिल्कुल रिजर्व रखिए—ताकि रोल नंबर, छूटे नंबर, अंडरलाइनिंग और प्रूफ़रीडिंग आराम से हो सके!',
        simpleEn: 'Nothing stings more than knowing the final 15-mark answer cold and running out of time right before writing it. Pace your 180 minutes like a pro: **0–10 min** read the whole paper and circle your best choices; **10–40 min** sweep through MCQs, blanks, and True/False; **40–85 min** write crisp Short Answers (4–5 focused lines for 2-mark items); **85–160 min** tackle Long Answers (~15 min each); and fiercely guard the final **20 min** to check question numbers, roll number, and underline key terms.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'किसी एक कठिन प्रश्न पर 5 मिनट से अधिक अटकने के बजाय आगे बढ़ें और अंत में लौटें।',
          en: 'Never stall longer than 5 minutes on one tricky item—flag it and revisit later.',
        ),
        BilingualText(
          hi: 'लघु उत्तरीय (2 अंक) के लिए 4–5 स्पष्ट पंक्तियाँ पर्याप्त हैं; पूरा पन्ना न भरें।',
          en: 'Keep 2-mark answers focused to 4–5 crisp lines instead of writing unnecessary pages.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n5',
      tag: BilingualText(hi: 'मूल्यांकन', en: 'Grading Rubric'),
      heading: BilingualText(
        hi: '5. मूल्यांकन रूब्रिक और ग्रेडिंग प्रणाली',
        en: '5. Examination Grading Rubric and Division Scale',
      ),
      content: BilingualText(
        hi: 'परीक्षक उत्तरपुस्तिका और प्रैक्टिकल कार्य को स्पष्ट मानदंडों पर परखते हैं। थ्योरी में तकनीकी सटीकता, स्पष्ट संरचना (शीर्षक व बिंदु), सही उदाहरण और स्वच्छ लिखावट से अंक बढ़ते हैं। प्रैक्टिकल में केवल अंतिम परिणाम ही नहीं, बल्कि फ़ॉर्मूला सही होना (हाथ से जोड़कर न लिखना), सही फ़ाइल नेमिंग और प्रिंट लेआउट देखा जाता है। अधिकांश संस्थानों में 75%+ पर Distinction (Grade A+/O), 60–74% पर First Division (Grade A), 50–59% पर Second Division (Grade B) और 40–49% पर Pass/Grade C मिलता है।',
        en: 'Examiners score both theory scripts and practical tasks using structured rubrics. Theory grades reward technical accuracy, clean headings/bullets, relevant examples, and legible handwriting. Practical grading checks live formulas (hardcoding calculated results earns zero formula credit), proper file naming, formatting neatness, and Print Preview alignment. Standard Indian grading bands typically map 75%+ to Distinction/Grade A+, 60–74% to First Division/Grade A, 50–59% to Second Division/Grade B, and 40–49% to Pass/Grade C.',
        simpleHi: 'कॉपी और लैब में अंक किस्मत से नहीं, साफ़ पैमाने (Rubric) से मिलते हैं! थ्योरी में परीक्षक साफ़ हेडिंग, बुलेट और सटीक उदाहरण देखते हैं। और प्रैक्टिकल में एक बड़ी सावधानी रखिए—**Excel में कभी कैलकुलेटर से जोड़कर उत्तर हाथ से टाइप (Hardcode) मत कर देना!** परीक्षक सेल पर क्लिक करके ऊपर Formula Bar देखते हैं—अगर फ़ॉर्मूला नहीं है तो सीधे ज़ीरो! ज़्यादातर जगह 75%+ पर **Distinction (A+)**, 60–74% पर **First Division (A)**, 50–59% पर **Second (B)** और 40–49% पर **Pass (C)** मिलता है।',
        simpleEn: 'Marks aren\'t random—examiners follow clear grading rubrics. In theory, clean headings, accurate facts, and neat margins win extra points quickly. In practical labs, remember one golden rule: **never hardcode calculated totals in Excel by hand!** Examiners literally click your total cell and glance at the Formula Bar—no live formula means zero credit. Across most institutes, 75%+ hits **Distinction (A+)**, 60–74% earns **First Division (A)**, 50–59% is **Second (B)**, and 40–49% is **Pass (C)**.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Excel प्रैक्टिकल में उत्तर को हाथ से टाइप न करें—परीक्षक सेल पर क्लिक करके फ़ॉर्मूला बार जाँचते हैं!',
          en: 'Never hardcode totals in Excel—examiners click cells to verify live formulas!',
        ),
        BilingualText(
          hi: 'प्रत्येक प्रश्न का संख्या-क्रमांक (जैसे Q3(b)) बाएँ हाशिये में स्पष्ट लिखें।',
          en: 'Label every answer number clearly in the margin to prevent skipped grading.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n6',
      tag: BilingualText(hi: 'उत्तर लेखन', en: 'Answer Writing'),
      heading: BilingualText(
        hi: '6. उच्च अंक दिलाने वाली उत्तर-लेखन कला',
        en: '6. High-Scoring Answer Presentation Techniques',
      ),
      content: BilingualText(
        hi: 'दो विद्यार्थी समान ज्ञान रखते हैं, फिर भी एक को 85 और दूसरे को 65 अंक मिलते हैं—अंतर अक्सर प्रस्तुति का होता है। लंबे पैराग्राफ़ के बजाय हर दीर्घ उत्तर को 3 भागों में लिखें: (1) संक्षिप्त परिचय/परिभाषा, (2) मुख्य शीर्षकों व बुलेट पॉइंट्स में व्याख्या, और (3) 1 तुलना तालिका या सादा ASCII/बॉक्स आरेख तथा निष्कर्ष। महत्वपूर्ण तकनीकी शब्दों (जैसे `Primary Key`, `DNS`, `HTTPS`, `3-2-1 Rule`) को रेखांकित करें।',
        en: 'Two students with identical knowledge often earn dramatically different scores because of presentation. Replace dense walls of prose with a crisp three-part layout for long answers: (1) a concise definition/intro, (2) numbered headings with scannable bullets, and (3) a simple labeled diagram or comparison table plus a one-line conclusion. Underline key technical terms like `Primary Key`, `DNS`, `HTTPS`, and `3-2-1 Rule` so graders spot essential concepts immediately.',
        simpleHi: 'आपने भी देखा होगा—दो दोस्तों को बराबर आता है, पर एक को 85 मिलते हैं और दूसरे को 65! फर्क अक्सर **दिखावट** का होता है। परीक्षक के पास सैकड़ों कॉपियाँ होती हैं, उन्हें मोटा पैराग्राफ़ पढ़ने का वक्त नहीं मिलता। इसलिए हर लंबे जवाब को 3 प्यारे टुकड़ों में सजाओ: (1) ऊपर 2 लाइन की सीधी परिभाषा, (2) बीच में हेडिंग और बुलेट पॉइंट्स, और (3) एक छोटा सा बॉक्स डायग्राम या तुलना तालिका + 1 लाइन का निष्कर्ष! मुख्य अंग्रेज़ी शब्द (`Primary Key`, `DNS`, `HTTPS`) अंडरलाइन कर दो—कॉपी खुद बोलेगी!',
        simpleEn: 'Ever wonder how two friends with the exact same knowledge walk away with 85 vs 65? Presentation! Examiners read hundreds of scripts and love answers that are effortless to scan. Ditch giant walls of text for a winning 3-part formula: (1) a tight 2-line definition, (2) numbered headings with punchy bullets, and (3) a simple labeled box diagram or comparison table plus a one-line takeaway. Leave breathing room between answers and underline key tech terms like `Primary Key`, `DNS`, and `3-2-1 Rule`.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'दो उत्तरों के बीच 2–3 खाली पंक्तियाँ और साफ़ सीधी विभाजक रेखा छोड़ें।',
          en: 'Leave 2–3 blank lines between consecutive answers for visual breathing room.',
        ),
        BilingualText(
          hi: 'हिंदी माध्यम के विद्यार्थी भी तकनीकी शब्दों (जैसे `RAM`, `Router`, `VLOOKUP`) को अंग्रेज़ी में स्पष्ट लिख सकते हैं।',
          en: 'Hindi-medium candidates should freely write standard terms like `RAM`, `Router`, and `VLOOKUP` cleanly.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n7',
      tag: BilingualText(hi: 'मॉक अभ्यास', en: 'Mock Readiness'),
      heading: BilingualText(
        hi: '7. पूर्ण मॉक टेस्ट और अंतिम 7-दिवसीय पुनरावृत्ति योजना',
        en: '7. Full Mock Readiness and 7-Day Final Sprint Plan',
      ),
      content: BilingualText(
        hi: 'परीक्षा से एक सप्ताह पहले नई किताबें शुरू करने के बजाय लक्षित दोहराव व मॉक टेस्ट सबसे प्रभावी होते हैं। दिन 1–2 में अध्याय 1–4 (फंडामेंटल्स, नंबर सिस्टम, CLI, Word), दिन 3–4 में अध्याय 5–8 (Excel, PowerPoint, Access, नेटवर्किंग व सुरक्षा) और दिन 5 में अध्याय 9–11 (ऑटोमेशन, लैब्स व वाइवा) दोहराएँ। दिन 6 को ठीक परीक्षा जैसे माहौल में 3 घंटे का एक पूर्ण मॉक पेपर हल करके स्व-मूल्यांकन करें और दिन 7 को हल्के पुनरावृत्ति व पर्याप्त नींद को समर्पित करें।',
        en: 'During the final week before exams, targeted recall and timed mock tests outperform passive re-reading. Spend Days 1–2 revising Chapters 1–4 (Fundamentals, Number Systems, CLI, Word), Days 3–4 on Chapters 5–8 (Excel, PPT, Access, Networking, Security), and Day 5 on Chapters 9–11 (Automation, Integrated Labs, Viva). On Day 6, sit for one full 3-hour timed mock paper without notes and grade your weak spots. Keep Day 7 light—skim key tables, pack documents, and sleep well.',
        simpleHi: 'परीक्षा से आखिरी 7 दिन पहले कोई नई मोटी किताब खोलना बिल्कुल बेकार है—यह समय स्मार्ट रिवीज़न का है! दिन 1–2 में अध्याय 1–4 दोहराइए, दिन 3–4 में अध्याय 5–8 (Excel, Access, नेटवर्किंग, सुरक्षा), और दिन 5 में अध्याय 9–11 (ऑटोमेशन, लैब्स, वाइवा)। दिन 6 को असली परीक्षा जैसा माहौल बनाकर बिना किताब खोले एक 3 घंटे का पूरा मॉक पेपर दीजिए और जो गलतियाँ हों उन्हें एक "Error Log" पन्ने पर लिख लीजिए। दिन 7 एकदम हल्का रखिए—बैग पैक कीजिए और 7–8 घंटे चैन की नींद लीजिए!',
        simpleEn: 'The final week before exams is no time to buy new reference books—it is time for sharp recall and pacing. Split your 7-day sprint cleanly: Days 1–2 review Chapters 1–4, Days 3–4 hit Chapters 5–8, and Day 5 covers Chapters 9–11. On Day 6, sit through one full 3-hour closed-book mock test and jot every slip into a quick Error Log. Keep Day 7 calm and light: skim tables, pack your bag, and grab a solid 7–8 hours of sleep so your brain fires at full speed.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'गलतियों की एक "Error Log" कॉपी बनाएँ ताकि मॉक में की गई भूल अंतिम परीक्षा में न दोहराई जाए।',
          en: 'Maintain a short Error Log listing missed facts so mistakes never repeat on exam day.',
        ),
        BilingualText(
          hi: 'परीक्षा से एक रात पहले 7–8 घंटे की नींद याददाश्त व एकाग्रता के लिए अत्यंत ज़रूरी है।',
          en: '7–8 hours of sleep the night before sharpens recall far more than late-night cramming.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n8',
      tag: BilingualText(hi: 'सामान्य गलतियाँ', en: 'Common Mistakes'),
      heading: BilingualText(
        hi: '8. परीक्षा हॉल में बचने योग्य 7 सामान्य गलतियाँ',
        en: '8. Seven Common Exam Mistakes to Avoid',
      ),
      content: BilingualText(
        hi: 'DCA परीक्षार्थियों के अंक सबसे ज़्यादा छोटी-छोटी लापरवाहियों से कटते हैं: (1) प्रश्न के \'कौन-सा नहीं है\' (NOT) शब्द को अनदेखा करना, (2) Excel प्रैक्टिकल में बिना `=` चिह्न के फ़ॉर्मूला लिखना, (3) फ़ाइल सेव किए बिना कंप्यूटर बंद कर देना, (4) उत्तरपुस्तिका पर रोल नंबर या सेट कोड गलत भरना, (5) `Bit` और `Byte` को आपस में मिला देना, (6) `IPv4` (32-बिट) और `IPv6` (128-बिट) उल्टा लिखना और (7) प्रैक्टिकल के अंत में प्रिंट प्रिव्यू जाँचना भूल जाना।',
        en: 'Students lose avoidable marks through predictable slips: (1) missing qualifiers like "NOT" or "FALSE" in MCQs, (2) typing Excel formulas without the leading `=` sign, (3) forgetting to save files before shutting down lab PCs, (4) miswriting Roll Number or paper set code on the OMR/sheet, (5) confusing `Bit` and `Byte`, (6) swapping `IPv4` (32-bit) and `IPv6` (128-bit), and (7) failing to verify Print Preview before finalizing practical outputs.',
        simpleHi: 'दुख तब सबसे ज़्यादा होता है जब आते हुए सवाल बेवकूफी भरी गलतियों में कट जाएँ! इन 7 आम जालों से खास बचकर रहिए: प्रश्न में **"NOT"** मिस करना, Excel में **`=`** लगाए बिना फ़ॉर्मूला टाइप कर देना, प्रैक्टिकल के बाद फ़ाइल सेव करना भूलना, OMR/कॉपी पर रोल नंबर गलत भरना, `Bit`–`Byte` मिलाना, `IPv4` (32-बिट) और `IPv6` (128-बिट) उल्टा लिखना, और अंत में Print Preview न देखना। लैब से बाहर निकलने से पहले एक बार अपनी सेव की हुई फ़ाइल बंद करके दोबारा खोलकर जरूर देख लीजिए!',
        simpleEn: 'It hurts most to lose points on questions you actually knew. Dodging seven classic slips saves tons of marks: missing **"NOT"** in MCQs, typing Excel formulas without **`=`**, shutting down the lab PC before saving, fumbling your Roll Number/set code, swapping `Bit` and `Byte`, mixing up `IPv4` (32-bit) and `IPv6` (128-bit), and skipping Print Preview. Before leaving your lab seat, close and reopen your saved file once to verify everything is intact!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'प्रश्नों में "All of the above" और "None of the above" विकल्पों को सभी अन्य विकल्प जाँचे बिना न चुनें।',
          en: 'Test every single option individually before selecting "All of the above" or "None of the above".',
        ),
        BilingualText(
          hi: 'अंतिम समय में प्रैक्टिकल कंप्यूटर छोड़ने से पहले फ़ाइल को बंद करके दोबारा खोलकर जाँच लें।',
          en: 'Reopen your saved practical file once at the end to verify zero corruption or missing data.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n9',
      tag: BilingualText(hi: 'जाँच सूची', en: 'Exam Day Checklist'),
      heading: BilingualText(
        hi: '9. परीक्षा दिवस की अनिवार्य जाँच सूची (Exam-Day Checklist)',
        en: '9. Essential Exam-Day Checklist',
      ),
      content: BilingualText(
        hi: 'परीक्षा केंद्र पर तनाव से बचने के लिए सभी वस्तुएँ एक रात पहले बैग में व्यवस्थित रख लें। प्रवेश पत्र (Admit Card), वैध फोटो पहचान पत्र (Aadhaar/PAN/College ID), दो नीले/काले बॉलपेन, पेंसिल-स्केल (आरेख व तालिका के लिए), साफ़-सुथरी हस्ताक्षरित प्रैक्टिकल फ़ाइल (लैब के दिन), एनालॉग घड़ी और पानी की पारदर्शी बोतल साथ रखें। केंद्र पर कम से कम 30 मिनट पहले पहुँचें।',
        en: 'Pack everything the night before to walk into the exam hall calm and organized. Bring your printed Admit Card, valid photo ID (Aadhaar/College ID), two reliable blue/black ballpoint pens, a pencil and ruler for crisp diagrams and tables, your signed Practical Record File (for lab/viva days), a wristwatch (non-smart), and a clear water bottle. Arrive at the exam center at least 30 minutes early.',
        simpleHi: 'सुबह की हड़बड़ी पूरा दिमाग़ खराब कर देती है! इसलिए एक रात पहले ही बैग तैयार रख लीजिए: एडमिट कार्ड, असली फोटो आईडी (आधार/कॉलेज आईडी), दो अच्छे नीले/काले बॉलपेन, आरेख के लिए पेंसिल-स्केल, हस्ताक्षरित प्रैक्टिकल फ़ाइल (लैब वाले दिन), साधारण घड़ी और पारदर्शी पानी की बोतल। मोबाइल या स्मार्टवॉच घर या बैग में बाहर छोड़ें और केंद्र पर कम से कम 30 मिनट पहले आराम से पहुँच जाइए।',
        simpleEn: 'Morning panic kills focus before you even open the paper—pack everything the night before! Check off your printed Admit Card, original photo ID, two smooth blue/black pens, pencil and ruler for crisp diagrams, signed Practical Record File on lab/viva days, a plain wristwatch (leave smartwatches outside), and a clear water bottle. Aim to walk onto campus at least 30 minutes early so you settle in relaxed.',
      ),
      steps: [
        BilingualText(
          hi: 'एडमिट कार्ड व वैध फोटो आईडी कार्ड (मूल प्रति) सत्यापित कर बैग में रखें।',
          en: 'Confirm original Admit Card and valid Photo ID are packed inside your folder.',
        ),
        BilingualText(
          hi: 'प्रैक्टिकल दिवस पर हस्ताक्षरित रिकॉर्ड बुक और बैकअप (यदि अनुमत हो) तैयार रखें।',
          en: 'Bring your signed, indexed Practical Record File on lab and viva days.',
        ),
        BilingualText(
          hi: 'परीक्षा केंद्र में मोबाइल फोन या स्मार्टवॉच जैसी वर्जित इलेक्ट्रॉनिक वस्तुएँ अंदर न ले जाएँ।',
          en: 'Leave phones, smartwatches, and unauthorized electronics outside the hall.',
        ),
        BilingualText(
          hi: 'प्रवेश से पहले हल्का संतुलित भोजन करें और शांत गहरी साँस लें।',
          en: 'Eat a light balanced meal, hydrate, and stay composed before entering.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n10',
      tag: BilingualText(hi: 'करियर अवसर', en: 'Career Paths'),
      heading: BilingualText(
        hi: '10. DCA के बाद प्रमुख नौकरी और करियर मार्ग',
        en: '10. Job Roles and Career Opportunities After DCA',
      ),
      content: BilingualText(
        hi: 'मान्यता प्राप्त संस्थान से DCA डिप्लोमा पूरा करने के बाद निजी कंपनियों, स्कूलों, अस्पतालों, बैंकों और सरकारी कार्यालयों में अनेक व्यावहारिक पद खुलते हैं। प्रमुख एंट्री-लेवल भूमिकाओं में Data Entry Operator (DEO), Computer Operator, Office Assistant / Front Desk Executive, MIS Executive (Excel विशेषज्ञ), Junior Accountant Assistant (Tally के साथ) और IT Helpdesk Support Assistant शामिल हैं। अपनी टाइपिंग गति (हिंदी + अंग्रेज़ी 30+ WPM) और Excel कौशल को लगातार मज़बूत रखकर आप तेज़ी से पदोन्नति पा सकते हैं।',
        en: 'A recognized DCA diploma qualifies graduates for steady practical roles across private offices, schools, hospitals, banks, and government departments. Popular entry-level roles include Data Entry Operator (DEO), Computer Operator, Office/Administrative Assistant, Front Desk Executive, MIS Executive (strong Excel/reporting), Junior Accounts Assistant (paired with Tally), and L1 IT Support Assistant. Building bilingual typing speed (30+ WPM) and advanced Excel skills accelerates both hiring and salary growth.',
        simpleHi: 'कई छात्र पूछते हैं—"सर, DCA के बाद असल में कौन-सी नौकरी मिलेगी?" जवाब है—हर उस जगह जहाँ कंप्यूटर चलता है! निजी कंपनियों, स्कूलों, अस्पतालों और बैंकों में **Data Entry Operator (DEO)**, **Computer Operator**, **Office Assistant**, **MIS Executive** (बढ़िया Excel वालों की सबसे अच्छी सैलरी!), और **IT Support** जैसी नौकरियाँ खूब मिलती हैं। सरकारी तरफ़ से राज्य क्लर्क, CPCT, SSC CHSL/DEO व कोर्ट भर्ती में भी यह काम आता है। बस अपनी हिंदी-अंग्रेज़ी टाइपिंग (30+ WPM) और Excel पकड़ तेज़ रखिए—तरक़्क़ी पक्की है!',
        simpleEn: 'Students naturally ask, "Where can DCA actually take me?" Nearly every modern office needs reliable hands: **Data Entry Operator (DEO)**, **Computer Operator**, **Office/Front-Desk Assistant**, **MIS Executive** (strong Excel skills command great pay!), **Junior Accounts Assistant** (paired with Tally), and **L1 IT Support**. It also backs you up for government tracks like State Clerk, CPCT, SSC CHSL/DEO, Railways, and court posts. Push your bilingual typing past 30+ WPM and sharpen Excel reporting to stand out fast.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'सरकारी परीक्षाएँ: राज्य क्लर्क, CPCT, SSC CHSL/DEO, रेलवे व न्यायालय कंप्यूटर ऑपरेटर भर्ती।',
          en: 'Government eligibility: State Clerk exams, CPCT, SSC CHSL/DEO, Railways, and court typist posts.',
        ),
        BilingualText(
          hi: 'निजी क्षेत्र: स्कूल/कॉलेज लैब सहायक, अस्पताल बिलिंग डेस्क, ई-मित्र/CSC केंद्र और कॉर्पोरेट बैक-ऑफिस।',
          en: 'Private sector: school lab assistant, hospital billing, CSC centers, and corporate back-office.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n11',
      tag: BilingualText(hi: 'उच्च शिक्षा', en: 'Higher Studies'),
      heading: BilingualText(
        hi: '11. DCA के बाद आगे की पढ़ाई और कौशल अपग्रेड',
        en: '11. Higher Study and Skill-Upgrade Pathways After DCA',
      ),
      content: BilingualText(
        hi: 'DCA एक मज़बूत आधार है, लेकिन आईटी में करियर आगे बढ़ाने के लिए निरंतर अपग्रेड ज़रूरी है। आप सीधे **ADCA** (Advanced Diploma in Computer Applications — Tally/GST, DTP Photoshop/CorelDRAW, बेसिक वेब डिज़ाइन सहित) में प्रवेश ले सकते हैं। स्नातक (Graduation) के बाद **PGDCA**, **MCA** या व्यावसायिक प्रमाणपत्र जैसे **Advanced Excel & Power BI**, **Tally Prime with GST**, **Python Programming**, **Web Development** या **Digital Marketing** चुन सकते हैं।',
        en: 'Think of DCA as your launchpad for lifelong tech growth. Immediately after DCA, learners often step up to **ADCA** (adding Tally/GST, DTP/Photoshop/CorelDRAW, and web basics). Graduates can pursue **PGDCA** or **MCA**, while job-focused specialists can stack high-demand certifications such as **Tally Prime + GST**, **Advanced Excel & Power BI**, **Digital Marketing**, **Web Development (HTML/CSS/JS)**, or **Python Programming**.',
        simpleHi: 'DCA को मंज़िल नहीं, बल्कि अपने करियर की **पहली मज़बूत सीढ़ी** समझिए! इसके तुरंत बाद आप अपनी पसंद के हिसाब से रास्ता चुन सकते हैं: अगर पूरा ऑफिस+अकाउंट्स+डिज़ाइन पैकेज चाहिए तो **ADCA**, अकाउंटिंग में मज़ा आता हो तो **Tally Prime + GST + Excel MIS**, क्रिएटिव काम पसंद हो तो **DTP/Photoshop/Canva**, और कोडिंग की तरफ़ जाना हो तो **Web Development (HTML/CSS/JS)** या **Python**। वहीं ग्रेजुएशन के बाद **PGDCA** या **MCA** भी बेहतरीन विकल्प हैं।',
        simpleEn: 'Treat DCA as your launchpad rather than the finish line! From here, pick the lane that sparks your interest: step straight into **ADCA** for an all-round boost, pick **Tally Prime + GST** if you enjoy finance and accounts, explore **Photoshop/CorelDRAW/Canva (DTP)** if design lights you up, or dive into **Web Development** and **Python** for tech careers. After graduation, **PGDCA** or **MCA** open even bigger doors.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'अकाउंटिंग में रुचि → Tally Prime + GST और Excel MIS।',
          en: 'Finance/Accounts track → Tally Prime with GST + Excel MIS.',
        ),
        BilingualText(
          hi: 'डिज़ाइन/प्रिंटिंग में रुचि → Photoshop, CorelDRAW, Canva और InDesign (DTP)।',
          en: 'Design track → Photoshop, CorelDRAW, Canva, and Desktop Publishing (DTP).',
        ),
        BilingualText(
          hi: 'टेक/सॉफ्टवेयर में रुचि → HTML/CSS/JavaScript, Python और डेटाबेस (SQL)।',
          en: 'Software track → Web Development (HTML/CSS/JS), SQL, and Python.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_12_n12',
      tag: BilingualText(hi: 'डिजिटल प्रोफ़ाइल', en: 'Resume & Portfolio'),
      heading: BilingualText(
        hi: '12. प्रभावशाली रिज़्यूमे, पोर्टफ़ोलियो और फ्रीलांसिंग की शुरुआत',
        en: '12. Building Your First Resume, Portfolio & Freelance Income',
      ),
      content: BilingualText(
        hi: 'केवल डिप्लोमा प्रमाणपत्र से नौकरी नहीं मिलती; आपको अपना काम दिखाने की क्षमता भी बनानी चाहिए। MS Word में 1–2 पेज का साफ़ ATS-अनुकूल रिज़्यूमे बनाएँ जिसमें शिक्षा, DCA कौशल (MS Word, Excel Formulas, PowerPoint, Access, Networking, Typing WPM), किए गए प्रैक्टिकल प्रोजेक्ट्स और संपर्क विवरण हों। साथ ही Google Drive पर एक `Portfolio` फ़ोल्डर रखें जिसमें आपके 3–4 बेहतरीन कार्य (Excel डैशबोर्ड, Mail Merge सैंपल, PowerPoint डेक) PDF रूप में हों ताकि इंटरव्यू या फ्रीलांस क्लाइंट को तुरंत दिखाया जा सके।',
        en: 'A diploma opens the door, while a neat portfolio closes the job offer. Draft a crisp 1–2 page ATS-friendly resume in MS Word listing your DCA modules, verified typing speed, software proficiencies (Excel formulas, Mail Merge, Access, troubleshooting), and lab projects. Keep a shareable Google Drive `Portfolio` folder storing 3–4 polished PDF samples—such as a sales dashboard, an invoice template, and a 5-slide deck—to showcase during interviews or when pitching local freelance typing, formatting, and spreadsheet projects.',
        simpleHi: 'सर्टिफिकेट आपको इंटरव्यू के दरवाज़े तक पहुँचाता है, पर नौकरी दिलाता है **आपका असली काम दिखाने की कला**! MS Word में 1–2 पेज का साफ़ रिज़्यूमे बनाइए (और उसे भेजते वक्त हमेशा **PDF** ही भेजिए, जैसे `Rahul_Verma_DCA_Resume.pdf`!)। साथ ही अपने Google Drive पर एक `Portfolio` फ़ोल्डर बनाकर उसमें अपने 3–4 सबसे बढ़िया नमूने—एक सुंदर Excel डैशबोर्ड, एक Mail Merge लेटर और 5-स्लाइड PPT—PDF में सजाकर रखिए। यही पोर्टफ़ोलियो आपको पहली नौकरी ही नहीं, बल्कि आस-पास के दुकानों-ऑफिसों से रिज्यूमे, फॉर्मेटिंग और Excel का **फ्रीलांस काम** दिलाना भी शुरू कर देगा!',
        simpleEn: 'A diploma gets you invited to the interview; a sharp **portfolio** wins you the job. Craft a clean 1–2 page resume in MS Word showcasing your typing speed, DCA software skills, and real projects—and always email or share it as a cleanly named **PDF** (like `Rahul_Verma_DCA_Resume.pdf`). Better yet, stash 3–4 polished PDF samples inside a shareable Google Drive `Portfolio` folder—a sales dashboard, a Mail Merge template, and a neat slide deck. Those exact samples also let you start earning local freelance cash doing formatting, resumes, and spreadsheet work right away!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'हमेशा रिज़्यूमे को ईमेल या WhatsApp पर Word के बजाय **PDF** रूप में भेजें (`Rahul_Verma_DCA_Resume.pdf`)।',
          en: 'Always share resumes as cleanly named **PDFs** (e.g., `Rahul_Verma_DCA_Resume.pdf`).',
        ),
        BilingualText(
          hi: 'स्थानीय कार्यालयों, दुकानों और छात्रों के लिए फॉर्मेटिंग, रिज्यूमे डिज़ाइन व Excel शीट से फ्रीलांस आय शुरू की जा सकती है।',
          en: 'Begin freelancing locally with document formatting, resumes, presentations, and data entry.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'ब्लूप्रिंट (Exam Blueprint)', en: 'Exam Blueprint'),
      definition: BilingualText(
        hi: 'परीक्षा के प्रत्येक विषय और प्रश्न प्रकार के अंक विभाजन की आधिकारिक रूपरेखा।',
        en: 'Structured plan showing syllabus weightage, question types, and mark distribution.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रूब्रिक (Grading Rubric)', en: 'Grading Rubric'),
      definition: BilingualText(
        hi: 'वे स्पष्ट मानदंड जिनके आधार पर परीक्षक थ्योरी और प्रैक्टिकल कार्य के अंक देते हैं।',
        en: 'Explicit scoring criteria guiding how theory answers and practical labs are graded.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'हार्डकोडिंग (Hardcoding)', en: 'Hardcoding in Excel'),
      definition: BilingualText(
        hi: 'फ़ॉर्मूला लगाने के बजाय योग या प्रतिशत को हाथ से सीधे सेल में टाइप कर देना (प्रैक्टिकल में गलत माना जाता है)।',
        en: 'Typing calculated numbers manually instead of using dynamic formulas—avoided in exams.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'मॉक टेस्ट (Mock Test)', en: 'Mock Test'),
      definition: BilingualText(
        hi: 'अंतिम परीक्षा के समान समय सीमा और माहौल में किया गया अभ्यास परीक्षण।',
        en: 'A full-length timed practice exam simulating actual test-hall conditions.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डिस्टिंक्शन (Distinction)', en: 'Distinction'),
      definition: BilingualText(
        hi: 'आमतौर पर 75% या उससे अधिक अंक प्राप्त करने पर मिलने वाली सर्वोच्च सम्मान श्रेणी।',
        en: 'Top honor grade typically awarded for scoring 75% or above in aggregate.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ATS-अनुकूल रिज़्यूमे', en: 'ATS-Friendly Resume'),
      definition: BilingualText(
        hi: 'सरल संरचना व स्पष्ट कीवर्ड वाला रिज़्यूमे जिसे भर्ती सॉफ्टवेयर आसानी से पढ़ सके।',
        en: 'Cleanly formatted resume with clear headings and keywords parsed easily by hiring systems.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'MIS Executive', en: 'MIS Executive'),
      definition: BilingualText(
        hi: 'वह पद जहाँ Excel डैशबोर्ड, डेटा विश्लेषण और नियमित प्रबंधन रिपोर्ट तैयार की जाती हैं।',
        en: 'Management Information Systems role focused on Excel reporting, KPIs, and dashboards.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'WPM (Words Per Minute)', en: 'WPM (Words Per Minute)'),
      definition: BilingualText(
        hi: 'कीबोर्ड पर प्रति मिनट सटीक टाइपिंग गति मापने की मानक इकाई।',
        en: 'Standard metric measuring accurate keyboard typing speed per minute.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: '180-मिनट (3 घंटे) DCA थ्योरी परीक्षा समय विभाजन',
        en: '180-Minute DCA Theory Exam Pacing Plan',
      ),
      headers: [
        BilingualText(hi: 'समय खंड', en: 'Time Window'),
        BilingualText(hi: 'आवंटित मिनट', en: 'Minutes'),
        BilingualText(hi: 'कार्य / अनुभाग', en: 'Focus Section'),
      ],
      rows: [
        [
          BilingualText(hi: '0:00 – 0:10', en: '0:00 – 0:10'),
          BilingualText(hi: '10 मिनट', en: '10 min'),
          BilingualText(hi: 'प्रश्नपत्र पढ़ना व रणनीति', en: 'Read paper & select options'),
        ],
        [
          BilingualText(hi: '0:10 – 0:40', en: '0:10 – 0:40'),
          BilingualText(hi: '30 मिनट', en: '30 min'),
          BilingualText(hi: 'MCQ, रिक्त स्थान, सही/गलत', en: 'Objective Sections A & B'),
        ],
        [
          BilingualText(hi: '0:40 – 1:25', en: '0:40 – 1:25'),
          BilingualText(hi: '45 मिनट', en: '45 min'),
          BilingualText(hi: 'लघु उत्तरीय प्रश्न', en: 'Short Answer Questions'),
        ],
        [
          BilingualText(hi: '1:25 – 2:40', en: '1:25 – 2:40'),
          BilingualText(hi: '75 मिनट', en: '75 min'),
          BilingualText(hi: 'दीर्घ उत्तरीय प्रश्न', en: 'Long Descriptive Questions'),
        ],
        [
          BilingualText(hi: '2:40 – 3:00', en: '2:40 – 3:00'),
          BilingualText(hi: '20 मिनट', en: '20 min'),
          BilingualText(hi: 'पुनरीक्षण, क्रमांक व अंडरलाइन', en: 'Proofread, number & underline'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'DCA मानक ग्रेडिंग रूब्रिक (उदाहरण तालिका)',
        en: 'Standard DCA Grading Rubric & Division Bands',
      ),
      headers: [
        BilingualText(hi: 'प्रतिशत सीमा', en: 'Percentage Band'),
        BilingualText(hi: 'ग्रेड', en: 'Grade'),
        BilingualText(hi: 'श्रेणी (Division)', en: 'Classification'),
      ],
      rows: [
        [
          BilingualText(hi: '75% – 100%', en: '75% – 100%'),
          BilingualText(hi: 'A+ / O', en: 'A+ / O'),
          BilingualText(hi: 'प्रथम श्रेणी विशेष योग्यता (Distinction)', en: 'First Division with Distinction'),
        ],
        [
          BilingualText(hi: '60% – 74%', en: '60% – 74%'),
          BilingualText(hi: 'A', en: 'A'),
          BilingualText(hi: 'प्रथम श्रेणी (First Division)', en: 'First Division'),
        ],
        [
          BilingualText(hi: '50% – 59%', en: '50% – 59%'),
          BilingualText(hi: 'B', en: 'B'),
          BilingualText(hi: 'द्वितीय श्रेणी (Second Division)', en: 'Second Division'),
        ],
        [
          BilingualText(hi: '40% – 49%', en: '40% – 49%'),
          BilingualText(hi: 'C', en: 'C'),
          BilingualText(hi: 'उत्तीर्ण (Pass)', en: 'Pass'),
        ],
        [
          BilingualText(hi: '40% से कम', en: 'Below 40%'),
          BilingualText(hi: 'F', en: 'F'),
          BilingualText(hi: 'पुनः परीक्षा आवश्यक (Fail)', en: 'Re-appear Required'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'DCA अंतिम मूल्यांकन संरचना (100% भारांक उदाहरण)',
        en: 'DCA Final Evaluation Weighting Overview',
      ),
      ascii: '''                [ DCA FINAL RESULT (100%) ]
                 /                        \\
   [ THEORY EXAM (60%) ]         [ PRACTICAL & VIVA (40%) ]
    ├── Obj (MCQ/Blank/TF)        ├── Live Lab Execution (Word/Excel/PPT/DB)
    ├── Short Answers             ├── Signed Practical Record File
    └── Long Essays + Diagrams    └── Oral Viva Voce Interview''',
      caption: BilingualText(
        hi: 'उत्कृष्ट ग्रेड पाने के लिए लिखित प्रश्नपत्र और प्रैक्टिकल + वाइवा दोनों में संतुलित प्रदर्शन आवश्यक है।',
        en: 'High overall grades require strong balanced execution in both Theory and Practical/Viva.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'DCA के बाद करियर और उच्च शिक्षा पथ',
        en: 'Career & Higher-Study Pathways After DCA',
      ),
      ascii: '''                    [ DCA Diploma Complete ]
                     /          |          \\
                    v           v           v
           [ Office Jobs ] [ Freelancing ] [ Higher Study ]
            • DEO / Clerk   • Formatting    • ADCA (Tally/DTP)
            • MIS Exec      • Resumes       • PGDCA / MCA
            • Lab Asst      • Excel Sheets  • Power BI / Web Dev''',
      caption: BilingualText(
        hi: 'DCA पूरा करके आप सीधे रोजगार, फ्रीलांसिंग या विशेषज्ञता वाले उच्च डिप्लोमा की ओर बढ़ सकते हैं।',
        en: 'Graduates can enter office careers directly, freelance locally, or pursue specialized diplomas.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + S : प्रैक्टिकल परीक्षा में हर 5 मिनट बाद अपनी फ़ाइल अनिवार्य रूप से सेव करें',
    'F12 : सही रोल नंबर नाम से नई प्रति सहेजने हेतु Save As खोलें',
    'Ctrl + P : प्रैक्टिकल आउटपुट जमा करने से पहले Print Preview अवश्य जाँचें',
    'F7 : Word/PowerPoint/Excel में वर्तनी की अंतिम जाँच चलाएँ',
    'Ctrl + Z : गलत डिलीट या ओवरराइट होने पर तुरंत एक कदम पीछे जाएँ (Undo)',
    'Windows + D : खुले हुए प्रोग्राम तुरंत मिनिमाइज़ करके डेस्कटॉप पर सेव फ़ोल्डर देखें',
    'Ctrl + Alt + Delete : यदि लैब पीसी हैंग दिखे तो Task Manager से स्थिति जाँचें',
    'Alt + Tab : Word, Excel, Access और ब्राउज़र के बीच तुरंत स्विच करें',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'DCA मूल्यांकन प्रायः थ्योरी (60%) और प्रैक्टिकल + वाइवा (40%) के संतुलित संयोजन पर आधारित होता है।',
      en: 'DCA evaluation typically balances written Theory (~60%) with Practical + Viva (~40%).',
    ),
    BilingualText(
      hi: '180 मिनट के पेपर में 10 मिनट पठन, 30 मिनट वस्तुनिष्ठ, 45 मिनट लघु, 75 मिनट दीर्घ व 20 मिनट पुनरीक्षण रखें।',
      en: 'Pace 180-minute papers deliberately and protect 20 final minutes for proofreading.',
    ),
    BilingualText(
      hi: 'Excel प्रैक्टिकल में हाथ से उत्तर टाइप न करें—सक्रिय फ़ॉर्मूला (`=SUM`, `=IF`, `=VLOOKUP`) अनिवार्य है।',
      en: 'Always enter live Excel formulas; never hardcode computed totals.',
    ),
    BilingualText(
      hi: 'दीर्घ उत्तरीय प्रश्नों में परिचय, बुलेट बिंदु, रेखांकित शब्द और एक साफ़ आरेख सर्वोच्च अंक दिलाते हैं।',
      en: 'Structured headings, underlined keywords, examples, and diagrams lift essay marks.',
    ),
    BilingualText(
      hi: 'परीक्षा से एक सप्ताह पहले 7-दिवसीय दोहराव, 1 पूर्ण 3-घंटे मॉक पेपर और अच्छी नींद अपनाएँ।',
      en: 'Follow the 7-day sprint with one timed mock test and restful sleep before exam day.',
    ),
    BilingualText(
      hi: 'एडमिट कार्ड, मूल फोटो आईडी, हस्ताक्षरित प्रैक्टिकल फ़ाइल और दो पेन एक रात पहले तैयार रखें।',
      en: 'Pack Admit Card, photo ID, signed practical file, and spare pens the night before.',
    ),
    BilingualText(
      hi: 'DCA के बाद DEO, MIS Executive, Office Assistant और सरकारी क्लर्क भर्तियों के लिए द्वार खुलते हैं।',
      en: 'DCA opens entry to DEO, Office Assistant, MIS Executive, and public-sector clerk exams.',
    ),
    BilingualText(
      hi: 'ADCA, Tally Prime + GST, Advanced Excel/Power BI और एक PDF पोर्टफ़ोलियो आपके करियर को तेज़ी देते हैं।',
      en: 'Stacking ADCA, Tally/GST, Power BI, and a PDF portfolio accelerates career progression.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_12_p1',
      title: BilingualText(
        hi: '60-मिनट पूर्ण DCA प्रैक्टिकल मॉक सिमुलेशन (Word + Excel + PPT)',
        en: '60-Minute Full DCA Practical Mock Exam Simulation',
      ),
      objective: BilingualText(
        hi: 'वास्तविक प्रैक्टिकल परीक्षा जैसे समय दबाव में Word पत्र, Excel मार्कशीट और 4-स्लाइड PPT बनाकर सेव करना।',
        en: 'Complete a timed exam-style set combining a Word notice, Excel marksheet, and 4-slide PPT deck.',
      ),
      toolName: 'MS Word, MS Excel & MS PowerPoint',
      duration: '60 Minutes',
      steps: [
        BilingualText(
          hi: 'डेस्कटॉप पर अपने रोल नंबर से एक नया फ़ोल्डर (जैसे `DCA_MOCK_101`) बनाएँ।',
          en: 'Create a folder named after your roll number (e.g., `DCA_MOCK_101`) on the Desktop.',
        ),
        BilingualText(
          hi: '(0–15 मिनट) MS Word में परीक्षा सूचना पत्र लिखें जिसमें हेडर, टेबल, पेज बॉर्डर और बुलेट पॉइंट हों; इसे सेव करें।',
          en: '(0–15 min) In MS Word, draft a formatted exam circular with header, table, page border, and bullets; save it.',
        ),
        BilingualText(
          hi: '(15–40 मिनट) MS Excel में 8 छात्रों की मार्कशीट बनाएँ; `SUM`, `AVERAGE`, `IF` (Pass/Fail) और `RANK` फ़ॉर्मूला लगाकर Bar Chart बनाएँ।',
          en: '(15–40 min) In MS Excel, build an 8-student marksheet with live `SUM`, `AVERAGE`, `IF` (Pass/Fail), `RANK`, and a Bar Chart.',
        ),
        BilingualText(
          hi: 'Excel शीट में `Landscape` ओरिएंटेशन और `Fit to 1 Page` सेट कर Print Preview सत्यापित करें।',
          en: 'Configure Landscape orientation and Fit-to-1-Page in Excel, then verify Print Preview.',
        ),
        BilingualText(
          hi: '(40–55 मिनट) MS PowerPoint में 4 स्लाइड की एक स्वच्छ प्रस्तुति (`Title`, `Objectives`, `Excel Chart`, `Thank You`) बनाएँ।',
          en: '(40–55 min) In PowerPoint, design a clean 4-slide summary deck embedding your Excel chart.',
        ),
        BilingualText(
          hi: '(55–60 मिनट) तीनों फ़ाइलें बंद करें, दोबारा खोलकर जाँचें कि कोई फ़ॉर्मूला त्रुटि या लेआउट खराबी नहीं है।',
          en: '(55–60 min) Close and reopen all three saved files to confirm integrity and zero formula errors.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'रोल नंबर फ़ोल्डर में समय सीमा के भीतर तैयार और सत्यापित तीन पूर्ण परीक्षा फ़ाइलें (`.docx`, `.xlsx`, `.pptx`)।',
        en: 'Three verified, error-free exam deliverables (`.docx`, `.xlsx`, `.pptx`) saved inside your Roll Number folder.',
      ),
    ),
    PracticalTask(
      id: 'dca_12_p2',
      title: BilingualText(
        hi: 'DCA स्नातक ATS-अनुकूल 1-पृष्ठ रिज़्यूमे और PDF पोर्टफ़ोलियो निर्माण',
        en: 'Creating Your ATS-Friendly DCA Resume & Portfolio Pack',
      ),
      objective: BilingualText(
        hi: 'नौकरी आवेदनों हेतु एक स्वच्छ पेशेवर PDF रिज़्यूमे और Google Drive पोर्टफ़ोलियो तैयार करना।',
        en: 'Build a clean 1-page PDF resume and organize top DCA lab samples in a shareable portfolio folder.',
      ),
      toolName: 'MS Word & Google Drive',
      duration: '30 Minutes',
      steps: [
        BilingualText(
          hi: 'MS Word में A4 पेज, 0.75 इंच मार्जिन और साफ़ Sans-Serif फ़ॉन्ट (Calibri/Arial 10.5–11 pt) चुनें।',
          en: 'Set A4 paper, 0.75-inch margins, and a clean font (Calibri or Arial, 10.5–11 pt).',
        ),
        BilingualText(
          hi: 'शीर्ष पर नाम, शहर, फ़ोन नंबर और पेशेवर ईमेल पता लिखें।',
          en: 'Add a header block with full name, city, phone number, and professional email address.',
        ),
        BilingualText(
          hi: 'खंड जोड़ें: Career Objective, Education, Technical Skills (Word/Excel/Access/Networking/Typing WPM) और DCA Practical Projects।',
          en: 'Add sections: Career Objective, Education, Technical Skills (Office/Access/Networking/WPM), and Lab Projects.',
        ),
        BilingualText(
          hi: '`F7` से वर्तनी जाँचें और `Save As → PDF` द्वारा `YourName_DCA_Resume.pdf` नाम से सेव करें।',
          en: 'Run `F7` spellcheck and export via `Save As → PDF` as `YourName_DCA_Resume.pdf`.',
        ),
        BilingualText(
          hi: 'Google Drive पर `DCA_Portfolio` फ़ोल्डर बनाकर यह रिज़्यूमे और अपने 3 सर्वोत्तम PDF प्रोजेक्ट अपलोड करें।',
          en: 'Upload the resume alongside 3 top PDF lab samples into a Google Drive `DCA_Portfolio` folder.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'त्रुटि-मुक्त 1-पृष्ठ PDF रिज़्यूमे और साक्षात्कार में साझा करने योग्य डिजिटल पोर्टफ़ोलियो लिंक।',
        en: 'A polished 1-page PDF resume plus an organized digital portfolio ready for interviews.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'Excel प्रैक्टिकल परीक्षा में यदि किसी छात्र ने कुल अंक `=SUM(B2:E2)` के बजाय कैलकुलेटर से जोड़कर `342` लिख दिया, तो परीक्षक क्या करेंगे?',
        en: 'If a student calculates total marks on a calculator and types `342` instead of `=SUM(B2:E2)` in an Excel exam, how will it be graded?',
      ),
      answer: BilingualText(
        hi: 'परीक्षक जब उस सेल पर क्लिक करेंगे तो फ़ॉर्मूला बार में फ़ॉर्मूला के बजाय केवल सादा अंक `342` दिखेगा। इसे हार्डकोडिंग कहते हैं और इसमें फ़ॉर्मूला के पूरे अंक कट जाते हैं। इसलिए हमेशा गतिशील फ़ॉर्मूला (`=SUM`, `=AVERAGE`, `=IF`) ही लिखना चाहिए।',
        en: 'When the examiner clicks the cell, the formula bar will display static `342` instead of a live formula. Hardcoding forfeits formula marks completely—always enter dynamic formulas.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: '3 घंटे की थ्योरी परीक्षा के दौरान यदि आपको पहले 40 मिनट में केवल 1 ही दीर्घ उत्तर आ रहा हो और बाकी याद करने में समय लग रहा हो, तो आप क्या करेंगे?',
        en: 'If you feel stuck on long questions midway through a 3-hour theory exam, how should you recover your pacing?',
      ),
      answer: BilingualText(
        hi: 'घबराने के बजाय पहले आसान वस्तुनिष्ठ व लघु उत्तरीय प्रश्न हल करके सुरक्षित अंक बटोरेंगे। फिर जिस दीर्घ प्रश्न के कुछ बिंदु याद हों, उसका परिचय, मुख्य शीर्षक और आरेख लिखना शुरू करेंगे—लिखने से संबंधित बातें स्वतः याद आने लगती हैं और आंशिक सही बिंदुओं के भी अच्छे अंक मिलते हैं।',
        en: 'Stay calm and lock in confident objective and short-answer marks first. Then begin outlining whichever long question you partially recall—writing headings and diagrams jogs memory and earns structured partial credit.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'DCA पूरा करने के बाद नौकरी के लिए आवेदन करते समय आप अपना रिज़्यूमे `.docx` में भेजेंगे या `.pdf` में और क्यों?',
        en: 'When applying for jobs after DCA, should you send your resume as `.docx` or `.pdf`, and why?',
      ),
      answer: BilingualText(
        hi: 'हमेशा `.pdf` रूप में भेजूँगा (जैसे `Amit_Kumar_DCA_Resume.pdf`)। PDF हर कंप्यूटर और मोबाइल में समान लेआउट, मार्जिन व फ़ॉन्ट में खुलता है और गलती से एडिट या बिगड़ने का खतरा नहीं रहता।',
        en: 'Always send `.pdf` (e.g., `Amit_Kumar_DCA_Resume.pdf`). PDFs lock exact formatting, margins, and typography across every HR device without accidental edits.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_12_q1',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'अधिकांश DCA पाठ्यक्रमों में अंतिम मूल्यांकन किन दो प्रमुख भागों में बँटा होता है?',
        en: 'Most DCA final evaluations split into which two primary components?',
      ),
      options: [
        BilingualText(hi: 'केवल खेल और निबंध', en: 'Sports and Essay only'),
        BilingualText(hi: 'थ्योरी परीक्षा और प्रैक्टिकल + वाइवा', en: 'Theory Exam and Practical + Viva'),
        BilingualText(hi: 'केवल इंटरव्यू', en: 'Interview only'),
        BilingualText(hi: 'केवल उपस्थिति', en: 'Attendance only'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'थ्योरी सैद्धांतिक ज्ञान और प्रैक्टिकल + वाइवा व्यावहारिक कौशल का परीक्षण करता है।',
        en: 'Theory tests conceptual understanding while Practical + Viva measures hands-on skill.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q2',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '3 घंटे (180 मिनट) के प्रश्नपत्र में अंतिम कितने मिनट पुनरीक्षण व क्रमांक जाँचने हेतु रखने चाहिए?',
        en: 'In a 180-minute theory exam, how much final time should be reserved strictly for proofreading and numbering?',
      ),
      options: [
        BilingualText(hi: '0 मिनट', en: '0 minutes'),
        BilingualText(hi: '1 मिनट', en: '1 minute'),
        BilingualText(hi: '15–20 मिनट', en: '15–20 minutes'),
        BilingualText(hi: '90 मिनट', en: '90 minutes'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'अंतिम 15–20 मिनट में छूटे प्रश्न, गलत क्रमांक और मुख्य शब्दों की अंडरलाइनिंग सँवारी जाती है।',
        en: 'Reserving 15–20 minutes catches missed items, numbering mistakes, and typos.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q3',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel प्रैक्टिकल परीक्षा में फ़ॉर्मूला लिखे बिना कैलकुलेटर से उत्तर टाइप कर देना क्या कहलाता है?',
        en: 'Typing calculated answers directly into Excel cells instead of writing formulas is known as:',
      ),
      options: [
        BilingualText(hi: 'Hardcoding', en: 'Hardcoding'),
        BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
        BilingualText(hi: 'Data Validation', en: 'Data Validation'),
        BilingualText(hi: 'Encryption', en: 'Encryption'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Hardcoding से फ़ॉर्मूला बार खाली/सादा अंक दिखाता है और प्रैक्टिकल में अंक कट जाते हैं।',
        en: 'Hardcoding removes live formula logic and forfeits Excel practical marks.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q4',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा के दौरान बिजली कटने से काम न खोने के लिए हर 5 मिनट बाद क्या दबाएँ?',
        en: 'During a practical lab exam, which shortcut should you press every 5 minutes to protect your work?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Q', en: 'Ctrl + Q'),
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`Ctrl + S` वर्तमान फ़ाइल को तुरंत सुरक्षित (Save) करता है।',
        en: '`Ctrl + S` continuously saves progress against crashes or power cuts.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q5',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सामान्य भारतीय ग्रेडिंग प्रणाली में 75% या अधिक अंक प्राप्त करने पर कौन-सी श्रेणी मिलती है?',
        en: 'In standard Indian diploma grading bands, scoring 75% or above typically earns:',
      ),
      options: [
        BilingualText(hi: 'Distinction (A+ / O)', en: 'Distinction (A+ / O)'),
        BilingualText(hi: 'Second Division', en: 'Second Division'),
        BilingualText(hi: 'Fail', en: 'Fail'),
        BilingualText(hi: 'Pass Only', en: 'Pass Only'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सामान्यतः 75%+ Distinction, 60–74% First Division और 50–59% Second Division होता है।',
        en: '75%+ usually corresponds to First Division with Distinction.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q6',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में कोई भी फ़ॉर्मूला लिखने से पहले किस चिह्न से शुरुआत करना अनिवार्य है?',
        en: 'Every formula in MS Excel must begin with which mandatory symbol?',
      ),
      options: [
        BilingualText(hi: '#', en: '#'),
        BilingualText(hi: '@', en: '@'),
        BilingualText(hi: '=', en: '='),
        BilingualText(hi: '%', en: '%'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'बिना `=` (बराबर) चिह्न के Excel सूत्र को केवल सामान्य टेक्स्ट समझ लेता है।',
        en: 'Without a leading `=` sign, Excel treats the entry as plain text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q7',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'परीक्षा से एक रात पहले सबसे बेहतर तैयारी क्या होती है?',
        en: 'What is the smartest preparation strategy the night before your final exam?',
      ),
      options: [
        BilingualText(hi: 'पूरी रात जागकर नई किताब पढ़ना', en: 'Stay awake all night reading a new book'),
        BilingualText(hi: 'हल्का पुनरीक्षण, बैग पैक और 7–8 घंटे नींद', en: 'Light review, pack documents, and 7–8 hrs sleep'),
        BilingualText(hi: 'सभी नोट्स हटा देना', en: 'Ignore all notes completely'),
        BilingualText(hi: 'रात भर गेम खेलना', en: 'Play video games till dawn'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'पर्याप्त नींद परीक्षा हॉल में स्मरण शक्ति और एकाग्रता को सबसे अधिक बढ़ाती है।',
        en: 'Restful sleep consolidates memory and maximizes alertness during the test.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q8',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'परीक्षा केंद्र पर समय से कितना पहले पहुँचना सुरक्षित व उचित माना जाता है?',
        en: 'How early should candidates ideally arrive at the examination center?',
      ),
      options: [
        BilingualText(hi: 'कम से कम 30 मिनट पहले', en: 'At least 30 minutes early'),
        BilingualText(hi: 'परीक्षा शुरू होने के 20 मिनट बाद', en: '20 minutes after start'),
        BilingualText(hi: 'ठीक अंतिम मिनट पर', en: 'At the exact last second'),
        BilingualText(hi: 'दो घंटे देर से', en: 'Two hours late'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '30 मिनट पहले पहुँचने से सीट/लैब सिस्टम खोजने और शांत होने का पर्याप्त समय मिलता है।',
        en: 'Arriving 30 minutes early eliminates rush and helps verify seating calmly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q9',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी वस्तु परीक्षा हॉल के अंदर ले जाना सामान्यतः वर्जित है?',
        en: 'Which item is strictly prohibited inside standard examination halls?',
      ),
      options: [
        BilingualText(hi: 'एडमिट कार्ड', en: 'Admit Card'),
        BilingualText(hi: 'बॉलपेन', en: 'Ballpoint pen'),
        BilingualText(hi: 'स्मार्टवॉच / मोबाइल फ़ोन', en: 'Smartwatch / Mobile phone'),
        BilingualText(hi: 'फोटो पहचान पत्र', en: 'Photo ID card'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'मोबाइल, स्मार्टवॉच और कैलकुलेटर (यदि वर्जित हो) परीक्षा नियमों के विरुद्ध हैं।',
        en: 'Smartwatches and mobile phones are banned inside exam halls.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q10',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'दीर्घ उत्तरीय प्रश्नों में सबसे अधिक अंक दिलाने वाली लेखन शैली कौन-सी है?',
        en: 'Which answer-writing structure consistently earns the highest marks on long questions?',
      ),
      options: [
        BilingualText(hi: 'बिना पैराग्राफ़ के 2 पन्ने लगातार लिखना', en: 'Two unbroken dense paragraphs'),
        BilingualText(hi: 'परिचय, शीर्षक + बुलेट बिंदु, उदाहरण और साफ़ आरेख', en: 'Intro, headings/bullets, example, and diagram'),
        BilingualText(hi: 'केवल एक वाक्य में उत्तर', en: 'Single-sentence reply'),
        BilingualText(hi: 'केवल चित्र बिना नाम के', en: 'Unlabeled sketch only'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'स्पष्ट संरचना और रेखांकित मुख्य शब्द परीक्षक को उत्तर तेजी से मूल्यांकित करने में मदद करते हैं।',
        en: 'Clear structure and labeled diagrams help examiners spot key concepts rapidly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q11',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel डैशबोर्ड और नियमित प्रबंधन रिपोर्ट बनाने वाला जॉब रोल क्या कहलाता है?',
        en: 'Which job role specializes in Excel dashboards, KPIs, and recurring management reporting?',
      ),
      options: [
        BilingualText(hi: 'MIS Executive', en: 'MIS Executive'),
        BilingualText(hi: 'Civil Engineer', en: 'Civil Engineer'),
        BilingualText(hi: 'Plumber', en: 'Plumber'),
        BilingualText(hi: 'Pharmacist', en: 'Pharmacist'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'MIS (Management Information Systems) Executive डेटा विश्लेषण व रिपोर्टिंग सँभालता है।',
        en: 'MIS Executives build operational reports, KPI trackers, and dashboards.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q12',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'DCA के बाद अकाउंटिंग करियर में जाने के लिए कौन-सा कौशल जोड़ना सबसे उपयुक्त है?',
        en: 'Which skill pairs best with DCA for candidates targeting an accounting career?',
      ),
      options: [
        BilingualText(hi: 'Tally Prime with GST', en: 'Tally Prime with GST'),
        BilingualText(hi: 'Video Gaming', en: 'Video Gaming'),
        BilingualText(hi: 'Auto Mechanics', en: 'Auto Mechanics'),
        BilingualText(hi: 'Music Mixing', en: 'Music Mixing'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'DCA + Tally Prime (GST सहित) और Excel मिलकर अकाउंट असिस्टेंट के लिए आदर्श संयोजन बनाते हैं।',
        en: 'DCA paired with Tally Prime + GST qualifies learners for accounts assistant roles.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q13',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'DCA (6 माह) के बाद संपूर्ण 1-वर्षीय उन्नत डिप्लोमा जिसमें DTP व अकाउंटिंग भी होते हैं, कौन-सा है?',
        en: 'Which 1-year advanced diploma builds directly on DCA with Tally, DTP, and web basics?',
      ),
      options: [
        BilingualText(hi: 'ADCA', en: 'ADCA'),
        BilingualText(hi: 'MBBS', en: 'MBBS'),
        BilingualText(hi: 'LLB', en: 'LLB'),
        BilingualText(hi: 'B.Arch', en: 'B.Arch'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ADCA (Advanced Diploma in Computer Applications) DCA का उन्नत 12-माही रूप है।',
        en: 'ADCA extends DCA into a full 12-month advanced office, accounting, and design program.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q14',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'नौकरी के लिए ईमेल करते समय अपना रिज़्यूमे किस फ़ाइल प्रारूप में भेजना सर्वश्रेष्ठ होता है?',
        en: 'In which file format should you always email your resume to prospective employers?',
      ),
      options: [
        BilingualText(hi: '.bmp', en: '.bmp'),
        BilingualText(hi: '.pdf', en: '.pdf'),
        BilingualText(hi: '.exe', en: '.exe'),
        BilingualText(hi: '.tmp', en: '.tmp'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'PDF प्रारूप हर डिवाइस पर रिज़्यूमे के लेआउट और फ़ॉन्ट को सुरक्षित रखता है।',
        en: 'PDF preserves exact visual formatting and prevents accidental edits.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q15',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'टाइपिंग गति मापने वाली मानक इकाई `WPM` का पूर्ण रूप क्या है?',
        en: 'What does the typing speed metric `WPM` stand for?',
      ),
      options: [
        BilingualText(hi: 'Windows Power Mode', en: 'Windows Power Mode'),
        BilingualText(hi: 'Words Per Minute', en: 'Words Per Minute'),
        BilingualText(hi: 'Web Page Manager', en: 'Web Page Manager'),
        BilingualText(hi: 'Write Print Memory', en: 'Write Print Memory'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'WPM (Words Per Minute) प्रति मिनट सटीक टाइप किए गए शब्दों की संख्या बताता है।',
        en: 'WPM stands for Words Per Minute.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q16',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भर्ती सॉफ्टवेयर द्वारा आसानी से पढ़ा जाने वाला स्वच्छ रिज़्यूमे क्या कहलाता है?',
        en: 'A cleanly structured resume designed to be parsed accurately by hiring software is called:',
      ),
      options: [
        BilingualText(hi: 'ATS-Friendly Resume', en: 'ATS-Friendly Resume'),
        BilingualText(hi: 'Encrypted Resume', en: 'Encrypted Resume'),
        BilingualText(hi: 'Macro Resume', en: 'Macro Resume'),
        BilingualText(hi: 'Hidden Resume', en: 'Hidden Resume'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ATS (Applicant Tracking System) अनुकूल रिज़्यूमे में स्पष्ट शीर्षक और मानक कीवर्ड होते हैं।',
        en: 'ATS-friendly resumes use standard headings and readable text without complex clutter.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q17',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'मॉक टेस्ट देने के बाद अपनी की गई गलतियों की सूची रखने से क्या लाभ होता है?',
        en: 'What is the primary benefit of keeping an Error Log after completing mock tests?',
      ),
      options: [
        BilingualText(hi: 'समय बर्बाद होता है', en: 'Wastes study time'),
        BilingualText(hi: 'उन्हीं गलतियों को अंतिम परीक्षा में दोहराने से बचाव', en: 'Prevents repeating weak-area mistakes on exam day'),
        BilingualText(hi: 'अंक कम हो जाते हैं', en: 'Lowers final scores'),
        BilingualText(hi: 'फ़ाइल डिलीट हो जाती है', en: 'Deletes notes'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Error Log कमजोर विषयों पर सीधा ध्यान केंद्रित करवाता है।',
        en: 'Tracking errors focuses revision specifically on high-yield gaps.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q18',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में अपनी तैयार फ़ाइल को किस फ़ोल्डर में सहेजना अनिवार्य होता है?',
        en: 'Where should completed practical exam files be saved during lab testing?',
      ),
      options: [
        BilingualText(hi: 'Recycle Bin में', en: 'Inside Recycle Bin'),
        BilingualText(hi: 'Temp फ़ोल्डर में', en: 'Inside Temp folder'),
        BilingualText(hi: 'परीक्षक द्वारा निर्दिष्ट रोल नंबर फ़ोल्डर में', en: 'Inside your assigned Roll Number folder'),
        BilingualText(hi: 'बिना सेव किए खुला छोड़ दें', en: 'Leave unsaved'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'सही रोल नंबर फ़ोल्डर में सेव करने से मूल्यांकन के समय फ़ाइल तुरंत मिल जाती है।',
        en: 'Saving inside your designated Roll Number folder ensures accurate grading.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q19',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'यदि MCQ में नकारात्मक अंकन (Negative Marking) न हो, तो कठिन प्रश्न के साथ क्या करना चाहिए?',
        en: 'When an objective exam has zero negative marking, what should you do with an uncertain MCQ?',
      ),
      options: [
        BilingualText(hi: 'उसे पूरी तरह खाली छोड़ दें', en: 'Leave it blank'),
        BilingualText(hi: 'गलत विकल्प हटाकर सबसे उपयुक्त उत्तर अवश्य चुनें', en: 'Eliminate wrong choices and select the best option'),
        BilingualText(hi: 'दो विकल्प एक साथ गोला कर दें', en: 'Mark two options together'),
        BilingualText(hi: 'प्रश्न काट दें', en: 'Cross out the question'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'जब नेगेटिव मार्किंग नहीं होती, तो एलिमिनेशन से चुना उत्तर संभावित अंक दिला सकता है।',
        en: 'Eliminating obviously wrong choices maximizes expected score with zero penalty.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_q20',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'डेटा विश्लेषण में रुचि रखने वाले छात्र DCA के बाद Excel के साथ कौन-सा आधुनिक BI टूल सीख सकते हैं?',
        en: 'Which modern Microsoft BI tool pairs well with Excel for students interested in data analytics?',
      ),
      options: [
        BilingualText(hi: 'Power BI', en: 'Power BI'),
        BilingualText(hi: 'WordPad', en: 'WordPad'),
        BilingualText(hi: 'Paint 3D', en: 'Paint 3D'),
        BilingualText(hi: 'Calculator', en: 'Calculator'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Power BI इंटरैक्टिव डैशबोर्ड और व्यावसायिक रिपोर्ट बनाने का आधुनिक उद्योग मानक टूल है।',
        en: 'Microsoft Power BI turns spreadsheets into interactive executive dashboards.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_12_fb1',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'DCA का पूर्ण रूप Diploma in Computer ______ है।',
        en: 'DCA stands for Diploma in Computer ______.',
      ),
      acceptedAnswers: ['applications', 'application'],
      explanation: BilingualText(
        hi: 'DCA एक लोकप्रिय 6-माही कंप्यूटर अनुप्रयोग डिप्लोमा है।',
        en: 'DCA stands for Diploma in Computer Applications.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb2',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा के दौरान हर 5 मिनट में कार्य सहेजने की शॉर्टकट कुंजी ______ है।',
        en: 'The shortcut to save practical work every five minutes is ______.',
      ),
      acceptedAnswers: ['ctrl+s', 'ctrl + s'],
      explanation: BilingualText(
        hi: '`Ctrl + S` अचानक क्रैश या बिजली कटने पर डेटा हानि रोकता है।',
        en: '`Ctrl + S` guards against unexpected crashes or power loss.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb3',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सामान्यतः 75% या अधिक अंक प्राप्त करने वाली सर्वोच्च श्रेणी को ______ कहते हैं।',
        en: 'The honor band awarded for scoring 75% or higher is typically called ______.',
      ),
      acceptedAnswers: ['distinction'],
      explanation: BilingualText(
        hi: 'Distinction (A+/O) उत्कृष्ट शैक्षणिक प्रदर्शन दर्शाता है।',
        en: 'Distinction denotes top-tier academic achievement.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb4',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Excel में किसी सूत्र के बजाय सीधे गणना किया अंक लिख देना ______ कहलाता है।',
        en: 'Typing a manual result instead of a live Excel formula is called ______.',
      ),
      acceptedAnswers: ['hardcoding', 'hard coding'],
      explanation: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा में Hardcoding से फ़ॉर्मूला अंक नहीं मिलते।',
        en: 'Hardcoding replaces dynamic logic with static numbers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb5',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अंतिम परीक्षा से पहले ठीक समय सीमा में हल किया गया अभ्यास प्रश्नपत्र ______ टेस्ट कहलाता है।',
        en: 'A timed practice exam simulating final test conditions is called a ______ test.',
      ),
      acceptedAnswers: ['mock'],
      explanation: BilingualText(
        hi: 'Mock Test समय प्रबंधन और आत्मविश्वास दोनों को मज़बूत करता है।',
        en: 'Mock tests build pacing accuracy and exam composure.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb6',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'स्नातक के बाद DCA जैसा लेकिन उन्नत स्नातकोत्तर डिप्लोमा ______ कहलाता है।',
        en: 'The postgraduate computer diploma pursued after graduation is called ______.',
      ),
      acceptedAnswers: ['pgdca'],
      explanation: BilingualText(
        hi: 'PGDCA (Post Graduate Diploma in Computer Applications) स्नातक छात्रों के लिए 1-वर्षीय कोर्स है।',
        en: 'PGDCA stands for Post Graduate Diploma in Computer Applications.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb7',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'DEO का पूर्ण रूप Data Entry ______ है।',
        en: 'DEO stands for Data Entry ______.',
      ),
      acceptedAnswers: ['operator'],
      explanation: BilingualText(
        hi: 'Data Entry Operator सरकारी और निजी कार्यालयों में सर्वाधिक प्रचलित एंट्री पद है।',
        en: 'Data Entry Operator is a common job role for DCA graduates.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb8',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'नौकरी के आवेदन हेतु रिज़्यूमे के साथ अपने श्रेष्ठ PDF सैंपल का संग्रह डिजिटल ______ कहलाता है।',
        en: 'A curated folder of your best PDF lab samples shared with recruiters is called a ______.',
      ),
      acceptedAnswers: ['portfolio'],
      explanation: BilingualText(
        hi: 'एक छोटा पोर्टफ़ोलियो आपके व्यावहारिक कौशल का ठोस प्रमाण होता है।',
        en: 'A portfolio demonstrates practical ability beyond certificate text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb9',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अंतिम परीक्षा में ले जाने हेतु पहचान प्रमाण के साथ ______ कार्ड अनिवार्य दस्तावेज़ है।',
        en: 'Along with a photo ID, your printed ______ Card is mandatory to enter the exam hall.',
      ),
      acceptedAnswers: ['admit', 'hall ticket'],
      explanation: BilingualText(
        hi: 'Admit Card पर रोल नंबर, केंद्र का नाम और परीक्षा समय अंकित होता है।',
        en: 'The Admit Card verifies roll number, schedule, and assigned test venue.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_fb10',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'परीक्षा के मूल्यांकन के स्पष्ट अंक मानदंड को ग्रेडिंग ______ कहा जाता है।',
        en: 'The explicit scoring standard used by examiners is called a grading ______.',
      ),
      acceptedAnswers: ['rubric'],
      explanation: BilingualText(
        hi: 'Rubric बताता है कि सटीकता, संरचना व फ़ॉर्मूले पर कितने अंक निर्धारित हैं।',
        en: 'A grading rubric ensures consistent, transparent evaluation.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_12_tf1',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Excel प्रैक्टिकल परीक्षा में फ़ॉर्मूला लिखे बिना कैलकुलेटर से कुल जोड़ टाइप करने पर पूरे अंक मिलते हैं।',
        en: 'Typing manual calculator totals into Excel earns full formula marks in practical exams.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। परीक्षक फ़ॉर्मूला बार की जाँच करते हैं; बिना लाइव फ़ॉर्मूले अंक कट जाते हैं।',
        en: 'False. Examiners inspect formula bars; static hardcoded numbers lose formula marks.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf2',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '3 घंटे के प्रश्नपत्र में पहले 10 मिनट प्रश्नपत्र ध्यान से पढ़ने और अंतिम 20 मिनट पुनरीक्षण हेतु रखने चाहिए।',
        en: 'Setting aside 10 opening minutes to read and 20 final minutes to proofread improves exam scores.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। यह रणनीति जल्दबाज़ी व छूटे हुए प्रश्नों से बचाती है।',
        en: 'True. Structured pacing prevents hurried mistakes and unanswered items.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf3',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'परीक्षा में दो-अंक वाले लघु प्रश्न के लिए भी पूरा एक पृष्ठ भरना अनिवार्य होता है।',
        en: 'Every 2-mark short answer should fill an entire full page to impress the examiner.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। 4–5 सटीक पंक्तियाँ बेहतर हैं; अत्यधिक लिखने से दीर्घ प्रश्नों का समय घट जाता है।',
        en: 'False. Concise 4–5 accurate lines preserve time for high-mark essays.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf4',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'लैब पीसी से उठने से पहले अपनी सेव की गई प्रैक्टिकल फ़ाइल बंद कर एक बार दोबारा खोलकर जाँचना सुरक्षित आदत है।',
        en: 'Closing and reopening your saved practical file once before leaving verifies it opens cleanly.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। इससे पुष्टि होती है कि फ़ाइल सही स्थान पर और बिना किसी खराबी के सहेजी गई है।',
        en: 'True. Quick re-verification ensures zero corrupted or misplaced files.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf5',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'दीर्घ उत्तरीय प्रश्न में साफ़ आरेख या तुलना तालिका जोड़ना प्रस्तुति को बेहतर बनाता है।',
        en: 'Adding a neat labeled diagram or comparison table strengthens long descriptive answers.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। दृश्य संरचना उत्तर को पठनीय व प्रभावशाली बनाती है।',
        en: 'True. Visual clarity makes conceptual mastery immediately obvious to graders.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf6',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'नौकरी के लिए रिज़्यूमे भेजते समय PDF के बजाय संपादन-योग्य `.docx` फ़ाइल भेजना हमेशा सुरक्षित होता है।',
        en: 'Sending an editable `.docx` resume is safer than PDF for keeping exact layout across recruiters\' screens.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। PDF फ़ॉर्मैट हर डिवाइस पर लेआउट को स्थिर और सुरक्षित रखता है।',
        en: 'False. PDFs lock formatting reliably across all operating systems.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf7',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'परीक्षा से एक रात पहले केवल 2 घंटे सोना याददाश्त व गति के लिए लाभकारी होता है।',
        en: 'Sleeping only 2 hours the night before a final exam boosts memory recall and focus.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। नींद की कमी से एकाग्रता घटती है और आसान प्रश्नों में भी गलतियाँ होती हैं।',
        en: 'False. Sleep deprivation severely impairs focus and causes careless mistakes.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf8',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अच्छी हिंदी व अंग्रेज़ी टाइपिंग गति (30+ WPM) सरकारी क्लर्क और DEO भर्तियों में महत्वपूर्ण भूमिका निभाती है।',
        en: 'Strong bilingual typing speed (30+ WPM) greatly strengthens eligibility for DEO and clerk jobs.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। कई सरकारी भर्तियों में कौशल परीक्षण (Skill Test) टाइपिंग गति पर आधारित होता है।',
        en: 'True. Most clerical/DEO recruitments include mandatory typing skill tests.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf9',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'यदि MCQ प्रश्न में "नहीं" (NOT) शब्द हो, तो उसे ध्यान से पढ़ने से आसान अंक बचाए जा सकते हैं।',
        en: 'Watching carefully for words like "NOT" or "EXCEPT" prevents silly errors on MCQs.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। जल्दबाज़ी में कई विद्यार्थी सही के उलट गलत विकल्प चुन बैठते हैं।',
        en: 'True. Misreading negated prompts is one of the top causes of lost MCQ points.',
      ),
    ),
    ExamQuestion(
      id: 'dca_12_tf10',
      courseId: 'dca',
      chapterId: 'dca_12',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'DCA पूरा करने के बाद किसी भी अतिरिक्त सॉफ्टवेयर या कौशल को सीखने की आवश्यकता नहीं होती।',
        en: 'After earning a DCA diploma, no further skill upgrades are ever needed in an IT career.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। तकनीक तेज़ी से बदलती है; Tally, Power BI, क्लाउड या ADCA जैसे अपग्रेड करियर को आगे बढ़ाते हैं।',
        en: 'False. Continuous learning (Tally/GST, Power BI, web/cloud) drives long-term career growth.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'DCA अंतिम परीक्षा के दो मुख्य भाग कौन-से हैं?',
        en: 'What are the two main components of the DCA final examination?',
      ),
      answer: BilingualText(
        hi: '(1) लिखित सिद्धांत परीक्षा (Theory Exam — प्रायः ~60% भारांक) और (2) प्रायोगिक परीक्षा व मौखिक वाइवा (Practical + Viva — प्रायः ~40% भारांक)।',
        en: '(1) Written Theory examination (~60% weightage) and (2) hands-on Practical Lab + oral Viva (~40% weightage).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '180 मिनट के प्रश्नपत्र में अंतिम 20 मिनट क्यों आरक्षित करने चाहिए?',
        en: 'Why should the final 20 minutes of a 180-minute exam be reserved?',
      ),
      answer: BilingualText(
        hi: 'अंतिम 20 मिनट छूटे प्रश्नों की जाँच, रोल नंबर व प्रश्न-क्रमांक सत्यापन, वर्तनी सुधार और महत्वपूर्ण शब्दों को रेखांकित करने के काम आते हैं।',
        en: 'To verify Roll Number and question numbering, catch unanswered items, fix typos, and underline key terms neatly.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Excel प्रैक्टिकल में Hardcoding क्यों नहीं करनी चाहिए?',
        en: 'Why should hardcoding be avoided in Excel practical exams?',
      ),
      answer: BilingualText(
        hi: 'Hardcoding का अर्थ है फ़ॉर्मूला लिखे बिना सीधे संख्या टाइप कर देना। परीक्षक फ़ॉर्मूला बार जाँचते हैं और बिना लाइव फ़ॉर्मूले के अंक काट देते हैं।',
        en: 'Examiners inspect cell formula bars; typing manual calculated numbers instead of live formulas forfeits formula credit.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'परीक्षा हॉल में बचने योग्य कोई दो सामान्य गलतियाँ लिखिए।',
        en: 'List two common mistakes to avoid inside the exam hall.',
      ),
      answer: BilingualText(
        hi: '(1) MCQ में \'NOT\' या \'EXCEPT\' शब्द को अनदेखा करना। (2) प्रैक्टिकल में `Ctrl + S` से समय-समय पर फ़ाइल सेव न करना।',
        en: '(1) Misreading "NOT"/"EXCEPT" qualifiers in MCQs. (2) Forgetting to save practical work frequently with `Ctrl + S`.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'परीक्षा दिवस की जाँच सूची की चार मुख्य वस्तुएँ लिखिए।',
        en: 'Name four essential items on an exam-day checklist.',
      ),
      answer: BilingualText(
        hi: 'प्रिंटेड एडमिट कार्ड, वैध मूल फोटो पहचान पत्र, दो बॉलपेन (व पेंसिल/स्केल), तथा प्रैक्टिकल दिवस पर हस्ताक्षरित प्रैक्टिकल रिकॉर्ड फ़ाइल।',
        en: 'Printed Admit Card, original Photo ID, two pens (plus pencil/ruler), and signed Practical Record File on lab days.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'दीर्घ उत्तरीय प्रश्न को प्रस्तुत करने की सर्वश्रेष्ठ तीन-चरणीय संरचना क्या है?',
        en: 'What is the ideal three-part structure for writing a long answer?',
      ),
      answer: BilingualText(
        hi: '(1) संक्षिप्त परिचय व परिभाषा, (2) शीर्षकों व बुलेट पॉइंट्स में स्पष्ट व्याख्या, (3) एक सादा बॉक्स आरेख/उदाहरण व संक्षिप्त निष्कर्ष।',
        en: '(1) Brief intro/definition, (2) scannable headings with bullets, (3) a neat diagram/example plus crisp conclusion.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'DCA के बाद मिलने वाली कोई चार लोकप्रिय एंट्री-लेवल नौकरियाँ बताइए।',
        en: 'Mention four common entry-level job roles after completing DCA.',
      ),
      answer: BilingualText(
        hi: 'Data Entry Operator (DEO), Computer Operator, Office Assistant / Front Desk Executive और MIS Executive (या Tally के साथ Junior Accounts Assistant)।',
        en: 'Data Entry Operator (DEO), Computer Operator, Office Assistant, and MIS Executive (or Accounts Assistant with Tally).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'DCA के बाद किन दो प्रमुख उच्च पाठ्यक्रमों में प्रवेश लिया जा सकता है?',
        en: 'Name two popular higher-study courses after completing DCA.',
      ),
      answer: BilingualText(
        hi: 'सीधे **ADCA** (1 वर्ष — Tally/DTP सहित) और स्नातक (Graduation) पूर्ण होने पर **PGDCA** या **MCA**।',
        en: '**ADCA** (1-year advanced diploma) immediately after DCA, and **PGDCA** or **MCA** after graduation.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'नौकरी के आवेदन में रिज़्यूमे के साथ डिजिटल पोर्टफ़ोलियो रखने का क्या लाभ है?',
        en: 'What advantage does sharing a digital portfolio alongside a resume offer?',
      ),
      answer: BilingualText(
        hi: 'पोर्टफ़ोलियो आपके श्रेष्ठ Excel डैशबोर्ड, रिपोर्ट और प्रेजेंटेशन सैंपल PDF दिखाकर नियोक्ता को आपके वास्तविक कौशल का ठोस प्रमाण देता है।',
        en: 'A portfolio gives recruiters tangible proof of your skills through real Excel, Word, and PowerPoint PDF samples.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'एक मॉक टेस्ट के बाद `Error Log` बनाना क्यों उपयोगी है?',
        en: 'Why is maintaining an `Error Log` after a mock test helpful?',
      ),
      answer: BilingualText(
        hi: 'यह आपकी दोहराई जाने वाली कमजोरियों (जैसे गलत पोर्ट नंबर या फ़ॉर्मूला सिंटैक्स) को एक जगह सूचीबद्ध करता है ताकि अंतिम दिनों में उन पर सटीक अभ्यास हो सके।',
        en: 'It centralizes missed facts and recurring errors so final revision targets weak spots efficiently.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'DCA अंतिम परीक्षा के संपूर्ण ब्लूप्रिंट (थ्योरी व प्रैक्टिकल) और ग्रेडिंग रूब्रिक का विस्तार से वर्णन कीजिए।',
        en: 'Describe the complete DCA final examination blueprint (theory and practical) and grading rubric in detail.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. समग्र संरचना: लिखित थ्योरी (~60% भारांक) और प्रैक्टिकल लैब + वाइवा (~40% भारांक); दोनों में अलग-अलग उत्तीर्ण होना आवश्यक।\n2. थ्योरी प्रश्नपत्र: खंड A (20 MCQ), खंड B (10 रिक्त स्थान + 10 सही/गलत), खंड C (लघु उत्तरीय) और खंड D (4–5 दीर्घ उत्तरीय)।\n3. प्रैक्टिकल परीक्षा: MS Word लेआउट/Mail Merge, MS Excel मार्कशीट/फ़ॉर्मूले व चार्ट, PowerPoint प्रस्तुति, Access डेटाबेस या CMD जांच; साथ में हस्ताक्षरित रिकॉर्ड फ़ाइल और वाइवा।\n4. मूल्यांकन मानदंड: थ्योरी में सटीकता, संरचना, आरेख व उदाहरण; प्रैक्टिकल में लाइव फ़ॉर्मूले (Hardcoding नहीं), सही फ़ाइल नेमिंग और Print Preview।\n5. ग्रेडिंग रूब्रिक: 75%+ Distinction (A+/O), 60–74% First Division (A), 50–59% Second (B), 40–49% Pass (C)।',
        en: '1. Overall Split: Theory (~60%) and Practical Lab + Viva (~40%), with independent pass thresholds.\n2. Theory Sections: MCQs, Fill-in-the-Blanks, True/False, Short Answers, and Long Descriptive Essays.\n3. Practical Tasks: timed Word, Excel, PowerPoint, Access, or CMD labs plus signed record book and oral viva.\n4. Scoring Criteria: accuracy, structure, and diagrams for Theory; live formulas (no hardcoding), proper naming, and print layout for Practical.\n5. Grading Scale: 75%+ Distinction, 60–74% First Division, 50–59% Second Division, 40–49% Pass.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3 घंटे (180 मिनट) के DCA लिखित प्रश्नपत्र के लिए आदर्श समय प्रबंधन योजना और उच्च अंक दिलाने वाली उत्तर-लेखन रणनीति लिखिए।',
        en: 'Create an ideal time management plan for a 180-minute DCA theory exam along with high-scoring answer-writing tips.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. 0–10 मिनट: प्रश्नपत्र ध्यान से पढ़ना, \'NOT\'/\'EXCEPT\' चिह्नित करना और वैकल्पिक दीर्घ प्रश्न चुनना।\n2. 10–40 मिनट (30 मिनट): सभी वस्तुनिष्ठ प्रश्न (MCQ, रिक्त स्थान, सही/गलत) शीघ्र हल करना।\n3. 40–85 मिनट (45 मिनट): लघु उत्तरीय प्रश्न (4–5 सटीक पंक्तियाँ प्रति प्रश्न)।\n4. 85–160 मिनट (75 मिनट): दीर्घ उत्तरीय प्रश्न (~15 मिनट प्रति प्रश्न)।\n5. 160–180 मिनट (20 मिनट): पुनरीक्षण, क्रमांक जाँच, मुख्य शब्द अंडरलाइनिंग और छूटे भाग पूरे करना।\n6. लेखन कला: परिचय + शीर्षक/बुलेट + उदाहरण + सादा आरेख, स्वच्छ लिखावट और दो उत्तरों के बीच पर्याप्त जगह।',
        en: '1. 0–10 min: read instructions carefully, spot NOT/EXCEPT qualifiers, and choose long-answer options.\n2. 10–40 min (30 min): finish objective MCQs, blanks, and True/False.\n3. 40–85 min (45 min): complete crisp 4–5 line Short Answers.\n4. 85–160 min (75 min): write structured Long Answers (~15 min each).\n5. 160–180 min (20 min): proofread, verify numbering, fill skipped blanks, and underline key terms.\n6. Presentation: intro + headings/bullets + example + clean diagram with clear spacing.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'अंतिम परीक्षा से 7 दिन पहले की पुनरावृत्ति योजना, मॉक टेस्ट रणनीति और परीक्षा दिवस की जाँच सूची तैयार कीजिए।',
        en: 'Outline a 7-day final revision sprint, mock test strategy, and exam-day checklist.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. 7-दिवसीय योजना: दिन 1–2 (अध्याय 1–4), दिन 3–4 (अध्याय 5–8), दिन 5 (अध्याय 9–11), दिन 6 (1 पूर्ण 3-घंटे मॉक पेपर + स्व-मूल्यांकन), दिन 7 (हल्का दोहराव + पूर्ण नींद)।\n2. मॉक रणनीति: बिना किताब/नोट्स के सख्त समय सीमा में हल करें और `Error Log` में गलतियाँ दर्ज करें।\n3. प्रैक्टिकल अभ्यास: 60-मिनट टाइम्ड Word+Excel+PPT सेट से गति बढ़ाएँ।\n4. परीक्षा दिवस वस्तुएँ: एडमिट कार्ड, मूल फोटो आईडी, 2 बॉलपेन, पेंसिल-स्केल, हस्ताक्षरित प्रैक्टिकल फ़ाइल (लैब दिवस पर), पारदर्शी पानी बोतल।\n5. अनुशासन: 30 मिनट पहले पहुँचना, इलेक्ट्रॉनिक उपकरण बाहर रखना और शांत आत्मविश्वास बनाए रखना।',
        en: '1. 7-Day Sprint: Days 1–2 (Ch 1–4), Days 3–4 (Ch 5–8), Day 5 (Ch 9–11), Day 6 (timed 3-hr mock + review), Day 7 (light skim + 7–8 hrs sleep).\n2. Mock Technique: simulate real conditions without notes and record mistakes in an Error Log.\n3. Lab Practice: run a 60-minute timed Word/Excel/PPT drill.\n4. Exam-Day Kit: Admit Card, original Photo ID, spare pens, pencil/ruler, signed practical file, clear water bottle.\n5. Discipline: arrive 30 minutes early and leave phones/smartwatches outside.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'DCA प्रैक्टिकल परीक्षा में सफल होने के प्रमुख नियम और सामान्य बचने योग्य गलतियाँ स्पष्ट कीजिए।',
        en: 'Explain golden rules for excelling in the DCA practical exam and common errors students must avoid.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. फ़ाइल सुरक्षा: शुरू करते ही रोल नंबर फ़ोल्डर बनाएँ और हर 5 मिनट पर `Ctrl + S` दबाएँ।\n2. Excel नियम: हमेशा `=` के साथ सक्रिय फ़ॉर्मूला (`SUM`, `AVERAGE`, `IF`, `VLOOKUP`) उपयोग करें—कभी Hardcoding न करें और `#DIV/0!`/`###` त्रुटियाँ दूर करें।\n3. Word/PPT नियम: स्वच्छ मार्जिन, हेडर/फ़ुटर, उचित अलाइनमेंट और 6×6 नियम का पालन करें।\n4. प्रिंटिंग जाँच: `Ctrl + P` Print Preview में Orientation व `Fit to 1 Page` सत्यापित करें।\n5. अंतिम सत्यापन: समय समाप्त होने से पहले सभी फ़ाइलें बंद कर दोबारा खोलकर जाँचें ताकि कोई फ़ाइल खराब या गलत स्थान पर न रह जाए।',
        en: '1. File Safety: create your Roll Number folder immediately and hit `Ctrl + S` every 5 minutes.\n2. Excel Rules: use live formulas starting with `=` (zero hardcoding) and resolve `#DIV/0!` or `###` errors.\n3. Word/PPT Polish: apply consistent margins, headers/footers, alignment, and 6×6 slide clarity.\n4. Print Check: verify Landscape/Margins and Fit-to-1-Page in Print Preview.\n5. Final Audit: close and reopen every deliverable once before submitting.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'DCA पूरा करने के बाद उपलब्ध करियर अवसर, सरकारी परीक्षा पात्रता, उच्च पाठ्यक्रम और डिजिटल पोर्टफ़ोलियो बनाने की मार्गदर्शिका लिखिए।',
        en: 'Describe career opportunities, government exam pathways, higher studies, and portfolio building after completing DCA.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. एंट्री-लेवल नौकरियाँ: Data Entry Operator (DEO), Computer Operator, Office Assistant, Front Desk, MIS Executive और स्कूल/अस्पताल बिलिंग ऑपरेटर।\n2. सरकारी अवसर: राज्य क्लर्क, CPCT, SSC CHSL/DEO, रेलवे और न्यायालय कंप्यूटर ऑपरेटर भर्तियाँ (30+ WPM टाइपिंग गति सहायक)।\n3. फ्रीलांसिंग: स्थानीय दुकानों व छात्रों के लिए रिज़्यूमे, फ़ॉर्मेटिंग, प्रेजेंटेशन और Excel शीट सेवाएँ।\n4. उच्च अध्ययन/कौशल: ADCA, Tally Prime + GST, Advanced Excel/Power BI, DTP (Photoshop/CorelDRAW), Web Development; स्नातक बाद PGDCA/MCA।\n5. रिज़्यूमे व पोर्टफ़ोलियो: 1–2 पेज ATS-अनुकूल PDF रिज़्यूमे और Google Drive पर 3–4 श्रेष्ठ PDF प्रोजेक्ट सैंपल तैयार रखें।',
        en: '1. Job Roles: DEO, Computer Operator, Office Assistant, Front Desk, MIS Executive, and billing/lab support.\n2. Government Exams: State Clerk, CPCT, SSC CHSL/DEO, Railways, and court typist openings (boosted by 30+ WPM typing).\n3. Freelancing: local document formatting, resume design, slide decks, and spreadsheet setup.\n4. Higher Pathways: ADCA, Tally Prime + GST, Power BI, DTP, Web Development, and PGDCA/MCA after graduation.\n5. Hiring Kit: 1–2 page ATS-friendly PDF resume paired with a Google Drive portfolio of 3–4 polished PDF samples.',
      ),
      marks: 5,
    ),
  ],
);
