import '../../../models/course_models.dart';

const Chapter basicCh08 = Chapter(
  id: 'basic_8',
  courseId: 'basic',
  number: 8,
  title: BilingualText(
    hi: 'MS Word — डॉक्यूमेंट, फ़ॉर्मेटिंग, टेबल व प्रिंटिंग',
    en: 'MS Word — Documents, Formatting, Tables & Printing',
  ),
  summary: BilingualText(
    hi: 'Microsoft Word का संपूर्ण शुरुआती पाठ्यक्रम: इंटरफ़ेस, Ribbon, टेक्स्ट फ़ॉर्मेटिंग, पैराग्राफ, स्टाइल, टेबल, चित्र, Page Layout, Spelling/Grammar, Mail Merge और प्रिंटिंग।',
    en: 'Complete beginner guide to Microsoft Word covering the interface, Ribbon, text and paragraph formatting, styles, tables, images, page layout, proofing, Mail Merge overview, and printing.',
  ),
  introduction: BilingualText(
    hi: 'Microsoft Word दुनिया का सबसे लोकप्रिय वर्ड प्रोसेसिंग सॉफ़्टवेयर (word processor) है, जिसका उपयोग पत्र, आवेदन, रिज़्यूमे, नोटिस, रिपोर्ट, प्रश्न-पत्र और पुस्तकें तैयार करने के लिए किया जाता है। Notepad के विपरीत MS Word आपको फ़ॉन्ट स्टाइल, रंग, हेडिंग, टेबल, चित्र, पेज बॉर्डर, वॉटरमार्क और स्पेलिंग चेक जैसी शक्तिशाली सुविधाएँ देता है। आज लगभग हर स्कूल, कॉलेज, सरकारी कार्यालय और निजी कंपनी में MS Word का ज्ञान अनिवार्य माना जाता है। इस अध्याय में आप पेशेवर दिखने वाला डॉक्यूमेंट बनाने से लेकर उसे सही तरह प्रिंट करने तक सब कुछ चरणबद्ध तरीके से सीखेंगे।',
    en: 'Microsoft Word is the world\'s most widely used word processing software for creating letters, applications, resumes, notices, reports, question papers, and books. Unlike plain Notepad, MS Word offers rich styling, colors, headings, tables, images, page borders, watermarks, headers/footers, and automatic spelling checks. Proficiency in MS Word is essential in virtually every school, college, government office, and business workplace. In this chapter, you will learn step by step how to craft professional documents and print them accurately.',
    simpleHi: 'जब सादे नोट्स से आगे बढ़कर कुछ अच्छा और प्रोफ़ेशनल बनाना हो — जैसे स्कूल या ऑफिस का एप्लिकेशन, नौकरी का रिज़्यूमे, नोटिस, मार्कशीट या प्रोजेक्ट रिपोर्ट — तब सबका भरोसेमंद दोस्त है MS Word। इसमें आप सुंदर हेडिंग, रंग, फोटो, टेबल, बॉर्डर और वॉटरमार्क सब बड़ी आसानी से लगा सकते हैं, और लिखते-लिखते ये आपकी स्पेलिंग गलती भी पकड़ लेता है। चलिए इस अध्याय में हम सीखते हैं कि एक साफ़-सुथरा, इम्प्रेसिव डॉक्यूमेंट कैसे बनाएँ और उसे बिल्कुल सही तरीके से प्रिंट कैसे करें।',
    simpleEn: 'When plain notes are not enough and you need something that looks sharp — like a job resume, leave application, notice, marksheet, or college report — MS Word is the tool almost every school and office relies on. You get styling, colors, tables, pictures, borders, watermarks, and even automatic spell-check. In this chapter, we will go step by step from opening a blank page to printing a polished document cleanly.',
  ),
  durationMinutes: 90,
  notes: [
    NoteSection(
      id: 'basic_8_n1',
      tag: BilingualText(hi: 'परिचय', en: 'Introduction'),
      heading: BilingualText(
        hi: '1. MS Word क्या है और इसे कैसे खोलें?',
        en: '1. What is MS Word and How to Launch It?',
      ),
      content: BilingualText(
        hi: 'MS Word, Microsoft Office पैकेज का एक प्रमुख प्रोग्राम है। इसका उपयोग पेशेवर टेक्स्ट डॉक्यूमेंट बनाने, संपादित करने, फ़ॉर्मेट करने, सेव करने और प्रिंट करने के लिए होता है। MS Word 2007 और उसके बाद के सभी संस्करणों में डिफ़ॉल्ट फ़ाइल एक्सटेंशन .docx होता है (पुराने Word 97–2003 में .doc था)।',
        en: 'MS Word is a core application inside the Microsoft Office suite designed to create, edit, format, save, and print professional documents. Starting from Word 2007 onward, the default file extension is .docx (older Word 97–2003 versions used .doc).',
        simpleHi: 'MS Word, Microsoft Office का सबसे पॉपुलर ऐप है जिसका सीधा काम है अच्छे दिखने वाले डॉक्यूमेंट बनाना और प्रिंट करना। बस एक छोटा फ़ैक्ट ज़रूर याद रखिए (परीक्षा में अक्सर आता है): Word 2007 और उसके बाद की फ़ाइलें .docx नाम से सेव होती हैं, जबकि बहुत पुराने वर्ज़न (97–2003) में .doc लगता था।',
        simpleEn: 'MS Word is the go-to word processor in the Microsoft Office suite for writing, polishing, saving, and printing everyday documents. Keep one classic exam fact handy: Word 2007 and newer save files as .docx, while the older Word 97–2003 format used .doc.',
      ),
      steps: [
        BilingualText(
          hi: 'Start Menu या Taskbar Search में "Word" लिखकर Enter दबाएँ।',
          en: 'Type "Word" in the Start Menu or Taskbar Search and press Enter.',
        ),
        BilingualText(
          hi: 'तेज़ Run तरीका: Win + R दबाएँ, winword टाइप करें और Enter दबाएँ।',
          en: 'Fast Run method: Press Win + R, type winword, and press Enter.',
        ),
        BilingualText(
          hi: 'खुलने पर नया डॉक्यूमेंट बनाने के लिए "Blank document" चुनें (डिफ़ॉल्ट नाम: Document1)।',
          en: 'Select "Blank document" to start a fresh file (default name: Document1).',
        ),
      ],
      keyPoints: [
        BilingualText(
          hi: 'रन कमांड: winword',
          en: 'Run command: winword',
        ),
        BilingualText(
          hi: 'डिफ़ॉल्ट एक्सटेंशन: .docx (XML-आधारित सुरक्षित और छोटा फ़ॉर्मेट)।',
          en: 'Default extension: .docx (compact XML-based format).',
        ),
        BilingualText(
          hi: 'PDF निर्यात: File → Save As → Save as type: PDF (*.pdf)।',
          en: 'PDF export: File → Save As → Save as type: PDF (*.pdf).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n2',
      tag: BilingualText(hi: 'इंटरफ़ेस', en: 'Interface'),
      heading: BilingualText(
        hi: '2. MS Word विंडो और Ribbon के मुख्य भाग',
        en: '2. Parts of the MS Word Window and Ribbon',
      ),
      content: BilingualText(
        hi: 'MS Word का आधुनिक इंटरफ़ेस Ribbon प्रणाली पर आधारित है, जहाँ संबंधित कमांड Tabs (जैसे Home, Insert, Layout) और Groups (जैसे Font, Paragraph) में सजे रहते हैं। ऊपर Title Bar में डॉक्यूमेंट का नाम दिखता है और उसके बाईं ओर Quick Access Toolbar (Save, Undo, Redo) होता है।',
        en: 'Modern MS Word uses the Ribbon interface, which organizes commands cleanly into Tabs (such as Home, Insert, Layout) and Groups (such as Font, Paragraph). The top Title Bar displays the document name alongside the Quick Access Toolbar (Save, Undo, Redo).',
        simpleHi: 'पहली बार MS Word का ऊपर वाला हिस्सा थोड़ा भरा हुआ लग सकता है, पर उसे एक व्यवस्थित अलमारी की तरह देखिए। इसी पट्टी को Ribbon कहते हैं, जिसमें काम के हिसाब से अलग-अलग टैब हैं — जैसे लिखने की सजावट के लिए Home, फोटो-टेबल डालने के लिए Insert, और पेज सेट करने के लिए Layout। और बिल्कुल कोने में Quick Access Toolbar रहता है जहाँ Save और Undo तुरंत मिलते हैं।',
        simpleEn: 'The top bar of MS Word can look busy at first glance, so picture it like a neat set of labeled drawers. That bar is the Ribbon, grouped into Tabs like Home (everyday styling), Insert (tables, pictures, page numbers), and Layout (margins and page size). Tucked at the very top left sits the Quick Access Toolbar for instant Save, Undo, and Redo.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Title Bar: डॉक्यूमेंट नाम (Document1 - Word) और Window Controls दिखाता है।',
          en: 'Title Bar: Shows the document title (Document1 - Word) and Window Controls.',
        ),
        BilingualText(
          hi: 'Ribbon Tabs: Home, Insert, Design, Layout, References, Mailings, Review, View।',
          en: 'Ribbon Tabs: Home, Insert, Design, Layout, References, Mailings, Review, View.',
        ),
        BilingualText(
          hi: 'Ruler: पेज पर मार्जिन, टैब और इंडेंट सेट करने के लिए Horizontal व Vertical रूलर।',
          en: 'Ruler: Horizontal and vertical rulers to inspect margins, indents, and tab stops.',
        ),
        BilingualText(
          hi: 'Status Bar: सबसे नीचे Page संख्या, कुल Words, भाषा और View/Zoom स्लाइडर दिखाता है।',
          en: 'Status Bar: Displays active Page count, Word count, language, View modes, and Zoom slider.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n3',
      tag: BilingualText(hi: 'फ़ॉन्ट फ़ॉर्मेटिंग', en: 'Font Formatting'),
      heading: BilingualText(
        hi: '3. Font Group — टेक्स्ट को आकर्षक बनाना',
        en: '3. Font Group — Styling Your Text',
      ),
      content: BilingualText(
        hi: 'Home टैब के Font ग्रुप से आप अक्षरों की लिखावट (Font Family जैसे Calibri, Arial, Mangal), आकार (Font Size), रंग और प्रभाव बदल सकते हैं। किसी भी टेक्स्ट पर फ़ॉर्मेटिंग लगाने से पहले उसे माउस या कीबोर्ड से सेलेक्ट करना आवश्यक है।',
        en: 'The Font group inside the Home tab lets you modify typeface (e.g., Calibri, Arial, Mangal), size, color, and emphasis effects. Always remember to select the target text first before applying formatting commands.',
        simpleHi: 'रिज़्यूमे या लेटर सुंदर दिखाने का सारा जादू Home टैब के Font ग्रुप में छुपा है। वहाँ से आप अक्षरों की लिखावट (जैसे Calibri, Arial या हिंदी के लिए Mangal), साइज़, रंग और Bold/Italic सब बदल सकते हैं। बस नए लोगों की एक आम गलती मत दोहराइएगा — कोई भी बदलाव करने से पहले उस शब्द या लाइन को Select करना मत भूलिए!',
        simpleEn: 'Almost all text styling lives inside the Home tab\'s Font group — font style (like Calibri, Arial, or Mangal for Hindi), size, color, bold, and italic. Just avoid the #1 beginner slip: always select the words first, then click the button, otherwise nothing on the page will change.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Bold (Ctrl + B), Italic (Ctrl + I), Underline (Ctrl + U): मुख्य शब्दों को उभारने के लिए।',
          en: 'Bold (Ctrl + B), Italic (Ctrl + I), Underline (Ctrl + U): Highlight key words.',
        ),
        BilingualText(
          hi: 'Subscript (Ctrl + =): जैसे H₂O; Superscript (Ctrl + Shift + +): जैसे x² या 1st।',
          en: 'Subscript (Ctrl + =) e.g., H₂O; Superscript (Ctrl + Shift + +) e.g., x² or 1st.',
        ),
        BilingualText(
          hi: 'Change Case (Shift + F3): Sentence case, lowercase, UPPERCASE, Capitalize Each Word, tOGGLE cASE।',
          en: 'Change Case (Shift + F3): Cycles through Sentence case, lowercase, UPPERCASE, and Title Case.',
        ),
        BilingualText(
          hi: 'Clear All Formatting: सेलेक्ट किए गए टेक्स्ट की सारी सजावट हटाकर सामान्य करने हेतु।',
          en: 'Clear All Formatting: Strips all custom styling and resets text to default style.',
        ),
        BilingualText(
          hi: 'Format Painter: एक टेक्स्ट की फ़ॉर्मेटिंग कॉपी करके दूसरे पर लगाने का त्वरित टूल (Ctrl + Shift + C / V)।',
          en: 'Format Painter: Copies visual styling from one selection and paints it onto another (Ctrl + Shift + C / V).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n4',
      tag: BilingualText(hi: 'पैराग्राफ', en: 'Paragraph'),
      heading: BilingualText(
        hi: '4. Paragraph Alignment, Spacing और Bullets',
        en: '4. Paragraph Alignment, Line Spacing, and Lists',
      ),
      content: BilingualText(
        hi: 'एक पेशेवर डॉक्यूमेंट में सभी पंक्तियाँ साफ़-सुथरी सीध में होनी चाहिए। MS Word में चार प्रकार के Alignment होते हैं: Left, Center, Right और Justify। Justify करने से पैराग्राफ के बाएँ और दाएँ दोनों किनारे बिल्कुल सीधे हो जाते हैं, जो किताबों और सरकारी पत्रों के लिए सर्वोत्तम है।',
        en: 'A clean document relies on well-aligned paragraphs and comfortable line spacing. MS Word supports four alignments: Left, Center, Right, and Justify. Justify aligns both the left and right margins evenly, giving reports and formal letters a textbook appearance.',
        simpleHi: 'साफ़-सुथरे लेटर और रिपोर्ट की पहचान होती है उनकी सीधी लाइनें। Word में चार Alignment हैं — Left, Center, Right और Justify। हेडिंग के लिए Center अच्छा लगता है, लेकिन मुख्य पैराग्राफ (खासकर रिज़्यूमे, नोटिस या सरकारी पत्र) में Justify ज़रूर लगाइएगा। इससे बाएँ और दाएँ दोनों किनारे बिल्कुल किताब की तरह सीधे हो जाते हैं।',
        simpleEn: 'Nothing makes a letter or report look cleaner than neat edges. Word gives you four alignments: Left, Center, Right, and Justify. Center works great for titles and headings, while Justify is your best friend for body paragraphs because it aligns both left and right edges straight like a printed book.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Left (Ctrl + L), Center (Ctrl + E), Right (Ctrl + R), Justify (Ctrl + J)।',
          en: 'Left (Ctrl + L), Center (Ctrl + E), Right (Ctrl + R), Justify (Ctrl + J).',
        ),
        BilingualText(
          hi: 'Line Spacing: Ctrl + 1 (Single), Ctrl + 2 (Double), Ctrl + 5 (1.5 लाइन्स)।',
          en: 'Line Spacing: Ctrl + 1 (Single), Ctrl + 2 (Double), Ctrl + 5 (1.5 lines).',
        ),
        BilingualText(
          hi: 'Bullets (•) बिना क्रम वाली सूची के लिए और Numbering (1, 2, 3) क्रमिक चरणों के लिए उपयोग होती है।',
          en: 'Bullets (•) suit unordered lists; Numbering (1, 2, 3) suits ordered step-by-step lists.',
        ),
        BilingualText(
          hi: 'Indent, Borders और Shading पैराग्राफ को बॉक्स या हल्की पृष्ठभूमि रंग देने के काम आते हैं।',
          en: 'Indents, Borders, and Shading offset paragraphs visually or add subtle background fills.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n5',
      tag: BilingualText(hi: 'स्टाइल व खोज', en: 'Styles & Navigation'),
      heading: BilingualText(
        hi: '5. Styles, Find/Replace और Editing Group',
        en: '5. Styles, Find/Replace, and Editing Tools',
      ),
      content: BilingualText(
        hi: 'लंबे डॉक्यूमेंट में बार-बार प्रत्येक हेडिंग को अलग से बोल्ड और बड़ा करने के बजाय Heading 1, Heading 2 जैसी पूर्व-निर्धारित Styles का उपयोग करें। इससे पूरा डॉक्यूमेंट एक समान दिखता है और Navigation Pane या Table of Contents अपने आप बन जाता है।',
        en: 'In lengthy documents, apply built-in Styles like Heading 1 and Heading 2 instead of manually resizing every title. Styles enforce consistent formatting throughout the file and automatically power the Navigation Pane and Table of Contents.',
        simpleHi: 'अगर आप 10–15 पेज की प्रोजेक्ट रिपोर्ट बना रहे हैं, तो हर हेडिंग को अलग-अलग पकड़कर बड़ा और बोल्ड करना बड़ा बोरिंग काम है — और बाद में साइज़ बदलने पर दोगुनी मेहनत! उसकी जगह Styles (Heading 1, Heading 2) इस्तेमाल कीजिए। इससे पूरी फ़ाइल एक जैसी सुंदर दिखती है और Word अपने आप Index (Table of Contents) भी बना देता है।',
        simpleEn: 'Imagine formatting a 15-page project report by manually bolding and resizing every single heading — painful! Built-in Styles like Heading 1 and Heading 2 solve that in seconds. Your whole document looks consistent, and Word can automatically generate a clickable Table of Contents whenever you need one.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Normal, Title, Heading 1, Heading 2 आदि Styles Home टैब में मिलती हैं।',
          en: 'Normal, Title, Heading 1, and Heading 2 Styles reside on the Home tab.',
        ),
        BilingualText(
          hi: 'Ctrl + F Navigation Pane खोलता है जिससे किसी भी शब्द या हेडिंग पर तुरंत जा सकते हैं।',
          en: 'Ctrl + F opens the Navigation Pane for instant word and heading searches.',
        ),
        BilingualText(
          hi: 'Ctrl + H से पूरे डॉक्यूमेंट के शब्द एक क्लिक में बदले (Replace All) जा सकते हैं।',
          en: 'Ctrl + H replaces matching words across the entire document with Replace All.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n6',
      tag: BilingualText(hi: 'टेबल', en: 'Tables'),
      heading: BilingualText(
        hi: '6. Insert → Table बनाना और संपादित करना',
        en: '6. Creating and Editing Tables',
      ),
      content: BilingualText(
        hi: 'डेटा को पंक्तियों (Rows) और स्तंभों (Columns) के सुव्यवस्थित जाल में दिखाने के लिए Table का उपयोग किया जाता है — जैसे टाइम-टेबल, मार्कशीट, शुल्क सूची या उपस्थिति रजिस्टर। पंक्ति और स्तंभ के मिलान बिंदु को Cell कहते हैं। टेबल बनाने के बाद Ribbon पर Table Design और Layout दो नए टैब प्रकट होते हैं।',
        en: 'Tables organize information neatly into horizontal Rows and vertical Columns — ideal for timetables, marksheets, fee charts, and attendance sheets. The intersection of a row and column is called a Cell. Once a table is selected, two contextual tabs appear: Table Design and Layout.',
        simpleHi: 'टाइम-टेबल, मार्कशीट, फ़ीस लिस्ट या रिज़्यूमे की पढ़ाई वाली जानकारी जब सीधी पंक्तियों (Rows) और स्तंभों (Columns) में रखनी हो, तो Spacebar दबा-दबाकर अंदाज़ा मत लगाइए — सीधे Insert से Table बनाइए। जहाँ एक Row और Column मिलते हैं उस डिब्बे को Cell कहते हैं। जैसे ही आप टेबल पर क्लिक करेंगे, ऊपर Table Design और Layout नाम के दो मददगार टैब अपने आप आ जाएंगे।',
        simpleEn: 'Whenever you are making a timetable, marksheet, fee list, or education section on a resume, resist using the Spacebar to line things up — insert a real Table instead. Rows go across, Columns go down, and each little box is a Cell. Click inside the table and two extra tabs (Table Design and Layout) pop up to help you style it.',
      ),
      steps: [
        BilingualText(
          hi: 'कर्सर वहाँ रखें जहाँ टेबल चाहिए और Insert टैब → Table पर क्लिक करें।',
          en: 'Place the cursor where needed and click Insert → Table.',
        ),
        BilingualText(
          hi: 'ग्रिड से आवश्यक Rows और Columns चुनें (या "Insert Table..." से संख्या टाइप करें)।',
          en: 'Drag across the grid to pick Rows and Columns (or choose "Insert Table..." to type exact numbers).',
        ),
        BilingualText(
          hi: 'अगले सेल में जाने के लिए Tab की दबाएँ; अंतिम सेल में Tab दबाने पर नई Row जुड़ जाती है।',
          en: 'Press Tab to move to the next cell; pressing Tab in the final cell adds a new row automatically.',
        ),
        BilingualText(
          hi: 'Merge Cells से कई सेलों को एक बड़ा सेल (जैसे हेडिंग) बनाएँ और Split Cells से एक सेल को बाँटें।',
          en: 'Use Merge Cells to combine multiple cells into a header, and Split Cells to divide a single cell.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n7',
      tag: BilingualText(hi: 'इलस्ट्रेशन', en: 'Illustrations'),
      heading: BilingualText(
        hi: '7. Pictures, Shapes, Icons और Text Box जोड़ना',
        en: '7. Inserting Pictures, Shapes, and Text Boxes',
      ),
      content: BilingualText(
        hi: 'रिपोर्ट, नोटिस या प्रोजेक्ट फ़ाइल को प्रभावशाली बनाने के लिए MS Word में चित्र, तीर, फ़्लोचार्ट आकृतियाँ (Shapes), SmartArt और Text Box जोड़े जा सकते हैं। चित्र जोड़ने के बाद सबसे ज़रूरी सेटिंग Wrap Text होती है — इसे Square, Tight या In Front of Text सेट करने से चित्र आसानी से इधर-उधर खिसकाया जा सकता है।',
        en: 'To make reports, flyers, and project files visually engaging, insert Pictures, Shapes, SmartArt diagrams, and Text Boxes from the Insert tab. After inserting a picture, adjusting Wrap Text (e.g., Square, Tight, or In Front of Text) lets you drag and position it freely around text.',
        simpleHi: 'प्रोजेक्ट कवर या नोटिस में फोटो लगाने पर कई बार वो ज़िद्दी हो जाती है और माउस से हिलती ही नहीं! इसका इलाज एक छोटा-सा क्लिक है: फोटो सेलेक्ट करके Wrap Text पर जाइए और Square, Tight या In Front of Text चुन लीजिए। बस, अब आप उस चित्र, शेप या टेक्स्ट बॉक्स को जहाँ चाहें मज़े से खिसका सकते हैं।',
        simpleEn: 'Ever pasted a photo into MS Word and felt frustrated because it refused to move where you dragged it? Here is the instant fix: click the image, open Wrap Text, and choose Square, Tight, or In Front of Text. Suddenly that picture, shape, or text box slides smoothly wherever you want it.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Wrap Text विकल्प: In Line with Text (डिफ़ॉल्ट), Square, Tight, Behind Text, In Front of Text।',
          en: 'Wrap Text options: In Line with Text (default), Square, Tight, Behind Text, In Front of Text.',
        ),
        BilingualText(
          hi: 'Crop टूल से चित्र का अनावश्यक किनारा काटा जा सकता है।',
          en: 'The Crop tool trims unwanted outer edges from inserted photos.',
        ),
        BilingualText(
          hi: 'Hyperlink (Ctrl + K) से किसी वेबसाइट या दूसरी फ़ाइल का क्लिक करने योग्य लिंक जोड़ा जाता है।',
          en: 'Hyperlink (Ctrl + K) inserts a clickable link to a web page, email, or file.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n8',
      tag: BilingualText(hi: 'पेज लेआउट', en: 'Page Layout'),
      heading: BilingualText(
        hi: '8. Margins, Orientation, Paper Size और Columns',
        en: '8. Margins, Orientation, Paper Size, and Columns',
      ),
      content: BilingualText(
        hi: 'डॉक्यूमेंट टाइप करना शुरू करने से पहले Layout टैब में पेज सेटअप तय करना अच्छी आदत है। भारत में कार्यालयी और स्कूल प्रिंटिंग के लिए A4 (210 × 297 mm) सबसे मानक पेपर साइज़ है। Orientation तय करता है कि पेज सीधा (Portrait) होगा या चौड़ा (Landscape)।',
        en: 'Setting up the page inside the Layout tab before typing avoids reformatting headaches later. In India, A4 (210 × 297 mm) is the standard paper size for offices and schools. Orientation controls whether the sheet stands upright (Portrait) or sideways (Landscape).',
        simpleHi: 'अच्छी आदत ये है कि कुछ भी लंबा टाइप करने से पहले Layout टैब में पेज सेट कर लिया जाए, ताकि बाद में पूरी सेटिंग न बिगड़े। भारत में स्कूल, कॉलेज और लगभग हर ऑफिस में A4 साइज़ (210 × 297 mm) चलता है। और ज़रूरत के हिसाब से सीधा पेज यानी Portrait चुनिए (लेटर/रिज़्यूमे के लिए) या चौड़ा पेज यानी Landscape (बड़ी टेबल या सर्टिफिकेट के लिए)।',
        simpleEn: 'Set up your page before typing a long document so nothing shifts weirdly right before printing. In India, A4 (210 × 297 mm) is the standard paper size across offices and schools. Pick Portrait (upright) for letters and resumes, or Landscape (wide) when you need room for wide tables or certificates.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Margins: पेज के चारों किनारों पर छूटी सफेद जगह (Normal: 1 inch)।',
          en: 'Margins: Blank white space around page edges (Normal default: 1 inch).',
        ),
        BilingualText(
          hi: 'Orientation: Portrait (लंबवत/सीधा) पत्रों के लिए; Landscape (क्षैतिज/चौड़ा) चौड़े टेबल या सर्टिफिकेट के लिए।',
          en: 'Orientation: Portrait (tall) for letters; Landscape (wide) for broad tables or certificates.',
        ),
        BilingualText(
          hi: 'Columns: अख़बार या ब्रोशर की तरह टेक्स्ट को 2 या 3 कॉलम में बाँटने हेतु।',
          en: 'Columns: Splits text into 2 or 3 newspaper-style columns.',
        ),
        BilingualText(
          hi: 'Page Break (Ctrl + Enter): अगले पैराग्राफ को तुरंत बिल्कुल नए पेज पर ले जाने हेतु।',
          en: 'Page Break (Ctrl + Enter): Forces the following content onto a fresh new page.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n9',
      tag: BilingualText(hi: 'हेडर व डिज़ाइन', en: 'Headers & Design'),
      heading: BilingualText(
        hi: '9. Header, Footer, Page Numbers और Watermark',
        en: '9. Headers, Footers, Page Numbers, and Watermarks',
      ),
      content: BilingualText(
        hi: 'जब कोई रिपोर्ट 5 या 50 पेज की होती है, तब हर पेज के सबसे ऊपर शीर्षक (Header) और सबसे नीचे पेज नंबर या लेखक का नाम (Footer) डालना आवश्यक होता है। इन्हें Insert टैब से एक बार डालने पर सभी पेजों पर स्वतः दिखता है। Design टैब से Page Border, Page Color और हल्का पारदर्शी Watermark (जैसे CONFIDENTIAL या DRAFT) लगाया जा सकता है।',
        en: 'In multi-page reports, Headers repeat at the top edge and Footers repeat at the bottom edge of every page — ideal for titles, dates, and page numbers. Simply configure them once via the Insert tab. The Design tab adds Page Borders, Page Colors, and translucent Watermarks (like DRAFT or CONFIDENTIAL).',
        simpleHi: 'जब डॉक्यूमेंट कई पेज का हो, तो हर पेज पर जाकर खुद नाम और पेज नंबर मत लिखिए! Insert टैब से एक बार ऊपर Header (जैसे रिपोर्ट का नाम) और नीचे Footer (जैसे पेज नंबर) डाल दीजिए — ये अपने आप हर पेज पर छप जाएगा। और अगर किसी नोटिस को खास दिखाना हो या उस पर हल्का DRAFT लिखना हो, तो Design टैब में Page Border और Watermark तैयार हैं।',
        simpleEn: 'For multi-page reports, never type the title or page numbers by hand on every page. Drop a Header at the top and a Footer at the bottom once via the Insert tab, and Word repeats them automatically across the entire document. Want a neat frame or a faint DRAFT stamp behind the text? Head to the Design tab for Page Borders and Watermarks.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Different First Page चुनने से कवर पेज पर हेडर/फ़ुटर और पेज नंबर छिप जाते हैं।',
          en: 'Checking Different First Page hides headers, footers, and page numbers from the cover sheet.',
        ),
        BilingualText(
          hi: 'Watermark: टेक्स्ट के पीछे दिखने वाला हल्का संदेश या कंपनी लोगो।',
          en: 'Watermark: Faint text or logo placed behind the main document content.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n10',
      tag: BilingualText(hi: 'प्रूफिंग', en: 'Proofing'),
      heading: BilingualText(
        hi: '10. Spelling & Grammar, Thesaurus और Word Count',
        en: '10. Spelling & Grammar, Thesaurus, and Word Count',
      ),
      content: BilingualText(
        hi: 'MS Word टाइप करते समय गलतियों को रंगीन लहरदार रेखाओं से चिह्नित करता है। लाल लहरदार रेखा स्पेलिंग गलती बताती है और नीली (या पुराने Word में हरी) रेखा व्याकरण या स्पेसिंग की गलती बताती है। Review टैब में Spelling & Grammar (F7), Thesaurus (Shift + F7) और Word Count टूल मिलते हैं।',
        en: 'MS Word highlights writing issues automatically as you type. Red wavy underlines mark spelling errors, while blue double underlines (green in older Word) flag grammar or spacing mistakes. The Review tab provides Spelling & Grammar (F7), Thesaurus (Shift + F7), and Word Count.',
        simpleHi: 'Word टाइप करते वक्त किसी सख़्त पर अच्छे टीचर की तरह आपकी गलतियाँ रंगीन लाइन से दिखाता रहता है। लाल लहरदार लाइन मतलब स्पेलिंग में चूक है, और नीली (पुराने Word में हरी) लाइन मतलब ग्रामर या स्पेस की गड़बड़ी। एक ही बार में पूरा पेपर जाँचने के लिए बस F7 दबाइए — और किसी शब्द का बेहतर पर्यायवाची ढूँढना हो तो Shift + F7 (Thesaurus) आपके काम आएगा।',
        simpleEn: 'Think of Word as a friendly proofreader watching as you type. Red wavy lines flag spelling slips, while blue underlines (green in older versions) hint at grammar or spacing fixes. Press F7 to check the whole document quickly, and hit Shift + F7 for the built-in Thesaurus whenever you want a stronger word.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'लाल रेखा (Red wavy line): संभावित Spelling त्रुटि।',
          en: 'Red wavy line: Possible Spelling error.',
        ),
        BilingualText(
          hi: 'नीली/हरी रेखा (Blue/Green line): संभावित Grammar या दोहरे स्पेस की गलती।',
          en: 'Blue/Green line: Possible Grammar, consistency, or double-space error.',
        ),
        BilingualText(
          hi: 'Thesaurus (Shift + F7): किसी शब्द के समानार्थी शब्द (Synonyms) खोजने हेतु।',
          en: 'Thesaurus (Shift + F7): Suggests synonyms for the selected word.',
        ),
        BilingualText(
          hi: 'Track Changes: जब दो या अधिक लोग एक ही फ़ाइल संपादित करें तो हर बदलाव को रिकॉर्ड करता है।',
          en: 'Track Changes: Records every insertion and deletion for collaborative editing.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n11',
      tag: BilingualText(hi: 'मेल मर्ज परिचय', en: 'Mail Merge'),
      heading: BilingualText(
        hi: '11. Mail Merge का सरल परिचय',
        en: '11. Simple Overview of Mail Merge',
      ),
      content: BilingualText(
        hi: 'यदि आपको एक ही निमंत्रण पत्र या सर्टिफिकेट 100 अलग-अलग विद्यार्थियों के नाम और पते पर भेजना हो, तो हर पत्र अलग से टाइप करने में घंटों लगेंगे। MS Word की Mail Merge सुविधा एक मुख्य पत्र (Main Document) को डेटा सूची (Data Source, जैसे Excel शीट) से जोड़कर कुछ ही सेकंड में 100 व्यक्तिगत पत्र बना देती है।',
        en: 'Sending the same invitation letter or certificate to 100 different students manually would take hours. Mail Merge combines one Main Document template with a Data Source (such as an Excel list of names and addresses) to generate 100 personalized documents automatically in seconds.',
        simpleHi: 'मान लीजिए स्कूल के 100 बच्चों को एक ही सर्टिफिकेट या निमंत्रण पत्र देना है, बस हर किसी का नाम और पता अलग है। एक-एक करके 100 बार टाइप करेंगे तो पूरा दिन निकल जाएगा! यही जादू Mail Merge करता है — एक मेन लेटर लीजिए, उसमें नाम-पते वाली Excel लिस्ट जोड़ दीजिए, और कुछ सेकंड में Word आपके लिए 100 अलग-अलग नामों वाले पत्र तैयार कर देता है।',
        simpleEn: 'Suppose you have to send the same invitation or certificate to 100 students, each with their own name and address. Editing 100 files by hand would take forever! Mail Merge solves this cleanly: pair one master letter with an Excel list of names, and Word generates all 100 personalized letters in seconds.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Main Document: वह मुख्य पत्र जिसमें स्थायी टेक्स्ट और मर्ज फ़ील्ड्स (जैसे «Name») होते हैं।',
          en: 'Main Document: The template letter containing shared text and merge fields (e.g., «Name»).',
        ),
        BilingualText(
          hi: 'Data Source: नाम, पता, रोल नंबर आदि की तालिका (Excel या Word में)।',
          en: 'Data Source: The table storing recipient names, addresses, or roll numbers.',
        ),
        BilingualText(
          hi: 'यह सुविधा Mailings टैब → Start Mail Merge के अंतर्गत मिलती है।',
          en: 'Located under the Mailings tab → Start Mail Merge.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_8_n12',
      tag: BilingualText(hi: 'प्रिंटिंग', en: 'Printing'),
      heading: BilingualText(
        hi: '12. Print Preview और प्रिंटिंग के चरण',
        en: '12. Print Preview and Printing Settings',
      ),
      content: BilingualText(
        hi: 'कागज़ और स्याही बचाने के लिए प्रिंट बटन दबाने से पहले दाईं ओर दिखने वाले Print Preview को अवश्य जाँचें। Ctrl + P दबाने पर एक ही स्क्रीन में प्रिंटर चयन, कॉपियों की संख्या, विशेष पेज रेंज, दोनों तरफ़ प्रिंट (Duplex) और एक शीट पर कई पेज (Pages per sheet) जैसे विकल्प मिल जाते हैं।',
        en: 'Always inspect the live Print Preview on the right pane before printing to avoid wasting paper and ink. Pressing Ctrl + P brings together printer selection, copy count, custom page ranges, two-sided (Duplex) printing, and multiple pages per sheet in one screen.',
        simpleHi: 'प्रिंट निकालते वक्त कागज़ और स्याही बचाने का सबसे पक्का नियम है: Print दबाने से पहले दाईं तरफ़ वाला Print Preview ध्यान से देख लीजिए। क्या आखिरी दो लाइनें अगले पेज पर अकेली तो नहीं लटक रहीं? Ctrl + P की स्क्रीन पर ही आपको प्रिंटर चुनने, पेज नंबर तय करने (जैसे 1-3), आगे-पीछे दोनों तरफ़ प्रिंट (Duplex) और एक शीट पर दो पेज निकालने के सारे ऑप्शन मिल जाते हैं।',
        simpleEn: 'Save paper, ink, and awkward re-prints with one simple habit: always glance at Print Preview after pressing Ctrl + P. Catch sneaky errors like two lonely lines spilling onto a blank extra page! From that single screen you can pick your printer, choose exact pages, print both sides (Duplex), or fit multiple pages onto one sheet.',
      ),
      steps: [
        BilingualText(
          hi: 'Ctrl + P (या File → Print) दबाएँ।',
          en: 'Press Ctrl + P (or go to File → Print).',
        ),
        BilingualText(
          hi: 'Copies में आवश्यक प्रतियों की संख्या चुनें और सही Printer सिलेक्ट करें।',
          en: 'Set the required number of Copies and select the correct Printer.',
        ),
        BilingualText(
          hi: 'Settings में All Pages, Current Page, या Custom Range (जैसे 1-3, 5) तय करें।',
          en: 'Under Settings, pick All Pages, Current Page, or Custom Range (e.g., 1-3, 5).',
        ),
        BilingualText(
          hi: 'दाईं ओर के Preview में मार्जिन व पेज ब्रेक की जाँच करके Print पर क्लिक करें।',
          en: 'Inspect margins and page breaks in the Preview pane, then click Print.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Word Processor', en: 'Word Processor'),
      definition: BilingualText(
        hi: 'ऐसा सॉफ़्टवेयर जो दस्तावेज़ बनाने, सजाने, सुधारने, सहेजने और प्रिंट करने की पूरी सुविधा देता है (जैसे MS Word)।',
        en: 'Software that enables creating, formatting, editing, saving, and printing rich documents (e.g., MS Word).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Ribbon (रिबन)', en: 'Ribbon'),
      definition: BilingualText(
        hi: 'MS Word विंडो के ऊपरी हिस्से की पट्टी जिसमें Tabs और Groups के रूप में सभी टूल्स व्यवस्थित होते हैं।',
        en: 'The top command strip organizing MS Word tools into logical Tabs and Groups.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Alignment (संरेखण)', en: 'Alignment'),
      definition: BilingualText(
        hi: 'पेज के मार्जिन के सापेक्ष टेक्स्ट की स्थिति — Left, Center, Right या Justify।',
        en: 'How paragraph text aligns horizontally relative to page margins — Left, Center, Right, or Justify.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Format Painter', en: 'Format Painter'),
      definition: BilingualText(
        hi: 'एक टेक्स्ट की फ़ॉन्ट शैली, रंग व आकार को कॉपी करके तुरंत दूसरे टेक्स्ट पर लगाने वाला ब्रश टूल।',
        en: 'A brush tool that copies formatting attributes from one text selection and applies them to another.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Margin (मार्जिन)', en: 'Margin'),
      definition: BilingualText(
        hi: 'पेज के चारों किनारों और मुख्य टेक्स्ट के बीच छूटी हुई खाली सफेद जगह।',
        en: 'The blank white border space between the physical edge of the paper and the document text.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Header & Footer', en: 'Header & Footer'),
      definition: BilingualText(
        hi: 'डॉक्यूमेंट के प्रत्येक पेज के सबसे ऊपर (Header) और सबसे नीचे (Footer) स्वतः दोहराई जाने वाली जानकारी।',
        en: 'Repeated content displayed inside the top margin (Header) and bottom margin (Footer) of pages.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Cell (सेल)', en: 'Cell'),
      definition: BilingualText(
        hi: 'किसी टेबल में एक पंक्ति (Row) और एक स्तंभ (Column) के कटान से बना एक बॉक्स।',
        en: 'A single rectangular box formed by the intersection of a row and a column inside a table.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Watermark (वॉटरमार्क)', en: 'Watermark'),
      definition: BilingualText(
        hi: 'मुख्य टेक्स्ट के पीछे हल्के पारदर्शी रूप में दिखने वाला टेक्स्ट (जैसे DRAFT) या चित्र/लोगो।',
        en: 'A faint translucent text label (like DRAFT) or image displayed behind page text.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'टेक्स्ट Alignment के चारों प्रकार',
        en: 'Four Types of Paragraph Alignment',
      ),
      headers: [
        BilingualText(hi: 'Alignment', en: 'Alignment'),
        BilingualText(hi: 'शॉर्टकट', en: 'Shortcut'),
        BilingualText(hi: 'विवरण व सर्वोत्तम उपयोग', en: 'Description & Best Use'),
      ],
      rows: [
        [
          BilingualText(hi: 'Left Align', en: 'Left Align'),
          BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
          BilingualText(hi: 'बायाँ किनारा सीधा; सामान्य टाइपिंग के लिए डिफ़ॉल्ट।', en: 'Flush left edge; default for general typing.'),
        ],
        [
          BilingualText(hi: 'Center Align', en: 'Center Align'),
          BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
          BilingualText(hi: 'बीच में; शीर्षक, कवर पेज व नोटिस हेडिंग के लिए।', en: 'Centered horizontally; best for titles and headings.'),
        ],
        [
          BilingualText(hi: 'Right Align', en: 'Right Align'),
          BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
          BilingualText(hi: 'दायाँ किनारा सीधा; पत्र की तारीख या हस्ताक्षर हेतु।', en: 'Flush right edge; good for dates and signatures.'),
        ],
        [
          BilingualText(hi: 'Justify', en: 'Justify'),
          BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
          BilingualText(hi: 'दोनों किनारे सीधे; रिपोर्ट, निबंध व पुस्तकों के लिए उत्तम।', en: 'Even left and right edges; ideal for reports and books.'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Portrait बनाम Landscape Orientation',
        en: 'Portrait vs Landscape Orientation',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Portrait (पोर्ट्रेट)', en: 'Portrait'),
        BilingualText(hi: 'Landscape (लैंडस्केप)', en: 'Landscape'),
      ],
      rows: [
        [
          BilingualText(hi: 'दिशा व आकार', en: 'Direction'),
          BilingualText(hi: 'ऊँचाई अधिक, चौड़ाई कम (सीधा)', en: 'Taller than wide (vertical)'),
          BilingualText(hi: 'चौड़ाई अधिक, ऊँचाई कम (आड़ा)', en: 'Wider than tall (horizontal)'),
        ],
        [
          BilingualText(hi: 'A4 माप', en: 'A4 Dimensions'),
          BilingualText(hi: '210 mm × 297 mm', en: '210 mm × 297 mm'),
          BilingualText(hi: '297 mm × 210 mm', en: '297 mm × 210 mm'),
        ],
        [
          BilingualText(hi: 'उपयुक्त दस्तावेज़', en: 'Best For'),
          BilingualText(hi: 'पत्र, रिज़्यूमे, रिपोर्ट, प्रश्न-पत्र', en: 'Letters, resumes, reports'),
          BilingualText(hi: 'बड़े टेबल, सर्टिफिकेट, ब्रोशर', en: 'Wide tables, certificates, flyers'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'MS Word मुख्य विंडो संरचना',
        en: 'MS Word Main Window Structure',
      ),
      ascii: r'''+----------------------------------------------------------------+
| [QAT]        Document1 - Word                     [_] [□] [X]  | <- Title Bar
+----------------------------------------------------------------+
| File | Home | Insert | Design | Layout | References | Review   | <- Tabs
+----------------------------------------------------------------+
| [Paste] [B I U  Aa] [Align L/C/R/J] [Bullets] [Heading Styles] | <- Ribbon
+----------------------------------------------------------------+
|       1     2     3     4     5     6     7                    | <- Ruler
+----------------------------------------------------------------+
|   +--------------------------------------------------------+   |
|   |  Header (e.g., School Name)                            |   |
|   |  Main Document Workspace Area...                       |   | <- Page
|   |  +---------+---------+                                 |   |
|   |  | Table   | Cells   |                                 |   |
|   |  +---------+---------+                                 |   |
|   |  Footer (Page 1 of 3)                                  |   |
|   +--------------------------------------------------------+   |
+----------------------------------------------------------------+
| Page 1 of 3  |  245 words  |  English (US)        [-===+ 100%] | <- Status Bar
+----------------------------------------------------------------+''',
      caption: BilingualText(
        hi: 'MS Word में Title Bar, Ribbon Tabs, Ruler, Page (Header/Footer सहित) और Status Bar की स्थिति।',
        en: 'Arrangement of Title Bar, Ribbon Tabs, Ruler, Page area with Header/Footer, and Status Bar in MS Word.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Mail Merge प्रक्रिया आरेख',
        en: 'Mail Merge Process Diagram',
      ),
      ascii: r'''  +-------------------------+       +-------------------------+
  |     Main Document       |       |      Data Source        |
  |  (Letter + <<Name>>,    |  (+)  |  (Excel/Word List of    |
  |   <<RollNo>>, <<City>>) |       |   100 Student Records)  |
  +-------------------------+       +-------------------------+
                 \                             /
                  v                           v
                +-------------------------------+
                |    MS Word Mail Merge Engine  |
                +-------------------------------+
                                |
                                v
      [Letter 1]  [Letter 2]  [Letter 3] ... [Letter 100]''',
      caption: BilingualText(
        hi: 'एक ही मुख्य पत्र टेम्पलेट और डेटा सूची से स्वचालित रूप से अनेक व्यक्तिगत पत्र तैयार करने की प्रक्रिया।',
        en: 'How Mail Merge combines one template letter with a recipient list to produce personalized letters.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + B / I / U — Bold / Italic / Underline',
    'Ctrl + L / E / R / J — Left / Center / Right / Justify Align',
    'Ctrl + 1 / 2 / 5 — Single / Double / 1.5 Line Spacing',
    'Ctrl + Enter — Insert Page Break (नया पेज)',
    'Ctrl + Shift + C / V — Copy / Paste Formatting (Format Painter)',
    'Shift + F3 — Change Text Case (UPPER/lower/Title)',
    'F7 — Spelling and Grammar Check',
    'Shift + F7 — Thesaurus (समानार्थी शब्द)',
    'Ctrl + K — Insert Hyperlink',
    'Ctrl + P — Print & Print Preview',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'MS Word एक शक्तिशाली वर्ड प्रोसेसर है; इसका रन कमांड winword और डिफ़ॉल्ट एक्सटेंशन .docx है।',
      en: 'MS Word is a powerful word processor; its Run command is winword and default extension is .docx.',
    ),
    BilingualText(
      hi: 'Ribbon कमांड्स को Tabs (Home, Insert, Layout आदि) और Groups में व्यवस्थित रखता है।',
      en: 'The Ribbon organizes tools logically into Tabs (Home, Insert, Layout, etc.) and Groups.',
    ),
    BilingualText(
      hi: 'Justify (Ctrl + J) से पैराग्राफ के दोनों किनारे सीधे हो जाते हैं जो रिपोर्ट व पत्रों के लिए सर्वोत्तम है।',
      en: 'Justify (Ctrl + J) aligns both left and right edges cleanly for reports and formal letters.',
    ),
    BilingualText(
      hi: 'Tables में Tab से अगले सेल में जाते हैं, तथा Merge/Split Cells से टेबल को सजाया जाता है।',
      en: 'Press Tab to jump across Table cells, and use Merge/Split Cells to structure headers.',
    ),
    BilingualText(
      hi: 'चित्र जोड़ने के बाद Wrap Text सेट करके उसे पेज पर मनचाही जगह रखा जा सकता है।',
      en: 'After inserting an image, adjusting Wrap Text allows smooth placement anywhere on the page.',
    ),
    BilingualText(
      hi: 'A4 सबसे मानक पेपर आकार है; Landscape चौड़े टेबल और सर्टिफिकेट के लिए उपयुक्त है।',
      en: 'A4 is the standard paper size; Landscape suits wide tables and certificates.',
    ),
    BilingualText(
      hi: 'लाल लहरदार रेखा स्पेलिंग त्रुटि और नीली/हरी रेखा व्याकरण त्रुटि दर्शाती है; F7 से प्रूफिंग होती है।',
      en: 'Red wavy lines show spelling errors and blue/green lines show grammar errors; F7 checks both.',
    ),
    BilingualText(
      hi: 'Mail Merge एक ही पत्र को अनेक प्राप्तकर्ताओं के नाम-पते के साथ स्वचालित रूप से तैयार करता है।',
      en: 'Mail Merge generates personalized copies of one letter for many recipients automatically.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_8_p1',
      title: BilingualText(
        hi: 'फ़ॉर्मेट किया हुआ औपचारिक आवेदन पत्र तैयार करना',
        en: 'Create a Professionally Formatted Formal Application',
      ),
      objective: BilingualText(
        hi: 'Font फ़ॉर्मेटिंग, Alignment, Line Spacing, Page Setup और PDF Export का अभ्यास करना।',
        en: 'Practice Font formatting, Alignment, Line Spacing, Page Setup, and exporting to PDF.',
      ),
      toolName: 'Microsoft Word',
      duration: '25 mins',
      steps: [
        BilingualText(
          hi: 'MS Word खोलें और Blank document चुनें। Layout → Size → A4 और Margins → Normal सेट करें।',
          en: 'Open MS Word, select Blank document, and set Layout → Size → A4 with Normal margins.',
        ),
        BilingualText(
          hi: 'सबसे ऊपर "APPLICATION FOR LEAVE" टाइप करें, इसे Center Align (Ctrl + E), Bold और Underline करें।',
          en: 'Type "APPLICATION FOR LEAVE" at the top, apply Center Align (Ctrl + E), Bold, and Underline.',
        ),
        BilingualText(
          hi: 'तारीख Right Align (Ctrl + R) करें और मुख्य विषयवस्तु को Justify (Ctrl + J) व 1.5 Line Spacing (Ctrl + 5) दें।',
          en: 'Right-align the date (Ctrl + R), then format body paragraphs as Justify (Ctrl + J) with 1.5 line spacing (Ctrl + 5).',
        ),
        BilingualText(
          hi: 'F7 दबाकर Spelling & Grammar जाँचें और अपनी फ़ाइल को LeaveApplication.docx नाम से सेव करें।',
          en: 'Press F7 to verify Spelling & Grammar, and save the file as LeaveApplication.docx.',
        ),
        BilingualText(
          hi: 'File → Save As से Save as type "PDF (*.pdf)" चुनकर एक प्रिंट-रेडी PDF कॉपी भी सेव करें।',
          en: 'Use File → Save As and pick "PDF (*.pdf)" to export a print-ready PDF copy.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'LeaveApplication.docx और LeaveApplication.pdf साफ-सुथरे मार्जिन और सही अलाइनमेंट के साथ तैयार होती हैं।',
        en: 'Clean LeaveApplication.docx and LeaveApplication.pdf files with balanced margins and crisp alignment.',
      ),
    ),
    PracticalTask(
      id: 'basic_8_p2',
      title: BilingualText(
        hi: 'छात्र अंक-तालिका (Marksheet Table) और हेडर-फ़ुटर बनाना',
        en: 'Build a Student Marksheet Table with Header & Footer',
      ),
      objective: BilingualText(
        hi: 'Insert Table, Merge Cells, Table Shading, Page Border और Header/Footer का व्यावहारिक उपयोग सीखना।',
        en: 'Practice inserting tables, merging header cells, adding shading, page borders, and headers/footers.',
      ),
      toolName: 'Microsoft Word',
      duration: '30 mins',
      steps: [
        BilingualText(
          hi: 'Insert → Header से संस्थान का नाम लिखें और Insert → Footer से Page Number जोड़ें।',
          en: 'Insert your institute name via Insert → Header and add Page Number via Insert → Footer.',
        ),
        BilingualText(
          hi: 'Insert → Table से 5 Columns × 6 Rows की एक टेबल बनाएँ।',
          en: 'Create a 5-column × 6-row table via Insert → Table.',
        ),
        BilingualText(
          hi: 'पहली रो के सभी 5 सेल चुनें, Right-click → Merge Cells करके "STUDENT MARKSHEET" लिखें और सेंटर करें।',
          en: 'Select all 5 cells in row 1, Right-click → Merge Cells, type "STUDENT MARKSHEET", and center it.',
        ),
        BilingualText(
          hi: 'दूसरी रो में Subject, Max Marks, Obtained, Grade, Result भरें और Table Design से हल्का शेडिंग रंग दें।',
          en: 'Enter column headers in row 2 (Subject, Max Marks, Obtained, Grade, Result) and apply light shading from Table Design.',
        ),
        BilingualText(
          hi: 'Design → Page Borders से एक साधारण बॉक्स बॉर्डर लगाएँ और Ctrl + P से Print Preview देखें।',
          en: 'Add a simple Box border under Design → Page Borders and verify layout in Ctrl + P Print Preview.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'हेडर, फ़ुटर, पेज बॉर्डर और मर्ज हेडिंग के साथ एक व्यवस्थित स्टूडेंट मार्कशीट तैयार हो जाती है।',
        en: 'A polished marksheet featuring merged header row, shaded column headers, page border, and footer page number.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'MS Word में चित्र डालने के बाद वह माउस से आसानी से हिल नहीं रहा है — क्या करेंगे?',
        en: 'After inserting an image in MS Word, it refuses to drag freely — how do you fix this?',
      ),
      answer: BilingualText(
        hi: 'डिफ़ॉल्ट रूप से चित्र "In Line with Text" रहता है। चित्र पर क्लिक करें → Picture Format → Wrap Text → Square या In Front of Text चुनें। अब चित्र को कहीं भी आसानी से खिसकाया जा सकता है।',
        en: 'Inserted images default to "In Line with Text". Select the picture → Picture Format → Wrap Text → choose Square or In Front of Text to drag it freely anywhere on the page.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: '10 पेज की रिपोर्ट में केवल कवर पेज (पेज 1) से हेडर और पेज नंबर कैसे हटाएँगे?',
        en: 'How do you hide the header and page number only from the cover page (page 1) of a 10-page report?',
      ),
      answer: BilingualText(
        hi: 'हेडर या फ़ुटर पर डबल-क्लिक करके Header & Footer टैब खोलें और "Different First Page" चेकबॉक्स को टिक कर दें। इससे पहले पेज का हेडर/फ़ुटर हटकर केवल पेज 2 से 10 पर दिखेगा।',
        en: 'Double-click inside the header or footer to open the Header & Footer tab and check "Different First Page". Headers and page numbers will stay hidden on page 1 and appear from page 2 onward.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि किसी पैराग्राफ का फ़ॉन्ट, रंग व बोल्ड एक बार में 5 अलग हेडिंग पर लगाना हो तो सबसे तेज़ टूल कौन सा है?',
        en: 'Which tool is fastest for copying font, color, and bold styling onto 5 separate headings?',
      ),
      answer: BilingualText(
        hi: 'Format Painter! पहले सजी हुई हेडिंग सेलेक्ट करें, Home टैब में Format Painter आइकन पर डबल-क्लिक करें, फिर सभी 5 हेडिंग पर बारी-बारी क्लिक करें और अंत में Esc दबाएँ।',
        en: 'Format Painter! Select the styled heading, double-click the Format Painter icon on the Home tab, click each of the 5 target headings, then press Esc when finished.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'basic_8_q1',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word 2007 और उसके बाद के संस्करणों का डिफ़ॉल्ट फ़ाइल एक्सटेंशन क्या है?',
        en: 'What is the default file extension of MS Word 2007 and later versions?',
      ),
      options: [
        BilingualText(hi: '.doc', en: '.doc'),
        BilingualText(hi: '.docx', en: '.docx'),
        BilingualText(hi: '.txt', en: '.txt'),
        BilingualText(hi: '.xlsx', en: '.xlsx'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Word 2007 से डिफ़ॉल्ट एक्सटेंशन .docx हो गया (पहले .doc था)।',
        en: 'Since Word 2007, the default extension has been .docx (previously .doc).',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q2',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Run बॉक्स (Win + R) में MS Word खोलने का कमांड क्या है?',
        en: 'Which command launches MS Word from the Run dialog (Win + R)?',
      ),
      options: [
        BilingualText(hi: 'msword', en: 'msword'),
        BilingualText(hi: 'winword', en: 'winword'),
        BilingualText(hi: 'word.exe', en: 'word.exe'),
        BilingualText(hi: 'docopen', en: 'docopen'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Run डायलॉग में winword लिखकर Enter दबाने से MS Word खुलता है।',
        en: 'Typing winword in the Run dialog starts Microsoft Word.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q3',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पैराग्राफ को दोनों किनारों (Left और Right) से सीधा करने का शॉर्टकट क्या है?',
        en: 'Which shortcut aligns a paragraph evenly on both left and right edges (Justify)?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ctrl + J Justify Alignment लागू करता है।',
        en: 'Ctrl + J applies Justify alignment.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q4',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में Center Alignment के लिए कौन सा शॉर्टकट उपयोग होता है?',
        en: 'What is the keyboard shortcut for Center Alignment in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + C', en: 'Ctrl + C'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Ctrl + M', en: 'Ctrl + M'),
        BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + C Copy के लिए आरक्षित है, इसलिए Center Align का शॉर्टकट Ctrl + E है।',
        en: 'Ctrl + C is reserved for Copy, so Center Align uses Ctrl + E.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q5',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Spelling और Grammar जाँचने की शॉर्टकट की कौन सी है?',
        en: 'Which function key launches Spelling & Grammar check in MS Word?',
      ),
      options: [
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F7', en: 'F7'),
        BilingualText(hi: 'F9', en: 'F9'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'F7 Spelling & Grammar चलाता है और Shift + F7 Thesaurus खोलता है।',
        en: 'F7 runs Spelling & Grammar, while Shift + F7 opens the Thesaurus.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q6',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किसी शब्द के नीचे लाल लहरदार रेखा (Red wavy underline) क्या दर्शाती है?',
        en: 'What does a red wavy underline beneath a word indicate?',
      ),
      options: [
        BilingualText(hi: 'Hyperlink', en: 'Hyperlink'),
        BilingualText(hi: 'Spelling की गलती', en: 'Spelling error'),
        BilingualText(hi: 'Bold फ़ॉर्मेटिंग', en: 'Bold formatting'),
        BilingualText(hi: 'Page Break', en: 'Page Break'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'लाल रेखा स्पेलिंग गलती और नीली/हरी रेखा व्याकरण त्रुटि दर्शाती है।',
        en: 'Red wavy underlines mark spelling errors, while blue/green indicate grammar issues.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q7',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'डॉक्यूमेंट में तुरंत नया Page Break डालने का शॉर्टकट क्या है?',
        en: 'Which shortcut inserts a manual Page Break in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Shift + Enter', en: 'Shift + Enter'),
        BilingualText(hi: 'Ctrl + Enter', en: 'Ctrl + Enter'),
        BilingualText(hi: 'Alt + Enter', en: 'Alt + Enter'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Enter कर्सर के आगे की सामग्री को तुरंत नए पेज पर भेज देता है।',
        en: 'Ctrl + Enter starts a fresh page immediately at the cursor.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q8',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'H₂O में नीचे लिखे गए "2" को क्या कहते हैं?',
        en: 'What is the lowered "2" in H₂O called?',
      ),
      options: [
        BilingualText(hi: 'Superscript', en: 'Superscript'),
        BilingualText(hi: 'Subscript', en: 'Subscript'),
        BilingualText(hi: 'Strikethrough', en: 'Strikethrough'),
        BilingualText(hi: 'Small Caps', en: 'Small Caps'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'बेसलाइन से नीचे छोटे अक्षर Subscript (Ctrl + =) और ऊपर वाले Superscript कहलाते हैं।',
        en: 'Lowered characters are Subscript (Ctrl + =); raised ones are Superscript.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q9',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक ही डॉक्यूमेंट में सभी टेक्स्ट की फ़ॉर्मेटिंग दूसरे टेक्स्ट पर कॉपी करने के लिए कौन सा टूल है?',
        en: 'Which tool copies formatting from one piece of text and applies it to another?',
      ),
      options: [
        BilingualText(hi: 'Clip Art', en: 'Clip Art'),
        BilingualText(hi: 'Format Painter', en: 'Format Painter'),
        BilingualText(hi: 'Word Art', en: 'Word Art'),
        BilingualText(hi: 'Header', en: 'Header'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Format Painter फ़ॉन्ट, रंग और स्टाइल को एक जगह से दूसरी जगह कॉपी करता है।',
        en: 'Format Painter replicates font, color, and styling attributes easily.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q10',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भारत में प्रिंटिंग के लिए मानक A4 पेपर का आकार कितना होता है?',
        en: 'What are the standard dimensions of an A4 sheet?',
      ),
      options: [
        BilingualText(hi: '100 × 200 mm', en: '100 × 200 mm'),
        BilingualText(hi: '210 × 297 mm', en: '210 × 297 mm'),
        BilingualText(hi: '250 × 350 mm', en: '250 × 350 mm'),
        BilingualText(hi: '180 × 240 mm', en: '180 × 240 mm'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'मानक A4 पेपर का आकार 210 × 297 मिलीमीटर होता है।',
        en: 'Standard ISO A4 paper measures 210 × 297 millimeters.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q11',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'चौड़े टेबल या सर्टिफिकेट के लिए कौन सा पेज Orientation सबसे उपयुक्त है?',
        en: 'Which page orientation is best suited for wide tables or certificates?',
      ),
      options: [
        BilingualText(hi: 'Portrait', en: 'Portrait'),
        BilingualText(hi: 'Landscape', en: 'Landscape'),
        BilingualText(hi: 'Vertical', en: 'Vertical'),
        BilingualText(hi: 'Narrow', en: 'Narrow'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Landscape में चौड़ाई अधिक होती है जिससे चौड़े कॉलम व सर्टिफिकेट आसानी से समाते हैं।',
        en: 'Landscape provides greater width for broad tables and certificates.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q12',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'टेबल के अंतिम सेल में कौन सी कुंजी दबाने से स्वतः नई Row जुड़ जाती है?',
        en: 'Pressing which key in the last cell of a Word table adds a new row?',
      ),
      options: [
        BilingualText(hi: 'Spacebar', en: 'Spacebar'),
        BilingualText(hi: 'Tab', en: 'Tab'),
        BilingualText(hi: 'Shift', en: 'Shift'),
        BilingualText(hi: 'Esc', en: 'Esc'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'आख़िरी सेल में Tab दबाने पर ठीक नीचे एक नई खाली पंक्ति जुड़ जाती है।',
        en: 'Pressing Tab inside the bottom-right cell inserts a new blank row below.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q13',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कई सेलों को मिलाकर एक बड़ा सेल बनाने की प्रक्रिया क्या कहलाती है?',
        en: 'Combining multiple table cells into one larger cell is called:',
      ),
      options: [
        BilingualText(hi: 'Split Cells', en: 'Split Cells'),
        BilingualText(hi: 'Merge Cells', en: 'Merge Cells'),
        BilingualText(hi: 'Delete Cells', en: 'Delete Cells'),
        BilingualText(hi: 'Sort Cells', en: 'Sort Cells'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Merge Cells कई सेलों को जोड़ता है, जबकि Split Cells एक सेल को कई में बाँटता है।',
        en: 'Merge Cells combines cells; Split Cells divides a cell into multiple parts.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q14',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में 1.5 Line Spacing लागू करने का शॉर्टकट क्या है?',
        en: 'What is the shortcut for 1.5 line spacing in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + 1', en: 'Ctrl + 1'),
        BilingualText(hi: 'Ctrl + 2', en: 'Ctrl + 2'),
        BilingualText(hi: 'Ctrl + 5', en: 'Ctrl + 5'),
        BilingualText(hi: 'Ctrl + 1.5', en: 'Ctrl + 1.5'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ctrl + 1 से Single, Ctrl + 2 से Double और Ctrl + 5 से 1.5 लाइन स्पेसिंग लगती है।',
        en: 'Ctrl + 1 is Single, Ctrl + 2 is Double, and Ctrl + 5 is 1.5 line spacing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q15',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'समानार्थी शब्द (Synonyms) देखने के लिए Thesaurus की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut opens the Thesaurus for synonyms in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Shift + F3', en: 'Shift + F3'),
        BilingualText(hi: 'Shift + F7', en: 'Shift + F7'),
        BilingualText(hi: 'Ctrl + F7', en: 'Ctrl + F7'),
        BilingualText(hi: 'Alt + F7', en: 'Alt + F7'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Shift + F7 Thesaurus पैनल खोलता है।',
        en: 'Shift + F7 opens the Thesaurus task pane.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q16',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'मुख्य टेक्स्ट के पीछे हल्के पारदर्शी रूप में दिखने वाला टेक्स्ट या लोगो क्या कहलाता है?',
        en: 'What is faint translucent text or logo placed behind page content called?',
      ),
      options: [
        BilingualText(hi: 'Footnote', en: 'Footnote'),
        BilingualText(hi: 'Watermark', en: 'Watermark'),
        BilingualText(hi: 'Bookmark', en: 'Bookmark'),
        BilingualText(hi: 'Caption', en: 'Caption'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Watermark Design टैब से जोड़ा जाता है (जैसे CONFIDENTIAL या DRAFT)।',
        en: 'Watermarks are added from the Design tab behind main body text.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q17',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में Hyperlink जोड़ने का शॉर्टकट क्या है?',
        en: 'Which shortcut inserts a Hyperlink in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'),
        BilingualText(hi: 'Ctrl + K', en: 'Ctrl + K'),
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
        BilingualText(hi: 'Ctrl + U', en: 'Ctrl + U'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + K से Insert Hyperlink डायलॉग खुलता है।',
        en: 'Ctrl + K opens the Insert Hyperlink dialog.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q18',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक ही पत्र को 100 लोगों के अलग-अलग नाम व पते के साथ बनाने वाली सुविधा कौन सी है?',
        en: 'Which MS Word feature creates 100 personalized copies of a letter automatically?',
      ),
      options: [
        BilingualText(hi: 'Track Changes', en: 'Track Changes'),
        BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
        BilingualText(hi: 'Word Count', en: 'Word Count'),
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Mail Merge Main Document और Data Source को जोड़कर व्यक्तिगत पत्र बनाता है।',
        en: 'Mail Merge joins a Main Document template with a Data Source list.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q19',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में चयनित टेक्स्ट का Case (UPPERCASE/lowercase) बदलने का शॉर्टकट क्या है?',
        en: 'Which shortcut toggles text case (UPPER/lower/Title) in MS Word?',
      ),
      options: [
        BilingualText(hi: 'Shift + F3', en: 'Shift + F3'),
        BilingualText(hi: 'Ctrl + F3', en: 'Ctrl + F3'),
        BilingualText(hi: 'Alt + F3', en: 'Alt + F3'),
        BilingualText(hi: 'Shift + F1', en: 'Shift + F1'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Shift + F3 से Change Case विकल्प बारी-बारी से बदलते हैं।',
        en: 'Shift + F3 cycles selected text through capitalization cases.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_q20',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पेज के सबसे नीचे स्वतः दोहराया जाने वाला क्षेत्र जहाँ पेज नंबर जोड़े जाते हैं, क्या कहलाता है?',
        en: 'What is the repeated area at the bottom of every page where page numbers often sit?',
      ),
      options: [
        BilingualText(hi: 'Header', en: 'Header'),
        BilingualText(hi: 'Footer', en: 'Footer'),
        BilingualText(hi: 'Ribbon', en: 'Ribbon'),
        BilingualText(hi: 'Title Bar', en: 'Title Bar'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Footer सबसे नीचे होता है जबकि Header सबसे ऊपर होता है।',
        en: 'Footer sits in the bottom margin; Header sits in the top margin.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'basic_8_fb1',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word को Run डायलॉग से खोलने के लिए ________ टाइप किया जाता है।',
        en: 'Type ________ in the Run dialog to launch MS Word.',
      ),
      acceptedAnswers: ['winword'],
      explanation: BilingualText(
        hi: 'winword MS Word का कार्यकारी कमांड है।',
        en: 'winword is the Run executable command for MS Word.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb2',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'आधुनिक MS Word डॉक्यूमेंट का डिफ़ॉल्ट एक्सटेंशन ________ है।',
        en: 'The default extension of a modern MS Word document is ________.',
      ),
      acceptedAnswers: ['.docx', 'docx'],
      explanation: BilingualText(
        hi: 'Word 2007 से .docx मानक एक्सटेंशन है।',
        en: '.docx has been the default Word extension since Word 2007.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb3',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'टेबल में पंक्ति और स्तंभ के मिलने से बना बॉक्स ________ कहलाता है।',
        en: 'The intersection of a row and a column in a table is called a ________.',
      ),
      acceptedAnswers: ['cell'],
      explanation: BilingualText(
        hi: 'टेबल के हर एक डिब्बे को Cell कहते हैं।',
        en: 'Each individual box inside a table is called a cell.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb4',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'पेज के किनारों पर छूटी सफेद जगह को ________ कहते हैं।',
        en: 'The blank white space around the edges of a page is called ________.',
      ),
      acceptedAnswers: ['margin', 'margins'],
      explanation: BilingualText(
        hi: 'Margins को Layout टैब से बदला जाता है।',
        en: 'Page margins can be adjusted from the Layout tab.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb5',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word में Spelling & Grammar जाँचने के लिए ________ कुंजी दबाई जाती है।',
        en: 'Function key ________ starts Spelling & Grammar check in MS Word.',
      ),
      acceptedAnswers: ['f7'],
      explanation: BilingualText(
        hi: 'F7 दबाने से प्रूफिंग पैनल खुलता है।',
        en: 'Pressing F7 opens the Spelling & Grammar checker.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb6',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'दोनों किनारों को एक सीध में करने वाले Alignment को ________ कहते हैं।',
        en: 'Alignment that straightens both left and right edges is called ________.',
      ),
      acceptedAnswers: ['justify', 'justified'],
      explanation: BilingualText(
        hi: 'Justify (Ctrl + J) से पैराग्राफ साफ़ चौकोर दिखता है।',
        en: 'Justify (Ctrl + J) produces crisp left and right edges.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb7',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'नए पेज के ऊपर स्वतः दोहराया जाने वाला शीर्षक ________ कहलाता है।',
        en: 'Repeated text appearing in the top margin of pages is called a ________.',
      ),
      acceptedAnswers: ['header'],
      explanation: BilingualText(
        hi: 'Header सबसे ऊपर और Footer सबसे नीचे रहता है।',
        en: 'Header repeats at the top; Footer repeats at the bottom.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb8',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डॉक्यूमेंट के दोनों तरफ़ (front & back) प्रिंट करने को ________ प्रिंटिंग कहते हैं।',
        en: 'Printing on both front and back sides of paper is called ________ printing.',
      ),
      acceptedAnswers: ['duplex', 'two-sided', 'double-sided'],
      explanation: BilingualText(
        hi: 'Duplex प्रिंटिंग से लगभग आधा कागज़ बच जाता है।',
        en: 'Duplex printing saves paper by using both sides of a sheet.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb9',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक ही पत्र को कई लोगों के नाम-पते से जोड़ने वाली सुविधा ________ कहलाती है।',
        en: 'The feature that merges one letter template with multiple addresses is ________.',
      ),
      acceptedAnswers: ['mail merge'],
      explanation: BilingualText(
        hi: 'Mail Merge Mailings टैब के अंतर्गत उपलब्ध है।',
        en: 'Mail Merge is available under the Mailings tab.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_fb10',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word में बिना नाम के नए डॉक्यूमेंट का डिफ़ॉल्ट नाम ________ होता है।',
        en: 'A new unsaved MS Word document defaults to the name ________.',
      ),
      acceptedAnswers: ['document1'],
      explanation: BilingualText(
        hi: 'सेव होने से पहले Title Bar में Document1 दिखता है।',
        en: 'Before saving, the Title Bar displays Document1.',
      ),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'basic_8_tf1',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word डॉक्यूमेंट को सीधे PDF फ़ॉर्मेट में सेव (Export) किया जा सकता है।',
        en: 'An MS Word document can be saved directly in PDF format.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Save As या Export से सीधे .pdf फ़ाइल बन सकती है।',
        en: 'True — Save As and Export both support creating .pdf files directly.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf2',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word में Superscript का उदाहरण H₂O है।',
        en: 'H₂O is an example of Superscript in MS Word.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — H₂O में "2" नीचे है इसलिए वह Subscript है; x² Superscript है।',
        en: 'False — the lowered "2" in H₂O is Subscript; raised "2" in x² is Superscript.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf3',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Portrait Orientation में पेज की चौड़ाई उसकी ऊँचाई से अधिक होती है।',
        en: 'In Portrait orientation, page width is greater than page height.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Portrait लंबा (सीधा) होता है; Landscape में चौड़ाई अधिक होती है।',
        en: 'False — Portrait is taller than wide; Landscape is wider than tall.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf4',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word में लाल लहरदार रेखा संभावित Spelling त्रुटि बताती है।',
        en: 'A red wavy underline in MS Word indicates a possible spelling error.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — और नीली या हरी रेखा व्याकरण त्रुटि दर्शाती है।',
        en: 'True — and blue/green underlines indicate grammar errors.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf5',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Header और Footer केवल पहले पेज पर ही डाले जा सकते हैं, बाकी पेजों पर नहीं।',
        en: 'Headers and Footers can only appear on page 1 and not on other pages.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Header/Footer स्वतः पूरे डॉक्यूमेंट के सभी पेजों पर दिखते हैं।',
        en: 'False — Headers and Footers automatically repeat across all pages.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf6',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Table बनने के बाद दो नए टैब — Table Design और Layout — Ribbon पर दिखाई देते हैं।',
        en: 'Selecting a table reveals two contextual tabs: Table Design and Layout.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — ये contextual tabs केवल टेबल सेलेक्ट होने पर ही दिखते हैं।',
        en: 'True — contextual tabs appear whenever the cursor is inside a table.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf7',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word के Status Bar पर कुल शब्दों की संख्या (Word Count) देखी जा सकती है।',
        en: 'The total Word Count is visible on MS Word\'s Status Bar.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Status Bar पर पेज नंबर और कुल शब्द लगातार अपडेट होते हैं।',
        en: 'True — page count and word count update live on the Status Bar.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf8',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Print Preview के बिना प्रिंट करने से हमेशा कागज़ बचता है।',
        en: 'Skipping Print Preview always saves paper.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Print Preview देखने से मार्जिन और अतिरिक्त खाली पेजों की गलती पहले ही पकड़ी जाती है।',
        en: 'False — Print Preview catches unwanted blank pages and cut margins before wasting paper.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf9',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Split Cells एक सेल को कई छोटे सेलों में विभाजित करता है।',
        en: 'Split Cells divides a single table cell into multiple smaller cells.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Merge Cells इसका ठीक विपरीत कार्य करता है।',
        en: 'True — Merge Cells performs the opposite action.',
      ),
    ),
    ExamQuestion(
      id: 'basic_8_tf10',
      courseId: 'basic',
      chapterId: 'basic_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word में केवल एक बार में 1 ही पेज बनाया जा सकता है।',
        en: 'MS Word allows only 1 page per document file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — MS Word में सैकड़ों पेजों की रिपोर्ट या पूरी किताब बनाई जा सकती है।',
        en: 'False — MS Word easily handles multi-page reports and complete books.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. MS Word क्या है? इसके दो प्रमुख उपयोग लिखिए।',
        en: '1. What is MS Word? State two major uses.',
      ),
      answer: BilingualText(
        hi: 'MS Word Microsoft Office का एक प्रमुख वर्ड प्रोसेसर प्रोग्राम है। इसका उपयोग (1) पत्र, आवेदन व रिज़्यूमे बनाने तथा (2) रिपोर्ट, नोटिस व पुस्तकें तैयार करने में होता है।',
        en: 'MS Word is Microsoft Office\'s flagship word processor. Two major uses are (1) creating letters, applications, and resumes, and (2) designing reports, notices, and books.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. Ribbon क्या है और इसमें क्या होता है?',
        en: '2. What is the Ribbon and what does it contain?',
      ),
      answer: BilingualText(
        hi: 'Ribbon विंडो के ऊपरी हिस्से की चौड़ी कमांड पट्टी है। इसमें Home, Insert, Design, Layout जैसे Tabs और उनके भीतर Font, Paragraph जैसे Groups होते हैं।',
        en: 'The Ribbon is the top command strip containing Tabs (Home, Insert, Design, Layout, etc.) organized into functional Groups (like Font and Paragraph).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. Subscript और Superscript में अंतर उदाहरण सहित लिखिए।',
        en: '3. Differentiate between Subscript and Superscript with examples.',
      ),
      answer: BilingualText(
        hi: 'Subscript (Ctrl + =) अक्षर को लाइन से थोड़ा नीचे छोटा दिखाता है, जैसे H₂O। Superscript (Ctrl + Shift + +) अक्षर को लाइन से थोड़ा ऊपर छोटा दिखाता है, जैसे x² या 1st।',
        en: 'Subscript (Ctrl + =) lowers a small character below the baseline, e.g., H₂O. Superscript (Ctrl + Shift + +) raises it above the baseline, e.g., x² or 1st.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. Format Painter का क्या उपयोग है?',
        en: '4. What is the use of Format Painter?',
      ),
      answer: BilingualText(
        hi: 'Format Painter किसी एक चयनित टेक्स्ट का फ़ॉन्ट, रंग, बोल्ड और आकार कॉपी करके उसे अन्य टेक्स्ट पर एक क्लिक में लागू कर देता है, जिससे समय बचता है।',
        en: 'Format Painter copies visual styling (font, color, size, bold) from one selection and applies it instantly to another selection, saving manual effort.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. Justify Alignment क्यों उपयोगी है?',
        en: '5. Why is Justify alignment useful?',
      ),
      answer: BilingualText(
        hi: 'Justify (Ctrl + J) पैराग्राफ के बाएँ और दाएँ दोनों किनारों को एक समान सीधा कर देता है। यह रिपोर्ट, निबंध और किताबों को साफ़ व पेशेवर रूप देता है।',
        en: 'Justify (Ctrl + J) aligns both left and right edges of a paragraph evenly, giving essays, reports, and books a neat textbook look.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. Merge Cells और Split Cells में अंतर लिखिए।',
        en: '6. Differentiate between Merge Cells and Split Cells.',
      ),
      answer: BilingualText(
        hi: 'Merge Cells दो या अधिक सेलों को मिलाकर एक बड़ा सेल बनाता है (जैसे टेबल हेडिंग)। Split Cells एक सेल को कई छोटी पंक्तियों या कॉलम में बाँट देता है।',
        en: 'Merge Cells joins two or more adjacent cells into one larger cell. Split Cells divides a single cell into multiple rows or columns.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. Header और Footer क्या होते हैं?',
        en: '7. What are Headers and Footers?',
      ),
      answer: BilingualText(
        hi: 'Header हर पेज के सबसे ऊपरी मार्जिन में और Footer हर पेज के सबसे निचले मार्जिन में स्वतः दोहराया जाने वाला क्षेत्र है, जहाँ शीर्षक, तारीख या पेज नंबर रहते हैं।',
        en: 'Headers repeat inside the top margin and Footers repeat inside the bottom margin of pages, holding titles, dates, or page numbers.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. लाल और नीली लहरदार रेखाओं का क्या अर्थ है?',
        en: '8. What do red and blue wavy underlines mean in MS Word?',
      ),
      answer: BilingualText(
        hi: 'लाल लहरदार रेखा संभावित Spelling की गलती दर्शाती है, जबकि नीली (या पुराने संस्करण में हरी) रेखा व्याकरण या स्पेसिंग त्रुटि बताती है।',
        en: 'Red wavy underlines mark possible spelling mistakes, while blue (or green in older Word) lines indicate grammar or spacing issues.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. Watermark क्या होता है और इसका एक उदाहरण दीजिए।',
        en: '9. What is a Watermark? Give one example.',
      ),
      answer: BilingualText(
        hi: 'Watermark मुख्य टेक्स्ट के पीछे हल्के पारदर्शी रूप में दिखने वाला संदेश या लोगो है। उदाहरण: किसी मसौदा रिपोर्ट के पीछे "DRAFT" या संस्था का लोगो।',
        en: 'A Watermark is a faint translucent label or logo behind page text. Example: "DRAFT" or an institute logo behind a certificate.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. Print Preview देखना क्यों आवश्यक है?',
        en: '10. Why is it important to check Print Preview?',
      ),
      answer: BilingualText(
        hi: 'Print Preview यह पहले ही दिखा देता है कि कागज़ पर डॉक्यूमेंट कैसा छपेगा। इससे कटे हुए मार्जिन, खराब पेज ब्रेक और अतिरिक्त खाली पेजों से होने वाली बर्बादी बचती है।',
        en: 'Print Preview shows exactly how the document will look on paper, preventing clipped margins, awkward page breaks, and wasted blank sheets.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. MS Word विंडो के विभिन्न भागों और प्रमुख Ribbon Tabs का वर्णन कीजिए।',
        en: '1. Describe the parts of the MS Word window and its primary Ribbon tabs.',
      ),
      outlineAnswer: BilingualText(
        hi: 'विंडो के भाग: (1) Title Bar (नाम + नियंत्रण बटन), (2) Quick Access Toolbar (Save, Undo, Redo), (3) Ribbon, (4) Horizontal व Vertical Rulers, (5) मुख्य Document Area, (6) Scrollbars, और (7) Status Bar (Page count, Word count, View/Zoom)।\nप्रमुख Tabs:\n- Home: Clipboard, Font, Paragraph, Styles, Find/Replace।\n- Insert: Table, Pictures, Shapes, Header/Footer, Page Number, Hyperlink।\n- Design: Themes, Watermark, Page Color, Page Borders।\n- Layout: Margins, Orientation, Size, Columns, Breaks।\n- References: Table of Contents, Footnotes, Citations।\n- Mailings: Mail Merge टूल्स।\n- Review: Spelling & Grammar, Thesaurus, Track Changes।\n- View: Print Layout, Web Layout, Read Mode, Zoom।',
        en: 'Window Parts: (1) Title Bar (filename + window controls), (2) Quick Access Toolbar (Save, Undo, Redo), (3) Ribbon, (4) Horizontal/Vertical Rulers, (5) Document Area, (6) Scrollbars, and (7) Status Bar (Pages, Words, Views, Zoom).\nMain Ribbon Tabs:\n- Home: Clipboard, Font, Paragraph, Styles, Find/Replace.\n- Insert: Table, Pictures, Shapes, Header/Footer, Page Number, Hyperlink.\n- Design: Themes, Watermark, Page Color, Page Borders.\n- Layout: Margins, Orientation, Size, Columns, Breaks.\n- References: Table of Contents, Footnotes, Citations.\n- Mailings: Mail Merge workflow.\n- Review: Spelling & Grammar, Thesaurus, Track Changes.\n- View: Print Layout, Web Layout, Read Mode, Zoom.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. MS Word में Text और Paragraph Formatting की विभिन्न तकनीकों को शॉर्टकट्स सहित समझाइए।',
        en: '2. Explain text and paragraph formatting techniques in MS Word along with keyboard shortcuts.',
      ),
      outlineAnswer: BilingualText(
        hi: 'टेक्स्ट फ़ॉर्मेटिंग (Font Group): Font Family (Arial, Mangal), Font Size, Bold (Ctrl + B), Italic (Ctrl + I), Underline (Ctrl + U), Font Color, Highlight, Subscript (Ctrl + =), Superscript (Ctrl + Shift + +), Change Case (Shift + F3), Format Painter (Ctrl + Shift + C/V) और Clear All Formatting।\nपैराग्राफ फ़ॉर्मेटिंग (Paragraph Group): Alignment — Left (Ctrl + L), Center (Ctrl + E), Right (Ctrl + R), Justify (Ctrl + J)। Line Spacing — Single (Ctrl + 1), Double (Ctrl + 2), 1.5 (Ctrl + 5)। इसके अतिरिक्त Bullets, Numbering, Indent, Borders और Shading पैराग्राफ को स्पष्ट और आकर्षक बनाते हैं।',
        en: 'Text Formatting (Font Group): Font Family (Arial, Mangal), Size, Bold (Ctrl + B), Italic (Ctrl + I), Underline (Ctrl + U), Font Color, Highlight, Subscript (Ctrl + =), Superscript (Ctrl + Shift + +), Change Case (Shift + F3), Format Painter (Ctrl + Shift + C/V), and Clear All Formatting.\nParagraph Formatting (Paragraph Group): Alignment — Left (Ctrl + L), Center (Ctrl + E), Right (Ctrl + R), Justify (Ctrl + J). Line Spacing — Single (Ctrl + 1), Double (Ctrl + 2), 1.5 (Ctrl + 5). Bullets, Numbering, Indents, Borders, and Shading further structure content clearly.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. MS Word में Table बनाने, उसमें पंक्ति/स्तंभ जोड़ने, Merge/Split करने और सजाने के चरण लिखिए।',
        en: '3. Write the steps to create, modify (insert rows/cols, merge/split), and style a Table in MS Word.',
      ),
      outlineAnswer: BilingualText(
        hi: '(1) टेबल बनाना: Insert → Table → ग्रिड से Rows व Columns चुनें (या Insert Table डायलॉग का उपयोग करें)।\n(2) नेविगेशन व डेटा: अगले सेल हेतु Tab और पिछले हेतु Shift + Tab दबाएँ। अंतिम सेल में Tab दबाने पर नई Row जुड़ जाती है।\n(3) पंक्ति/स्तंभ जोड़ना या हटाना: सेल में Right-click → Insert (Above/Below/Left/Right) अथवा Delete Cells/Rows/Columns।\n(4) Merge व Split: कई सेल चुनकर Right-click → Merge Cells (जैसे मुख्य शीर्षक हेतु); किसी एक सेल को बाँटने हेतु Split Cells।\n(5) सजावट: Table Design टैब से Built-in Table Styles, Shading (बैकग्राउंड रंग) और Borders चुनें; Layout टैब से Text Direction व Cell Alignment सेट करें।',
        en: '(1) Creating: Insert → Table → drag the grid (or use Insert Table dialog).\n(2) Navigation: Press Tab for next cell and Shift + Tab for previous; pressing Tab in the last cell appends a new row.\n(3) Insert/Delete: Right-click a cell → Insert (Rows Above/Below, Columns Left/Right) or Delete Rows/Columns.\n(4) Merge & Split: Highlight cells → Right-click → Merge Cells for titles; use Split Cells to divide one cell.\n(5) Styling: Use Table Design for predefined styles, shading, and borders; use Layout tab for cell alignment and text direction.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. Page Setup (Margins, Orientation, Size, Breaks) और Header/Footer/Watermark का महत्व समझाइए।',
        en: '4. Explain Page Setup (Margins, Orientation, Size, Breaks) and the importance of Headers, Footers, and Watermarks.',
      ),
      outlineAnswer: BilingualText(
        hi: 'Page Setup (Layout Tab):\n- Margins: पेज के किनारों पर खाली स्थान (Normal 1", Narrow 0.5") जो बाइंडिंग व पठनीयता के लिए आवश्यक है।\n- Orientation: Portrait (पत्र व रिपोर्ट) और Landscape (चौड़े टेबल व सर्टिफिकेट)।\n- Size: भारत में A4 (210 × 297 mm) सर्वाधिक प्रचलित है।\n- Page Break (Ctrl + Enter): नया अध्याय नए पेज से शुरू करने के लिए Enter बार-बार दबाने से बेहतर तरीका।\nपहचान व पेशेवर स्पर्श (Insert / Design Tab):\n- Header: हर पेज के ऊपर शीर्षक या अध्याय नाम।\n- Footer: नीचे पेज नंबर व लेखक नाम (कवर पेज छोड़ने हेतु Different First Page)।\n- Watermark: गोपनीयता या ब्रांडिंग के लिए पीछे हल्का टेक्स्ट/लोगो (जैसे CONFIDENTIAL)।',
        en: 'Page Setup (Layout Tab):\n- Margins: Blank edge space (Normal 1", Narrow 0.5") essential for binding and readability.\n- Orientation: Portrait (letters/reports) vs Landscape (wide tables/certificates).\n- Size: A4 (210 × 297 mm) is the standard in India.\n- Page Break (Ctrl + Enter): Starts sections cleanly on a new page without pressing Enter repeatedly.\nDocument Identity (Insert / Design Tab):\n- Header: Repeats title or chapter name along the top margin.\n- Footer: Repeats page numbers or author info at the bottom (use Different First Page for cover sheets).\n- Watermark: Adds faint branding or status text (e.g., CONFIDENTIAL) behind content.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. MS Word में प्रिंटिंग की पूरी प्रक्रिया समझाइए तथा Mail Merge की उपयोगिता बताइए।',
        en: '5. Explain the complete printing process in MS Word and describe the utility of Mail Merge.',
      ),
      outlineAnswer: BilingualText(
        hi: 'भाग A — प्रिंटिंग प्रक्रिया (Ctrl + P):\n1. File → Print या Ctrl + P दबाएँ।\n2. दाईं ओर Print Preview देखकर सुनिश्चित करें कि कोई पैराग्राफ या टेबल अगले खाली पेज पर न खिसका हो।\n3. Printer ड्रॉप-डाउन से सही प्रिंटर चुनें और Copies संख्या भरें।\n4. Settings में Print All Pages, Current Page, या Custom Range (जैसे 1-4, 7) चुनें।\n5. कागज़ बचाने के लिए Print on Both Sides (Duplex) और Orientation/Paper Size जाँचें।\n6. अंत में Print बटन पर क्लिक करें।\n\nभाग B — Mail Merge की उपयोगिता:\nMailings टैब की Mail Merge सुविधा Main Document (पत्र टेम्पलेट) और Data Source (नाम-पते की सूची) को जोड़ती है। इससे सैकड़ों छात्रों के प्रवेश-पत्र, सर्टिफिकेट या निमंत्रण पत्र बिना बार-बार टाइप किए सेकंडों में व्यक्तिगत रूप से तैयार और प्रिंट किए जा सकते हैं।',
        en: 'Part A — Printing Process (Ctrl + P):\n1. Open File → Print or press Ctrl + P.\n2. Check the live Print Preview pane on the right for cut edges or stray blank pages.\n3. Select the proper Printer and set the number of Copies.\n4. Under Settings, pick Print All Pages, Current Page, or Custom Range (e.g., 1-4, 7).\n5. Verify Duplex (both sides), Orientation, and Paper Size to conserve paper.\n6. Click Print to send the job.\n\nPart B — Utility of Mail Merge:\nAvailable under Mailings tab, Mail Merge links a Main Document template with a Data Source table (names, addresses, roll numbers) to generate and print hundreds of personalized letters, admit cards, or certificates automatically in seconds.',
      ),
    ),
  ],
);
