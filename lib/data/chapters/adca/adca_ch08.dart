import '../../../models/course_models.dart';

const Chapter adcaCh08 = Chapter(
  id: 'adca_8',
  courseId: 'adca',
  number: 8,
  title: BilingualText(
    hi: 'एडोब फ़ोटोशॉप और ग्राफ़िक डिज़ाइन',
    en: 'Adobe Photoshop & Graphic Design',
  ),
  summary: BilingualText(
    hi: 'वर्कस्पेस, लेयर्स, लेयर मास्क, सिलेक्शन टूल्स, एडजस्टमेंट लेयर्स, रिटचिंग, टाइपोग्राफ़ी, RGB बनाम CMYK, रिज़ॉल्यूशन (DPI/PPI), रास्टर बनाम वेक्टर और प्रोफेशनल एक्सपोर्ट वर्कफ़्लो।',
    en: 'Comprehensive guide to Photoshop workspace, layers, non-destructive masks, selection tools, adjustment layers, retouching, typography, RGB vs CMYK, DPI/PPI resolution, raster vs vector, and export workflows.',
  ),
  introduction: BilingualText(
    hi: 'डिजिटल मार्केटिंग, प्रकाशन, ब्रांडिंग और UI डिज़ाइन की दुनिया में दृश्य संवाद (Visual Communication) सबसे प्रभावी कौशल है। एडोब फ़ोटोशॉप (Adobe Photoshop) उद्योग का मानक रास्टर इमेज एडिटिंग सॉफ्टवेयर है, जो फ़ोटो रिटचिंग, पोस्टर निर्माण, सोशल मीडिया क्रिएटिव और वेब ग्राफ़िक्स बनाने में प्रयुक्त होता है। एक कुशल डिज़ाइनर केवल टूल्स नहीं सीखता, बल्कि नॉन-डिस्ट्रक्टिव एडिटिंग (Layers, Masks और Adjustment Layers), रंग सिद्धांत (RGB/CMYK), रिज़ॉल्यूशन (PPI/DPI) और पठनीय टाइपोग्राफ़ी के सिद्धांतों में दक्ष होता है। इस अध्याय में आप प्रिंट और डिजिटल दोनों माध्यमों के लिए प्रोफेशनल स्तर की डिज़ाइन तकनीकें सीखेंगे।',
    en: 'Visual communication sits at the center of digital marketing, publishing, branding, and UI design. Adobe Photoshop is the industry-standard raster graphics editor used for photo retouching, compositing, marketing posters, social media creatives, and web mockups. A professional designer goes beyond knowing tool icons: they master non-destructive editing (layers, masks, adjustment layers), color theory (RGB vs CMYK), print/screen resolution (DPI/PPI), and crisp typography. This chapter builds a studio-ready workflow covering both digital screens and commercial print output.',
  ),
  durationMinutes: 130,
  notes: [
    NoteSection(
      id: 'adca_8_n1',
      tag: BilingualText(hi: 'मूलभूत सिद्धांत', en: 'Foundations'),
      heading: BilingualText(
        hi: '1. रास्टर (Raster) बनाम वेक्टर (Vector) ग्राफ़िक्स',
        en: '1. Raster vs Vector Graphics',
      ),
      content: BilingualText(
        hi: 'फ़ोटोशॉप मुख्यतः रास्टर (पिक्सेल-आधारित) इमेज पर काम करता है, जहाँ हर छवि छोटे-छोटे रंगीन वर्गों (Pixels) से बनी होती है। अधिक ज़ूम करने या बड़ा करने पर रास्टर इमेज धुंधली (Pixelated) हो जाती है। दूसरी ओर वेक्टर ग्राफ़िक्स (जैसे Adobe Illustrator या CorelDRAW) गणितीय पथों (Paths/Equations) पर बनते हैं और किसी भी आकार तक बड़ा करने पर भी क्रिस्प रहते हैं।',
        en: 'Photoshop primarily edits raster (bitmap) graphics composed of a fixed grid of colored squares called pixels. Scaling a raster image far beyond its original dimensions causes pixelation and blur. By contrast, vector graphics (built in Adobe Illustrator, CorelDRAW, or SVG) rely on mathematical equations and anchor paths, scaling infinitely from a tiny favicon to a highway billboard with zero quality loss.',
      ),
      keyPoints: [
        BilingualText(hi: 'रास्टर: फ़ोटोग्राफ़ी, डिजिटल पेंटिंग और जटिल रंग ग्रेडिएंट हेतु श्रेष्ठ (PSD, JPG, PNG, WebP)।', en: 'Raster: Best for photographs, realistic textures, and retouching (PSD, JPG, PNG, WebP).'),
        BilingualText(hi: 'वेक्टर: लोगो, आइकन, फ़ॉन्ट और प्रिंट लेबल हेतु श्रेष्ठ (SVG, AI, EPS, PDF)।', en: 'Vector: Best for logos, icons, typography, and scalable print branding (SVG, AI, EPS, PDF).'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n2',
      tag: BilingualText(hi: 'वर्कस्पेस', en: 'Workspace'),
      heading: BilingualText(
        hi: '2. फ़ोटोशॉप इंटरफ़ेस और डॉक्यूमेंट सेटअप',
        en: '2. Photoshop Workspace & New Document Setup',
      ),
      content: BilingualText(
        hi: 'फ़ोटोशॉप के कार्यक्षेत्र में बाईं ओर Toolbar, ऊपर Options Bar (सक्रिय टूल की सेटिंग्स), बीच में Canvas, और दाईं ओर Docked Panels (Layers, Properties, Adjustments, Color, Swatches) होते हैं। नया प्रोजेक्ट शुरू करते समय अंतिम माध्यम (Web या Print) के अनुसार Width, Height, Resolution और Color Mode पहले से तय करना अनिवार्य है।',
        en: 'Photoshop\'s interface consists of the left Toolbar, contextual top Options Bar, central Document Canvas, and dockable right Panels (Layers, Properties, Adjustments, History, Swatches). Setting the correct dimensions, resolution, and color mode when creating a new document prevents expensive rework during print or web delivery.',
      ),
      steps: [
        BilingualText(hi: 'वेब/सोशल पोस्ट के लिए: 1080 × 1080 px (या 1920 × 1080 px), 72 PPI, RGB Color, sRGB प्रोफ़ाइल।', en: 'For Web/Social media: 1080 × 1080 px (or 1920 × 1080 px), 72 PPI, RGB mode, sRGB profile.'),
        BilingualText(hi: 'कमर्शियल प्रिंट के लिए: इंच/mm आकार, 300 PPI, CMYK Color, और 3mm (0.125 in) Bleed क्षेत्र।', en: 'For commercial print: Physical inches/mm, 300 PPI, CMYK mode, plus 3mm (0.125 in) bleed margin.'),
        BilingualText(hi: 'Ctrl + R से Rulers चालू कर Guide Lines खींचें ताकि अलाइनमेंट सटीक रहे।', en: 'Toggle Rulers (Ctrl + R) and drag guides for safe margins and grid alignment.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n3',
      tag: BilingualText(hi: 'लेयर्स', en: 'Layers'),
      heading: BilingualText(
        hi: '3. लेयर्स (Layers), Smart Objects और Blend Modes',
        en: '3. Layers, Smart Objects & Blend Modes',
      ),
      content: BilingualText(
        hi: 'लेयर्स फ़ोटोशॉप की आत्मा हैं। इन्हें पारदर्शी शीटों के ढेर की तरह समझें जहाँ पृष्ठभूमि, फ़ोटो, टेक्स्ट और इफ़ेक्ट अलग-अलग रखे जाते हैं। Smart Object लेयर मूल छवि डेटा को सुरक्षित रखती है, जिससे बार-बार आकार बदलने (Resize) या फ़िल्टर लगाने पर गुणवत्ता खराब नहीं होती। Blend Modes (जैसे Multiply, Screen, Overlay) यह तय करते हैं कि ऊपरी लेयर निचली लेयर के पिक्सेल से कैसे मिश्रित होगी।',
        en: 'Layers are the heart of Photoshop — picture a stack of transparent sheets holding backgrounds, cutouts, text, and shadows independently. Converting a layer to a Smart Object preserves original pixel data, allowing lossless repeated scaling and editable Smart Filters. Blend Modes dictate how a layer interacts mathematically with layers underneath.',
      ),
      keyPoints: [
        BilingualText(hi: 'Multiply: सफ़ेद रंग पारदर्शी कर देता है — छाया (Shadows) व स्कैन किए हस्ताक्षर हेतु उत्तम।', en: 'Multiply: Drops out pure white and darkens — ideal for shadows and scanned signatures.'),
        BilingualText(hi: 'Screen: काला रंग पारदर्शी कर देता है — लाइट लीक, चमक और स्पार्क इफ़ेक्ट हेतु।', en: 'Screen: Drops out pure black and brightens — ideal for flares, glow, and lighting overlays.'),
        BilingualText(hi: 'Overlay / Soft Light: कंट्रास्ट व टेक्सचर जोड़ने हेतु।', en: 'Overlay / Soft Light: Boosts midtone contrast and blends textures naturally.'),
        BilingualText(hi: 'सफाई के लिए संबंधित लेयर्स को Ctrl + G से Group कर अर्थपूर्ण नाम दें।', en: 'Group related layers (Ctrl + G) and rename them cleanly for team handoffs.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n4',
      tag: BilingualText(hi: 'नॉन-डिस्ट्रक्टिव', en: 'Masking'),
      heading: BilingualText(
        hi: '4. लेयर मास्क (Layer Masks) और क्लिपिंग मास्क',
        en: '4. Layer Masks & Clipping Masks',
      ),
      content: BilingualText(
        hi: 'Eraser Tool से पिक्सेल मिटाना "डिस्ट्रक्टिव" एडिटिंग है क्योंकि मिटा हुआ भाग वापस लाना कठिन है। प्रोफेशनल हमेशा Layer Mask का उपयोग करते हैं: मास्क पर काले रंग से पेंट करने पर हिस्सा छुप (Hide) जाता है, सफ़ेद से पेंट करने पर वापस दिख (Reveal) जाता है, और ग्रे से अर्ध-पारदर्शी बनता है। Clipping Mask (Ctrl + Alt + G) किसी ऊपरी इमेज को निचली शेप या टेक्स्ट की सीमा में फिट करता है।',
        en: 'Using the Eraser destroys pixels permanently. Professionals rely on non-destructive Layer Masks using a simple golden rule: "Black conceals, White reveals, Gray blends semi-transparently." A Clipping Mask (Ctrl + Alt + G) confines the visibility of an upper layer strictly inside the pixel boundaries of the base shape or typography layer directly beneath it.',
      ),
      keyPoints: [
        BilingualText(hi: 'मास्क पर ब्रश से काम करते समय सुनिश्चित करें कि लेयर थंबनेल नहीं बल्कि मास्क थंबनेल चुना हो।', en: 'Confirm the mask thumbnail (not the image thumbnail) is selected before painting black/white.'),
        BilingualText(hi: 'X दबाकर Foreground/Background रंग (Black ↔ White) तुरंत बदलें।', en: 'Press X to swap Foreground/Background colors instantly while refining mask edges.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n5',
      tag: BilingualText(hi: 'सिलेक्शन', en: 'Selections'),
      heading: BilingualText(
        hi: '5. सिलेक्शन टूल्स और Select and Mask',
        en: '5. Selection Tools, Pen Tool & Select and Mask',
      ),
      content: BilingualText(
        hi: 'सटीक एडिटिंग या बैकग्राउंड हटाने के लिए सही सिलेक्शन टूल चुनना आवश्यक है। Marquee/Lasso सरल ज्यामितीय या फ़्रीहैंड चयन हेतु हैं। Quick Selection और Object Selection AI-आधारित त्वरित चयन देते हैं। बालों या फ़र जैसे जटिल किनारों के लिए Select and Mask का Refine Edge Brush, और कठोर उत्पाद कटआउट (Product Cutout) हेतु Pen Tool (P) सर्वश्रेष्ठ है।',
        en: 'Accurate cutouts start with choosing the right selection tool. Marquee and Lasso cover basic geometric or freehand regions. Quick Selection and Object Selection provide rapid AI-assisted isolation. For soft hair or fur edges, use Select and Mask with the Refine Edge Brush; for crisp commercial product cutouts, the Bezier Pen Tool (P) remains unmatched.',
      ),
      keyPoints: [
        BilingualText(hi: 'Shift जोड़ने, Alt घटाने और Ctrl + D चयन हटाने (Deselect) हेतु।', en: 'Hold Shift to add, Alt to subtract, and press Ctrl + D to deselect.'),
        BilingualText(hi: 'Ctrl + Shift + I से चयन उल्टा (Invert Selection) किया जाता है।', en: 'Ctrl + Shift + I inverts the active selection to isolate the background instead.'),
        BilingualText(hi: 'Feather (हल्का घुमाव) किनारों को कठोर कट जैसा दिखने से रोकता है।', en: 'Slight feathering prevents harsh jagged cutout edges during compositing.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n6',
      tag: BilingualText(hi: 'रंग सुधार', en: 'Color Grading'),
      heading: BilingualText(
        hi: '6. Adjustment Layers: Levels, Curves, Hue/Saturation',
        en: '6. Non-Destructive Adjustment Layers & Color Grading',
      ),
      content: BilingualText(
        hi: 'Image → Adjustments सीधे पिक्सेल बदलता है, जबकि Adjustments Panel से बनाई गई Adjustment Layer अलग लेयर बनकर पूरी फ़ोटो (या Clipped Layer) को सुरक्षित रूप से सुधारती है। आप कभी भी इसकी Opacity घटा सकते हैं या मास्क से केवल चुने क्षेत्र (जैसे केवल आकाश या त्वचा) का रंग ठीक कर सकते हैं।',
        en: 'Direct Image > Adjustments permanently rewrites pixels, whereas Adjustment Layers sit cleanly above your artwork as editable, maskable controls. You can tweak settings months later, dial down Opacity, or paint on the built-in mask to affect only a sky, shirt, or subject without touching the rest of the frame.',
      ),
      keyPoints: [
        BilingualText(hi: 'Levels (Ctrl + L): Shadows, Midtones और Highlights हिस्टोग्राम नियंत्रित करता है।', en: 'Levels (Ctrl + L): Balances black point, midtones, and white point across the histogram.'),
        BilingualText(hi: 'Curves (Ctrl + M): S-Curve बनाकर सटीक प्रोफेशनल कंट्रास्ट और रंग चैनल नियंत्रण देता है।', en: 'Curves (Ctrl + M): Delivers granular tonal control; a gentle S-curve adds cinematic contrast.'),
        BilingualText(hi: 'Hue/Saturation और Color Balance: रंग का टोन, गहराई और तापमान बदलने हेतु।', en: 'Hue/Saturation & Color Balance: Shifts hue, saturation, and shadow/highlight color casts.'),
        BilingualText(hi: 'Vibrance बनाम Saturation: Vibrance त्वचा टोन को सुरक्षित रखकर फीके रंग निखारता है।', en: 'Vibrance protects skin tones while boosting muted colors more naturally than Saturation.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n7',
      tag: BilingualText(hi: 'रिटचिंग', en: 'Retouching'),
      heading: BilingualText(
        hi: '7. फ़ोटो रिटचिंग और रिस्टोरेशन टूल्स',
        en: '7. Photo Retouching, Healing & Restoration Tools',
      ),
      content: BilingualText(
        hi: 'दाग-धब्बे हटाने, पुरानी फ़ोटो सुधारने या अवांछित वस्तुएँ गायब करने के लिए फ़ोटोशॉप में शक्तिशाली हीलिंग टूल्स हैं। सबसे सुरक्षित अभ्यास यह है कि हमेशा एक नई खाली लेयर पर "Sample: All Layers" (या Current & Below) सेट करके रिटचिंग करें ताकि मूल फ़ोटो सुरक्षित रहे।',
        en: 'Photoshop offers specialized brushes to remove blemishes, dust, power lines, and distractions. Best practice dictates working on a blank layer above the photo with "Sample: Current & Below" (or All Layers) enabled so retouch strokes stay completely reversible.',
      ),
      keyPoints: [
        BilingualText(hi: 'Spot Healing Brush (J): एक क्लिक में आसपास की त्वचा/टेक्सचर से स्वतः धब्बा भरता है।', en: 'Spot Healing Brush (J): Automatically samples surrounding pixels to erase spots in one dab.'),
        BilingualText(hi: 'Healing Brush: Alt + Click से स्रोत लेकर बनावट व रोशनी (Lighting) दोनों मिलाता है।', en: 'Healing Brush: Alt-click source sampling blends both texture and local illumination seamlessly.'),
        BilingualText(hi: 'Clone Stamp (S): सटीक हूबहू कॉपी (रोशनी ब्लेंड किए बिना) — कठोर ज्यामितीय किनारों हेतु।', en: 'Clone Stamp (S): Copies exact source pixels without automatic blending — ideal for edges.'),
        BilingualText(hi: 'Content-Aware Fill: चुनी गई बड़ी वस्तु को AI विश्लेषण से आसपास के बैकग्राउंड द्वारा भरता है।', en: 'Content-Aware Fill: Reconstructs backgrounds seamlessly after removing large unwanted objects.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n8',
      tag: BilingualText(hi: 'टाइपोग्राफ़ी', en: 'Typography'),
      heading: BilingualText(
        hi: '8. टाइपोग्राफ़ी, पदानुक्रम (Hierarchy) और पठनीयता',
        en: '8. Typography, Visual Hierarchy & Readability',
      ),
      content: BilingualText(
        hi: 'पोस्टर या बैनर में टाइपोग्राफ़ी केवल शब्द नहीं, बल्कि दृश्य संरचना का प्रमुख स्तंभ है। दर्शक पहले मुख्य शीर्षक (Headline), फिर उप-शीर्षक (Subheading) और अंत में मुख्य विवरण (Body) पढ़ता है। एक डिज़ाइन में सामान्यतः 2 से अधिक फ़ॉन्ट परिवार उपयोग नहीं करने चाहिए (जैसे एक Bold Sans-Serif शीर्षक के लिए और एक साफ़ Regular फ़ॉन्ट बॉडी हेतु)।',
        en: 'Typography shapes how quickly viewers scan your layout. Establish clear visual hierarchy using size, weight, and contrast: headline first, subheading second, call-to-action third, and supporting details last. Restrict most layouts to a maximum of two complementary font families to preserve brand polish.',
      ),
      keyPoints: [
        BilingualText(hi: 'Leading (लाइन ऊँचाई): पंक्तियों के बीच साँस लेने योग्य स्थान (सामान्यतः फ़ॉन्ट साइज़ का 1.2×–1.5×)।', en: 'Leading: Vertical space between text lines (typically 1.2× to 1.5× font size).'),
        BilingualText(hi: 'Tracking: पूरे शब्द/वाक्य के अक्षरों के बीच समान दूरी; Kerning: केवल दो विशिष्ट अक्षरों के बीच दूरी।', en: 'Tracking adjusts uniform spacing across a range; Kerning fine-tunes space between one letter pair.'),
        BilingualText(hi: 'पर्याप्त कंट्रास्ट (WCAG): गहरे बैकग्राउंड पर हल्का टेक्स्ट और हल्के पर गहरा टेक्स्ट रखें।', en: 'Ensure high contrast between text and imagery (use subtle dark scrims behind white text).'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n9',
      tag: BilingualText(hi: 'रंग मॉडल', en: 'Color Modes'),
      heading: BilingualText(
        hi: '9. रंग मोड: RGB बनाम CMYK और कलर प्रोफ़ाइल',
        en: '9. Color Models: RGB vs CMYK & Color Management',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर स्क्रीन, मोबाइल और टीवी प्रकाश उत्सर्जित करते हैं, इसलिए वहाँ Additive रंग मॉडल RGB (Red, Green, Blue) उपयोग होता है। कागज़ प्रकाश परावर्तित करता है, इसलिए ऑफ़सेट व डिजिटल प्रिंटिंग में Subtractive मॉडल CMYK (Cyan, Magenta, Yellow, Key/Black) प्रयुक्त होता है। RGB में अत्यंत चमकदार नियॉन रंग CMYK प्रिंट में थोड़े फीके दिख सकते हैं (Out of Gamut)।',
        en: 'Screens emit light using the additive RGB (Red, Green, Blue) model, combining all channels to produce white. Paper absorbs ink using the subtractive CMYK (Cyan, Magenta, Yellow, Key/Black) model. Because RGB holds a wider gamut, vibrant electric blues or neon greens often look duller once converted to CMYK ink.',
      ),
      keyPoints: [
        BilingualText(hi: 'डिजिटल डिज़ाइन (Web/App) हमेशा sRGB प्रोफ़ाइल में एक्सपोर्ट करें ताकि हर ब्राउज़र में रंग समान दिखें।', en: 'Export web and social graphics in sRGB so hues display consistently across phones and browsers.'),
        BilingualText(hi: 'प्रिंटिंग से पहले View → Proof Colors (Ctrl + Y) से CMYK प्रीव्यू अवश्य जाँचें।', en: 'Preview print accuracy before export using View > Proof Colors (Ctrl + Y) and Gamut Warning.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n10',
      tag: BilingualText(hi: 'रिज़ॉल्यूशन', en: 'DPI / PPI'),
      heading: BilingualText(
        hi: '10. रिज़ॉल्यूशन: PPI बनाम DPI और प्रिंट Bleed',
        en: '10. Resolution: PPI vs DPI, Print Bleed & Safe Margins',
      ),
      content: BilingualText(
        hi: 'PPI (Pixels Per Inch) डिजिटल इमेज या स्क्रीन में प्रति इंच पिक्सेल घनत्व बताता है, जबकि DPI (Dots Per Inch) प्रिंटर द्वारा कागज़ पर डाली जाने वाली स्याही की बूँदों का घनत्व दर्शाता है। 72 PPI पर बनी छोटी वेबसाइट इमेज को सीधे फ़्लायर में प्रिंट करने पर वह धुंधली आएगी। प्रोफेशनल प्रिंट हेतु 300 PPI मानक है।',
        en: 'PPI (Pixels Per Inch) describes digital image pixel density, whereas DPI (Dots Per Inch) measures physical ink droplets laid down by a printer. Printing a tiny 72 PPI web thumbnail at poster size produces blurry artifacts. Commercial print pieces require 300 PPI at final physical dimensions (large outdoor flex banners viewed from afar may use 72–150 PPI at full scale).',
      ),
      keyPoints: [
        BilingualText(hi: 'Bleed (ब्लीड): कटिंग किनारे के बाहर 3mm अतिरिक्त डिज़ाइन ताकि सफेद बॉर्डर न दिखे।', en: 'Bleed extends background art 3mm (0.125 in) past trim marks so paper cuts never leave white slivers.'),
        BilingualText(hi: 'Safe Margin: मुख्य टेक्स्ट व लोगो कटिंग किनारे से कम से कम 5mm अंदर रखें।', en: 'Safe Margin keeps critical text and logos at least 5mm inside the trim line.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n11',
      tag: BilingualText(hi: 'डिज़ाइन सिद्धांत', en: 'Design Rules'),
      heading: BilingualText(
        hi: '11. ग्राफ़िक डिज़ाइन के 5 स्वर्णिम सिद्धांत',
        en: '11. Five Core Principles of Graphic Design',
      ),
      content: BilingualText(
        hi: 'अच्छा डिज़ाइन भीड़भाड़ से नहीं बल्कि संतुलित रचना से निखरता है। Contrast मुख्य संदेश को उभारता है, Alignment तत्वों को एक अदृश्य रेखा से जोड़ता है, Proximity संबंधित सूचनाओं को पास रखती है, Repetition ब्रांड पहचान बनाती है, और White Space (खाली स्थान) आँखों को विश्राम देता है।',
        en: 'Great layouts communicate effortlessly through five universal principles: Contrast elevates the focal message, Alignment ties elements onto an invisible grid, Proximity groups related details, Repetition enforces brand consistency, and White Space (negative space) lets the eye breathe and highlights priorities.',
      ),
      keyPoints: [
        BilingualText(hi: 'Rule of Thirds: कैनवास को 3×3 ग्रिड में बाँटकर मुख्य विषय को इंटरसेक्शन बिंदु पर रखें।', en: 'Rule of Thirds places key focal subjects near 3×3 grid intersections for dynamic composition.'),
        BilingualText(hi: '60–30–10 रंग नियम: 60% मुख्य बैकग्राउंड, 30% सहायक रंग और 10% हाइलाइट/CTA रंग।', en: '60–30–10 color rule: 60% dominant base, 30% secondary support, 10% accent call-to-action.'),
      ],
    ),
    NoteSection(
      id: 'adca_8_n12',
      tag: BilingualText(hi: 'फ़ाइल व एक्सपोर्ट', en: 'Export'),
      heading: BilingualText(
        hi: '12. फ़ाइल फ़ॉर्मैट्स और प्रोफेशनल एक्सपोर्ट वर्कफ़्लो',
        en: '12. File Formats & Production Export Workflow',
      ),
      content: BilingualText(
        hi: 'काम हमेशा एडिट करने योग्य PSD (या TIFF) मास्टर फ़ाइल में सहेजें ताकि सभी लेयर्स, मास्क और फ़ॉन्ट सुरक्षित रहें। ग्राहक या इंटरनेट को भेजते समय उपयुक्त एक्सपोर्ट फ़ॉर्मैट चुनें: पारदर्शी लोगो के लिए PNG, फ़ोटोग्राफ़ी के लिए JPEG, तेज़ वेबसाइट के लिए WebP, और कमर्शियल प्रेस के लिए Print-Ready PDF।',
        en: 'Always archive an editable master PSD containing organized layers, masks, and live text. Export delivery copies strictly according to destination: JPEG for compressed photographs, PNG-24 for crisp graphics needing transparency, WebP for modern lightweight websites, and press-ready PDF (with crop marks & bleed) for commercial printing.',
      ),
      keyPoints: [
        BilingualText(hi: 'File → Export → Export As... में आकार, गुणवत्ता और sRGB कन्वर्ज़न एक साथ सेट करें।', en: 'Use File > Export > Export As... to tune resolution, compression quality, and sRGB conversion.'),
        BilingualText(hi: 'प्रिंट PDF से पहले टाइपोग्राफ़ी आउटलाइन/एम्बेड व इमेज लिंक्स की जाँच (Preflight) करें।', en: 'Always verify embedded fonts, CMYK profiles, and high-res assets before sending files to press.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'पिक्सेल (Pixel)', en: 'Pixel'),
      definition: BilingualText(hi: 'डिजिटल रास्टर इमेज की सबसे छोटी एकल रंगीन वर्ग इकाई।', en: 'The smallest addressable single-colored square unit forming a raster image.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'नॉन-डिस्ट्रक्टिव एडिटिंग', en: 'Non-Destructive Editing'),
      definition: BilingualText(hi: 'मास्क, Smart Object और Adjustment Layers द्वारा मूल पिक्सेल बदले बिना एडिट करने की विधि।', en: 'Editing method using masks, smart objects, and adjustment layers that preserves original pixel data intact.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ओपैसिटी बनाम फ़िल (Opacity vs Fill)', en: 'Opacity vs Fill'),
      definition: BilingualText(hi: 'Opacity पूरी लेयर व Layer Styles दोनों को पारदर्शी करती है, जबकि Fill केवल पिक्सेल पारदर्शी कर Styles (जैसे Stroke/Shadow) सुरक्षित रखती है।', en: 'Opacity fades both content and Layer Styles together; Fill fades layer pixels while keeping Layer Styles fully visible.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'फ़ेदरिंग (Feathering)', en: 'Feathering'),
      definition: BilingualText(hi: 'सिलेक्शन के किनारों को कोमल रूप से धुंधला करना ताकि दो चित्र स्वाभाविक रूप से मिल सकें।', en: 'Softly blurring selection boundaries so composited layers blend smoothly without harsh edges.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'गैमट (Color Gamut)', en: 'Color Gamut'),
      definition: BilingualText(hi: 'किसी रंग मॉडल (RGB या CMYK) या डिवाइस द्वारा प्रदर्शित किए जा सकने वाले रंगों की संपूर्ण सीमा।', en: 'The total range of reproducible colors supported by a device or color model like RGB or CMYK.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ब्लीड (Bleed)', en: 'Bleed'),
      definition: BilingualText(hi: 'प्रिंट डिज़ाइन में कटिंग लाइन से बाहर छोड़ा गया अतिरिक्त क्षेत्र ताकि किनारों पर सफेद पट्टी न आए।', en: 'Extra printed artwork extending past trim marks to prevent unintended white margins after cutting.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'कर्निंग (Kerning)', en: 'Kerning'),
      definition: BilingualText(hi: 'दो विशिष्ट अक्षरों (जैसे A और V) के बीच की क्षैतिज दूरी का सूक्ष्म समायोजन।', en: 'Fine-tuning horizontal space between one specific pair of adjacent characters (e.g., A and V).'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'स्मार्ट ऑब्जेक्ट (Smart Object)', en: 'Smart Object'),
      definition: BilingualText(hi: 'एक विशेष लेयर कंटेनर जो मूल छवि को सुरक्षित रखकर बार-बार आकार बदलने व फ़िल्टर एडिट करने देता है।', en: 'A protective layer container preserving source image data for lossless transforms and editable filters.'),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'RGB बनाम CMYK रंग मोड', en: 'RGB vs CMYK Color Modes'),
      headers: [
        BilingualText(hi: 'मापदंड', en: 'Criteria'),
        BilingualText(hi: 'RGB', en: 'RGB'),
        BilingualText(hi: 'CMYK', en: 'CMYK'),
      ],
      rows: [
        [
          BilingualText(hi: 'प्रकृति', en: 'Color Model'),
          BilingualText(hi: 'Additive (प्रकाश आधारित)', en: 'Additive (light-based)'),
          BilingualText(hi: 'Subtractive (स्याही आधारित)', en: 'Subtractive (ink-based)'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Best For'),
          BilingualText(hi: 'वेबसाइट, मोबाइल, वीडियो, सोशल मीडिया', en: 'Web, apps, TV, social media'),
          BilingualText(hi: 'फ़्लायर, ब्रॉशर, पैकेजिंग, किताबें', en: 'Flyers, brochures, books, packaging'),
        ],
        [
          BilingualText(hi: 'सभी रंग मिलाने पर', en: 'Full Combination'),
          BilingualText(hi: 'सफ़ेद (White)', en: 'Produces White'),
          BilingualText(hi: 'काला/गहरा भूरा (Black)', en: 'Produces dark Black/Key'),
        ],
        [
          BilingualText(hi: 'मानक रिज़ॉल्यूशन', en: 'Typical Resolution'),
          BilingualText(hi: '72–144 PPI', en: '72–144 PPI'),
          BilingualText(hi: '300 PPI', en: '300 PPI'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'मुख्य इमेज फ़ॉर्मैट्स की तुलना', en: 'Common Graphic Export Formats'),
      headers: [
        BilingualText(hi: 'फ़ॉर्मैट', en: 'Format'),
        BilingualText(hi: 'पारदर्शिता (Transparency)', en: 'Transparency'),
        BilingualText(hi: 'कम्प्रेशन', en: 'Compression'),
        BilingualText(hi: 'श्रेष्ठ उपयोग', en: 'Best Use Case'),
      ],
      rows: [
        [
          BilingualText(hi: 'PSD', en: 'PSD'),
          BilingualText(hi: 'हाँ (पूर्ण लेयर्स)', en: 'Yes (full layers)'),
          BilingualText(hi: 'Lossless', en: 'Lossless'),
          BilingualText(hi: 'मास्टर एडिटेबल प्रोजेक्ट', en: 'Editable master archive'),
        ],
        [
          BilingualText(hi: 'JPG / JPEG', en: 'JPG / JPEG'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'Lossy', en: 'Lossy'),
          BilingualText(hi: 'फ़ोटोग्राफ़ी और ईमेल/वेब', en: 'Photos & general web sharing'),
        ],
        [
          BilingualText(hi: 'PNG', en: 'PNG'),
          BilingualText(hi: 'हाँ (Alpha)', en: 'Yes (Alpha)'),
          BilingualText(hi: 'Lossless', en: 'Lossless'),
          BilingualText(hi: 'लोगो, आइकन, UI कटआउट', en: 'Logos, icons, transparent cutouts'),
        ],
        [
          BilingualText(hi: 'WebP', en: 'WebP'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
          BilingualText(hi: 'Lossy / Lossless', en: 'Lossy / Lossless'),
          BilingualText(hi: 'आधुनिक तेज़ वेबसाइट इमेज', en: 'Fast modern web delivery'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'नॉन-डिस्ट्रक्टिव फ़ोटोशॉप लेयर स्टैक', en: 'Non-Destructive Photoshop Layer Stack'),
      ascii: '''[ Top ]    +-----------------------------------+
           | [Adj] Curves / Color Grade        |  <-- Global mood
           +-----------------------------------+
           | [T]   Headline & CTA Text         |  <-- Editable vector type
           +-----------------------------------+
           | [IMG] Subject (Smart Object)+Mask |  <-- Black hides, White shows
           +-----------------------------------+
           | [BG]  Soft Gradient / Studio Wall |  <-- Safe backdrop
[ Bottom ] +-----------------------------------+''',
      caption: BilingualText(
        hi: 'प्रोफेशनल PSD में हर तत्व अलग और कभी भी एडिट करने योग्य लेयर पर रहता है।',
        en: 'Keeping adjustments, live typography, masked smart objects, and backgrounds separated allows instant future edits.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'प्रिंट डॉक्यूमेंट संरचना (Bleed, Trim और Safe Area)', en: 'Print Layout Zones: Bleed, Trim & Safe Area'),
      ascii: '''+-------------------------------------------+  <-- Bleed Edge (+3mm outside)
|  +-------------------------------------+  |  <-- Trim / Cut Line (Final size)
|  |  +-------------------------------+  |  |  <-- Safe Margin (-5mm inside)
|  |  |   HEADLINE, LOGO & KEY TEXT   |  |  |
|  |  +-------------------------------+  |  |
|  +-------------------------------------+  |
+-------------------------------------------+''',
      caption: BilingualText(
        hi: 'पृष्ठभूमि रंग हमेशा Bleed तक फैलाएं और सभी मुख्य पाठ Safe Margin के भीतर रखें।',
        en: 'Extend background visuals to the bleed line and keep all critical text inside the inner safe margin.',
      ),
    ),
  ],
  summaryPoints: [
    BilingualText(hi: 'फ़ोटोशॉप रास्टर (पिक्सेल) आधारित सॉफ्टवेयर है; लोगो और आइकन हेतु वेक्टर फ़ॉर्मैट बेहतर होते हैं।', en: 'Photoshop excels at raster pixel editing; scalable logos and icons belong in vector tools.'),
    BilingualText(hi: 'Layers, Layer Masks और Smart Objects नॉन-डिस्ट्रक्टिव एडिटिंग की नींव हैं।', en: 'Layers, masks, and smart objects enable clean, reversible non-destructive editing.'),
    BilingualText(hi: 'मास्क नियम: काला (Black) छुपाता है, सफ़ेद (White) दिखाता है, और ग्रे मिश्रित करता है।', en: 'Layer mask rule: black conceals, white reveals, and gray creates partial transparency.'),
    BilingualText(hi: 'डिजिटल स्क्रीन के लिए RGB (72 PPI, sRGB) और प्रिंट के लिए CMYK (300 PPI, 3mm Bleed) चुनें।', en: 'Use RGB (sRGB) for screens and CMYK (300 PPI with bleed) for commercial printing.'),
    BilingualText(hi: 'Retouching हमेशा खाली नई लेयर पर "Sample: Current & Below" रखकर करें।', en: 'Retouch on a blank layer set to Sample: Current & Below to protect the source photograph.'),
    BilingualText(hi: 'स्पष्ट दृश्य पदानुक्रम (Hierarchy) के लिए अधिकतम 2 संगत फ़ॉन्ट परिवार और अच्छा कंट्रास्ट रखें।', en: 'Build clear visual hierarchy with high contrast and no more than two font families.'),
    BilingualText(hi: 'मास्टर कार्य हमेशा लेयर्ड PSD में सुरक्षित रखें और उपयोगानुसार PNG, JPG, WebP या PDF में एक्सपोर्ट करें।', en: 'Archive master files as layered PSDs and export optimized PNG, JPG, WebP, or print PDF copies.'),
  ],
  shortcuts: [
    'V: Move Tool | M: Marquee Selection | L: Lasso Tool',
    'W: Object / Quick Selection / Magic Wand | P: Pen Tool',
    'B: Brush Tool | J: Spot Healing Brush | S: Clone Stamp',
    'Ctrl + T: Free Transform | Ctrl + J: Duplicate Layer / Selection',
    'Ctrl + G: Group Layers | Ctrl + Alt + G: Create Clipping Mask',
    'Ctrl + L: Levels | Ctrl + M: Curves | Ctrl + U: Hue/Saturation',
    'Ctrl + D: Deselect | Ctrl + Shift + I: Invert Selection',
    'Ctrl + Z: Undo / Redo Step | D: Default B/W | X: Swap Colors',
    'Ctrl + Y: Toggle CMYK Proof Colors | Ctrl + R: Toggle Rulers',
  ],
  practicals: [
    PracticalTask(
      id: 'adca_8_p1',
      title: BilingualText(hi: 'इंस्टाग्राम कोर्स प्रमोशन पोस्टर डिज़ाइन', en: 'Design a Social Media Course Promo Poster'),
      objective: BilingualText(hi: 'लेयर मास्क, टाइपोग्राफ़ी पदानुक्रम और Adjustment Layers से पेशेवर क्रिएटिव बनाना।', en: 'Build a balanced 1080×1080 RGB promo creative using masks, hierarchy, and adjustment layers.'),
      toolName: 'Adobe Photoshop / Photopea',
      duration: '40 min',
      steps: [
        BilingualText(hi: '1080 × 1080 px, 72 PPI, RGB (sRGB) का नया कैनवास बनाएँ।', en: 'Create a 1080 × 1080 px, 72 PPI, RGB (sRGB) canvas with 60px guide margins.'),
        BilingualText(hi: 'मुख्य विषय का बैकग्राउंड Select and Mask से हटाकर उसे Smart Object के रूप में रखें।', en: 'Cut out the subject cleanly using Select and Mask, keeping it as a non-destructive Smart Object.'),
        BilingualText(hi: 'ग्रेडिएंट बैकग्राउंड, बोल्ड शीर्षक, उप-शीर्षक और स्पष्ट CTA बटन (Enroll Now) जोड़ें।', en: 'Add a modern gradient backdrop, clear headline, subheading, and high-contrast CTA button.'),
        BilingualText(hi: 'Curves और Hue/Saturation Adjustment Layers से समग्र रंग संतुलन ठीक करें और PNG/JPG में एक्सपोर्ट करें।', en: 'Unify mood using Curves and Vibrance adjustment layers, then export master PSD + web JPG.'),
      ],
      expectedOutput: BilingualText(
        hi: 'नामित लेयर समूहों वाली PSD फ़ाइल और उच्च-स्पष्टता वाला 1080×1080 JPG/PNG पोस्टर।',
        en: 'Cleanly organized layered PSD archive plus sharp 1080×1080 JPG/PNG export ready for social media.',
      ),
    ),
    PracticalTask(
      id: 'adca_8_p2',
      title: BilingualText(hi: 'पोर्ट्रेट रिटचिंग और डबल एक्सपोज़र कम्पोज़िट', en: 'Portrait Retouching & Product Cutout Cleanup'),
      objective: BilingualText(hi: 'बिना मूल पिक्सेल बदले Spot Healing, Clone Stamp और Layer Mask द्वारा फ़ोटो सुधारना।', en: 'Clean blemishes and refine shadows non-destructively using a dedicated retouch layer.'),
      toolName: 'Adobe Photoshop',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'मूल फ़ोटो लेयर के ऊपर खाली Retouch लेयर जोड़ें और Spot Healing को Current & Below पर सेट करें।', en: 'Add a blank layer labeled Retouch above the photo and enable Sample: Current & Below.'),
        BilingualText(hi: 'हल्के दाग-धब्बे और धूल के कण सावधानीपूर्वक हटाएँ, स्वाभाविक त्वचा बनावट बनाए रखें।', en: 'Remove distractions carefully while keeping natural skin texture intact.'),
        BilingualText(hi: 'Before/After तुलना के लिए Retouch लेयर की आँख (Visibility) चालू/बंद करके जाँचें।', en: 'Toggle the Retouch layer eye icon to compare before and after results.'),
      ],
      expectedOutput: BilingualText(
        hi: 'स्वाभाविक रूप से सुधरी हुई पोर्ट्रेट छवि और संरक्षित मूल बैकग्राउंड लेयर।',
        en: 'Naturally retouched portrait with preserved original source layer for client comparison.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr8',
      title: BilingualText(hi: 'पूर्ण ब्रांड प्रमोशन किट (प्रिंट + डिजिटल पैक)', en: 'Complete Brand Campaign Kit (Print + Digital)'),
      summary: BilingualText(
        hi: 'एक ही ब्रांड थीम में प्रिंट फ़्लायर (A4, CMYK, 300 PPI), यूट्यूब थंबनेल और 3 इंस्टाग्राम पोस्ट तैयार करें।',
        en: 'Deliver a cohesive visual campaign including an A4 print flyer (CMYK, 300 PPI), YouTube thumbnail, and 3 Instagram posts.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '5 Hours',
      technologies: ['Adobe Photoshop', 'Typography', 'RGB/CMYK', 'Non-Destructive Masking'],
      deliverables: [
        BilingualText(hi: 'A4 CMYK 300 PPI प्रिंट-रेडी PDF (3mm Bleed सहित)।', en: 'Print-ready A4 CMYK 300 PPI PDF including 3mm bleed and crop marks.'),
        BilingualText(hi: '1280×720 YouTube थंबनेल व 3× 1080×1080 सोशल पोस्ट (WebP/JPG)।', en: '1280×720 thumbnail plus 3 matching 1080×1080 social creatives exported in sRGB.'),
        BilingualText(hi: 'सफाई से समूहबद्ध मास्टर PSD फ़ाइलें।', en: 'Cleanly grouped master PSD files with labeled folders and non-destructive masks.'),
      ],
      steps: [
        BilingualText(hi: '60–30–10 रंग पैलेट और 2 फ़ॉन्ट परिवार तय करें।', en: 'Define a consistent 60–30–10 color palette and two-font brand pairing.'),
        BilingualText(hi: 'प्रिंट फ़्लायर में गाइड्स और Safe Margins लगाकर लेआउट बनाएँ।', en: 'Build the A4 print flyer first with explicit bleed, trim, and safe margin guides.'),
        BilingualText(hi: 'ब्रांड स्टाइल को डिजिटल कैनवास आकारों के लिए अनुकूलित करें।', en: 'Adapt the visual identity cleanly across landscape thumbnail and square social formats.'),
      ],
    ),
    ProjectTask(
      id: 'adca_pr8_2',
      title: BilingualText(hi: 'ई-कॉमर्स प्रोडक्ट बैनर और शैडो कम्पोज़िशन', en: 'E-Commerce Product Cutout & Shadow Studio Banner'),
      summary: BilingualText(
        hi: 'Pen Tool से उत्पाद कटआउट, यथार्थवादी कॉन्टैक्ट शैडो और वेब-ऑप्टिमाइज़्ड हीरो बैनर डिज़ाइन।',
        en: 'Cut out a commercial product with the Pen Tool, craft realistic contact shadows, and publish a crisp hero banner.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '3 Hours',
      technologies: ['Pen Tool', 'Clipping Masks', 'Blend Modes', 'WebP Export'],
      deliverables: [
        BilingualText(hi: 'पारदर्शी बैकग्राउंड वाला PNG प्रोडक्ट कटआउट।', en: 'Clean transparent PNG product cutout with crisp edges.'),
        BilingualText(hi: '1920×600 वेबसाइट हीरो बैनर (WebP + PSD)।', en: '1920×600 responsive hero banner exported as lightweight WebP plus master PSD.'),
      ],
      steps: [
        BilingualText(hi: 'Pen Tool से उत्पाद के चारों ओर सटीक पाथ खींचकर उसे सिलेक्शन/मास्क में बदलें।', en: 'Trace clean anchor paths with the Pen Tool and convert the path into a refined layer mask.'),
        BilingualText(hi: 'Multiply मोड में कोमल कॉन्टैक्ट और ड्रॉप शैडो पेंट करें।', en: 'Paint subtle multi-layer contact and cast shadows using Multiply blend mode.'),
        BilingualText(hi: 'Export As से 200KB के भीतर उच्च-गुणवत्ता WebP एक्सपोर्ट करें।', en: 'Optimize final WebP export under 200KB for fast web page loading.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'किसी प्रिंट डिज़ाइन का रंग स्क्रीन पर चमकदार पर प्रिंट होने पर फीका क्यों दिखता है?', en: 'Why can vibrant colors look bright on screen yet duller after commercial printing?'),
      answer: BilingualText(hi: 'स्क्रीन प्रकाश उत्सर्जित करने वाले RGB मॉडल का उपयोग करती है जिसका रंग दायरा (Gamut) व्यापक होता है, जबकि प्रिंटिंग स्याही वाले CMYK मॉडल में कुछ नियॉन रंग मुद्रित नहीं हो पाते। इसलिए पहले View → Proof Colors (Ctrl + Y) से जाँचना आवश्यक है।', en: 'Monitors use light-emitting RGB with a wider color gamut, while printers use reflective CMYK inks that cannot reproduce intense neon RGB hues. Always preview with Ctrl + Y (Proof Colors) before sending files to print.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'आप PNG और JPG में से किस फ़ॉर्मैट को पारदर्शी बैकग्राउंड वाले लोगो के लिए चुनेंगे और क्यों?', en: 'Between PNG and JPG, which format should you export for a logo needing transparency, and why?'),
      answer: BilingualText(hi: 'PNG (24-bit) चुनना चाहिए क्योंकि यह Alpha पारदर्शिता और Lossless कम्प्रेशन का समर्थन करता है जिससे किनारे एकदम स्पष्ट रहते हैं; JPG पारदर्शिता समर्थन नहीं करता और टेक्स्ट/किनारों पर कम्प्रेशन आर्टिफ़ैक्ट बना देता है।', en: 'Export PNG because it supports lossless compression and alpha-channel transparency with sharp vector-like edges. JPEG discards transparency and introduces compression artifacts around sharp text and logos.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'Layer Mask का उपयोग Eraser Tool से बेहतर क्यों माना जाता है?', en: 'Why is using a Layer Mask preferred over the Eraser Tool in professional work?'),
      answer: BilingualText(hi: 'Eraser पिक्सेल स्थायी रूप से मिटा देता है जिन्हें बाद में वापस लाना कठिन है। Layer Mask नॉन-डिस्ट्रक्टिव है — काले से छुपाया गया कोई भी हिस्सा सफ़ेद रंग से पेंट करके तुरंत वापस लाया जा सकता है।', en: 'The Eraser permanently destroys pixel data, making revisions painful. A Layer Mask is non-destructive: anything hidden by painting black can be restored at any time by painting white.'),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'adca_8_q1',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एडोब फ़ोटोशॉप मुख्य रूप से किस प्रकार के ग्राफ़िक्स का संपादन करता है?', en: 'Adobe Photoshop primarily edits which type of graphics?'),
      options: [
        BilingualText(hi: 'केवल 3D CAD मॉडल', en: 'Only 3D CAD models'),
        BilingualText(hi: 'रास्टर (पिक्सेल-आधारित) ग्राफ़िक्स', en: 'Raster (pixel-based) graphics'),
        BilingualText(hi: 'ऑडियो वेवफ़ॉर्म', en: 'Audio waveforms'),
        BilingualText(hi: 'स्प्रेडशीट फ़ॉर्मूले', en: 'Spreadsheet formulas'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'फ़ोटोशॉप पिक्सेल ग्रिड पर आधारित रास्टर इमेज एडिटिंग हेतु उद्योग मानक है।', en: 'Photoshop is the industry-standard raster image editor built around pixel grids.'),
    ),
    ExamQuestion(
      id: 'adca_8_q2',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कमर्शियल प्रिंटिंग (फ़्लायर, ब्रॉशर) के लिए मानक रंग मोड और रिज़ॉल्यूशन क्या है?', en: 'What are the standard color mode and resolution for commercial printing?'),
      options: [
        BilingualText(hi: 'RGB और 72 PPI', en: 'RGB and 72 PPI'),
        BilingualText(hi: 'CMYK और 300 PPI', en: 'CMYK and 300 PPI'),
        BilingualText(hi: 'Indexed और 150 PPI', en: 'Indexed and 150 PPI'),
        BilingualText(hi: 'Grayscale और 72 PPI', en: 'Grayscale and 72 PPI'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'प्रिंटर स्याही CMYK में काम करती है और स्पष्ट प्रिंट गुणवत्ता हेतु 300 PPI आवश्यक है।', en: 'Commercial presses use CMYK inks and 300 PPI for crisp printed detail.'),
    ),
    ExamQuestion(
      id: 'adca_8_q3',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Layer Mask पर काले रंग (Black) से पेंट करने पर क्या होता है?', en: 'What happens when you paint with pure black on a Layer Mask?'),
      options: [
        BilingualText(hi: 'लेयर पर स्थायी काला धब्बा बन जाता है', en: 'It paints permanent black ink onto the photo'),
        BilingualText(hi: 'संबंधित क्षेत्र छुप (Hide) जाता है', en: 'The corresponding area becomes hidden'),
        BilingualText(hi: 'फ़ोटो का कंट्रास्ट बढ़ जाता है', en: 'It increases photo contrast'),
        BilingualText(hi: 'लेयर डिलीट हो जाती है', en: 'It deletes the entire layer'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'मास्क का मूल सिद्धांत: काला छुपाता है (conceals), सफ़ेद दिखाता है (reveals)।', en: 'Black conceals and white reveals pixels non-destructively on a Layer Mask.'),
    ),
    ExamQuestion(
      id: 'adca_8_q4',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में Free Transform सक्रिय करने का शॉर्टकट क्या है?', en: 'Which shortcut activates Free Transform in Photoshop?'),
      options: [
        BilingualText(hi: 'Ctrl + G', en: 'Ctrl + G'),
        BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Ctrl + T से आकार बदलने, घुमाने व विकृत करने वाला Free Transform खुलता है।', en: 'Ctrl + T toggles Free Transform for scaling and rotating layers.'),
    ),
    ExamQuestion(
      id: 'adca_8_q5',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सफ़ेद कागज़ पर स्कैन किए हस्ताक्षर का बैकग्राउंड तुरंत पारदर्शी बनाने हेतु कौन-सा Blend Mode सर्वश्रेष्ठ है?', en: 'Which Blend Mode drops out a pure white background on a scanned signature instantly?'),
      options: [
        BilingualText(hi: 'Screen', en: 'Screen'),
        BilingualText(hi: 'Multiply', en: 'Multiply'),
        BilingualText(hi: 'Lighten', en: 'Lighten'),
        BilingualText(hi: 'Color Dodge', en: 'Color Dodge'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Multiply शुद्ध सफ़ेद को अदृश्य कर देता है और गहरे पिक्सेल (स्याही) बनाए रखता है।', en: 'Multiply turns pure white neutral/transparent while preserving dark ink strokes.'),
    ),
    ExamQuestion(
      id: 'adca_8_q6',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा फ़ॉर्मैट अनंत स्केलिंग (infinite scaling) पर भी धुंधला नहीं होता?', en: 'Which graphic format scales infinitely without losing sharpness?'),
      options: [
        BilingualText(hi: 'JPG', en: 'JPG'),
        BilingualText(hi: 'PNG', en: 'PNG'),
        BilingualText(hi: 'SVG (वेक्टर)', en: 'SVG (Vector)'),
        BilingualText(hi: 'BMP', en: 'BMP'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'SVG गणितीय समीकरणों पर आधारित वेक्टर फ़ॉर्मैट है।', en: 'SVG stores mathematical vector paths rather than fixed pixel grids.'),
    ),
    ExamQuestion(
      id: 'adca_8_q7',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सिलेक्शन को हटाने (Deselect) का कीबोर्ड शॉर्टकट कौन-सा है?', en: 'What is the keyboard shortcut to deselect an active selection in Photoshop?'),
      options: [
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Ctrl + D सक्रिय सिलेक्शन सीमा (marching ants) हटाता है।', en: 'Ctrl + D clears active marching-ants selections.'),
    ),
    ExamQuestion(
      id: 'adca_8_q8',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी ऊपरी इमेज को निचली टेक्स्ट या शेप की सीमा में बंद करने हेतु क्या उपयोग करते हैं?', en: 'What confines an upper image strictly within the shape of a text layer below it?'),
      options: [
        BilingualText(hi: 'Clipping Mask (Ctrl + Alt + G)', en: 'Clipping Mask (Ctrl + Alt + G)'),
        BilingualText(hi: 'Gaussian Blur', en: 'Gaussian Blur'),
        BilingualText(hi: 'Flatten Image', en: 'Flatten Image'),
        BilingualText(hi: 'Magic Eraser', en: 'Magic Eraser'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Clipping Mask ऊपरी लेयर की दृश्यता निचली बेस लेयर के आकार तक सीमित रखता है।', en: 'A Clipping Mask uses the transparency of the base layer to mask layers clipped above it.'),
    ),
    ExamQuestion(
      id: 'adca_8_q9',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में त्वचा के छोटे धब्बे हटाने हेतु आसपास की रोशनी व टेक्सचर मिलाने वाला टूल कौन-सा है?', en: 'Which tool removes blemishes while blending surrounding texture and lighting?'),
      options: [
        BilingualText(hi: 'Crop Tool', en: 'Crop Tool'),
        BilingualText(hi: 'Spot Healing Brush', en: 'Spot Healing Brush'),
        BilingualText(hi: 'Paint Bucket', en: 'Paint Bucket'),
        BilingualText(hi: 'Rectangular Marquee', en: 'Rectangular Marquee'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Spot Healing Brush आसपास के पिक्सेल देखकर सहज रूप से धब्बा हटाता है।', en: 'Spot Healing Brush automatically samples surrounding texture and illumination.'),
    ),
    ExamQuestion(
      id: 'adca_8_q10',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'प्रिंट डॉक्यूमेंट में कटिंग किनारे के बाहर अतिरिक्त 3mm डिज़ाइन क्षेत्र क्या कहलाता है?', en: 'What is the extra 3mm area extending beyond the cut line of a print layout called?'),
      options: [
        BilingualText(hi: 'Kerning', en: 'Kerning'),
        BilingualText(hi: 'Bleed', en: 'Bleed'),
        BilingualText(hi: 'Tracking', en: 'Tracking'),
        BilingualText(hi: 'Feather', en: 'Feather'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Bleed कटिंग में हल्के खिसकाव के बावजूद सफेद किनारा दिखने से रोकता है।', en: 'Bleed safeguards full-bleed prints against tiny mechanical guillotine shifts.'),
    ),
    ExamQuestion(
      id: 'adca_8_q11',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सिर्फ दो विशिष्ट अक्षरों (जैसे A और V) के बीच की दूरी समायोजित करना क्या कहलाता है?', en: 'Adjusting the horizontal spacing between a single specific pair of letters is called:'),
      options: [
        BilingualText(hi: 'Leading', en: 'Leading'),
        BilingualText(hi: 'Kerning', en: 'Kerning'),
        BilingualText(hi: 'Padding', en: 'Padding'),
        BilingualText(hi: 'Bleed', en: 'Bleed'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Kerning एक अक्षर जोड़ी, Tracking पूरे शब्द/पैराग्राफ़ और Leading पंक्तियों के बीच की दूरी बदलता है।', en: 'Kerning tunes one letter pair, tracking tunes a range, and leading tunes line height.'),
    ),
    ExamQuestion(
      id: 'adca_8_q12',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में चयनित हिस्से की नई डुप्लिकेट लेयर बनाने का शॉर्टकट क्या है?', en: 'Which shortcut copies the active layer or selection onto a brand new layer?'),
      options: [
        BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
        BilingualText(hi: 'Ctrl + M', en: 'Ctrl + M'),
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
        BilingualText(hi: 'Ctrl + Y', en: 'Ctrl + Y'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Ctrl + J (Layer Via Copy) तुरंत डुप्लिकेट लेयर तैयार करता है।', en: 'Ctrl + J executes Layer via Copy instantly.'),
    ),
    ExamQuestion(
      id: 'adca_8_q13',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा टूल उत्पाद के कठोर ज्यामितीय कटआउट के लिए सबसे सटीक पाथ बनाता है?', en: 'Which tool produces the most precise paths for hard-edged commercial product cutouts?'),
      options: [
        BilingualText(hi: 'Magic Wand', en: 'Magic Wand'),
        BilingualText(hi: 'Pen Tool (P)', en: 'Pen Tool (P)'),
        BilingualText(hi: 'Smudge Tool', en: 'Smudge Tool'),
        BilingualText(hi: 'Dodge Tool', en: 'Dodge Tool'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Pen Tool बेज़ियर कर्व और एंकर पॉइंट्स से एकदम सटीक किनारा बनाता है।', en: 'The Pen Tool builds editable Bezier paths ideal for crisp product edges.'),
    ),
    ExamQuestion(
      id: 'adca_8_q14',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'फ़ोटो के हाइलाइट्स, मिडटोन्स और शैडोज़ को बारीक S-Curve द्वारा कौन-सा एडजस्टमेंट नियंत्रित करता है?', en: 'Which adjustment provides granular tonal control using an S-curve graph?'),
      options: [
        BilingualText(hi: 'Curves (Ctrl + M)', en: 'Curves (Ctrl + M)'),
        BilingualText(hi: 'Invert', en: 'Invert'),
        BilingualText(hi: 'Threshold', en: 'Threshold'),
        BilingualText(hi: 'Posterize', en: 'Posterize'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Curves में हल्का S-Curve फ़ोटो में पेशेवर कंट्रास्ट जोड़ता है।', en: 'Curves gives multi-point tonal shaping across shadows, midtones, and highlights.'),
    ),
    ExamQuestion(
      id: 'adca_8_q15',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'छवि का आकार बार-बार बड़ा-छोटा करने पर भी उसकी गुणवत्ता किस सुविधा से सुरक्षित रहती है?', en: 'Which Photoshop feature preserves original image quality during repeated resizing?'),
      options: [
        BilingualText(hi: 'Flatten Image', en: 'Flatten Image'),
        BilingualText(hi: 'Smart Object', en: 'Smart Object'),
        BilingualText(hi: 'Rasterize Layer', en: 'Rasterize Layer'),
        BilingualText(hi: 'Merge Down', en: 'Merge Down'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Smart Object मूल रिज़ॉल्यूशन को अपने भीतर सुरक्षित रखता है।', en: 'Smart Objects retain embedded original pixel resolution across repeated transforms.'),
    ),
    ExamQuestion(
      id: 'adca_8_q16',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'वेब और सोशल मीडिया के लिए किस रंग प्रोफ़ाइल में एक्सपोर्ट करना सर्वोत्तम है?', en: 'Which color profile is recommended when exporting images for websites and social media?'),
      options: [
        BilingualText(hi: 'ProPhoto CMYK', en: 'ProPhoto CMYK'),
        BilingualText(hi: 'sRGB', en: 'sRGB'),
        BilingualText(hi: 'FOGRA39', en: 'FOGRA39'),
        BilingualText(hi: 'LAB Ink', en: 'LAB Ink'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'sRGB लगभग सभी वेब ब्राउज़र और मोबाइल स्क्रीन द्वारा समान रूप से रेंडर किया जाता है।', en: 'sRGB guarantees consistent rendering across web browsers and consumer displays.'),
    ),
    ExamQuestion(
      id: 'adca_8_q17',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'काला बैकग्राउंड हटाकर चमक (glow/light flare) मिलाने हेतु कौन-सा Blend Mode प्रयुक्त होता है?', en: 'Which Blend Mode hides pure black to blend glows and light flares cleanly?'),
      options: [
        BilingualText(hi: 'Multiply', en: 'Multiply'),
        BilingualText(hi: 'Screen', en: 'Screen'),
        BilingualText(hi: 'Darken', en: 'Darken'),
        BilingualText(hi: 'Subtract', en: 'Subtract'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Screen शुद्ध काले को अदृश्य करके उजले प्रकाश को जोड़ता है।', en: 'Screen turns pure black transparent, leaving bright light streaks intact.'),
    ),
    ExamQuestion(
      id: 'adca_8_q18',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में चयन को उल्टा (Invert Selection) करने का शॉर्टकट क्या है?', en: 'Which shortcut inverts the currently active selection in Photoshop?'),
      options: [
        BilingualText(hi: 'Ctrl + Shift + I', en: 'Ctrl + Shift + I'),
        BilingualText(hi: 'Ctrl + Alt + Z', en: 'Ctrl + Alt + Z'),
        BilingualText(hi: 'Ctrl + Shift + S', en: 'Ctrl + Shift + S'),
        BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Ctrl + Shift + I चुने गए विषय की बजाय बैकग्राउंड चुनने हेतु त्वरित तरीका है।', en: 'Ctrl + Shift + I swaps selected and unselected canvas areas.'),
    ),
    ExamQuestion(
      id: 'adca_8_q19',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '60–30–10 रंग नियम में 10% हिस्सा किसके लिए रखा जाता है?', en: 'In the 60–30–10 color rule, the 10% portion is reserved for:'),
      options: [
        BilingualText(hi: 'मुख्य पृष्ठभूमि', en: 'Main background canvas'),
        BilingualText(hi: 'एक्सेंट या कॉल-टू-एक्शन (CTA) हाइलाइट', en: 'Accent or call-to-action highlights'),
        BilingualText(hi: 'केवल वॉटरमार्क', en: 'Only watermarks'),
        BilingualText(hi: 'फ़ोटो बॉर्डर', en: 'Outer photo bleed'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '10% चमकीला एक्सेंट रंग दर्शक की नज़र सीधे CTA बटन या ऑफर पर खींचता है।', en: 'The 10% accent draws viewer focus cleanly to buttons, prices, or key badges.'),
    ),
    ExamQuestion(
      id: 'adca_8_q20',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'त्वचा टोन को अधिक संतुलित रखते हुए फीके रंग निखारने वाला नियंत्रण कौन-सा है?', en: 'Which slider boosts muted colors while protecting skin tones from oversaturation?'),
      options: [
        BilingualText(hi: 'Threshold', en: 'Threshold'),
        BilingualText(hi: 'Vibrance', en: 'Vibrance'),
        BilingualText(hi: 'Posterize', en: 'Posterize'),
        BilingualText(hi: 'Noise', en: 'Noise'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Vibrance पहले से संतृप्त रंगों व त्वचा को बचाते हुए हल्के रंग बढ़ाता है।', en: 'Vibrance selectively raises less-saturated colors and safeguards skin hues.'),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'adca_8_fb1',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'फ़ोटोशॉप की मूल एडिट करने योग्य प्रोजेक्ट फ़ाइल का एक्सटेंशन .______ है।', en: 'The native editable Photoshop document extension is .______.'),
      acceptedAnswers: ['psd'],
      explanation: BilingualText(hi: 'PSD (Photoshop Document) सभी लेयर्स, मास्क और फ़ॉन्ट सहेजता है।', en: 'PSD preserves layers, masks, smart objects, and editable text.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb2',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'PPI का पूर्ण रूप Pixels Per ______ है।', en: 'PPI stands for Pixels Per ______.'),
      acceptedAnswers: ['inch'],
      explanation: BilingualText(hi: 'PPI डिजिटल प्रति इंच पिक्सेल घनत्व मापता है।', en: 'PPI measures digital pixel density per linear inch.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb3',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'लेयर मास्क पर ______ रंग से पेंट करने पर छुपे हुए पिक्सेल वापस दिखने लगते हैं।', en: 'Painting with ______ on a Layer Mask reveals hidden pixels.'),
      acceptedAnswers: ['white'],
      explanation: BilingualText(hi: 'सफ़ेद रंग दिखाता है (reveals) और काला रंग छुपाता है (conceals)।', en: 'White reveals content while black conceals it on a mask.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb4',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'CMYK में "K" का अर्थ Key या ______ स्याही होता है।', en: 'In CMYK printing, "K" represents Key (______) ink.'),
      acceptedAnswers: ['black'],
      explanation: BilingualText(hi: 'C=Cyan, M=Magenta, Y=Yellow, K=Key (Black)।', en: 'K stands for Key plate, which carries pure Black ink.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb5',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'पंक्तियों के बीच की ऊर्ध्वाधर दूरी (line height) को ______ कहते हैं।', en: 'Vertical spacing between lines of typography is called ______.'),
      acceptedAnswers: ['leading'],
      explanation: BilingualText(hi: 'Leading पाठ को साफ़ व पठनीय बनाती है।', en: 'Leading controls line-to-line vertical breathing room.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb6',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Alt + Click से स्रोत लेकर हूबहू पिक्सेल कॉपी करने वाला टूल ______ Stamp है।', en: 'The tool that copies exact sampled pixels without blending is the ______ Stamp tool.'),
      acceptedAnswers: ['clone'],
      explanation: BilingualText(hi: 'Clone Stamp (S) सीधे स्रोत पिक्सेल कॉपी करता है।', en: 'Clone Stamp copies pixels verbatim from an Alt-clicked source point.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb7',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में चयनित लेयरों को एक फ़ोल्डर समूह में रखने का शॉर्टकट Ctrl + ______ है।', en: 'To organize selected layers into a folder group, press Ctrl + ______.'),
      acceptedAnswers: ['g'],
      explanation: BilingualText(hi: 'Ctrl + G एक नया लेयर ग्रुप बनाता है।', en: 'Ctrl + G wraps selected layers into a neat folder group.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb8',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'डिजिटल रंग मोड ______ में लाल, हरा और नीला प्रकाश मिलकर सफ़ेद रंग बनाते हैं।', en: 'In the additive ______ color model, red, green, and blue light combine to make white.'),
      acceptedAnswers: ['rgb'],
      explanation: BilingualText(hi: 'RGB स्क्रीन एवं डिजिटल डिस्प्ले का मानक रंग मॉडल है।', en: 'RGB is the standard light-emitting display color space.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb9',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Foreground और Background रंगों को तुरंत आपस में बदलने के लिए ______ कुंजी दबाएँ।', en: 'Press the ______ key to swap foreground and background swatches instantly.'),
      acceptedAnswers: ['x'],
      explanation: BilingualText(hi: 'X कुंजी काले व सफ़ेद के बीच मास्क एडिटिंग अत्यंत तेज़ करती है।', en: 'Pressing X toggles swatches seamlessly while painting Layer Masks.'),
    ),
    ExamQuestion(
      id: 'adca_8_fb10',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'फ़ोटोशॉप में Levels संवाद बॉक्स खोलने का शॉर्टकट Ctrl + ______ है।', en: 'The keyboard shortcut to open Levels adjustments is Ctrl + ______.'),
      acceptedAnswers: ['l'],
      explanation: BilingualText(hi: 'Ctrl + L Levels और Ctrl + M Curves खोलता है।', en: 'Ctrl + L opens Levels; Ctrl + M opens Curves.'),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'adca_8_tf1',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'JPEG फ़ॉर्मैट पारदर्शी (transparent) बैकग्राउंड को सुरक्षित रखता है।', en: 'The JPEG format supports transparent backgrounds.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'JPEG पारदर्शिता समर्थन नहीं करता; इसके लिए PNG या WebP उपयोग करें।', en: 'JPEG fills transparent areas with a solid color; use PNG or WebP instead.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf2',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'वेक्टर ग्राफ़िक्स को किसी भी आकार तक बड़ा करने पर वे पिक्सेलेटेड नहीं होते।', en: 'Vector graphics can be scaled to billboard size without pixelation.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'वेक्टर आकृतियाँ गणितीय समीकरणों से रेंडर होती हैं।', en: 'Mathematical paths re-render sharply at any physical output size.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf3',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Eraser Tool को नॉन-डिस्ट्रक्टिव एडिटिंग का सर्वोत्तम उदाहरण माना जाता है।', en: 'The Eraser Tool is the best example of non-destructive editing.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Eraser स्थायी रूप से पिक्सेल मिटाता है; Layer Mask नॉन-डिस्ट्रक्टिव होता है।', en: 'Erasing permanently discards pixel data; Layer Masks provide non-destructive control.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf4',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '72 PPI वाली छोटी वेब इमेज व्यावसायिक A4 प्रिंट फ़्लायर के लिए पर्याप्त स्पष्ट होती है।', en: 'A small 72 PPI web image is sharp enough for high-quality A4 commercial print.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'उच्च-गुणवत्ता प्रिंटिंग हेतु 300 PPI मानक रिज़ॉल्यूशन आवश्यक है।', en: 'Commercial A4 print materials require 300 PPI at final dimensions.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf5',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Fill कम करने पर भी लेयर के Outer Glow या Stroke जैसे Layer Styles पूरे दृश्य रहते हैं।', en: 'Lowering a layer\'s Fill keeps Layer Styles like Stroke or Drop Shadow fully visible.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Opacity पूरी लेयर व स्टाइल को फीका करती है, जबकि Fill केवल अंदरूनी पिक्सेल प्रभावित करता है।', en: 'Fill modifies only layer pixels while leaving applied Layer Styles intact.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf6',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक ही पोस्टर में 6–7 अलग-अलग फ़ॉन्ट परिवार उपयोग करने से डिज़ाइन पेशेवर दिखता है।', en: 'Mixing 6 to 7 unrelated font families on one flyer improves visual professionalism.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'अधिकतम 2 संगत फ़ॉन्ट परिवार पठनीयता और ब्रांड संतुलन बनाए रखते हैं।', en: 'Professional layouts normally stick to at most two complementary font families.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf7',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Ctrl + Y (Proof Colors) प्रिंटिंग से पहले CMYK रंग बदलाव का पूर्वावलोकन देता है।', en: 'Ctrl + Y (Proof Colors) previews how an RGB design shifts under CMYK printing.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Proof Colors आउट-ऑफ़-गैमट रंगों की पहचान पहले ही कर लेता है।', en: 'Soft proofing reveals duller ink equivalents prior to commercial print.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf8',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Tracking केवल दो अक्षरों के बीच की दूरी बदलता है, जबकि Kerning पूरे वाक्य की।', en: 'Tracking adjusts space between one letter pair while Kerning adjusts entire paragraphs.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'यह कथन उल्टा है: Kerning दो अक्षरों के बीच और Tracking पूरे चयनित पाठ के बीच दूरी बदलता है।', en: 'The definitions are reversed: Kerning tunes one pair, Tracking tunes a full selection.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf9',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Adjustment Layer में स्वतः एक बिल्ट-इन Layer Mask जुड़ा होता है।', en: 'Every Photoshop Adjustment Layer includes a built-in Layer Mask by default.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'इसी मास्क से आप रंग सुधार को केवल चुने हुए भाग (जैसे आकाश) तक सीमित रख सकते हैं।', en: 'You can paint black on that mask to hide color grading from specific areas.'),
    ),
    ExamQuestion(
      id: 'adca_8_tf10',
      courseId: 'adca',
      chapterId: 'adca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'मास्टर फ़ोटोशॉप प्रोजेक्ट फ़ाइल को केवल JPG में सहेजकर रखना सर्वोत्तम है।', en: 'It is best practice to save your master editable project solely as a flattened JPG.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'JPG सभी लेयर्स को मर्ज कर देता है; एडिटेबल मास्टर हमेशा PSD में रखें।', en: 'Flattened JPGs destroy layers and masks; always retain a master PSD file.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'रास्टर और वेक्टर ग्राफ़िक्स में दो मुख्य अंतर लिखिए।', en: 'Write two key differences between raster and vector graphics.'),
      answer: BilingualText(hi: '1. रास्टर पिक्सेल ग्रिड से बनता है व ज़ूम करने पर धुंधला होता है; वेक्टर गणितीय पथों से बनता है व कभी धुंधला नहीं होता। 2. रास्टर फ़ोटो के लिए (JPG/PSD) और वेक्टर लोगो/आइकन के लिए (SVG/AI) श्रेष्ठ है।', en: '1. Raster uses pixel grids and blurs when enlarged; vector uses mathematical paths and scales infinitely. 2. Raster fits photos (PSD/JPG); vector fits logos and icons (SVG/AI).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Layer Mask का "काला–सफ़ेद" नियम समझाइए।', en: 'Explain the black-and-white rule of Layer Masks.'),
      answer: BilingualText(hi: 'मास्क पर काले रंग से पेंट करने पर संबंधित पिक्सेल छुप (hide) जाते हैं, सफ़ेद रंग से पेंट करने पर वापस दिख (reveal) जाते हैं, और ग्रे शेड से अर्ध-पारदर्शी दिखते हैं।', en: 'Painting pure black conceals layer pixels, pure white reveals them, and gray shades yield partial transparency non-destructively.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Opacity और Fill में क्या अंतर है?', en: 'What is the difference between Opacity and Fill in Photoshop?'),
      answer: BilingualText(hi: 'Opacity लेयर के पिक्सेल और उस पर लगे Layer Styles (जैसे Stroke, Drop Shadow) दोनों को हल्का करती है। Fill केवल अंदरूनी पिक्सेल हल्का करती है और Layer Styles को 100% स्पष्ट रखती है।', en: 'Opacity reduces transparency of both layer pixels and applied Layer Styles together, whereas Fill fades only layer content while leaving Layer Styles intact.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Smart Object उपयोग करने के दो लाभ बताइए।', en: 'List two benefits of converting layers to Smart Objects.'),
      answer: BilingualText(hi: '1. बार-बार छोटा-बड़ा करने (scaling) पर भी मूल गुणवत्ता नष्ट नहीं होती। 2. फ़िल्टर "Smart Filters" बनकर बाद में कभी भी बदले जा सकते हैं।', en: '1. Protects original image data from quality loss during repeated transforms. 2. Keeps filters editable non-destructively as Smart Filters.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'DPI और PPI में अंतर स्पष्ट कीजिए।', en: 'Differentiate between PPI and DPI.'),
      answer: BilingualText(hi: 'PPI (Pixels Per Inch) डिजिटल स्क्रीन या फ़ाइल में पिक्सेल घनत्व बताता है। DPI (Dots Per Inch) भौतिक प्रिंटर द्वारा कागज़ पर रखी जाने वाली स्याही बूँदों का घनत्व दर्शाता है।', en: 'PPI (Pixels Per Inch) measures digital pixel density inside an image or screen; DPI (Dots Per Inch) measures physical ink dots sprayed by a printer.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Spot Healing और Clone Stamp में कब किसे चुनें?', en: 'When should you pick Spot Healing Brush vs Clone Stamp?'),
      answer: BilingualText(hi: 'त्वचा के धब्बे या आकाश/घास जैसी समान बनावट वाले क्षेत्र के लिए Spot Healing चुनें क्योंकि यह रोशनी मिलाता है। कठोर ज्यामितीय किनारों की सटीक नकल के लिए Clone Stamp चुनें।', en: 'Pick Spot Healing for blemishes and organic textures where blending light/color helps. Pick Clone Stamp for exact pixel duplication near crisp geometric edges.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Bleed और Safe Margin प्रिंटिंग में क्यों आवश्यक हैं?', en: 'Why are Bleed and Safe Margins crucial in print design?'),
      answer: BilingualText(hi: 'कटिंग मशीन में 1–2mm का अंतर आ सकता है। Bleed (बाहरी +3mm) सफेद किनारे को रोकता है और Safe Margin (आंतरिक 5mm) मुख्य टेक्स्ट को कटने से बचाता है।', en: 'Guillotine cutters can shift slightly: Bleed (+3mm outside) prevents white edge slivers, while Safe Margin (-5mm inside) prevents critical text from being trimmed off.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Clipping Mask का एक व्यावहारिक उदाहरण दें।', en: 'Give one practical use case of a Clipping Mask.'),
      answer: BilingualText(hi: 'किसी बड़े बोल्ड शब्द (जैसे "TRAVEL") के अक्षरों के भीतर पहाड़ों या समुद्र की फ़ोटो भरना — टेक्स्ट लेयर के ठीक ऊपर फ़ोटो रखकर Ctrl + Alt + G दबाने से।', en: 'Filling bold display lettering (like "TRAVEL") with a scenic mountain photograph by placing the photo directly above the text layer and pressing Ctrl + Alt + G.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'White Space को डिज़ाइन में क्यों महत्वपूर्ण माना जाता है?', en: 'Why is White Space (negative space) vital in graphic design?'),
      answer: BilingualText(hi: 'खाली स्थान भीड़भाड़ कम कर आँखों को राहत देता है, मुख्य संदेश पर ध्यान केंद्रित करता है और डिज़ाइन को प्रीमियम व पठनीय बनाता है।', en: 'Negative space prevents clutter, boosts readability, directs focus toward the headline/CTA, and conveys clean premium aesthetics.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Vibrance और Saturation में क्या अंतर है?', en: 'How does Vibrance differ from Saturation?'),
      answer: BilingualText(hi: 'Saturation सभी रंगों की तीव्रता समान रूप से बढ़ाता है (जिससे त्वचा नारंगी लग सकती है)। Vibrance पहले से गहरे व त्वचा रंगों को बचाकर केवल फीके रंग बढ़ाता है।', en: 'Saturation boosts all color intensities uniformly, risking unnatural orange skin. Vibrance selectively enhances muted hues while protecting skin tones.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'फ़ोटोशॉप में नॉन-डिस्ट्रक्टिव एडिटिंग वर्कफ़्लो से आप क्या समझते हैं? Layers, Masks, Smart Objects और Adjustment Layers के उदाहरण सहित समझाइए।',
        en: 'Explain the Non-Destructive Editing Workflow in Photoshop using Layers, Masks, Smart Objects, and Adjustment Layers.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: नॉन-डिस्ट्रक्टिव एडिटिंग वह तरीका है जिसमें मूल छवि पिक्सेल कभी स्थायी रूप से नष्ट नहीं होते और क्लाइंट संशोधन कभी भी सरलता से हो जाते हैं।\n2. Layers & Grouping: पृष्ठभूमि, विषय, टेक्स्ट और शैडो अलग-अलग लेयर व फ़ोल्डरों में रखें।\n3. Smart Objects: बाहरी फ़ोटो को Smart Object रखकर आकार बदलें व Smart Filters लागू करें।\n4. Layer Masks: Eraser की जगह मास्क का उपयोग कर काले से छुपाएँ और सफ़ेद से वापस दिखाएँ।\n5. Adjustment Layers: सीधे Image > Adjustments की बजाय Curves, Levels और Vibrance लेयर ऊपर जोड़ें ताकि Opacity व मास्क द्वारा रंग सुधार कभी भी बदला जा सके।\n6. Retouching Layer: खाली लेयर पर Sample: Current & Below सेट कर दाग-धब्बे हटाएँ।',
        en: '1. Concept: Non-destructive editing leaves source pixels untouched so designs remain infinitely revisable.\n2. Layers & Groups: Separate backdrops, subjects, shadows, and live text inside cleanly named folders.\n3. Smart Objects: Encapsulate placed assets as Smart Objects for lossless resizing and editable Smart Filters.\n4. Layer Masks: Replace the Eraser with black/white masks to hide and reveal areas reversibly.\n5. Adjustment Layers: Stack Curves, Levels, and Hue/Saturation layers above artwork with built-in masks and adjustable opacity.\n6. Retouch Layer: Heal blemishes on an empty top layer using Sample: Current & Below.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'RGB और CMYK रंग मोड में अंतर स्पष्ट कीजिए और बताइए कि डिजिटल बनाम प्रिंट प्रोजेक्ट के लिए दस्तावेज़ कैसे सेटअप करते हैं।',
        en: 'Compare RGB and CMYK color models and describe proper document setup for digital versus print projects.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. RGB (Additive): लाल, हरा, नीला प्रकाश स्क्रीन पर मिलकर सफ़ेद बनाते हैं। डिजिटल दायरा (Gamut) व्यापक होता है। सेटअप: Pixels (जैसे 1080×1080 या 1920×1080), 72 PPI, RGB 8-bit, sRGB प्रोफ़ाइल।\n2. CMYK (Subtractive): स्यान, मैजेंटा, पीला और काली स्याही कागज़ पर प्रकाश अवशोषित करती है। सेटअप: Inches/mm (जैसे A4 210×297mm), 300 PPI, CMYK, 3mm Bleed और 5mm Safe Margin।\n3. आउट-ऑफ़-गैमट समस्या: नियॉन स्क्रीन रंग CMYK में फीके पड़ते हैं, अतः Proof Colors (Ctrl + Y) अनिवार्य रूप से जाँचें।\n4. एक्सपोर्ट: डिजिटल हेतु JPG/PNG/WebP (sRGB) और प्रिंट हेतु Crop Marks व Bleed सहित Print-Ready PDF।',
        en: '1. RGB (Additive): Light channels combine on screens to create white, offering a wider color gamut. Setup: Pixel units (1080×1080, 1920×1080), 72 PPI, 8-bit RGB, sRGB profile.\n2. CMYK (Subtractive): Inks absorb light on paper; K (Black) yields deep shadows and crisp text. Setup: Physical units (A4 210×297mm), 300 PPI, CMYK, 3mm bleed, 5mm safe zone.\n3. Gamut Shifts: Electric neon RGB colors lose saturation on press; soft-proof via Ctrl + Y before finalizing.\n4. Export: Deliver sRGB JPG/PNG/WebP for screens and high-res PDF with bleed/crop marks for commercial presses.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'ग्राफ़िक डिज़ाइन के पाँच मूलभूत सिद्धांत (Contrast, Alignment, Proximity, Repetition, White Space) उदाहरण सहित समझाइए।',
        en: 'Discuss the five fundamental principles of Graphic Design with practical layout examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Contrast: बड़े बोल्ड शीर्षक व हल्के विवरण या गहरे बैकग्राउंड पर सफ़ेद टेक्स्ट द्वारा ध्यान केंद्रित करना।\n2. Alignment: Rulers और Grids से सभी तत्वों को अदृश्य रेखा में बाँधकर पेशेवर क्रम देना।\n3. Proximity: संबंधित जानकारी (जैसे दिनांक, समय, स्थान) को साथ रखकर अलग समूहों में साफ़ अंतर बनाना।\n4. Repetition: पूरे ब्रांड पैक में एक जैसी रंग पैलेट, बटन शैली व 2 फ़ॉन्ट परिवार दोहराकर पहचान मज़बूत करना।\n5. White Space: अनावश्यक तत्व हटाकर मुख्य संदेश के चारों ओर साँस लेने योग्य खाली जगह छोड़ना।',
        en: '1. Contrast: Differentiate headlines, buttons, and backgrounds using scale, weight, and luminance contrast.\n2. Alignment: Snap elements cleanly to rulers and column grids to eliminate sloppy floating placement.\n3. Proximity: Cluster related details (date, venue, contact) tightly while separating unrelated blocks.\n4. Repetition: Reuse brand color rules (60–30–10), icon strokes, and font pairings consistently across assets.\n5. White Space: Leave deliberate breathing room so viewers scan critical messages effortlessly.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'प्रोफेशनल फ़ॉन्ट टाइपोग्राफ़ी पदानुक्रम और फ़ोटोशॉप में चयन (Selection) टूल्स के तुलनात्मक उपयोग पर लेख लिखिए।',
        en: 'Explain typographic hierarchy and compare Photoshop\'s primary selection tools for real-world cutouts.',
      ),
      outlineAnswer: BilingualText(
        hi: 'टाइपोग्राफ़ी पदानुक्रम:\n- Headline (सबसे बड़ा/बोल्ड), Subheading, Body और CTA का क्रमिक आकार।\n- Leading (1.2×–1.5×), Kerning (दो अक्षर) व Tracking (पूरा शब्द) द्वारा पठनीयता।\n- अधिकतम 2 फ़ॉन्ट परिवार और उच्च कंट्रास्ट।\nसिलेक्शन टूल्स तुलना:\n- Marquee/Lasso: सरल बॉक्स या फ़्रीहैंड चयन।\n- Quick/Object Selection: एक क्लिक में AI आधारित प्रारंभिक चयन।\n- Pen Tool (P): ई-कॉमर्स उत्पादों के कठोर व घुमावदार किनारों हेतु सर्वश्रेष्ठ सटीकता।\n- Select and Mask: बालों, फ़र व कोमल किनारों को Refine Edge द्वारा साफ़ निकालने हेतु।',
        en: 'Typographic Hierarchy:\n- Distinct sizing/weight tiers for Headline, Subheading, Body copy, and Call-to-Action.\n- Balanced Leading (1.2×–1.5×), Kerning (letter pairs), and Tracking (block spacing).\n- Limit layouts to two font pairings with WCAG-friendly contrast.\nSelection Tools Comparison:\n- Marquee/Lasso: Basic rectangular, circular, or rough freehand areas.\n- Object/Quick Selection: Rapid AI-assisted subject detection.\n- Pen Tool (P): Unmatched Bezier precision for hard-edged commercial products.\n- Select and Mask: Refine Edge hair/fur extraction paired with clean Layer Mask output.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'विभिन्न ग्राफ़िक फ़ाइल फ़ॉर्मैट्स (PSD, JPG, PNG, WebP, SVG, PDF) की तुलना करते हुए प्रत्येक के सही उपयोग का वर्णन कीजिए।',
        en: 'Compare PSD, JPG, PNG, WebP, SVG, and PDF file formats and specify when each should be used.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. PSD: फ़ोटोशॉप का मास्टर एडिटेबल फ़ॉर्मैट; सभी लेयर्स, मास्क और स्मार्ट ऑब्जेक्ट सुरक्षित रहते हैं।\n2. JPG/JPEG: Lossy कम्प्रेशन; हल्की फ़ाइल पर पारदर्शिता नहीं — फ़ोटोग्राफ़ी व सामान्य शेयरिंग हेतु।\n3. PNG: Lossless और Alpha Transparency समर्थन — लोगो, आइकन और पारदर्शी उत्पाद कटआउट हेतु।\n4. WebP: आधुनिक वेब फ़ॉर्मैट जो JPG/PNG से छोटा आकार व पारदर्शिता दोनों देता है।\n5. SVG: XML-आधारित वेक्टर — वेबसाइट लोगो और आइकन के लिए अनंत रिज़ॉल्यूशन।\n6. PDF: प्लेटफ़ॉर्म-स्वतंत्र व प्रिंट-रेडी — Bleed और Crop Marks सहित कमर्शियल प्रेस को भेजने हेतु।',
        en: '1. PSD: Native editable master archive preserving full layer stacks, masks, and smart objects.\n2. JPG/JPEG: Compact lossy format without transparency — ideal for continuous-tone photographs.\n3. PNG: Lossless format supporting full alpha transparency — best for cutouts, UI icons, and sharp graphics.\n4. WebP: Modern web-optimized format delivering smaller files with optional transparency and lossless modes.\n5. SVG: Mathematical vector XML format scaling cleanly to any screen DPI or size.\n6. PDF: Press-ready delivery container packaging CMYK profiles, embedded fonts, bleed, and crop marks.',
      ),
    ),
  ],
);
