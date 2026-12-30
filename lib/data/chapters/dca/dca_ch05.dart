import '../../../models/course_models.dart';

const Chapter dcaCh05 = Chapter(
  id: 'dca_5',
  courseId: 'dca',
  number: 5,
  title: BilingualText(
    hi: 'MS PowerPoint प्रेजेंटेशन व स्लाइड डिज़ाइन',
    en: 'MS PowerPoint Presentations & Slide Design',
  ),
  summary: BilingualText(
    hi: 'Slide Master, Slide Layouts, Themes, SmartArt, Charts & Multimedia, Transitions बनाम Animations, Action Buttons, Presenter View और प्रभावी स्लाइड डिज़ाइन सिद्धांत।',
    en: 'Mastery of Slide Master, Slide Layouts, Themes, SmartArt, charts and multimedia, Transitions vs Animations, Action Buttons, Presenter View, and slide design principles.',
  ),
  introduction: BilingualText(
    hi: 'प्रभावशाली विचार भी कमजोर प्रस्तुति के कारण श्रोताओं का ध्यान खो सकते हैं। MS PowerPoint विचारों को दृश्य कहानी (Visual Storytelling), स्पष्ट संरचना, SmartArt आरेखों, चार्ट्स और सुगम एनीमेशन के माध्यम से प्रस्तुत करने का अग्रणी सॉफ्टवेयर है। इस अध्याय में आप पेशेवर Slide Master प्रबंधन, सही Layout व Theme चयन, Transition व Animation में सटीक अंतर, Presenter View, हैंडआउट्स तथा विश्व-स्तरीय स्लाइड डिज़ाइन के सुनहरे नियम सीखेंगे।',
    en: 'Even brilliant ideas lose impact when delivered through cluttered slides. MS PowerPoint transforms raw concepts into clear visual stories using structured layouts, SmartArt diagrams, data charts, multimedia, and purposeful motion. In this chapter, you will master Slide Master branding, layouts and themes, Transitions vs Animations, hyperlinks and action buttons, Presenter View, handouts, and proven visual design principles.',
    simpleHi: 'अच्छे से अच्छा आइडिया भी बोरिंग और टेक्स्ट से भरी स्लाइड्स की वजह से फेल हो सकता है! PowerPoint का असली काम पन्नों पर पैराग्राफ चिपकाना नहीं, बल्कि अपनी बात को एक साफ-सुथरी विज़ुअल कहानी की तरह सामने वाले के दिमाग में उतारना है। इस चैप्टर में हम प्रोफेशनल टूल्स सीखेंगे—Slide Master से एक साथ पूरी 50 स्लाइड्स की ब्रांडिंग, SmartArt और लिंक्ड चार्ट्स, Transition व Animation का सही इस्तेमाल, Presenter View और हैंडआउट/वीडियो एक्सपोर्ट।',
    simpleEn: 'Even a great idea falls flat when buried inside crowded, messy slides. MS PowerPoint is not about pasting paragraphs onto rectangles—it is about telling a sharp visual story people actually remember. In this chapter, you will learn how pros build consistent decks with Slide Master, SmartArt, linked Excel charts, tasteful Transitions and Animations, interactive Action Buttons, Presenter View, and crisp PDF/video exports.',
  ),
  durationMinutes: 85,
  notes: [
    NoteSection(
      id: 'dca_5_n1',
      tag: BilingualText(hi: 'परिचय', en: 'Foundations'),
      heading: BilingualText(
        hi: '1. प्रेजेंटेशन, स्लाइड्स और PowerPoint Views',
        en: '1. Presentations, Slides & Core PowerPoint Views',
      ),
      content: BilingualText(
        hi: 'MS PowerPoint (`.pptx`) में प्रत्येक पृष्ठ को Slide कहते हैं। कार्य के अनुसार इसमें पाँच प्रमुख दृश्य (Views) होते हैं: Normal View (निर्माण व संपादन), Slide Sorter View (सभी स्लाइड्स के थंबनेल पुनर्व्यवस्थित करने हेतु), Notes Page, Reading View और Slide Show View (F5)।',
        en: 'Each page inside a PowerPoint deck (`.pptx`) is a Slide. Five core views support distinct stages: Normal View (editing), Slide Sorter View (reordering thumbnails and timing), Notes Page (speaker scripts), Reading View, and Slide Show View (F5 full-screen delivery).',
        simpleHi: 'PowerPoint फाइल (`.pptx`) के हर पन्ने को Slide कहते हैं। काम के अलग-अलग पड़ाव पर इसके 5 Views बड़े काम आते हैं: नॉर्मल एडिटिंग के लिए Normal View, सारी स्लाइड्स का क्रम आगे-पीछे जमाने के लिए Slide Sorter View (सारे छोटे थंबनेल एक साथ दिखते हैं!), अपने बोलने वाले नोट्स लिखने के लिए Notes Page, आराम से पढ़ने के लिए Reading View, और स्टेज पर फुल-स्क्रीन चलाने के लिए Slide Show (`F5`)।',
        simpleEn: 'Each page in a PowerPoint file (`.pptx`) is a Slide, and switching Views makes every stage smoother: Normal View is your workbench for building slides; Slide Sorter lays every thumbnail out like cards on a table so reordering is effortless; Notes Page holds your speaking script; Reading View previews inside a window; and `F5` launches full-screen Slide Show mode when it is showtime.',
      ),
      keyPoints: [
        BilingualText(hi: 'आधुनिक डिस्प्ले हेतु 16:9 Widescreen अनुपात मानक है (4:3 पुराना मानक)।', en: '16:9 Widescreen is the modern standard aspect ratio (4:3 is legacy).'),
        BilingualText(hi: 'Speaker Notes केवल Presenter View में वक्ता को दिखते हैं, दर्शकों की स्क्रीन पर नहीं।', en: 'Speaker Notes remain visible only to the presenter, never on the audience screen.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n2',
      tag: BilingualText(hi: 'Slide Master', en: 'Slide Master'),
      heading: BilingualText(
        hi: '2. Slide Master: संपूर्ण डेक का केंद्रीय नियंत्रण',
        en: '2. Slide Master: Central Control for Consistent Design',
      ),
      content: BilingualText(
        hi: 'Slide Master (View -> Slide Master) प्रेजेंटेशन का शीर्ष-स्तरीय ब्लूप्रिंट है। जब आप शीर्ष मास्टर स्लाइड पर कंपनी का लोगो, फॉन्ट जोड़ी, रंग, फुटर या पृष्ठभूमि जोड़ते हैं, तो वे सभी 50–100 स्लाइड्स पर एक साथ स्वतः लागू हो जाते हैं—अलग-अलग हर स्लाइड को संपादित करने की आवश्यकता नहीं पड़ती।',
        en: 'Slide Master (View -> Slide Master) is the top-level blueprint controlling an entire deck. Adding a logo, brand font, footer, background graphic, or color rule on the master slide applies instantly across every slide in the presentation, saving hours of repetitive editing.',
        simpleHi: 'सोचिए आपके पास 60 स्लाइड्स हैं और कंपनी का लोगो हर स्लाइड के कोने में लगाना है। क्या आप 60 बार कॉपी-पेस्ट करेंगे? बिल्कुल नहीं! सीधे View -> Slide Master खोलिए और सबसे ऊपर वाली मुख्य मास्टर स्लाइड पर लोगो, फॉन्ट या फुटर एक बार लगा दीजिए। जैसे ही आप मास्टर व्यू बंद करेंगे, सभी 60 स्लाइड्स पर वह एक साथ बिल्कुल एक ही जगह लग जाएगा—बाद में बदलना हो तो भी बस एक जगह बदलिए!',
        simpleEn: 'Need your company logo, brand font, and footer sitting cleanly on all 60 slides? Please do not paste them 60 times! Open View -> Slide Master and edit the single top master slide once. Close Master View and every slide in the entire deck inherits those exact changes automatically—and if the logo changes next month, you update it in one spot instead of sixty.',
      ),
      advantages: [
        BilingualText(hi: 'पूरी प्रस्तुति में एकरूप ब्रांडिंग व लोगो स्थिति सुनिश्चित होती है।', en: 'Guarantees unified branding and identical logo placement deck-wide.'),
        BilingualText(hi: 'एक ही स्थान पर फॉन्ट या रंग बदलकर सभी स्लाइड्स तुरंत अपडेट होती हैं।', en: 'Global font or palette changes propagate instantly from one place.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n3',
      tag: BilingualText(hi: 'Themes & Layouts', en: 'Themes & Layouts'),
      heading: BilingualText(
        hi: '3. Slide Layouts और Design Themes / Variants',
        en: '3. Slide Layouts, Design Themes & Variants',
      ),
      content: BilingualText(
        hi: 'Slide Layout तय करता है कि स्लाइड पर शीर्षक, बुलेट, चित्र या चार्ट बॉक्स कहाँ स्थित होंगे—जैसे Title Slide, Title and Content, Two Content, Comparison और Blank। Design टैब की Themes एक क्लिक में रंग पैलेट, फॉन्ट और इफेक्ट सेट बदलती हैं, जबकि Variants उसी थीम के अलग रंग संयोजन देते हैं।',
        en: 'Slide Layouts define structured content boxes—such as Title Slide, Title and Content, Two Content, Comparison, Section Header, and Blank. Themes on the Design tab swap colors, fonts, and effects coherently, while Variants supply alternate palettes for the same theme.',
        simpleHi: 'Slide Layout एक बने-बनाए ढाँचे जैसा है—आपको खुद बॉक्स खींचकर एलाइन करने की ज़रूरत नहीं, बस तय कीजिए कि Title Slide चाहिए, दो चीज़ों की तुलना के लिए Comparison, या खाली स्लाइड के लिए Blank। ऊपर से Design टैब की Theme एक क्लिक में पूरी प्रेजेंटेशन का मूड (रंग, फॉन्ट, लुक) सजा देती है, और Variants उसी थीम के अलग कलर ऑप्शन देता है।',
        simpleEn: 'Slide Layouts act like clean pre-measured templates—pick Title Slide, Two Content, Comparison, or Blank instead of dragging text boxes around awkwardly. On top of that, a Theme on the Design tab coordinates fonts, colors, and effects across every slide in one click, while Variants let you audition fresh color palettes without losing that unified look.',
      ),
    ),
    NoteSection(
      id: 'dca_5_n4',
      tag: BilingualText(hi: 'स्लाइड डिज़ाइन नियम', en: 'Design Rules'),
      heading: BilingualText(
        hi: '4. प्रभावी स्लाइड डिज़ाइन सिद्धांत (6×6 नियम व कंट्रास्ट)',
        en: '4. Effective Slide Design Principles (6×6 Rule & Contrast)',
      ),
      content: BilingualText(
        hi: 'दर्शक स्लाइड पढ़ने नहीं, वक्ता को सुनने आते हैं। इसलिए स्लाइड्स को टेक्स्ट पैराग्राफ से भरने के बजाय संक्षिप्त, उच्च-कंट्रास्ट और दृश्य-प्रधान बनाना चाहिए। Whitespace (खाली स्थान) आँखों को आराम देता है और मुख्य संदेश पर ध्यान केंद्रित करता है।',
        en: 'Audiences come to listen to the speaker, not read walls of text. High-impact slides favor brevity, strong visual contrast, readable typography, and generous whitespace so every slide communicates one clear idea at a glance.',
        simpleHi: 'एक सीधी बात हमेशा याद रखिए—ऑडियंस आपको सुनने आई है, स्क्रीन पर निबंध पढ़ने नहीं! अगर स्लाइड पर लंबे पैराग्राफ लिख देंगे, तो लोग पढ़ते रह जाएँगे और आपकी बात मिस कर देंगे। छोटे-छोटे पॉइंट्स लिखिए (6×6 रूल जैसी सादगी), साफ रंग चुनिए (गहरे पर हल्का या हल्के पर गहरा टेक्स्ट), और स्लाइड पर थोड़ी खुली खाली जगह (Whitespace) ज़रूर छोड़िए ताकि मुख्य बात एक सेकंड में आँखों को पकड़ में आ जाए।',
        simpleEn: 'Never forget why people are in the room: they came to hear you speak, not read a textbook off the wall! Keep text punchy (roughly the 6×6 rule as a guide), pick high-contrast colors that stay readable from the back row, and embrace generous empty space (whitespace). Clean, uncluttered slides make you look instantly more confident.',
      ),
      keyPoints: [
        BilingualText(hi: '6×6 नियम: प्रति स्लाइड लगभग 6 बुलेट और प्रति बुलेट 6–8 शब्दों से अधिक न रखें।', en: '6×6 Rule: aim for at most ~6 concise bullets per slide and ~6–8 words per bullet.'),
        BilingualText(hi: 'कम से कम 24–28 pt बॉडी टेक्स्ट और 36–44 pt शीर्षक रखें।', en: 'Keep body text around 24–28 pt and headings around 36–44 pt for room visibility.'),
        BilingualText(hi: 'उच्च कंट्रास्ट: गहरे बैकग्राउंड पर हल्का टेक्स्ट या हल्के पर गहरा टेक्स्ट उपयोग करें।', en: 'Maintain strong contrast: dark text on light backgrounds or light text on dark.'),
        BilingualText(hi: 'एक स्लाइड में 2 से अधिक फॉन्ट परिवार और 3–4 से अधिक रंग न मिलाएँ।', en: 'Stick to at most 2 font families and a cohesive palette of 3–4 colors.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n5',
      tag: BilingualText(hi: 'SmartArt', en: 'SmartArt'),
      heading: BilingualText(
        hi: '5. SmartArt ग्राफिक्स द्वारा प्रक्रिया व पदानुक्रम दिखाना',
        en: '5. Visualizing Processes & Hierarchies with SmartArt',
      ),
      content: BilingualText(
        hi: 'SmartArt (Insert -> SmartArt) साधारण बुलेट सूची को तुरंत आकर्षक आरेखों में बदल देता है। इसकी श्रेणियों में List, Process (चरणबद्ध प्रवाह), Cycle (दोहराए जाने वाले चक्र), Hierarchy (संगठन चार्ट), Relationship और Pyramid शामिल हैं।',
        en: 'SmartArt (Insert -> SmartArt) converts plain bullet lists into structured diagrams instantly. Key families include List, Process (step sequences), Cycle (recurring loops), Hierarchy (org charts), Relationship, and Pyramid.',
        simpleHi: 'जब स्लाइड पर 4–5 बुलेट पॉइंट बोरिंग लगने लगें, तो SmartArt जादू कर देता है! पहले से लिखे पॉइंट्स पर राइट-क्लिक करके "Convert to SmartArt" दबाइए या Insert -> SmartArt चुनिए। स्टेप्स दिखाने के लिए Process, गोल घूमने वाले चक्र के लिए Cycle, और कंपनी के बॉस-से-टीम स्ट्रक्चर के लिए Hierarchy—कुछ ही सेकंड में स्लाइड किसी ग्राफिक डिज़ाइनर जैसी दिखने लगती है।',
        simpleEn: 'Plain bullet lists get sleepy fast. SmartArt turns those same bullets into crisp visual diagrams in two clicks! Show step-by-step workflows with Process, looping lifecycles with Cycle, team structures with Hierarchy, or layered priorities with Pyramid—instant designer polish with zero drawing skills needed.',
      ),
      example: BilingualText(
        hi: 'आप Home -> Convert to SmartArt द्वारा पहले से लिखी बुलेट सूची को एक क्लिक में Process या Cycle आरेख बना सकते हैं।',
        en: 'Select an existing bullet box and choose Home -> Convert to SmartArt to turn it into a Process or Cycle graphic in one click.',
      ),
    ),
    NoteSection(
      id: 'dca_5_n6',
      tag: BilingualText(hi: 'चार्ट व टेबल', en: 'Data Visuals'),
      heading: BilingualText(
        hi: '6. स्लाइड में Tables, Charts और Excel डेटा लिंक करना',
        en: '6. Embedding Tables, Charts & Linked Excel Data',
      ),
      content: BilingualText(
        hi: 'Insert -> Chart द्वारा आप सीधे PowerPoint में Column, Line या Pie चार्ट जोड़ सकते हैं। यदि डेटा पहले से Excel में है, तो Paste Special -> Link का उपयोग करके दोनों को जोड़ा जा सकता है जिससे Excel बदलते ही स्लाइड का चार्ट स्वतः अपडेट हो।',
        en: 'Use Insert -> Chart to place clean charts directly on slides, or paste an existing Excel chart using Link Data so updates inside the Excel workbook automatically refresh inside your presentation.',
        simpleHi: 'अगर आपका बिक्री डेटा पहले से Excel में बना हुआ है, तो उसका स्क्रीनशॉट चिपकाने की गलती मत कीजिए! बल्कि कॉपी करके PowerPoint में "Link Data" के साथ पेस्ट कीजिए। इसका बड़ा फायदा ये है कि अगर मीटिंग से 5 मिनट पहले भी Excel में एक नंबर बदल गया, तो आपकी स्लाइड का चार्ट भी अपने आप अपडेट हो जाएगा!',
        simpleEn: 'Please do not paste static screenshots of Excel charts! Insert a live chart directly—or paste your existing Excel chart using Link Data. That way, even if finance updates a number ten minutes before your meeting, one refresh updates your presentation chart automatically with zero rework.',
      ),
    ),
    NoteSection(
      id: 'dca_5_n7',
      tag: BilingualText(hi: 'मीडिया', en: 'Multimedia'),
      heading: BilingualText(
        hi: '7. छवियाँ, ऑडियो, वीडियो और Screen Recording',
        en: '7. Images, Icons, Audio, Video & Screen Recording',
      ),
      content: BilingualText(
        hi: 'उच्च-रिज़ॉल्यूशन चित्र, वेक्टर आइकन, छोटे डेमो वीडियो और ऑडियो स्लाइड को जीवंत बनाते हैं। Insert -> Video से क्लिप डालकर Trim Video, Start Automatically/On Click और Playback विकल्प सेट किए जा सकते हैं। Insert -> Screen Recording सॉफ्टवेयर ट्यूटोरियल दिखाने के लिए बहुत उपयोगी है।',
        en: 'High-resolution visuals, vector icons, and concise audio/video clips boost audience retention. Configure Playback options (Start On Click vs Automatically, Loop, Trim Video) carefully. Insert -> Screen Recording captures software demos directly onto a slide.',
        simpleHi: 'साफ-सुथरी फोटो, छोटे वेक्टर आइकन और सटीक वीडियो क्लिप स्लाइड में जान डाल देते हैं। बस वीडियो डालकर Playback टैब से पहले से सेट कर लीजिए कि वह क्लिक पर चलेगा या अपने आप, और फालतू हिस्सा Trim Video से काट दीजिए ताकि स्टेज पर गड़बड़ न हो। और अगर किसी सॉफ्टवेयर का लाइव डेमो दिखाना हो, तो इंटरनेट पर भरोसा करने की बजाय Insert -> Screen Recording से पहले ही छोटा डेमो रिकॉर्ड कर लीजिए!',
        simpleEn: 'Crisp images, sharp icons, and brief video clips keep audiences awake. Whenever you drop in a video, take ten seconds inside the Playback tab to trim dead air and pick Start On Click or Automatically so there are no awkward pauses live. For software demos, Insert -> Screen Recording lets you bake a reliable backup demo right onto the slide.',
      ),
      keyPoints: [
        BilingualText(hi: 'चित्र खींचते समय हमेशा कोने (Corner handle) से रिसाइज़ करें ताकि अनुपात (Aspect Ratio) न बिगड़े।', en: 'Always resize images from corner handles to prevent distortion.'),
        BilingualText(hi: 'Compress Pictures से प्रेजेंटेशन फाइल का आकार छोटा कर ईमेल शेयरिंग आसान बनाएँ।', en: 'Use Compress Pictures to reduce deck file size before emailing.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n8',
      tag: BilingualText(hi: 'Transitions', en: 'Transitions'),
      heading: BilingualText(
        hi: '8. Slide Transitions: एक स्लाइड से दूसरी स्लाइड का प्रभाव',
        en: '8. Slide Transitions Between Slides',
      ),
      content: BilingualText(
        hi: 'Transition वह दृश्य प्रभाव है जो एक पूरी स्लाइड से अगली स्लाइड पर जाते समय दिखाई देता है—जैसे Fade, Push, Wipe या Morph। पेशेवर प्रस्तुतियों में पूरे डेक के लिए एक ही सूक्ष्म ट्रांजिशन (जैसे Fade या Morph) रखना सर्वोत्तम होता है।',
        en: 'A Transition controls the visual effect occurring as you move from one whole slide to the next—such as Fade, Push, Wipe, or Morph. Professional decks stay consistent with one subtle transition (like Fade or Morph) throughout.',
        simpleHi: 'Transition और Animation में सबसे आसान फर्क याद रखिए: Transition पूरी स्लाइड बदलते समय दिखने वाला असर है—जैसे नाटक का एक पर्दा हटकर दूसरा सीन आना (Fade, Push या शानदार Morph)। लेकिन हर स्लाइड पर अलग-अलग चमकदार उड़ने वाला इफेक्ट लगाना नौसिखियापन लगता है! प्रोफेशनल लोग पूरी प्रेजेंटेशन में सिर्फ एक हल्का और स्मूद ट्रांजिशन (जैसे Fade या Morph) रखते हैं।',
        simpleEn: 'Here is the easiest way to tell Transitions from Animations: a Transition happens between two whole slides—like a smooth scene change in a movie. Avoid turning your deck into a circus with ten flashy wipes and origami folds; real pros stick to one calm, consistent transition like Fade or the sleek Morph effect from start to finish.',
      ),
      keyPoints: [
        BilingualText(hi: 'Duration से गति और "Advance Slide: On Mouse Click / After XX sec" से समय तय होता है।', en: 'Adjust Duration for speed and Advance Slide settings for manual click or automated kiosk timing.'),
        BilingualText(hi: 'Morph ट्रांजिशन दो लगातार स्लाइडों पर समान वस्तुओं को सुगमता से गति देता है।', en: 'Morph smoothly animates shared objects across consecutive slides.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n9',
      tag: BilingualText(hi: 'Animations', en: 'Animations'),
      heading: BilingualText(
        hi: '9. Animations के चारों प्रकार और Animation Pane',
        en: '9. The Four Animation Categories & Animation Pane',
      ),
      content: BilingualText(
        hi: 'Animation किसी एकल स्लाइड ऑब्जेक्ट (शीर्षक, बुलेट, चित्र, चार्ट) पर लागू गति प्रभाव होता है। Animation Pane क्रम, अवधि (Duration), विलंब (Delay) और ट्रिगर (On Click, With Previous, After Previous) नियंत्रित करता है।',
        en: 'Animations apply motion to individual objects inside a slide (titles, bullets, images, charts). The Animation Pane fine-tunes sequence order, duration, delay, and triggers (On Click, With Previous, After Previous).',
        simpleHi: 'जहाँ Transition पूरी स्लाइड पर लगता है, वहीं Animation स्लाइड के अंदर मौजूद किसी एक चीज़ (जैसे एक बुलेट पॉइंट, फोटो या चार्ट) को चलाने के लिए होता है—इसके 4 टाइप हैं: Entrance (आना), Emphasis (ध्यान खींचना), Exit (जाना) और Motion Path (रास्ते पर चलना)। Animation Pane खोलकर आप आराम से तय कर सकते हैं कि कौन पहले आएगा और कौन किसके साथ या बाद में।',
        simpleEn: 'Animations move individual objects inside a slide—a heading, a photo, or one bullet at a time. They come in four flavors: Entrance (appearing), Emphasis (calling attention), Exit (leaving), and Motion Path (moving along a track). Open the Animation Pane to choreograph the exact order, speed, and triggers (`On Click`, `With Previous`, or `After Previous`).',
      ),
      keyPoints: [
        BilingualText(hi: 'Entrance (हरा): ऑब्जेक्ट स्लाइड पर कैसे प्रवेश करे (जैसे Appear, Fade, Fly In)।', en: 'Entrance (Green): how an object appears on the slide.'),
        BilingualText(hi: 'Emphasis (पीला): मौजूद ऑब्जेक्ट पर ध्यान खींचना (जैसे Pulse, Grow/Shrink)।', en: 'Emphasis (Yellow): draws attention to an already visible object.'),
        BilingualText(hi: 'Exit (लाल): ऑब्जेक्ट स्लाइड से कैसे हटे (जैसे Fade Out)।', en: 'Exit (Red): how an object leaves the slide.'),
        BilingualText(hi: 'Motion Paths: किसी ऑब्जेक्ट को कस्टम पथ या रेखा पर चलाना।', en: 'Motion Paths: moves an object along a drawn path.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n10',
      tag: BilingualText(hi: 'इंटरएक्टिव नेविगेशन', en: 'Hyperlinks'),
      heading: BilingualText(
        hi: '10. Hyperlinks, Action Buttons और Slide Zoom',
        en: '10. Hyperlinks, Action Buttons & Interactive Navigation',
      ),
      content: BilingualText(
        hi: 'Ctrl + K से किसी टेक्स्ट या आकृति को वेब URL, दूसरी स्लाइड (जैसे Summary स्लाइड), अन्य फाइल या ईमेल से जोड़ा जा सकता है। Insert -> Shapes -> Action Buttons से क्लिक करने योग्य Home, Next, Back और Sound बटन तैयार कर कियोस्क या इंटरएक्टिव क्विज़ प्रस्तुतियाँ बनाई जाती हैं।',
        en: 'Hyperlinks (Ctrl + K) jump to websites, specific slides, external documents, or email links. Action Buttons (Home, Next, Previous, Back) under Insert -> Shapes make interactive navigation decks, training modules, and quizzes effortless.',
        simpleHi: 'PowerPoint हमेशा एक सीधी लाइन में ही नहीं चलता—आप इसे किसी ऐप या वेबसाइट की तरह इंटरएक्टिव भी बना सकते हैं! `Ctrl + K` से किसी बटन या शब्द को सीधे किसी खास स्लाइड, PDF फाइल या वेबसाइट से जोड़ दीजिए। और Shapes में सबसे नीचे Action Buttons (Home, Next, Back) मिलते हैं—इनकी मदद से आप शानदार क्विज़ गेम या सेल्फ-लर्निंग कियोस्क डेक बना सकते हैं।',
        simpleEn: 'Your presentation does not have to march strictly from Slide 1 to Slide 20! Press `Ctrl + K` to link any word or shape straight to a website, another slide, or a supporting PDF. Pair that with built-in Action Buttons (`Home`, `Next`, `Back`) under Insert -> Shapes, and suddenly you can build clickable training modules, menus, or interactive classroom quizzes.',
      ),
    ),
    NoteSection(
      id: 'dca_5_n11',
      tag: BilingualText(hi: 'डिलीवरी', en: 'Presenter View'),
      heading: BilingualText(
        hi: '11. Presenter View, Rehearse Timings और पेन टूल्स',
        en: '11. Presenter View, Rehearse Timings & Live Shortcuts',
      ),
      content: BilingualText(
        hi: 'दो स्क्रीन (लैपटॉप + प्रोजेक्टर) होने पर Presenter View वक्ता को वर्तमान स्लाइड, अगली स्लाइड का प्रीव्यू, Speaker Notes और टाइमर दिखाता है, जबकि दर्शकों को केवल साफ वर्तमान स्लाइड दिखाई देती है। Rehearse Timings पूरे डेक का समय अभ्यास कर स्वचालित स्लाइड अवधि रिकॉर्ड करता है।',
        en: 'With dual displays (laptop + projector), Presenter View shows the speaker current slide, next slide preview, Speaker Notes, and a timer—while audiences see only the active slide. Rehearse Timings records custom speaking durations per slide.',
        simpleHi: 'स्टेज पर बोलते वक्त सबसे बड़ा हथियार है Presenter View! जब लैपटॉप प्रोजेक्टर से जुड़ा हो, तो दर्शकों को सिर्फ साफ-सुथरी स्लाइड दिखती है, लेकिन आपकी अपनी लैपटॉप स्क्रीन पर अगली स्लाइड का प्रीव्यू, आपके सीक्रेट Speaker Notes और चलता हुआ टाइमर सब दिखता है! स्टेज से पहले Rehearse Timings से एक बार समय के साथ अभ्यास भी कर लीजिए ताकि तय मिनट में बात पूरी हो सके। (लाइव चलते वक्त `B` दबाने से स्क्रीन काली और `W` दबाने से सफेद हो जाती है!)',
        simpleEn: 'Presenter View feels like having a teleprompter nobody else can see! With a laptop hooked to a projector, the audience sees only your clean slide—while your laptop shows the next slide preview, your private Speaker Notes, and a running timer. Practice once with Rehearse Timings so you hit your exact time limit, and keep `B` (blank black screen) or `W` (white screen) handy whenever you want all eyes back on you.',
      ),
      keyPoints: [
        BilingualText(hi: 'शो के दौरान `B` से स्क्रीन काली (Black) और `W` से सफेद (White) हो जाती है ताकि ध्यान वक्ता पर रहे।', en: 'Press `B` to blank the screen to black or `W` for white during live Q&A.'),
        BilingualText(hi: 'Ctrl + P लेज़र/पेन एनोटेशन चालू करता है और `<slide#> + Enter` सीधे उस स्लाइड पर पहुँचाता है।', en: 'Ctrl + P activates the pen tool; typing a slide number + Enter jumps straight there.'),
      ],
    ),
    NoteSection(
      id: 'dca_5_n12',
      tag: BilingualText(hi: 'प्रिंट व एक्सपोर्ट', en: 'Export & Handouts'),
      heading: BilingualText(
        hi: '12. Handouts, PowerPoint Show (.ppsx) और Video/PDF एक्सपोर्ट',
        en: '12. Printing Handouts, .ppsx Shows & Video/PDF Export',
      ),
      content: BilingualText(
        hi: 'File -> Print के अंतर्गत Handouts विकल्प एक ही पृष्ठ पर 2, 3, 4 या 6 स्लाइड्स छापने देता है (3 Slides/Page में नोट्स लिखने की लाइनें भी होती हैं)। `.ppsx` (PowerPoint Show) फाइल डबल-क्लिक करते ही संपादन मोड की बजाय सीधे फुल-स्क्रीन स्लाइड शो में खुलती है। साथ ही डेक को PDF या MP4 वीडियो में एक्सपोर्ट किया जा सकता है।',
        en: 'Handouts under File -> Print place 2, 3, 4, or 6 slides per sheet (3-slide handouts include lined note areas). Saving as `.ppsx` (PowerPoint Show) launches straight into full-screen playback on double-click. Decks can also export cleanly to PDF or MP4 video.',
        simpleHi: 'प्रेजेंटेशन खत्म होने पर उसे सही रूप में शेयर करना भी एक कला है! कागज़ बचाने के लिए Print में Handouts चुनकर एक पन्ने पर 3 या 6 स्लाइड्स छापिए (3 वाले ऑप्शन में ऑडियंस के नोट्स लिखने की लाइनें भी मुफ्त मिलती हैं!)। अगर किसी को ऐसी फाइल भेजनी हो जो डबल-क्लिक करते ही सीधे फुल-स्क्रीन शो की तरह खुले, तो उसे `.ppsx` (PowerPoint Show) में सेव करें। वरना बिना किसी झंझट के PDF या MP4 वीडियो बनाकर भेज दीजिए!',
        simpleEn: 'How you share your finished deck matters just as much as how you build it. When printing for an audience, choose Handouts (3 slides per page even adds neat note lines beside each slide!). Want to send a deck that launches straight into full-screen playback on double-click? Save it as `.ppsx` (PowerPoint Show). And for universal sharing anywhere, export straight to PDF or MP4 video.',
      ),
    ),
  ],
  terminology: [
    TermDefinition(term: BilingualText(hi: 'Slide Master', en: 'Slide Master'), definition: BilingualText(hi: 'संपूर्ण प्रेजेंटेशन के फॉन्ट, रंग, लोगो व लेआउट को केंद्रीय रूप से नियंत्रित करने वाली मुख्य स्लाइड।', en: 'The master blueprint slide controlling global fonts, colors, footers, logos, and layouts across a deck.')),
    TermDefinition(term: BilingualText(hi: 'Transition', en: 'Transition'), definition: BilingualText(hi: 'एक स्लाइड से अगली स्लाइड पर जाते समय दिखने वाला प्रभाव।', en: 'The visual movement applied when advancing from one slide to the next.')),
    TermDefinition(term: BilingualText(hi: 'Animation', en: 'Animation'), definition: BilingualText(hi: 'किसी एकल स्लाइड ऑब्जेक्ट (टेक्स्ट/चित्र/आकृति) पर लगाया गया गति प्रभाव।', en: 'Motion applied to individual elements (text, icons, shapes, charts) within a slide.')),
    TermDefinition(term: BilingualText(hi: 'SmartArt', en: 'SmartArt'), definition: BilingualText(hi: 'सूची को Process, Cycle, Hierarchy आदि दृश्य आरेखों में बदलने वाला टूल।', en: 'Built-in diagram gallery turning bullet ideas into visual processes, cycles, and org charts.')),
    TermDefinition(term: BilingualText(hi: 'Presenter View', en: 'Presenter View'), definition: BilingualText(hi: 'वक्ता की स्क्रीन पर नोट्स, टाइमर व अगली स्लाइड दिखाने वाला दोहरी-स्क्रीन मोड।', en: 'Dual-display delivery view displaying Speaker Notes, timer, and next-slide preview privately to the presenter.')),
    TermDefinition(term: BilingualText(hi: 'Action Button', en: 'Action Button'), definition: BilingualText(hi: 'क्लिक करने पर दूसरी स्लाइड, URL या प्रोग्राम खोलने वाला पूर्व-निर्मित नेविगेशन बटन।', en: 'Clickable shape triggering slide jumps, hyperlinks, or media actions.')),
    TermDefinition(term: BilingualText(hi: '.ppsx (PowerPoint Show)', en: '.ppsx (PowerPoint Show)'), definition: BilingualText(hi: 'सीधे फुल-स्क्रीन स्लाइड शो में खुलने वाला प्रेजेंटेशन एक्सटेंशन।', en: 'A playback-ready file format that launches directly into full-screen Slide Show mode.')),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'Transitions बनाम Animations की तुलना', en: 'Transitions vs Animations Compared'),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'Transition', en: 'Transition'),
        BilingualText(hi: 'Animation', en: 'Animation'),
      ],
      rows: [
        [BilingualText(hi: 'कहाँ लागू होता है', en: 'Applies To'), BilingualText(hi: 'पूरी स्लाइड बदलते समय', en: 'Whole slide changes'), BilingualText(hi: 'स्लाइड के भीतर एकल ऑब्जेक्ट्स पर', en: 'Individual objects on a slide')],
        [BilingualText(hi: 'संख्या प्रति स्लाइड', en: 'Count per Slide'), BilingualText(hi: 'अधिकतम 1 मुख्य ट्रांजिशन', en: 'One per slide'), BilingualText(hi: 'अनेक (Animation Pane से क्रम)', en: 'Multiple (sequenced in pane)')],
        [BilingualText(hi: 'उदाहरण', en: 'Examples'), BilingualText(hi: 'Fade, Push, Wipe, Morph', en: 'Fade, Push, Wipe, Morph'), BilingualText(hi: 'Appear, Fly In, Pulse, Motion Path', en: 'Appear, Fly In, Pulse, Motion Path')],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'PowerPoint फाइल एक्सटेंशन', en: 'Key PowerPoint File Extensions'),
      headers: [
        BilingualText(hi: 'एक्सटेंशन', en: 'Extension'),
        BilingualText(hi: 'विवरण', en: 'Description'),
      ],
      rows: [
        [BilingualText(hi: '.pptx', en: '.pptx'), BilingualText(hi: 'मानक संपादन-योग्य प्रेजेंटेशन फाइल', en: 'Standard editable presentation file')],
        [BilingualText(hi: '.ppsx', en: '.ppsx'), BilingualText(hi: 'सीधे फुल-स्क्रीन स्लाइड शो में खुलती है', en: 'Opens directly in full-screen Slide Show mode')],
        [BilingualText(hi: '.potx', en: '.potx'), BilingualText(hi: 'डिज़ाइन टेम्पलेट ब्लूप्रिंट फाइल', en: 'Reusable presentation template')],
        [BilingualText(hi: '.mp4 / .pdf', en: '.mp4 / .pdf'), BilingualText(hi: 'बिना PowerPoint के साझा करने हेतु एक्सपोर्ट', en: 'Universal video or document exports')],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'Slide Master पदानुक्रम (Hierarchy)', en: 'Slide Master Inheritance Hierarchy'),
      ascii: '''            +----------------------------------+
            |      Top Slide Master Slide      |
            |  (Logo, Fonts, Palette, Footer)  |
            +-----------------+----------------+
                              | inherits to all layouts
       +----------------------+----------------------+
       v                      v                      v
[Title Layout]      [Title + Content]        [Two Content]
       |                      |                      |
       v                      v                      v
   Slide 1               Slides 2,3,5            Slide 4''',
      caption: BilingualText(hi: 'शीर्ष मास्टर पर किया गया बदलाव नीचे के सभी लेआउट्स व स्लाइड्स में स्वतः जाता है।', en: 'Edits on the top Slide Master cascade down to every dependent layout and slide.'),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'Animation Timing अनुक्रम', en: 'Animation Timing Trigger Flow'),
      ascii: '''[On Click]     : Waits for presenter click/spacebar -> Starts Item 1
[With Previous]: Starts Item 2 simultaneously with Item 1
[After Previous]: Starts Item 3 automatically right after Item 2 finishes''',
      caption: BilingualText(hi: 'Animation Pane में सही ट्रिगर चुनने से प्रस्तुति स्वाभाविक व सुचारू रहती है।', en: 'Combining trigger modes in the Animation Pane produces smooth, controlled reveals.'),
    ),
  ],
  shortcuts: [
    'F5 : Start Slide Show from the very first slide',
    'Shift + F5 : Start Slide Show from the CURRENT slide',
    'Ctrl + M : Insert a new blank/layout slide',
    'Ctrl + D : Duplicate selected slide or object',
    'B / W : Blank screen to Black / White during live Slide Show',
    'Ctrl + K : Insert Hyperlink',
    'Esc : End Slide Show playback',
  ],
  summaryPoints: [
    BilingualText(hi: 'Slide Master संपूर्ण डेक की ब्रांडिंग, फॉन्ट, लोगो और फुटर को एक स्थान से नियंत्रित करता है।', en: 'Slide Master enforces consistent branding, fonts, logos, and footers deck-wide from one place.'),
    BilingualText(hi: '6×6 नियम, बड़ा फॉन्ट (24+ pt), उच्च कंट्रास्ट और Whitespace स्लाइड्स को पठनीय बनाते हैं।', en: 'The 6×6 rule, large fonts, high contrast, and whitespace produce readable slides.'),
    BilingualText(hi: 'SmartArt और लिंक्ड चार्ट्स डेटा व प्रक्रियाओं को दृश्य रूप में स्पष्ट करते हैं।', en: 'SmartArt and linked Excel charts communicate processes and metrics visually.'),
    BilingualText(hi: 'Transitions स्लाइड बदलने पर जबकि Animations स्लाइड के भीतर ऑब्जेक्ट्स पर लागू होते हैं।', en: 'Transitions act between slides; Animations act on individual slide objects.'),
    BilingualText(hi: 'Presenter View दोहरी स्क्रीन में वक्ता को नोट्स व टाइमर देता है जबकि दर्शक केवल स्लाइड देखते हैं।', en: 'Presenter View keeps Speaker Notes and timers private on the presenter\'s monitor.'),
    BilingualText(hi: '`.ppsx` सीधे शो में खुलता है और Handouts में 3 स्लाइड/पेज पर नोट्स लाइनें भी मिलती हैं।', en: '`.ppsx` launches directly into playback; 3-slide handouts add lines for audience notes.'),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_5_p1',
      title: BilingualText(hi: 'प्रैक्टिकल 1: Slide Master आधारित 6-स्लाइड डिजिटल इंडिया प्रस्तुति', en: 'Practical 1: 6-Slide Branded Deck Using Slide Master & SmartArt'),
      objective: BilingualText(hi: 'Slide Master पर कस्टम ब्रांडिंग सेट करना और SmartArt, Chart, Fade Transition व Presenter Notes के साथ 6 स्लाइड्स तैयार करना।', en: 'Configure a branded Slide Master and build a cohesive 6-slide presentation featuring SmartArt, a chart, subtle transitions, and speaker notes.'),
      toolName: 'MS PowerPoint / LibreOffice Impress',
      duration: '35 min',
      steps: [
        BilingualText(hi: 'View -> Slide Master खोलें और शीर्ष मास्टर स्लाइड के कोने में एक छोटा आइकन लोगो और फुटर "DCA Seminar" जोड़ें।', en: 'Open View -> Slide Master; add a corner emblem and footer text "DCA Seminar" on the top master slide.'),
        BilingualText(hi: 'Close Master View करके 6 स्लाइड्स बनाएँ: Title, Agenda, SmartArt Process, Column Chart, Two-Content Comparison और Thank You।', en: 'Close Master View and create 6 slides: Title, Agenda, SmartArt Process, Column Chart, Comparison, and Thank You.'),
        BilingualText(hi: 'Agenda स्लाइड में बुलेट्स को Home -> Convert to SmartArt द्वारा Process आरेख में बदलें।', en: 'Convert the Agenda bullets into a Process SmartArt graphic.'),
        BilingualText(hi: 'Transitions टैब से Fade चुनें और Apply To All दबाएँ।', en: 'Apply the Fade transition and click Apply To All.'),
        BilingualText(hi: 'Animations टैब से Agenda आरेख पर Fade Entrance और Animation Pane में क्रम तय करें।', en: 'Apply a clean Fade entrance animation and sequence steps in the Animation Pane.'),
        BilingualText(hi: 'प्रत्येक स्लाइड के नीचे 1–2 पंक्ति Speaker Notes लिखें और `.pptx` व `.ppsx` दोनों में सहेजें।', en: 'Add concise Speaker Notes per slide and save copies as both `.pptx` and `.ppsx`.'),
      ],
      expectedOutput: BilingualText(hi: 'एकसमान लोगो व फुटर वाली 6 उच्च-गुणवत्ता स्लाइड्स जो `.ppsx` खोलते ही फुल-स्क्रीन चलती हैं।', en: 'A polished 6-slide deck with uniform master branding and ready-to-present `.ppsx` output.'),
    ),
    PracticalTask(
      id: 'dca_5_p2',
      title: BilingualText(hi: 'प्रैक्टिकल 2: Action Buttons से इंटरएक्टिव नेविगेशन क्विज़', en: 'Practical 2: Interactive Navigation Using Action Buttons & Hyperlinks'),
      objective: BilingualText(hi: 'Hyperlinks और Action Buttons का उपयोग करके बिना क्रम बदले स्लाइड्स के बीच कूदने वाला इंटरएक्टिव मेनू बनाना।', en: 'Build an interactive menu deck with Hyperlinks and Action Buttons to jump cleanly to any topic and back.'),
      toolName: 'MS PowerPoint',
      duration: '25 min',
      steps: [
        BilingualText(hi: 'स्लाइड 1 पर 3 विषय बटन बनाएँ: "Hardware", "Software" और "Networking"।', en: 'On slide 1, create three rounded-rectangle buttons: Hardware, Software, Networking.'),
        BilingualText(hi: 'हर बटन पर Ctrl + K -> Place in This Document से क्रमशः स्लाइड 2, 3 और 4 लिंक करें।', en: 'Use Ctrl + K -> Place in This Document to link them to slides 2, 3, and 4.'),
        BilingualText(hi: 'स्लाइड 2, 3 और 4 के निचले कोने में Insert -> Shapes -> Action Button: Home जोड़कर स्लाइड 1 पर वापस लिंक करें।', en: 'Add a Home Action Button on slides 2–4 jumping back to Slide 1.'),
        BilingualText(hi: 'Slide Show (F5) चलाकर सभी आगे-पीछे जंप्स का परीक्षण करें।', en: 'Run F5 Slide Show and test every forward and Home return link.'),
      ],
      expectedOutput: BilingualText(hi: 'पूर्णतः कार्यशील नॉन-लीनियर इंटरएक्टिव प्रेजेंटेशन नेविगेशन।', en: 'Smooth non-linear navigation between the menu hub and every topic slide.'),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(question: BilingualText(hi: 'यदि आपकी 40 स्लाइड्स की प्रस्तुति में हर स्लाइड पर कंपनी का पुराना लोगो हटाकर नया लोगो लगाना हो, तो सबसे तेज़ तरीका क्या है?', en: 'What is the fastest way to replace an old company logo appearing on all 40 slides?'), answer: BilingualText(hi: 'View -> Slide Master खोलकर शीर्ष मास्टर स्लाइड से पुराना लोगो हटाएँ और नया लोगो रखें; सभी 40 स्लाइड्स एक सेकंड में अपडेट हो जाएँगी।', en: 'Open View -> Slide Master, swap the logo once on the top master slide, and all 40 slides update immediately.'), marks: 3),
    PracticalQuestion(question: BilingualText(hi: 'लाइव प्रस्तुति के दौरान आप स्लाइड 1 से दिखाए बिना सीधे वर्तमान स्लाइड 8 से शो कैसे शुरू करेंगे?', en: 'How do you launch a Slide Show directly from slide 8 instead of starting over from slide 1?'), answer: BilingualText(hi: 'स्लाइड 8 चुनकर Shift + F5 दबाएँ (या स्टेटस बार के Slide Show आइकन पर क्लिक करें)।', en: 'Select slide 8 and press Shift + F5.'), marks: 3),
    PracticalQuestion(question: BilingualText(hi: 'प्रस्तुति के बीच में दर्शक प्रश्न पूछ रहे हैं और आप चाहते हैं कि प्रोजेक्टर की स्क्रीन पर स्लाइड की जगह खाली काला रंग दिखे। क्या दबाएँ?', en: 'How do you temporarily turn the projector screen black during Q&A without ending the Slide Show?'), answer: BilingualText(hi: 'कीबोर्ड पर `B` कुंजी दबाएँ (सफेद करने हेतु `W`)। दोबारा दबाने पर स्लाइड वापस आ जाती है।', en: 'Press `B` to blank the screen to black (or `W` for white); press it again to resume the slide.'), marks: 3),
  ],
  questions: [
    ExamQuestion(id: 'dca_5_q1', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'प्रथम स्लाइड से Slide Show शुरू करने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut launches the Slide Show from the very first slide?'), options: [BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'Shift + F5', en: 'Shift + F5'), BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P')], correctOptionIndex: 0, explanation: BilingualText(hi: 'F5 शुरुआत से और Shift + F5 वर्तमान स्लाइड से शो चलाता है।', en: 'F5 starts from slide 1; Shift + F5 starts from the current slide.')),
    ExamQuestion(id: 'dca_5_q2', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'नई स्लाइड जोड़ने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut inserts a new slide in MS PowerPoint?'), options: [BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'), BilingualText(hi: 'Ctrl + M', en: 'Ctrl + M'), BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'), BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Ctrl + M नई स्लाइड जोड़ता है; Ctrl + N नया प्रेजेंटेशन बनाता है।', en: 'Ctrl + M adds a slide; Ctrl + N creates a new presentation.')),
    ExamQuestion(id: 'dca_5_q3', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'पूरी प्रस्तुति में एक ही स्थान से लोगो व फॉन्ट बदलने के लिए किसका उपयोग होता है?', en: 'Which feature updates logos, fonts, and footers globally across every slide?'), options: [BilingualText(hi: 'Slide Sorter', en: 'Slide Sorter'), BilingualText(hi: 'Slide Master', en: 'Slide Master'), BilingualText(hi: 'Reading View', en: 'Reading View'), BilingualText(hi: 'Notes Page', en: 'Notes Page')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Slide Master केंद्रीय डिज़ाइन विरासत (inheritance) देता है।', en: 'Slide Master applies uniform design across dependent layouts.')),
    ExamQuestion(id: 'dca_5_q4', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'एक स्लाइड से दूसरी स्लाइड पर जाते समय दिखने वाला प्रभाव क्या कहलाता है?', en: 'What is the visual effect occurring as you move from one slide to the next?'), options: [BilingualText(hi: 'Animation', en: 'Animation'), BilingualText(hi: 'Transition', en: 'Transition'), BilingualText(hi: 'Layout', en: 'Layout'), BilingualText(hi: 'Hyperlink', en: 'Hyperlink')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Transition स्लाइड्स के बीच जबकि Animation ऑब्जेक्ट्स पर लागू होता है।', en: 'Transitions occur between slides; Animations apply to objects.')),
    ExamQuestion(id: 'dca_5_q5', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'निम्न में से कौन-सा Animation प्रकार स्लाइड पर किसी तत्व के प्रवेश को दर्शाता है?', en: 'Which animation category controls how an object enters a slide?'), options: [BilingualText(hi: 'Emphasis', en: 'Emphasis'), BilingualText(hi: 'Exit', en: 'Exit'), BilingualText(hi: 'Entrance', en: 'Entrance'), BilingualText(hi: 'Transition', en: 'Transition')], correctOptionIndex: 2, explanation: BilingualText(hi: 'हरे रंग वाले Entrance इफेक्ट्स ऑब्जेक्ट को स्लाइड पर लाते हैं।', en: 'Green Entrance effects introduce objects onto the slide.')),
    ExamQuestion(id: 'dca_5_q6', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'कौन-सा PowerPoint एक्सटेंशन डबल-क्लिक करते ही सीधे फुल-स्क्रीन स्लाइड शो में खुलता है?', en: 'Which file extension opens straight into full-screen Slide Show mode?'), options: [BilingualText(hi: '.pptx', en: '.pptx'), BilingualText(hi: '.ppsx', en: '.ppsx'), BilingualText(hi: '.potx', en: '.potx'), BilingualText(hi: '.docx', en: '.docx')], correctOptionIndex: 1, explanation: BilingualText(hi: '`.ppsx` का अर्थ PowerPoint Show होता है।', en: '`.ppsx` stands for PowerPoint Show.')),
    ExamQuestion(id: 'dca_5_q7', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'आधुनिक डिस्प्ले व प्रोजेक्टर के लिए मानक स्लाइड अनुपात (Aspect Ratio) है:', en: 'What is the modern standard widescreen aspect ratio in PowerPoint?'), options: [BilingualText(hi: '4:3', en: '4:3'), BilingualText(hi: '16:9', en: '16:9'), BilingualText(hi: '1:1', en: '1:1'), BilingualText(hi: '5:4', en: '5:4')], correctOptionIndex: 1, explanation: BilingualText(hi: '16:9 Widescreen वर्तमान मानक अनुपात है।', en: '16:9 matches modern monitors and projectors.')),
    ExamQuestion(id: 'dca_5_q8', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'स्लाइड डिज़ाइन का 6×6 नियम क्या सुझाता है?', en: 'What does the 6×6 slide design rule recommend?'), options: [BilingualText(hi: 'हर स्लाइड पर 6 चित्र व 6 वीडियो', en: '6 images and 6 videos per slide'), BilingualText(hi: 'लगभग 6 बुलेट व प्रति बुलेट ~6 शब्द', en: 'Around 6 bullets with ~6 words each'), BilingualText(hi: '6 अलग फॉन्ट प्रकार', en: '6 distinct font families'), BilingualText(hi: '6 मिनट प्रति बुलेट', en: '6 minutes per bullet')], correctOptionIndex: 1, explanation: BilingualText(hi: 'यह स्लाइड्स को संक्षिप्त और दर्शक-अनुकूल रखने का नियम है।', en: 'It keeps slides scannable and free of text clutter.')),
    ExamQuestion(id: 'dca_5_q9', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'सभी स्लाइड्स को थंबनेल के रूप में देखकर आसानी से क्रम बदलने वाला दृश्य कौन-सा है?', en: 'Which view shows slide thumbnails together for easy reordering?'), options: [BilingualText(hi: 'Notes Page', en: 'Notes Page'), BilingualText(hi: 'Slide Sorter View', en: 'Slide Sorter View'), BilingualText(hi: 'Reading View', en: 'Reading View'), BilingualText(hi: 'Outline View', en: 'Outline View')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Slide Sorter View ड्रैग-एंड-ड्रॉप से स्लाइड क्रम बदलने हेतु सर्वोत्तम है।', en: 'Slide Sorter arranges all slides as reorderable thumbnails.')),
    ExamQuestion(id: 'dca_5_q10', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'चलते Slide Show के दौरान स्क्रीन को तुरंत काला (Black) करने हेतु कौन-सी कुंजी दबाई जाती है?', en: 'Which key blanks the screen to black during a live Slide Show?'), options: [BilingualText(hi: 'B', en: 'B'), BilingualText(hi: 'K', en: 'K'), BilingualText(hi: 'Esc', en: 'Esc'), BilingualText(hi: 'Home', en: 'Home')], correctOptionIndex: 0, explanation: BilingualText(hi: '`B` से काली और `W` से सफेद स्क्रीन हो जाती है।', en: 'Press `B` for black or `W` for white.')),
    ExamQuestion(id: 'dca_5_q11', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'दो लगातार स्लाइडों के समान ऑब्जेक्ट्स को सुगमता से गति देने वाला ट्रांजिशन कौन-सा है?', en: 'Which transition smoothly animates matching objects between consecutive slides?'), options: [BilingualText(hi: 'Morph', en: 'Morph'), BilingualText(hi: 'Cut', en: 'Cut'), BilingualText(hi: 'Dissolve', en: 'Dissolve'), BilingualText(hi: 'Checkerboard', en: 'Checkerboard')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Morph ट्रांजिशन ऑब्जेक्ट के आकार व स्थिति में सहज परिवर्तन बनाता है।', en: 'Morph automatically interpolates position and size of shared elements.')),
    ExamQuestion(id: 'dca_5_q12', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'संगठन चार्ट (Organization Chart) बनाने के लिए कौन-सा टूल सबसे उपयुक्त है?', en: 'Which PowerPoint feature is best for building an organization chart?'), options: [BilingualText(hi: 'SmartArt (Hierarchy)', en: 'SmartArt (Hierarchy)'), BilingualText(hi: 'WordArt', en: 'WordArt'), BilingualText(hi: 'Drop Cap', en: 'Drop Cap'), BilingualText(hi: 'Action Button', en: 'Action Button')], correctOptionIndex: 0, explanation: BilingualText(hi: 'SmartArt की Hierarchy श्रेणी पेशेवर org chart तुरंत बनाती है।', en: 'SmartArt\'s Hierarchy category generates structured org charts.')),
    ExamQuestion(id: 'dca_5_q13', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'स्लाइड पर किसी आकृति या टेक्स्ट में Hyperlink जोड़ने की शॉर्टकट कुंजी है:', en: 'Which shortcut inserts a hyperlink in PowerPoint?'), options: [BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'), BilingualText(hi: 'Ctrl + K', en: 'Ctrl + K'), BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'), BilingualText(hi: 'Alt + K', en: 'Alt + K')], correctOptionIndex: 1, explanation: BilingualText(hi: 'सभी MS Office ऐप्स में Ctrl + K हाइपरलिंक जोड़ता है।', en: 'Ctrl + K opens the Insert Hyperlink dialog across MS Office.')),
    ExamQuestion(id: 'dca_5_q14', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'किस Handout प्रिंट लेआउट में दर्शकों को नोट्स लिखने के लिए खाली लाइनें स्वतः मिलती हैं?', en: 'Which Handouts print layout automatically includes lined spaces for audience notes?'), options: [BilingualText(hi: '2 Slides', en: '2 Slides'), BilingualText(hi: '3 Slides', en: '3 Slides'), BilingualText(hi: '6 Slides', en: '6 Slides'), BilingualText(hi: '9 Slides', en: '9 Slides')], correctOptionIndex: 1, explanation: BilingualText(hi: '3 Slides प्रति पृष्ठ लेआउट में प्रत्येक स्लाइड के सामने लिखने की लाइनें होती हैं।', en: 'The 3 Slides per page handout prints ruled lines beside each thumbnail.')),
    ExamQuestion(id: 'dca_5_q15', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'मौजूदा स्लाइड या ऑब्जेक्ट की त्वरित कॉपी (Duplicate) बनाने की शॉर्टकट कुंजी है:', en: 'Which shortcut duplicates the currently selected slide or object?'), options: [BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'), BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'), BilingualText(hi: 'Ctrl + U', en: 'Ctrl + U'), BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Ctrl + D तुरंत डुप्लीकेट बनाता है।', en: 'Ctrl + D duplicates objects or entire slides instantly.')),
    ExamQuestion(id: 'dca_5_q16', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'Animation Pane में कौन-सा ट्रिगर विकल्प दो ऑब्जेक्ट्स को एक साथ शुरू करता है?', en: 'Which Animation start option runs an animation simultaneously with the previous one?'), options: [BilingualText(hi: 'On Click', en: 'On Click'), BilingualText(hi: 'With Previous', en: 'With Previous'), BilingualText(hi: 'After Previous', en: 'After Previous'), BilingualText(hi: 'On Hover', en: 'On Hover')], correctOptionIndex: 1, explanation: BilingualText(hi: '`With Previous` दोनों एनीमेशन को समानांतर चलाता है।', en: '`With Previous` launches animations in parallel.')),
    ExamQuestion(id: 'dca_5_q17', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'Speaker Notes किस स्क्रीन पर दिखाई देते हैं?', en: 'Where do Speaker Notes appear during a dual-screen Presenter View presentation?'), options: [BilingualText(hi: 'दर्शकों के प्रोजेक्टर पर', en: 'On the audience projector'), BilingualText(hi: 'केवल वक्ता के लैपटॉप (Presenter View) पर', en: 'Only on the presenter\'s monitor'), BilingualText(hi: 'Slide Master पर', en: 'On the Slide Master'), BilingualText(hi: 'कहीं नहीं', en: 'Nowhere')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Speaker Notes दर्शकों से गोपनीय रहते हैं।', en: 'Speaker Notes stay private to the speaker.')),
    ExamQuestion(id: 'dca_5_q18', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'PowerPoint टेम्पलेट फाइल का मानक एक्सटेंशन क्या है?', en: 'What is the file extension of a PowerPoint design template?'), options: [BilingualText(hi: '.dotx', en: '.dotx'), BilingualText(hi: '.potx', en: '.potx'), BilingualText(hi: '.xltx', en: '.xltx'), BilingualText(hi: '.ppsx', en: '.ppsx')], correctOptionIndex: 1, explanation: BilingualText(hi: '`.potx` PowerPoint टेम्पलेट का मानक एक्सटेंशन है।', en: '`.potx` denotes a PowerPoint Template.')),
    ExamQuestion(id: 'dca_5_q19', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'चलते Slide Show को तुरंत समाप्त करने हेतु कौन-सी कुंजी दबाई जाती है?', en: 'Which key exits full-screen Slide Show playback?'), options: [BilingualText(hi: 'Esc', en: 'Esc'), BilingualText(hi: 'Enter', en: 'Enter'), BilingualText(hi: 'Spacebar', en: 'Spacebar'), BilingualText(hi: 'Tab', en: 'Tab')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Esc दबाकर किसी भी स्लाइड से शो समाप्त किया जा सकता है।', en: 'Pressing Esc immediately ends the Slide Show.')),
    ExamQuestion(id: 'dca_5_q20', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.mcq, prompt: BilingualText(hi: 'चित्र का अनुपात (Aspect Ratio) बिगड़े बिना आकार बदलने हेतु कहाँ से ड्रैग करना चाहिए?', en: 'Which handle should you drag to resize an image without distorting its aspect ratio?'), options: [BilingualText(hi: 'ऊपरी मध्य हैंडल', en: 'Top middle handle'), BilingualText(hi: 'बायाँ मध्य हैंडल', en: 'Left middle handle'), BilingualText(hi: 'कोने का हैंडल (Corner handle)', en: 'Corner handle'), BilingualText(hi: 'रोटेशन हैंडल', en: 'Rotation handle')], correctOptionIndex: 2, explanation: BilingualText(hi: 'कोने के हैंडल से चौड़ाई व ऊँचाई समान अनुपात में बदलती हैं।', en: 'Corner handles scale width and height proportionally.')),
    // Fill in the Blanks (10)
    ExamQuestion(id: 'dca_5_fb1', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'वर्तमान स्लाइड से Slide Show शुरू करने की शॉर्टकट कुंजी Shift + ______ है।', en: 'To start a Slide Show from the current slide, press Shift + ______.',), acceptedAnswers: ['f5'], explanation: BilingualText(hi: 'Shift + F5 सक्रिय स्लाइड से शो शुरू करता है।', en: 'Shift + F5 launches from the selected slide.')),
    ExamQuestion(id: 'dca_5_fb2', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Slide Show के दौरान स्क्रीन को सफेद करने की कुंजी ______ है।', en: 'During a Slide Show, press ______ to turn the screen white.',), acceptedAnswers: ['w'], explanation: BilingualText(hi: '`W` से सफेद और `B` से काली स्क्रीन होती है।', en: '`W` displays a white screen; `B` displays black.')),
    ExamQuestion(id: 'dca_5_fb3', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'स्लाइड पर पहले से मौजूद किसी वस्तु पर ध्यान खींचने वाला एनीमेशन ______ (पीला) कहलाता है।', en: 'Yellow animations that highlight an object already visible on a slide are called ______ effects.',), acceptedAnswers: ['emphasis'], explanation: BilingualText(hi: 'चारों वर्ग: Entrance, Emphasis, Exit और Motion Paths।', en: 'Emphasis effects draw focus to visible elements.')),
    ExamQuestion(id: 'dca_5_fb4', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'PowerPoint में मानक संपादन योग्य फाइल का एक्सटेंशन ______ होता है।', en: 'The standard editable PowerPoint file extension is ______.',), acceptedAnswers: ['.pptx', 'pptx'], explanation: BilingualText(hi: '`.pptx` XML आधारित आधुनिक प्रेजेंटेशन फाइल है।', en: '`.pptx` is the default PowerPoint format.')),
    ExamQuestion(id: 'dca_5_fb5', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'हर स्लाइड का समय अभ्यास कर स्वचालित स्लाइड अवधि रिकॉर्ड करने वाली सुविधा Rehearse ______ है।', en: 'The feature that records speaking duration per slide during practice is Rehearse ______.',), acceptedAnswers: ['timings', 'timing'], explanation: BilingualText(hi: 'Slide Show -> Rehearse Timings।', en: 'Rehearse Timings saves per-slide timings.')),
    ExamQuestion(id: 'dca_5_fb6', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'एक कस्टम रास्ते पर ऑब्जेक्ट को चलाने वाला एनीमेशन ______ Path कहलाता है।', en: 'An animation that moves an object along a custom line or curve is a ______ Path.',), acceptedAnswers: ['motion'], explanation: BilingualText(hi: 'Motion Paths दिशात्मक गति के लिए उपयोगी हैं।', en: 'Motion Paths animate travel along a drawn path.')),
    ExamQuestion(id: 'dca_5_fb7', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'स्लाइड में छवियों का फाइल आकार घटाने वाला टूल ______ Pictures है।', en: 'The tool used to reduce image resolution and file size in a deck is ______ Pictures.',), acceptedAnswers: ['compress'], explanation: BilingualText(hi: 'Picture Format -> Compress Pictures।', en: 'Compress Pictures trims bloated presentation sizes.')),
    ExamQuestion(id: 'dca_5_fb8', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Slide Show में लाइव पेन एनोटेशन चालू करने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'During a Slide Show, Ctrl + ______ turns the cursor into a pen tool.',), acceptedAnswers: ['p'], explanation: BilingualText(hi: 'Ctrl + P से आप लाइव स्लाइड पर रेखाएँ खींच सकते हैं।', en: 'Ctrl + P activates live ink annotation.')),
    ExamQuestion(id: 'dca_5_fb9', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'किसी प्रस्तुति के प्रत्येक पृष्ठ को ______ कहते हैं।', en: 'Each individual page inside a PowerPoint presentation is called a ______.',), acceptedAnswers: ['slide'], explanation: BilingualText(hi: 'कई स्लाइड्स मिलकर एक प्रेजेंटेशन या डेक बनाती हैं।', en: 'A deck consists of sequential slides.')),
    ExamQuestion(id: 'dca_5_fb10', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'दर्शकों से छिपे लेकिन वक्ता के देखने योग्य नोट्स ______ Notes कहलाते हैं।', en: 'Private cues visible only to the presenter are called ______ Notes.',), acceptedAnswers: ['speaker'], explanation: BilingualText(hi: 'Speaker Notes Presenter View में दिखाई देते हैं।', en: 'Speaker Notes live in the notes pane beneath each slide.')),
    // True / False (10)
    ExamQuestion(id: 'dca_5_tf1', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Slide Master में किया गया बदलाव पूरे प्रेजेंटेशन में लागू होता है।', en: 'Changes made to the top Slide Master apply across the entire presentation.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, सभी आश्रित लेआउट व स्लाइड्स तुरंत अपडेट होते हैं।', en: 'True. Master edits cascade to dependent slides.')),
    ExamQuestion(id: 'dca_5_tf2', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Transition किसी एकल बुलेट पॉइंट पर लागू किया जाता है।', en: 'A Transition is applied to an individual bullet point inside a slide.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, एकल तत्व पर Animation और पूरी स्लाइड बदलने पर Transition लगता है।', en: 'False. Individual objects use Animations; whole slides use Transitions.')),
    ExamQuestion(id: 'dca_5_tf3', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Presenter View के दौरान Speaker Notes दर्शकों को प्रोजेक्टर पर दिखाई देते हैं।', en: 'In dual-screen Presenter View, Speaker Notes are visible on the audience projector.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, वे केवल वक्ता के मॉनिटर पर ही दिखते हैं।', en: 'False. Speaker Notes remain private on the presenter\'s screen.')),
    ExamQuestion(id: 'dca_5_tf4', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'एक ही स्लाइड पर 6 से अधिक अलग फॉन्ट और चमकदार एनीमेशन रखने से प्रस्तुति अधिक पेशेवर बनती है।', en: 'Using 6+ fonts and flashy animations on every slide makes a deck look more professional.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, इससे ध्यान भटकता है; सरलता व एकरूपता श्रेष्ठ डिज़ाइन है।', en: 'False. Restraint, whitespace, and consistency drive professionalism.')),
    ExamQuestion(id: 'dca_5_tf5', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'PowerPoint प्रस्तुति को सीधे MP4 वीडियो के रूप में एक्सपोर्ट किया जा सकता है।', en: 'PowerPoint presentations can be exported directly as MP4 video files.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, File -> Export -> Create a Video से MP4 बन सकता है।', en: 'True. File -> Export -> Create a Video outputs MP4.')),
    ExamQuestion(id: 'dca_5_tf6', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'लिंक किए गए Excel चार्ट में डेटा अपडेट करने पर PowerPoint का चार्ट भी अपडेट हो सकता है।', en: 'A linked Excel chart updates inside PowerPoint when the source workbook changes.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, Paste Link डेटा को लाइव जोड़े रखता है।', en: 'True. Linking keeps slides synchronized with Excel.')),
    ExamQuestion(id: 'dca_5_tf7', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`.ppsx` फाइल पर डबल-क्लिक करने से वह संपादन (Normal Edit) मोड में खुलती है।', en: 'Double-clicking a `.ppsx` file opens it in Normal Editing view.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, यह सीधे फुल-स्क्रीन Slide Show मोड में खुलती है।', en: 'False. `.ppsx` launches straight into full-screen playback.')),
    ExamQuestion(id: 'dca_5_tf8', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Slide Show में किसी स्लाइड संख्या को टाइप कर Enter दबाने से सीधे उसी स्लाइड पर जाया जा सकता है।', en: 'Typing a slide number followed by Enter jumps directly to that slide during a Slide Show.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, यह तेज़ लाइव नेविगेशन शॉर्टकट है।', en: 'True. E.g., typing `5` + Enter jumps right to Slide 5.')),
    ExamQuestion(id: 'dca_5_tf9', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Handouts के "3 Slides per page" विकल्प में नोट्स लिखने हेतु रेखाएँ मिलती हैं।', en: 'The "3 Slides per page" handout option provides ruled lines for audience notes.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, यह सेमिनार व कक्षा हैंडआउट्स के लिए सबसे लोकप्रिय विकल्प है।', en: 'True. It is ideal for workshop and lecture handouts.')),
    ExamQuestion(id: 'dca_5_tf10', courseId: 'dca', chapterId: 'dca_5', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Slide Sorter View में स्लाइड के भीतर टेक्स्ट एडिट करना संभव है।', en: 'You can directly edit individual paragraph words inside Slide Sorter View.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, टेक्स्ट एडिट करने के लिए Normal View में जाना पड़ता है।', en: 'False. Slide Sorter manages slide order, transitions, and timing—edit text in Normal View.')),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: 'Slide Master क्या है और इसका सबसे बड़ा लाभ क्या है?', en: 'What is Slide Master, and what is its biggest advantage?'), answer: BilingualText(hi: 'Slide Master संपूर्ण प्रेजेंटेशन की मुख्य ब्लूप्रिंट स्लाइड है। इसका लाभ यह है कि लोगो, फॉन्ट, रंग या फुटर केवल एक बार बदलने पर सभी स्लाइड्स में स्वतः अपडेट हो जाते हैं।', en: 'Slide Master is the parent blueprint controlling deck-wide branding. Updating logos, fonts, colors, or footers once propagates immediately across every slide.')),
    ShortQuestion(question: BilingualText(hi: 'Transition और Animation में मुख्य अंतर लिखिए।', en: 'State the key difference between a Transition and an Animation.'), answer: BilingualText(hi: 'Transition एक पूरी स्लाइड से दूसरी स्लाइड में बदलने पर लगता है, जबकि Animation एक ही स्लाइड के भीतर विशिष्ट टेक्स्ट, चित्र या चार्ट पर लागू होता है।', en: 'Transitions animate movement between entire slides; Animations animate individual elements inside a slide.')),
    ShortQuestion(question: BilingualText(hi: 'Animation के चारों प्रमुख प्रकार बताइए।', en: 'List the four categories of PowerPoint Animations.'), answer: BilingualText(hi: '1. Entrance (हरा—प्रवेश), 2. Emphasis (पीला—ध्यान आकर्षण), 3. Exit (लाल—निकास), और 4. Motion Paths (कस्टम पथ पर गति)।', en: '1. Entrance (green), 2. Emphasis (yellow), 3. Exit (red), and 4. Motion Paths.')),
    ShortQuestion(question: BilingualText(hi: 'स्लाइड डिज़ाइन का 6×6 नियम संक्षेप में समझाइए।', en: 'Briefly explain the 6×6 rule of slide design.'), answer: BilingualText(hi: 'स्लाइड्स को साफ़ व पढ़ने योग्य रखने हेतु एक स्लाइड में अधिकतम ~6 बुलेट पॉइंट और प्रत्येक बुलेट में अधिकतम ~6–8 शब्द रखने का व्यावहारिक नियम।', en: 'A readability guideline recommending no more than roughly 6 bullets per slide and 6–8 concise words per bullet.')),
    ShortQuestion(question: BilingualText(hi: 'SmartArt के चार प्रमुख प्रकार लिखिए।', en: 'Name four useful SmartArt diagram categories.'), answer: BilingualText(hi: 'Process (चरणबद्ध कार्य), Cycle (पुनरावृत्ति चक्र), Hierarchy (संगठन चार्ट) और Relationship/Pyramid।', en: 'Process, Cycle, Hierarchy (org charts), and Relationship/Pyramid.')),
    ShortQuestion(question: BilingualText(hi: 'Presenter View के दो व्यावहारिक लाभ बताइए।', en: 'State two practical benefits of Presenter View.'), answer: BilingualText(hi: '1. वक्ता को निजी Speaker Notes और अगली स्लाइड का प्रीव्यू दिखता है; 2. लाइव टाइमर की मदद से प्रस्तुति समय पर समाप्त होती है।', en: '1. Displays private Speaker Notes and next-slide preview; 2. built-in timer keeps delivery on schedule.')),
    ShortQuestion(question: BilingualText(hi: '`.pptx`, `.ppsx` और `.potx` में अंतर स्पष्ट कीजिए।', en: 'Differentiate between `.pptx`, `.ppsx`, and `.potx`.'), answer: BilingualText(hi: '`.pptx` संपादन योग्य प्रेजेंटेशन, `.ppsx` सीधे फुल-स्क्रीन शो में खुलने वाली फाइल और `.potx` पुन: प्रयोज्य डिज़ाइन टेम्पलेट है।', en: '`.pptx` is editable, `.ppsx` launches straight into full-screen playback, and `.potx` is a reusable template.')),
    ShortQuestion(question: BilingualText(hi: 'Action Buttons क्या हैं?', en: 'What are Action Buttons in PowerPoint?'), answer: BilingualText(hi: 'ये पूर्व-निर्मित क्लिक करने योग्य आकृतियाँ (Home, Next, Back) हैं जिनसे इंटरएक्टिव नेविगेशन, स्लाइड जंप या साउंड/URL क्रियाएँ जोड़ी जाती हैं।', en: 'Pre-configured clickable shapes (Home, Next, Back) that trigger slide jumps, hyperlinks, or media actions.')),
    ShortQuestion(question: BilingualText(hi: 'Slide Show के दौरान `B`, `W` और `Esc` कुंजियाँ क्या करती हैं?', en: 'What do the keys `B`, `W`, and `Esc` do during a live Slide Show?'), answer: BilingualText(hi: '`B` स्क्रीन को काला करता है, `W` सफेद करता है और `Esc` फुल-स्क्रीन शो को तुरंत बंद कर देता है।', en: '`B` blanks to black, `W` blanks to white, and `Esc` exits the Slide Show.')),
    ShortQuestion(question: BilingualText(hi: 'Whitespace (खाली स्थान) स्लाइड डिज़ाइन में क्यों महत्वपूर्ण है?', en: 'Why is whitespace important in slide design?'), answer: BilingualText(hi: 'खाली स्थान आँखों पर तनाव घटाता है, मुख्य संदेश को अलग से उभारता है और स्लाइड को भीड़-भाड़ व पेशेवरहीन दिखने से बचाता है।', en: 'Whitespace reduces visual fatigue, sharpens focus on key ideas, and gives slides a polished, breathable layout.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'Slide Master क्या है? कॉर्पोरेट प्रस्तुति बनाने हेतु इसके चरणबद्ध उपयोग और लाभों का विस्तृत वर्णन करें।', en: 'What is Slide Master? Explain its step-by-step usage and advantages for building corporate presentations.'),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: संपूर्ण डेक के वैश्विक स्वरूप को नियंत्रित करने वाली पदानुक्रमित मास्टर स्लाइड।\n2. चरण: View -> Slide Master -> शीर्ष मास्टर चुनें -> लोगो, कॉर्पोरेट कलर पैलेट, फॉन्ट जोड़ी, फुटर व पेज नंबर जोड़ें -> विशेष लेआउट अनुकूलित करें -> Close Master View।\n3. लाभ: पूर्ण ब्रांड एकरूपता, समय की भारी बचत, एक क्लिक में ग्लोबल अपडेट, और कम गलतियाँ।',
        en: '1. Definition: hierarchical blueprint controlling global slide styling.\n2. Steps: View -> Slide Master -> select top master -> place logo, colors, fonts, footer, slide numbers -> tweak child layouts -> Close Master View.\n3. Benefits: absolute brand consistency, major time savings, effortless global updates, and cleaner file maintenance.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Transitions और Animations में अंतर स्पष्ट करते हुए Animation Pane व ट्रिगर विकल्पों की व्याख्या कीजिए।', en: 'Compare Transitions and Animations, and explain the Animation Pane and timing trigger options.'),
      outlineAnswer: BilingualText(
        hi: '1. Transition: स्लाइड बदलने का प्रभाव (Fade, Morph, Push); प्रति स्लाइड एक; अवधि व Advance Slide विकल्प।\n2. Animation: स्लाइड ऑब्जेक्ट्स की गति; चार श्रेणियाँ—Entrance, Emphasis, Exit, Motion Paths।\n3. Animation Pane: सभी इफेक्ट्स का क्रम, अवधि, विलंब व प्रीव्यू नियंत्रित करता है।\n4. ट्रिगर्स: On Click (मैनुअल), With Previous (एक साथ), After Previous (क्रमिक ऑटोमेशन)।\n5. सर्वोत्तम अभ्यास: सूक्ष्म व अर्थपूर्ण गति ही रखें, अत्यधिक चकाचौंध से बचें।',
        en: '1. Transitions: whole-slide transitions (Fade, Morph, Push), one per slide, with duration and advance rules.\n2. Animations: object-level motion spanning Entrance, Emphasis, Exit, and Motion Paths.\n3. Animation Pane: manages order, duration, delay, and visual timelines.\n4. Triggers: On Click, With Previous, and After Previous.\n5. Best Practice: keep motion subtle and purposeful so it aids comprehension.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'प्रभावशाली व पेशेवर PowerPoint स्लाइड डिज़ाइन करने के कम से कम आठ स्वर्णिम नियम लिखिए।', en: 'Outline at least eight golden rules for designing clear, professional PowerPoint presentations.'),
      outlineAnswer: BilingualText(
        hi: '1. 6×6 नियम से टेक्स्ट संक्षिप्त रखें।\n2. बड़ा पठनीय फॉन्ट (24+ pt बॉडी, 36+ pt शीर्षक) व 1–2 फॉन्ट परिवार।\n3. उच्च कंट्रास्ट और सीमित रंग पैलेट (3–4 रंग)।\n4. पर्याप्त Whitespace (खाली स्थान)।\n5. बुलेट्स की बजाय SmartArt, चार्ट और प्रासंगिक उच्च-रिज़ॉल्यूशन चित्र।\n6. Slide Master द्वारा एकरूप ब्रांडिंग।\n7. सूक्ष्म Transition व नियंत्रित Animation।\n8. 16:9 अनुपात व Speaker Notes का प्रभावी उपयोग।',
        en: '1. Follow the 6×6 brevity rule.\n2. Use large readable fonts (24+ pt body) and max 2 typefaces.\n3. Strong color contrast with a restrained 3–4 color palette.\n4. Preserve generous whitespace.\n5. Prefer SmartArt, charts, and crisp imagery over walls of text.\n6. Enforce uniform layouts via Slide Master.\n7. Apply subtle, consistent transitions and restrained animations.\n8. Design in 16:9 and move detail into Speaker Notes.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'MS PowerPoint के पाँचों प्रमुख Views तथा Handouts/Export विकल्पों की उपयोगिता समझाइए।', en: 'Explain the five core PowerPoint Views along with Handouts and export formats.'),
      outlineAnswer: BilingualText(
        hi: '1. Normal View: स्लाइड निर्माण, एडिटिंग और नोट्स।\n2. Slide Sorter View: सभी थंबनेल देखना, क्रम बदलना व ट्रांजिशन अवधि सेट करना।\n3. Notes Page: वक्ता के विस्तृत स्क्रिप्ट नोट्स।\n4. Reading View: विंडो में शो का प्रीव्यू।\n5. Slide Show View (F5) व Presenter View: लाइव डिलीवरी।\n6. Handouts: 2/3/4/6 स्लाइड्स प्रति पेज (3 Slides में नोट्स लाइनें)।\n7. Exports: `.ppsx` (सीधा शो), PDF (फिक्स्ड प्रिंट/शेयर) और MP4 वीडियो।',
        en: '1. Normal View: editing slides and Speaker Notes.\n2. Slide Sorter View: rearranging thumbnails and checking pacing.\n3. Notes Page: reviewing presenter scripts.\n4. Reading View: full-window preview.\n5. Slide Show (F5) & Presenter View: live delivery.\n6. Handouts: printing 2/3/4/6 slides per sheet (3 includes ruled note lines).\n7. Exports: `.ppsx`, PDF, and MP4 video.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'एक इंटरएक्टिव प्रेजेंटेशन बनाने में Hyperlinks, Action Buttons, Multimedia और Speaker View कैसे योगदान देते हैं?', en: 'How do Hyperlinks, Action Buttons, Multimedia, and Presenter View elevate an interactive presentation?'),
      outlineAnswer: BilingualText(
        hi: '1. Hyperlinks (Ctrl+K): किसी टेक्स्ट या आकृति से वेब URL, स्लाइड, फाइल या ईमेल पर सीधा जंप।\n2. Action Buttons: मानक Home/Next/Back बटन जिनसे कियोस्क या क्विज़ मॉडल बनता है।\n3. Multimedia: ट्रिम किए गए छोटे वीडियो, ऑडियो और Screen Recording से व्यावहारिक प्रदर्शन।\n4. Presenter View: वक्ता को नोट्स, टाइमर व लेज़र/पेन टूल्स (`Ctrl+P`) देकर आत्मविश्वासपूर्ण डिलीवरी।\n5. निष्कर्ष: ये सभी उपकरण एकतरफा स्लाइड्स को संवादात्मक अनुभव में बदल देते हैं।',
        en: '1. Hyperlinks (Ctrl+K): jump seamlessly to web URLs, slides, external files, or emails.\n2. Action Buttons: provide tactile Home/Next/Back navigation for kiosks and quizzes.\n3. Multimedia: trimmed audio, video, and Screen Recordings deliver engaging demos.\n4. Presenter View: equips the speaker with private notes, timers, blanking (`B`/`W`), and live pen (`Ctrl+P`).\n5. Conclusion: transforms passive decks into responsive, interactive experiences.',
      ),
    ),
  ],
);
