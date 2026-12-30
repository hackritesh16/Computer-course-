import '../../../models/course_models.dart';

const Chapter adcaCh04 = Chapter(
  id: 'adca_4',
  courseId: 'adca',
  number: 4,
  title: BilingualText(
    hi: 'HTML5 फंडामेंटल्स एवं सिमेंटिक वेब',
    en: 'HTML5 Fundamentals & Semantic Web',
  ),
  summary: BilingualText(
    hi: 'DOM संरचना, DOCTYPE, हेडिंग, हाइपरलिंक, सूचियां, तालिकाएं, सिमेंटिक टैग्स, फॉर्म व इनपुट वैलिडेशन, मल्टीमीडिया, एक्सेसिबिलिटी और SEO।',
    en: 'Complete foundation covering DOM structure, DOCTYPE, headings, links, lists, tables, semantic landmarks, forms with native validation, audio/video media, accessibility (a11y), and SEO.',
  ),
  introduction: BilingualText(
    hi: 'हर वेबसाइट, वेब एप्लिकेशन और पोर्टल की संरचना HTML5 (HyperText Markup Language, संस्करण 5) पर आधारित होती है। यह कोई प्रोग्रामिंग भाषा नहीं बल्कि एक मार्कअप भाषा है जो ब्राउज़र, स्क्रीन रीडर और सर्च इंजन को बताती है कि पृष्ठ पर कौन-सा तत्व शीर्षक, अनुच्छेद, तालिका, नेविगेशन या फॉर्म है। इस अध्याय में आप आधुनिक सिमेंटिक वेब की नींव सीखेंगे—`<!DOCTYPE html>`, DOM ट्री, सटीक हेडिंग क्रम, हाइपरलिंक व पाथ, डेटा तालिकाएं, इनबिल्ट HTML5 फॉर्म वैलिडेशन, ऑडियो/वीडियो एम्बेडिंग और ARIA एक्सेसिबिलिटी एवं SEO के सर्वोत्तम अभ्यास।',
    en: 'Every website and web application rests on HTML5 (HyperText Markup Language version 5). Rather than a programming language, HTML is a semantic markup language that tells browsers, screen readers, and search engines the exact meaning of headings, paragraphs, navigation bars, tables, and interactive forms. In this chapter, you will master `<!DOCTYPE html>`, the DOM tree, accessible headings, links and paths, structured tables, native HTML5 form validation, embedded media, accessibility (a11y), and SEO fundamentals.',
    simpleHi: 'कोई भी वेबसाइट हो—छोटा पोर्टफोलियो हो या Amazon जैसा बड़ा पोर्टल—सबकी असली हड्डी HTML5 ही होती है। यह प्रोग्रामिंग नहीं बल्कि मार्कअप भाषा है, जो ब्राउज़र और Google को साफ बताती है कि कौन-सी लाइन हेडिंग है, कौन-सा मेन्यू है और कौन-सा फॉर्म है। इस अध्याय में हम बिल्कुल प्रो तरीके से सीखेंगे: Semantic टैग्स, DOM ट्री, सुरक्षित लिंक व डेटा टेबल्स, बिना JS वाला HTML5 फॉर्म वैलिडेशन, ऑडियो/वीडियो, और Accessibility व SEO की वे आदतें जो आपको आम शुरुआती से अलग बनाती हैं।',
    simpleEn: 'From a personal portfolio to Amazon, every website stands on HTML5. It\'s not a programming language—it\'s the semantic blueprint that tells browsers, screen readers, and search engines what every piece of your page actually *means*. In this chapter, we\'ll build clean professional habits: `<!DOCTYPE html>`, the DOM tree, accessible tables and links, zero-JS form validation, responsive media, and real-world a11y/SEO practices.',
  ),
  durationMinutes: 120,
  notes: [
    NoteSection(
      id: 'adca_4_n1',
      tag: BilingualText(hi: 'संरचना', en: 'Foundations'),
      heading: BilingualText(
        hi: '1. HTML5 दस्तावेज़ ढांचा और `<!DOCTYPE html>`',
        en: '1. HTML5 Document Boilerplate & `<!DOCTYPE html>`',
      ),
      content: BilingualText(
        hi: 'प्रत्येक आधुनिक HTML5 पेज `<!DOCTYPE html>` से शुरू होता है जो ब्राउज़र को स्टैंडर्ड्स मोड (Standards Mode) में रेंडर करने का निर्देश देता है। इसके अंदर `<html>` रूट तत्व होता है जिसमें `lang` एट्रिब्यूट (जैसे `lang="en"` या `lang="hi"`) एक्सेसिबिलिटी और SEO के लिए आवश्यक है। `<head>` में मेटाडेटा (`charset="UTF-8"`, `viewport`, `<title>`) रहता है, जबकि `<body>` में उपयोगकर्ता को दिखने वाला पूरा कंटेंट होता है।',
        en: 'Every modern HTML5 document begins with `<!DOCTYPE html>`, instructing browsers to render in Standards Mode rather than legacy Quirks Mode. The root `<html>` tag declares `lang` for screen readers and search engines. `<head>` holds metadata (`UTF-8` encoding, responsive `viewport`, `<title>`), while `<body>` contains all visible page elements.',
        simpleHi: 'हर सही HTML5 फाइल की पहली लाइन हमेशा `<!DOCTYPE html>` होनी चाहिए—यह ब्राउज़र को बोलती है "आज के मॉडर्न नियम लगाओ, पुराने जमाने के नहीं!" इसके बाद `<html>` में `lang="en"` या `lang="hi"` डालें ताकि स्क्रीन रीडर व Google भाषा पहचान सकें। बस एक सीधा फर्क याद रखो: `<head>` में बैकस्टेज की जानकारी (`UTF-8`, मोबाइल `viewport`, `<title>`) रहती है, और `<body>` में वह सब जो यूज़र को स्क्रीन पर दिखता है।',
        simpleEn: 'Think of `<!DOCTYPE html>` as flipping your browser into modern Standards Mode right on line 1. Add `lang` on `<html>` so screen readers and search engines know your language. Then keep the split simple: `<head>` holds backstage metadata (`UTF-8` for crisp Hindi/English text, `viewport` for phones, and `<title>`), while `<body>` holds everything your visitor actually sees.',
      ),
      codeSnippet:
          '<!DOCTYPE html>\n<html lang="en">\n<head>\n  <meta charset="UTF-8">\n  <meta name="viewport" content="width=device-width, initial-scale=1.0">\n  <title>Student Portal</title>\n</head>\n<body>\n  <h1>Welcome to ADCA Web Lab</h1>\n</body>\n</html>',
      keyPoints: [
        BilingualText(hi: '`UTF-8` देवनागरी (हिंदी), अंग्रेजी और प्रतीकों का सही प्रदर्शन सुनिश्चित करता है।', en: '`UTF-8` guarantees clean rendering for English, Hindi Devanagari, and symbols.'),
        BilingualText(hi: '`viewport` मेटा टैग मोबाइल स्क्रीन पर सही स्केलिंग के लिए अनिवार्य है।', en: 'The `viewport` meta tag enables proper responsive scaling on mobile devices.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n2',
      tag: BilingualText(hi: 'DOM', en: 'DOM Tree'),
      heading: BilingualText(
        hi: '2. डॉक्यूमेंट ऑब्जेक्ट मॉडल (DOM) ट्री',
        en: '2. Understanding the Document Object Model (DOM)',
      ),
      content: BilingualText(
        hi: 'जब ब्राउज़र किसी HTML फाइल को पढ़ता है, तो वह सभी टैग्स को पैरेंट-चाइल्ड नोड्स के एक ट्री स्ट्रक्चर में बदल देता है जिसे **DOM (Document Object Model)** कहते हैं। `html` रूट नोड होता है, `head` और `body` उसके चाइल्ड होते हैं। CSS इसी DOM पर स्टाइल लागू करता है और JavaScript इसे डायनामिक रूप से बदल सकता है।',
        en: 'When parsing an HTML document, the browser converts nested tags into a hierarchical tree of parent and child nodes called the **DOM (Document Object Model)**. `html` sits at the root with `head` and `body` as children. CSS targets DOM nodes for styling, and JavaScript updates them dynamically at runtime.',
        simpleHi: 'ब्राउज़र आपके HTML कोड को सीधे सीधी लाइन में नहीं रखता—वह उसे एक फैमिली ट्री में बदल देता है जिसे **DOM** कहते हैं! सबसे ऊपर `html` (दादाजी), उसके नीचे `head` और `body` (बच्चे), और उनके अंदर बाकी सारे टैग्स। यही ट्री है जिसे CSS सजाता है और JavaScript लाइव बदलता है। बस नेस्टिंग सही रखना: जो टैग सबसे बाद में खुले, उसे सबसे पहले बंद करो!',
        simpleEn: 'When your browser reads an HTML file, it builds a live family tree called the **DOM**. `html` is the root, `head` and `body` are its children, and every tag nests beneath them. CSS paints this tree, and JavaScript edits it live without reloading the page. Just keep nesting tidy—always close the innermost tag first.',
      ),
      keyPoints: [
        BilingualText(hi: 'सही नेस्टिंग अनिवार्य है: जो टैग बाद में खुला, वह पहले बंद होगा (`<p><strong>Hi</strong></p>`)।', en: 'Strict nesting matters: close inner tags before outer tags (`<p><strong>Hi</strong></p>`).'),
        BilingualText(hi: 'वॉइड (Self-Closing) तत्वों जैसे `<img>`, `<input>`, `<br>`, `<meta>` का क्लोजिंग टैग नहीं होता।', en: 'Void elements (`<img>`, `<input>`, `<br>`, `<meta>`) carry no closing tag.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n3',
      tag: BilingualText(hi: 'टेक्स्ट', en: 'Typography'),
      heading: BilingualText(
        hi: '3. हेडिंग हायरार्की, अनुच्छेद और टेक्स्ट सिमेंटिक्स',
        en: '3. Headings (`h1`–`h6`), Paragraphs & Inline Semantics',
      ),
      content: BilingualText(
        hi: 'HTML में छह स्तर की हेडिंग होती हैं: `<h1>` (मुख्य शीर्षक) से लेकर `<h6>` तक। एक पेज पर सामान्यतः एक ही `<h1>` होना चाहिए और स्तरों को बिना छोड़े (`h1 -> h2 -> h3`) उपयोग करना चाहिए। केवल दृश्य मोटाई/इटैलिक के लिए `<b>`/`<i>` के बजाय अर्थपूर्ण `<strong>` (महत्वपूर्ण) और `<em>` (ज़ोर) का प्रयोग करें।',
        en: 'HTML defines six heading levels from `<h1>` (top-level title) to `<h6>`. Use a single primary `<h1>` per page and never skip heading ranks (`h1 -> h2 -> h3`). Prefer semantic `<strong>` (strong importance) and `<em>` (emphasis) over purely visual `<b>` and `<i>` tags.',
        simpleHi: 'हेडिंग (`<h1>` से `<h6>`) को सिर्फ अक्षर बड़ा-छोटा करने का औज़ार मत समझिए—यह आपके पेज की किताब जैसी आउटलाइन है। हर पेज पर एक मुख्य `<h1>` रखें और क्रम कभी न तोड़ें (`h1 -> h2 -> h3`)। इसी तरह किसी बात पर असली ज़ोर देना हो तो पुराने `<b>`/`<i>` की जगह `<strong>` और `<em>` लिखें, ताकि स्क्रीन रीडर व Google को भी मतलब समझ आए।',
        simpleEn: 'Never pick `<h1>`–`<h6>` just because you like the font size—they\'re your page\'s outline. Use one clear `<h1>` per page and step down cleanly (`h1 -> h2 -> h3`). Likewise, swap purely visual `<b>` and `<i>` for meaningful `<strong>` and `<em>` so assistive tools and search engines catch the emphasis too.',
      ),
      keyPoints: [
        BilingualText(hi: 'ब्लॉक तत्व (`div`, `p`, `h1`) पूरी चौड़ाई लेते हैं; इनलाइन तत्व (`span`, `a`, `strong`) केवल आवश्यक जगह।', en: 'Block elements (`div`, `p`, `h1`) start on a new line; inline elements (`span`, `a`, `strong`) flow inline.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n4',
      tag: BilingualText(hi: 'लिंक', en: 'Links & Paths'),
      heading: BilingualText(
        hi: '4. हाइपरलिंक (`<a>`), रिलेटिव व एब्सोल्यूट पाथ',
        en: '4. Hyperlinks (`<a>`), Relative & Absolute Paths',
      ),
      content: BilingualText(
        hi: 'वेब की शक्ति एंकर टैग `<a href="...">` से आती है जो एक पेज को दूसरे पेज, ईमेल (`mailto:`), फोन (`tel:`) या उसी पेज के किसी सेक्शन (`#contact`) से जोड़ता है। बाहरी लिंक नए टैब में खोलते समय सुरक्षा हेतु `target="_blank" rel="noopener noreferrer"` जोड़ना सर्वोत्तम अभ्यास है।',
        en: 'Anchor tags (`<a href="...">`) connect web pages, same-page sections (`#about`), email addresses (`mailto:`), and phone numbers (`tel:`). Always pair `target="_blank"` with `rel="noopener noreferrer"` to protect against reverse-tabnabbing security risks.',
        simpleHi: 'इंटरनेट को "वेब" यानी जाल बनाने वाली चीज़ यही `<a href="...">` टैग है! इससे आप दूसरे पेज, उसी पेज के नीचे वाले हिस्से (`#footer`), ईमेल (`mailto:`), या कॉल (`tel:`) से सीधे जोड़ सकते हैं। एक प्रो सिक्योरिटी हैबिट: जब भी कोई बाहरी लिंक नए टैब (`target="_blank"`) में खोलें, साथ में `rel="noopener noreferrer"` ज़रूर लगाएं।',
        simpleEn: 'The `<a>` tag is what actually makes the web a *web*—linking pages, jumping to `#sections`, launching emails (`mailto:`), or dialing phones (`tel:`). Relative paths keep your own project files portable, while absolute URLs link outward. Pro security habit: whenever you use `target="_blank"`, pair it with `rel="noopener noreferrer"`.',
      ),
      codeSnippet:
          '<a href="notes.html">Relative Page Link</a>\n<a href="#footer">Jump to Footer</a>\n<a href="https://example.org" target="_blank" rel="noopener noreferrer">External</a>',
      keyPoints: [
        BilingualText(hi: 'रिलेटिव पाथ (`images/logo.png`) स्थानीय प्रोजेक्ट फाइलों के लिए और एब्सोल्यूट (`https://...`) बाहरी URL के लिए।', en: 'Use relative paths for internal site assets and absolute URLs for external sites.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n5',
      tag: BilingualText(hi: 'सूचियां', en: 'Lists'),
      heading: BilingualText(
        hi: '5. HTML सूचियां: `<ul>`, `<ol>` और `<dl>`',
        en: '5. Lists: Unordered (`<ul>`), Ordered (`<ol>`) & Description (`<dl>`)',
      ),
      content: BilingualText(
        hi: 'HTML तीन प्रकार की सूचियां देता है: `<ul>` (बुलेट सूची—नेविगेशन मेनू व फीचर्स के लिए), `<ol>` (क्रमांकित सूची—चरणबद्ध निर्देशों के लिए), और `<dl>` (परिभाषा सूची—`<dt>` शब्द व `<dd>` अर्थ के लिए)। सूचियों को एक-दूसरे के भीतर नेस्ट कर सब-मेनू बनाए जा सकते हैं।',
        en: 'HTML supports three list structures: `<ul>` (unordered bullets, great for menus), `<ol>` (ordered steps), and `<dl>` (description lists pairing `<dt>` terms with `<dd>` definitions). Lists nest cleanly to represent hierarchical outlines.',
        simpleHi: 'बस तीन तरह की लिस्ट और सारा काम सेट! जहां क्रम मायने न रखे (जैसे नेविगेशन मेन्यू या फीचर्स) वहां `<ul>`; जहां स्टेप 1-2-3 ज़रूरी हो वहां `<ol>`; और जहां शब्द व उसकी परिभाषा (`<dt>` + `<dd>`) दिखानी हो वहां `<dl>`।',
        simpleEn: 'Three simple lists cover almost every scenario: `<ul>` when order doesn\'t matter (nav menus, feature bullets), `<ol>` when steps must stay numbered, and `<dl>` when pairing terms (`<dt>`) with definitions (`<dd>`).',
      ),
      codeSnippet:
          '<dl>\n  <dt>HTML5</dt>\n  <dd>Defines semantic structure of web pages.</dd>\n</dl>',
    ),
    NoteSection(
      id: 'adca_4_n6',
      tag: BilingualText(hi: 'तालिकाएं', en: 'Tables'),
      heading: BilingualText(
        hi: '6. डेटा तालिकाएं (`<table>`, `<thead>`, `scope`)',
        en: '6. Accessible Data Tables (`<table>`, `colspan`, `rowspan`)',
      ),
      content: BilingualText(
        hi: 'सारणीबद्ध डेटा (जैसे फीस चार्ट, टाइमटेबल, मार्कशीट) को `<table>` में दिखाना चाहिए—पेज लेआउट के लिए नहीं। तालिका को `<caption>`, `<thead>`, `<tbody>`, `<tfoot>` में बांटें और हेडर सेल `<th>` में `scope="col"` या `scope="row"` लगाएं ताकि स्क्रीन रीडर पंक्ति व स्तंभ का संबंध पढ़ सके।',
        en: 'Reserve `<table>` strictly for tabular data (timetables, invoices, marksheets)—never page layout. Group rows semantically inside `<caption>`, `<thead>`, `<tbody>`, and `<tfoot>`, and mark headers using `<th>` with `scope="col"` or `scope="row"`.',
        simpleHi: 'एक सुनहरा नियम: `<table>` सिर्फ असली डेटा (फीस चार्ट, टाइमटेबल, मार्कशीट) के लिए है—पूरा वेब पेज डिज़ाइन करने के लिए कभी नहीं! उसके लिए Flexbox/Grid हैं। और अपनी टेबल को साफ-सुथरे ढंग से `<caption>`, `<thead>`, `<tbody>` व `<tfoot>` में बांटें, तथा हेडर `<th>` पर `scope="col"` लगाएं ताकि हर यूज़र को डेटा आराम से समझ आए।',
        simpleEn: 'One golden rule: save `<table>` strictly for real tabular data like marksheets or schedules—never for page layout (that\'s what Flexbox and Grid do). Wrap rows cleanly inside `<caption>`, `<thead>`, `<tbody>`, and `<tfoot>`, and put `scope="col"` or `scope="row"` on `<th>` so screen readers connect values to headers effortlessly.',
      ),
      codeSnippet:
          '<table>\n  <caption>ADCA Semester Results</caption>\n  <thead><tr><th scope="col">Subject</th><th scope="col">Marks</th></tr></thead>\n  <tbody><tr><td>Excel</td><td>92</td></tr></tbody>\n  <tfoot><tr><td colspan="2">Pass Division: Distinction</td></tr></tfoot>\n</table>',
    ),
    NoteSection(
      id: 'adca_4_n7',
      tag: BilingualText(hi: 'सिमेंटिक वेब', en: 'Semantic Tags'),
      heading: BilingualText(
        hi: '7. HTML5 सिमेंटिक लैंडमार्क टैग्स',
        en: '7. HTML5 Semantic Landmark Elements',
      ),
      content: BilingualText(
        hi: 'हर जगह `<div class="header">` लिखने के बजाय HTML5 अर्थपूर्ण लैंडमार्क टैग प्रदान करता है: `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<aside>`, `<footer>`, और `<figure>`। प्रत्येक पेज पर केवल एक मुख्य `<main>` होना चाहिए। ये टैग SEO रैंकिंग, कीबोर्ड नेविगेशन और कोड पठनीयता को काफी बेहतर बनाते हैं।',
        en: 'Instead of generic `<div>` soup, HTML5 offers landmark elements that convey structural meaning: `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<aside>`, `<footer>`, and `<figure>`. Use exactly one `<main>` landmark per page to improve SEO indexing, accessibility, and maintainability.',
        simpleHi: 'हर चीज़ में `<div class="box">` ठूंसने को डेवलपर्स मज़ाक में "div soup" कहते हैं। HTML5 के Semantic टैग्स सीधे कमरों पर नेमप्लेट लगाने जैसे हैं: `<header>`, `<nav>`, `<main>` (पेज में बस एक), `<article>`, `<section>`, `<aside>` और `<footer>`। इससे कोड खुद पढ़ने में आसान होता है, Google SEO बेहतर करता है और स्क्रीन रीडर सीधे सही हिस्से पर कूद पाते हैं।',
        simpleEn: 'Developers joke about wrapping everything in endless `<div>` tags as "div soup." HTML5 semantic landmarks label every room cleanly: `<header>`, `<nav>`, one `<main>` per page, `<article>`, `<section>`, `<aside>`, and `<footer>`. Your code becomes self-explanatory, screen readers navigate smoothly, and search engines love it.',
      ),
      keyPoints: [
        BilingualText(hi: '`<article>`: स्वतंत्र रूप से साझा करने योग्य कंटेंट (ब्लॉग पोस्ट, समाचार कार्ड)।', en: '`<article>`: Self-contained reusable content (blog post, product card, news item).'),
        BilingualText(hi: '`<aside>`: मुख्य विषय से संबंधित साइडबार, विज्ञापन या कॉलआउट बॉक्स।', en: '`<aside>`: Tangentially related sidebar, glossary box, or pull quote.'),
        BilingualText(hi: '`<figure>` + `<figcaption>`: चित्र/आरेख को उसके कैप्शन से जोड़ने हेतु।', en: '`<figure>` + `<figcaption>`: Binds media tightly with its descriptive caption.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n8',
      tag: BilingualText(hi: 'फॉर्म्स', en: 'Forms'),
      heading: BilingualText(
        hi: '8. HTML5 फॉर्म्स, लेबल और आधुनिक इनपुट टाइप',
        en: '8. Forms, Labels & Modern Input Types',
      ),
      content: BilingualText(
        hi: 'वेब पर उपयोगकर्ता से डेटा लेने के लिए `<form action="/submit" method="POST">` का उपयोग होता है। हर `<input>` को `<label for="id">` से जोड़ना अनिवार्य है ताकि क्लिक करने पर इनपुट फोकस हो और स्क्रीन रीडर उसे पहचान सके। HTML5 में `email`, `number`, `date`, `url`, `tel`, `range`, `color`, और `search` जैसे विशेष इनपुट टाइप उपलब्ध हैं जो मोबाइल पर उपयुक्त कीबोर्ड खोलते हैं।',
        en: 'Forms collect user submissions via `<form action="/submit" method="POST">`. Always bind every control to a `<label for="...">` matching its `id` for usability and screen-reader clarity. Native HTML5 types—`email`, `number`, `date`, `url`, `tel`, `range`, `color`, and `search`—optimize mobile keyboards automatically.',
        simpleHi: 'लॉगिन, रजिस्ट्रेशन, या कॉन्टैक्ट फॉर्म—हर जगह `<form>` काम आता है। एक प्रो आदत हमेशा रखो: हर `<input>` को `<label for="id">` से ज़रूर जोड़ो। इससे यूज़र लेबल पर क्लिक करते ही टाइप कर पाएगा। और हमेशा सही HTML5 इनपुट टाइप (`email`, `tel`, `date`, `number`) चुनो—मोबाइल पर अपने आप वही सही कीबोर्ड खुल जाएगा!',
        simpleEn: 'Forms are how users talk back to your website. Always link every `<input>` with a matching `<label for="...">`—it boosts tap area and helps screen readers announce the field. Use specific HTML5 input types like `email`, `tel`, `date`, and `number` so mobile users automatically get the right keyboard.',
      ),
      codeSnippet:
          '<form action="/register" method="POST">\n  <label for="email">Email Address</label>\n  <input id="email" name="email" type="email" autocomplete="email" required>\n  <button type="submit">Register</button>\n</form>',
    ),
    NoteSection(
      id: 'adca_4_n9',
      tag: BilingualText(hi: 'वैलिडेशन', en: 'Validation'),
      heading: BilingualText(
        hi: '9. इनबिल्ट HTML5 फॉर्म वैलिडेशन',
        en: '9. Client-Side Native HTML5 Validation',
      ),
      content: BilingualText(
        hi: 'JavaScript लिखे बिना ही HTML5 एट्रिब्यूट्स द्वारा बुनियादी डेटा जांच की जा सकती है: `required` (खाली नहीं छोड़ सकते), `minlength`/`maxlength` (टेक्स्ट लंबाई), `min`/`max`/`step` (संख्या सीमा), और `pattern` (रेगुलर एक्सप्रेशन मिलान)। ध्यान दें कि सुरक्षा हेतु अंतिम सत्यापन हमेशा सर्वर साइड पर भी होना चाहिए।',
        en: 'HTML5 enforces immediate client-side constraints without JavaScript: `required`, `minlength`/`maxlength`, `min`/`max`/`step`, and `pattern` (regex validation). Remember that client-side checks improve UX only—critical validation must always be repeated server-side.',
        simpleHi: 'छोटी-मोटी जांच के लिए JavaScript लिखने की ज़रूरत ही नहीं! बस HTML टैग में `required`, `minlength`, `maxlength`, `min`/`max` या 6-अंक के PIN जैसा `pattern` जोड़ दो—ब्राउज़र गलत फॉर्म वहीं रोक देगा। पर एक सिक्योरिटी सच याद रखना: यह सिर्फ यूज़र की सुविधा है; असली चेकिंग हमेशा सर्वर साइड पर भी दोबारा करनी पड़ती है।',
        simpleEn: 'You don\'t need JavaScript for basic form checks. Drop `required`, `minlength`/`maxlength`, `min`/`max`, or a regex `pattern` (like a 6-digit PIN) right onto your input, and the browser blocks sloppy submissions instantly. Just remember the golden security rule: always re-validate on the server too, since browser checks can be bypassed.',
      ),
      codeSnippet:
          '<input type="tel" name="pin" pattern="[0-9]{6}" title="Enter 6-digit PIN" required>',
    ),
    NoteSection(
      id: 'adca_4_n10',
      tag: BilingualText(hi: 'मीडिया', en: 'Media'),
      heading: BilingualText(
        hi: '10. चित्र (`<img>`), ऑडियो, वीडियो और `<iframe>`',
        en: '10. Responsive Images, Audio, Video & `<iframe>`',
      ),
      content: BilingualText(
        hi: 'चित्र जोड़ते समय `alt` एट्रिब्यूट अनिवार्य है—यह एक्सेसिबिलिटी और इमेज न लोड होने पर वैकल्पिक विवरण देता है। लेआउट शिफ्ट (CLS) रोकने हेतु `width` व `height` और परफॉर्मेंस हेतु `loading="lazy"` जोड़ें। `<video>` और `<audio>` टैग बिना किसी बाहरी प्लगइन के मीडिया चलाते हैं; `<source>` से एकाधिक फॉर्मेट (MP4, WebM) दिए जा सकते हैं।',
        en: 'Every `<img>` needs an `alt` description for accessibility and SEO. Specify `width`/`height` to prevent layout shift (CLS) and add `loading="lazy"` for below-the-fold images. Native `<video>` and `<audio>` tags play media directly in browsers with multiple `<source>` fallbacks and `<track>` captions.',
        simpleHi: 'हर `<img>` में तीन स्मार्ट चीज़ें डालो: साफ `alt` टेक्स्ट (SEO व स्क्रीन रीडर के लिए), `width`/`height` (ताकि लोड होते वक्त पेज उछले नहीं), और नीचे वाली इमेज पर `loading="lazy"` (ताकि साइट तेज़ खुले)। और ऑडियो/वीडियो के लिए अब कोई प्लगइन नहीं चाहिए—सीधे `<video controls>` और `<audio>` टैग लगाओ, साथ में `<track>` से सबटाइटल भी जोड़ सकते हो।',
        simpleEn: 'Give every `<img>` the pro trio: descriptive `alt` text (for accessibility and SEO), `width`/`height` (so the layout doesn\'t jump while loading), and `loading="lazy"` for below-the-fold shots. For media, native `<video>` and `<audio>` tags run smoothly with zero plugins—just include `<source>` fallbacks and `<track>` captions.',
      ),
      codeSnippet:
          '<video controls width="640" poster="thumb.jpg">\n  <source src="lesson.mp4" type="video/mp4">\n  <track kind="captions" src="hi.vtt" srclang="hi" label="Hindi">\n</video>',
    ),
    NoteSection(
      id: 'adca_4_n11',
      tag: BilingualText(hi: 'एक्सेसिबिलिटी', en: 'Accessibility'),
      heading: BilingualText(
        hi: '11. वेब एक्सेसिबिलिटी (a11y) और ARIA',
        en: '11. Web Accessibility (a11y) & ARIA Fundamentals',
      ),
      content: BilingualText(
        hi: 'एक्सेसिबिलिटी यह सुनिश्चित करती है कि दिव्यांग उपयोगकर्ता (जैसे दृष्टिबाधित या केवल कीबोर्ड चलाने वाले) भी वेबसाइट का समान रूप से उपयोग कर सकें। पहला नियम है: हमेशा मूल सिमेंटिक HTML उपयोग करें (`<button>` बनाम `<div onclick>`). केवल वहीं `aria-label` या `aria-live` लगाएं जहां मूल HTML अर्थ पर्याप्त न हो।',
        en: 'Web accessibility (a11y) ensures users with visual, auditory, motor, or cognitive disabilities can navigate sites effectively. Follow the first rule of ARIA: prefer native semantic HTML (`<button>` over `<div onclick>`) whenever possible. Use attributes like `aria-label` and `aria-expanded` only to supplement missing context.',
        simpleHi: 'अच्छी वेबसाइट वही है जिसे हर कोई इस्तेमाल कर सके—चाहे वह माउस चलाए, सिर्फ कीबोर्ड का `Tab` दबाए, या स्क्रीन रीडर सुने। Accessibility (a11y) का पहला सीधा नियम: हमेशा असली बटन `<button>` बनाओ, `<div onclick>` कभी नहीं! और जहाँ सिर्फ आइकन दिखे (जैसे क्रॉस `X`), वहाँ `aria-label="Close menu"` लिखना मत भूलना।',
        simpleEn: 'Great websites work for *everyone*—whether they tap a screen, tab through with a keyboard, or rely on a screen reader. Follow ARIA rule #1: always use native HTML (`<button>`, not `<div onclick>`). Only reach for `aria-label` when visual meaning is missing, like on an icon-only Close button.',
      ),
      keyPoints: [
        BilingualText(hi: 'केवल आइकन वाले बटन पर `aria-label="Close menu"` अवश्य लिखें।', en: 'Label icon-only buttons explicitly using `aria-label="Close menu"`.'),
        BilingualText(hi: 'कीबोर्ड `Tab` से हर लिंक और बटन तक पहुंचना संभव होना चाहिए।', en: 'Verify every interactive element is reachable and operable via keyboard `Tab` / `Enter`.'),
      ],
    ),
    NoteSection(
      id: 'adca_4_n12',
      tag: BilingualText(hi: 'SEO', en: 'SEO'),
      heading: BilingualText(
        hi: '12. HTML5 और सर्च इंजन ऑप्टिमाइजेशन (SEO)',
        en: '12. On-Page SEO & Metadata Best Practices',
      ),
      content: BilingualText(
        hi: 'सर्च इंजन (जैसे Google) आपके पेज का विषय समझने के लिए `<title>`, `<meta name="description">`, `<h1>`–`<h3>` संरचना, सिमेंटिक टैग्स, वर्णनात्मक `alt` टेक्स्ट और स्वच्छ URL पर निर्भर करते हैं। सोशल मीडिया पर सुंदर प्रीव्यू कार्ड दिखाने हेतु Open Graph मेटा टैग्स (`og:title`, `og:description`, `og:image`) जोड़े जाते हैं।',
        en: 'Search engines parse `<title>`, `<meta name="description">`, logical heading outlines, semantic landmarks, descriptive `alt` attributes, and clean link text to rank pages accurately. Add Open Graph meta tags (`og:title`, `og:description`, `og:image`) for rich social sharing previews.',
        simpleHi: 'Google आपके पेज को आँखों से नहीं, बल्कि आपके HTML टैग्स से पढ़ता है! अच्छा `<title>`, साफ `<meta name="description">`, क्रम वाली हेडिंग और सही `alt` टेक्स्ट—यही असली On-Page SEO की नींव हैं। और अगर चाहते हो कि WhatsApp या LinkedIn पर लिंक शेयर करते ही बढ़िया फोटो और हेडलाइन वाला कार्ड खुले, तो Open Graph टैग्स (`og:title`, `og:image`) ज़रूर लगाओ।',
        simpleEn: 'Google reads your HTML, not your screenshots. Strong `<title>` tags, clear meta descriptions, logical headings, and descriptive `alt` text form the backbone of On-Page SEO. Want crisp preview cards when someone shares your link on WhatsApp or LinkedIn? Add Open Graph tags (`og:title`, `og:description`, `og:image`).',
      ),
      codeSnippet:
          '<meta name="description" content="Complete ADCA course notes and practical labs.">\n<meta property="og:title" content="ADCA Learning Portal">',
    ),
    NoteSection(
      id: 'adca_4_n13',
      tag: BilingualText(hi: 'GET बनाम POST', en: 'HTTP Methods'),
      heading: BilingualText(
        hi: '13. फॉर्म सबमिशन विधियां: GET बनाम POST और सुरक्षा',
        en: '13. Form Submission: GET vs POST & `<iframe>` Security',
      ),
      content: BilingualText(
        hi: '`GET` विधि फॉर्म डेटा को URL की क्वेरी स्ट्रिंग (`?q=html5`) में भेजती है, अतः यह केवल सर्च/फिल्टर के लिए उपयुक्त है। `POST` विधि डेटा को HTTP अनुरोध बॉडी में भेजती है—पासवर्ड, लॉगिन और पंजीकरण फॉर्म के लिए हमेशा `POST` चुनें। बाहरी पेज एम्बेड करने वाले `<iframe>` में सुरक्षा हेतु `sandbox` और `title` एट्रिब्यूट लगाएं।',
        en: '`GET` appends form fields to the URL query string (`?q=html5`), making it suitable strictly for non-sensitive searches and filters. `POST` sends payloads inside the HTTP request body—always use `POST` for logins, registrations, and sensitive data. Secure embedded `<iframe>` elements with `title` and `sandbox` attributes.',
        simpleHi: 'यह गलती कभी मत करना! `GET` फॉर्म का सारा डेटा सीधे URL (`?q=html5`) में खुला दिखा देता है—इसलिए यह सिर्फ सर्च बार या फिल्टर के लिए ठीक है। पासवर्ड, लॉगिन या कोई भी प्राइवेट डेटा भेजने के लिए हमेशा `POST` इस्तेमाल करें। और किसी दूसरी साइट का `<iframe>` लगाएं तो सुरक्षा के लिए `sandbox` व `title` लगाना न भूलें।',
        simpleEn: 'Keep this rule locked in: `GET` puts form data right in the visible URL (`?q=html5`), so save it strictly for searches and filters. For logins, passwords, or registrations, always use `POST` so data travels inside the request body. Whenever you embed an `<iframe>`, protect your page with `sandbox` and a clear `title`.',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'DOM (Document Object Model)', en: 'DOM'),
      definition: BilingualText(
        hi: 'HTML दस्तावेज़ का ट्री-आधारित प्रोग्रामिंग प्रतिनिधित्व जिसे CSS और JavaScript पढ़ व बदल सकते हैं।',
        en: 'The live hierarchical tree representation of an HTML document manipulated by CSS and JavaScript.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सिमेंटिक HTML', en: 'Semantic HTML'),
      definition: BilingualText(
        hi: 'ऐसे टैग जो कंटेंट के स्वरूप नहीं बल्कि उसके वास्तविक अर्थ व भूमिका को बताते हैं (जैसे `<nav>`, `<article>`)।',
        en: 'Markup elements that explicitly communicate content meaning and role rather than visual appearance.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वॉइड एलिमेंट (Void Element)', en: 'Void Element'),
      definition: BilingualText(
        hi: 'ऐसा HTML तत्व जिसमें कोई चाइल्ड कंटेंट या क्लोजिंग टैग नहीं होता (जैसे `<img>`, `<input>`, `<br>`)।',
        en: 'Self-contained HTML element that cannot hold children or a closing tag (`<img>`, `<input>`, `<br>`).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'alt एट्रिब्यूट', en: 'alt Attribute'),
      definition: BilingualText(
        hi: 'इमेज का वैकल्पिक पाठ जो स्क्रीन रीडर और इमेज लोड न होने की स्थिति में दिखता है।',
        en: 'Descriptive text fallback on `<img>` tags read aloud by assistive tools and indexed by search engines.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ARIA', en: 'ARIA (Accessible Rich Internet Applications)'),
      definition: BilingualText(
        hi: 'वेब एप्लिकेशन को दिव्यांग उपयोगकर्ताओं के लिए सुलभ बनाने वाले विशेष एट्रिब्यूट्स का मानक।',
        en: 'Specification adding accessibility semantics (`aria-label`, `aria-live`) where native HTML needs extra context.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Open Graph', en: 'Open Graph Meta Tags'),
      definition: BilingualText(
        hi: 'वेब लिंक सोशल मीडिया पर साझा होने पर शीर्षक, विवरण और थंबनेल दिखाने वाले मेटा टैग।',
        en: 'Metadata protocol controlling rich link preview cards on social platforms.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'क्वर्क्स मोड (Quirks Mode)', en: 'Quirks Mode'),
      definition: BilingualText(
        hi: '`<!DOCTYPE html>` न होने पर ब्राउज़र द्वारा पुराने असंगत नियमों में पेज रेंडर करने की स्थिति।',
        en: 'Legacy browser rendering mode triggered when `<!DOCTYPE html>` is omitted.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'सिमेंटिक बनाम नॉन-सिमेंटिक HTML टैग्स',
        en: 'Semantic vs Non-Semantic Elements',
      ),
      headers: [
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'उदाहरण', en: 'Examples'),
        BilingualText(hi: 'अर्थ/लाभ', en: 'Meaning & Benefit'),
      ],
      rows: [
        [BilingualText(hi: 'सिमेंटिक', en: 'Semantic'), BilingualText(hi: '`header`, `nav`, `main`, `article`, `footer`', en: '`header`, `nav`, `main`, `article`, `footer`'), BilingualText(hi: 'SEO व स्क्रीन रीडर के लिए स्पष्ट भूमिका', en: 'Explicit meaning for SEO & a11y')],
        [BilingualText(hi: 'नॉन-सिमेंटिक', en: 'Non-Semantic'), BilingualText(hi: '`div`, `span`', en: '`div`, `span`'), BilingualText(hi: 'केवल स्टाइलिंग/ग्रुपिंग कंटेनर', en: 'Generic layout/styling wrappers')],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'फॉर्म सबमिशन: GET बनाम POST',
        en: 'HTML Form Methods: GET vs POST',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'GET', en: 'GET'),
        BilingualText(hi: 'POST', en: 'POST'),
      ],
      rows: [
        [BilingualText(hi: 'डेटा स्थान', en: 'Payload Location'), BilingualText(hi: 'URL क्वेरी स्ट्रिंग में दिखता है', en: 'Visible in URL query string'), BilingualText(hi: 'HTTP अनुरोध बॉडी में', en: 'Inside HTTP request body')],
        [BilingualText(hi: 'सुरक्षा', en: 'Sensitive Data'), BilingualText(hi: 'पासवर्ड हेतु असुरक्षित', en: 'Unsafe for passwords'), BilingualText(hi: 'HTTPS संग सुरक्षित', en: 'Safe over HTTPS')],
        [BilingualText(hi: 'उपयोग', en: 'Ideal Use Case'), BilingualText(hi: 'सर्च और फिल्टर फॉर्म', en: 'Search & filter queries'), BilingualText(hi: 'लॉगिन, साइनअप, भुगतान', en: 'Logins, signups, uploads')],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'आधुनिक HTML5 सिमेंटिक पेज लेआउट',
        en: 'Modern HTML5 Semantic Page Layout',
      ),
      ascii: '''+--------------------------------------+
|              <header>                |
+--------------------------------------+
|               <nav>                  |
+--------------------------+-----------+
|          <main>          |  <aside>  |
|  +--------------------+  |           |
|  |     <article>      |  |  Sidebar  |
|  +--------------------+  |           |
|  |     <section>      |  |           |
|  +--------------------+  |           |
+--------------------------+-----------+
|              <footer>                |
+--------------------------------------+''',
      caption: BilingualText(
        hi: 'प्रत्येक लैंडमार्क टैग स्क्रीन रीडर और सर्च इंजन को पृष्ठ की तार्किक संरचना समझाता है।',
        en: 'Semantic landmarks let assistive tools and crawlers jump straight to core content.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'HTML DOM ट्री उदाहरण',
        en: 'HTML DOM Tree Example',
      ),
      ascii: '''        html (root)
       /           \\
     head          body
      |           /    \\
    title       h1      p
                        |
                      strong''',
      caption: BilingualText(
        hi: 'ब्राउज़र HTML को पैरेंट-चाइल्ड नोड्स के ट्री के रूप में पार्स करता है।',
        en: 'Browsers parse nested markup into a navigable tree of DOM nodes.',
      ),
    ),
  ],
  shortcuts: [
    '! + Tab : Expand HTML5 boilerplate in VS Code (Emmet)',
    'header>nav>ul>li*4>a : Emmet snippet for nav menu',
    'Ctrl + / : Toggle HTML comment <!-- -->',
    'Alt + Shift + F : Auto-format HTML indentation',
    'F12 : Open Browser DevTools Elements / DOM inspector',
    'Ctrl + U : View raw HTML page source',
  ],
  summaryPoints: [
    BilingualText(hi: '`<!DOCTYPE html>` ब्राउज़र को स्टैंडर्ड्स मोड में चलाता है और `lang` SEO/a11y सुधारता है।', en: '`<!DOCTYPE html>` activates Standards Mode while `lang` aids accessibility and SEO.'),
    BilingualText(hi: 'प्रत्येक पेज पर एक `<h1>` व एक `<main>` रखना और हेडिंग क्रम न तोड़ना सर्वोत्तम अभ्यास है।', en: 'Maintain one `<h1>`, one `<main>`, and unbroken heading ranks per document.'),
    BilingualText(hi: 'डेटा तालिकाओं में `<thead>`, `<tbody>`, `<caption>` और `scope` एट्रिब्यूट का प्रयोग करें।', en: 'Structure tabular data with `<thead>`, `<tbody>`, `<caption>`, and `scope`.'),
    BilingualText(hi: 'हर फॉर्म कंट्रोल के लिए `<label for="...">` और वैधता जांच (`required`, `pattern`) आवश्यक है।', en: 'Pair every form control with `<label for="...">` and native validation constraints.'),
    BilingualText(hi: 'संवेदनशील डेटा हेतु हमेशा `method="POST"` उपयोग करें।', en: 'Always use `method="POST"` for sensitive submissions such as logins.'),
    BilingualText(hi: 'सभी सूचनात्मक `<img>` में वर्णनात्मक `alt` और परफॉर्मेंस हेतु `loading="lazy"` लगाएं।', en: 'Provide meaningful `alt` text and `loading="lazy"` on content images.'),
  ],
  practicals: [
    PracticalTask(
      id: 'adca_4_p1',
      title: BilingualText(
        hi: 'सिमेंटिक छात्र पंजीकरण एवं पाठ्यक्रम पृष्ठ',
        en: 'Semantic Course Page & Validated Registration Form',
      ),
      objective: BilingualText(
        hi: 'सही HTML5 लैंडमार्क टैग, तालिका और नेटिव वैलिडेशन युक्त फॉर्म बनाना।',
        en: 'Construct a complete, accessible HTML5 page with landmarks, data table, and validated form.',
      ),
      toolName: 'VS Code + Live Server',
      duration: '40 mins',
      steps: [
        BilingualText(hi: '`index.html` बनाकर `! + Tab` से बॉयलरप्लेट और `<meta name="description">` जोड़ें।', en: 'Create `index.html`, expand boilerplate, and add description metadata.'),
        BilingualText(hi: '`<header>`, `<nav>`, `<main>`, `<section>`, `<aside>` और `<footer>` जोड़ें।', en: 'Add `<header>`, `<nav>`, `<main>`, `<section>`, `<aside>`, and `<footer>`.'),
        BilingualText(hi: 'फीस संरचना की `<table>` (`caption`, `thead`, `scope="col"`) बनाएं।', en: 'Build a semantic course fee `<table>` with `caption` and `scope="col"`.'),
        BilingualText(hi: 'नाम, ईमेल, 10-अंकीय फोन (`pattern="[0-9]{10}"`), कोर्स ड्रॉपडाउन और `method="POST"` फॉर्म बनाएं।', en: 'Create a registration form with email, 10-digit phone pattern validation, and `POST` method.'),
      ],
      expectedOutput: BilingualText(
        hi: 'W3C वैलिडेटर से शून्य त्रुटि वाला सुलभ और सुसंरचित HTML5 पेज।',
        en: 'Clean, accessible HTML5 page passing W3C Markup Validator with zero errors.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr4',
      title: BilingualText(
        hi: 'मल्टी-पेज सिमेंटिक इंस्टीट्यूट पोर्टल (केवल HTML5)',
        en: 'Multi-Page Semantic Institute Portal (Pure HTML5)',
      ),
      summary: BilingualText(
        hi: 'होम, कोर्स, फैकल्टी व एडमिशन फॉर्म वाले चार आपस में जुड़े सिमेंटिक HTML5 पृष्ठों की वेबसाइट तैयार करें जिसमें वीडियो गाइड, SEO मेटा टैग और कीबोर्ड एक्सेसिबिलिटी शामिल हो।',
        en: 'Build a 4-page interconnected institute website (`index`, `courses`, `faculty`, `admission`) featuring pure HTML5 semantics, video orientation, SEO tags, and full keyboard accessibility.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '3 Hours',
      technologies: ['HTML5', 'Semantic Landmarks', 'ARIA', 'Open Graph SEO'],
      deliverables: [
        BilingualText(hi: '4 लिंक्ड HTML5 फाइलें (`index`, `courses`, `faculty`, `admission`).', en: '4 cross-linked HTML5 pages with valid navigation.'),
        BilingualText(hi: 'W3C वैलिडेटर रिपोर्ट का स्क्रीनशॉट।', en: 'Clean W3C validation check confirmation.'),
      ],
      steps: [
        BilingualText(hi: 'सुसंगत `<header>` व `<nav>` के साथ चारों पृष्ठ जोड़ें।', en: 'Link all four pages using relative URLs inside a shared `<nav>`.'),
        BilingualText(hi: 'कोर्स पेज पर `<dl>` शब्दावली और `<figure>` आधारित लैब चित्र (`alt` सहित) लगाएं।', en: 'Use `<dl>` glossaries and `<figure>` lab images with descriptive `alt` text.'),
        BilingualText(hi: 'एडमिशन पेज पर `<fieldset>`, `<legend>` और पैटर्न वैलिडेशन जोड़ें।', en: 'Group admission form controls with `<fieldset>`, `<legend>`, and native validation.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक ऐसे `<input>` टैग का कोड लिखिए जो केवल 6 अंकों का भारतीय पिन कोड ही स्वीकार करे और खाली न छोड़ा जा सके।',
        en: 'Write an `<input>` tag that strictly requires a 6-digit numeric PIN code.',
      ),
      answer: BilingualText(
        hi: '`<label for="pin">PIN</label><input id="pin" name="pin" type="text" pattern="[0-9]{6}" maxlength="6" required title="6 digits only">`',
        en: '`<label for="pin">PIN</label><input id="pin" name="pin" type="text" pattern="[0-9]{6}" maxlength="6" required title="6 digits only">`',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'बाहरी लिंक में `target="_blank"` के साथ `rel="noopener noreferrer"` क्यों लगाना चाहिए?',
        en: 'Why should `rel="noopener noreferrer"` always accompany `target="_blank"`?',
      ),
      answer: BilingualText(
        hi: 'यह सुरक्षा जोखिम (Reverse Tabnabbing) को रोकता है जिससे नया खुला पेज आपके मूल टैब को `window.opener` के जरिए हाईजैक नहीं कर सकता और परफॉर्मेंस भी बेहतर रहती है।',
        en: 'It blocks reverse-tabnabbing attacks by preventing the newly opened tab from controlling `window.opener`, and isolates processes.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(id: 'adca_4_q1', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'HTML5 दस्तावेज़ की पहली पंक्ति `<!DOCTYPE html>` का मुख्य कार्य क्या है?', en: 'What is the primary role of `<!DOCTYPE html>` at the top of an HTML5 file?'),
      options: [BilingualText(hi: 'CSS फाइल जोड़ना', en: 'Link stylesheets'), BilingualText(hi: 'ब्राउज़र को स्टैंडर्ड्स मोड में रेंडर करने का निर्देश देना', en: 'Instruct browser to render in Standards Mode'), BilingualText(hi: 'JavaScript शुरू करना', en: 'Execute JavaScript'), BilingualText(hi: 'डेटाबेस जोड़ना', en: 'Connect database')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`<!DOCTYPE html>` क्वर्क्स मोड से बचाता है।', en: 'It triggers modern HTML5 Standards Mode rendering.')),
    ExamQuestion(id: 'adca_4_q2', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा टैग सिमेंटिक HTML5 लैंडमार्क नहीं है?', en: 'Which of the following is NOT a semantic HTML5 landmark element?'),
      options: [BilingualText(hi: '<main>', en: '<main>'), BilingualText(hi: '<nav>', en: '<nav>'), BilingualText(hi: '<div>', en: '<div>'), BilingualText(hi: '<footer>', en: '<footer>')],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`<div>` एक सामान्य नॉन-सिमेंटिक कंटेनर है।', en: '`<div>` carries no semantic meaning.')),
    ExamQuestion(id: 'adca_4_q3', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मोबाइल डिवाइस पर सही स्केलिंग सुनिश्चित करने वाला मेटा टैग कौन-सा है?', en: 'Which meta tag ensures proper responsive scaling on mobile screens?'),
      options: [BilingualText(hi: 'charset', en: 'charset'), BilingualText(hi: 'viewport', en: 'viewport'), BilingualText(hi: 'author', en: 'author'), BilingualText(hi: 'refresh', en: 'refresh')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`<meta name="viewport" content="width=device-width, initial-scale=1.0">` अनिवार्य है।', en: 'The viewport meta tag aligns CSS pixel width with device width.')),
    ExamQuestion(id: 'adca_4_q4', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'पासवर्ड और पंजीकरण फॉर्म के लिए कौन-सी HTTP विधि चुननी चाहिए?', en: 'Which form `method` should be used for passwords and registrations?'),
      options: [BilingualText(hi: 'GET', en: 'GET'), BilingualText(hi: 'POST', en: 'POST'), BilingualText(hi: 'SRC', en: 'SRC'), BilingualText(hi: 'HREF', en: 'HREF')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`POST` डेटा को URL में न दिखाकर अनुरोध बॉडी में भेजता है।', en: '`POST` keeps payloads out of the browser URL bar and logs.')),
    ExamQuestion(id: 'adca_4_q5', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'तालिका में दो स्तंभों (Columns) को मिलाने वाला एट्रिब्यूट कौन-सा है?', en: 'Which HTML attribute merges two table cells horizontally across columns?'),
      options: [BilingualText(hi: 'rowspan', en: 'rowspan'), BilingualText(hi: 'colspan', en: 'colspan'), BilingualText(hi: 'merge', en: 'merge'), BilingualText(hi: 'span', en: 'span')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`colspan` स्तंभ और `rowspan` पंक्तियाँ मिलाता है।', en: '`colspan` merges horizontally; `rowspan` merges vertically.')),
    ExamQuestion(id: 'adca_4_q6', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'स्क्रीन रीडर के लिए `<img>` में कौन-सा एट्रिब्यूट अनिवार्य है?', en: 'Which attribute on `<img>` is essential for accessibility and SEO?'),
      options: [BilingualText(hi: 'alt', en: 'alt'), BilingualText(hi: 'align', en: 'align'), BilingualText(hi: 'border', en: 'border'), BilingualText(hi: 'loop', en: 'loop')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`alt` छवि का वर्णनात्मक पाठ प्रदान करता है।', en: '`alt` provides alternative text for screen readers and failed loads.')),
    ExamQuestion(id: 'adca_4_q7', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'शब्द और परिभाषा की सूची बनाने के लिए कौन-से टैग उपयोग होते हैं?', en: 'Which tags define a description list of terms and definitions?'),
      options: [BilingualText(hi: '<ul>, <li>', en: '<ul>, <li>'), BilingualText(hi: '<ol>, <li>', en: '<ol>, <li>'), BilingualText(hi: '<dl>, <dt>, <dd>', en: '<dl>, <dt>, <dd>'), BilingualText(hi: '<table>, <tr>', en: '<table>, <tr>')],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`<dl>` में `<dt>` शब्द और `<dd>` उसकी व्याख्या रखता है।', en: '`<dl>` wraps `<dt>` terms and `<dd>` definitions.')),
    ExamQuestion(id: 'adca_4_q8', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'नियमित अभिव्यक्ति (Regex) द्वारा इनपुट जांचने वाला HTML5 एट्रिब्यूट कौन-सा है?', en: 'Which HTML5 attribute validates input against a regular expression?'),
      options: [BilingualText(hi: 'pattern', en: 'pattern'), BilingualText(hi: 'validate', en: 'validate'), BilingualText(hi: 'regex', en: 'regex'), BilingualText(hi: 'check', en: 'check')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`pattern="[0-9]{6}"` सीधे ब्राउज़र में प्रारूप जांचता है।', en: '`pattern` enforces regex matching natively before submit.')),
    ExamQuestion(id: 'adca_4_q9', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मुख्य विषय से संबंधित साइडबार सामग्री हेतु सबसे उपयुक्त टैग कौन-सा है?', en: 'Which tag semantically represents a sidebar related to main content?'),
      options: [BilingualText(hi: '<aside>', en: '<aside>'), BilingualText(hi: '<title>', en: '<title>'), BilingualText(hi: '<head>', en: '<head>'), BilingualText(hi: '<mark>', en: '<mark>')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`<aside>` सहायक या साइडबार सामग्री को चिह्नित करता है।', en: '`<aside>` marks tangentially related callouts or sidebars.')),
    ExamQuestion(id: 'adca_4_q10', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'नीचे की इमेजों को स्क्रॉल करने पर ही लोड करने वाला एट्रिब्यूट कौन-सा है?', en: 'Which attribute defers loading off-screen images until needed?'),
      options: [BilingualText(hi: 'loading="lazy"', en: 'loading="lazy"'), BilingualText(hi: 'preload="all"', en: 'preload="all"'), BilingualText(hi: 'defer="true"', en: 'defer="true"'), BilingualText(hi: 'async="img"', en: 'async="img"')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'नेटिव लेज़ी लोडिंग प्रारंभिक पेज लोड तेज़ करती है।', en: '`loading="lazy"` reduces initial network bytes and speeds load time.')),
    ExamQuestion(id: 'adca_4_q11', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: '`<label>` को किसी `<input>` से जोड़ने के लिए `<label>` का कौन-सा एट्रिब्यूट इनपुट के `id` से मिलना चाहिए?', en: 'Which `<label>` attribute must match an `<input>` element\'s `id`?'),
      options: [BilingualText(hi: 'name', en: 'name'), BilingualText(hi: 'for', en: 'for'), BilingualText(hi: 'type', en: 'type'), BilingualText(hi: 'rel', en: 'rel')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`<label for="email">` सीधे `id="email"` वाले इनपुट से जुड़ता है।', en: '`for` binds the label text to the target control\'s `id`.')),
    ExamQuestion(id: 'adca_4_q12', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'वीडियो में सबटाइटल/कैप्शन जोड़ने के लिए कौन-सा टैग उपयोग होता है?', en: 'Which child tag adds captions/subtitles inside `<video>`?'),
      options: [BilingualText(hi: '<caption-v>', en: '<caption-v>'), BilingualText(hi: '<track>', en: '<track>'), BilingualText(hi: '<subtext>', en: '<subtext>'), BilingualText(hi: '<alt>', en: '<alt>')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`<track kind="captions" src="...vtt">` WebVTT कैप्शन जोड़ता है।', en: '`<track>` attaches timed WebVTT captions or subtitles.')),
    ExamQuestion(id: 'adca_4_q13', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'केवल आइकन वाले क्लोज बटन को सुलभ बनाने के लिए क्या जोड़ें?', en: 'What makes an icon-only close `<button>` understandable to screen readers?'),
      options: [BilingualText(hi: 'aria-label="Close"', en: 'aria-label="Close"'), BilingualText(hi: 'style="color:red"', en: 'style="color:red"'), BilingualText(hi: 'font="bold"', en: 'font="bold"'), BilingualText(hi: 'class="x"', en: 'class="x"')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`aria-label` दृश्य पाठ न होने पर स्पष्ट एक्सेसिबल नाम देता है।', en: '`aria-label` supplies an explicit accessible name.')),
    ExamQuestion(id: 'adca_4_q14', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक स्वतंत्र ब्लॉग पोस्ट या समाचार कार्ड के लिए सबसे सही HTML5 टैग है:', en: 'Which HTML5 tag best wraps an independent blog post or news card?'),
      options: [BilingualText(hi: '<article>', en: '<article>'), BilingualText(hi: '<span>', en: '<span>'), BilingualText(hi: '<br>', en: '<br>'), BilingualText(hi: '<meta>', en: '<meta>')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`<article>` स्व-निहित व स्वतंत्र रूप से वितरित किए जाने योग्य सामग्री दर्शाता है।', en: '`<article>` represents self-contained, distributable content.')),
    ExamQuestion(id: 'adca_4_q15', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'ब्राउज़र HTML टैग्स से बनने वाली ट्री संरचना को क्या कहते हैं?', en: 'What is the hierarchical node tree generated by parsing HTML called?'),
      options: [BilingualText(hi: 'CSSOM', en: 'CSSOM'), BilingualText(hi: 'DOM', en: 'DOM'), BilingualText(hi: 'DNS', en: 'DNS'), BilingualText(hi: 'HTTP', en: 'HTTP')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'DOM (Document Object Model) पूरे पेज को ऑब्जेक्ट ट्री के रूप में दर्शाता है।', en: 'DOM exposes HTML nodes for CSS styling and JS interaction.')),
    ExamQuestion(id: 'adca_4_q16', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'संबंधित रेडियो बटन के एक समूह से केवल एक चुनने हेतु कौन-सा एट्रिब्यूट समान होना चाहिए?', en: 'Which attribute must match across radio buttons to enforce single selection?'),
      options: [BilingualText(hi: 'id', en: 'id'), BilingualText(hi: 'name', en: 'name'), BilingualText(hi: 'value', en: 'value'), BilingualText(hi: 'title', en: 'title')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'समान `name` वाले रेडियो बटन परस्पर अनन्य (mutually exclusive) समूह बनाते हैं।', en: 'Shared `name` groups radio inputs into a single-choice set.')),
    ExamQuestion(id: 'adca_4_q17', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'इमेज के साथ कैप्शन को सिमेंटिक रूप से जोड़ने वाले टैग्स कौन-से हैं?', en: 'Which pair of tags semantically binds an image with its caption?'),
      options: [BilingualText(hi: '<figure> और <figcaption>', en: '<figure> and <figcaption>'), BilingualText(hi: '<div> और <p>', en: '<div> and <p>'), BilingualText(hi: '<img> और <title>', en: '<img> and <title>'), BilingualText(hi: '<section> और <span>', en: '<section> and <span>')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`<figcaption>` सीधे `<figure>` मीडिया का वर्णन करता है।', en: '`<figure>` groups media and `<figcaption>` attaches its caption.')),
    ExamQuestion(id: 'adca_4_q18', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'उसी वेब पेज पर किसी ID वाले सेक्शन पर जाने हेतु `href` क्या होगा?', en: 'How do you link to a section with `id="contact"` on the same page?'),
      options: [BilingualText(hi: 'href="contact"', en: 'href="contact"'), BilingualText(hi: 'href="#contact"', en: 'href="#contact"'), BilingualText(hi: 'href=".contact"', en: 'href=".contact"'), BilingualText(hi: 'href="/contact"', en: 'href="/contact"')],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`#` फ्रैगमेंट पहचानकर्ता उसी पृष्ठ के ID तत्व पर स्क्रॉल करता है।', en: 'Prefixing the target ID with `#` creates an in-page anchor link.')),
    ExamQuestion(id: 'adca_4_q19', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'HTML `<table>` में एक्सेसिबिलिटी हेतु हेडर सेल (`<th>`) में कौन-सा एट्रिब्यूट जोड़ा जाता है?', en: 'Which attribute on `<th>` clarifies whether it labels a row or column?'),
      options: [BilingualText(hi: 'scope', en: 'scope'), BilingualText(hi: 'align', en: 'align'), BilingualText(hi: 'valign', en: 'valign'), BilingualText(hi: 'border', en: 'border')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`scope="col"` या `scope="row"` स्क्रीन रीडर को सही संबंध बताता है।', en: '`scope="col"` and `scope="row"` explicitly map header cells.')),
    ExamQuestion(id: 'adca_4_q20', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सोशल मीडिया शेयर प्रीव्यू कार्ड के लिए कौन-से मेटा टैग प्रयुक्त होते हैं?', en: 'Which meta tags power rich preview cards when links are shared on social media?'),
      options: [BilingualText(hi: 'Open Graph (`og:*`)', en: 'Open Graph (`og:*`)'), BilingualText(hi: 'FTP Tags', en: 'FTP Tags'), BilingualText(hi: 'SQL Meta', en: 'SQL Meta'), BilingualText(hi: 'SMTP Headers', en: 'SMTP Headers')],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`og:title`, `og:description`, `og:image` कार्ड प्रीव्यू नियंत्रित करते हैं।', en: 'Open Graph (`og:*`) tags control title, snippet, and preview image.')),
    ExamQuestion(id: 'adca_4_fb1', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'हिंदी और अन्य भाषाओं के सही प्रदर्शन हेतु `<meta charset="________">` प्रयुक्त होता है।', en: 'Standard Unicode character encoding declared in HTML5 is `<meta charset="________">`.'),
      acceptedAnswers: ['utf-8', 'utf8'],
      explanation: BilingualText(hi: 'UTF-8 देवनागरी सहित लगभग सभी लिपियों का समर्थन करता है।', en: 'UTF-8 supports global scripts including Hindi Devanagari.')),
    ExamQuestion(id: 'adca_4_fb2', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी फॉर्म फील्ड को भरना अनिवार्य बनाने हेतु ________ एट्रिब्यूट जोड़ा जाता है।', en: 'The boolean attribute forcing a user to fill an input before submit is ________.'),
      acceptedAnswers: ['required'],
      explanation: BilingualText(hi: '`required` खाली फील्ड होने पर ब्राउज़र द्वारा सबमिशन रोकता है।', en: '`required` triggers native empty-field validation.')),
    ExamQuestion(id: 'adca_4_fb3', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'HTML में सबसे बड़ी व मुख्य शीर्षक हेडिंग ________ टैग से बनती है।', en: 'The highest-level primary heading tag in HTML is ________.'),
      acceptedAnswers: ['h1', '<h1>'],
      explanation: BilingualText(hi: 'प्रत्येक पृष्ठ पर सामान्यतः एक मुख्य `<h1>` होना चाहिए।', en: 'Use one `<h1>` per page for clear hierarchy and SEO.')),
    ExamQuestion(id: 'adca_4_fb4', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'HTML5 में ऑडियो और वीडियो प्लेयर के बटन दिखाने हेतु ________ एट्रिब्यूट लगाते हैं।', en: 'Adding the ________ attribute displays play/pause/volume UI on `<audio>` and `<video>`.'),
      acceptedAnswers: ['controls'],
      explanation: BilingualText(hi: '`controls` के बिना मीडिया तत्व में यूजर बटन नहीं दिखते।', en: 'Without `controls`, browsers hide built-in playback buttons.')),
    ExamQuestion(id: 'adca_4_fb5', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'HTML में दो पंक्तियों (Rows) को ऊर्ध्वाधर मिलाने वाला एट्रिब्यूट ________ है।', en: 'The table attribute that merges cells vertically across rows is ________.'),
      acceptedAnswers: ['rowspan'],
      explanation: BilingualText(hi: '`rowspan` पंक्तियाँ और `colspan` स्तंभ मिलाता है।', en: '`rowspan` spans a cell across multiple table rows.')),
    ExamQuestion(id: 'adca_4_fb6', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'बाहरी लिंक को नए टैब में खोलने हेतु `target="________"` उपयोग होता है।', en: 'To open a hyperlink in a new browser tab, set `target="________"`.'),
      acceptedAnswers: ['_blank'],
      explanation: BilingualText(hi: 'सुरक्षा हेतु `rel="noopener noreferrer"` भी साथ लगाएं।', en: 'Always pair `_blank` with `rel="noopener noreferrer"`.')),
    ExamQuestion(id: 'adca_4_fb7', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'संबंधित फॉर्म फील्ड को चारों ओर से समूहित करने वाला टैग ________ है।', en: 'The semantic HTML tag that groups related form inputs with a border is ________.'),
      acceptedAnswers: ['fieldset', '<fieldset>'],
      explanation: BilingualText(hi: '`<fieldset>` के अंदर `<legend>` समूह का शीर्षक देता है।', en: '`<fieldset>` pairs with `<legend>` to label input groups.')),
    ExamQuestion(id: 'adca_4_fb8', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'ईमेल ऐप खोलने वाले हाइपरलिंक का प्रोटोकॉल प्रीफिक्स ________ होता है।', en: 'Hyperlinks that launch the user\'s email client begin with the ________ scheme.'),
      acceptedAnswers: ['mailto:', 'mailto'],
      explanation: BilingualText(hi: '`href="mailto:info@example.org"` सीधे ईमेल ड्राफ्ट खोलता है।', en: '`mailto:` creates clickable email links.')),
    ExamQuestion(id: 'adca_4_fb9', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एम्बेडेड `<iframe>` की सुरक्षा सीमित करने वाला एट्रिब्यूट ________ है।', en: 'The attribute that restricts script/form privileges inside an `<iframe>` is ________.'),
      acceptedAnswers: ['sandbox'],
      explanation: BilingualText(hi: '`sandbox` अविश्वसनीय एम्बेडेड पेज से मुख्य साइट की रक्षा करता है।', en: '`sandbox` isolates untrusted embedded frames.')),
    ExamQuestion(id: 'adca_4_fb10', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी पेज का मुख्य, अद्वितीय कंटेंट ________ सिमेंटिक टैग में रखा जाता है।', en: 'A page\'s unique primary content belongs inside the ________ landmark tag.'),
      acceptedAnswers: ['main', '<main>'],
      explanation: BilingualText(hi: '`<main>` में हेडर/फुटर जैसी दोहराई सामग्री नहीं रखी जाती।', en: 'Include only one `<main>` landmark per HTML page.')),
    ExamQuestion(id: 'adca_4_tf1', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'HTML एक कंपाइल की जाने वाली प्रोग्रामिंग भाषा है जिसमें लूप व वेरिएबल होते हैं।', en: 'HTML is a compiled programming language with loops and variables.'),
      options: trueFalseOptions, correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। HTML संरचना बताने वाली मार्कअप भाषा है।', en: 'False. HTML is a markup language defining structure, not logic.')),
    ExamQuestion(id: 'adca_4_tf2', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'आधुनिक वेबसाइट का पूरा लेआउट `<table>` टैग से बनाना सर्वोत्तम अभ्यास है।', en: 'Building entire website page layouts with `<table>` tags is recommended practice.'),
      options: trueFalseOptions, correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। लेआउट हेतु CSS Flexbox/Grid और डेटा हेतु केवल `<table>` प्रयोग होता है।', en: 'False. Reserve `<table>` for tabular data; use CSS Grid/Flexbox for layout.')),
    ExamQuestion(id: 'adca_4_tf3', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक ही HTML पेज पर केवल एक मुख्य `<main>` तत्व होना चाहिए।', en: 'Each HTML page should contain only one primary `<main>` element.'),
      options: trueFalseOptions, correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। यह स्क्रीन रीडर की "Skip to main content" सुविधा को सही चलाता है।', en: 'True. Unique `<main>` landmarks improve keyboard navigation.')),
    ExamQuestion(id: 'adca_4_tf4', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`required` और `pattern` लगाने के बाद सर्वर-साइड वैलिडेशन की कोई आवश्यकता नहीं रहती।', en: 'Using HTML5 `required` and `pattern` eliminates the need for server-side validation.'),
      options: trueFalseOptions, correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। क्लाइंट-साइड जांच आसानी से बायपास हो सकती है; सर्वर वैलिडेशन अनिवार्य है।', en: 'False. Browser validation is UX-only; servers must always validate inputs.')),
    ExamQuestion(id: 'adca_4_tf5', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`<strong>` दृश्य बोल्ड करने के साथ-साथ सिमेंटिक महत्व भी दर्शाता है।', en: '`<strong>` conveys semantic importance in addition to bold styling.'),
      options: trueFalseOptions, correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। स्क्रीन रीडर `<strong>` पर विशेष ज़ोर देता है।', en: 'True. Screen readers emphasize `<strong>` content.')),
    ExamQuestion(id: 'adca_4_tf6', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`<input>` और `<img>` वॉइड तत्व हैं जिन्हें क्लोजिंग टैग की आवश्यकता नहीं होती।', en: '`<input>` and `<img>` are void elements requiring no closing tag.'),
      options: trueFalseOptions, correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। ये कोई आंतरिक चाइल्ड कंटेंट नहीं रखते।', en: 'True. Void elements cannot contain inner children.')),
    ExamQuestion(id: 'adca_4_tf7', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'बटन बनाने हेतु `<div onclick="...">` मूल `<button>` से अधिक सुलभ (accessible) होता है।', en: '`<div onclick="...">` is more accessible than a native `<button>` element.'),
      options: trueFalseOptions, correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। मूल `<button>` में कीबोर्ड फोकस, Enter/Space और ARIA भूमिका पहले से मिलती है।', en: 'False. Native `<button>` includes built-in keyboard and assistive support.')),
    ExamQuestion(id: 'adca_4_tf8', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`GET` विधि फॉर्म के मान URL में प्रदर्शित करती है।', en: 'The `GET` form method appends field values visibly in the URL query string.'),
      options: trueFalseOptions, correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। इसलिए पासवर्ड हेतु `GET` कभी नहीं उपयोग करना चाहिए।', en: 'True. Never use `GET` for passwords or private data.')),
    ExamQuestion(id: 'adca_4_tf9', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'इमेज के `width` और `height` लिखने से लेआउट शिफ्ट (CLS) कम होता है।', en: 'Specifying `width` and `height` on `<img>` reduces Cumulative Layout Shift (CLS).'),
      options: trueFalseOptions, correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। ब्राउज़र चित्र डाउनलोड होने से पहले ही सही स्थान सुरक्षित रख लेता है।', en: 'True. Browsers reserve aspect-ratio space before the image arrives.')),
    ExamQuestion(id: 'adca_4_tf10', courseId: 'adca', chapterId: 'adca_4', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'HTML5 में `lang` एट्रिब्यूट केवल सजावट के लिए होता है और स्क्रीन रीडर पर कोई प्रभाव नहीं डालता।', en: 'The `lang` attribute on `<html>` is decorative and ignored by screen readers.'),
      options: trueFalseOptions, correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। स्क्रीन रीडर उच्चारण भाषा चुनने हेतु `lang` का प्रत्यक्ष उपयोग करते हैं।', en: 'False. Assistive technologies pick pronunciation rules directly from `lang`.')),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: '`<!DOCTYPE html>` क्यों आवश्यक है?', en: 'Why is `<!DOCTYPE html>` necessary?'), answer: BilingualText(hi: 'यह ब्राउज़र को आधुनिक HTML5 Standards Mode में पेज रेंडर करने को कहता है और लेगेसी Quirks Mode की असंगतियों से बचाता है।', en: 'It instructs browsers to use modern Standards Mode, avoiding inconsistent legacy Quirks Mode rendering.')),
    ShortQuestion(question: BilingualText(hi: 'सिमेंटिक HTML के तीन लाभ लिखिए।', en: 'List three benefits of semantic HTML.'), answer: BilingualText(hi: '1) बेहतर सर्च इंजन रैंकिंग (SEO), 2) स्क्रीन रीडर एक्सेसिबिलिटी, और 3) कोड पढ़ने व रखरखाव में आसानी।', en: '1) Stronger SEO comprehension, 2) improved screen-reader accessibility, and 3) cleaner maintainable code.')),
    ShortQuestion(question: BilingualText(hi: 'ब्लॉक और इनलाइन तत्वों में उदाहरण सहित अंतर बताइए।', en: 'Differentiate block and inline elements with examples.'), answer: BilingualText(hi: 'ब्लॉक तत्व (`div`, `p`, `h1`) नई लाइन से शुरू होकर पूरी चौड़ाई लेते हैं, जबकि इनलाइन (`span`, `a`, `strong`) उसी लाइन में आवश्यक स्थान लेते हैं।', en: 'Block elements (`div`, `p`, `h1`) occupy full width on a new line; inline elements (`span`, `a`, `strong`) flow inline taking content width.')),
    ShortQuestion(question: BilingualText(hi: '`<article>` और `<section>` में क्या अंतर है?', en: 'What separates `<article>` from `<section>`?'), answer: BilingualText(hi: '`<article>` स्वतंत्र रूप से साझा करने योग्य इकाई (जैसे ब्लॉग पोस्ट) है, जबकि `<section>` किसी पेज का विषयगत भाग है।', en: '`<article>` is self-contained and reusable standalone; `<section>` groups thematically related content inside a page.')),
    ShortQuestion(question: BilingualText(hi: '`GET` और `POST` फॉर्म विधि में मुख्य अंतर क्या है?', en: 'Compare `GET` and `POST` HTTP form methods.'), answer: BilingualText(hi: '`GET` डेटा URL क्वेरी स्ट्रिंग में भेजता है (सर्च हेतु), जबकि `POST` अनुरोध बॉडी में (लॉगिन/संवेदनशील डेटा हेतु)।', en: '`GET` exposes parameters in the URL (ideal for searches); `POST` sends payloads in the request body (required for sensitive submissions).')),
    ShortQuestion(question: BilingualText(hi: 'HTML `<img>` में `alt` और `loading="lazy"` क्यों लगाएं?', en: 'Why include `alt` and `loading="lazy"` on images?'), answer: BilingualText(hi: '`alt` दृष्टिबाधित उपयोगकर्ताओं व SEO हेतु विवरण देता है, जबकि `loading="lazy"` नीचे के चित्र बाद में लोड कर गति बढ़ाता है।', en: '`alt` aids accessibility/SEO and fallback display; `loading="lazy"` defers off-screen downloads to speed initial load.')),
    ShortQuestion(question: BilingualText(hi: '`colspan` और `rowspan` का उद्देश्य लिखिए।', en: 'Explain `colspan` and `rowspan` in HTML tables.'), answer: BilingualText(hi: '`colspan` एक सेल को कई स्तंभों में और `rowspan` कई पंक्तियों में विस्तारित (मर्ज) करता है।', en: '`colspan` spans a cell horizontally across columns; `rowspan` spans vertically across rows.')),
    ShortQuestion(question: BilingualText(hi: 'ARIA का पहला नियम क्या है?', en: 'What is the First Rule of ARIA?'), answer: BilingualText(hi: 'यदि कोई मूल सिमेंटिक HTML तत्व (जैसे `<button>`, `<nav>`) काम कर सकता है, तो हमेशा उसी का प्रयोग करें—अनावश्यक ARIA न जोड़ें।', en: 'Always prefer native semantic HTML elements (like `<button>`) over generic tags patched with ARIA attributes.')),
    ShortQuestion(question: BilingualText(hi: 'DOM से क्या तात्पर्य है?', en: 'What is the DOM?'), answer: BilingualText(hi: 'DOM (Document Object Model) ब्राउज़र द्वारा HTML से निर्मित पैरेंट-चाइल्ड नोड्स का लाइव ट्री स्ट्रक्चर है।', en: 'DOM is the live parent-child object tree created by the browser from HTML so CSS and JS can interact with it.')),
    ShortQuestion(question: BilingualText(hi: '`rel="noopener noreferrer"` कब और क्यों प्रयुक्त होता है?', en: 'When and why do we use `rel="noopener noreferrer"`?'), answer: BilingualText(hi: 'जब बाहरी लिंक `target="_blank"` से नए टैब में खोला जाता है, तब Reverse Tabnabbing हमले से बचने हेतु।', en: 'Whenever opening external links via `target="_blank"` to block reverse-tabnabbing attacks via `window.opener`.')),
  ],
  longQuestions: [
    LongQuestion(question: BilingualText(hi: 'HTML5 सिमेंटिक वेब क्या है? प्रमुख लैंडमार्क टैग्स (`header`, `nav`, `main`, `article`, `section`, `aside`, `footer`) की भूमिका समझाइए।', en: 'Explain the HTML5 semantic web and describe the exact purpose of all major landmark elements.'),
      outlineAnswer: BilingualText(hi: '1. परिचय: नॉन-सिमेंटिक `div` की सीमाएं और अर्थपूर्ण टैग की आवश्यकता।\n2. सभी 7 लैंडमार्क टैग्स की भूमिका और सही नेस्टिंग नियम।\n3. एक ASCII/संरचनात्मक उदाहरण लेआउट।\n4. SEO, एक्सेसिबिलिटी और मेंटेनेबिलिटी पर सकारात्मक प्रभाव।', en: '1. Rationale: Replacing `div` soup with meaningful structure.\n2. Exact roles of `<header>`, `<nav>`, `<main>`, `<article>`, `<section>`, `<aside>`, and `<footer>`.\n3. Diagram/snippet layout.\n4. Impact on SEO crawlers, screen readers, and team maintainability.')),
    LongQuestion(question: BilingualText(hi: 'HTML5 फॉर्म्स, लेबलिंग, आधुनिक इनपुट टाइप, नेटिव वैलिडेशन और GET बनाम POST सुरक्षा का वर्णन कीजिए।', en: 'Provide a detailed guide to HTML5 forms covering labels, input types, native validation, and GET vs POST security.'),
      outlineAnswer: BilingualText(hi: '1. फॉर्म संरचना और `<label for="id">` का महत्व।\n2. इनपुट प्रकार: `email`, `number`, `date`, `tel`, `range`, `file`, रेडियो/चेकबॉक्स।\n3. वैलिडेशन एट्रिब्यूट्स: `required`, `pattern`, `min`/`max`, `minlength`।\n4. GET बनाम POST तुलना तथा सर्वर-साइड वैलिडेशन की अनिवार्यता।', en: '1. Form boilerplate and mandatory `<label for>` pairing.\n2. Native input types enhancing UX and mobile keyboards.\n3. Client-side constraints (`required`, `pattern`, `min/max`).\n4. GET vs POST security comparison plus why server-side validation remains essential.')),
    LongQuestion(question: BilingualText(hi: 'HTML5 में एक्सेसिबिलिटी (a11y) और ऑन-पेज SEO के लिए किन-किन सर्वोत्तम अभ्यासों का पालन करना चाहिए?', en: 'Discuss essential HTML5 best practices for web accessibility (a11y) and on-page SEO.'),
      outlineAnswer: BilingualText(hi: '1. `lang` एट्रिब्यूट, `<title>`, `<meta name="description">`, और Open Graph टैग।\n2. सही `<h1>`–`<h6>` क्रम और `<main>` लैंडमार्क।\n3. छवियों में वर्णनात्मक `alt`, मीडिया में `<track>` कैप्शन, और तालिका में `scope`।\n4. कीबोर्ड नेविगेशन, मूल `<button>` और `aria-label` का विवेकपूर्ण उपयोग।', en: '1. Metadata: `lang`, `<title>`, description, Open Graph.\n2. Heading hierarchy (`h1`–`h6`) and single `<main>`.\n3. Media/Tables: descriptive `alt`, `<track>` captions, `<th scope>`.\n4. Interaction: keyboard operability, native controls, thoughtful `aria-label`.')),
    LongQuestion(question: BilingualText(hi: 'HTML5 तालिकाओं (`<table>`) और सूचियों (`<ul>`, `<ol>`, `<dl>`) की संरचना को उपयुक्त कोड उदाहरण सहित समझाइए।', en: 'Explain accessible HTML5 tables and all three list types with clear markup examples.'),
      outlineAnswer: BilingualText(hi: '1. डेटा बनाम लेआउट नियम: `<table>` केवल सारणीबद्ध डेटा हेतु।\n2. `<caption>`, `<thead>`, `<tbody>`, `<tfoot>`, `scope`, `colspan`, `rowspan`।\n3. तीनों सूचियां (`<ul>`, `<ol>`, `<dl>`) और नेस्टिंग उदाहरण।', en: '1. Tables strictly for tabular data.\n2. Semantics: `<caption>`, `<thead>`, `<tbody>`, `<tfoot>`, `scope`, `colspan`, `rowspan`.\n3. Lists: unordered, ordered, description (`<dt>/<dd>`) with code examples.')),
    LongQuestion(question: BilingualText(hi: 'DOM ट्री क्या है? ब्राउज़र द्वारा HTML5 दस्तावेज़ को लोड व रेंडर करने और मल्टीमीडिया (`img`, `video`, `audio`, `iframe`) संभालने की प्रक्रिया स्पष्ट कीजिए।', en: 'Explain the DOM tree and how HTML5 integrates responsive images, audio, video, and sandboxed iframes.'),
      outlineAnswer: BilingualText(hi: '1. DOM ट्री निर्माण व पैरेंट-चाइल्ड संबंध।\n2. रिस्पॉन्सिव इमेज (`alt`, `width/height`, `loading="lazy"`)।\n3. नेटिव `<audio>` व `<video>` (`controls`, `<source>`, `<track>`)।\n4. `<iframe>` सुरक्षा (`title`, `sandbox`)।', en: '1. Parsing HTML into the DOM tree.\n2. Image optimization (`alt`, explicit dimensions, lazy loading).\n3. Plugin-free `<audio>` and `<video>` with `<source>` and `<track>`.\n4. Sandboxing untrusted `<iframe>` embeds.')),
  ],
);
