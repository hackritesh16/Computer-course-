import '../../../models/course_models.dart';

const Chapter basicCh06 = Chapter(
  id: 'basic_6',
  courseId: 'basic',
  number: 6,
  title: BilingualText(
    hi: 'MS Paint',
    en: 'MS Paint',
  ),
  summary: BilingualText(
    hi: 'MS Paint इंटरफेस, टूल्स, ब्रश, शेप्स, कलर पैलेट (Color 1/2), सिलेक्शन, रीसाइज/रोटेट/क्रॉप, इमेज फॉर्मेट (PNG/JPG/BMP) और प्रिंटिंग।',
    en: 'MS Paint interface, tools, brushes, shapes, color palette (Color 1/2), selection, resize/rotate/crop, image formats (PNG/JPG/BMP), and printing.',
  ),
  introduction: BilingualText(
    hi: 'MS Paint (Microsoft Paint) Windows के साथ आने वाला सबसे सरल और मजेदार ड्राइंग व इमेज एडिटिंग सॉफ्टवेयर है। नए छात्रों के लिए माउस पर नियंत्रण मजबूत करने, आकृतियां बनाने, रंग भरने और डिजिटल छवियों को क्रॉप या रीसाइज करने का यह सबसे अच्छा अभ्यास मंच है। इस अध्याय में हम MS Paint के संपूर्ण इंटरफेस, टूल्स, ब्रश, कलर पैलेट, व्यू सेटिंग्स और सही इमेज फॉर्मेट चुनकर सेव करने की पूरी प्रक्रिया सीखेंगे।',
    en: 'MS Paint (Microsoft Paint) is a classic, beginner-friendly drawing and image editing app built right into Windows. It is an ideal starting playground to build steady mouse control, draw geometric shapes, blend colors, add labels, and crop or resize images. In this chapter, we explore the MS Paint interface, drawing tools, brushes, Color 1/2 palette, view aids, and saving artwork in the right file formats.',
    simpleHi: 'चलिए अब कुछ मजेदार और क्रिएटिव करते हैं! MS Paint Windows के साथ पहले से आने वाला सबसे आसान ड्राइंग ऐप है। इससे आपका माउस पर हाथ बिल्कुल सेट हो जाएगा और साथ में फोटो क्रॉप करना, साइज छोटा-बड़ा करना और पोस्टर बनाना भी आ जाएगा। आइए एक-एक टूल आराम से खेलते-खेलते सीखते हैं!',
    simpleEn: 'Time for something fun and creative! MS Paint is the super friendly drawing app already built into Windows. Playing with it builds steady mouse control — and teaches practical everyday skills like cropping, resizing images, and adding quick labels. Let\'s explore every tool step by step!',
  ),
  durationMinutes: 65,
  notes: [
    NoteSection(
      id: 'basic_6_n1',
      tag: BilingualText(hi: 'परिचय', en: 'Introduction'),
      heading: BilingualText(
        hi: '1. MS Paint क्या है? (Raster Graphics परिचय)',
        en: '1. What is MS Paint? (Raster Graphics Basics)',
      ),
      content: BilingualText(
        hi: 'MS Paint एक रास्टर (Bitmap/Pixel-based) ग्राफिक्स एडिटर है जो Windows ऑपरेटिंग सिस्टम में मुफ्त उपलब्ध होता है। इसमें बनाई गई ड्राइंग छोटे-छोटे रंगीन बिंदुओं (Pixels) से मिलकर बनी होती है। इसे खोलने के लिए Start Menu में "Paint" टाइप करें या Run बॉक्स (Windows + R) में "mspaint" लिखकर Enter दबाएं।',
        en: 'MS Paint is a raster (pixel-based) graphics editor included free with Windows. Every drawing in Paint is composed of a grid of colored dots called pixels. To launch it quickly, type "Paint" in the Start Menu or press Windows + R, type "mspaint", and hit Enter.',
        simpleHi: 'MS Paint एक आसान ड्राइंग प्रोग्राम है जिसमें हर तस्वीर नन्हे-नन्हे रंगीन बिंदुओं (Pixels) से बनती है। इसे खोलने के लिए बस Start बटन दबाकर "Paint" लिखें — या Win + R दबाकर "mspaint" टाइप करें और Enter मार दें। तुरंत खुल जाएगा!',
        simpleEn: 'MS Paint is a simple pixel-based drawing app — every picture is made of tiny colored dots. To open it fast, press Start and type "Paint", or hit Win + R, type "mspaint", and press Enter!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Run कमांड: mspaint (Windows + R -> mspaint -> Enter)।',
          en: 'Run command: mspaint (Windows + R -> mspaint -> Enter).',
        ),
        BilingualText(
          hi: 'यह माउस अभ्यास, साधारण डायग्राम, बैनर व स्क्रीनशॉट क्रॉप करने में बहुत उपयोगी है।',
          en: 'Great for mouse practice, simple diagrams, labels, and quick screenshot cropping.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_6_n2',
      tag: BilingualText(hi: 'इंटरफेस', en: 'Window Layout'),
      heading: BilingualText(
        hi: '2. MS Paint विंडो के मुख्य भाग',
        en: '2. Key Parts of the MS Paint Window',
      ),
      content: BilingualText(
        hi: 'MS Paint की विंडो अत्यंत साफ-सुथरी होती है। सबसे ऊपर Title Bar और Quick Access Toolbar (Save, Undo, Redo) होता है। उसके नीचे Ribbon (Home व View टैब) में सभी टूल्स समूहों में रखे हैं। मध्य का बड़ा सफेद क्षेत्र ड्राइंग कैनवास (Canvas) कहलाता है और सबसे नीचे Status Bar पर कर्सर स्थिति, कैनवास आकार (Pixels में) तथा Zoom स्लाइडर दिखाई देता है।',
        en: 'The MS Paint workspace is simple and welcoming. Across the top sit the Title Bar and Quick Access Toolbar (Save, Undo, Redo). Below them lies the Ribbon (Home/File/View) organizing all tools into clear groups. The large white center area is the Canvas, and the bottom Status Bar displays cursor coordinates, canvas pixel dimensions, and the Zoom slider.',
        simpleHi: 'स्क्रीन को 3 हिस्सों में देखिए: ऊपर Ribbon पट्टी है जहाँ सारे ब्रश, आकृतियां और रंग सजे रहते हैं। बीच का बड़ा सफेद पन्ना आपकी ड्राइंग शीट है (इसे Canvas कहते हैं)। और सबसे नीचे Zoom वाला स्लाइडर व साइज देखने की पट्टी (Status Bar) है। बिल्कुल साफ-सुथरा है ना?',
        simpleEn: 'Picture Paint in three neat zones: the top Ribbon holds all your brushes, shapes, and colors; the big white middle area is your drawing paper (the Canvas); and the bottom bar shows image size and the Zoom slider. Simple and welcoming!',
      ),
    ),
    NoteSection(
      id: 'basic_6_n3',
      tag: BilingualText(hi: 'सिलेक्शन', en: 'Selection Tools'),
      heading: BilingualText(
        hi: '3. सिलेक्शन टूल्स (Rectangular, Free-form, Transparent)',
        en: '3. Selection Tools (Rectangular, Free-form, Transparent)',
      ),
      content: BilingualText(
        hi: 'कैनवास के किसी हिस्से को हिलाने, कॉपी करने, काटने या हटाने से पहले उसे चुनना जरूरी होता है। Rectangular Selection आयताकार क्षेत्र चुनता है, जबकि Free-form Selection टेढ़ी-मेढ़ी किसी भी आकृति को घेरकर चुनता है। Transparent Selection चालू करने पर चुने हुए चित्र की बैकग्राउंड (Color 2 रंग) पारदर्शी हो जाती है।',
        en: 'Before moving, copying, cropping, or deleting part of your artwork, you must select it. Rectangular Selection grabs box-shaped areas, while Free-form Selection traces irregular outlines. Enabling Transparent Selection makes the background color (Color 2) see-through when dragging one drawing over another.',
        simpleHi: 'किसी भी बनी हुई चीज को खिसकाने, कॉपी करने या काटने से पहले उसे Select करना पड़ता है। सीधी चौकोर जगह के लिए Rectangular Select, और टेढ़ी-मेढ़ी ड्राइंग घेरने के लिए Free-form Select लें। और हाँ, एक मजेदार ट्रिक — Transparent Selection ऑन कर दो तो उठाई गई ड्राइंग के पीछे का सफेद रंग गायब (आर-पार) हो जाता है!',
        simpleEn: 'Want to move, copy, or delete part of a drawing? Select it first! Use Rectangular Selection for neat boxes and Free-form Selection to trace irregular shapes. Handy trick: tick Transparent Selection so the white background behind your cutout turns invisible when dragging it over other art!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Select All (Ctrl + A): पूरे कैनवास को एक साथ चुनने के लिए।',
          en: 'Select All (Ctrl + A): Selects the entire canvas at once.',
        ),
        BilingualText(
          hi: 'Invert Selection: चुने हिस्से को छोड़कर बाकी सब चुन लेता है।',
          en: 'Invert Selection: Selects everything outside the current selection.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_6_n4',
      tag: BilingualText(hi: 'मुख्य टूल्स', en: 'Core Tools'),
      heading: BilingualText(
        hi: '4. Tools समूह: Pencil, Eraser, Fill with Color और Color Picker',
        en: '4. Tools Group: Pencil, Eraser, Fill with Color, and Color Picker',
      ),
      content: BilingualText(
        hi: 'Tools समूह में ड्राइंग के छह बुनियादी औजार होते हैं। Pencil फ्रीहैंड पतली रेखाएं खींचती है। Fill with Color (बाल्टी आइकन) किसी बंद आकृति को तुरंत रंग से भरता है — यदि सीमा खुली हो तो रंग पूरे कैनवास में फैल जाएगा। Eraser रंग मिटाकर Color 2 भरता है। Color Picker (Eyedropper) चित्र के किसी भी हिस्से से वही सटीक रंग उठाता है।',
        en: 'The Tools group provides six essential tools. Pencil draws thin freehand strokes. Fill with Color (paint bucket) fills any closed outline instantly — beware that a tiny gap lets color leak across the canvas. Eraser replaces pixels with Color 2. Color Picker (eyedropper) samples an exact existing color right off the canvas.',
        simpleHi: 'ये आपके रोज़ के औजार हैं: Pencil से पतली लाइन खींचो, Eraser से मिटाओ, और Fill with Color (रंग वाली बाल्टी) से एक क्लिक में पूरे डिब्बे में रंग भर दो! बस ध्यान रहे — अगर डिब्बे में जरा-सा भी छेद खुला रह गया तो रंग बाहर पूरे पन्ने में बह जाएगा (तुरंत Ctrl + Z दबाना!)। और Color Picker ड्रॉपर की तरह तस्वीर से वही सेम रंग उठा लेता है।',
        simpleEn: 'These are your everyday essentials: Pencil draws freehand lines, Eraser rubs out mistakes, and the paint bucket (Fill with Color) colors a closed shape in one click! Careful though — even a tiny gap lets paint leak across the whole page (just hit Ctrl + Z!). Color Picker grabs an exact shade right from your picture.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Ctrl + (+) और Ctrl + (-) दबाकर Eraser व ब्रश का आकार बड़ा या छोटा किया जा सकता है।',
          en: 'Press Ctrl + (+) or Ctrl + (-) to enlarge or shrink the eraser and brush size.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_6_n5',
      tag: BilingualText(hi: 'टेक्स्ट व ज़ूम', en: 'Text & Magnifier'),
      heading: BilingualText(
        hi: '5. Text Tool (A) और Magnifier का उपयोग',
        en: '5. Using the Text Tool (A) and Magnifier',
      ),
      content: BilingualText(
        hi: 'अपनी ड्राइंग में शीर्षक, लेबल या ग्रीटिंग संदेश जोड़ने के लिए Text Tool ("A" आइकन) का उपयोग होता है। क्लिक करके लिखने पर ऊपर अस्थायी Text टैब खुलता है जहां से फॉन्ट, आकार, Bold, Italic, Underline व पारदर्शी/अपारदर्शी बैकग्राउंड चुन सकते हैं। Magnifier टूल छोटे पिक्सेल को ज़ूम करके बारीकी से सुधारने में मदद करता है (बायां क्लिक = ज़ूम इन, दायां क्लिक = ज़ूम आउट)।',
        en: 'Add headings, labels, or greeting card messages using the Text Tool ("A" icon). Clicking the canvas reveals font controls for typeface, size, Bold, Italic, Underline, and transparent/opaque backgrounds. Magnifier zooms in tightly for pixel-level edits (left-click zooms in, right-click zooms out).',
        simpleHi: 'पोस्टर या कार्ड पर नाम लिखना हो तो "A" वाला Text Tool दबाकर पन्ने पर क्लिक कीजिए और लिखिए। ऊपर से फॉन्ट, साइज और रंग अभी ही सेट कर लीजिए — क्योंकि बाहर क्लिक करते ही लिखा हुआ चित्र में पक्का चिपक जाता है! और किसी छोटे कोने को पास से देखना हो तो Magnifier (लेंस) से ज़ूम कर लें।',
        simpleEn: 'Want to write a title or birthday note? Pick the "A" Text Tool, click the canvas, and type! Adjust your font, size, and color right away before clicking outside, because Paint locks text permanently into the picture once you leave the box. Use Magnifier to zoom in for tiny details.',
      ),
      example: BilingualText(
        hi: 'बाहर क्लिक करने से पहले ही टेक्स्ट को एडिट या हिलाएं, क्योंकि MS Paint में क्लिक छोड़ने पर टेक्स्ट चित्र का स्थायी पिक्सेल बन जाता है।',
        en: 'Always finalize font size and position before clicking away, since MS Paint merges text permanently into raster pixels once deselected.',
      ),
    ),
    NoteSection(
      id: 'basic_6_n6',
      tag: BilingualText(hi: 'ब्रश', en: 'Brushes'),
      heading: BilingualText(
        hi: '6. Brushes के प्रकार और कलात्मक प्रभाव',
        en: '6. Brush Types and Artistic Effects',
      ),
      content: BilingualText(
        hi: 'MS Paint में साधारण ब्रश के अलावा कई रचनात्मक ब्रश उपलब्ध हैं। Calligraphy ब्रश सुंदर तिरछी लिखावट के लिए, Airbrush स्प्रे पेंट प्रभाव के लिए, Oil Brush गाढ़े पेंट टेक्सचर के लिए, Crayon व Marker बच्चों की कला व हाइलाइट के लिए, और Watercolor ब्रश हल्के पारदर्शी रंग के लिए काम आते हैं।',
        en: 'Beyond the standard brush, MS Paint offers expressive textures. Calligraphy brushes create slanted pen strokes, Airbrush mimics spray paint, Oil Brush produces thick painterly lines, Crayon and Marker give hand-crafted textures, and Watercolor adds soft translucent washes.',
        simpleHi: 'Brushes वाले बॉक्स में अलग-अलग कलाकारी के ब्रश हैं — जैसे स्प्रे पेंट के लिए Airbrush, सुंदर तिरछी लिखावट के लिए Calligraphy, मोम के रंग जैसा Crayon, और हल्के पानी के रंग जैसा Watercolor। सबको एक बार पन्ने पर चलाकर देखिए, बड़ा मजा आएगा!',
        simpleEn: 'The Brushes dropdown gives fun real-life textures: Airbrush sprays paint like a can, Calligraphy makes fancy slanted strokes, Crayon looks waxy, Marker highlights boldly, and Watercolor lays down soft washes. Try doodling with each one to see the difference!',
      ),
    ),
    NoteSection(
      id: 'basic_6_n7',
      tag: BilingualText(hi: 'आकृतियां', en: 'Shapes'),
      heading: BilingualText(
        hi: '7. Shapes, Outline और Fill विकल्प',
        en: '7. Shapes, Outline Styles, and Fill Options',
      ),
      content: BilingualText(
        hi: 'Shapes गैलरी से आप सीधी रेखा, वक्र (Curve), वृत्त (Oval), आयत, गोल आयत, त्रिभुज, तारा, दिल और फ्लोचार्ट चिह्न तुरंत खींच सकते हैं। बिल्कुल सीधा वर्ग या गोल वृत्त बनाने के लिए खींचते समय Shift कुंजी दबाए रखें। Outline और Fill मेन्यू से आप सीमा की शैली (Solid, Crayon, Marker) व भीतर का भराव चुन सकते हैं।',
        en: 'The Shapes gallery gives ready-made lines, curves, ovals, rectangles, rounded boxes, triangles, stars, hearts, and callouts. Hold down the Shift key while dragging to draw a perfect square, circle, or straight horizontal/vertical/45-degree line. Use Outline and Fill controls to customize borders and interior textures.',
        simpleHi: 'हाथ से गोल गोला या सीधी लाइन बनाना मुश्किल लगता है? Shapes में से गोला, बॉक्स, तारा या तीर चुनकर बस खींच दीजिए! और एक गजब की ट्रिक: खींचते वक्त Shift दबाए रखेंगे तो बिल्कुल परफेक्ट गोल (Circle), चौकोर (Square) या एकदम सीधी लाइन बनेगी।',
        simpleEn: 'Struggling to draw a straight line or neat circle freehand? Grab ready-made shapes instead! Pro trick: hold down the Shift key while dragging to snap a perfect square, exact circle, or ruler-straight line every single time.',
      ),
    ),
    NoteSection(
      id: 'basic_6_n8',
      tag: BilingualText(hi: 'रंग पैलेट', en: 'Colors'),
      heading: BilingualText(
        hi: '8. Color 1 (Foreground), Color 2 (Background) और Edit Colors',
        en: '8. Color 1 (Foreground), Color 2 (Background), and Edit Colors',
      ),
      content: BilingualText(
        hi: 'MS Paint में दो सक्रिय रंग हमेशा काम करते हैं। Color 1 मुख्य (Foreground) रंग है जो बायां माउस बटन दबाकर पेंसिल, ब्रश, टेक्स्ट और आकृति सीमा के लिए चलता है। Color 2 पृष्ठभूमि (Background) रंग है जो दायां माउस बटन दबाने, Eraser और शेप फिल के लिए प्रयोग होता है। "Edit Colors" से आप लाखों कस्टम रंग बना सकते हैं।',
        en: 'Paint tracks two active colors simultaneously. Color 1 is the foreground color used with left-clicks for pencils, brushes, text, and shape outlines. Color 2 is the background color used with right-clicks, the Eraser, and shape fills. Click "Edit Colors" to mix custom RGB shades.',
        simpleHi: 'Paint में हमेशा दो रंग तैयार रहते हैं: Color 1 (मेन रंग) माउस के बाएं बटन से चलता है — पेंसिल, ब्रश और बॉर्डर के लिए। Color 2 (बैकग्राउंड रंग) दाएं बटन, Eraser और शेप के अंदर भरने के काम आता है। कोई खास शेड चाहिए तो "Edit Colors" दबाकर खुद मिक्स कर बना लें!',
        simpleEn: 'Paint keeps two colors ready at once: Color 1 is your main pen color (used with left-click), while Color 2 is your background/eraser color (used with right-click and shape fills). Click "Edit Colors" anytime to mix your own custom shade!',
      ),
    ),
    NoteSection(
      id: 'basic_6_n9',
      tag: BilingualText(hi: 'इमेज संपादन', en: 'Image Group'),
      heading: BilingualText(
        hi: '9. इमेज ऑपरेशन: Crop, Resize, Skew और Rotate/Flip',
        en: '9. Image Operations: Crop, Resize, Skew, and Rotate/Flip',
      ),
      content: BilingualText(
        hi: 'Image समूह से आप पूरी तस्वीर या चुने हुए भाग को नया रूप दे सकते हैं। Crop केवल चुने हिस्से को रखकर बाकी काट देता है। Resize (Ctrl + W) तस्वीर का आकार प्रतिशत या पिक्सेल में बदलता है (अनुपात सुरक्षित रखने हेतु "Maintain aspect ratio" चालू रखें)। Skew तस्वीर को कोण पर तिरछा करता है और Rotate/Flip उसे 90°/180° घुमाता या पलटता है।',
        en: 'The Image group transforms entire drawings or selected areas. Crop trims away everything outside your selection. Resize (Ctrl + W) scales dimensions by percentage or pixels — keep "Maintain aspect ratio" checked to prevent stretching. Skew tilts imagery at an angle, while Rotate/Flip turns it 90°/180° or mirrors it horizontally/vertically.',
        simpleHi: 'ऑनलाइन फॉर्म के लिए फोटो का साइज कम करना हो तो Paint बड़ा काम आता है! Select करके Crop दबाने से फालतू किनारे कट जाते हैं। Ctrl + W (Resize) दबाकर आप फोटो को छोटा-बड़ा कर सकते हैं (बस "Maintain aspect ratio" टिक रहने दें ताकि चेहरा पिचक न जाए)। Rotate से उल्टी फोटो सीधी हो जाती है!',
        simpleEn: 'Need to trim or shrink a photo for an online form? Paint makes it effortless! Select the part you want and click Crop to chop extra edges. Press Ctrl + W to Resize (keep "Maintain aspect ratio" checked so faces don\'t look stretched!). Rotate fixes sideways photos in one click.',
      ),
    ),
    NoteSection(
      id: 'basic_6_n10',
      tag: BilingualText(hi: 'क्लिपबोर्ड', en: 'Undo & Clipboard'),
      heading: BilingualText(
        hi: '10. Copy, Cut, Paste और Undo/Redo का सही उपयोग',
        en: '10. Using Copy, Cut, Paste, Undo, and Redo',
      ),
      content: BilingualText(
        hi: 'गलती होने पर घबराने के बजाय Ctrl + Z (Undo) दबाकर पिछला कदम वापस लाएं और हटाई गई क्रिया दोबारा करने के लिए Ctrl + Y (Redo) दबाएं। किसी बनी हुई आकृति (जैसे पेड़ या तारे) को बार-बार बनाने के बजाय उसे चुनकर Ctrl + C (Copy) और Ctrl + V (Paste) से कई प्रतियां तुरंत बना सकते हैं।',
        en: 'When a stroke goes wrong, simply press Ctrl + Z (Undo) to reverse it, or Ctrl + Y (Redo) to bring it back. Instead of redrawing repeating elements like stars, trees, or wheels, select them once and duplicate instantly using Ctrl + C (Copy) and Ctrl + V (Paste).',
        simpleHi: 'गलत लकीर खिंच गई? Eraser लेकर घिसने की जरूरत नहीं — बस Ctrl + Z (Undo) दबाइए, जादू की तरह पिछला काम वापस हो जाएगा! वापस वही चाहिए तो Ctrl + Y (Redo)। और एक ही फूल या तारा बार-बार क्यों बनाएं? Select करके Ctrl + C और Ctrl + V से ढेरों कॉपी फटाफट बना लीजिए!',
        simpleEn: 'Messed up a stroke? Don\'t erase forever — just tap Ctrl + Z (Undo) and it vanishes like magic! Changed your mind? Ctrl + Y (Redo) brings it right back. And instead of drawing ten matching stars by hand, draw one, select it, and duplicate fast with Ctrl + C and Ctrl + V!',
      ),
    ),
    NoteSection(
      id: 'basic_6_n11',
      tag: BilingualText(hi: 'व्यू टैब', en: 'View Aids'),
      heading: BilingualText(
        hi: '11. View टैब: Rulers, Gridlines और Full Screen',
        en: '11. View Tab: Rulers, Gridlines, and Full Screen',
      ),
      content: BilingualText(
        hi: 'सटीक पोस्टर या फ्लोचार्ट बनाने के लिए View टैब के सहायक टूल बहुत काम आते हैं। Rulers (Ctrl + R) ऊपर व बाईं ओर पैमाना दिखाता है। Gridlines (Ctrl + G) कैनवास पर ग्राफ पेपर जैसा जाल दिखाती हैं जिससे आकृतियां बिल्कुल सीध में रखी जा सकती हैं। Full Screen (F11) आपकी पूरी ड्राइंग को बिना टूलबार के साफ दिखाता है।',
        en: 'For neat diagrams and aligned posters, toggle helpers in the View tab. Rulers (Ctrl + R) display pixel scales along the top and left edges. Gridlines (Ctrl + G) overlay a faint alignment grid (not printed with the image). Full Screen (F11) previews your artwork cleanly across the monitor.',
        simpleHi: 'चीजें बिल्कुल सीधी रखनी हैं? View टैब में जाइए: Rulers (Ctrl + R) से किनारे पर स्केल दिखेगा, Gridlines (Ctrl + G) से ग्राफ पेपर जैसी हल्की लाइनें आ जाएंगी (ये प्रिंट में नहीं आतीं!), और अपनी पूरी ड्राइंग बड़ी करके देखने के लिए F11 (Full Screen) दबा दीजिए।',
        simpleEn: 'Need everything lined up neatly? Check the View tab: Rulers (Ctrl + R) show edge scales, Gridlines (Ctrl + G) add faint graph-paper lines (they won\'t print!), and F11 previews your masterpiece in Full Screen.',
      ),
    ),
    NoteSection(
      id: 'basic_6_n12',
      tag: BilingualText(hi: 'सेव व प्रिंट', en: 'Formats & Printing'),
      heading: BilingualText(
        hi: '12. इमेज फॉर्मेट (PNG, JPEG, BMP, GIF) और प्रिंटिंग',
        en: '12. Image File Formats (PNG, JPEG, BMP, GIF) and Printing',
      ),
      content: BilingualText(
        hi: 'ड्राइंग पूरी होने पर Ctrl + S से सेव करते समय सही फाइल फॉर्मेट चुनना महत्वपूर्ण है। PNG साफ रेखाचित्र, स्क्रीनशॉट व टेक्स्ट के लिए सर्वश्रेष्ठ (बिना गुणवत्ता नुकसान) है। JPEG फोटो व छोटे फाइल आकार के लिए अच्छा है। BMP बिना संपीड़न की बहुत बड़ी फाइल बनाता है। GIF छोटे एनीमेशन व कम रंगों के आइकन हेतु प्रयोग होता है। Print से पहले हमेशा Page Setup और Print Preview जांचें।',
        en: 'When saving (Ctrl + S), picking the right image format keeps quality high and size reasonable. PNG is best for sharp drawings, screenshots, and text (lossless). JPEG suits photographs with smaller file sizes. BMP stores uncompressed, large files. GIF supports simple animations and limited-color graphics. Always check Page Setup and Print Preview before printing (Ctrl + P).',
        simpleHi: 'आखिर में Ctrl + S दबाकर सेव करते समय ये छोटा-सा नियम याद रखें: ड्राइंग और स्क्रीनशॉट बिल्कुल साफ रखने हों तो PNG चुनिए; फोटो के लिए कम साइज चाहिए तो JPEG चुनिए। BMP बहुत भारी फाइल बनाती है, इसलिए उसकी जगह PNG/JPEG बेहतर हैं। और प्रिंट (Ctrl + P) दबाने से पहले एक बार Print Preview जरूर देख लीजिए ताकि पन्ना बर्बाद न हो!',
        simpleEn: 'When saving your work (Ctrl + S), use this quick rule: pick PNG for sharp drawings, text, and screenshots; pick JPEG for photos when you want a smaller file size. Skip BMP since it creates huge files. And always glance at Print Preview before hitting Print (Ctrl + P) so you don\'t waste paper!',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'कैनवास (Canvas)', en: 'Canvas'),
      definition: BilingualText(
        hi: 'MS Paint का मुख्य सफेद कार्य क्षेत्र जहां आकृतियां बनाई और रंग भरी जाती हैं।',
        en: 'The main white drawing workspace inside MS Paint where artwork is created.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रास्टर ग्राफिक्स (Raster Graphics)', en: 'Raster Graphics'),
      definition: BilingualText(
        hi: 'ऐसे चित्र जो छोटे-छोटे रंगीन बिंदुओं (Pixels) के जाल से बनते हैं (जैसे MS Paint चित्र)।',
        en: 'Images built from a grid of colored dots called pixels (used by MS Paint).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Color Picker', en: 'Color Picker'),
      definition: BilingualText(
        hi: 'ड्राइंग के किसी भी भाग से वही सटीक रंग तुरंत चुनने वाला आईड्रॉपर टूल।',
        en: 'Eyedropper tool that samples an exact existing color directly from the canvas.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Crop (क्रॉप)', en: 'Crop'),
      definition: BilingualText(
        hi: 'केवल चुने हुए भाग को रखकर तस्वीर के बाहरी अनावश्यक हिस्सों को काट देना।',
        en: 'Trimming away everything outside a selected region of an image.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Resize & Skew', en: 'Resize & Skew'),
      definition: BilingualText(
        hi: 'तस्वीर का आकार बदलना (Resize) और उसे किसी कोण पर तिरछा करना (Skew)।',
        en: 'Scaling an image larger/smaller (Resize) or slanting it by degrees (Skew).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Gridlines', en: 'Gridlines'),
      definition: BilingualText(
        hi: 'आकृतियों को सीध में रखने हेतु कैनवास पर दिखने वाला अस्थायी ग्राफ जाल (Ctrl + G)।',
        en: 'Temporary alignment grid shown over the canvas (Ctrl + G), never printed.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'PNG', en: 'PNG'),
      definition: BilingualText(
        hi: 'Portable Network Graphics — साफ रेखाचित्र व स्क्रीनशॉट के लिए श्रेष्ठ लॉसलेस फॉर्मेट।',
        en: 'Portable Network Graphics — lossless format ideal for crisp lines, text, and screenshots.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'JPEG', en: 'JPEG'),
      definition: BilingualText(
        hi: 'Joint Photographic Experts Group — फोटो व छोटे फाइल आकार हेतु लोकप्रिय प्रारूप।',
        en: 'Joint Photographic Experts Group — compressed format best suited for photographs.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'MS Paint के प्रमुख इमेज फाइल फॉर्मेट',
        en: 'Common Image File Formats in MS Paint',
      ),
      headers: [
        BilingualText(hi: 'फॉर्मेट', en: 'Format'),
        BilingualText(hi: 'फाइल आकार', en: 'File Size'),
        BilingualText(hi: 'सर्वोत्तम उपयोग', en: 'Best Use'),
      ],
      rows: [
        [
          BilingualText(hi: 'PNG', en: 'PNG'),
          BilingualText(hi: 'मध्यम', en: 'Medium'),
          BilingualText(hi: 'ड्राइंग, टेक्स्ट, स्क्रीनशॉट (उच्च स्पष्टता)', en: 'Drawings, text, screenshots (lossless)'),
        ],
        [
          BilingualText(hi: 'JPEG / JPG', en: 'JPEG / JPG'),
          BilingualText(hi: 'छोटा', en: 'Small'),
          BilingualText(hi: 'रंगीन फोटोग्राफ व वेब अपलोड', en: 'Photographs & compact sharing'),
        ],
        [
          BilingualText(hi: 'BMP', en: 'BMP'),
          BilingualText(hi: 'बहुत बड़ा', en: 'Very Large'),
          BilingualText(hi: 'बिना संपीड़न मूल Windows बिटमैप', en: 'Uncompressed raw bitmap'),
        ],
        [
          BilingualText(hi: 'GIF', en: 'GIF'),
          BilingualText(hi: 'छोटा', en: 'Small'),
          BilingualText(hi: 'साधारण आइकन व सीमित रंग (256)', en: 'Simple icons & limited 256 colors'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Color 1 बनाम Color 2',
        en: 'Color 1 vs Color 2 in MS Paint',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Color 1 (Foreground)', en: 'Color 1 (Foreground)'),
        BilingualText(hi: 'Color 2 (Background)', en: 'Color 2 (Background)'),
      ],
      rows: [
        [
          BilingualText(hi: 'माउस बटन', en: 'Mouse Button'),
          BilingualText(hi: 'बायां क्लिक (Left Click)', en: 'Left-click'),
          BilingualText(hi: 'दायां क्लिक (Right Click)', en: 'Right-click'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Main Use'),
          BilingualText(hi: 'पेंसिल, ब्रश, टेक्स्ट व सीमा', en: 'Pencil, brush, text, outlines'),
          BilingualText(hi: 'Eraser व आकृति बैकग्राउंड फिल', en: 'Eraser & shape fill / canvas'),
        ],
        [
          BilingualText(hi: 'डिफ़ॉल्ट रंग', en: 'Default Color'),
          BilingualText(hi: 'काला (Black)', en: 'Black'),
          BilingualText(hi: 'सफेद (White)', en: 'White'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'MS Paint विंडो लेआउट (Window Structure)',
        en: 'MS Paint Window Layout',
      ),
      ascii: r'''
+-------------------------------------------------------------------+
| [Save][Undo][Redo]           Untitled - Paint           [_][#][X] |
+-------------------------------------------------------------------+
| File | Home | View                                                |
| [Clipboard] [Image] [Tools] [Brushes] [Shapes] [Size] [Colors 1/2]|
+-------------------------------------------------------------------+
|                                                                   |
|                       DRAWING CANVAS                              |
|                (White pixel-based workspace)                      |
|                                                                   |
+-------------------------------------------------------------------+
| Pos: 240, 120px      Size: 1280 x 720px       [ - ===+=== + 100%] |
+-------------------------------------------------------------------+
''',
      caption: BilingualText(
        hi: 'चित्र 6.1: MS Paint के मुख्य भाग — Quick Access, Ribbon, Drawing Canvas और Status Bar।',
        en: 'Fig 6.1: Key parts of the MS Paint window including Ribbon groups, Canvas, and Status Bar.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'साधारण इमेज संपादन कार्यप्रवाह',
        en: 'Simple Image Editing Workflow in Paint',
      ),
      ascii: r'''
 [ Start: mspaint ] -> [ Set Canvas / Grid ] -> [ Draw Shapes / Brush ]
                                                          |
                                                          v
 [ Save as PNG/JPG ] <- [ Crop / Resize ] <- [ Color Fill + Text ]
''',
      caption: BilingualText(
        hi: 'चित्र 6.2: ड्राइंग शुरू करने से लेकर सही फॉर्मेट में सेव करने तक का क्रमिक चरण।',
        en: 'Fig 6.2: Step-by-step workflow from opening Paint to exporting the final image.',
      ),
    ),
  ],
  shortcuts: [
    'Windows + R -> mspaint: Launch MS Paint quickly.',
    'Ctrl + N: New blank canvas | Ctrl + O: Open an existing image.',
    'Ctrl + S: Save image | Ctrl + P: Print drawing.',
    'Ctrl + Z: Undo last action | Ctrl + Y: Redo action.',
    'Ctrl + W: Open Resize and Skew dialog.',
    'Ctrl + R: Show/Hide Rulers | Ctrl + G: Show/Hide Gridlines.',
    'Hold Shift while dragging: Draw a perfect circle, square, or straight line.',
    'Ctrl + (+) / Ctrl + (-): Increase or decrease eraser/brush size.',
    'F11: View drawing in Full Screen.',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'MS Paint Windows का सरल रास्टर (पिक्सेल-आधारित) ड्राइंग और एडिटिंग टूल है।',
      en: 'MS Paint is a beginner-friendly raster (pixel-based) drawing app built into Windows.',
    ),
    BilingualText(
      hi: 'Run कमांड "mspaint" से इसे तुरंत खोला जा सकता है।',
      en: 'Launch it swiftly anytime using the Run command "mspaint".',
    ),
    BilingualText(
      hi: 'Fill with Color के लिए आकृति की सीमा का पूरी तरह बंद होना आवश्यक है।',
      en: 'Fill with Color requires completely closed outlines so color does not leak.',
    ),
    BilingualText(
      hi: 'Color 1 बाएं क्लिक (Foreground) और Color 2 दाएं क्लिक व Eraser (Background) के लिए है।',
      en: 'Color 1 serves left-click foreground drawing; Color 2 serves right-click/eraser background.',
    ),
    BilingualText(
      hi: 'Shift दबाकर खींचने से बिल्कुल सही वृत्त, वर्ग और सीधी रेखा बनती है।',
      en: 'Holding Shift while dragging creates perfect circles, squares, and straight lines.',
    ),
    BilingualText(
      hi: 'Crop, Resize (Ctrl + W), Skew और Rotate/Flip छवि को जल्दी संशोधित करते हैं।',
      en: 'Crop, Resize (Ctrl + W), Skew, and Rotate/Flip edit artwork efficiently.',
    ),
    BilingualText(
      hi: 'साफ ड्राइंग व स्क्रीनशॉट हेतु PNG और फोटो हेतु JPEG सबसे उपयुक्त फॉर्मेट हैं।',
      en: 'PNG excels for sharp graphics/screenshots; JPEG fits compact photos.',
    ),
    BilingualText(
      hi: 'Ctrl + Z (Undo), Ctrl + G (Gridlines) और F11 (Full Screen) काम को सटीक व आसान बनाते हैं।',
      en: 'Ctrl + Z, Ctrl + G, and F11 keep drawing neat, reversible, and easy to inspect.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_6_p1',
      title: BilingualText(
        hi: 'MS Paint में एक सुंदर घर और दृश्य (Scenery) बनाना',
        en: 'Drawing a Simple House Scenery in MS Paint',
      ),
      objective: BilingualText(
        hi: 'Shapes, Fill with Color, Brushes और Text टूल का प्रयोग कर पूर्ण दृश्य बनाना व PNG में सेव करना।',
        en: 'Combine Shapes, Fill with Color, Brushes, and Text Tool to create and export a scenery as PNG.',
      ),
      toolName: 'MS Paint (mspaint)',
      duration: '25 min',
      steps: [
        BilingualText(
          hi: 'Windows + R दबाकर "mspaint" टाइप करें और खाली कैनवास खोलें।',
          en: 'Press Windows + R, type "mspaint", and open a clean canvas.',
        ),
        BilingualText(
          hi: 'Rectangle और Triangle शेप से घर की दीवारें, छत, दरवाजा व खिड़कियां बनाएं (सुनिश्चित करें कि रेखाएं खुली न हों)।',
          en: 'Use Rectangle and Triangle shapes for the house walls, roof, door, and windows with closed borders.',
        ),
        BilingualText(
          hi: 'Oval शेप (Shift दबाकर) से गोल सूरज बनाएं और Airbrush/Watercolor ब्रश से हल्के बादल बनाएं।',
          en: 'Hold Shift with Oval for a round sun, then add soft clouds using Airbrush or Watercolor.',
        ),
        BilingualText(
          hi: 'Fill with Color से प्रत्येक बंद हिस्से में मनपसंद रंग भरें।',
          en: 'Color each closed section cleanly with the Fill with Color bucket.',
        ),
        BilingualText(
          hi: 'Text टूल से नीचे दाईं ओर अपना नाम लिखें और फाइल को "my_scenery.png" नाम से सेव करें।',
          en: 'Sign your name using the Text Tool and save the artwork as "my_scenery.png".',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'एक साफ रंगीन दृश्य ड्राइंग जिसमें विभिन्न शेप, ब्रश, रंग और आपका नाम PNG फॉर्मेट में सहेजा गया हो।',
        en: 'A neat colored scenery drawing saved cleanly in lossless PNG format with your label.',
      ),
    ),
    PracticalTask(
      id: 'basic_6_p2',
      title: BilingualText(
        hi: 'इमेज को क्रॉप, रीसाइज और JPEG में कन्वर्ट करना',
        en: 'Cropping, Resizing, and Converting an Image to JPEG',
      ),
      objective: BilingualText(
        hi: 'Rectangular Selection, Crop, Resize (Ctrl + W) और Save As (JPEG) का व्यावहारिक अभ्यास करना।',
        en: 'Practice selecting, cropping, resizing while keeping aspect ratio, and exporting as JPEG.',
      ),
      toolName: 'MS Paint (mspaint)',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'अपनी पिछली फाइल "my_scenery.png" को Ctrl + O से MS Paint में खोलें।',
          en: 'Open "my_scenery.png" in MS Paint using Ctrl + O.',
        ),
        BilingualText(
          hi: 'Rectangular Selection से केवल घर वाले भाग को चुनें और "Crop" बटन दबाएं।',
          en: 'Use Rectangular Selection around just the house and click "Crop".',
        ),
        BilingualText(
          hi: 'Ctrl + W दबाएं, "Pixels" चुनें, "Maintain aspect ratio" टिक रहने दें और चौड़ाई 600 px करें।',
          en: 'Press Ctrl + W, pick "Pixels", keep "Maintain aspect ratio" checked, and set width to 600 px.',
        ),
        BilingualText(
          hi: 'File -> Save as -> JPEG picture से "house_small.jpg" नाम से सेव करें और दोनों फाइलों के आकार (KB) की तुलना करें।',
          en: 'Save via File -> Save as -> JPEG as "house_small.jpg" and compare its KB size against the PNG.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'क्रॉप और 600 px चौड़ी की गई JPEG फाइल तथा PNG बनाम JPEG फाइल साइज का अवलोकन।',
        en: 'A cleanly cropped 600 px wide JPEG file with noted file size difference versus PNG.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'Fill with Color से एक छोटे वृत्त को रंगने पर पूरा कैनवास क्यों रंग जाता है? इसे कैसे ठीक करेंगे?',
        en: 'Why does Fill with Color sometimes spill across the whole canvas instead of staying inside a shape? How do you fix it?',
      ),
      answer: BilingualText(
        hi: 'आकृति की सीमा (Outline) कहीं से थोड़ी खुली (gap) रह जाने पर रंग बाहर निकलकर पूरे कैनवास में फैल जाता है। तुरंत Ctrl + Z (Undo) दबाएं, Magnifier से खुला हिस्सा खोजकर बंद करें और फिर रंग भरें।',
        en: 'Even a tiny 1-pixel gap in the outline lets paint leak outside. Press Ctrl + Z to undo, zoom in with Magnifier, close the gap with Pencil, and fill again.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'MS Paint में एक बिल्कुल गोल वृत्त और बिल्कुल सीधा वर्ग कैसे बनाते हैं?',
        en: 'How do you draw a mathematically perfect circle or square in MS Paint?',
      ),
      answer: BilingualText(
        hi: 'Shapes से Oval या Rectangle चुनें और कैनवास पर माउस खींचते समय कीबोर्ड पर Shift कुंजी दबाए रखें।',
        en: 'Select Oval or Rectangle from Shapes and hold down the Shift key while dragging on the canvas.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक चित्र के ऊपर दूसरा छोटा चित्र बिना सफेद डिब्बे (बैकग्राउंड) के कैसे चिपकाएं?',
        en: 'How can you move one drawing over another without covering it with a white rectangle?',
      ),
      answer: BilingualText(
        hi: 'Select ड्रॉपडाउन मेन्यू से "Transparent selection" विकल्प चालू करें और सुनिश्चित करें कि बैकग्राउंड रंग Color 2 में सफेद चुना हो।',
        en: 'Turn on "Transparent selection" under the Select menu and ensure Color 2 matches the background color (usually white).',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_6_q1',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'Run डायलॉग बॉक्स (Windows + R) से MS Paint खोलने की कमांड क्या है?',
        en: 'Which Run command launches MS Paint quickly?',
      ),
      options: [
        BilingualText(hi: 'paint.doc', en: 'paint.doc'),
        BilingualText(hi: 'mspaint', en: 'mspaint'),
        BilingualText(hi: 'draw.exe', en: 'draw.exe'),
        BilingualText(hi: 'winpaint', en: 'winpaint'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Windows + R दबाकर "mspaint" लिखने से MS Paint खुलता है।',
        en: 'Typing "mspaint" in the Run box opens Microsoft Paint.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q2',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'MS Paint किस प्रकार का ग्राफिक्स एडिटर है?',
        en: 'MS Paint is which type of graphics editor?',
      ),
      options: [
        BilingualText(hi: 'रास्टर (Pixel-based)', en: 'Raster (Pixel-based)'),
        BilingualText(hi: '3D CAD', en: '3D CAD'),
        BilingualText(hi: 'वीडियो एडिटर', en: 'Video editor'),
        BilingualText(hi: 'ऑडियो मिक्सर', en: 'Audio mixer'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'MS Paint में छवियां पिक्सेल के जाल से बनी रास्टर ग्राफिक्स होती हैं।',
        en: 'MS Paint edits pixel-based raster images.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q3',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'किसी बंद आकृति में एक क्लिक से रंग भरने के लिए किस टूल का प्रयोग होता है?',
        en: 'Which tool fills a completely closed shape with color in one click?',
      ),
      options: [
        BilingualText(hi: 'Pencil', en: 'Pencil'),
        BilingualText(hi: 'Magnifier', en: 'Magnifier'),
        BilingualText(hi: 'Fill with Color', en: 'Fill with Color'),
        BilingualText(hi: 'Color Picker', en: 'Color Picker'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Fill with Color (बाल्टी आइकन) बंद क्षेत्रों में तुरंत रंग भरता है।',
        en: 'The Fill with Color bucket floods closed regions with color.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q4',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'MS Paint में Resize और Skew डायलॉग बॉक्स खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut opens the Resize and Skew dialog in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        BilingualText(hi: 'Ctrl + G', en: 'Ctrl + G'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + W', en: 'Ctrl + W'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Ctrl + W Resize और Skew खोलता है (Ctrl + R Rulers हेतु है)।',
        en: 'Ctrl + W opens Resize and Skew.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q5',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'बिल्कुल गोल वृत्त या वर्ग खींचते समय कौन-सी कुंजी दबाए रखनी चाहिए?',
        en: 'Which key should you hold down while dragging to draw a perfect circle or square?',
      ),
      options: [
        BilingualText(hi: 'Shift', en: 'Shift'),
        BilingualText(hi: 'Tab', en: 'Tab'),
        BilingualText(hi: 'Esc', en: 'Esc'),
        BilingualText(hi: 'Caps Lock', en: 'Caps Lock'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Shift दबाए रखने से चौड़ाई व ऊंचाई समान रहती है।',
        en: 'Holding Shift locks equal proportions for perfect shapes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q6',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'कैनवास पर किसी मौजूदा हिस्से का सटीक रंग उठाने वाला टूल कौन-सा है?',
        en: 'Which tool picks an exact existing color from anywhere on the canvas?',
      ),
      options: [
        BilingualText(hi: 'Eraser', en: 'Eraser'),
        BilingualText(hi: 'Color Picker', en: 'Color Picker'),
        BilingualText(hi: 'Airbrush', en: 'Airbrush'),
        BilingualText(hi: 'Text Tool', en: 'Text Tool'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Color Picker (Eyedropper) चित्र से वही रंग Color 1/2 में कॉपी करता है।',
        en: 'Color Picker samples exact pixels off the canvas.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q7',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'पिछली गलती को तुरंत वापस (Undo) करने का शॉर्टकट क्या है?',
        en: 'Which keyboard shortcut undoes the last drawing action?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + Y', en: 'Ctrl + Y'),
        BilingualText(hi: 'Ctrl + X', en: 'Ctrl + X'),
        BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
        BilingualText(hi: 'Ctrl + V', en: 'Ctrl + V'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ctrl + Z Undo के लिए और Ctrl + Y Redo के लिए प्रयोग होता है।',
        en: 'Ctrl + Z performs Undo; Ctrl + Y performs Redo.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q8',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'MS Paint में कौन-सा रंग Eraser के लिए बैकग्राउंड रंग के रूप में कार्य करता है?',
        en: 'Which color slot acts as the background color used by the Eraser?',
      ),
      options: [
        BilingualText(hi: 'Color 1', en: 'Color 1'),
        BilingualText(hi: 'Color 3', en: 'Color 3'),
        BilingualText(hi: 'केवल लाल रंग', en: 'Only Red'),
        BilingualText(hi: 'Color 2', en: 'Color 2'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Color 2 Background रंग है जो Eraser और दाएं क्लिक से चलता है।',
        en: 'Color 2 is the background slot used by the Eraser tool.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q9',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'साफ रेखाचित्र, टेक्स्ट और स्क्रीनशॉट सेव करने के लिए कौन-सा फॉर्मेट सबसे अच्छा है?',
        en: 'Which image format is best for crisp drawings, text, and screenshots?',
      ),
      options: [
        BilingualText(hi: 'PNG', en: 'PNG'),
        BilingualText(hi: 'MP3', en: 'MP3'),
        BilingualText(hi: 'TXT', en: 'TXT'),
        BilingualText(hi: 'BMP (बहुत बड़ी)', en: 'BMP (huge size)'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'PNG लॉसलेस गुणवत्ता के साथ संतुलित फाइल आकार देता है।',
        en: 'PNG preserves sharp edges losslessly with modest file size.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q10',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'Gridlines दिखाने या छिपाने की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut toggles Gridlines in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        BilingualText(hi: 'Ctrl + G', en: 'Ctrl + G'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + G से Gridlines ऑन/ऑफ होती हैं।',
        en: 'Ctrl + G shows or hides alignment gridlines.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q11',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'स्प्रे पेंट जैसा प्रभाव बनाने वाला ब्रश कौन-सा है?',
        en: 'Which brush in MS Paint creates a spray-paint effect?',
      ),
      options: [
        BilingualText(hi: 'Calligraphy Brush', en: 'Calligraphy Brush'),
        BilingualText(hi: 'Pencil', en: 'Pencil'),
        BilingualText(hi: 'Airbrush', en: 'Airbrush'),
        BilingualText(hi: 'Marker', en: 'Marker'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Airbrush कैनवास पर बिंदीदार स्प्रे जैसा रंग छिड़कता है।',
        en: 'Airbrush sprays speckled paint dots like a spray can.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q12',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'MS Paint में Full Screen प्रीव्यू देखने के लिए कौन-सी Function कुंजी दबानी चाहिए?',
        en: 'Which Function key previews your drawing in Full Screen mode?',
      ),
      options: [
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F11', en: 'F11'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'F11 पूरे मॉनिटर पर बिना टूलबार के चित्र दिखाता है।',
        en: 'F11 toggles full-screen preview.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q13',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'टेढ़ी-मेढ़ी (अनियमित) आकृति को घेरकर चुनने के लिए कौन-सा सिलेक्शन टूल प्रयोग होता है?',
        en: 'Which selection tool traces an irregular freehand area around an object?',
      ),
      options: [
        BilingualText(hi: 'Free-form selection', en: 'Free-form selection'),
        BilingualText(hi: 'Rectangular selection', en: 'Rectangular selection'),
        BilingualText(hi: 'Crop', en: 'Crop'),
        BilingualText(hi: 'Zoom', en: 'Zoom'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Free-form Selection से मनचाही आकृति का हिस्सा चुना जा सकता है।',
        en: 'Free-form selection lets you outline custom irregular regions.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q14',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'चुने हुए हिस्से को छोड़कर बाकी पूरी ड्राइंग हटा देने की क्रिया क्या कहलाती है?',
        en: 'Keeping only the selected portion and trimming away everything else is called:',
      ),
      options: [
        BilingualText(hi: 'Skew', en: 'Skew'),
        BilingualText(hi: 'Crop', en: 'Crop'),
        BilingualText(hi: 'Invert', en: 'Invert'),
        BilingualText(hi: 'Zoom', en: 'Zoom'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Crop अनावश्यक बाहरी क्षेत्र को काटकर अलग कर देता है।',
        en: 'Crop removes everything outside the active selection.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q15',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'कैनवास पर Rulers दिखाने या छिपाने का शॉर्टकट क्या है?',
        en: 'Which shortcut shows or hides Rulers in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + W', en: 'Ctrl + W'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ctrl + R Rulers को टॉगल करता है।',
        en: 'Ctrl + R toggles the top and left pixel rulers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q16',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'Eraser या ब्रश का आकार कीबोर्ड से बड़ा करने के लिए क्या दबाएं?',
        en: 'Which key combination enlarges the Eraser or Brush size in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + (+)', en: 'Ctrl + (+)'),
        BilingualText(hi: 'Alt + Z', en: 'Alt + Z'),
        BilingualText(hi: 'Shift + R', en: 'Shift + R'),
        BilingualText(hi: 'Ctrl + Q', en: 'Ctrl + Q'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Ctrl + (+) बड़ा करने और Ctrl + (-) छोटा करने के काम आता है।',
        en: 'Ctrl + (+) enlarges and Ctrl + (-) shrinks brush/eraser tips.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q17',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'MS Paint में पूरा कैनवास चुनने (Select All) का शॉर्टकट क्या है?',
        en: 'Which shortcut selects the entire drawing canvas in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'Ctrl + C', en: 'Ctrl + C'),
        BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + A पूरा कैनवास एक साथ सेलेक्ट करता है।',
        en: 'Ctrl + A performs Select All on the canvas.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q18',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा इमेज फॉर्मेट बिना संपीड़न के बहुत बड़ी फाइल बनाता है?',
        en: 'Which image format saves uncompressed data producing very large files?',
      ),
      options: [
        BilingualText(hi: 'JPEG', en: 'JPEG'),
        BilingualText(hi: 'GIF', en: 'GIF'),
        BilingualText(hi: 'PNG', en: 'PNG'),
        BilingualText(hi: 'BMP', en: 'BMP'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'BMP (Bitmap) बिना संपीड़न के प्रत्येक पिक्सेल रखता है इसलिए आकार बड़ा होता है।',
        en: 'BMP stores raw uncompressed bitmap pixels.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q19',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'चित्र पर नाम या शीर्षक लिखने के लिए किस आइकन वाले टूल को चुनते हैं?',
        en: 'Which icon represents the Text Tool in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'A', en: 'A'),
        BilingualText(hi: 'B', en: 'B'),
        BilingualText(hi: 'T', en: 'T'),
        BilingualText(hi: 'P', en: 'P'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Tools समूह में "A" आइकन Text Tool का प्रतीक है।',
        en: 'The capital letter "A" icon activates the Text Tool.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_q20',
      courseId: 'basic',
      chapterId: 'basic_6',
      prompt: BilingualText(
        hi: 'Resize करते समय तस्वीर को खिंचने या विकृत होने से बचाने के लिए कौन-सा विकल्प चालू रखें?',
        en: 'Which option prevents distortion when resizing an image in MS Paint?',
      ),
      options: [
        BilingualText(hi: 'Invert Selection', en: 'Invert Selection'),
        BilingualText(hi: 'Maintain aspect ratio', en: 'Maintain aspect ratio'),
        BilingualText(hi: 'Flip Vertical', en: 'Flip Vertical'),
        BilingualText(hi: 'Airbrush Mode', en: 'Airbrush Mode'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Maintain aspect ratio चौड़ाई और ऊंचाई का सही अनुपात बनाए रखता है।',
        en: 'Maintain aspect ratio keeps width and height proportional.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb1',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Paint के सफेद ड्राइंग क्षेत्र को ________ कहते हैं।',
        en: 'The white drawing workspace inside MS Paint is called the ________.',
      ),
      acceptedAnswers: ['canvas'],
      explanation: BilingualText(
        hi: 'सभी चित्र कैनवास पर बनाए जाते हैं।',
        en: 'Artwork is drawn on the canvas.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb2',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Run बॉक्स में ________ टाइप करके MS Paint खोला जा सकता है।',
        en: 'Typing ________ in the Run dialog launches MS Paint.',
      ),
      acceptedAnswers: ['mspaint', 'mspaint.exe'],
      explanation: BilingualText(
        hi: 'MS Paint की निष्पादन कमांड mspaint है।',
        en: 'The executable command for MS Paint is mspaint.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb3',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बाएं माउस क्लिक से सक्रिय मुख्य रंग को ________ (Foreground) कहते हैं।',
        en: 'The primary foreground color applied with left-click is Color ________.',
      ),
      acceptedAnswers: ['1', 'one'],
      explanation: BilingualText(
        hi: 'Color 1 Foreground और Color 2 Background रंग होता है।',
        en: 'Color 1 is the foreground slot.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb4',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'किसी चित्र को कोण पर तिरछा करने की क्रिया को ________ कहते हैं।',
        en: 'Slanting an image horizontally or vertically by degrees is called ________.',
      ),
      acceptedAnswers: ['skew'],
      explanation: BilingualText(
        hi: 'Resize & Skew बॉक्स में Skew से चित्र तिरछा होता है।',
        en: 'Skew tilts images at a chosen angle.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb5',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'चित्र में छोटे पिक्सेल को बड़ा करके देखने के लिए ________ टूल प्रयोग होता है।',
        en: 'The ________ tool zooms in tightly for detailed pixel work.',
      ),
      acceptedAnswers: ['magnifier', 'zoom'],
      explanation: BilingualText(
        hi: 'Magnifier (बायां क्लिक ज़ूम इन, दायां क्लिक ज़ूम आउट)।',
        en: 'Magnifier zooms in and out on canvas pixels.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb6',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'रंगीन फोटोग्राफ और छोटे फाइल आकार हेतु ________ इमेज फॉर्मेट अच्छा माना जाता है।',
        en: 'The ________ format is best suited for photographs with small file sizes.',
      ),
      acceptedAnswers: ['jpeg', 'jpg'],
      explanation: BilingualText(
        hi: 'JPEG फोटो को संपीड़ित करके छोटा व साझा करने योग्य बनाता है।',
        en: 'JPEG compresses photographs efficiently.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb7',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Undo की गई क्रिया को वापस लाने (Redo) का शॉर्टकट Ctrl + ________ है।',
        en: 'The shortcut to Redo an undone action is Ctrl + ________.',
      ),
      acceptedAnswers: ['y'],
      explanation: BilingualText(
        hi: 'Ctrl + Z Undo और Ctrl + Y Redo करता है।',
        en: 'Ctrl + Y reapplies an undone action.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb8',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ ब्रश से स्प्रे पेंट जैसा बिंदीदार प्रभाव बनाया जाता है।',
        en: 'The ________ brush creates a spray-paint speckled texture.',
      ),
      acceptedAnswers: ['airbrush'],
      explanation: BilingualText(
        hi: 'Airbrush बादलों या धुएं जैसा स्प्रे प्रभाव देता है।',
        en: 'Airbrush mimics a real spray can.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb9',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ Selection से आप टेढ़ी-मेढ़ी किसी भी आकृति को घेरकर चुन सकते हैं।',
        en: '________ selection lets you trace any irregular outline manually.',
      ),
      acceptedAnswers: ['free-form', 'freeform'],
      explanation: BilingualText(
        hi: 'Free-form Selection अनियमित भागों को चुनता है।',
        en: 'Free-form selection traces custom paths.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_fb10',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'PNG का पूर्ण रूप Portable Network ________ है।',
        en: 'PNG stands for Portable Network ________.',
      ),
      acceptedAnswers: ['graphics'],
      explanation: BilingualText(
        hi: 'PNG = Portable Network Graphics।',
        en: 'PNG expands to Portable Network Graphics.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf1',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Paint में प्रिंट करने पर Gridlines भी कागज पर छपकर आती हैं।',
        en: 'Gridlines shown on the canvas are also printed out on paper.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Gridlines केवल संपादन में सीध मिलाने हेतु अस्थायी दृश्य सहायता हैं।',
        en: 'False — gridlines are visual guides only and never print.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf2',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Shift कुंजी दबाकर Oval खींचने पर बिल्कुल गोल वृत्त बनता है।',
        en: 'Holding Shift while dragging the Oval tool draws a perfect circle.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Shift अनुपात को समान रखता है।',
        en: 'True — Shift constrains proportions to a perfect circle.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf3',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Paint में एक बार बाहर क्लिक करने के बाद भी Text Tool से लिखे टेक्स्ट को कभी भी एडिट किया जा सकता है।',
        en: 'In classic MS Paint, text stays editable forever even after clicking outside its text box.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — बाहर क्लिक करते ही टेक्स्ट स्थायी रास्टर पिक्सेल बन जाता है।',
        en: 'False — once deselected, text flattens into permanent raster pixels.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf4',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Color Picker टूल ड्राइंग के किसी हिस्से से रंग कॉपी करता है।',
        en: 'The Color Picker tool samples an existing color from the drawing.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह Eyedropper टूल सटीक रंग मैच करने में बहुत उपयोगी है।',
        en: 'True — Color Picker lets you reuse an exact pixel color.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf5',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Fill with Color के समय यदि आकृति की सीमा खुली हो तो रंग पूरे कैनवास में फैल सकता है।',
        en: 'If a shape outline has a gap, Fill with Color can leak across the entire canvas.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इसलिए सीमा पूरी तरह बंद होना आवश्यक है।',
        en: 'True — even a 1-pixel gap lets paint spill out.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf6',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'GIF फॉर्मेट में 16 मिलियन से अधिक रंग सहेजे जा सकते हैं।',
        en: 'Standard GIF images support over 16 million colors.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — मानक GIF केवल 256 रंगों तक सीमित होता है।',
        en: 'False — GIF is limited to a 256-color palette.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf7',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Rotate और Flip से तस्वीर को 90° घुमाया या दर्पण की तरह पलटा जा सकता है।',
        en: 'Rotate and Flip can turn an image 90 degrees or mirror it.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Image समूह में दोनों विकल्प उपलब्ध हैं।',
        en: 'True — Image tools support rotation and horizontal/vertical flips.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf8',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'PNG फाइलें सामान्यतः JPEG की तुलना में फोटो के लिए हमेशा छोटी होती हैं।',
        en: 'PNG files are always smaller than JPEG files for detailed photographs.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — फोटो के लिए संपीड़ित JPEG फाइलें छोटी होती हैं, जबकि PNG ड्राइंग के लिए श्रेष्ठ है।',
        en: 'False — JPEG produces much smaller files for rich photographs.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf9',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Transparent Selection चालू करने पर Color 2 वाला बैकग्राउंड पारदर्शी हो जाता है।',
        en: 'Enabling Transparent Selection makes the Color 2 background see-through.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इससे एक आकृति को दूसरी के ऊपर सफाई से रखा जा सकता है।',
        en: 'True — it hides the Color 2 background when moving a selection.',
      ),
    ),
    ExamQuestion(
      id: 'basic_6_tf10',
      courseId: 'basic',
      chapterId: 'basic_6',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Paint Windows के साथ अलग से महंगा लाइसेंस खरीदकर इंस्टॉल करना पड़ता है।',
        en: 'MS Paint requires purchasing an expensive separate license in Windows.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — MS Paint Windows ऑपरेटिंग सिस्टम में मुफ्त शामिल होता है।',
        en: 'False — MS Paint is built into Windows for free.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Paint क्या है और इसे Run बॉक्स से कैसे खोलते हैं?',
        en: 'What is MS Paint and how do you launch it via Run?',
      ),
      answer: BilingualText(
        hi: 'MS Paint Windows का सरल रास्टर (पिक्सेल-आधारित) ड्राइंग व इमेज एडिटिंग ऐप है। इसे Windows + R दबाकर "mspaint" टाइप करके Enter दबाने से खोला जा सकता है।',
        en: 'MS Paint is a beginner-friendly raster drawing and editing app in Windows. Launch it by pressing Windows + R, typing "mspaint", and hitting Enter.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Paint में Color 1 और Color 2 में क्या अंतर है?',
        en: 'What is the difference between Color 1 and Color 2 in MS Paint?',
      ),
      answer: BilingualText(
        hi: 'Color 1 Foreground रंग है (बायां क्लिक — पेंसिल, ब्रश, सीमा, टेक्स्ट)। Color 2 Background रंग है (दायां क्लिक, Eraser और शेप बैकग्राउंड फिल)।',
        en: 'Color 1 is the foreground color (left-click: pencil, brush, outline, text). Color 2 is the background color (right-click, eraser, shape fill).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Rectangular Selection और Free-form Selection में अंतर बताइए।',
        en: 'Differentiate between Rectangular and Free-form selection.',
      ),
      answer: BilingualText(
        hi: 'Rectangular Selection केवल चौकोर या आयताकार क्षेत्र चुनता है, जबकि Free-form Selection माउस से घेरकर टेढ़ी-मेढ़ी कोई भी आकृति चुन सकता है।',
        en: 'Rectangular selection grabs box-shaped regions, while Free-form traces irregular custom outlines.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Color Picker टूल का उपयोग कब किया जाता है?',
        en: 'When is the Color Picker tool useful?',
      ),
      answer: BilingualText(
        hi: 'जब आपको कैनवास पर पहले से मौजूद किसी हिस्से का बिल्कुल वही सटीक रंग दोबारा उठाकर अन्य स्थान पर प्रयोग करना हो।',
        en: 'When you want to sample an exact existing shade directly from your artwork to reuse elsewhere.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Crop और Resize में क्या अंतर है?',
        en: 'What is the difference between Crop and Resize?',
      ),
      answer: BilingualText(
        hi: 'Crop केवल चुने हुए हिस्से को रखकर बाकी भाग काट देता है। Resize पूरी तस्वीर को बिना कुछ काटे बड़ा या छोटा करता है।',
        en: 'Crop trims away areas outside your selection, while Resize scales the whole image larger or smaller without trimming.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Paint के किन्हीं चार ब्रशों के नाम लिखिए।',
        en: 'Name any four brushes available in MS Paint.',
      ),
      answer: BilingualText(
        hi: 'Calligraphy Brush, Airbrush, Oil Brush, Crayon, Marker और Watercolor Brush।',
        en: 'Calligraphy Brush, Airbrush, Oil Brush, Crayon, Marker, and Watercolor Brush.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Gridlines और Rulers क्यों उपयोगी हैं?',
        en: 'Why are Gridlines and Rulers helpful?',
      ),
      answer: BilingualText(
        hi: 'ये View टैब के सहायक टूल हैं जो ड्राइंग, डायग्राम व पोस्टर बनाते समय आकृतियों का सही माप और सीध मिलाने में मदद करते हैं।',
        en: 'They act as on-screen guides in the View tab for measuring dimensions and aligning shapes accurately.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'PNG और JPEG में मुख्य अंतर लिखिए।',
        en: 'State the key difference between PNG and JPEG.',
      ),
      answer: BilingualText(
        hi: 'PNG लॉसलेस स्पष्टता देता है (ड्राइंग, टेक्स्ट, स्क्रीनशॉट हेतु श्रेष्ठ)। JPEG संपीड़ित छोटा आकार देता है (रंगीन फोटो हेतु श्रेष्ठ)।',
        en: 'PNG preserves lossless sharpness (ideal for drawings/text), while JPEG compresses size efficiently (ideal for photos).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Skew और Rotate में अंतर स्पष्ट कीजिए।',
        en: 'Differentiate between Skew and Rotate.',
      ),
      answer: BilingualText(
        hi: 'Rotate तस्वीर को 90° या 180° घुमाता है, जबकि Skew उसे क्षैतिज या ऊर्ध्वाधर रूप से किसी कोण पर तिरछा कर देता है।',
        en: 'Rotate turns an image by 90° or 180°, whereas Skew slants it at a specified horizontal or vertical angle.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Paint के चार मुख्य कीबोर्ड शॉर्टकट लिखिए।',
        en: 'Write four useful keyboard shortcuts for MS Paint.',
      ),
      answer: BilingualText(
        hi: 'Ctrl + Z (Undo), Ctrl + Y (Redo), Ctrl + W (Resize & Skew), Ctrl + G (Gridlines) और F11 (Full Screen)।',
        en: 'Ctrl + Z (Undo), Ctrl + Y (Redo), Ctrl + W (Resize & Skew), Ctrl + G (Gridlines), and F11 (Full Screen).',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'MS Paint विंडो के प्रमुख भागों तथा Home टैब के मुख्य समूहों का वर्णन कीजिए।',
        en: 'Describe the main parts of the MS Paint window and the core tool groups on the Home tab.',
      ),
      outlineAnswer: BilingualText(
        hi: 'विंडो के मुख्य भाग:\n1. Title Bar व Quick Access Toolbar (Save, Undo, Redo)।\n2. Ribbon (File, Home, View टैब)।\n3. Drawing Canvas (सफेद कार्यक्षेत्र)।\n4. Status Bar (पिक्सेल निर्देशांक, आकार व Zoom)।\n\nHome टैब के समूह:\n- Clipboard: Cut, Copy, Paste।\n- Image: Select, Crop, Resize, Rotate।\n- Tools: Pencil, Fill, Text, Eraser, Color Picker, Magnifier।\n- Brushes: Airbrush, Calligraphy, Oil, Crayon, Watercolor।\n- Shapes: वृत्त, आयत, त्रिभुज, रेखाएं, Outline व Fill।\n- Colors: Color 1, Color 2 और Edit Colors।',
        en: 'Main Window Parts:\n1. Title Bar & Quick Access Toolbar (Save, Undo, Redo).\n2. Ribbon (File, Home, View tabs).\n3. Drawing Canvas (white workspace).\n4. Status Bar (coordinates, pixel size, Zoom slider).\n\nHome Tab Groups:\n- Clipboard: Cut, Copy, Paste.\n- Image: Select, Crop, Resize, Rotate/Flip.\n- Tools: Pencil, Fill, Text, Eraser, Color Picker, Magnifier.\n- Brushes: Airbrush, Calligraphy, Oil, Crayon, Watercolor.\n- Shapes: Lines, ovals, rectangles, triangles, Outline/Fill.\n- Colors: Color 1, Color 2, and Edit Colors.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'MS Paint के Tools समूह (Pencil, Fill, Text, Eraser, Color Picker, Magnifier) की कार्यप्रणाली लिखिए।',
        en: 'Explain how each tool in the MS Paint Tools group works.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Pencil: पतली फ्रीहैंड रेखा खींचना (बाएं क्लिक = Color 1, दाएं = Color 2)।\n2. Fill with Color: बंद आकृति में तुरंत रंग भरना; गैप होने पर रंग बाहर फैल सकता है।\n3. Text Tool ("A"): फॉन्ट, आकार, Bold/Italic व पारदर्शी बैकग्राउंड के साथ टेक्स्ट लिखना (बाहर क्लिक करने पर स्थायी पिक्सेल)।\n4. Eraser: Color 2 से रंग मिटाना (Ctrl + +/- से आकार बदलें)।\n5. Color Picker: चित्र के किसी हिस्से से वही सटीक रंग उठाना।\n6. Magnifier: छोटे पिक्सेल को ज़ूम इन/आउट कर बारीक सुधार करना।',
        en: '1. Pencil: Draws thin freehand lines (left-click Color 1, right-click Color 2).\n2. Fill with Color: Fills closed shapes instantly; gaps cause paint leaks.\n3. Text Tool ("A"): Adds labels with font/size/style controls (flattens once deselected).\n4. Eraser: Replaces pixels with Color 2 (resize using Ctrl + +/-).\n5. Color Picker: Samples exact existing colors off the canvas.\n6. Magnifier: Zooms in and out for pixel-level accuracy.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'MS Paint में सिलेक्शन और इमेज संपादन (Crop, Resize, Skew, Rotate/Flip) को उदाहरण सहित समझाइए।',
        en: 'Explain Selection and Image editing operations (Crop, Resize, Skew, Rotate/Flip) with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: 'सिलेक्शन प्रकार:\n- Rectangular: आयताकार भाग।\n- Free-form: अनियमित आकार।\n- Transparent Selection: Color 2 बैकग्राउंड को पारदर्शी बनाना ताकि एक चित्र दूसरे पर सफाई से बैठे।\n\nइमेज संपादन:\n- Crop: केवल चुनी हुई आकृति रखकर बाहरी फालतू जगह काटना।\n- Resize (Ctrl + W): प्रतिशत या पिक्सेल में आकार बदलना ("Maintain aspect ratio" चालू रखें)।\n- Skew: तस्वीर को किसी कोण पर तिरछा करना।\n- Rotate/Flip: 90°/180° घुमाना या क्षैतिज/ऊर्ध्वाधर दर्पण प्रतिबिंब बनाना।',
        en: 'Selection Modes:\n- Rectangular: Box-shaped selection.\n- Free-form: Custom irregular tracing.\n- Transparent Selection: Hides Color 2 background when overlaying art.\n\nImage Editing:\n- Crop: Trims canvas down to only the selected subject.\n- Resize (Ctrl + W): Scales dimensions by % or pixels (keep aspect ratio checked).\n- Skew: Tilts imagery horizontally or vertically.\n- Rotate/Flip: Turns 90°/180° or creates mirror flips.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'MS Paint में उपलब्ध चारों प्रमुख इमेज फॉर्मेट (PNG, JPEG, BMP, GIF) की तुलना कीजिए।',
        en: 'Compare the four major image file formats available in MS Paint: PNG, JPEG, BMP, and GIF.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. PNG (Portable Network Graphics): लॉसलेस संपीड़न, बिल्कुल साफ किनारे व टेक्स्ट; ड्राइंग, लोगो व स्क्रीनशॉट हेतु सर्वश्रेष्ठ।\n2. JPEG/JPG: लोसी संपीड़न, बहुत छोटा आकार; रंगीन फोटोग्राफ व इंटरनेट शेयरिंग हेतु उपयुक्त।\n3. BMP (Bitmap): बिना संपीड़न मूल Windows फाइल, बहुत बड़ा आकार; सामान्य शेयरिंग में अनुपयुक्त।\n4. GIF: अधिकतम 256 रंग; छोटे आइकन व साधारण एनीमेशन हेतु उपयोग।',
        en: '1. PNG (Portable Network Graphics): Lossless compression, sharp lines and text; best for drawings, logos, and screenshots.\n2. JPEG/JPG: Lossy compression, compact files; best for detailed photographs and web sharing.\n3. BMP (Bitmap): Uncompressed raw pixels resulting in huge files.\n4. GIF: Limited 256-color palette used for simple icons and basic animations.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'शुरुआती विद्यार्थियों के लिए MS Paint क्यों उपयोगी है? एक ग्रीटिंग कार्ड बनाने के चरण लिखिए।',
        en: 'Why is MS Paint valuable for beginners? Outline the steps to design a greeting card.',
      ),
      outlineAnswer: BilingualText(
        hi: 'उपयोगिता: MS Paint से माउस पर सटीक नियंत्रण, रंग संयोजन, ज्यामितीय आकृतियां, Undo/Redo की आदत और इमेज क्रॉप/रीसाइज जैसी बुनियादी डिजिटल क्षमताएं मजबूत होती हैं।\n\nग्रीटिंग कार्ड बनाने के चरण:\n1. "mspaint" खोलकर Resize (Ctrl + W) से कार्ड आकार (जैसे 1000 × 700 px) सेट करें।\n2. Shapes से सुंदर बॉर्डर व रंगीन आकृतियां (तारे, दिल, फूल) बनाएं।\n3. Fill with Color से हल्का सुंदर बैकग्राउंड रंग भरें।\n4. Text Tool ("A") से शुभकामना संदेश व अपना नाम लिखें।\n5. Ctrl + S से PNG फॉर्मेट में सेव करें और Print Preview जांचें।',
        en: 'Value: MS Paint builds steady mouse control, color sense, shape drawing, undo/redo workflow, and practical crop/resize/export habits.\n\nSteps to Create a Greeting Card:\n1. Launch "mspaint" and set canvas size (e.g., 1000 × 700 px) via Resize (Ctrl + W).\n2. Add borders and decorative Shapes (stars, hearts, flowers).\n3. Fill closed areas softly using Fill with Color.\n4. Type your greeting message and name using the Text Tool ("A").\n5. Save cleanly as PNG (Ctrl + S) and inspect Print Preview before printing.',
      ),
    ),
  ],
);
