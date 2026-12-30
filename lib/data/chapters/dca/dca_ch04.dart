import '../../../models/course_models.dart';

const Chapter dcaCh04 = Chapter(
  id: 'dca_4',
  courseId: 'dca',
  number: 4,
  title: BilingualText(
    hi: 'MS Excel फॉर्मूला व डेटा विश्लेषण',
    en: 'MS Excel Formulas & Data Analysis',
  ),
  summary: BilingualText(
    hi: 'सेल रेफरेंस (Relative/Absolute/Mixed), प्रमुख फंक्शन्स (SUM, AVERAGE, IF, COUNTIF, SUMIF, VLOOKUP, HLOOKUP), चार्ट्स, Conditional Formatting, Sort & Filter और Data Validation।',
    en: 'Mastery of cell references (Relative/Absolute/Mixed), core functions (SUM, AVERAGE, IF, COUNTIF, SUMIF, VLOOKUP, HLOOKUP), charts, Conditional Formatting, Sort & Filter, and Data Validation.',
  ),
  introduction: BilingualText(
    hi: 'MS Excel केवल संख्याएँ लिखने की एक ग्रिड नहीं है, बल्कि यह लेखांकन, व्यावसायिक विश्लेषण, वेतन-पत्रक (Payroll), इन्वेंटरी प्रबंधन और निर्णय लेने के लिए विश्व का सबसे लोकप्रिय स्प्रेडशीट उपकरण है। सही सेल रेफरेंस और शक्तिशाली फॉर्मूला के उपयोग से हजारों पंक्तियों के डेटा का विश्लेषण कुछ ही सेकंड में सटीकता से हो सकता है। इस अध्याय में आप Relative/Absolute/Mixed रेफरेंस, तार्किक व लुकअप फंक्शन्स, पेशेवर चार्ट्स, Conditional Formatting, Sorting/Filtering तथा सामान्य फॉर्मूला त्रुटियों का निदान सीखेंगे।',
    en: 'MS Excel is far more than a simple grid of cells—it is the world\'s most widely adopted spreadsheet engine for accounting, payroll, inventory tracking, reporting, and business analysis. Combining proper cell referencing with lookup and conditional formulas lets you analyze thousands of rows accurately in seconds. In this chapter, you will master Relative, Absolute, and Mixed references, statistical/logical/lookup functions, data visualization charts, Conditional Formatting, Sort & Filter workflows, and formula error diagnostics.',
    simpleHi: 'Excel को सिर्फ डिब्बों में नंबर भरने की शीट मत समझिए—यह ऑफिस का सबसे दमदार हिसाब-किताब और डेटा एनालिसिस औज़ार है! जहाँ कैलकुलेटर पर घंटों लगते हैं, वहाँ एक सही फॉर्मूला लगाकर हजारों लाइन का सैलरी बिल, स्टॉक या मार्कशीट सेकंडों में तैयार हो जाती है। इस चैप्टर में हम वही ज़रूरी मास्टर ट्रिक्स सीखेंगे—`\$A\$1` जैसे सेल लॉक करना, `IF`, `SUMIF`, `VLOOKUP`, चार्ट्स, रंगीन Conditional Formatting, Sort/Filter और एरर पहचानकर ठीक करना।',
    simpleEn: 'Do not think of Excel as just a grid for typing numbers—it is the office powerhouse behind payrolls, budgets, inventory sheets, and smart business decisions. With the right cell references and formulas, thousands of rows analyze themselves in seconds. In this chapter, you will get hands-on with locking cells like `\$A\$1`, writing smart `IF` and `VLOOKUP` formulas, designing crisp charts, spotting patterns with Conditional Formatting, filtering data cleanly, and fixing annoying formula errors.',
  ),
  durationMinutes: 120,
  notes: [
    NoteSection(
      id: 'dca_4_n1',
      tag: BilingualText(hi: 'वर्कशीट संरचना', en: 'Structure'),
      heading: BilingualText(
        hi: '1. वर्कबुक, वर्कशीट, सेल एड्रेस और फॉर्मूला नियम',
        en: '1. Workbooks, Worksheets, Cell Addresses & Formula Rules',
      ),
      content: BilingualText(
        hi: 'एक Excel फाइल को Workbook (`.xlsx`) कहते हैं जिसमें एक या अधिक Worksheets होती हैं। प्रत्येक पंक्ति (Row) संख्या से और कॉलम (Column) अक्षर से पहचाना जाता है; इनके मिलन बिंदु को Cell कहते हैं (जैसे B5)। Excel का हर फॉर्मूला या फंक्शन सदैव बराबर के चिह्न (`=`) से शुरू होता है और गणितीय गणनाएँ BODMAS/PEMDAS क्रम में चलती हैं।',
        en: 'An Excel file is a Workbook (`.xlsx`) containing one or more Worksheets. Rows are numbered, columns are lettered, and their intersection forms a Cell identified by its address (e.g., B5). Every formula or function MUST begin with an equals sign (`=`) and follows standard operator precedence (PEMDAS/BODMAS).',
        simpleHi: 'पूरी Excel फाइल (`.xlsx`) एक कॉपी जैसी है जिसे Workbook कहते हैं, और उसके अंदर के पन्ने Worksheets कहलाते हैं। हर डिब्बे (Cell) का अपना पक्का पता होता है—पहले कॉलम का अक्षर, फिर रो का नंबर (जैसे B5)। और एक बात गाँठ बाँध लो: Excel में कोई भी फॉर्मूला हमेशा बराबर (`=`) के निशान से शुरू होता है, वरना Excel उसे सिर्फ सामान्य टेक्स्ट समझकर छोड़ देता है! गुणा-भाग स्कूल वाले BODMAS नियम से ही होते हैं।',
        simpleEn: 'Picture an Excel file (`.xlsx`) as a notebook called a Workbook, filled with individual tabs called Worksheets. Every box (Cell) has a street address made of its column letter and row number, like B5. And remember Excel\'s #1 golden rule: every formula MUST start with `=`. Forget the equals sign, and Excel treats your math like plain text. Once you press Enter, Excel follows the exact BODMAS/PEMDAS order you learned in school.',
      ),
      keyPoints: [
        BilingualText(hi: 'आधुनिक `.xlsx` शीट में 1,048,576 पंक्तियाँ और 16,384 कॉलम (A से XFD तक) होते हैं।', en: 'Each modern `.xlsx` sheet provides 1,048,576 rows and 16,384 columns (A to XFD).'),
        BilingualText(hi: 'रेंज (Range) को कोलन `:` से लिखा जाता है, जैसे `A1:A10`।', en: 'A rectangular cell range is written with a colon `:`, such as `A1:A10`.'),
      ],
    ),
    NoteSection(
      id: 'dca_4_n2',
      tag: BilingualText(hi: 'सेल रेफरेंस', en: 'Cell References'),
      heading: BilingualText(
        hi: '2. Relative, Absolute और Mixed सेल रेफरेंस',
        en: '2. Relative, Absolute & Mixed Cell References',
      ),
      content: BilingualText(
        hi: 'जब आप किसी फॉर्मूला को एक सेल से दूसरी सेल में कॉपी या ऑटोफिल करते हैं, तो सेल रेफरेंस का व्यवहार उसके प्रकार पर निर्भर करता है। `\$` चिह्न कॉलम या रो को लॉक (fix) करने के काम आता है, और F4 कुंजी दबाकर आप तीनों मोड में तेज़ी से बदल सकते हैं।',
        en: 'When copying or autofilling a formula across cells, its cell references adjust according to reference type. The dollar sign (`\$`) locks a column letter, a row number, or both. Pressing F4 in edit mode cycles rapidly through all three styles.',
        simpleHi: 'ज़्यादातर Excel की गलतियाँ यहीं होती हैं, पर आज इसे हमेशा के लिए पक्का समझ लीजिए! `\$` (Dollar sign) एक ताले जैसा है। अगर आप सामान्य `A1` (Relative) लिखकर नीचे खींचते हैं, तो वह खुद `A2, A3` बनता जाता है। लेकिन मान लो GST की दर सिर्फ एक ही सेल `A1` में रखी है—तब उसे `\$A\$1` (Absolute) लिखकर दोनों तरफ ताला लगा दो, ताकि फॉर्मूला खींचने पर भी `A1` कहीं न भागे! और Mixed (`\$A1` या `A\$1`) में सिर्फ कॉलम या सिर्फ रो लॉक होती है। कीबोर्ड पर `F4` दबाते जाइए, ये ताले अपने आप लग-हट जाते हैं।',
        simpleEn: 'Think of the dollar sign (`\$`) as a tiny padlock you snap onto a cell address before dragging a formula down a column. A normal `A1` (Relative) glides along automatically—becoming `A2`, `A3`, `A4` as you drag. Now suppose your tax rate sits in one fixed cell, `A1`: snap two padlocks on it as `\$A\$1` (Absolute) so it never shifts when copied! Mixed references like `\$A1` or `A\$1` lock just one side (either column or row). Pro shortcut: click inside the reference and tap `F4` to cycle through all locks instantly.',
      ),
      keyPoints: [
        BilingualText(hi: 'Relative (`A1`): कॉपी करने पर रो व कॉलम दोनों सापेक्ष रूप से बदलते हैं।', en: 'Relative (`A1`): both column and row shift relative to the formula\'s new position.'),
        BilingualText(hi: 'Absolute (`\$A\$1`): कॉपी करने पर भी सेल बिल्कुल लॉक रहती है—GST दर या बोनस प्रतिशत हेतु सर्वोत्तम।', en: 'Absolute (`\$A\$1`): both column and row remain fixed—ideal for tax rates or discount constants.'),
        BilingualText(hi: 'Mixed (`\$A1` या `A\$1`): या तो केवल कॉलम या केवल रो स्थिर रहती है।', en: 'Mixed (`\$A1` or `A\$1`): locks either the column or the row while letting the other shift.'),
      ],
      example: BilingualText(
        hi: 'यदि GST दर सेल `\$E\$1` में है, तो `=D2*\$E\$1` नीचे ड्रैग करने पर `=D3*\$E\$1`, `=D4*\$E\$1` बनेगा।',
        en: 'If tax rate lives in `\$E\$1`, dragging `=D2*\$E\$1` down yields `=D3*\$E\$1`, `=D4*\$E\$1`.',
      ),
    ),
    NoteSection(
      id: 'dca_4_n3',
      tag: BilingualText(hi: 'सांख्यिकीय फंक्शन', en: 'Math & Stats'),
      heading: BilingualText(
        hi: '3. मूलभूत गणितीय व सांख्यिकीय फंक्शन्स',
        en: '3. Essential Math & Statistical Functions',
      ),
      content: BilingualText(
        hi: 'Excel के अंतर्निर्मित फंक्शन जटिल गणनाओं को एक पंक्ति में समेट देते हैं। `SUM`, `AVERAGE`, `MAX`, `MIN`, `COUNT` और `COUNTA` किसी भी मार्कशीट, बजट या बिक्री रिपोर्ट की बुनियाद हैं।',
        en: 'Built-in functions simplify repetitive calculations into concise expressions. `SUM`, `AVERAGE`, `MAX`, `MIN`, `COUNT`, and `COUNTA` form the foundation of every marksheet, budget, and sales sheet.',
        simpleHi: 'ये 6 फंक्शन Excel की ABCD हैं—हर मार्कशीट, बजट और ऑफिस रिपोर्ट में इन्हीं से शुरुआत होती है! `SUM` सबको जोड़ता है, `AVERAGE` औसत निकालता है, `MAX` सबसे बड़ा नंबर और `MIN` सबसे छोटा नंबर पकड़ता है। बस `COUNT` और `COUNTA` का एक छोटा फर्क याद रखना: `COUNT` सिर्फ नंबर वाले सेल गिनता है, जबकि `COUNTA` (A = All) टेक्स्ट और नंबर—दोनों भरे हुए सेल गिन लेता है!',
        simpleEn: 'These six functions are the bread and butter of almost every spreadsheet. `SUM` adds values, `AVERAGE` finds the mean, `MAX` spots the highest number, and `MIN` finds the lowest. Keep this classic exam distinction handy: `COUNT` counts only cells holding numbers, whereas `COUNTA` (think "Count All") counts every non-empty cell—names, codes, and numbers alike.',
      ),
      codeSnippet: '''=SUM(B2:B10)       // Total of numeric values
=AVERAGE(B2:B10)   // Arithmetic mean
=MAX(B2:B10)       // Highest value
=MIN(B2:B10)       // Lowest value
=COUNT(A2:A10)     // Counts cells containing NUMBERS only
=COUNTA(A2:A10)    // Counts ALL non-empty cells (text + numbers)
=COUNTBLANK(A2:A10)// Counts empty cells''',
    ),
    NoteSection(
      id: 'dca_4_n4',
      tag: BilingualText(hi: 'तार्किक फंक्शन', en: 'Logical IF'),
      heading: BilingualText(
        hi: '4. IF, Nested IF, AND और OR तार्किक फंक्शन्स',
        en: '4. Logical Functions: IF, Nested IF, AND & OR',
      ),
      content: BilingualText(
        hi: '`IF` फंक्शन किसी शर्त (Condition) की जाँच करता है और सत्य होने पर पहला मान तथा असत्य होने पर दूसरा मान लौटाता है। एक से अधिक शर्तों को जाँचने के लिए `AND` (सभी शर्तें सही), `OR` (कम से कम एक सही) या Nested IF (IF के अंदर IF) का उपयोग ग्रेडिंग व बोनस नियम तय करने में किया जाता है।',
        en: 'The `IF` function tests a logical condition and returns one value if TRUE and another if FALSE. Combine it with `AND` (all conditions true), `OR` (at least one true), or Nested `IF` formulas to automate pass/fail results, grades, and bonus slabs.',
        simpleHi: '`IF` बिल्कुल रोज़मर्रा के फैसले जैसा है: "अगर नंबर 33 या उससे ज़्यादा हों तो Pass दिखाओ, वरना Fail!" बस यही तीन हिस्से होते हैं—शर्त, सही होने का जवाब, गलत होने का जवाब। जब शर्तें ज़्यादा हों, तो `AND` (सारी शर्तें पूरी हों) या `OR` (कोई एक भी चलेगी) जोड़ दीजिए। और A/B/C जैसे कई ग्रेड तय करने के लिए एक `IF` के अंदर दूसरा `IF` रख दीजिए—इसे Nested IF कहते हैं।',
        simpleEn: '`IF` works just like a smart everyday rule: "If marks are 33 or higher, show Pass; otherwise show Fail." It always takes three parts: the test, what to return if TRUE, and what to return if FALSE. Need multiple rules? Pair it with `AND` (every condition must pass) or `OR` (any one passes). For tiered grades like A, B, and C, nest one `IF` inside another.',
      ),
      codeSnippet: '''=IF(D2>=40, "Pass", "Fail")
=IF(AND(B2>=40, C2>=40), "Pass", "Fail")
=IF(D2>=75, "Distinction", IF(D2>=60, "First", IF(D2>=45, "Second", "Fail")))''',
    ),
    NoteSection(
      id: 'dca_4_n5',
      tag: BilingualText(hi: 'शर्तीय गणना', en: 'Conditional Stats'),
      heading: BilingualText(
        hi: '5. COUNTIF, SUMIF और AVERAGEIF शर्तीय फंक्शन्स',
        en: '5. Conditional Aggregation: COUNTIF, SUMIF & AVERAGEIF',
      ),
      content: BilingualText(
        hi: 'जब आपको पूरे डेटा में से केवल किसी विशिष्ट श्रेणी (जैसे केवल "Delhi" शहर की बिक्री या "Pass" छात्रों की संख्या) को गिनना या जोड़ना हो, तब `COUNTIF` और `SUMIF` बेहद उपयोगी होते हैं। एकाधिक शर्तों के लिए इनके बहुवचन रूप `COUNTIFS` व `SUMIFS` उपलब्ध हैं।',
        en: 'When aggregating only rows matching specific criteria—such as total sales for "Delhi" or count of "Pass" students—use `COUNTIF`, `SUMIF`, and `AVERAGEIF`. For multiple criteria simultaneously, use `COUNTIFS` and `SUMIFS`.',
        simpleHi: 'सोचिए आपके पास पूरे देश की बिक्री की लंबी लिस्ट है और बॉस पूछें—"सिर्फ Jaipur की कुल बिक्री कितनी हुई?" फ़िल्टर लगाकर जोड़ने की बजाय बस `SUMIF` लगाइए! `COUNTIF` शर्त मानकर गिनता है (जैसे कितने बच्चे Pass हुए), `SUMIF` शर्त मानकर जोड़ता है, और `AVERAGEIF` शर्त मानकर औसत निकालता है। अगर शर्तें एक से ज़्यादा हों (जैसे शहर = Jaipur AND महीना = मार्च), तो बस आखिर में "S" लगा दीजिए—`COUNTIFS` और `SUMIFS`!',
        simpleEn: 'Suppose you have a huge sales sheet covering ten cities and your manager asks, "What were total sales just for Jaipur?" Skip manual filtering and drop in `SUMIF`! `COUNTIF` counts rows matching a condition, `SUMIF` totals them, and `AVERAGEIF` averages them. Have two or more conditions (like City = Jaipur AND Month = March)? Simply add an `S` at the end and use `COUNTIFS` or `SUMIFS`.',
      ),
      codeSnippet: '''=COUNTIF(E2:E50, "Pass")                // Count passed students
=COUNTIF(D2:D50, ">=60")                // Count scores 60 or higher
=SUMIF(B2:B50, "Delhi", C2:C50)         // Sum sales where Region = Delhi
=SUMIFS(C2:C50, B2:B50, "Delhi", D2:D50, "Laptop")''',
    ),
    NoteSection(
      id: 'dca_4_n6',
      tag: BilingualText(hi: 'लुकअप', en: 'VLOOKUP / HLOOKUP'),
      heading: BilingualText(
        hi: '6. VLOOKUP और HLOOKUP द्वारा डेटा खोजना',
        en: '6. Lookup Functions: VLOOKUP & HLOOKUP',
      ),
      content: BilingualText(
        hi: '`VLOOKUP` (Vertical Lookup) किसी टेबल के सबसे बाएँ कॉलम में एक मान ढूँढकर उसी पंक्ति में निर्दिष्ट कॉलम का संबंधित मान लौटाता है। इसका चौथा तर्क `FALSE` (या `0`) सटीक मिलान (Exact Match) सुनिश्चित करता है। `HLOOKUP` यही कार्य क्षैतिज रूप से सबसे ऊपरी पंक्ति में करता है।',
        en: '`VLOOKUP` (Vertical Lookup) searches for a key down the leftmost column of a table range and returns a corresponding value from another column in the same row. Passing `FALSE` (or `0`) enforces an Exact Match. `HLOOKUP` performs the same search horizontally across the top row.',
        simpleHi: '`VLOOKUP` से कई लोग डरते हैं, लेकिन इसे फोन की कॉन्टैक्ट लिस्ट जैसा समझो! आप ऊपर से नीचे किसी की Roll ID या Product Code ढूँढते हैं (हमेशा टेबल के सबसे बाएँ कॉलम में), और उसी लाइन में दाईं ओर जाकर उसका नाम या कीमत उठा लाते हैं। इसमें 4 चीज़ें बतानी होती हैं: क्या ढूँढना है, किस टेबल में ढूँढना है, किस नंबर के कॉलम से जवाब लाना है, और आखिर में `FALSE` (या `0`) ताकि बिल्कुल सटीक मैच मिले! जब टेबल खड़ी नहीं बल्कि आड़ी (rows में) हो, तब यही काम `HLOOKUP` करता है।',
        simpleEn: '`VLOOKUP` sounds scary until you compare it to looking up a price on a menu! You scan vertically down the leftmost column to find the item ID, then slide straight across that same row to grab the price. It asks four simple questions: what to look for, where the table is (lock it with `\$`!), which column number holds the answer, and `FALSE` (or `0`) for an exact match—always use `FALSE` for IDs and names so Excel never guesses wrong! When your table headers run sideways across the top row instead, use `HLOOKUP`.',
      ),
      codeSnippet: '''=VLOOKUP(lookup_value, table_array, col_index_num, FALSE)
Example: =VLOOKUP(A2, \$F\$2:\$H\$20, 2, FALSE)

=HLOOKUP(lookup_value, table_array, row_index_num, FALSE)''',
      keyPoints: [
        BilingualText(hi: 'VLOOKUP की मुख्य सीमा: यह लुकअप कॉलम के बाईं ओर का डेटा नहीं खोज सकता (इसके लिए INDEX+MATCH या XLOOKUP उपयोग होते हैं)।', en: 'Key limitation: VLOOKUP cannot search to the left of the lookup column (INDEX/MATCH or XLOOKUP solve this).'),
        BilingualText(hi: 'तालिका रेंज को हमेशा `\$F\$2:\$H\$20` जैसा Absolute लॉक करना चाहिए।', en: 'Always lock `table_array` as an absolute reference (`\$F\$2:\$H\$20`) before copying down.'),
      ],
    ),
    NoteSection(
      id: 'dca_4_n7',
      tag: BilingualText(hi: 'टेक्स्ट व डेट', en: 'Text & Date'),
      heading: BilingualText(
        hi: '7. आवश्यक टेक्स्ट व दिनांक फंक्शन्स',
        en: '7. Practical Text & Date Functions',
      ),
      content: BilingualText(
        hi: 'कच्चे डेटा की सफाई के लिए `TRIM` (अतिरिक्त स्पेस हटाना), `UPPER`/`LOWER`/`PROPER`, `LEFT`/`RIGHT`/`MID` और `CONCAT` या `&` ऑपरेटर अनिवार्य हैं। दिनांक कार्यों हेतु `TODAY()` वर्तमान तिथि और `NOW()` तिथि+समय देता है।',
        en: 'Data cleaning relies heavily on text functions: `TRIM` strips extra spaces, `UPPER`/`LOWER`/`PROPER` standardize casing, `LEFT`/`RIGHT`/`MID` slice substrings, and `&` or `CONCAT` joins text. For dates, `TODAY()` returns the current date and `NOW()` includes the current time.',
        simpleHi: 'जब कहीं से कॉपी किया हुआ गंदा डेटा हाथ में आता है, तो ये टेक्स्ट फंक्शन बिल्कुल झाड़ू-पोंछे की तरह सफाई करते हैं! `TRIM` फालतू स्पेस उड़ाता है, `PROPER` नाम के पहले अक्षर को बड़ा (जैसे `Raj Kumar`) कर देता है, `LEFT`/`RIGHT`/`MID` किसी कोड या नाम का छोटा टुकड़ा काटकर निकालते हैं, और `&` से दो नाम (First + Last Name) जुड़ जाते हैं। तारीख के लिए `TODAY()` आज की डेट और `NOW()` डेट के साथ टाइम भी दिखाता है।',
        simpleEn: 'Imported office data is almost always messy—extra spaces, weird capitalization, split names. These text functions act like a quick cleanup crew: `TRIM` scrubs extra spaces, `UPPER`/`LOWER`/`PROPER` fix letter casing, `LEFT`/`RIGHT`/`MID` snip out pieces of a code, and `&` or `CONCAT` stitches first and last names back together. For live timestamps, `TODAY()` drops in today\'s date while `NOW()` adds the current clock time.',
      ),
      codeSnippet: '''=TRIM(A2)                // Remove leading/trailing/double spaces
=PROPER(A2)              // "ravi sharma" -> "Ravi Sharma"
=LEFT(A2, 3)             // First 3 characters
=A2 & " " & B2           // Join First Name + Last Name
=TODAY()                 // Current system date''',
    ),
    NoteSection(
      id: 'dca_4_n8',
      tag: BilingualText(hi: 'चार्ट्स', en: 'Charts'),
      heading: BilingualText(
        hi: '8. चार्ट्स द्वारा डेटा विज़ुअलाइज़ेशन',
        en: '8. Data Visualization with Excel Charts',
      ),
      content: BilingualText(
        hi: 'संख्याओं की लंबी तालिका से तुलना या रुझान समझना कठिन होता है, इसलिए Insert टैब के Charts विकल्प उन्हें दृश्य रूप में बदलते हैं। सही प्रश्न के लिए सही चार्ट चुनना एक कुशल विश्लेषक की पहचान है।',
        en: 'Trends and comparisons stand out far faster visually than in raw numeric tables. Selecting the right chart type from the Insert tab communicates insights clearly and accurately.',
        simpleHi: 'सौ नंबरों की टेबल देखकर किसी का सिर घूम सकता है, पर वही नंबर एक अच्छे चार्ट में दिखें तो बात एक नज़र में समझ आ जाती है! बस सही काम के लिए सही चार्ट चुनिए: दो चीज़ों की तुलना के लिए Column/Bar chart, समय के साथ चढ़ाव-उतार देखने के लिए Line chart, और पूरे 100% का हिस्सा दिखाने (जैसे बजट शेयर) के लिए Pie chart।',
        simpleEn: 'Nobody enjoys squinting at a wall of 200 raw numbers—a single chart tells the story in two seconds. The real skill is picking the right chart for the job: Column or Bar charts compare categories side by side, Line charts track trends smoothly over time, and Pie charts show how pieces divide up a single whole (100%).',
      ),
      keyPoints: [
        BilingualText(hi: 'Column/Bar Chart: अलग-अलग श्रेणियों की सीधी तुलना (जैसे मासिक या क्षेत्रीय बिक्री)।', en: 'Column/Bar Chart: compares values across distinct categories.'),
        BilingualText(hi: 'Line Chart: समय के साथ परिवर्तन व ट्रेंड (जैसे 12 महीनों का राजस्व)।', en: 'Line Chart: displays trends and changes continuously over time.'),
        BilingualText(hi: 'Pie/Doughnut Chart: कुल 100% में से प्रत्येक भाग का प्रतिशत हिस्सा (कम श्रेणियों हेतु)।', en: 'Pie/Doughnut Chart: shows part-to-whole percentages (best for 3–6 slices).'),
        BilingualText(hi: 'Scatter (XY) Chart: दो संख्यात्मक चरों के आपसी संबंध (Correlation) हेतु।', en: 'Scatter (XY) Chart: visualizes correlation between two numeric variables.'),
      ],
    ),
    NoteSection(
      id: 'dca_4_n9',
      tag: BilingualText(hi: 'Conditional Formatting', en: 'Conditional Fmt'),
      heading: BilingualText(
        hi: '9. Conditional Formatting द्वारा स्वचालित हाइलाइटिंग',
        en: '9. Conditional Formatting for Dynamic Visual Rules',
      ),
      content: BilingualText(
        hi: 'Conditional Formatting (Home टैब) किसी सेल के मान या फॉर्मूला नियम के आधार पर उसका रंग, फॉन्ट या आइकन स्वतः बदल देता है। उदाहरण के लिए 40 से कम अंक अपने आप लाल, शीर्ष 10% हरे और डुप्लीकेट रोल नंबर पीले हो जाते हैं।',
        en: 'Conditional Formatting (Home tab) automatically styles cells—fills, font colors, data bars, color scales, or icon sets—based on rules or formulas. Failed scores below 40 can instantly turn red while duplicate IDs stand out in yellow.',
        simpleHi: 'हाथ से चुन-चुनकर सेल को लाल या हरा रंगने के बजाय Conditional Formatting से नियम सेट कर दीजिए! फिर डेटा जैसे ही बदलेगा, रंग अपने आप बदलता रहेगा—जैसे 40 से कम नंबर तुरंत लाल हो जाएँ, टॉप 10% बिक्री हरी चमक उठे, या गलती से दोबारा लिखा हुआ रोल नंबर पीले रंग में खुद चिल्लाकर बता दे। इससे गलती पकड़ना बेहद आसान हो जाता है।',
        simpleEn: 'Stop painting cells red or green by hand—let Conditional Formatting watch your numbers for you! Set a rule once (like "under 40 turns red" or "highlight duplicate IDs in yellow"), and Excel automatically repaints cells the instant data changes. You can even drop mini progress bars or traffic-light icons right inside cells so problems pop off the screen.',
      ),
      keyPoints: [
        BilingualText(hi: 'Highlight Cells Rules: Greater Than, Less Than, Between, Text That Contains, Duplicate Values।', en: 'Highlight Cells Rules: thresholds, text matches, and Duplicate Values detection.'),
        BilingualText(hi: 'Data Bars & Color Scales: सेल के भीतर ही हीटमैप और मिनी बार प्रदर्शन।', en: 'Data Bars & Color Scales: create inline heatmaps and visual magnitude bars.'),
      ],
    ),
    NoteSection(
      id: 'dca_4_n10',
      tag: BilingualText(hi: 'Sort व Filter', en: 'Sort & Filter'),
      heading: BilingualText(
        hi: '10. Sort, AutoFilter, Freeze Panes और Excel Table',
        en: '10. Sorting, Filtering, Freeze Panes & Structured Tables',
      ),
      content: BilingualText(
        hi: 'Sorting डेटा को आरोही (A–Z / छोटा से बड़ा) या अवरोही क्रम में सजाती है, और Custom Sort से कई स्तरों पर (जैसे पहले City, फिर Sales) क्रम तय होता है। AutoFilter (Ctrl + Shift + L) अवांछित पंक्तियों को बिना हटाए अस्थायी रूप से छिपा देता है। बड़े डेटा में हेडर पंक्ति को स्क्रॉल करते समय स्थिर रखने हेतु View -> Freeze Panes का उपयोग करें।',
        en: 'Sorting arranges records ascending or descending (including multi-level Custom Sort). AutoFilter (Ctrl + Shift + L) temporarily hides non-matching rows without deleting data. Freeze Panes (View tab) keeps header rows visible while scrolling deep lists. Converting raw ranges into an Excel Table (Ctrl + T) adds automatic styling, filters, and dynamic expansion.',
        simpleHi: 'बड़ी लिस्ट संभालने के ये चार सबसे प्यारे टूल्स हैं: Sort डेटा को A–Z या छोटे-से-बड़े क्रम में जमाता है; Filter (`Ctrl + Shift + L`) सिर्फ आपकी काम की लाइनें दिखाकर बाकी को बिना डिलीट किए छुपा देता है; Freeze Panes से नीचे स्क्रॉल करते वक्त भी ऊपर वाली हेडिंग चिपकी रहती है ताकि आप भूल न जाएँ कि कौन-सा कॉलम क्या है! और `Ctrl + T` दबाकर सामान्य रेंज को Excel Table बनाते ही डिज़ाइन, फ़िल्टर और ऑटो-विस्तार सब एक साथ मिल जाता है।',
        simpleEn: 'These four features keep massive spreadsheets calm and readable. Sort orders rows neatly (even multi-level, like City first and Sales second). Filter (`Ctrl + Shift + L`) hides rows you do not need right now without deleting a single byte. Freeze Panes pins your header row to the top so you never lose track of columns while scrolling. And turning your data into a real Excel Table (`Ctrl + T`) adds clean styling, instant filters, and auto-expanding formulas in one keystroke.',
      ),
    ),
    NoteSection(
      id: 'dca_4_n11',
      tag: BilingualText(hi: 'डेटा सुरक्षा', en: 'Data Validation'),
      heading: BilingualText(
        hi: '11. Data Validation और ड्रॉप-डाउन सूचियाँ',
        en: '11. Data Validation & Drop-Down Lists',
      ),
      content: BilingualText(
        hi: 'Data टैब का Data Validation गलत डेटा प्रविष्टि को पहले ही रोक देता है। आप अंकों को 0–100 की सीमा में बाँध सकते हैं, केवल सही दिनांक स्वीकार कर सकते हैं या एक साफ ड्रॉप-डाउन सूची (List) बनाकर टाइपो त्रुटियाँ समाप्त कर सकते हैं।',
        en: 'Data Validation (Data tab) prevents invalid entries before they pollute formulas. Restrict cells to numeric bounds (0–100), valid dates, text length limits, or clean drop-down lists to eliminate spelling inconsistencies.',
        simpleHi: 'गलत डेटा घुसने के बाद ठीक करने से अच्छा है उसे दरवाज़े पर ही रोक देना! Data Validation बिल्कुल चौकीदार की तरह काम करता है। आप नियम लगा सकते हैं कि इस कॉलम में 0 से 100 के बीच ही नंबर भरे जाएँ (कोई गलती से 150 न लिख दे), या शहर के लिए ड्रॉप-डाउन लिस्ट बना दो ताकि कोई "Jaipur", "Jaypur" और "JPR" अलग-अलग लिखकर आपकी `SUMIF` रिपोर्ट न बिगाड़ दे।',
        simpleEn: 'The easiest typo to fix is the one you never let into the sheet. Data Validation acts like a polite bouncer at each cell: lock exam marks strictly between 0 and 100, demand real dates, or build a clean drop-down list for cities so nobody types "Jaipur", "Jaypur", and "JPR" and silently breaks your `SUMIF` totals.',
      ),
    ),
    NoteSection(
      id: 'dca_4_n12',
      tag: BilingualText(hi: 'त्रुटि निदान', en: 'Formula Errors'),
      heading: BilingualText(
        hi: '12. सामान्य Excel फॉर्मूला त्रुटियाँ और IFERROR',
        en: '12. Common Excel Formula Errors & IFERROR',
      ),
      content: BilingualText(
        hi: 'फॉर्मूला लिखते समय दिखने वाले त्रुटि कोड समस्या का सटीक कारण बताते हैं। रिपोर्ट को साफ-सुथरा दिखाने के लिए `IFERROR(formula, "Not Found")` लगाकर त्रुटि कोड को उपयोगी संदेश से बदला जा सकता है।',
        en: 'Excel error codes immediately point to what went wrong inside a formula. Wrap lookups or divisions inside `IFERROR(formula, "Not Found")` to replace raw error tags with clean, reader-friendly fallbacks.',
        simpleHi: 'Excel के अजीब `#REF!`, `#DIV/0!` या `#N/A` जैसे एरर देखकर डरिए मत—ये असल में आपकी मदद कर रहे हैं! जैसे `#DIV/0!` का मतलब किसी संख्या को शून्य से भाग दिया गया है, और `#N/A` मतलब `VLOOKUP` को वह नाम मिला ही नहीं। जब बॉस को सुंदर रिपोर्ट दिखानी हो, तो अपने फॉर्मूला को `IFERROR(..., "Not Found")` के अंदर लपेट दीजिए—फिर गंदा एरर दिखने की बजाय साफ-सुथरा संदेश दिखेगा!',
        simpleEn: 'When Excel shouts `#DIV/0!`, `#N/A`, or `#REF!`, it is actually handing you a clue instead of failing silently. `#DIV/0!` means you divided by zero; `#N/A` means `VLOOKUP` could not find that key; `#REF!` means a referenced cell was deleted. Once you know the cause, wrap delicate formulas inside `IFERROR(your_formula, "Not Found")` so your final report displays polite messages instead of ugly error codes.',
      ),
      keyPoints: [
        BilingualText(hi: '`####`: कॉलम की चौड़ाई संख्या दिखाने हेतु कम है।', en: '`####`: column is too narrow to display the numeric/date value.'),
        BilingualText(hi: '`#DIV/0!`: किसी संख्या को 0 या खाली सेल से भाग दिया गया है।', en: '`#DIV/0!`: attempting to divide by zero or an empty cell.'),
        BilingualText(hi: '`#NAME?`: फंक्शन नाम की वर्तनी गलत है या टेक्स्ट पर कोट्स छूटे हैं।', en: '`#NAME?`: misspelled function name or unquoted text.'),
        BilingualText(hi: '`#VALUE!`: संख्या के बजाय टेक्स्ट जैसे गलत डेटा प्रकार पर गणना।', en: '`#VALUE!`: incompatible data type (e.g., adding text to a number).'),
        BilingualText(hi: '`#N/A`: VLOOKUP/HLOOKUP को खोजा गया मान नहीं मिला।', en: '`#N/A`: lookup key not found inside the search table.'),
        BilingualText(hi: '`#REF!`: फॉर्मूला द्वारा संदर्भित सेल/रो/कॉलम हटा दिया गया है।', en: '`#REF!`: referenced cell, row, or column was deleted.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(term: BilingualText(hi: 'Absolute Reference (\$A\$1)', en: 'Absolute Reference (\$A\$1)'), definition: BilingualText(hi: 'कॉपी करने पर भी न बदलने वाला पूर्णतः लॉक सेल एड्रेस।', en: 'A locked cell address that stays unchanged when copied or autofilled.')),
    TermDefinition(term: BilingualText(hi: 'Range', en: 'Range'), definition: BilingualText(hi: 'आयताकार रूप में चुनी गई एक से अधिक सेल्स का समूह जैसे `B2:B20`।', en: 'A contiguous rectangular block of selected cells written as `B2:B20`.')),
    TermDefinition(term: BilingualText(hi: 'VLOOKUP', en: 'VLOOKUP'), definition: BilingualText(hi: 'किसी तालिका के प्रथम कॉलम में लंबवत खोजकर अन्य कॉलम का मान लौटाने वाला फंक्शन।', en: 'Vertical lookup function that searches the first column of a table and returns a matching value from a specified column.')),
    TermDefinition(term: BilingualText(hi: 'Conditional Formatting', en: 'Conditional Formatting'), definition: BilingualText(hi: 'शर्त पूरी होने पर सेल का रंग, फॉन्ट या आइकन स्वतः बदलने वाली सुविधा।', en: 'Automatic cell styling triggered by numeric thresholds, text rules, or custom formulas.')),
    TermDefinition(term: BilingualText(hi: 'Data Validation', en: 'Data Validation'), definition: BilingualText(hi: 'सेल में प्रवेश किए जा सकने वाले मानों को सीमित करने वाला नियम (जैसे ड्रॉप-डाउन या 0–100)।', en: 'Rules that restrict cell input types, ranges, or choices via drop-down lists.')),
    TermDefinition(term: BilingualText(hi: 'Freeze Panes', en: 'Freeze Panes'), definition: BilingualText(hi: 'स्क्रॉल करते समय शीर्ष पंक्ति या कॉलम को स्क्रीन पर स्थिर रखने की सुविधा।', en: 'View feature that locks header rows/columns visible while scrolling large sheets.')),
    TermDefinition(term: BilingualText(hi: 'COUNTA', en: 'COUNTA'), definition: BilingualText(hi: 'चयनित रेंज में सभी गैर-खाली सेल्स (टेक्स्ट व संख्या दोनों) की गिनती करने वाला फंक्शन।', en: 'Counts every non-empty cell in a range regardless of data type.')),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'तीन प्रकार के सेल रेफरेंस की तुलना', en: 'Comparison of Excel Cell Reference Types'),
      headers: [
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'उदाहरण', en: 'Syntax'),
        BilingualText(hi: 'कॉपी करने पर व्यवहार', en: 'Behavior When Copied'),
      ],
      rows: [
        [BilingualText(hi: 'Relative', en: 'Relative'), BilingualText(hi: 'A1', en: 'A1'), BilingualText(hi: 'रो और कॉलम दोनों बदलते हैं', en: 'Both row and column adjust')],
        [BilingualText(hi: 'Absolute', en: 'Absolute'), BilingualText(hi: '\$A\$1', en: '\$A\$1'), BilingualText(hi: 'कुछ नहीं बदलता (स्थिर)', en: 'Both remain completely fixed')],
        [BilingualText(hi: 'Mixed (Col fixed)', en: 'Mixed (Col fixed)'), BilingualText(hi: '\$A1', en: '\$A1'), BilingualText(hi: 'कॉलम A स्थिर, रो बदलती है', en: 'Column A fixed; row shifts')],
        [BilingualText(hi: 'Mixed (Row fixed)', en: 'Mixed (Row fixed)'), BilingualText(hi: 'A\$1', en: 'A\$1'), BilingualText(hi: 'रो 1 स्थिर, कॉलम बदलता है', en: 'Row 1 fixed; column shifts')],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'COUNT, COUNTA, COUNTBLANK और COUNTIF', en: 'COUNT vs COUNTA vs COUNTBLANK vs COUNTIF'),
      headers: [
        BilingualText(hi: 'फंक्शन', en: 'Function'),
        BilingualText(hi: 'क्या गिनता है?', en: 'What It Counts'),
      ],
      rows: [
        [BilingualText(hi: 'COUNT(range)', en: 'COUNT(range)'), BilingualText(hi: 'केवल संख्या वाली सेल्स', en: 'Cells containing numeric values only')],
        [BilingualText(hi: 'COUNTA(range)', en: 'COUNTA(range)'), BilingualText(hi: 'सभी गैर-खाली सेल्स (टेक्स्ट + संख्या)', en: 'All non-empty cells (text, numbers, dates)')],
        [BilingualText(hi: 'COUNTBLANK(range)', en: 'COUNTBLANK(range)'), BilingualText(hi: 'केवल रिक्त (Empty) सेल्स', en: 'Empty cells inside the range')],
        [BilingualText(hi: 'COUNTIF(range, criteria)', en: 'COUNTIF(range, criteria)'), BilingualText(hi: 'केवल वे सेल्स जो दी गई शर्त पूरी करें', en: 'Cells matching a specified condition')],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'VLOOKUP कार्यप्रणाली आरेख', en: 'How VLOOKUP Searches a Table'),
      ascii: '''Lookup Key: "E102"
              +-------+----------+--------+
Column Index: |   1   |    2     |   3    |
              +-------+----------+--------+
              | E101  | Amit     | 35000  |
Match Here -> | E102  | Priya    | 42000  |  ---> col_index_num = 2 returns "Priya"
              | E103  | Rahul    | 38000  |       col_index_num = 3 returns 42000
              +-------+----------+--------+
Formula: =VLOOKUP("E102", A2:C4, 2, FALSE)''',
      caption: BilingualText(hi: 'VLOOKUP हमेशा बाएँ प्रथम कॉलम में खोजकर निर्दिष्ट दाएँ कॉलम का मान लौटाता है।', en: 'VLOOKUP scans column 1 vertically and returns the cell from the chosen column to the right.'),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'सही चार्ट प्रकार चुनने की मार्गदर्शिका', en: 'Chart Selection Decision Guide'),
      ascii: '''Goal: What story does your data tell?
  |-- Compare Categories       ---> Column / Bar Chart
  |-- Trend Over Time          ---> Line Chart
  |-- % Share of a Whole (100%)---> Pie / Doughnut Chart
  |-- Relationship (X vs Y)    ---> Scatter (XY) Chart''',
      caption: BilingualText(hi: 'सटीक विश्लेषण के लिए डेटा के उद्देश्य के अनुसार चार्ट प्रकार चुनें।', en: 'Match your chart type directly to the analytical question you want to answer.'),
    ),
  ],
  shortcuts: [
    'F4 : Toggle Relative / Absolute / Mixed reference (\$A\$1) in formula edit',
    'Alt + = : Insert AutoSum formula instantly',
    'Ctrl + Shift + L : Toggle AutoFilter on/off',
    'Ctrl + T : Convert data range to structured Excel Table',
    'Ctrl + ` (Grave accent) : Show/Hide all formulas on sheet',
    'Ctrl + ; : Insert current Date  |  Ctrl + Shift + : Insert current Time',
    'F11 : Create a Column Chart on a new sheet from selected range',
  ],
  summaryPoints: [
    BilingualText(hi: 'Excel में हर फॉर्मूला `=` चिह्न से शुरू होता है और BODMAS नियम से हल होता है।', en: 'Every Excel formula starts with `=` and obeys standard operator precedence.'),
    BilingualText(hi: 'F4 से लगने वाला `\$` चिह्न Absolute (`\$A\$1`) व Mixed रेफरेंस बनाकर कॉपी त्रुटियाँ रोकता है।', en: 'Using `\$` (toggled via F4) locks cell references during autofill and prevents drift errors.'),
    BilingualText(hi: 'IF, AND, OR, COUNTIF और SUMIF से नियम-आधारित रिपोर्टिंग स्वचालित होती है।', en: 'IF, AND, OR, COUNTIF, and SUMIF automate rule-based business calculations.'),
    BilingualText(hi: 'VLOOKUP में `FALSE` हमेशा सटीक मिलान सुनिश्चित करता है और `table_array` लॉक रखना चाहिए।', en: 'Always pass `FALSE` for exact VLOOKUP matches and lock the lookup table range.'),
    BilingualText(hi: 'Conditional Formatting, Sort/Filter और Charts कच्चे डेटा को पठनीय इनसाइट्स में बदलते हैं।', en: 'Conditional Formatting, Sort/Filter, and Charts turn raw tables into actionable dashboards.'),
    BilingualText(hi: '`#DIV/0!`, `#N/A`, `#VALUE!`, `#NAME?` और `#REF!` त्रुटियों को समझकर `IFERROR` से साफ आउटपुट मिलता है।', en: 'Recognizing error codes and wrapping formulas in `IFERROR` ensures clean, professional sheets.'),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_4_p1',
      title: BilingualText(hi: 'प्रैक्टिकल 1: स्वचालित छात्र मार्कशीट और VLOOKUP खोज पैनल', en: 'Practical 1: Automated Student Marksheet & VLOOKUP Lookup Panel'),
      objective: BilingualText(hi: 'SUM, AVERAGE, IF, COUNTIF और VLOOKUP का उपयोग कर 10 छात्रों की पूर्णतः स्वचालित मार्कशीट व रोल-नंबर खोज बॉक्स बनाना।', en: 'Build an automated 10-student marksheet with totals, grades, pass counts, and a roll-number VLOOKUP search box.'),
      toolName: 'MS Excel / LibreOffice Calc',
      duration: '40 min',
      steps: [
        BilingualText(hi: 'A1:G1 में RollNo, Name, Math, Science, English, Total, Percentage और H1:I1 में Result, Grade शीर्षक लिखें।', en: 'Create headers RollNo, Name, Math, Science, English, Total, Percentage, Result, and Grade.'),
        BilingualText(hi: '10 छात्रों का डेटा भरें और Total के लिए `=SUM(C2:E2)` तथा Percentage के लिए `=AVERAGE(C2:E2)` नीचे ड्रैग करें।', en: 'Enter 10 student records; fill Total with `=SUM(C2:E2)` and Percentage with `=AVERAGE(C2:E2)`.'),
        BilingualText(hi: 'Result कॉलम में `=IF(AND(C2>=33,D2>=33,E2>=33),"Pass","Fail")` लागू करें।', en: 'Compute Result using `=IF(AND(C2>=33,D2>=33,E2>=33),"Pass","Fail")`.'),
        BilingualText(hi: 'Grade में Nested IF लागू करें और Conditional Formatting से "Fail" को लाल रंग दें।', en: 'Assign grades via Nested IF and highlight "Fail" cells in red using Conditional Formatting.'),
        BilingualText(hi: 'नीचे कुल उत्तीर्ण छात्र गिनने के लिए `=COUNTIF(H2:H11,"Pass")` लगाएँ।', en: 'Count passed students with `=COUNTIF(H2:H11,"Pass")`.'),
        BilingualText(hi: 'अलग बॉक्स (K2 में RollNo) में `=IFERROR(VLOOKUP(K2,\$A\$2:\$I\$11,2,FALSE),"Not Found")` से नाम खोजें।', en: 'Add a lookup cell using `=IFERROR(VLOOKUP(K2,\$A\$2:\$I\$11,2,FALSE),"Not Found")`.'),
      ],
      expectedOutput: BilingualText(hi: 'अंक बदलते ही Total, Percentage, Result, Grade, Pass Count और VLOOKUP परिणाम स्वतः अपडेट होते हैं।', en: 'Changing any mark instantly updates totals, grades, pass counts, red highlights, and VLOOKUP search results.'),
    ),
    PracticalTask(
      id: 'dca_4_p2',
      title: BilingualText(hi: 'प्रैक्टिकल 2: क्षेत्रीय बिक्री विश्लेषण, SUMIF और चार्ट डैशबोर्ड', en: 'Practical 2: Regional Sales Summary with SUMIF & Charts'),
      objective: BilingualText(hi: 'SUMIF, Data Validation ड्रॉप-डाउन और Column + Pie चार्ट बनाकर क्षेत्रीय बिक्री का सारांश तैयार करना।', en: 'Summarize multi-row sales data using SUMIF, Data Validation drop-downs, and paired Column & Pie charts.'),
      toolName: 'MS Excel',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'Date, Region (North/South/East/West), Product और SalesAmount कॉलम में 12 बिक्री रिकॉर्ड दर्ज करें।', en: 'Enter 12 sales records with Date, Region, Product, and SalesAmount columns.'),
        BilingualText(hi: 'Region कॉलम पर Data -> Data Validation -> List लगाकर चारों क्षेत्र प्रतिबंधित करें।', en: 'Apply a Data Validation List to Region restricting inputs to North, South, East, West.'),
        BilingualText(hi: 'सारांश तालिका बनाकर हर क्षेत्र का कुल निकालें: `=SUMIF(\$B\$2:\$B\$13, F2, \$D\$2:\$D\$13)`।', en: 'Compute regional totals via `=SUMIF(\$B\$2:\$B\$13, F2, \$D\$2:\$D\$13)`.'),
        BilingualText(hi: 'सारांश तालिका चुनकर एक Clustered Column Chart और एक Pie Chart (Data Labels सहित) डालें।', en: 'Insert both a Clustered Column Chart and a labeled Pie Chart from the summary table.'),
        BilingualText(hi: 'Ctrl + Shift + L से AutoFilter चालू कर केवल "North" की बिक्री जाँचें।', en: 'Toggle AutoFilter (Ctrl + Shift + L) and filter specifically for "North".'),
      ],
      expectedOutput: BilingualText(hi: 'स्पष्ट क्षेत्रीय बिक्री सारांश तालिका, ड्रॉप-डाउन सुरक्षा और दो पठनीय चार्ट।', en: 'Accurate regional SUMIF summary, validated drop-downs, and two clean sales charts.'),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'GST दर (18%) सेल H1 में रखी है। यदि आप D2 में `=C2*H1` लिखकर नीचे ड्रैग करें तो गलत उत्तर क्यों आता है? सही सूत्र लिखें।', en: 'Tax rate (18%) is in H1. Why does dragging `=C2*H1` down produce wrong results? Give the corrected formula.'),
      answer: BilingualText(hi: 'क्योंकि Relative रेफरेंस होने से नीचे ड्रैग करने पर `H1` बदलकर `H2`, `H3` हो जाता है। सही सूत्र Absolute रेफरेंस के साथ `=C2*\$H\$1` होगा।', en: 'Because `H1` is relative and shifts to `H2`, `H3` when copied down. Lock it as `=C2*\$H\$1`.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'एक टेबल में A2:A20 तक रोल नंबर (संख्या) और B2:B20 तक नाम (टेक्स्ट) हैं। `=COUNT(B2:B20)` शून्य क्यों दिखा रहा है?', en: 'In a table, B2:B20 stores text names. Why does `=COUNT(B2:B20)` return 0?'),
      answer: BilingualText(hi: 'क्योंकि `COUNT` केवल संख्या वाली सेल्स गिनता है। टेक्स्ट सहित गैर-खाली सेल्स गिनने के लिए `=COUNTA(B2:B20)` उपयोग करना चाहिए।', en: 'Because `COUNT` counts only numeric cells. Use `=COUNTA(B2:B20)` to count text entries.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: '`VLOOKUP` में सही मान मौजूद होने के बावजूद `#N/A` क्यों आ सकता है? कोई दो कारण बताएँ।', en: 'State two common reasons `VLOOKUP` returns `#N/A` even when a matching value appears visible.'),
      answer: BilingualText(hi: '1. सेल में छिपे अतिरिक्त स्पेस (जिन्हें `TRIM()` से हटाते हैं), या 2. एक तरफ मान संख्या और दूसरी तरफ टेक्स्ट फॉर्मेट में होना।', en: '1. Leading/trailing spaces (fixed via `TRIM()`), or 2. data type mismatch (number stored as text vs numeric).'),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(id: 'dca_4_q1', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'MS Excel में प्रत्येक फॉर्मूला किस चिह्न से शुरू होता है?', en: 'With which symbol must every MS Excel formula begin?'), options: [BilingualText(hi: '#', en: '#'), BilingualText(hi: '=', en: '='), BilingualText(hi: '@', en: '@'), BilingualText(hi: '%', en: '%')], correctOptionIndex: 1, explanation: BilingualText(hi: 'बराबर (`=`) चिह्न Excel को बताता है कि प्रविष्टि एक गणना फॉर्मूला है।', en: 'The `=` sign signals Excel to evaluate the cell as a formula.')),
    ExamQuestion(id: 'dca_4_q2', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'निम्न में से कौन-सा Absolute सेल रेफरेंस है?', en: 'Which of the following is an Absolute cell reference?'), options: [BilingualText(hi: 'A1', en: 'A1'), BilingualText(hi: '\$A1', en: '\$A1'), BilingualText(hi: 'A\$1', en: 'A\$1'), BilingualText(hi: '\$A\$1', en: '\$A\$1')], correctOptionIndex: 3, explanation: BilingualText(hi: '`\$A\$1` में कॉलम और रो दोनों लॉक रहते हैं।', en: 'Both column and row are fixed by `\$` in `\$A\$1`.')),
    ExamQuestion(id: 'dca_4_q3', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'फॉर्मूला एडिट करते समय सेल रेफरेंस को Relative/Absolute में बदलने की शॉर्टकट कुंजी क्या है?', en: 'Which function key toggles cell reference locking (\$A\$1) while editing a formula?'), options: [BilingualText(hi: 'F2', en: 'F2'), BilingualText(hi: 'F4', en: 'F4'), BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'F9', en: 'F9')], correctOptionIndex: 1, explanation: BilingualText(hi: 'F4 दबाने से `A1 -> \$A\$1 -> A\$1 -> \$A1` बदलता है।', en: 'F4 cycles through absolute, mixed, and relative forms.')),
    ExamQuestion(id: 'dca_4_q4', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'टेक्स्ट सहित सभी गैर-खाली सेल्स को गिनने वाला फंक्शन कौन-सा है?', en: 'Which function counts ALL non-empty cells including text?'), options: [BilingualText(hi: 'COUNT', en: 'COUNT'), BilingualText(hi: 'COUNTA', en: 'COUNTA'), BilingualText(hi: 'COUNTBLANK', en: 'COUNTBLANK'), BilingualText(hi: 'SUM', en: 'SUM')], correctOptionIndex: 1, explanation: BilingualText(hi: '`COUNTA` सभी भरी हुई सेल्स गिनता है।', en: '`COUNTA` counts numbers, text, dates, and logical values.')),
    ExamQuestion(id: 'dca_4_q5', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: '`VLOOKUP` में चौथा तर्क `FALSE` (या `0`) क्या दर्शाता है?', en: 'What does the fourth argument `FALSE` (or `0`) mean in `VLOOKUP`?'), options: [BilingualText(hi: 'अनुमानित मिलान', en: 'Approximate match'), BilingualText(hi: 'सटीक मिलान (Exact Match)', en: 'Exact match'), BilingualText(hi: 'क्षैतिज खोज', en: 'Horizontal search'), BilingualText(hi: 'अवरोही क्रम', en: 'Descending sort')], correctOptionIndex: 1, explanation: BilingualText(hi: '`FALSE` होने पर केवल बिल्कुल समान कुंजी ही मैच होती है।', en: '`FALSE` forces VLOOKUP to locate an exact match.')),
    ExamQuestion(id: 'dca_4_q6', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'जब कोई कॉलम संख्या प्रदर्शित करने के लिए बहुत संकरा हो तो Excel क्या दिखाता है?', en: 'What error indicator appears when a column is too narrow to show a number?'), options: [BilingualText(hi: '#N/A', en: '#N/A'), BilingualText(hi: '#DIV/0!', en: '#DIV/0!'), BilingualText(hi: '####', en: '####'), BilingualText(hi: '#NAME?', en: '#NAME?')], correctOptionIndex: 2, explanation: BilingualText(hi: 'कॉलम की चौड़ाई बढ़ाते ही `####` हटकर संख्या दिखने लगती है।', en: 'Widening the column immediately resolves `####`.')),
    ExamQuestion(id: 'dca_4_q7', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'किसी संख्या को 0 से भाग देने पर कौन-सी त्रुटि आती है?', en: 'Which error occurs when dividing a number by zero?'), options: [BilingualText(hi: '#REF!', en: '#REF!'), BilingualText(hi: '#DIV/0!', en: '#DIV/0!'), BilingualText(hi: '#VALUE!', en: '#VALUE!'), BilingualText(hi: '#NUM!', en: '#NUM!')], correctOptionIndex: 1, explanation: BilingualText(hi: 'शून्य से भाग गणितीय रूप से अपरिभाषित है इसलिए `#DIV/0!` दिखता है।', en: 'Division by zero returns `#DIV/0!`.')),
    ExamQuestion(id: 'dca_4_q8', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'समय के साथ किसी बिक्री ट्रेंड को दिखाने हेतु कौन-सा चार्ट सर्वोत्तम है?', en: 'Which chart type is best for illustrating trends over time?'), options: [BilingualText(hi: 'Pie Chart', en: 'Pie Chart'), BilingualText(hi: 'Line Chart', en: 'Line Chart'), BilingualText(hi: 'Doughnut Chart', en: 'Doughnut Chart'), BilingualText(hi: 'Radar Chart', en: 'Radar Chart')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Line Chart समय श्रृंखला में वृद्धि या गिरावट स्पष्ट दिखाता है।', en: 'Line Charts clearly reveal upward and downward trends over time.')),
    ExamQuestion(id: 'dca_4_q9', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'केवल "Delhi" क्षेत्र की कुल बिक्री जोड़ने हेतु सही फंक्शन है:', en: 'Which formula sums sales in C2:C20 only where region B2:B20 equals "Delhi"?'), options: [BilingualText(hi: '=COUNTIF(B2:B20,"Delhi")', en: '=COUNTIF(B2:B20,"Delhi")'), BilingualText(hi: '=SUMIF(B2:B20,"Delhi",C2:C20)', en: '=SUMIF(B2:B20,"Delhi",C2:C20)'), BilingualText(hi: '=IF(B2:B20,"Delhi")', en: '=IF(B2:B20,"Delhi")'), BilingualText(hi: '=SUM(B2:B20,"Delhi")', en: '=SUM(B2:B20,"Delhi")')], correctOptionIndex: 1, explanation: BilingualText(hi: '`SUMIF(criteria_range, criteria, sum_range)` शर्त के अनुसार योग करता है।', en: '`SUMIF(range, criteria, sum_range)` adds only matching rows.')),
    ExamQuestion(id: 'dca_4_q10', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'AutoFilter चालू/बंद करने की शॉर्टकट कुंजी क्या है?', en: 'What shortcut toggles AutoFilter on or off in Excel?'), options: [BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'), BilingualText(hi: 'Ctrl + Shift + L', en: 'Ctrl + Shift + L'), BilingualText(hi: 'Alt + F4', en: 'Alt + F4'), BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Ctrl + Shift + L तुरंत फ़िल्टर ड्रॉप-डाउन जोड़ता/हटाता है।', en: 'Ctrl + Shift + L toggles filter arrows on headers.')),
    ExamQuestion(id: 'dca_4_q11', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'यदि संदर्भित सेल को डिलीट कर दिया जाए तो कौन-सी त्रुटि आती है?', en: 'Which error occurs when a formula references a deleted cell or row?'), options: [BilingualText(hi: '#REF!', en: '#REF!'), BilingualText(hi: '#NAME?', en: '#NAME?'), BilingualText(hi: '#DIV/0!', en: '#DIV/0!'), BilingualText(hi: '#N/A', en: '#N/A')], correctOptionIndex: 0, explanation: BilingualText(hi: '`#REF!` अमान्य सेल रेफरेंस दर्शाता है।', en: '`#REF!` flags an invalid or deleted cell reference.')),
    ExamQuestion(id: 'dca_4_q12', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'सेल में अनावश्यक आगे-पीछे के स्पेस हटाने वाला टेक्स्ट फंक्शन है:', en: 'Which function removes extra leading and trailing spaces from text?'), options: [BilingualText(hi: 'CLEANUP', en: 'CLEANUP'), BilingualText(hi: 'TRIM', en: 'TRIM'), BilingualText(hi: 'MID', en: 'MID'), BilingualText(hi: 'LEFT', en: 'LEFT')], correctOptionIndex: 1, explanation: BilingualText(hi: '`TRIM()` अतिरिक्त स्पेस हटाकर डेटा साफ़ करता है।', en: '`TRIM()` strips extra whitespace between and around words.')),
    ExamQuestion(id: 'dca_4_q13', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'AutoSum तुरंत लगाने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut inserts an AutoSum formula immediately?'), options: [BilingualText(hi: 'Alt + =', en: 'Alt + ='), BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'), BilingualText(hi: 'Shift + +', en: 'Shift + +'), BilingualText(hi: 'Alt + S', en: 'Alt + S')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Alt + = आस-पास की संख्या रेंज पर स्वतः `=SUM(...)` डालता है।', en: 'Alt + = generates a `SUM` formula automatically.')),
    ExamQuestion(id: 'dca_4_q14', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: '`=IF(AND(50>=40, 30>=40), "Pass", "Fail")` का आउटपुट क्या होगा?', en: 'What does `=IF(AND(50>=40, 30>=40), "Pass", "Fail")` return?'), options: [BilingualText(hi: 'Pass', en: 'Pass'), BilingualText(hi: 'Fail', en: 'Fail'), BilingualText(hi: 'TRUE', en: 'TRUE'), BilingualText(hi: '#VALUE!', en: '#VALUE!')], correctOptionIndex: 1, explanation: BilingualText(hi: 'दूसरी शर्त (30>=40) गलत होने से `AND` FALSE देता है, अतः परिणाम "Fail" होगा।', en: 'Since 30>=40 is FALSE, `AND` returns FALSE, so `IF` outputs "Fail".')),
    ExamQuestion(id: 'dca_4_q15', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'स्क्रॉल करते समय हेडर पंक्ति को स्क्रीन पर स्थिर रखने की सुविधा है:', en: 'Which Excel feature keeps header rows visible while scrolling down?'), options: [BilingualText(hi: 'Wrap Text', en: 'Wrap Text'), BilingualText(hi: 'Freeze Panes', en: 'Freeze Panes'), BilingualText(hi: 'Merge & Center', en: 'Merge & Center'), BilingualText(hi: 'Goal Seek', en: 'Goal Seek')], correctOptionIndex: 1, explanation: BilingualText(hi: 'View -> Freeze Panes से हेडर पंक्ति/कॉलम लॉक होता है।', en: 'Freeze Panes locks selected top rows or left columns in view.')),
    ExamQuestion(id: 'dca_4_q16', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'सेल में ड्रॉप-डाउन सूची बनाने के लिए किस टूल का उपयोग होता है?', en: 'Which Excel tool creates a restricted drop-down menu inside cells?'), options: [BilingualText(hi: 'Conditional Formatting', en: 'Conditional Formatting'), BilingualText(hi: 'Data Validation', en: 'Data Validation'), BilingualText(hi: 'Flash Fill', en: 'Flash Fill'), BilingualText(hi: 'Text to Columns', en: 'Text to Columns')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Data -> Data Validation -> Allow: List से ड्रॉप-डाउन बनता है।', en: 'Data Validation with "List" builds in-cell drop-downs.')),
    ExamQuestion(id: 'dca_4_q17', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'केवल वर्तमान तिथि (बिना समय) लौटाने वाला फंक्शन है:', en: 'Which function returns only the current system date without the time?'), options: [BilingualText(hi: 'NOW()', en: 'NOW()'), BilingualText(hi: 'TODAY()', en: 'TODAY()'), BilingualText(hi: 'DATE()', en: 'DATE()'), BilingualText(hi: 'DAY()', en: 'DAY()')], correctOptionIndex: 1, explanation: BilingualText(hi: '`TODAY()` तिथि और `NOW()` तिथि व समय दोनों लौटाता है।', en: '`TODAY()` returns the date; `NOW()` includes both date and time.')),
    ExamQuestion(id: 'dca_4_q18', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'किसी टेबल की सबसे ऊपरी पंक्ति में मान खोजने हेतु कौन-सा फंक्शन उपयोग होता है?', en: 'Which lookup function searches horizontally across the top row of a table?'), options: [BilingualText(hi: 'VLOOKUP', en: 'VLOOKUP'), BilingualText(hi: 'HLOOKUP', en: 'HLOOKUP'), BilingualText(hi: 'COUNTIF', en: 'COUNTIF'), BilingualText(hi: 'PROPER', en: 'PROPER')], correctOptionIndex: 1, explanation: BilingualText(hi: '`HLOOKUP` (Horizontal Lookup) पंक्ति-आधारित खोज करता है।', en: '`HLOOKUP` searches row 1 horizontally.')),
    ExamQuestion(id: 'dca_4_q19', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'कुल 100% में प्रत्येक श्रेणी का प्रतिशत हिस्सा दिखाने हेतु सबसे उपयुक्त चार्ट है:', en: 'Which chart best shows percentage shares summing to 100%?'), options: [BilingualText(hi: 'Pie Chart', en: 'Pie Chart'), BilingualText(hi: 'Scatter Chart', en: 'Scatter Chart'), BilingualText(hi: 'Stock Chart', en: 'Stock Chart'), BilingualText(hi: 'Histogram', en: 'Histogram')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Pie Chart कुछ श्रेणियों का कुल भाग स्पष्ट दर्शाता है।', en: 'Pie Charts visually represent part-to-whole percentages.')),
    ExamQuestion(id: 'dca_4_q20', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.mcq, prompt: BilingualText(hi: 'एक ही शीट में मानों के बजाय सभी फॉर्मूला देखने हेतु कौन-सी शॉर्टकट कुंजी प्रयुक्त होती है?', en: 'Which shortcut toggles displaying all formulas instead of calculated values?'), options: [BilingualText(hi: 'Ctrl + `', en: 'Ctrl + `'), BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'), BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'), BilingualText(hi: 'Alt + F1', en: 'Alt + F1')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Ctrl + ` (Grave Accent) सभी सेल्स के फॉर्मूला दर्शाता है।', en: 'Ctrl + ` switches between formula view and value view.')),
    // Fill in the Blanks (10)
    ExamQuestion(id: 'dca_4_fb1', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Excel में किसी सेल रेंज को लिखते समय प्रथम व अंतिम सेल के बीच ______ चिह्न लगाया जाता है।', en: 'A cell range in Excel separates the start and end cells with a ______.',), acceptedAnswers: [':', 'colon'], explanation: BilingualText(hi: 'उदाहरण: `A1:D10`।', en: 'Example: `A1:D10`.')),
    ExamQuestion(id: 'dca_4_fb2', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'आधुनिक `.xlsx` वर्कशीट में कुल ______ पंक्तियाँ (rows) होती हैं।', en: 'A modern `.xlsx` worksheet contains ______ rows.',), acceptedAnswers: ['1048576', '1,048,576'], explanation: BilingualText(hi: '1,048,576 रो और 16,384 कॉलम।', en: 'Excel supports 1,048,576 rows per sheet.')),
    ExamQuestion(id: 'dca_4_fb3', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'VLOOKUP में किसी मान के न मिलने पर ______ त्रुटि प्रदर्शित होती है।', en: 'When `VLOOKUP` cannot find the lookup key, it returns the ______ error.',), acceptedAnswers: ['#n/a', 'n/a'], explanation: BilingualText(hi: '`#N/A` का अर्थ Not Available होता है।', en: '`#N/A` stands for Not Available.')),
    ExamQuestion(id: 'dca_4_fb4', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'रेंज को संरचित Excel Table में बदलने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'The shortcut to convert a range into a structured Excel Table is Ctrl + ______.',), acceptedAnswers: ['t'], explanation: BilingualText(hi: 'Ctrl + T टेबल डायलॉग खोलता है।', en: 'Ctrl + T creates a formatted Excel Table.')),
    ExamQuestion(id: 'dca_4_fb5', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'किसी मान को प्रत्येक शब्द के पहले अक्षर बड़े रूप में बदलने वाला फंक्शन ______ है।', en: 'The function that capitalizes the first letter of each word is ______.',), acceptedAnswers: ['proper'], explanation: BilingualText(hi: 'जैसे `=PROPER("amit kumar")` -> "Amit Kumar"।', en: '`PROPER()` converts text to Title Case.')),
    ExamQuestion(id: 'dca_4_fb6', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'फॉर्मूला त्रुटि को साफ संदेश से बदलने के लिए ______ फंक्शन उपयोग होता है।', en: 'To replace raw formula errors with a friendly message, wrap the formula in ______.',), acceptedAnswers: ['iferror'], explanation: BilingualText(hi: 'जैसे `=IFERROR(A1/B1, 0)`।', en: '`IFERROR(value, value_if_error)` handles errors cleanly.')),
    ExamQuestion(id: 'dca_4_fb7', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'सेल में वर्तमान तिथि डालने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'The shortcut to enter the current static date in Excel is Ctrl + ______.',), acceptedAnswers: [';', 'semicolon'], explanation: BilingualText(hi: 'Ctrl + ; वर्तमान तिथि प्रविष्ट करता है।', en: 'Ctrl + ; inserts today\'s date as a static value.')),
    ExamQuestion(id: 'dca_4_fb8', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'चयनित डेटा से नई शीट पर तुरंत चार्ट बनाने की फंक्शन कुंजी ______ है।', en: 'Pressing ______ creates a Column Chart on a new sheet from the selected range.',), acceptedAnswers: ['f11'], explanation: BilingualText(hi: 'F11 त्वरित चार्ट शीट बनाता है।', en: 'F11 generates an instant chart sheet.')),
    ExamQuestion(id: 'dca_4_fb9', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'फंक्शन के नाम की गलत वर्तनी लिखने पर ______ त्रुटि आती है।', en: 'Misspelling a function name produces the ______ error.',), acceptedAnswers: ['#name?', 'name?'], explanation: BilingualText(hi: 'जैसे `=SUMM(A1:A5)` -> `#NAME?`।', en: 'Excel flags unrecognized names with `#NAME?`.')),
    ExamQuestion(id: 'dca_4_fb10', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'चयनित रेंज की खाली सेल्स गिनने वाला फंक्शन ______ है।', en: 'The function that counts empty cells in a range is ______.',), acceptedAnswers: ['countblank'], explanation: BilingualText(hi: '`COUNTBLANK` केवल रिक्त सेल्स गिनता है।', en: '`COUNTBLANK(range)` returns the empty cell count.')),
    // True / False (10)
    ExamQuestion(id: 'dca_4_tf1', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`VLOOKUP` अपने लुकअप कॉलम के बाईं ओर के कॉलम से डेटा ला सकता है।', en: '`VLOOKUP` can retrieve values from columns located to the left of its lookup column.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, यह केवल दाईं ओर के कॉलम खोजता है।', en: 'False. VLOOKUP only returns values from columns to the right.')),
    ExamQuestion(id: 'dca_4_tf2', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`COUNT` फंक्शन केवल संख्या वाली सेल्स गिनता है, टेक्स्ट को छोड़ देता है।', en: 'The `COUNT` function counts numeric cells only and ignores text cells.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, टेक्स्ट सहित गिनने हेतु `COUNTA` उपयोग होता है।', en: 'True. Use `COUNTA` to include text cells.')),
    ExamQuestion(id: 'dca_4_tf3', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'AutoFilter लगाने से अनावश्यक पंक्तियाँ स्थायी रूप से डिलीट हो जाती हैं।', en: 'Applying AutoFilter permanently deletes non-matching rows.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, फ़िल्टर केवल अस्थायी रूप से पंक्तियाँ छिपाता है।', en: 'False. Filtering hides rows temporarily.')),
    ExamQuestion(id: 'dca_4_tf4', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Absolute रेफरेंस में कॉलम और रो दोनों से पहले `\$` चिह्न लगता है।', en: 'An Absolute cell reference places `\$` before both the column letter and row number.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, जैसे `\$B\$2`।', en: 'True, e.g., `\$B\$2`.')),
    ExamQuestion(id: 'dca_4_tf5', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`AVERAGE` फंक्शन रेंज में मौजूद खाली (empty) सेल्स को शून्य मानकर भाग देता है।', en: 'The `AVERAGE` function treats empty cells as zero when computing the average.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, `AVERAGE` खाली सेल्स को अनदेखा करता है।', en: 'False. Blank cells are ignored by `AVERAGE`, whereas explicit `0` cells are included.')),
    ExamQuestion(id: 'dca_4_tf6', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Conditional Formatting से डेटा मान बदलने पर सेल का रंग स्वतः अपडेट हो जाता है।', en: 'Conditional Formatting automatically updates cell colors whenever values change.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, नियम सदैव डायनेमिक होते हैं।', en: 'True. Rules re-evaluate dynamically on every edit.')),
    ExamQuestion(id: 'dca_4_tf7', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Excel में एक से अधिक स्तर (Multi-level) पर Sorting की जा सकती है।', en: 'Excel supports multi-level sorting across multiple columns.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, Custom Sort में Add Level द्वारा अनेक कॉलम क्रमबद्ध किए जा सकते हैं।', en: 'True. Custom Sort lets you stack sort levels.')),
    ExamQuestion(id: 'dca_4_tf8', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`#VALUE!` त्रुटि केवल कॉलम की चौड़ाई कम होने से आती है।', en: 'The `#VALUE!` error occurs solely because a column is too narrow.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, कम चौड़ाई से `####` आता है; `#VALUE!` गलत डेटा प्रकार के कारण आता है।', en: 'False. Narrow columns show `####`; `#VALUE!` indicates wrong data types.')),
    ExamQuestion(id: 'dca_4_tf9', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Pie Chart 25 अलग-अलग श्रेणियों की तुलना करने के लिए सर्वोत्तम विकल्प है।', en: 'A Pie Chart is the ideal choice for comparing 25 distinct categories.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, बहुत अधिक स्लाइस से Pie Chart अपठनीय हो जाता है; तब Bar Chart श्रेष्ठ है।', en: 'False. Use a Bar/Column chart when there are many categories.')),
    ExamQuestion(id: 'dca_4_tf10', courseId: 'dca', chapterId: 'dca_4', type: QuestionType.trueFalse, prompt: BilingualText(hi: '`NOW()` फंक्शन हर बार शीट रिफ्रेश होने पर वर्तमान तिथि व समय अपडेट करता है।', en: '`NOW()` is volatile and updates to the current date and time when recalculated.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, स्थिर तिथि के लिए Ctrl + ; उपयोग करें।', en: 'True. Use Ctrl + ; for a static timestamp.')),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: 'Relative और Absolute सेल रेफरेंस में उदाहरण सहित अंतर बताइए।', en: 'Differentiate between Relative and Absolute cell references with examples.'), answer: BilingualText(hi: 'Relative (`A1`) कॉपी करने पर नई स्थिति के अनुसार बदलता है (जैसे `A2`, `A3`)। Absolute (`\$A\$1`) सदैव स्थिर रहता है और कर दर, छूट प्रतिशत या स्थिरांक हेतु प्रयुक्त होता है।', en: 'Relative (`A1`) adjusts when copied (`A2`, `A3`). Absolute (`\$A\$1`) stays locked regardless of copy position—ideal for tax rates or constants.')),
    ShortQuestion(question: BilingualText(hi: '`COUNT` और `COUNTA` में क्या अंतर है?', en: 'What is the difference between `COUNT` and `COUNTA`?'), answer: BilingualText(hi: '`COUNT` केवल संख्या (numbers/dates) वाली सेल्स गिनता है, जबकि `COUNTA` टेक्स्ट, संख्या सहित सभी गैर-खाली सेल्स गिनता है।', en: '`COUNT` counts numeric cells only; `COUNTA` counts every non-empty cell including text.')),
    ShortQuestion(question: BilingualText(hi: '`SUMIF` का सिंटैक्स लिखकर एक उदाहरण दें।', en: 'Write the syntax and an example of `SUMIF`.'), answer: BilingualText(hi: 'सिंटैक्स: `=SUMIF(range, criteria, [sum_range])`। उदाहरण: `=SUMIF(B2:B20,"North",C2:C20)` केवल "North" की बिक्री का योग देगा।', en: 'Syntax: `=SUMIF(range, criteria, [sum_range])`. Example: `=SUMIF(B2:B20,"North",C2:C20)` totals sales for North.')),
    ShortQuestion(question: BilingualText(hi: '`VLOOKUP` और `HLOOKUP` में क्या अंतर है?', en: 'Distinguish between `VLOOKUP` and `HLOOKUP`.'), answer: BilingualText(hi: '`VLOOKUP` लंबवत (प्रथम कॉलम में ऊपर से नीचे) मान खोजता है, जबकि `HLOOKUP` क्षैतिज (प्रथम पंक्ति में बाएँ से दाएँ) मान खोजता है।', en: '`VLOOKUP` searches vertically down column 1; `HLOOKUP` searches horizontally across row 1.')),
    ShortQuestion(question: BilingualText(hi: '`VLOOKUP` में `FALSE` लगाना क्यों महत्वपूर्ण है?', en: 'Why is passing `FALSE` in `VLOOKUP` important?'), answer: BilingualText(hi: '`FALSE` सटीक मिलान (Exact Match) अनिवार्य करता है; इसे छोड़ने पर Excel `TRUE` मान लेता है जिससे असॉर्टेड डेटा में गलत उत्तर मिल सकता है।', en: '`FALSE` forces an exact match; omitting it defaults to approximate match (`TRUE`), risking wrong lookups on unsorted IDs.')),
    ShortQuestion(question: BilingualText(hi: 'Excel की किन्हीं चार सामान्य त्रुटियों का अर्थ लिखें।', en: 'Briefly explain four common Excel formula errors.'), answer: BilingualText(hi: '`#DIV/0!` (शून्य से भाग), `#N/A` (लुकअप मान नहीं मिला), `#NAME?` (गलत फंक्शन नाम) और `#REF!` (हटाई गई सेल का संदर्भ)।', en: '`#DIV/0!` (divide by zero), `#N/A` (lookup value missing), `#NAME?` (unrecognized name), and `#REF!` (deleted cell reference).')),
    ShortQuestion(question: BilingualText(hi: 'Column Chart और Line Chart कब उपयोग करने चाहिए?', en: 'When should you pick a Column Chart vs a Line Chart?'), answer: BilingualText(hi: 'विभिन्न श्रेणियों की सीधी तुलना हेतु Column Chart और समय के साथ निरंतर ट्रेंड दिखाने हेतु Line Chart सर्वोत्तम है।', en: 'Use Column Charts to compare discrete categories and Line Charts to show trends across time.')),
    ShortQuestion(question: BilingualText(hi: 'Conditional Formatting से क्या लाभ है?', en: 'What is the main advantage of Conditional Formatting?'), answer: BilingualText(hi: 'यह नियमों के अनुसार महत्वपूर्ण मान (जैसे Fail अंक, उच्च बिक्री, डुप्लीकेट ID) को स्वतः रंग व आइकन देकर तुरंत दृश्य बना देता है।', en: 'It automatically highlights exceptions, trends, fails, and duplicates visually without manual coloring.')),
    ShortQuestion(question: BilingualText(hi: 'Data Validation का क्या उद्देश्य है?', en: 'What is the purpose of Data Validation in Excel?'), answer: BilingualText(hi: 'गलत प्रकार या सीमा से बाहर के डेटा की प्रविष्टि रोककर और ड्रॉप-डाउन सूचियाँ देकर डेटा गुणवत्ता बनाए रखना।', en: 'To preserve data accuracy by restricting entries to valid ranges, formats, or drop-down lists.')),
    ShortQuestion(question: BilingualText(hi: 'Freeze Panes का उपयोग किस समस्या को हल करता है?', en: 'Which practical problem does Freeze Panes solve?'), answer: BilingualText(hi: 'बड़ी स्प्रेडशीट में नीचे या दाईं ओर स्क्रॉल करने पर कॉलम शीर्षक व नाम गायब हो जाते हैं; Freeze Panes उन्हें सदैव स्क्रीन पर स्थिर रखता है।', en: 'It keeps column headers or identifier columns locked on screen while scrolling through large tables.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'MS Excel में सेल रेफरेंस के तीनों प्रकारों को व्यावहारिक उदाहरणों (जैसे GST/Discount गणना) सहित समझाइए।', en: 'Explain all three types of Excel cell references with practical billing/tax calculation examples.'),
      outlineAnswer: BilingualText(
        hi: '1. Relative (`A1`): दोनों अक्षर बदलते हैं; `=B2*C2` (मात्रा × दर) नीचे ड्रैग करने पर `=B3*C3` बनता है।\n2. Absolute (`\$A\$1`): दोनों स्थिर; यदि GST दर `\$F\$1` में है तो `=D2*\$F\$1` हर पंक्ति में उसी `\$F\$1` से गुणा करेगा।\n3. Mixed (`\$A1` व `A\$1`): एक भाग लॉक—जैसे गुणन तालिका में `=\$A2*B\$1` को पूरे ग्रिड में ड्रैग करना।\n4. F4 शॉर्टकट: फॉर्मूला एडिट करते समय तुरंत स्विच करने की सुविधा।\n5. लाभ: सैकड़ों पंक्तियों के फॉर्मूला त्रुटि-मुक्त और रखरखाव में आसान बनते हैं।',
        en: '1. Relative (`A1`): shifts both column and row when copied (e.g., `=B2*C2` for Qty × Rate).\n2. Absolute (`\$A\$1`): locks both column and row—ideal for fixed GST rate `=D2*\$F\$1`.\n3. Mixed (`\$A1`, `A\$1`): locks one axis, perfect for 2D matrix tables like `=\$A2*B\$1`.\n4. F4 Shortcut: toggles reference types instantaneously.\n5. Impact: prevents copy-paste drift across massive sheets.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'मार्कशीट या सैलरी विश्लेषण के लिए `IF`, `Nested IF`, `AND`, `COUNTIF` और `SUMIF` फंक्शन्स का विस्तृत वर्णन करें।', en: 'Explain `IF`, Nested `IF`, `AND`, `COUNTIF`, and `SUMIF` functions with syntax and real office examples.'),
      outlineAnswer: BilingualText(
        hi: '1. `IF(test, true_val, false_val)`: शर्त आधारित आउटपुट (जैसे Pass/Fail)।\n2. `AND(cond1, cond2)` / `OR`: एकाधिक विषय या योग्यता जाँच।\n3. Nested `IF`: श्रेणी/ग्रेड स्लैब (Distinction/First/Second/Fail)।\n4. `COUNTIF(range, criteria)`: किसी श्रेणी की गिनती (जैसे कुल Pass या "Delhi" के कर्मचारी)।\n5. `SUMIF(range, criteria, sum_range)`: शर्त के अनुसार योग (जैसे केवल "Laptop" की कुल बिक्री)।\n6. निष्कर्ष: ये सभी फंक्शन व्यावसायिक रिपोर्टों को पूर्णतः स्वचालित बनाते हैं।',
        en: '1. `IF(test, true, false)`: binary decision rules (e.g., Pass/Fail).\n2. `AND`/`OR`: combine multiple logical criteria.\n3. Nested `IF`: multi-tier grading or commission brackets.\n4. `COUNTIF(range, criteria)`: conditional counts (passed students, active clients).\n5. `SUMIF(range, criteria, sum_range)`: conditional sums (total revenue by product or city).\n6. Conclusion: together they automate manual classification and summary reporting.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: '`VLOOKUP` फंक्शन का सिंटैक्स, कार्यविधि, व्यावहारिक उदाहरण, सीमाएँ और `IFERROR` के साथ सुरक्षित उपयोग समझाइए।', en: 'Explain `VLOOKUP` syntax, working mechanism, example, limitations, and safe error handling with `IFERROR`.'),
      outlineAnswer: BilingualText(
        hi: '1. सिंटैक्स: `=VLOOKUP(lookup_value, table_array, col_index_num, range_lookup)`।\n2. कार्यविधि: सबसे बाएँ कॉलम में `lookup_value` ढूँढकर उसी पंक्ति में `col_index_num` कॉलम का मान लौटाता है।\n3. उदाहरण: `=IFERROR(VLOOKUP(A2, \$F\$2:\$I\$50, 3, FALSE), "Not Found")`।\n4. ध्यान देने योग्य नियम: टेबल रेंज लॉक रखें, सटीक मिलान हेतु `FALSE` लगाएँ, और अतिरिक्त स्पेस `TRIM()` से हटाएँ।\n5. सीमाएँ: बाईं ओर खोज नहीं कर सकता और केवल पहला मिलान लौटाता है; आधुनिक Excel में `XLOOKUP` या `INDEX+MATCH` इसका समाधान देते हैं।',
        en: '1. Syntax: `=VLOOKUP(lookup_value, table_array, col_index_num, range_lookup)`.\n2. Mechanism: searches the leftmost column and returns the matching row\'s chosen column.\n3. Safe Example: `=IFERROR(VLOOKUP(A2, \$F\$2:\$I\$50, 3, FALSE), "Not Found")`.\n4. Best Practices: lock `table_array`, pass `FALSE` for exact match, clean spaces with `TRIM()`.\n5. Limitations: cannot look left and returns only the first match (overcome by `INDEX/MATCH` or `XLOOKUP`).',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'डेटा विश्लेषण में Sorting, Filtering, Conditional Formatting और Data Validation की भूमिका उदाहरण सहित लिखिए।', en: 'Discuss the combined role of Sorting, Filtering, Conditional Formatting, and Data Validation in Excel data analysis.'),
      outlineAnswer: BilingualText(
        hi: '1. Data Validation: स्रोत पर ही ड्रॉप-डाउन और सीमा नियम लगाकर स्वच्छ डेटा सुनिश्चित करता है।\n2. Sorting: A–Z, संख्या क्रम या बहु-स्तरीय Custom Sort द्वारा शीर्ष व निम्नतम रिकॉर्ड सामने लाता है।\n3. AutoFilter: बिना डेटा मिटाए विशिष्ट शहर, माह या श्रेणी की पंक्तियों पर ध्यान केंद्रित कराता है।\n4. Conditional Formatting: थ्रेशहोल्ड, कलर स्केल, डेटा बार व डुप्लीकेट नियम से असामान्य पैटर्न तुरंत उजागर करता है।\n5. समन्वय: इन चारों से कच्ची शीट त्रुटि-मुक्त, तीव्र विश्लेषण योग्य और डैशबोर्ड-तैयार बनती है।',
        en: '1. Data Validation: enforces clean inputs via drop-downs and range rules.\n2. Sorting: orders data (including multi-level Custom Sort) to rank top/bottom records.\n3. AutoFilter: isolates relevant subsets without deleting hidden rows.\n4. Conditional Formatting: spotlights outliers, failures, heatmaps, and duplicates dynamically.\n5. Synergy: combined, they maintain accuracy and turn raw tables into rapid analysis tools.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'MS Excel में प्रमुख चार्ट प्रकारों की तुलना करें और प्रभावी चार्ट डिज़ाइन के नियम बताइए।', en: 'Compare major Excel chart types and outline best practices for designing clear analytical charts.'),
      outlineAnswer: BilingualText(
        hi: '1. Column/Bar Chart: श्रेणी-वार तुलना हेतु।\n2. Line Chart: समय के साथ ट्रेंड हेतु।\n3. Pie/Doughnut Chart: कुल 100% का अनुपात (3–6 श्रेणियों के लिए सीमित)।\n4. Scatter Chart: दो संख्यात्मक चरों का सह-संबंध।\n5. प्रभावी चार्ट नियम: स्पष्ट व वर्णनात्मक शीर्षक, एक्स/वाई अक्ष लेबल व इकाइयाँ, उचित Legend, अत्यधिक 3D इफेक्ट या गहरे रंगों से बचाव, और डेटा लेबल का संतुलित उपयोग।',
        en: '1. Column/Bar: compare discrete categories.\n2. Line: depict continuous trends over time.\n3. Pie/Doughnut: part-to-whole percentages (keep to 3–6 slices).\n4. Scatter (XY): show correlation between two numeric series.\n5. Design Principles: clear descriptive titles, labeled axes/units, readable legends, avoid distracting 3D distortion, and apply restrained colors/data labels.',
      ),
    ),
  ],
);
