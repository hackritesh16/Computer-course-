import '../../../models/course_models.dart';

const Chapter adcaCh11 = Chapter(
  id: 'adca_11',
  courseId: 'adca',
  number: 11,
  title: BilingualText(
    hi: 'पूर्ण वेब और ऑफिस कैपस्टोन प्रोजेक्ट्स',
    en: 'Full Web & Office Capstone Projects',
  ),
  summary: BilingualText(
    hi: 'SDLC व प्रोजेक्ट प्लानिंग, वायरफ़्रेमिंग, फ़ोल्डर संरचना, HTML/CSS/Excel/SQL/Photoshop का एकीकरण, टेस्टिंग व QA, Git वर्ज़न कंट्रोल, README डॉक्यूमेंटेशन और पोर्टफ़ोलियो डिलीवरी।',
    en: 'End-to-end capstone engineering guide covering SDLC planning, wireframing, project folder architecture, integrating HTML/CSS/Excel/SQL/Design assets, testing/QA, Git version control, README documentation, and portfolio delivery.',
  ),
  introduction: BilingualText(
    hi: 'अलग-अलग टूल्स सीखना पहला कदम है, लेकिन वास्तविक नौकरी में उन्हें जोड़कर एक पूर्ण, विश्वसनीय और डिलीवरी-योग्य उत्पाद बनाना असली कौशल है। कैपस्टोन प्रोजेक्ट्स वह सेतु हैं जो कक्षा के अभ्यास को पेशेवर पोर्टफ़ोलियो में बदलते हैं। इस अध्याय में आप सीखेंगे कि किसी व्यावसायिक समस्या को सॉफ्टवेयर डेवलपमेंट लाइफ़ साइकिल (SDLC) के माध्यम से कैसे नियोजित किया जाता है, वायरफ़्रेम व साफ़ फ़ोल्डर संरचना कैसे बनाई जाती है, HTML/CSS, Photoshop ग्राफ़िक्स, Excel डैशबोर्ड और SQL डेटाबेस को एक साथ कैसे जोड़ा जाता है, और Git तथा प्रभावी README डॉक्यूमेंटेशन के साथ प्रोजेक्ट को दुनिया के सामने कैसे प्रस्तुत किया जाता है।',
    en: 'Learning individual tools is only half the journey; industry rewards professionals who combine them into polished, working deliverables. Capstone projects bridge classroom theory and hireable portfolio proof. In this chapter, you will master SDLC project planning, low-fidelity wireframing, maintainable directory structures, cross-tool integration across HTML5/CSS3, Photoshop, Excel, and SQL, systematic QA testing, Git version control, crisp README documentation, and professional portfolio presentation.',
    simpleHi: 'इंटरव्यू में "मुझे HTML, SQL और Excel आता है" बोलने से उतना असर नहीं पड़ता जितना एक चलता हुआ असली प्रोजेक्ट दिखाने से पड़ता है! इस अध्याय में हम सीखेंगे कि एक बिखरे हुए आइडिया को प्रोफेशनल प्रोडक्ट में कैसे बदलें — SDLC प्लानिंग और वायरफ़्रेमिंग से लेकर साफ़ फ़ोल्डर स्ट्रक्चर, QA टेस्टिंग, Git वर्ज़न कंट्रोल और ज़बरदस्त README के साथ अपना पोर्टफ़ोलियो सजाने तक।',
    simpleEn: 'Saying "I know Excel, SQL, and HTML" gets polite nods — showing a working live project gets job offers. In this chapter, you learn how pros actually ship real work from scratch: SDLC planning, quick wireframes, clean folder trees, connecting Photoshop/SQL/Excel/Web together, QA testing, Git commits, and recruiter-ready READMEs.',
  ),
  durationMinutes: 140,
  notes: [
    NoteSection(
      id: 'adca_11_n1',
      tag: BilingualText(hi: 'प्रोजेक्ट नियोजन', en: 'SDLC Planning'),
      heading: BilingualText(
        hi: '1. SDLC और प्रोजेक्ट स्कोप परिभाषित करना',
        en: '1. SDLC Phases & Defining Clear Project Scope',
      ),
      content: BilingualText(
        hi: 'सीधे कोडिंग या डिज़ाइनिंग शुरू करने से प्रोजेक्ट अधूरा रह जाता है। सॉफ्टवेयर डेवलपमेंट लाइफ़ साइकिल (SDLC) छह व्यवस्थित चरण देती है: आवश्यकता विश्लेषण (Requirements), डिज़ाइन, निर्माण (Development), परीक्षण (Testing), तैनाती (Deployment) और रखरखाव (Maintenance)। शुरुआती समय में स्पष्ट "MVP" (Minimum Viable Product) तय करने से Scope Creep रुकता है।',
        en: 'Jumping straight into code or Photoshop without planning leads to missed deadlines and tangled files. The Software Development Life Cycle (SDLC) organizes delivery across six phases: Requirements, Design, Development, Testing, Deployment, and Maintenance. Locking an achievable Minimum Viable Product (MVP) prevents uncontrolled scope creep.',
        simpleHi: 'बिना प्लान बनाए सीधे कोड या Photoshop खोलने से 90% प्रोजेक्ट आधे में दम तोड़ देते हैं! SDLC बस एक समझदार रोडमैप है: पहले ज़रूरतें लिखो → नक्शा बनाओ → बनाओ → टेस्ट करो → लाइव करो → संभालो। और सबसे ज़रूरी ट्रिक: शुरुआत में छोटा MVP (सबसे काम का पहला वर्ज़न) लॉक कर लीजिए — बीच में "चलो ये फ़ीचर भी जोड़ देते हैं" वाला Scope Creep प्रोजेक्ट की जान ले लेता है!',
        simpleEn: 'Opening VS Code or Photoshop before writing a plan is why most student projects stall halfway. SDLC keeps you grounded in six calm steps: Requirements -> Design -> Build -> Test -> Deploy -> Maintain. Lock down a lean MVP (version 1.0 that truly works) early so endless "oh let\'s add one more feature" scope creep never derails your deadline.',
      ),
      keyPoints: [
        BilingualText(hi: 'Scope Document में लिखें: प्रोजेक्ट क्या करेगा (In-Scope) और क्या अभी नहीं करेगा (Out-of-Scope)।', en: 'Document explicitly what is In-Scope versus Out-of-Scope for version 1.0.'),
        BilingualText(hi: 'SMART लक्ष्य रखें: स्पष्ट, मापने योग्य और समय-सीमा में बँधे माइलस्टोन।', en: 'Break work into measurable weekly milestones with realistic buffer time.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n2',
      tag: BilingualText(hi: 'यूज़र एक्सपीरियंस', en: 'Wireframing'),
      heading: BilingualText(
        hi: '2. वायरफ़्रेमिंग (Wireframing) और यूज़र फ़्लो मैपिंग',
        en: '2. Low-Fidelity Wireframing & User Flow Design',
      ),
      content: BilingualText(
        hi: 'वायरफ़्रेम किसी वेबसाइट या डैशबोर्ड का सरल कंकाल (ब्लूप्रिंट) होता है, जिसे कागज़, Figma या ड्रॉइंग टूल पर बिना रंग-फ़ोटो लगाए बनाया जाता है। इससे पहले से स्पष्ट हो जाता है कि नेविगेशन बार, हीरो सेक्शन, टेबल, फ़िल्टर और कॉल-टू-एक्शन बटन कहाँ होंगे। कागज़ पर बदलाव करने में 30 सेकंड लगते हैं, जबकि कोड के बाद घंटों।',
        en: 'A wireframe is a stripped-back structural blueprint sketched on paper or tools like Figma before selecting colors or images. Mapping navigation bars, KPI cards, tables, and CTAs upfront validates usability in minutes rather than wasting hours refactoring HTML/CSS later.',
        simpleHi: 'रंग और फ़ॉन्ट चुनने से पहले कागज़ पर 10 मिनट का पेंसिल स्केच बना लीजिए — वही Wireframe है! सोचिए कहाँ मेन्यू होगा, कहाँ बटन और कहाँ टेबल। कागज़ पर बॉक्स मिटाकर दोबारा बनाने में 30 सेकंड लगते हैं; पर HTML/CSS लिख देने के बाद लेआउट बदलने में पूरे 4 घंटे लग जाते हैं!',
        simpleEn: 'Before picking pretty fonts or shadows, spend 10 minutes sketching boxes on paper — that is a Wireframe. Deciding where the navbar, filters, and CTA live on paper takes 30 seconds to erase and improve; changing your mind after coding CSS takes hours.',
      ),
      keyPoints: [
        BilingualText(hi: 'हमेशा Mobile-First वायरफ़्रेम से शुरू करें फिर Tablet और Desktop लेआउट बढ़ाएँ।', en: 'Sketch mobile layouts first to prioritize essential content before expanding to desktop grids.'),
        BilingualText(hi: 'मुख्य यूज़र यात्रा (जैसे Search -> View Detail -> Submit Form) में न्यूनतम क्लिक रखें।', en: 'Keep core user journeys short and obvious with clear visual call-to-action labels.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n3',
      tag: BilingualText(hi: 'आर्किटेक्चर', en: 'Folder Tree'),
      heading: BilingualText(
        hi: '3. पेशेवर फ़ोल्डर संरचना और नामकरण नियम',
        en: '3. Maintainable Project Folder Structure & Naming Rules',
      ),
      content: BilingualText(
        hi: 'एक ही फ़ोल्डर में `final.html`, `final2_new.html`, `img1.png` और `db.sql` भर देने से टीम या क्लाइंट प्रोजेक्ट समझ नहीं पाते। उद्योग में साफ़ श्रेणीबद्ध फ़ोल्डर संरचना, छोटे अक्षर (lowercase), बिना स्पेस के नाम (kebab-case या snake_case) और रिलेटिव पाथ (`./assets/img/logo.webp`) उपयोग किए जाते हैं।',
        en: 'Dumping files named final_v2_new.html and untitled1.png into one directory breaks maintainability and relative links on Linux hosting servers. Always enforce clean subfolders, lowercase names, hyphens/underscores instead of spaces, and predictable relative paths.',
        simpleHi: 'हम सबने कभी न कभी final_final_pakka2.html जैसी फ़ाइलें बनाई हैं! पर असली कंपनियों में सीनियर डेवलपर आपका GitHub फ़ोल्डर खोलते ही समझ जाते हैं कि आप प्रो हैं या नहीं। assets/, data/, design/, docs/ जैसे साफ़ सब-फ़ोल्डर रखिए, फ़ाइल के नाम छोटे अक्षरों में बिना स्पेस के लिखिए (hero-banner.webp), ताकि Linux सर्वर पर एक भी लिंक न टूटे!',
        simpleEn: 'We have all been guilty of final_FINAL_v2.html once! Yet hiring managers judge craftsmanship within seconds of opening your folder tree. Separate assets/, data/, design/, and docs/, keep filenames lowercase with hyphens (hero-banner.webp), and avoid spaces so Linux hosting servers never throw surprise 404 errors.',
      ),
      codeSnippet: '''institute-capstone/
├── index.html
├── pages/
│   ├── courses.html
│   └── contact.html
├── assets/
│   ├── css/style.css
│   ├── js/app.js
│   └── images/hero-banner.webp
├── data/
│   ├── schema.sql
│   ├── seed_data.sql
│   └── fee_dashboard.xlsx
├── design/
│   └── banner-master.psd
├── docs/
│   └── wireframe.pdf
├── .gitignore
└── README.md''',
    ),
    NoteSection(
      id: 'adca_11_n4',
      tag: BilingualText(hi: 'एकीकरण', en: 'Integration'),
      heading: BilingualText(
        hi: '4. मल्टी-टूल एकीकरण: HTML/CSS + Photoshop + Excel + SQL',
        en: '4. Cross-Tool Integration: Web, Design, Office & SQL',
      ),
      content: BilingualText(
        hi: 'ADCA की वास्तविक ताकत विभिन्न विषयों को एक साथ जोड़ने में है। उदाहरण के लिए एक कंप्यूटर संस्थान कैपस्टोन में: Photoshop से हल्का WebP बैनर व लोगो तैयार होता है; SQL में नॉर्मलाइज़्ड छात्र/कोर्स/शुल्क डेटाबेस बनता है; उसी CSV एक्सपोर्ट से Excel में डायनामिक PivotTable KPI डैशबोर्ड तैयार होता है; और HTML5/CSS3 में एक रिस्पॉन्सिव वेबसाइट सबको जोड़कर प्रस्तुत करती है।',
        en: 'True ADCA mastery appears when disciplines interlock: Photoshop produces crisp WebP banners and brand assets; SQL models normalized student, batch, and fee records; exported CSVs feed automated Excel PivotTable/XLOOKUP executive dashboards; and semantic HTML5/CSS3 wraps the public web portal cleanly.',
        simpleHi: 'यहीं ADCA का असली पावरहाउस दिखता है — अलग-अलग सीखे सभी टूल्स को एक टीम की तरह काम पर लगाना! सोचिए एक कंप्यूटर कोचिंग का पूर्ण प्रोजेक्ट: Photoshop से हल्का बैनर → SQL में साफ़-सुथरा डेटाबेस → उसी डेटा से Excel का स्मार्ट KPI डैशबोर्ड → और HTML5/CSS3 में एक चमकती रिस्पॉन्सिव वेबसाइट। अब इसे देखकर कोई भी इंटरव्यूअर तुरंत इंप्रेस हो जाएगा!',
        simpleEn: 'This is where ADCA stops feeling like separate subjects and becomes a real superpower. Picture one cohesive institute project: Photoshop creates crisp lightweight WebP visuals -> SQL holds normalized student and fee tables -> exported CSVs drive live Excel KPI dashboards -> and HTML5/CSS3 wraps it into a responsive web portal. Recruiters love seeing pieces work together!',
      ),
      keyPoints: [
        BilingualText(hi: 'इमेज वेब पर लगाने से पहले WebP/PNG में संपीड़ित कर 200KB के भीतर रखें।', en: 'Compress web-exported Photoshop assets under 200KB with descriptive alt attributes.'),
        BilingualText(hi: 'SQL आउटपुट को UTF-8 CSV के रूप में एक्सपोर्ट करके Excel में साफ़ रिफ्रेशेबल तालिका बनाएँ।', en: 'Export SQL query outputs as clean UTF-8 CSV files feeding refreshable Excel dashboards.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n5',
      tag: BilingualText(hi: 'डेटा प्रवाह', en: 'Data Quality'),
      heading: BilingualText(
        hi: '5. डेटा वैलिडेशन और स्थिर रिपोर्टिंग पाइपलाइन',
        en: '5. End-to-End Data Hygiene & Reconciliation',
      ),
      content: BilingualText(
        hi: 'जब डेटाबेस, Tally/Excel और वेब डैशबोर्ड अलग-अलग चलें, तो सबसे बड़ा जोखिम आँकड़ों का बेमेल (Mismatch) होना है। इसलिए हर रिपोर्टिंग चरण में "Reconciliation Check" रखें: जैसे SQL की SUM(fee_paid) राशि Excel डैशबोर्ड के कुल राजस्व और Tally वाउचर योग के बिल्कुल बराबर होनी चाहिए।',
        en: 'Whenever data moves across SQL, Excel, Tally, and HTML reporting layers, mismatches erode stakeholder trust. Build explicit reconciliation checks confirming that total records, fee revenue, and pending balances match identically across every output format.',
        simpleHi: 'सोचिए बॉस को SQL रिपोर्ट में कुल कमाई ₹5,00,000 दिखे और Excel डैशबोर्ड में ₹4,85,000 — पूरा भरोसा एक सेकंड में टूट जाएगा! इसीलिए प्रोफेशनल हमेशा Reconciliation Check करते हैं: एक ही तारीख़ फ़ॉर्मेट (YYYY-MM-DD) रखो, डुप्लिकेट हटाओ, और हर जगह का टोटल मिलान करो ताकि एक पैसे का भी अंतर न रहे।',
        simpleEn: 'Nothing loses a manager\'s trust faster than your SQL query showing ₹5,00,000 while your Excel dashboard shows ₹4,85,000! Build a quick Reconciliation Check every time data moves between tools: standardize dates as YYYY-MM-DD, trim stray spaces, deduplicate keys, and verify grand totals match to the exact rupee.',
      ),
      keyPoints: [
        BilingualText(hi: 'तारीख़ हमेशा अंतरराष्ट्रीय ISO मानक YYYY-MM-DD में रखें ताकि सॉर्टिंग व Excel/SQL में त्रुटि न हो।', en: 'Standardize exported dates in ISO format (YYYY-MM-DD) to eliminate locale ambiguity.'),
        BilingualText(hi: 'अतिरिक्त स्पेस, डुप्लिकेट ईमेल और नकारात्मक शुल्क मान पहले ही जाँचें।', en: 'Sanitize trailing whitespace, duplicate keys, and negative currency entries before loading.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n6',
      tag: BilingualText(hi: 'गुणवत्ता जाँच', en: 'Testing / QA'),
      heading: BilingualText(
        hi: '6. टेस्टिंग और QA चेकलिस्ट (Quality Assurance)',
        en: '6. Systematic Testing & QA Verification Checklist',
      ),
      content: BilingualText(
        hi: 'प्रोजेक्ट डिलीवर करने से पहले स्वयं ही एक सख्त उपयोगकर्ता बनकर उसकी जाँच करें। मुख्य परीक्षण श्रेणियाँ हैं: Functional Testing (हर लिंक, बटन, फ़ॉर्म और SQL क्वेरी सही चले), Responsive Testing (360px मोबाइल से 1440px डेस्कटॉप तक लेआउट न टूटे), Cross-Browser जाँच, Performance (पेज लोड गति) और Accessibility (रंग कंट्रास्ट व कीबोर्ड नेविगेशन)।',
        en: 'Never ship an untested capstone. Act as an adversarial end user across five QA pillars: Functional testing (links, forms, SQL queries, Excel formulas), Responsive layout checks (360px mobile to 1440px desktop), Cross-browser consistency, Performance auditing (image weights), and Accessibility (contrast, alt text, keyboard tab order).',
        simpleHi: 'डेमो से ठीक पहले प्रोजेक्ट को अपने सबसे बड़े आलोचक की तरह टेस्ट करिए — वरना पहला ही बग क्लाइंट या परीक्षक के सामने फूटेगा! Browser DevTools (F12) खोलकर मोबाइल साइज़ पर लेआउट चेक करिए, हर लिंक व बटन दबाकर देखिए, भारी फ़ोटो हल्की करिए और हर छोटी गलती एक Issue Log में लिखकर बारी-बारी ठीक करिए।',
        simpleEn: 'Test your own work like a tough critic before anyone else touches it — bugs love hiding until demo day! Pop open DevTools (F12) to check mobile screens, click every single link and form, verify formula totals, check image weights, and log every bug until your QA checklist is green.',
      ),
      keyPoints: [
        BilingualText(hi: 'Chrome DevTools (F12) → Device Toolbar से विभिन्न स्क्रीन आकार तुरंत टेस्ट करें।', en: 'Use Browser DevTools (F12) device emulation to test mobile overflow and touch targets.'),
        BilingualText(hi: 'हर पाए गए बग को Issue Log तालिका (Severity: High/Medium/Low) में लिखकर ठीक करें।', en: 'Track discovered defects in a lightweight QA log with severity and verification status.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n7',
      tag: BilingualText(hi: 'वर्ज़न कंट्रोल', en: 'Git Basics'),
      heading: BilingualText(
        hi: '7. Git और GitHub से सुरक्षित वर्ज़न कंट्रोल',
        en: '7. Git Version Control & Safe Collaboration',
      ),
      content: BilingualText(
        hi: 'Git आपके कोड व दस्तावेज़ों की समय-यात्रा मशीन है। `project_final_v3_REAL.zip` जैसी कॉपियाँ बनाने की बजाय हर सार्थक सुधार को छोटे स्पष्ट Commit संदेश के साथ सहेजें। GitHub/GitLab रिपॉज़िटरी आपके काम का लाइव ऑनलाइन प्रमाण बनती है जिसे भर्तीकर्ता सीधे जाँच सकते हैं।',
        en: 'Git replaces chaotic zip copies like final_v3_REAL.zip with a verifiable timeline of atomic commits. Hosting repositories on GitHub lets recruiters inspect your SQL schemas, HTML/CSS craftsmanship, commit discipline, and documentation directly.',
        simpleHi: 'Git को अपने कोड की टाइम-मशीन समझिए — कभी कुछ टूट जाए तो सेकंड भर में पुराने सही वर्ज़न पर वापस! रोज़ाना ZIP फ़ाइलों का कचरा बनाने की बजाय छोटे-छोटे साफ़ Commits के साथ GitHub पर सेव करें। बस एक गांठ बाँध लीजिए: पासवर्ड, निजी डेटा या .env फ़ाइलें गलती से भी पब्लिक GitHub पर अपलोड मत करिए (.gitignore में डालें)!',
        simpleEn: 'Git is basically a time machine for your project — mess something up today and jump right back to yesterday\'s working version. Skip messy zip folders and push crisp, meaningful commits to GitHub where recruiters can see your craft. One golden rule: always put passwords and .env secrets inside .gitignore so they never hit a public repo!',
      ),
      codeSnippet: '''git init
git status
git add .
git commit -m "feat: add responsive courses page and 3NF schema"
git branch -M main
git remote add origin https://github.com/username/adca-capstone.git
git push -u origin main''',
      keyPoints: [
        BilingualText(hi: '`.gitignore` में अस्थायी फ़ाइलें, बड़े अनकंप्रेस्ड बैकअप और पासवर्ड/`.env` फ़ाइलें हमेशा जोड़ें।', en: 'Use .gitignore to exclude temporary files, large raw dumps, and secret .env credentials.'),
        BilingualText(hi: 'कभी भी डेटाबेस पासवर्ड या निजी API कुंजी को पब्लिक GitHub पर Commit न करें!', en: 'Never commit real passwords, customer personal data, or secret API keys to public repos.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n8',
      tag: BilingualText(hi: 'ब्रांचिंग', en: 'Git Branches'),
      heading: BilingualText(
        hi: '8. Git ब्रांचिंग और सुरक्षित रोलबैक रणनीति',
        en: '8. Feature Branches, Pull Requests & Safe Recovery',
      ),
      content: BilingualText(
        hi: 'मुख्य `main` ब्रांच को हमेशा स्थिर व कार्यशील रखें। नया फ़ीचर जोड़ने या बग ठीक करने से पहले अलग ब्रांच (जैसे `git checkout -b fix/nav-menu`) बनाएँ। काम पूरा व टेस्ट होने के बाद ही उसे मुख्य ब्रांच में Merge करें ताकि गलती होने पर मुख्य प्रोजेक्ट सुरक्षित रहे।',
        en: 'Keep the main branch green and deployable at all times. Create dedicated feature or fix branches (git checkout -b feat/fee-report) for isolated changes, test thoroughly, and merge cleanly via Pull Requests.',
        simpleHi: 'main ब्रांच को अपनी चलती हुई दुकान समझिए — वहाँ सीधे तोड़फोड़ नहीं करते! नया बदलाव हमेशा एक अलग Branch (जैसे fix/nav-menu) बनाकर टेस्ट करिए; जब सब परफेक्ट चले तभी उसे main में Merge कीजिए। इससे आपका लाइव प्रोजेक्ट कभी अधूरे प्रयोग की वजह से क्रैश नहीं होगा।',
        simpleEn: 'Treat main like your live storefront — never tear out walls while customers are inside! Whenever you add a feature or chase a bug, hop onto a side branch (git checkout -b feat/fee-report), test until rock solid, and merge cleanly back into main.',
      ),
      keyPoints: [
        BilingualText(hi: 'अर्थपूर्ण Commit उपसर्ग: `feat:`, `fix:`, `docs:`, `style:`, `refactor:`।', en: 'Follow conventional commit prefixes: feat:, fix:, docs:, style:, refactor:.'),
        BilingualText(hi: '`git log --oneline` से प्रोजेक्ट का पूरा विकास इतिहास सेकंड भर में देखें।', en: 'Inspect concise commit history anytime with git log --oneline.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n9',
      tag: BilingualText(hi: 'डॉक्यूमेंटेशन', en: 'README'),
      heading: BilingualText(
        hi: '9. प्रभावी README.md और तकनीकी डॉक्यूमेंटेशन',
        en: '9. Writing a Recruiter-Ready README.md',
      ),
      content: BilingualText(
        hi: 'शानदार प्रोजेक्ट भी बिना README के अधूरा माना जाता है। एक मजबूत `README.md` पाठक को 30 सेकंड में बताता है कि प्रोजेक्ट कौन-सी समस्या हल करता है, किन तकनीकों का उपयोग हुआ, प्रमुख स्क्रीनशॉट कैसे दिखते हैं, इसे लोकली कैसे चलाएँ और भविष्य में क्या सुधार जोड़े जा सकते हैं।',
        en: 'An undocumented repository looks unfinished to hiring managers. A crisp README.md explains in 30 seconds what problem the project solves, lists the tech stack, embeds clean screenshots, documents exact setup commands, and outlines future roadmap ideas.',
        simpleHi: 'भर्तीकर्ता के पास आपका पूरा कोड पढ़ने के लिए 20 मिनट नहीं होते — वह पहले 30 सेकंड में आपका README.md देखता है! इसलिए इसे अपने प्रोजेक्ट का स्मार्ट विज़िटिंग कार्ड बनाइए: 2 लाइन में समस्या और हल, चमकते स्क्रीनशॉट, प्रयुक्त टूल्स, और इसे चलाने के आसान स्टेप्स।',
        simpleEn: 'Recruiters don\'t have 20 minutes to dig through folders — they spend 30 seconds scanning your README.md. Make it your project\'s storefront: crisp 2-line pitch, clean screenshots, tech stack used, and exact commands to run it locally.',
      ),
      steps: [
        BilingualText(hi: 'शीर्षक और 2-वाक्य प्रोजेक्ट सारांश (कौन-सी वास्तविक समस्या हल हुई)।', en: 'Clear title and crisp 2-sentence problem/solution elevator pitch.'),
        BilingualText(hi: 'मुख्य फ़ीचर्स सूची और लाइव डेमो / स्क्रीनशॉट गैलरी।', en: 'Bullet list of core features plus crisp desktop/mobile screenshots.'),
        BilingualText(hi: 'फ़ोल्डर संरचना और प्रयुक्त टेक्नोलॉजी स्टैक (HTML5, CSS3, SQL, Excel, Photoshop)।', en: 'Directory tree overview and tech stack badges/list.'),
        BilingualText(hi: 'स्टेप-बाई-स्टेप रन करने के निर्देश (जैसे schema.sql + seed_data.sql कैसे लोड करें)।', en: 'Reproducible local setup instructions including SQL script import order.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n10',
      tag: BilingualText(hi: 'तैनाती', en: 'Deployment'),
      heading: BilingualText(
        hi: '10. लाइव डिप्लॉयमेंट और सुरक्षित हैंडओवर',
        en: '10. Publishing Static Web Sites & Client Handover',
      ),
      content: BilingualText(
        hi: 'स्टैटिक वेब कैपस्टोन को GitHub Pages, Netlify या Cloudflare Pages पर निःशुल्क HTTPS लिंक सहित लाइव किया जा सकता है। क्लाइंट को प्रोजेक्ट सौंपते समय एक ज़िप आर्काइव के बजाय स्पष्ट हैंडओवर पैक दें जिसमें लाइव लिंक, Git रिपॉज़िटरी, मास्टर PSD/Excel फ़ाइलें, SQL स्क्रिप्ट्स और 1-पेज यूज़र मैनुअल शामिल हो।',
        en: 'Publish HTML/CSS capstone frontends effortlessly over free HTTPS using GitHub Pages, Netlify, or Cloudflare Pages. For client handovers, bundle organized source archives, live URLs, credentials guidance (sent securely outside public repos), and a concise 1-page operations guide.',
        simpleHi: 'अपने लैपटॉप में बंद वेबसाइट किसी काम की नहीं — उसे GitHub Pages, Netlify या Cloudflare Pages पर बिल्कुल फ्री में लाइव HTTPS लिंक के साथ डालिए! बस अपलोड के बाद हर फ़ोटो ज़रूर चेक कर लेना, क्योंकि Linux सर्वर पर Logo.PNG और logo.png दो अलग फ़ाइलें मानी जाती हैं!',
        simpleEn: 'A website trapped on your laptop impresses nobody — ship it free over HTTPS using GitHub Pages, Netlify, or Cloudflare Pages! One tiny check that saves huge embarrassment: click every image after deploying, because Linux servers treat Logo.PNG and logo.png as totally different files.',
      ),
      keyPoints: [
        BilingualText(hi: 'लाइव अपलोड के बाद हर छवि व पेज लिंक पुनः जाँचें (Linux सर्वर case-sensitive होते हैं!)।', en: 'Verify every link after hosting — Linux servers treat Logo.PNG and logo.png as different files!'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n11',
      tag: BilingualText(hi: 'प्रेज़ेंटेशन', en: 'Demo Pitch'),
      heading: BilingualText(
        hi: '11. लाइव प्रोजेक्ट डेमो और वाइवा प्रस्तुति कौशल',
        en: '11. Presenting Your Capstone Demo & Viva Defense',
      ),
      content: BilingualText(
        hi: 'साक्षात्कार या अंतिम परीक्षा में आपका डेमो 3 से 5 मिनट का होना चाहिए। कोड की हर लाइन पढ़ने के बजाय समस्या → आपका आर्किटेक्चर → मुख्य स्क्रीन व SQL क्वेरी परिणाम → आपने क्या चुनौती हल की, इस कथा-क्रम (Storytelling) में प्रस्तुत करें। इंटरनेट धोखा दे तो ऑफ़लाइन स्क्रीनशॉट/वीडियो बैकअप तैयार रखें।',
        en: 'Great capstone demos run 3–5 focused minutes. Rather than reading code line-by-line, present a compelling story: real-world problem -> design/architecture diagram -> live feature walkthrough -> one tricky bug solved -> measurable outcome. Always keep offline screenshots or a short screen recording ready in case Wi-Fi drops.',
        simpleHi: 'इंटरव्यू या वाइवा में लाइन-बाय-लाइन कोड पढ़ना सबसे बोरिंग तरीका है! इसकी जगह 3–5 मिनट की दमदार कहानी सुनाइए: "ये असली दिक्कत थी → मैंने ऐसा डिज़ाइन चुना → देखिए लाइव काम → एक मज़ेदार बग ऐसे फिक्स किया।" और हाँ, हमेशा एक ऑफ़लाइन वीडियो/स्क्रीनशॉट बैकअप रखिए ताकि ऐन वक्त पर Wi-Fi धोखा दे तो आप आराम से मुस्कुराते रहें!',
        simpleEn: 'Never read code line by line during a demo — nobody enjoys that. Tell a crisp 3–5 minute story instead: real problem -> smart design choice -> live walkthrough -> one tricky bug you crushed -> clear result. Always keep offline screenshots or a short recording handy in case Wi-Fi bails on you mid-pitch!',
      ),
      keyPoints: [
        BilingualText(hi: 'प्रत्येक डिज़ाइन निर्णय का "क्यों" (जैसे SQL में 3NF क्यों चुना) समझाने को तैयार रहें।', en: 'Be ready to defend trade-offs: why 3NF, why WebP, why CSS Grid over fixed tables.'),
      ],
    ),
    NoteSection(
      id: 'adca_11_n12',
      tag: BilingualText(hi: 'पोर्टफ़ोलियो', en: 'Portfolio'),
      heading: BilingualText(
        hi: '12. केस स्टडी पोर्टफ़ोलियो निर्माण',
        en: '12. Turning Capstones into High-Impact Case Studies',
      ),
      content: BilingualText(
        hi: 'साधारण प्रोजेक्ट सूची से बेहतर 3 गहरी "केस स्टडीज़" हैं: एक वेब + SQL पूर्ण पोर्टल, एक Excel/Tally व्यवसाय विश्लेषण डैशबोर्ड, और एक Photoshop ब्रांडिंग किट। प्रत्येक केस स्टडी में स्पष्ट Role, प्रयुक्त टूल्स, पहले बनाम बाद का सुधार (Before/After), और GitHub/लाइव लिंक जोड़ें।',
        en: 'Three deeply documented case studies beat ten trivial demos. Showcase variety across ADCA pillars: (1) a responsive Web + SQL portal, (2) an automated Excel/Tally business dashboard, and (3) a print/digital brand design pack. Highlight context, role, tools, visual proof, and live links.',
        simpleHi: '10 आधे-अधूरे छोटे डेमो से हज़ार गुना बेहतर हैं 3 दमदार Case Studies — एक Web + SQL पोर्टल, एक Excel/Tally डैशबोर्ड, और एक Photoshop ब्रांड किट। हर केस स्टडी में Before/After अंतर और लाइव लिंक दिखाइए। बस किसी असली ग्राहक या संस्थान का असली फ़ोन नंबर व पैसे की डिटेल पब्लिक पोर्टफ़ोलियो में डालने से पहले बदलकर नकली (anonymized) कर दीजिए!',
        simpleEn: 'Three polished Case Studies crush ten tiny half-finished demos: one Web + SQL portal, one automated Excel/Tally dashboard, and one Photoshop brand kit. Show the before-and-after impact plus live links — just remember to swap out any real customer names, phone numbers, or financials before publishing publicly!',
      ),
      keyPoints: [
        BilingualText(hi: 'क्लाइंट/संस्थान का संवेदनशील वास्तविक डेटा दिखाने से पहले हमेशा anonymize (नाम/फ़ोन बदलें) करें।', en: 'Always anonymize real customer names, phone numbers, and financials inside public portfolio samples.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'SDLC (सॉफ्टवेयर डेवलपमेंट लाइफ़ साइकिल)', en: 'SDLC'),
      definition: BilingualText(hi: 'विचार व आवश्यकताओं से लेकर डिज़ाइन, निर्माण, परीक्षण, तैनाती और रखरखाव तक की संरचित प्रक्रिया।', en: 'Structured framework guiding software creation from requirements through design, build, test, deploy, and maintenance.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'MVP (Minimum Viable Product)', en: 'MVP'),
      definition: BilingualText(hi: 'किसी प्रोजेक्ट का वह पहला कार्यशील संस्करण जिसमें केवल सबसे आवश्यक मुख्य सुविधाएँ शामिल हों।', en: 'The leanest functional version of a product delivering core user value for fast feedback.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Scope Creep', en: 'Scope Creep'),
      definition: BilingualText(hi: 'समय या बजट बढ़ाए बिना प्रोजेक्ट के दौरान अनियंत्रित रूप से नए फ़ीचर्स जोड़ते जाना।', en: 'Uncontrolled expansion of project features mid-build without adjusting timeline or resources.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वायरफ़्रेम (Wireframe)', en: 'Wireframe'),
      definition: BilingualText(hi: 'रंग व चित्रों से पहले बनाया गया पेज संरचना और तत्वों के स्थान का सरल ब्लूप्रिंट।', en: 'Low-fidelity skeletal layout blueprint mapping navigation, content blocks, and CTAs before visual styling.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Case-Sensitive पाथ', en: 'Case-Sensitive Path'),
      definition: BilingualText(hi: 'Linux वेब सर्वर पर `Logo.png` और `logo.png` को दो अलग-अलग फ़ाइलें माना जाना।', en: 'Filesystem rule on Linux hosts where uppercase and lowercase letters refer to distinct files.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Reconciliation (मिलान जाँच)', en: 'Data Reconciliation'),
      definition: BilingualText(hi: 'दो अलग प्रणालियों (जैसे SQL और Excel) के कुल योग व रिकॉर्ड संख्याओं के बिल्कुल बराबर होने की पुष्टि।', en: 'Cross-verifying totals and record counts across SQL, Excel, and reports to confirm zero discrepancy.'),
    ),
    TermDefinition(
      term: BilingualText(hi: '.gitignore फ़ाइल', en: '.gitignore'),
      definition: BilingualText(hi: 'Git को बताने वाली सूची कि कौन-सी अस्थायी, बड़ी या गोपनीय फ़ाइलें रिपॉज़िटरी में ट्रैक नहीं करनी हैं।', en: 'Text configuration listing patterns of temporary, build, or secret files excluded from Git commits.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'QA (Quality Assurance)', en: 'Quality Assurance (QA)'),
      definition: BilingualText(hi: 'डिलीवरी से पहले त्रुटियों को रोकने व पकड़ने के लिए बनाई गई व्यवस्थित जाँच प्रक्रिया।', en: 'Systematic inspection and testing process ensuring deliverables meet functional, visual, and security standards.'),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'प्रोजेक्ट डेटा/कोड स्टोरेज: ZIP फ़ाइलें बनाम Git/GitHub', en: 'Ad-Hoc ZIP Backups vs Git Version Control'),
      headers: [
        BilingualText(hi: 'मापदंड', en: 'Criteria'),
        BilingualText(hi: 'ZIP फ़ोल्डर कॉपी', en: 'Manual ZIP Copies'),
        BilingualText(hi: 'Git + GitHub', en: 'Git + GitHub'),
      ],
      rows: [
        [
          BilingualText(hi: 'बदलाव का इतिहास', en: 'Change History'),
          BilingualText(hi: 'अस्पष्ट (`final_v3_new.zip`)', en: 'Messy (final_v3_new.zip)'),
          BilingualText(hi: 'सटीक लाइन-बाय-लाइन इतिहास', en: 'Exact diff + commit messages'),
        ],
        [
          BilingualText(hi: 'टीम सहयोग', en: 'Team Collaboration'),
          BilingualText(hi: 'फ़ाइलें ओवरराइट होने का उच्च जोखिम', en: 'High risk of overwrites'),
          BilingualText(hi: 'सुरक्षित ब्रांचेज़ और Pull Requests', en: 'Isolated branches & PR reviews'),
        ],
        [
          BilingualText(hi: 'भर्तीकर्ता प्रभाव', en: 'Recruiter Visibility'),
          BilingualText(hi: 'शून्य दृश्य प्रमाण', en: 'Hidden on local PC'),
          BilingualText(hi: 'लाइव पोर्टफ़ोलियो व लिंक प्रमाण', en: 'Public verifiable proof of work'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'कैपस्टोन टेस्टिंग प्रकार मैट्रिक्स', en: 'Capstone QA Testing Matrix'),
      headers: [
        BilingualText(hi: 'टेस्ट प्रकार', en: 'Test Type'),
        BilingualText(hi: 'क्या जाँचता है', en: 'What It Verifies'),
        BilingualText(hi: 'प्रमुख टूल', en: 'Typical Tool'),
      ],
      rows: [
        [
          BilingualText(hi: 'Functional', en: 'Functional'),
          BilingualText(hi: 'लिंक्स, फ़ॉर्म, SQL क्वेरी व Excel फ़ॉर्मूले', en: 'Links, forms, SQL queries, Excel formulas'),
          BilingualText(hi: 'Browser + SQL Client', en: 'Browser + SQL Client'),
        ],
        [
          BilingualText(hi: 'Responsive', en: 'Responsive'),
          BilingualText(hi: '360px मोबाइल से 1440px डेस्कटॉप लेआउट', en: '360px mobile to 1440px desktop fit'),
          BilingualText(hi: 'Chrome DevTools (F12)', en: 'Chrome DevTools (F12)'),
        ],
        [
          BilingualText(hi: 'Performance', en: 'Performance'),
          BilingualText(hi: 'छवि भार (<200KB) व लोड गति', en: 'Image weights (<200KB) & load speed'),
          BilingualText(hi: 'Lighthouse Audit', en: 'Lighthouse Audit'),
        ],
        [
          BilingualText(hi: 'Accessibility', en: 'Accessibility'),
          BilingualText(hi: 'alt टेक्स्ट, कंट्रास्ट व कीबोर्ड टैब क्रम', en: 'Alt text, color contrast, keyboard focus'),
          BilingualText(hi: 'WAVE / Lighthouse', en: 'WAVE / Lighthouse'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'ADCA एकीकृत कैपस्टोन आर्किटेक्चर', en: 'Integrated ADCA Capstone Architecture'),
      ascii: '''[ Photoshop Brand Kit ] --(WebP / PNG)--> +------------------------+
                                          |  Responsive Web Portal |
[ SQL 3NF Database ] --(schema + CSV)---> |  (HTML5 + CSS3 + JS)   |
         |                                +------------------------+
         v                                            |
[ Excel KPI Dashboard ] <---(Reconcile)---> [ GitHub Repo + README ]
(Pivot / XLOOKUP / Charts)                  (Live HTTPS Deployment)''',
      caption: BilingualText(
        hi: 'एक पेशेवर कैपस्टोन प्रोजेक्ट डिज़ाइन, डेटाबेस, ऑफिस विश्लेषण और वेब डिलीवरी को एक श्रृंखला में जोड़ता है।',
        en: 'A standout capstone unifies brand design, normalized SQL data, Excel analytics, web presentation, and GitHub deployment.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'SDLC कैपस्टोन निष्पादन पाइपलाइन', en: 'End-to-End Capstone Execution Lifecycle'),
      ascii: '''[1. Plan & Scope] -> [2. Wireframe] -> [3. Build (Web/SQL/Excel)]
                                                |
[6. Portfolio Demo] <- [5. Git & Deploy] <- [4. QA & Reconcile]''',
      caption: BilingualText(
        hi: 'हर चरण की पूर्णता जाँचकर ही अगले चरण पर आगे बढ़ें ताकि अंतिम समय की अफ़रातफ़री न हो।',
        en: 'Completing each phase gate sequentially eliminates rushed last-minute rework and broken links.',
      ),
    ),
  ],
  summaryPoints: [
    BilingualText(hi: 'निर्माण शुरू करने से पहले स्पष्ट MVP स्कोप और कागज़/Figma वायरफ़्रेम तैयार करें।', en: 'Lock an achievable MVP scope and low-fidelity wireframe before opening code or design tools.'),
    BilingualText(hi: 'छोटे अक्षरों, बिना स्पेस और साफ़ सब-फ़ोल्डरों (`assets/`, `data/`, `docs/`) वाली संरचना रखें।', en: 'Enforce lowercase, space-free filenames and tidy subfolders so relative paths never break on servers.'),
    BilingualText(hi: 'Photoshop, SQL, Excel और HTML/CSS को जोड़कर एक वास्तविक व्यावसायिक समाधान बनाएँ।', en: 'Integrate Web, SQL, Excel, and Photoshop deliverables into one cohesive business workflow.'),
    BilingualText(hi: 'SQL और Excel के कुल योग का हमेशा मिलान (Reconciliation) करें।', en: 'Always reconcile totals, counts, and ISO dates across SQL exports and Excel dashboards.'),
    BilingualText(hi: 'Functional, Responsive, Cross-Browser और Accessibility परीक्षण के बिना प्रोजेक्ट न सौंपें।', en: 'Run functional, responsive, performance, and accessibility QA before publishing.'),
    BilingualText(hi: 'Git व `.gitignore` का प्रयोग कर पासवर्ड/गोपनीय डेटा रिपॉज़िटरी से बाहर रखें।', en: 'Track history with Git branches and conventional commits while protecting secrets via .gitignore.'),
    BilingualText(hi: 'एक साफ़ `README.md` और 3–5 मिनट की समस्या-समाधान डेमो कहानी भर्तीकर्ताओं को सबसे अधिक प्रभावित करती है।', en: 'A polished README.md and concise problem-to-impact demo story maximize recruiter confidence.'),
  ],
  shortcuts: [
    'Git Init & Stage: git init | git status | git add .',
    'Git Commit: git commit -m "feat: descriptive summary"',
    'Git Branching: git checkout -b feat/new-section | git log --oneline',
    'Git Push: git push -u origin main',
    'Browser DevTools & Responsive Mode: F12 -> Ctrl + Shift + M',
    'Hard Reload (Bypass Cache): Ctrl + Shift + R',
    'VS Code Quick File Search: Ctrl + P | Command Palette: Ctrl + Shift + P',
    'Naming Standard: lowercase kebab-case (hero-banner.webp, courses-list.html)',
  ],
  practicals: [
    PracticalTask(
      id: 'adca_11_p1',
      title: BilingualText(hi: 'प्रोजेक्ट फ़ोल्डर, वायरफ़्रेम और README.md सेटअप लैब', en: 'Capstone Repo Skeleton, Wireframe & README Lab'),
      objective: BilingualText(hi: 'एक पूर्ण मानकीकृत फ़ोल्डर वृक्ष, Git रिपॉज़िटरी, `.gitignore` और भर्तीकर्ता-योग्य README बनाना।', en: 'Initialize a clean capstone directory tree with Git, .gitignore, wireframe PDF, and polished README.md.'),
      toolName: 'VS Code + Git CLI',
      duration: '35 min',
      steps: [
        BilingualText(hi: 'pages/, assets/css/, assets/images/, data/, design/ और docs/ सबफ़ोल्डर बनाएँ।', en: 'Scaffold pages/, assets/css/, assets/images/, data/, design/, and docs/ folders.'),
        BilingualText(hi: '`.gitignore` में अस्थायी सिस्टम फ़ाइलें, .env और बड़े कच्चे बैकअप जोड़ें।', en: 'Create a .gitignore blocking OS junk, .env secrets, and oversized temp dumps.'),
        BilingualText(hi: 'लक्ष्य, फ़ीचर्स, टेक स्टैक, फ़ोल्डर ट्री और रन निर्देश सहित `README.md` लिखें।', en: 'Draft README.md detailing purpose, stack, folder structure, and setup instructions.'),
        BilingualText(hi: 'git init, git add . और पहला अर्थपूर्ण commit सहेजें।', en: 'Initialize Git, stage files, and record an initial conventional commit.'),
      ],
      expectedOutput: BilingualText(
        hi: 'स्वच्छ Git रिपॉज़िटरी जिसमें शून्य बेकार फ़ाइलें व पूर्ण README.md मौजूद हो।',
        en: 'Clean Git repository with verifiable commit log, safe .gitignore, and complete README.',
      ),
    ),
    PracticalTask(
      id: 'adca_11_p2',
      title: BilingualText(hi: 'QA बग लॉग और Cross-Device परीक्षण अभ्यास', en: 'Capstone QA Audit & Lighthouse Verification'),
      objective: BilingualText(hi: 'अपने वेब पेज की 360px/768px/1440px स्क्रीन, टूटे लिंक और इमेज भार की जाँच कर सुधार करना।', en: 'Audit responsive viewports, broken assets, alt text, and image weights in Chrome DevTools.'),
      toolName: 'Chrome / Edge DevTools (Lighthouse)',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'DevTools में 360px मोबाइल व्यू खोलकर हॉरिजॉन्टल स्क्रॉल (overflow) जाँचें।', en: 'Test 360px, 768px, and 1440px breakpoints checking for unwanted horizontal scrolling.'),
        BilingualText(hi: 'Console और Network टैब में किसी भी 404 फ़ाइल त्रुटि की पहचान करें।', en: 'Confirm zero console errors and zero 404 missing asset/CSS paths in Network tab.'),
        BilingualText(hi: 'Lighthouse रिपोर्ट चलाकर Accessibility और Performance के कम से कम 2 सुधार लागू करें।', en: 'Run Lighthouse and fix at least two performance or accessibility recommendations.'),
      ],
      expectedOutput: BilingualText(
        hi: 'भरी हुई QA बग तालिका और 90+ Accessibility/Performance स्कोर का सुधार प्रमाण।',
        en: 'Completed QA defect log plus verified Lighthouse improvement screenshots.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr11',
      title: BilingualText(hi: 'फुल-सूट कैपस्टोन: कंप्यूटर संस्थान प्रबंधन एवं प्रचार पैकेज', en: 'Full-Suite Capstone: Institute Portal, SQL DB & KPI Dashboard'),
      summary: BilingualText(
        hi: 'एक ही वास्तविक संस्थान हेतु Photoshop ब्रांडिंग, 4-पेज रिस्पॉन्सिव HTML5/CSS3 वेबसाइट, 3NF SQL डेटाबेस और Excel प्रबंधन डैशबोर्ड का पूर्ण एकीकरण।',
        en: 'Deliver an integrated four-part solution combining Photoshop branding, a responsive 4-page website, a 3NF SQL schema, and an Excel executive dashboard.',
      ),
      difficulty: 'Advanced',
      estimatedHours: '12 Hours',
      technologies: ['HTML5/CSS3', 'Photoshop', 'SQL (3NF)', 'Excel Pivot/XLOOKUP', 'Git'],
      deliverables: [
        BilingualText(hi: 'GitHub पर लाइव होस्टेड 4-पेज वेबसाइट (Home, Courses, Schedule, Contact)।', en: 'Live HTTPS 4-page responsive website hosted via GitHub Pages or Netlify.'),
        BilingualText(hi: 'schema.sql, seed_data.sql और 10 रिपोर्ट क्वेरीज़।', en: 'Executable 3NF SQL scripts with realistic seed rows and 10 analytical queries.'),
        BilingualText(hi: 'Reconciled Excel शुल्क/प्रवेश डैशबोर्ड (PivotTables + Slicers) और Photoshop हीरो बैनर।', en: 'Reconciled Excel dashboard + optimized WebP hero graphics archived with master PSD.'),
        BilingualText(hi: 'पूर्ण `README.md`, वायरफ़्रेम PDF और 3-मिनट का डेमो प्रस्तुति डेक।', en: 'Polished README.md, wireframe PDF, QA checklist, and 3-minute demo pitch.'),
      ],
      steps: [
        BilingualText(hi: 'पहले MVP स्कोप और कागज़ पर मोबाइल/डेस्कटॉप वायरफ़्रेम बनाएँ।', en: 'Draft MVP scope statement and sketch mobile + desktop wireframes.'),
        BilingualText(hi: '3NF SQL डेटाबेस तैयार कर रिपोर्ट्स CSV में एक्सपोर्ट करें और Excel डैशबोर्ड से जोड़ें।', en: 'Build SQL schema, verify reconciliations, and construct the Excel KPI dashboard.'),
        BilingualText(hi: 'Photoshop से लोगो/बैनर बनाकर वेब के लिए WebP एक्सपोर्ट करें।', en: 'Design brand hero banner and icons; export compressed WebP assets under 200KB.'),
        BilingualText(hi: 'रिस्पॉन्सिव वेबसाइट कोड करें, QA परीक्षण पूरा करें और GitHub Pages पर डिप्लॉय करें।', en: 'Code semantic HTML/CSS, complete Lighthouse QA, push to GitHub, and deploy live.'),
      ],
    ),
    ProjectTask(
      id: 'adca_pr11_2',
      title: BilingualText(hi: 'रिटेल स्टोर डिजिटल सेल्स और इन्वेंटरी पैक', en: 'Small Business Sales Catalog & Inventory Pack'),
      summary: BilingualText(
        hi: 'किसी स्थानीय दुकान के लिए ऑनलाइन उत्पाद कैटलॉग पेज, Tally/Excel GST सारांश और SQL स्टॉक डेटाबेस।',
        en: 'Create a unified catalog webpage, GST billing tracker in Excel, and SQL inventory backend for a local retail shop.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '8 Hours',
      technologies: ['HTML/CSS', 'Excel GST Tracker', 'SQL', 'Git'],
      deliverables: [
        BilingualText(hi: 'उत्पाद कार्ड ग्रिड वेबसाइट व लो-स्टॉक SQL अलर्ट रिपोर्ट।', en: 'Responsive product showcase page plus SQL low-stock alert query & Excel GST summary.'),
        BilingualText(hi: 'Anonymized सैंपल डेटा के साथ साफ़ README और यूज़र गाइड।', en: 'Anonymized sample dataset, README documentation, and 1-page shop-owner guide.'),
      ],
      steps: [
        BilingualText(hi: 'उत्पाद SKU, मूल्य, GST दर और स्टॉक कॉलम की एक समान सूची तय करें।', en: 'Standardize product SKU, price, GST slab, and stock fields across SQL and Excel.'),
        BilingualText(hi: 'CSS Grid से मोबाइल-फ़्रेंडली कैटलॉग और फ़िल्टर श्रेणी बनाएँ।', en: 'Build a responsive CSS Grid catalog with optimized product thumbnails.'),
        BilingualText(hi: 'SQL और Excel के कुल टैक्स व स्टॉक योग का मिलान जाँचकर GitHub पर सहेजें।', en: 'Reconcile totals between SQL and Excel before publishing documentation on GitHub.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'आपकी वेबसाइट आपके Windows लैपटॉप पर सभी चित्र ठीक दिखाती है, लेकिन GitHub Pages पर अपलोड करने के बाद एक चित्र टूट (404) गया। इसके दो सबसे सामान्य कारण क्या हैं?', en: 'Your site displays every image locally on Windows, yet one image breaks (404) after deploying to GitHub Pages. State the two most likely causes.'),
      answer: BilingualText(hi: '1. फ़ाइल नाम में बड़े-छोटे अक्षरों का अंतर (Case-sensitivity): Linux सर्वर पर `Banner.JPG` और `banner.jpg` अलग होते हैं। 2. हार्डकोडेड लोकल पाथ (जैसे `C:\\Users\\...\\img.png`) या `.gitignore` के कारण छवि का Git में अपलोड न होना।', en: '1. Case-sensitivity mismatch: Linux hosts treat Banner.JPG and banner.jpg as distinct paths. 2. Using an absolute local path (C:\\Users\\...) instead of a relative path, or forgetting to commit the image file.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'आपको GitHub पर अपना डेटाबेस प्रोजेक्ट अपलोड करने से पहले `.gitignore` में किन 3 चीज़ों को रोकना चाहिए?', en: 'List three items you must prevent from being committed to a public GitHub repository using .gitignore.'),
      answer: BilingualText(hi: '1. डेटाबेस पासवर्ड या निजी API कुंजी वाली `.env`/config फ़ाइलें। 2. वास्तविक ग्राहकों/छात्रों का निजी डेटा (फ़ोन, आधार, ईमेल डंप)। 3. बड़े अस्थायी बैकअप, कैश या सिस्टम फ़ाइलें (`Thumbs.db`, `.DS_Store`, `*.bak`)।', en: '1. Secret credentials or API keys (.env / local config). 2. Real customer/student personally identifiable data dumps. 3. Temporary OS metadata, caches, or giant raw backup files (*.bak, .DS_Store, Thumbs.db).'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'SQL और Excel डैशबोर्ड को जोड़ते समय Reconciliation Check कैसे किया जाता है?', en: 'How do you perform a quick reconciliation check between an SQL database and an Excel dashboard?'),
      answer: BilingualText(hi: 'SQL में `SELECT COUNT(*), SUM(amount) FROM payments;` चलाएँ और इसकी तुलना Excel के `COUNT()` व `SUM()` तथा PivotTable ग्रांड टोटल से करें। यदि अंतर शून्य नहीं है, तो छूटी पंक्तियों, डुप्लिकेट या टेक्स्ट-फ़ॉर्मैट संख्याओं की जाँच करें।', en: 'Compare SQL totals (`SELECT COUNT(*), SUM(amount) FROM payments;`) directly against Excel `COUNT()` / `SUM()` and PivotTable grand totals. Investigate any mismatch for dropped rows, duplicates, or numbers imported as text.'),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'adca_11_q1',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SDLC में सीधे निर्माण (Development) से पहले कौन-सा चरण प्रोजेक्ट को स्पष्ट आकार देता है?', en: 'Which SDLC phase defines structure and requirements before development begins?'),
      options: [
        BilingualText(hi: 'Maintenance', en: 'Maintenance'),
        BilingualText(hi: 'Requirements & Design', en: 'Requirements & Design'),
        BilingualText(hi: 'Retirement', en: 'Retirement'),
        BilingualText(hi: 'Backup Deletion', en: 'Backup Deletion'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'आवश्यकता विश्लेषण व डिज़ाइन प्रोजेक्ट की दिशा तय कर अनावश्यक पुनः कार्य बचाते हैं।', en: 'Requirements analysis and design prevent costly mid-build rework.'),
    ),
    ExamQuestion(
      id: 'adca_11_q2',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'समय या संसाधन बढ़ाए बिना बीच में लगातार नए फ़ीचर जुड़ते जाना क्या कहलाता है?', en: 'What is the uncontrolled addition of unapproved features during a project called?'),
      options: [
        BilingualText(hi: 'Refactoring', en: 'Refactoring'),
        BilingualText(hi: 'Scope Creep', en: 'Scope Creep'),
        BilingualText(hi: 'Normalization', en: 'Normalization'),
        BilingualText(hi: 'Responsive Grid', en: 'Responsive Grid'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'स्पष्ट MVP और In-Scope/Out-of-Scope सूची बनाकर Scope Creep रोका जाता है।', en: 'Clear MVP boundaries and written scope docs prevent scope creep.'),
    ),
    ExamQuestion(
      id: 'adca_11_q3',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'वेबसाइट के लिए सबसे सुरक्षित फ़ाइल नामकरण परंपरा कौन-सी है?', en: 'Which filename convention is safest for web servers and cross-platform links?'),
      options: [
        BilingualText(hi: 'My Final Logo (2).PNG', en: 'My Final Logo (2).PNG'),
        BilingualText(hi: 'brand-logo.webp', en: 'brand-logo.webp'),
        BilingualText(hi: 'FILE#1\$NEW.jpg', en: 'FILE#1\$NEW.jpg'),
        BilingualText(hi: 'image   home.png', en: 'image   home.png'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'छोटे अक्षर और हाइफ़न (kebab-case) URL एन्कोडिंग और Linux case-sensitivity समस्याओं से बचाते हैं।', en: 'Lowercase kebab-case avoids URL space encoding and Linux case mismatches.'),
    ),
    ExamQuestion(
      id: 'adca_11_q4',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Git में सभी बदले हुए फ़ाइलों को स्टेजिंग एरिया में जोड़ने की कमांड कौन-सी है?', en: 'Which Git command stages all modified and new files for the next commit?'),
      options: [
        BilingualText(hi: 'git start', en: 'git start'),
        BilingualText(hi: 'git add .', en: 'git add .'),
        BilingualText(hi: 'git push .', en: 'git push .'),
        BilingualText(hi: 'git zip', en: 'git zip'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`git add .` बदलावों को स्टेजिंग क्षेत्र में रखता है जिसके बाद `git commit` चलता है।', en: 'git add . stages changes before capturing a snapshot via git commit.'),
    ),
    ExamQuestion(
      id: 'adca_11_q5',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'रंगों व फ़ोटो से पहले किसी वेबसाइट का सरल कंकाल-लेआउट तैयार करना क्या कहलाता है?', en: 'Creating a bare-bones structural layout before adding colors or final artwork is called:'),
      options: [
        BilingualText(hi: 'Wireframing', en: 'Wireframing'),
        BilingualText(hi: 'Subnetting', en: 'Subnetting'),
        BilingualText(hi: 'Indexing', en: 'Indexing'),
        BilingualText(hi: 'Thermal Pasting', en: 'Thermal Pasting'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'वायरफ़्रेम कम समय में लेआउट व नेविगेशन की जाँच संभव बनाता है।', en: 'Wireframing validates layout hierarchy rapidly before detailed styling.'),
    ),
    ExamQuestion(
      id: 'adca_11_q6',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से किस फ़ाइल को पब्लिक GitHub रिपॉज़िटरी में कभी Commit नहीं करना चाहिए?', en: 'Which file should NEVER be committed to a public GitHub repository?'),
      options: [
        BilingualText(hi: 'README.md', en: 'README.md'),
        BilingualText(hi: 'असली पासवर्ड व API कुंजी वाली .env फ़ाइल', en: 'A .env file containing real passwords and API keys'),
        BilingualText(hi: 'style.css', en: 'style.css'),
        BilingualText(hi: 'index.html', en: 'index.html'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गोपनीय क्रेडेंशियल लीक होने से तुरंत सुरक्षा उल्लंघन हो सकता है; इन्हें `.gitignore` में रखें।', en: 'Committed secrets leak immediately to scanners; always exclude them via .gitignore.'),
    ),
    ExamQuestion(
      id: 'adca_11_q7',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'ISO मानक के अनुसार डेटाबेस व CSV में तारीख़ का सबसे सुरक्षित फ़ॉर्मैट कौन-सा है?', en: 'Which ISO date format avoids sorting and regional parsing errors across SQL and Excel?'),
      options: [
        BilingualText(hi: 'DD/MM/YY', en: 'DD/MM/YY'),
        BilingualText(hi: 'MM-DD-YYYY', en: 'MM-DD-YYYY'),
        BilingualText(hi: 'YYYY-MM-DD', en: 'YYYY-MM-DD'),
        BilingualText(hi: '10th Jul', en: '10th Jul'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'YYYY-MM-DD वर्णमाला क्रम और कालानुक्रम दोनों में एकसमान रहता है।', en: 'YYYY-MM-DD sorts chronologically and parses consistently across locales.'),
    ),
    ExamQuestion(
      id: 'adca_11_q8',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक पेशेवर Git रिपॉज़िटरी में प्रोजेक्ट की पहचान, टेक स्टैक और सेटअप निर्देश किस फ़ाइल में लिखे जाते हैं?', en: 'Which root-level file documents a project\'s overview, stack, screenshots, and setup steps?'),
      options: [
        BilingualText(hi: 'notes.tmp', en: 'notes.tmp'),
        BilingualText(hi: 'README.md', en: 'README.md'),
        BilingualText(hi: 'Thumbs.db', en: 'Thumbs.db'),
        BilingualText(hi: 'error.log', en: 'error.log'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'GitHub स्वतः `README.md` को रिपॉज़िटरी के मुख्य पृष्ठ पर सुंदर ढंग से दर्शाता है।', en: 'GitHub renders README.md directly on the repository landing page.'),
    ),
    ExamQuestion(
      id: 'adca_11_q9',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मुख्य `main` ब्रांच को सुरक्षित रखते हुए नया फ़ीचर बनाने की सही Git कमांड कौन-सी है?', en: 'Which command creates and switches to a new isolated feature branch in Git?'),
      options: [
        BilingualText(hi: 'git checkout -b feat/contact-form', en: 'git checkout -b feat/contact-form'),
        BilingualText(hi: 'git delete main', en: 'git delete main'),
        BilingualText(hi: 'git init --force', en: 'git init --force'),
        BilingualText(hi: 'git clone local', en: 'git clone local'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`checkout -b` नई ब्रांच बनाकर तुरंत उस पर स्विच कर देता है।', en: 'checkout -b (or switch -c) creates and activates a new branch cleanly.'),
    ),
    ExamQuestion(
      id: 'adca_11_q10',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SQL और Excel दोनों की कुल राजस्व राशि बराबर है या नहीं, यह जाँचना क्या कहलाता है?', en: 'Verifying that record counts and totals match identically across SQL and Excel is called:'),
      options: [
        BilingualText(hi: 'Reconciliation', en: 'Reconciliation'),
        BilingualText(hi: 'Defragmentation', en: 'Defragmentation'),
        BilingualText(hi: 'Compression', en: 'Compression'),
        BilingualText(hi: 'Kerning', en: 'Kerning'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Reconciliation चेक रिपोर्टिंग त्रुटि या अधूरे CSV इम्पोर्ट को तुरंत पकड़ लेता है।', en: 'Reconciliation guarantees numerical consistency across integrated tools.'),
    ),
    ExamQuestion(
      id: 'adca_11_q11',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Chrome DevTools में वेबसाइट की Performance और Accessibility ऑडिट करने वाला बिल्ट-इन टूल कौन-सा है?', en: 'Which built-in Chrome DevTools panel scores performance, SEO, and accessibility?'),
      options: [
        BilingualText(hi: 'Lighthouse', en: 'Lighthouse'),
        BilingualText(hi: 'Paintbrush', en: 'Paintbrush'),
        BilingualText(hi: 'Notepad', en: 'Notepad'),
        BilingualText(hi: 'Registry Editor', en: 'Registry Editor'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Lighthouse लोड गति, कंट्रास्ट, alt टेक्स्ट व SEO की व्यावहारिक सुधार सूची देता है।', en: 'Lighthouse generates actionable performance, accessibility, and SEO audits.'),
    ),
    ExamQuestion(
      id: 'adca_11_q12',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'MVP (Minimum Viable Product) का क्या अर्थ है?', en: 'What does MVP stand for in software and project planning?'),
      options: [
        BilingualText(hi: 'Most Visual Photoshop', en: 'Most Visual Photoshop'),
        BilingualText(hi: 'Minimum Viable Product', en: 'Minimum Viable Product'),
        BilingualText(hi: 'Maximum Vector Path', en: 'Maximum Vector Path'),
        BilingualText(hi: 'Managed VLAN Protocol', en: 'Managed VLAN Protocol'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'MVP वह सबसे सरल कार्यशील संस्करण है जो मुख्य समस्या का वास्तविक समाधान देता है।', en: 'MVP focuses early releases strictly on core must-have value.'),
    ),
    ExamQuestion(
      id: 'adca_11_q13',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'पब्लिक पोर्टफ़ोलियो में वास्तविक ग्राहक/छात्र डेटासेट दिखाने से पहले क्या करना अनिवार्य है?', en: 'Before publishing a real client dataset inside a public portfolio, you must:'),
      options: [
        BilingualText(hi: 'सभी फ़ॉन्ट लाल कर दें', en: 'Color all fonts red'),
        BilingualText(hi: 'निजी जानकारी Anonymize (नाम/फ़ोन/ईमेल बदलना) करें', en: 'Anonymize personal details (names, phones, emails)'),
        BilingualText(hi: 'पासवर्ड भी साथ लिख दें', en: 'Include live admin passwords'),
        BilingualText(hi: 'डेटाबेस डिलीट कर दें', en: 'Remove all column headers'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गोपनीयता एवं नैतिकता हेतु असली व्यक्तिगत डेटा को सैंपल मानों से बदलना अनिवार्य है।', en: 'Anonymization protects privacy and complies with data confidentiality ethics.'),
    ),
    ExamQuestion(
      id: 'adca_11_q14',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Git में संक्षिप्त एक-पंक्ति Commit इतिहास देखने के लिए कौन-सी कमांड उपयोग होती है?', en: 'Which Git command displays a compact one-line summary of commit history?'),
      options: [
        BilingualText(hi: 'git log --oneline', en: 'git log --oneline'),
        BilingualText(hi: 'git clean -f', en: 'git clean -f'),
        BilingualText(hi: 'git reset --hard', en: 'git reset --hard'),
        BilingualText(hi: 'git remove', en: 'git remove'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`git log --oneline` प्रत्येक commit की ID व संदेश को एक साफ़ पंक्ति में दिखाता है।', en: 'git log --oneline prints short SHA hashes and commit titles cleanly.'),
    ),
    ExamQuestion(
      id: 'adca_11_q15',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'HTML/CSS स्टैटिक वेबसाइट को निःशुल्क HTTPS सहित ऑनलाइन प्रकाशित करने का लोकप्रिय विकल्प कौन-सा है?', en: 'Which platform hosts static HTML/CSS capstone websites free with HTTPS?'),
      options: [
        BilingualText(hi: 'GitHub Pages / Netlify', en: 'GitHub Pages / Netlify'),
        BilingualText(hi: 'Local Notepad', en: 'Local Notepad'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
        BilingualText(hi: 'Calculator', en: 'Calculator'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'GitHub Pages और Netlify सीधे रिपॉज़िटरी से तेज़ व सुरक्षित HTTPS लिंक देते हैं।', en: 'GitHub Pages and Netlify deploy static repositories over HTTPS effortlessly.'),
    ),
    ExamQuestion(
      id: 'adca_11_q16',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मोबाइल-फ़र्स्ट वायरफ़्रेमिंग से शुरू करने का सबसे बड़ा लाभ क्या है?', en: 'What is the main advantage of designing mobile-first wireframes?'),
      options: [
        BilingualText(hi: 'यह सबसे पहले आवश्यक सामग्री को प्राथमिकता देने पर मजबूर करता है', en: 'It prioritizes essential content and prevents cluttered layouts'),
        BilingualText(hi: 'यह कंप्यूटर की RAM दोगुनी करता है', en: 'It doubles desktop RAM'),
        BilingualText(hi: 'यह SQL क्वेरी हटा देता है', en: 'It replaces SQL databases'),
        BilingualText(hi: 'यह डेस्कटॉप सपोर्ट बंद कर देता है', en: 'It blocks desktop visitors'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'छोटी स्क्रीन पर स्पष्ट पदानुक्रम बनते ही बड़ी स्क्रीन पर विस्तार आसान हो जाता है।', en: 'Designing for tight mobile screens ensures clarity when scaling up to desktops.'),
    ),
    ExamQuestion(
      id: 'adca_11_q17',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Conventional Commit में नए फ़ीचर के लिए कौन-सा उपसर्ग (prefix) उपयोग किया जाता है?', en: 'In Conventional Commits, which prefix marks a newly added feature?'),
      options: [
        BilingualText(hi: 'feat:', en: 'feat:'),
        BilingualText(hi: 'bug!', en: 'bug!'),
        BilingualText(hi: 'old:', en: 'old:'),
        BilingualText(hi: 'tmp:', en: 'tmp:'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`feat:` नए फ़ीचर, `fix:` बग सुधार और `docs:` दस्तावेज़ीकरण हेतु मानक उपसर्ग हैं।', en: 'feat: denotes new features, fix: bug fixes, and docs: documentation updates.'),
    ),
    ExamQuestion(
      id: 'adca_11_q18',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'प्रोजेक्ट के CSS/JS बदलाव ब्राउज़र में तुरंत न दिखने पर कैश छोड़कर रीलोड करने का शॉर्टकट क्या है?', en: 'Which shortcut performs a hard browser reload bypassing stale cached CSS/JS files?'),
      options: [
        BilingualText(hi: 'Ctrl + Shift + R', en: 'Ctrl + Shift + R'),
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Ctrl + Shift + R सर्वर से ताज़ा फ़ाइलें लोड करके पुराने कैश को दरकिनार करता है।', en: 'Hard refresh fetches updated stylesheets and scripts ignoring cached copies.'),
    ),
    ExamQuestion(
      id: 'adca_11_q19',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'वेबसाइट में भारी 4MB PNG फ़ोटो लगाने की बजाय क्या करना चाहिए?', en: 'Instead of uploading a heavy 4MB raw photo banner to a webpage, you should:'),
      options: [
        BilingualText(hi: 'उसे WebP/संपीड़ित JPG (<200KB) में एक्सपोर्ट करें', en: 'Export it as compressed WebP/JPG under 200KB'),
        BilingualText(hi: 'उसे 8MB BMP बना दें', en: 'Convert it to an 8MB BMP'),
        BilingualText(hi: 'सीधे PSD लिंक कर दें', en: 'Embed the raw PSD file directly'),
        BilingualText(hi: 'width को HTML में 5000px कर दें', en: 'Force width to 5000px'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'हल्की वेब इमेज तेज़ लोड होती हैं और मोबाइल डेटा बचाती हैं।', en: 'Optimized images sharply boost Core Web Vitals and mobile loading speed.'),
    ),
    ExamQuestion(
      id: 'adca_11_q20',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'प्रभावशाली कैपस्टोन डेमो की आदर्श अवधि और क्रम क्या है?', en: 'What is the ideal structure and length for a crisp capstone demo presentation?'),
      options: [
        BilingualText(hi: '30 मिनट तक हर कोड लाइन पढ़ना', en: 'Reading raw code aloud for 30 minutes'),
        BilingualText(hi: '3–5 मिनट: समस्या -> डिज़ाइन -> लाइव डेमो -> प्रभाव', en: '3–5 minutes: Problem -> Architecture -> Live Demo -> Outcome'),
        BilingualText(hi: 'बिना बोले केवल PPT चलाना', en: 'Playing silent slides only'),
        BilingualText(hi: 'सीधे विंडोज़ लॉगिन स्क्रीन दिखाना', en: 'Showing login screen only'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'संक्षिप्त कथा-क्रम (समस्या से समाधान) परीक्षकों व भर्तीकर्ताओं का ध्यान बनाए रखता है।', en: 'Focused storytelling from problem to measurable solution impresses evaluators.'),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'adca_11_fb1',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SDLC का पूरा नाम Software Development Life ______ है।', en: 'SDLC stands for Software Development Life ______.'),
      acceptedAnswers: ['cycle'],
      explanation: BilingualText(hi: 'SDLC सॉफ्टवेयर प्रोजेक्ट के नियोजन से रखरखाव तक की पूर्ण श्रृंखला है।', en: 'SDLC expands to Software Development Life Cycle.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb2',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Git में अस्थायी व गोपनीय फ़ाइलों को अनदेखा करने वाली विशेष फ़ाइल .______ होती है।', en: 'The Git file that lists excluded secrets and temp files is named .______.'),
      acceptedAnswers: ['gitignore'],
      explanation: BilingualText(hi: '`.gitignore` अनचाही फ़ाइलों को commit होने से रोकती है।', en: '.gitignore prevents listed files from entering version control.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb3',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'प्रोजेक्ट का सबसे सरल पर कार्यशील प्रथम संस्करण ______ कहलाता है।', en: 'The leanest usable first version of a product is called an ______.'),
      acceptedAnswers: ['mvp'],
      explanation: BilingualText(hi: 'MVP = Minimum Viable Product।', en: 'MVP stands for Minimum Viable Product.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb4',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Git में स्थानीय बदलावों की वर्तमान स्थिति जाँचने की कमांड git ______ है।', en: 'To inspect staged, unstaged, and untracked files, run git ______.'),
      acceptedAnswers: ['status'],
      explanation: BilingualText(hi: '`git status` सबसे अधिक उपयोग होने वाली सुरक्षित जाँच कमांड है।', en: 'git status displays the current working tree state.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb5',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी GitHub प्रोजेक्ट के मुख्य पृष्ठ पर दिखाई देने वाली डॉक्यूमेंटेशन फ़ाइल ______.md है।', en: 'The Markdown documentation file rendered on a repo home page is ______.md.'),
      acceptedAnswers: ['readme'],
      explanation: BilingualText(hi: '`README.md` प्रोजेक्ट की पहली प्रभावशाली झलक देती है।', en: 'README.md introduces visitors to the repository.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb6',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'QA का पूर्ण रूप Quality ______ है।', en: 'QA stands for Quality ______.'),
      acceptedAnswers: ['assurance'],
      explanation: BilingualText(hi: 'QA डिलीवरी से पहले गुणवत्ता और त्रुटि-मुक्तता सुनिश्चित करता है।', en: 'QA expands to Quality Assurance.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb7',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'स्थानीय कमिट्स को रिमोट GitHub सर्वर पर भेजने की कमांड git ______ है।', en: 'To upload local commits to a remote GitHub repository, run git ______.'),
      acceptedAnswers: ['push'],
      explanation: BilingualText(hi: '`git push` कमिटेड इतिहास को रिमोट ब्रांच पर सिंक करता है।', en: 'git push publishes local commits to the remote server.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb8',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'बिना स्पेस छोटे अक्षरों में हाइफ़न से जुड़े फ़ाइल नाम (`hero-card.png`) ______ शैली कहलाते हैं।', en: 'Lowercase hyphen-separated filenames like hero-card.png follow ______-case naming.'),
      acceptedAnswers: ['kebab'],
      explanation: BilingualText(hi: 'Web URLs और CSS क्लास में kebab-case सबसे स्वच्छ मानक है।', en: 'kebab-case is clean, readable, and URL-safe.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb9',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Chrome DevTools खोलने के लिए कीबोर्ड पर ______ कुंजी दबाई जाती है।', en: 'Press the ______ function key to open Browser DevTools quickly.'),
      acceptedAnswers: ['f12'],
      explanation: BilingualText(hi: 'F12 से Inspect, Console, Network व Responsive मोड खुलता है।', en: 'F12 opens DevTools on Chrome, Edge, and Firefox.'),
    ),
    ExamQuestion(
      id: 'adca_11_fb10',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'CSV व SQL के बीच तारीख़ों का मानक अंतरराष्ट्रीय प्रारूप ______-MM-DD है।', en: 'The unambiguous international ISO date format starts with ______-MM-DD.'),
      acceptedAnswers: ['yyyy'],
      explanation: BilingualText(hi: 'YYYY-MM-DD (जैसे 2026-12-30) सॉर्टिंग और पार्सिंग में सर्वोत्तम है।', en: 'YYYY-MM-DD sorts lexicographically and avoids MM/DD confusion.'),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'adca_11_tf1',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Linux वेब सर्वर पर `Logo.png` और `logo.png` एक ही फ़ाइल मानी जाती हैं।', en: 'On Linux web servers, Logo.png and logo.png are treated as the exact same file.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Linux केस-सेंसिटिव होता है, अतः दोनों अलग फ़ाइलें मानी जाती हैं और लिंक टूट सकता है।', en: 'Linux filesystems are case-sensitive; mismatched casing causes 404 errors.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf2',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'कैपस्टोन प्रोजेक्ट में वास्तविक फ़ाइल लिंक हमेशा रिलेटिव पाथ से लिखने चाहिए, `C:\\Desktop\\...` से नहीं।', en: 'Web project asset links should always use relative paths rather than C:\\Desktop\\... local paths.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'एब्सोल्यूट लोकल पाथ किसी अन्य कंप्यूटर या वेब सर्वर पर काम नहीं करते।', en: 'Relative paths keep links working identically on every machine and server.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf3',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'डिलीवरी से पहले केवल अपने कंप्यूटर के पूर्ण-स्क्रीन ब्राउज़र में पेज देखकर QA पूरा मान लेना चाहिए।', en: 'Checking a site only on one full-screen laptop monitor counts as complete responsive QA.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '360px मोबाइल और टैबलेट व्यूपोर्ट पर परीक्षण अनिवार्य है क्योंकि अधिकतर ट्रैफ़िक मोबाइल से आता है।', en: 'Always verify mobile (360px), tablet (768px), and desktop layouts.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf4',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Git इतिहास में बड़े `final_v1.zip`, `final_v2.zip` बनाने की आवश्यकता नहीं होती।', en: 'Using Git removes the need to hoard duplicate final_v1.zip and final_v2.zip folders.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'प्रत्येक Commit सुरक्षित ढंग से सटीक स्नैपशॉट और इतिहास रखता है।', en: 'Git tracks incremental snapshots cleanly inside one repository directory.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf5',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'यदि लाइव डेमो के समय इंटरनेट बंद हो जाए तो ऑफ़लाइन स्क्रीनशॉट बैकअप रखना अच्छा अभ्यास है।', en: 'Keeping offline screenshots or a short backup video is smart preparation for live project demos.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'आकस्मिक नेटवर्क विफलता में भी बैकअप आपकी प्रस्तुति को व्यावसायिक बनाए रखता है।', en: 'Backup media protects your demo against conference or interview Wi-Fi failures.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf6',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'छोटी अस्पष्ट commit संदेश जैसे "update" और "asdf" टीम सहयोग के लिए सर्वश्रेष्ठ हैं।', en: 'Vague commit messages like "asdf" or "changes" follow professional Git standards.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'स्पष्ट संदेश जैसे `fix: resolve mobile navbar overflow` डिबगिंग व रिव्यू को बहुत सरल बनाते हैं।', en: 'Clear conventional messages explain intent for future debugging and reviewers.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf7',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'तीन गहरी केस-स्टडी पोर्टफ़ोलियो में दस अधूरे छोटे प्रोजेक्ट्स से अधिक प्रभावी होती हैं।', en: 'Three polished, documented case studies impress recruiters more than ten half-finished demos.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'गुणवत्ता, पूर्णता और स्पष्ट परिणाम हमेशा संख्या पर भारी पड़ते हैं।', en: 'Depth, documentation, and working live links beat quantity every time.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf8',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'SQL से Excel में डेटा ले जाते समय कुल योग का मिलान (reconciliation) जाँचना अनावश्यक है।', en: 'Checking total sums after exporting SQL data into Excel is unnecessary overhead.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'डेटा ट्रांसफ़र में छूटी पंक्तियाँ या टाइप त्रुटि पकड़ने हेतु मिलान अनिवार्य है।', en: 'Reconciliation prevents silent reporting discrepancies from reaching leadership.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf9',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक अच्छा `README.md` प्रोजेक्ट को चलाने के सटीक चरणों और स्क्रीनशॉट्स को शामिल करता है।', en: 'A strong README.md includes setup instructions, screenshots, and the project\'s purpose.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'इसी से कोई भी नया डेवलपर या परीक्षक प्रोजेक्ट तुरंत समझ व चला सकता है।', en: 'Clear README documentation enables anyone to evaluate and run your work immediately.'),
    ),
    ExamQuestion(
      id: 'adca_11_tf10',
      courseId: 'adca',
      chapterId: 'adca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'वायरफ़्रेम हमेशा पूरी फ़ोटोशॉप कलरिंग व एनीमेशन तैयार करने के बाद बनाया जाता है।', en: 'Wireframes are typically drawn after finalizing full Photoshop coloring and deployment.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'वायरफ़्रेम सबसे शुरुआत में डिज़ाइन व कोडिंग से पहले तैयार होता है।', en: 'Wireframes are low-fidelity blueprints drafted before visual design or coding.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'MVP और Scope Creep में क्या संबंध है?', en: 'How does defining an MVP protect against Scope Creep?'),
      answer: BilingualText(hi: 'MVP केवल सबसे आवश्यक मुख्य फ़ीचर्स तय करता है। जब कोई नया गैर-जरूरी विचार बीच में आता है, तो उसे Version 2.0 में रखकर समय पर डिलीवरी सुरक्षित की जाती है।', en: 'An MVP establishes an explicit minimum boundary of must-have features. Non-essential ideas get parked for v2.0, keeping delivery on schedule.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'प्रोजेक्ट फ़ोल्डर में रिलेटिव पाथ का उपयोग क्यों अनिवार्य है?', en: 'Why must web projects use relative paths rather than absolute disk paths?'),
      answer: BilingualText(hi: 'क्योंकि `C:\\Users\\Name\\site\\img.png` केवल उसी एक लैपटॉप पर खुलता है, जबकि `./assets/images/img.png` हर कंप्यूटर और वेब होस्टिंग सर्वर पर कार्य करता है।', en: 'Absolute local paths like C:\\Users\\... break on every other computer and live server, whereas relative paths stay portable everywhere.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'वायरफ़्रेम बनाने के दो मुख्य लाभ बताइए।', en: 'List two key benefits of wireframing before coding.'),
      answer: BilingualText(hi: '1. कम समय में लेआउट व नेविगेशन की खामियाँ पकड़ता है। 2. क्लाइंट/शिक्षक से शुरुआती सहमति लेकर बाद के महँगे बदलाव बचाता है।', en: '1. Reveals layout and navigation flaws rapidly at near-zero cost. 2. Aligns stakeholders early before spending hours in HTML/CSS.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'एक पेशेवर `README.md` के चार मुख्य खंड कौन-से हैं?', en: 'Name four essential sections of a recruiter-ready README.md.'),
      answer: BilingualText(hi: '1. प्रोजेक्ट शीर्षक व उद्देश्य। 2. प्रमुख फ़ीचर्स व स्क्रीनशॉट। 3. प्रयुक्त टेक्नोलॉजी स्टैक व फ़ोल्डर संरचना। 4. स्थानीय सेटअप व रन करने के चरण।', en: '1. Problem/solution overview. 2. Features list and screenshots. 3. Tech stack & folder structure. 4. Reproducible setup/run instructions.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Git में `git add`, `git commit` और `git push` में क्या अंतर है?', en: 'Differentiate between git add, git commit, and git push.'),
      answer: BilingualText(hi: '`git add` बदलावों को स्टेज करता है, `git commit` उन्हें संदेश सहित स्थानीय इतिहास में सहेजता है, और `git push` उन्हें रिमोट GitHub सर्वर पर भेजता है।', en: 'git add stages selected changes, git commit saves a local snapshot with a message, and git push uploads commits to a remote host.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Responsive QA करते समय किन तीन स्क्रीन चौड़ाइयों को ज़रूर जाँचना चाहिए?', en: 'Which three viewport widths should every responsive QA check cover?'),
      answer: BilingualText(hi: 'मोबाइल (~360px), टैबलेट (~768px) और डेस्कटॉप (~1280px–1440px), ताकि कहीं भी हॉरिजॉन्टल ओवरफ़्लो या कटा हुआ टेक्स्ट न दिखे।', en: 'Mobile (~360px), tablet (~768px), and desktop (~1280–1440px) to confirm zero horizontal overflow or clipped typography.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Conventional Commit संदेश का एक अच्छा उदाहरण दें।', en: 'Give two examples of clear Conventional Commit messages.'),
      answer: BilingualText(hi: '`feat: add normalized fee payment SQL table` और `fix: resolve broken logo path on courses page` — ये स्पष्ट बताते हैं कि क्या और क्यों बदला।', en: 'feat: add normalized payments SQL schema; fix: correct case-sensitive logo path on courses page.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Reconciliation जाँच रिपोर्टिंग में विश्वास क्यों बनाती है?', en: 'Why does data reconciliation build stakeholder trust?'),
      answer: BilingualText(hi: 'यह प्रमाणित करती है कि SQL, Excel और प्रेज़ेंटेशन सभी में कुल ग्राहक, बिल और राजस्व आँकड़े बिल्कुल एकसमान हैं, बिना किसी छूटे या दोहराए रिकॉर्ड के।', en: 'It proves that totals across SQL, Excel, and presentation slides agree identically, preventing embarrassing leadership decisions based on corrupt counts.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'लाइव डिप्लॉयमेंट से पहले छवियों को WebP में बदलने का क्या फ़ायदा है?', en: 'Why convert hero PNG/JPG images to WebP before deploying?'),
      answer: BilingualText(hi: 'WebP समान दृश्य स्पष्टता पर 30–60% तक छोटी फ़ाइल देता है जिससे पेज तेज़ी से खुलता है और मोबाइल पर बेहतर अनुभव मिलता है।', en: 'WebP delivers sharp visuals at dramatically smaller file sizes, accelerating page load times and Lighthouse performance scores.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'सार्वजनिक पोर्टफ़ोलियो में डेटा anonymization क्यों ज़रूरी है?', en: 'Why must real client datasets be anonymized before public sharing?'),
      answer: BilingualText(hi: 'ग्राहकों या छात्रों के वास्तविक फ़ोन नंबर, ईमेल और वित्तीय डेटा की गोपनीयता व कानूनी सुरक्षा बनाए रखने के लिए उन्हें काल्पनिक मानों से बदलना अनिवार्य है।', en: 'Replacing real names, phone numbers, and financials with realistic sample values protects privacy and demonstrates professional ethics.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'SDLC के छह चरणों का वर्णन करते हुए बताइए कि आप एक पूर्ण "कंप्यूटर संस्थान प्रबंधन कैपस्टोन" को कैसे नियोजित व डिलीवर करेंगे।',
        en: 'Walk through all six SDLC phases applied to delivering an integrated Computer Institute Capstone Project.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Requirements: MVP स्कोप तय करें (कोर्स लिस्ट, 3NF SQL शुल्क DB, Excel डैशबोर्ड, संपर्क फ़ॉर्म)।\n2. Design: मोबाइल/डेस्कटॉप वायरफ़्रेम, 60–30–10 ब्रांड पैलेट व ER डायग्राम बनाएँ।\n3. Development: Photoshop WebP बैनर, schema.sql/seed_data.sql, Excel Pivot/XLOOKUP डैशबोर्ड और HTML5/CSS3 साइट तैयार करें।\n4. Testing/QA: लिंक, 360px/768px/1440px रिस्पॉन्सिव जाँच, Lighthouse ऑडिट और SQL↔Excel Reconciliation करें।\n5. Deployment: साफ़ Git रिपॉज़िटरी, `.gitignore`, `README.md` के साथ GitHub Pages/Netlify पर प्रकाशित करें।\n6. Maintenance: बग लॉग व फ़ीडबैक के आधार पर v1.1 सुधार जोड़ें।',
        en: '1. Requirements: Define MVP (4-page portal, 3NF SQL DB, Excel KPI tracker) and out-of-scope boundaries.\n2. Design: Sketch wireframes, brand style guide, and ER diagram.\n3. Development: Build WebP assets in Photoshop, SQL scripts, Excel dashboard, and semantic HTML/CSS site.\n4. Testing/QA: Verify links, responsive breakpoints, Lighthouse metrics, and SQL-to-Excel total reconciliation.\n5. Deployment: Commit cleanly with .gitignore + README.md and publish over HTTPS via GitHub Pages.\n6. Maintenance: Log feedback and ship incremental v1.1 refinements.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'HTML/CSS, Photoshop, SQL और Excel को एक ही व्यावसायिक प्रोजेक्ट में जोड़ने की विस्तृत कार्यप्रणाली (Integration Workflow) समझाइए।',
        en: 'Explain the end-to-end workflow integrating Photoshop, SQL, Excel, and HTML5/CSS3 into one cohesive business deliverable.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. एक समान डेटा मानक: SKU/course_id/student_id व YYYY-MM-DD तारीख़ तय करें।\n2. डेटा लेयर (SQL): 3NF टेबल्स बनाकर रिपोर्ट क्वेरीज़ चलाएँ और साफ़ UTF-8 CSV एक्सपोर्ट करें।\n3. विश्लेषण लेयर (Excel): CSV से Refreshable PivotTables, Slicers व KPI कार्ड बनाएँ तथा SQL कुल से Reconciliation करें।\n4. दृश्य लेयर (Photoshop): लोगो, हीरो बैनर व सोशल पोस्ट बना कर WebP (<200KB) एक्सपोर्ट करें।\n5. प्रस्तुति लेयर (HTML/CSS): सभी WebP ग्राफ़िक्स व डैशबोर्ड सारांश को रिस्पॉन्सिव वेबसाइट में जोड़ें।',
        en: '1. Unified Data Contract: Standardize keys (student_id, course_id) and ISO dates (YYYY-MM-DD).\n2. SQL Backend: Store normalized 3NF records and export clean analytical CSV summaries.\n3. Excel Analytics: Build PivotTables, XLOOKUP trackers, and KPI charts reconciled to SQL totals.\n4. Visual Branding: Create PSD master banners/icons and export compressed WebP web assets.\n5. Web Portal: Present brand visuals, course info, and dashboard highlights inside a responsive HTML5/CSS3 frontend.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Git और GitHub के प्रमुख उपयोग, ब्रांचिंग रणनीति और `.gitignore` की भूमिका को कमांड उदाहरण सहित समझाइए।',
        en: 'Explain Git/GitHub workflows, feature branching, and the security role of .gitignore with practical commands.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. वर्ज़न कंट्रोल का लाभ: हर सुधार का इतिहास, आसान रोलबैक व पब्लिक पोर्टफ़ोलियो प्रमाण।\n2. मूल चक्र: `git init` -> `git status` -> `git add .` -> `git commit -m "feat: ..."` -> `git push -u origin main`।\n3. ब्रांचिंग रणनीति: `main` को हमेशा सुरक्षित रखकर `git checkout -b feat/dashboard` पर काम व परीक्षण के बाद Merge।\n4. `.gitignore` सुरक्षा: `.env`, पासवर्ड, ग्राहक डेटा डंप और अस्थायी OS फ़ाइलों को Git ट्रैक करने से रोकता है।\n5. समीक्षा: `git log --oneline` से इतिहास देखना।',
        en: '1. Why Git: Audit-ready timeline, instant rollback, safe collaboration, and public portfolio proof.\n2. Core Loop: git init -> git status -> git add . -> git commit -m "feat: ..." -> git push -u origin main.\n3. Branching: Keep main deployable; build inside isolated branches (git checkout -b feat/...) before merging.\n4. .gitignore Hygiene: Blocks credentials (.env), real customer data, temp caches, and giant binary dumps.\n5. History Review: Inspect concise logs with git log --oneline.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'एक कैपस्टोन प्रोजेक्ट की संपूर्ण QA (Quality Assurance) चेकलिस्ट तैयार कीजिए जिसमें कम से कम 5 परीक्षण श्रेणियाँ शामिल हों।',
        en: 'Design a comprehensive 5-category QA checklist to validate a capstone project before live submission.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Functional Testing: हर नेविगेशन लिंक, बटन, फ़ॉर्म इनपुट, SQL स्क्रिप्ट व Excel फ़ॉर्मूला त्रुटि-रहित हो (#N/A/#REF नहीं)।\n2. Responsive Testing: 360px, 768px, 1280px, 1440px पर कोई हॉरिजॉन्टल स्क्रॉल या ओवरलैप न हो।\n3. Cross-Browser & Hosting: Chrome/Edge/Firefox और लाइव Linux सर्वर पर case-sensitive पाथ 404-मुक्त हों।\n4. Performance: इमेज <200KB (WebP), न्यूनतम भारी फ़ाइलें, तेज़ प्रथम लोड।\n5. Accessibility & Privacy: सभी `<img>` में alt टेक्स्ट, पर्याप्त कंट्रास्ट, कीबोर्ड नेविगेशन व anonymized सैंपल डेटा।',
        en: '1. Functional: Every link, form, SQL query, and Excel formula executes cleanly (#REF/#N/A free).\n2. Responsive: Zero horizontal scroll or overlap across 360px, 768px, 1280px, and 1440px.\n3. Hosting & Browsers: Verified across Chrome/Firefox/Edge plus zero case-sensitive 404s on Linux hosting.\n4. Performance: Optimized WebP images (<200KB) and healthy Lighthouse load score.\n5. Accessibility & Ethics: Alt attributes, high text contrast, keyboard navigation, and fully anonymized demo data.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'एक भर्तीकर्ता को प्रभावित करने वाला पोर्टफ़ोलियो और 3–5 मिनट की लाइव प्रोजेक्ट डेमो प्रस्तुति कैसे तैयार की जाती है?',
        en: 'Describe how to turn ADCA capstones into a compelling portfolio and deliver a sharp 3–5 minute live demo.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. चयन: कम से कम 3 पूर्ण केस स्टडी चुनें (Web+SQL, Excel/Tally डैशबोर्ड, Photoshop ब्रांडिंग)।\n2. केस स्टडी संरचना: समस्या -> आपकी भूमिका व टूल्स -> पहले/बाद दृश्य प्रमाण -> GitHub व लाइव HTTPS लिंक।\n3. 3–5 मिनट डेमो कथा: (अ) 30 सेकंड में समस्या परिचय, (ब) 1 मिनट आर्किटेक्चर/वायरफ़्रेम, (स) 2 मिनट लाइव मुख्य फ़ीचर, (द) 1 मिनट चुनौती व सीखा सबक।\n4. तैयारी: ऑफ़लाइन स्क्रीनशॉट/वीडियो बैकअप और संभावित तकनीकी प्रश्नों (जैसे 3NF/WebP क्यों चुना) के स्पष्ट उत्तर तैयार रखें।',
        en: '1. Curate Depth: Showcase 3 polished case studies spanning Web+SQL, Excel/Tally analytics, and visual design.\n2. Case Study Template: Problem context -> your role & stack -> visual before/after -> GitHub & live links.\n3. 3–5 Minute Demo Arc: 30s problem hook -> 1m architecture/wireframe -> 2m live walkthrough -> 1m toughest bug fixed & takeaway.\n4. Contingency: Keep offline screenshots or a recorded clip ready and prepare clear trade-off explanations.',
      ),
    ),
  ],
);
