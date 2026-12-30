import '../../../models/course_models.dart';

const Chapter adcaCh02 = Chapter(
  id: 'adca_2',
  courseId: 'adca',
  number: 2,
  title: BilingualText(
    hi: 'एडवांस्ड एक्सेल एवं इंटरैक्टिव डैशबोर्ड',
    en: 'Advanced Excel & Interactive Dashboards',
  ),
  summary: BilingualText(
    hi: 'INDEX-MATCH, XLOOKUP, SUMIFS/COUNTIFS, IFERROR, PivotTable, PivotCharts, Slicers, Data Validation, Macros/VBA और KPI डैशबोर्ड निर्माण।',
    en: 'Mastering INDEX-MATCH, XLOOKUP, SUMIFS/COUNTIFS, IFERROR, PivotTables, PivotCharts, Slicers, Data Validation, Macros/VBA, and KPI dashboards.',
  ),
  introduction: BilingualText(
    hi: 'कॉर्पोरेट ऑफिस, फाइनेंस, अकाउंटिंग और डेटा एनालिटिक्स में Microsoft Excel केवल डेटा एंट्री टूल नहीं बल्कि निर्णय लेने (Decision Support) का सबसे शक्तिशाली प्लेटफॉर्म है। इस अध्याय में आप साधारण फॉर्मूलों से आगे बढ़कर डायनामिक लुकअप (`INDEX-MATCH`, `XLOOKUP`), बहु-शर्त एकत्रीकरण (`SUMIFS`, `COUNTIFS`), त्रुटि प्रबंधन (`IFERROR`), और डेटा सुरक्षा के लिए `Data Validation` का पेशेवर उपयोग सीखेंगे। इसके साथ ही PivotTable, PivotCharts, Slicers और Timeline की मदद से इंटरैक्टिव KPI डैशबोर्ड बनाना और Macros/VBA द्वारा दोहराए जाने वाले कार्यों का स्वचालन करना भी विस्तार से सिखाया गया है।',
    en: 'Across finance, operations, accounting, and analytics, Microsoft Excel serves as a frontline decision-support platform rather than a simple grid. In this chapter, you move beyond basic spreadsheets into dynamic lookups (`INDEX-MATCH`, `XLOOKUP`), multi-criteria aggregations (`SUMIFS`, `COUNTIFS`), defensive error handling (`IFERROR`), and strict `Data Validation`. You will also master PivotTables, PivotCharts, Slicers, and Timelines to assemble executive KPI dashboards, and automate repetitive workflows using Macros and VBA.',
    simpleHi: 'सीधी बात—आज की तारीख में कोई भी ऑफिस हो, Excel में सिर्फ जोड़-घटाना करने वालों से ऊपर उठकर स्मार्ट रिपोर्ट और डैशबोर्ड बनाने वालों की भारी डिमांड है। इस अध्याय में हम बिल्कुल प्रैक्टिकल लेवल पर चलेंगे: `INDEX-MATCH` व `XLOOKUP` से तेज़ डेटा खोजना, `SUMIFS`/`COUNTIFS` से रिपोर्ट निकालना, `Data Validation` से गलत एंट्री रोकना, PivotTable व Slicers से इंटरैक्टिव KPI डैशबोर्ड तैयार करना, और Macros/VBA से बोरिंग रिपीटेड काम एक क्लिक में ऑटोमेट करना।',
    simpleEn: 'In almost every real office, knowing basic Excel gets you in the door—building smart, automated dashboards gets you promoted. This chapter takes you straight into pro workflows: pulling data accurately with `INDEX-MATCH` and `XLOOKUP`, slicing KPIs with `SUMIFS`/`COUNTIFS`, locking out messy input with Data Validation, creating click-to-filter PivotTable dashboards, and automating repetitive chores with Macros and VBA.',
  ),
  durationMinutes: 140,
  notes: [
    NoteSection(
      id: 'adca_2_n1',
      tag: BilingualText(hi: 'लुकअप', en: 'Lookups'),
      heading: BilingualText(
        hi: '1. सेल रेफरेंसिंग और डायनामिक नेम्ड रेंज',
        en: '1. Absolute, Relative, Mixed References & Tables',
      ),
      content: BilingualText(
        hi: 'उन्नत फॉर्मूलों की नींव सही सेल रेफरेंसिंग होती है। रिलेटिव रेफरेंस (`A1`) कॉपी करने पर बदल जाता है, एब्सोल्यूट रेफरेंस (`\$A\$1`) पंक्ति और स्तंभ दोनों को लॉक रखता है, जबकि मिक्स्ड रेफरेंस (`\$A1` या `A\$1`) केवल एक दिशा लॉक करता है। डेटा को आधिकारिक Excel Table (`Ctrl + T`) में बदलने पर फॉर्मूले स्ट्रक्चर्ड रेफरेंस (`Table1[Sales]`) का उपयोग करते हैं और नई पंक्तियाँ जुड़ने पर स्वतः विस्तारित हो जाते हैं।',
        en: 'Reliable formulas begin with precise cell referencing. Relative references (`A1`) shift when copied, absolute references (`\$A\$1`) lock both row and column, and mixed references (`\$A1` or `A\$1`) lock one axis. Converting raw data into an official Excel Table (`Ctrl + T`) unlocks structured references (`Table1[Sales]`) that auto-expand as new rows arrive.',
        simpleHi: 'एडवांस्ड फॉर्मूले अक्सर इसलिए टूटते हैं क्योंकि लोग सेल लॉक करना भूल जाते हैं। `A1` (Relative) ड्रैग करने पर खिसकता रहता है। जब GST या Tax Rate जैसा एक ही सेल हर जगह फिक्स रखना हो, तो `F4` दबाकर `\$A\$1` (Absolute) बना दो। और अगर सिर्फ रो या सिर्फ कॉलम लॉक करना हो तो `A\$1` या `\$A1` (Mixed)। प्रो टिप: कच्चे डेटा को हमेशा `Ctrl + T` दबाकर Excel Table बना दो—नया डेटा जुड़ते ही फॉर्मूले और चार्ट खुद बढ़ जाएंगे!',
        simpleEn: 'Most broken spreadsheets trace back to one tiny mistake: forgetting to lock a cell. Relative refs (`A1`) slide when you drag them, while absolute refs (`\$A\$1`, press `F4`) pin a key value like a tax rate firmly in place. Mixed refs (`\$A1` or `A\$1`) lock just one axis. Pro habit: turn raw data into a real Excel Table with `Ctrl + T` so formulas like `Table1[Sales]` auto-expand every time new rows come in.',
      ),
      keyPoints: [
        BilingualText(hi: '`F4` कुंजी बार-बार दबाकर `A1 -> \$A\$1 -> A\$1 -> \$A1` बदलें।', en: 'Press `F4` repeatedly to cycle through `A1 -> \$A\$1 -> A\$1 -> \$A1`.'),
        BilingualText(hi: 'Excel Table PivotTable और चार्ट को स्वतः अपडेट होने वाली रेंज प्रदान करती है।', en: 'Excel Tables provide dynamic auto-expanding sources for PivotTables and charts.'),
        BilingualText(hi: 'Name Manager (`Ctrl + F3`) से मुख्य सेल जैसे `TaxRate` का अर्थपूर्ण नाम दें।', en: 'Use Name Manager (`Ctrl + F3`) to assign readable names such as `TaxRate`.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n2',
      tag: BilingualText(hi: 'लुकअप', en: 'INDEX-MATCH'),
      heading: BilingualText(
        hi: '2. INDEX-MATCH: बाईं ओर और टू-वे लुकअप',
        en: '2. INDEX-MATCH: Left Lookups & Two-Way Matrix',
      ),
      content: BilingualText(
        hi: 'पारंपरिक `VLOOKUP` केवल बाएं से दाएं खोज सकता है और बीच में नया कॉलम जोड़ने पर टूट सकता है। इसके विपरीत `INDEX` और `MATCH` की जोड़ी किसी भी दिशा (बाएं या दाएं) में सटीक खोज करती है, बहुत तेज़ चलती है, और कॉलम डालने या हटाने पर सुरक्षित रहती है। `MATCH` वांछित मान की स्थिति (Index Number) बताता है और `INDEX` उस स्थिति से मान लौटाता है।',
        en: 'Classic `VLOOKUP` can only search rightward and breaks when columns are inserted inside the table range. Pairing `INDEX` with `MATCH` overcomes both limits: it searches left or right, runs faster on wide datasets, and stays resilient to column insertions. `MATCH` locates the row/column position while `INDEX` retrieves the value at that coordinate.',
        simpleHi: '`VLOOKUP` के दो बड़े नखरे हैं—यह बाईं तरफ (Left) नहीं देख सकता, और किसी ने बीच में नया कॉलम जोड़ दिया तो गलत रिपोर्ट देने लगता है। इसी का पक्का इलाज है `INDEX-MATCH` की जोड़ी! आसान भाषा में: `MATCH` पहले यह ढूंढकर लाता है कि आपका आइटम किस रो नंबर पर है, और `INDEX` सीधे उस रो नंबर से जवाब उठा लाता है। कॉलम कहीं भी खिसकाओ, यह फॉर्मूला बिल्कुल नहीं टूटता।',
        simpleEn: '`VLOOKUP` has two notorious headaches: it refuses to look to the left, and inserting a column breaks it silently. `INDEX-MATCH` fixes both for good. Think of it as a two-person team: `MATCH` finds the exact row number you\'re looking for, and `INDEX` reaches into any column—left or right—to pull the value out. Fast, flexible, and immune to column changes.',
      ),
      codeSnippet:
          '=INDEX(A2:A100, MATCH(E2, C2:C100, 0))          // Left lookup\n=INDEX(B2:M50, MATCH(G2, A2:A50, 0), MATCH(H2, B1:M1, 0)) // 2-Way lookup',
      keyPoints: [
        BilingualText(hi: '`MATCH` में तीसरा तर्क `0` सटीक मिलान (Exact Match) सुनिश्चित करता है।', en: 'The third argument `0` in `MATCH` enforces an exact match.'),
        BilingualText(hi: 'दो `MATCH` मिलाकर रो और कॉलम दोनों के आधार पर 2D लुकअप किया जा सकता है।', en: 'Combine two `MATCH` calls to perform dynamic row-and-column matrix lookups.'),
      ],
      advantages: [
        BilingualText(hi: 'सभी पुराने व नए Excel संस्करणों में कार्य करता है और कॉलम इंसर्ट से नहीं टूटता।', en: 'Works across all Excel versions and survives column insertion/deletion.'),
      ],
      disadvantages: [
        BilingualText(hi: 'नए उपयोगकर्ताओं के लिए सिंटैक्स थोड़ा लंबा लग सकता है।', en: 'Requires nesting two functions, which can feel verbose for beginners.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n3',
      tag: BilingualText(hi: 'लुकअप', en: 'XLOOKUP'),
      heading: BilingualText(
        hi: '3. आधुनिक XLOOKUP फंक्शन',
        en: '3. Modern XLOOKUP Function',
      ),
      content: BilingualText(
        hi: 'Microsoft 365 और Excel 2021+ में उपलब्ध `XLOOKUP` पुराने `VLOOKUP`, `HLOOKUP` और अधिकांश `INDEX-MATCH` उपयोगों को एक सरल फॉर्मूले में बदल देता है। इसमें डिफॉल्ट रूप से सटीक मिलान होता है, अलग `if_not_found` तर्क से `#N/A` त्रुटि संभाली जाती है, और यह नीचे से ऊपर (Reverse Search) या वाइल्डकार्ड मिलान भी कर सकता है।',
        en: 'Introduced in Excel 2021 and Microsoft 365, `XLOOKUP` replaces `VLOOKUP`, `HLOOKUP`, and most `INDEX-MATCH` formulas with a single intuitive signature. It defaults to exact matching, includes a built-in `if_not_found` fallback, returns multiple columns at once (spill), and supports reverse bottom-up search.',
        simpleHi: 'अगर आप Excel 2021 या Microsoft 365 इस्तेमाल करते हैं, तो समझ लो `XLOOKUP` आपका बेस्ट फ्रेंड है। यह पुराने `VLOOKUP`, `HLOOKUP` और अधिकतर `INDEX-MATCH` का काम अकेले, बहुत साफ तरीके से कर देता है। बाय डिफॉल्ट Exact Match मिलता है, अलग से `IFERROR` लगाए बिना सीधे `"Not Found"` लिख सकते हो, और चाहो तो नीचे से ऊपर (Reverse Search) खोजकर ग्राहक का सबसे लेटेस्ट बिल भी एक सेकंड में निकाल सकते हो।',
        simpleEn: 'If you\'re on Excel 2021 or Microsoft 365, `XLOOKUP` is a total upgrade over the old lookup tools. It matches exact values by default, lets you type a clean fallback like `"Not Found"` right inside the formula, pulls multiple columns at once, and can even search bottom-to-top to grab the latest entry in one shot.',
      ),
      codeSnippet:
          '=XLOOKUP(lookup_value, lookup_array, return_array, [if_not_found], [match_mode], [search_mode])\n=XLOOKUP(E2, A2:A100, D2:D100, "Not Found", 0, -1) // Last matching entry',
      keyPoints: [
        BilingualText(hi: '`search_mode = -1` अंतिम (सबसे नया) मिलान लौटाता है।', en: '`search_mode = -1` searches bottom-to-top to retrieve the latest record.'),
        BilingualText(hi: '`match_mode = 2` वाइल्डकार्ड (`*`, `?`) खोज सक्षम करता है।', en: '`match_mode = 2` enables wildcard (`*`, `?`) matching.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n4',
      tag: BilingualText(hi: 'विश्लेषण', en: 'Aggregations'),
      heading: BilingualText(
        hi: '4. SUMIFS, COUNTIFS और AVERAGEIFS',
        en: '4. Multi-Criteria Functions: SUMIFS, COUNTIFS & AVERAGEIFS',
      ),
      content: BilingualText(
        hi: 'डैशबोर्ड के KPI कार्ड्स बनाने के लिए बहु-शर्त (Multi-Criteria) योग और गणना सबसे अधिक उपयोग होते हैं। `SUMIFS` में पहला तर्क हमेशा `sum_range` होता है, उसके बाद शर्त रेंज और शर्त की जोड़ियां (`criteria_range1, criteria1, ...`) दी जाती हैं। तारीख सीमाओं, टेक्स्ट तुलना और `">1000"` जैसे ऑपरेटरों को कोट्स में लिखा जाता है।',
        en: 'Executive KPI cards rely heavily on multi-criteria aggregation. In `SUMIFS`, the first argument is always `sum_range`, followed by alternating `criteria_range` and `criteria` pairs. Comparison operators such as `">1000"` or dynamic date bounds `">="&E1` are passed as text expressions.',
        simpleHi: 'बॉस जब पूछें— "जनवरी के बाद North ज़ोन में ₹50,000 से बड़ी कुल कितनी बिक्री हुई?"—तब `SUMIFS`, `COUNTIFS` और `AVERAGEIFS` ही हीरो बनते हैं। बस एक ज़रूरी नियम याद रखना: `SUMIFS` में सबसे पहले वह कॉलम दो जिसका जोड़ चाहिए (`sum_range`), और उसके बाद शर्तों के जोड़े (`रेंज, शर्त`)। और हाँ, `">1000"` या `">="&E1` में कोट्स और `&` लगाना मत भूलना!',
        simpleEn: 'When your manager asks, "What were North region laptop sales after January 1st?", `SUMIFS`, `COUNTIFS`, and `AVERAGEIFS` give you the answer instantly. Just remember the golden rule: `SUMIFS` always puts the `sum_range` FIRST, followed by alternating criteria range and condition pairs. And wrap operators in quotes like `">="&E1` when linking to a cell.',
      ),
      codeSnippet:
          '=SUMIFS(D2:D500, A2:A500, "North", B2:B500, ">="&DATE(2026,1,1))\n=COUNTIFS(A2:A500, "North", D2:D500, ">50000")\n=AVERAGEIFS(D2:D500, C2:C500, "Laptop")',
      keyPoints: [
        BilingualText(hi: 'सभी रेंज का आकार (पंक्तियों की संख्या) बिल्कुल समान होना चाहिए, वरना `#VALUE!` आता है।', en: 'All criteria and sum ranges must have identical dimensions or Excel returns `#VALUE!`.'),
        BilingualText(hi: 'डायनामिक सेल के साथ ऑपरेटर जोड़ने हेतु `&` का उपयोग करें, जैसे `">="&G1`।', en: 'Concatenate operators with cell references using `&`, e.g., `">="&G1`.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n5',
      tag: BilingualText(hi: 'त्रुटि प्रबंधन', en: 'Error Handling'),
      heading: BilingualText(
        hi: '5. IFERROR, IFS और स्वच्छ रिपोर्टिंग',
        en: '5. Defensive Formulas: IFERROR, IFNA & IFS',
      ),
      content: BilingualText(
        hi: 'पेशेवर डैशबोर्ड में `#DIV/0!`, `#N/A`, `#VALUE!` या `#REF!` जैसी कच्ची त्रुटियां कभी नहीं दिखनी चाहिए। `IFERROR(value, value_if_error)` किसी भी त्रुटि को पकड़कर स्वच्छ संदेश या `0` लौटाता है। केवल लुकअप न मिलने की स्थिति संभालने हेतु `IFNA` अधिक सुरक्षित है क्योंकि यह वास्तविक सिंटैक्स बग नहीं छुपाता। नेस्टेड `IF` के बजाय `IFS` पढ़ना कहीं सरल है।',
        en: 'Polished dashboards must never display raw errors such as `#DIV/0!`, `#N/A`, `#VALUE!`, or `#REF!`. `IFERROR(value, value_if_error)` catches all errors and returns a clean fallback value. For lookup formulas, `IFNA` is safer because it only traps missing matches without hiding formula bugs. Meanwhile, `IFS` simplifies complex nested `IF` branches.',
        simpleHi: 'किसी क्लाइंट या बॉस को रिपोर्ट भेजते समय उसमें `#DIV/0!` या `#N/A` दिखना बहुत अनप्रोफेशनल लगता है। `IFERROR` उसे साफ तरीके से `0` या `"Data Missing"` में बदल देता है। लेकिन लुकअप में `IFNA` इस्तेमाल करना ज़्यादा समझदारी है—ताकि कोई असली फॉर्मूला बग गलती से छुप न जाए। और लंबे-चौड़े Nested `IF` के बजाय `IFS` लिखो, खुद पढ़कर समझना भी बेहद आसान हो जाएगा।',
        simpleEn: 'Nothing makes a report look unfinished faster than raw `#DIV/0!` or `#N/A` errors staring back at your boss. Wrap risky calculations in `IFERROR` to display a clean `0` or message instead. For lookups, `IFNA` is even smarter because it only catches missing matches without hiding real formula mistakes. And trade tangled nested `IF`s for clean, readable `IFS`.',
      ),
      codeSnippet:
          '=IFERROR(B2/C2, 0)\n=IFNA(VLOOKUP(E2, A2:C50, 3, FALSE), "Unlisted")\n=IFS(D2>=90,"A+", D2>=75,"A", D2>=60,"B", TRUE,"C")',
      keyPoints: [
        BilingualText(hi: '`IFS` में अंतिम डिफॉल्ट शर्त के रूप में `TRUE` लिखा जाता है।', en: 'Add a final `TRUE` condition in `IFS` as an explicit fallback branch.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n6',
      tag: BilingualText(hi: 'PivotTable', en: 'PivotTable'),
      heading: BilingualText(
        hi: '6. PivotTable और डेटा सारांशीकरण',
        en: '6. PivotTables & Dynamic Summarization',
      ),
      content: BilingualText(
        hi: 'PivotTable हजारों पंक्तियों के कच्चे लेन-देन डेटा को कुछ ही सेकंड में बिना कोई फॉर्मूला लिखे ड्रैग-एंड-ड्रॉप द्वारा संक्षेपित कर देती है। इसके चार मुख्य क्षेत्र होते हैं: Filters, Columns, Rows और Values। आप तिथियों को महीना/तिमाही/वर्ष में ग्रुप कर सकते हैं, `% of Grand Total` देख सकते हैं, और Calculated Field द्वारा लाभ मार्जिन जैसे नए मापदंड जोड़ सकते हैं।',
        en: 'PivotTables summarize tens of thousands of raw transaction rows in seconds using drag-and-drop without manual formulas. Its four quadrants are Filters, Columns, Rows, and Values. You can group dates by month/quarter/year, display values as `% of Grand Total`, and add custom Calculated Fields such as Profit Margin.',
        simpleHi: 'मान लीजिए आपके पास 50,000 बिक्री बिलों की भारी शीट है और 5 मिनट में ज़ोन-वाइज़ और महीने-वाइज़ समरी चाहिए। एक भी फॉर्मूला मत लिखो—सीधे PivotTable बनाओ! बस चार बॉक्स (`Filters`, `Columns`, `Rows`, `Values`) में फील्ड्स ड्रैग करो और डेटा मिनटों में निचुड़कर तैयार हो जाता है। बस इतना ध्यान रखो कि हर कॉलम का नाम यूनिक हो और कोई खाली रो या मर्ज सेल न हो।',
        simpleEn: 'Got 50,000 messy transaction rows and five minutes before a meeting? PivotTables are pure magic—zero manual formulas required. Just drag fields into Filters, Columns, Rows, and Values to slice by region, month, or profit margin in seconds. One strict prep step: give every column a unique header and never leave blank rows or merged cells in your source data.',
      ),
      steps: [
        BilingualText(hi: 'डेटा को `Ctrl + T` द्वारा Excel Table बनाएं (कोई खाली रो/कॉलम न रखें)।', en: 'Convert clean tabular data (no blank rows/headers) into an Excel Table via `Ctrl + T`.'),
        BilingualText(hi: 'Insert -> PivotTable -> New Worksheet चुनें।', en: 'Go to Insert -> PivotTable -> place on a new worksheet.'),
        BilingualText(hi: 'क्षेत्रीय नाम Rows में, वर्ष Columns में, और बिक्री Values में ड्रैग करें।', en: 'Drag Region to Rows, Year to Columns, and Sales Amount to Values.'),
        BilingualText(hi: 'नया डेटा जोड़ने के बाद `Alt + F5` से Refresh करें।', en: 'Refresh PivotTable calculations via `Alt + F5` whenever source data updates.'),
      ],
      keyPoints: [
        BilingualText(hi: 'स्रोत डेटा में हमेशा प्रत्येक कॉलम का अद्वितीय हेडर होना चाहिए।', en: 'Source data must have unique column headers and zero merged cells.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n7',
      tag: BilingualText(hi: 'विजुअलाइजेशन', en: 'PivotCharts'),
      heading: BilingualText(
        hi: '7. PivotCharts, Slicers और Timelines',
        en: '7. PivotCharts, Slicers & Timelines',
      ),
      content: BilingualText(
        hi: 'PivotChart सीधे PivotTable से जुड़ी होती है—जैसे ही टेबल फिल्टर होती है, चार्ट तुरंत अपडेट हो जाता है। रिपोर्ट को इंटरैक्टिव बनाने के लिए Slicers (श्रेणी के लिए विजुअल बटन) और Timeline (तारीख/माह चुनने वाला स्लाइडर) जोड़ें। `Report Connections` विकल्प के जरिए एक ही Slicer को कई PivotTables से जोड़ा जा सकता है।',
        en: 'A PivotChart links directly to a PivotTable, refreshing visuals instantaneously on every filter action. Add Slicers for one-click category filtering and Timelines for date-range sliders. Using `Report Connections`, a single Slicer can drive multiple PivotTables and PivotCharts across an entire dashboard simultaneously.',
        simpleHi: 'यहीं से आपकी Excel शीट एक असली इंटरैक्टिव डैशबोर्ड जैसा फील देने लगती है! PivotChart को PivotTable से जोड़ दो, ऊपर सुंदर क्लिक करने वाले बटन यानी Slicers लगा दो, और महीनों के लिए Timeline स्लाइडर डाल दो। सबसे ज़बरदस्त ट्रिक: Slicer पर राइट-क्लिक करके `Report Connections` सेट कर दो—फिर एक बटन दबाते ही पूरा डैशबोर्ड एक साथ अपडेट हो जाएगा।',
        simpleEn: 'This is where your spreadsheet transforms into a real interactive app. Connect PivotCharts to your PivotTables, drop in clickable Slicers for categories, and add a Timeline slider for dates. The killer trick is `Report Connections`—hook one Slicer up to multiple PivotTables, and a single click updates every chart on your dashboard simultaneously.',
      ),
      keyPoints: [
        BilingualText(hi: 'क्लीन डिजाइन के लिए PivotChart के Field Buttons हाइड करें और ग्रिडलाइन हल्की रखें।', en: 'Hide redundant PivotChart Field Buttons and minimize clutter for executive readability.'),
        BilingualText(hi: 'ट्रेंड के लिए Line Chart, तुलना के लिए Bar/Column, और संरचना के लिए Stacked Bar चुनें।', en: 'Pick Line charts for trends, Column/Bar for comparisons, and avoid overloaded Pie charts.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n8',
      tag: BilingualText(hi: 'डेटा गुणवत्ता', en: 'Validation'),
      heading: BilingualText(
        hi: '8. Data Validation और डिपेंडेंट ड्रॉपडाउन',
        en: '8. Data Validation & Dependent Dropdown Lists',
      ),
      content: BilingualText(
        hi: 'खराब इनपुट (जैसे "Delhi", "delhi ", "Delhii") PivotTable के नतीजे बिगाड़ देता है। `Data -> Data Validation` इनपुट पर नियम लगाता है: निश्चित संख्या सीमा, वैध तिथि, कस्टम फॉर्मूला, या ड्रॉपडाउन सूची (List)। `INDIRECT()` फंक्शन के साथ डिपेंडेंट ड्रॉपडाउन बनाए जा सकते हैं—उदाहरण के लिए राज्य चुनने पर केवल उसी राज्य के शहर दिखें।',
        en: 'Inconsistent entries (like "Delhi", "delhi ", "Delhii") fragment PivotTable summaries. `Data -> Data Validation` restricts allowed inputs to ranges, dates, custom formulas, or controlled dropdown lists. Pairing Validation with `INDIRECT()` creates cascading dependent dropdowns—selecting a State filters the City list automatically.',
        simpleHi: 'टीम के तीन लोग एक ही शहर को `"Delhi"`, `"delhi "` और `"Delhii"` लिख दें, तो PivotTable उसे तीन अलग शहर मानकर पूरी रिपोर्ट बिगाड़ देती है। Data Validation गेट पर ही ताला लगा देता है—सिर्फ तय लिस्ट से ड्रॉपडाउन चुनने दो, या कस्टम फॉर्मूले से डुप्लीकेट ID ब्लॉक कर दो। `INDIRECT()` जोड़कर तो आप ऐसा स्मार्ट फॉर्म बना सकते हैं कि स्टेट चुनते ही दूसरे ड्रॉपडाउन में सिर्फ उसी के शहर दिखें।',
        simpleEn: 'All it takes is `"Delhi"`, `"delhi "`, and `"Delhii"` in one column to split your PivotTable totals into nonsense. Data Validation stops bad data at the gate with clean dropdowns, number/date limits, and duplicate-blocking formulas. Pair it with `INDIRECT()` to build cascading dropdowns—pick a State, and the City list automatically adjusts.',
      ),
      codeSnippet:
          '// Custom validation to prevent duplicate IDs in A2:A500\n=COUNTIF(\$A\$2:\$A\$500, A2)=1\n// Dependent dropdown source when cell B2 contains a named range\n=INDIRECT(B2)',
      keyPoints: [
        BilingualText(hi: 'Input Message उपयोगकर्ता का मार्गदर्शन करता है और Error Alert गलत मान रोकता है।', en: 'Input Messages guide users; Stop Error Alerts block invalid entries strictly.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n9',
      tag: BilingualText(hi: 'फॉर्मेटिंग', en: 'Conditional'),
      heading: BilingualText(
        hi: '9. कंडीशनल फॉर्मेटिंग और स्पार्कलाइन',
        en: '9. Conditional Formatting & Sparklines',
      ),
      content: BilingualText(
        hi: 'कंडीशनल फॉर्मेटिंग डेटा के पैटर्न और जोखिम को तुरंत उजागर करती है। कलर स्केल (Color Scales), डेटा बार (Data Bars), और आइकन सेट (Traffic Lights) के अलावा आप कस्टम फॉर्मूले से पूरी पंक्ति (Entire Row) हाइलाइट कर सकते हैं। स्पार्कलाइन एक ही सेल के भीतर फिट होने वाले मिनी चार्ट होते हैं जो मासिक ट्रेंड संक्षेप में दिखाते हैं।',
        en: 'Conditional Formatting highlights trends, outliers, and threshold breaches dynamically. Beyond Color Scales, Data Bars, and Icon Sets, formula-based rules highlight entire rows matching critical conditions (e.g., overdue invoices). Sparklines embed tiny trend graphs inside single cells for compact KPI tables.',
        simpleHi: 'इंसानी आँख नंबरों से ज़्यादा रंगों को तेज़ी से पकड़ती है। Conditional Formatting से आप तय कर सकते हो कि जैसे ही किसी बिल की स्थिति `"Delayed"` हो, पूरी की पूरी रो लाल हो जाए (बस कॉलम को `\$F2` से लॉक करो)। साथ में सेल के अंदर छोटे मिनी-ग्राफ यानी Sparklines डाल दो—मैनेजमेंट को एक नज़र में पता चल जाएगा कि कौन-सा प्रोडक्ट ऊपर जा रहा है और कौन-सा नीचे।',
        simpleEn: 'Eyes spot colors way faster than rows of numbers. With Conditional Formatting, you can flag overdue bills automatically—even highlighting the entire row using a formula like `=\$F2="Delayed"` so the column stays locked. Add Sparklines for tiny in-cell trend lines, and anyone scanning your KPI table sees winners and warnings at a glance.',
      ),
      codeSnippet:
          '// Highlight entire row if Status column (F) equals "Delayed"\n=\$F2="Delayed"',
      keyPoints: [
        BilingualText(hi: 'पूरी रो हाइलाइट करने के लिए कॉलम अक्षर से पहले `\$` लगाएं (`\$F2`)।', en: 'Lock the column letter with `\$` (`\$F2`) when applying a rule across an entire row.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n10',
      tag: BilingualText(hi: 'स्वचालन', en: 'Macros'),
      heading: BilingualText(
        hi: '10. Macros रिकॉर्डिंग और सुरक्षा (`.xlsm`)',
        en: '10. Recording Macros & Macro-Enabled Workbooks (`.xlsm`)',
      ),
      content: BilingualText(
        hi: 'यदि आपको हर सप्ताह एक ही तरह की फॉर्मेटिंग, फिल्टरिंग और रिपोर्ट निर्यात करनी पड़ती है, तो Excel Macro आपके क्रियाकलापों को VBA कोड के रूप में रिकॉर्ड कर एक क्लिक में दोहरा देता है। मैक्रो वाली फाइल को हमेशा `.xlsm` (Excel Macro-Enabled Workbook) फॉर्मेट में सहेजना अनिवार्य है, वरना `.xlsx` में सेव करने पर सभी मैक्रो हट जाते हैं।',
        en: 'Macros automate repetitive weekly formatting, sorting, and export routines by recording your clicks as VBA instructions. Workbooks containing macros must be saved in `.xlsm` (Macro-Enabled Workbook) format; saving as standard `.xlsx` permanently strips all macro code.',
        simpleHi: 'अगर हर सोमवार आप एक ही तरह से कॉलम सेट करते हो, हेडर रंगते हो और PDF बनाते हो—तो रुक जाओ! Macro Recorder चालू करो और वह काम एक बार कर दो। Excel आपके हर क्लिक को VBA कोड में रिकॉर्ड कर लेगा; अगले हफ्ते बस एक क्लिक और काम खत्म! सबसे ज़रूरी चेतावनी: फाइल हमेशा `.xlsm` में सेव करना, वरना `.xlsx` में सेव करते ही सारी मेहनत उड़ जाएगी।',
        simpleEn: 'If you do the exact same formatting, filtering, and exporting every Monday morning, stop doing it by hand. Hit Record Macro once—Excel saves your clicks as reusable VBA steps so next week it takes one button press. Just don\'t forget the #1 rule: always save as `.xlsm`, because standard `.xlsx` silently wipes all your macros.',
      ),
      keyPoints: [
        BilingualText(hi: 'Developer टैब को File -> Options -> Customize Ribbon से सक्रिय करें।', en: 'Enable the Developer tab under File -> Options -> Customize Ribbon.'),
        BilingualText(hi: 'Use Relative References विकल्प से मैक्रो अलग-अलग पंक्तियों पर लचीले ढंग से चलता है।', en: 'Toggle Use Relative References so macros adapt to varying cursor positions.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n11',
      tag: BilingualText(hi: 'VBA', en: 'VBA Basics'),
      heading: BilingualText(
        hi: '11. VBA (Visual Basic for Applications) परिचय',
        en: '11. Introduction to VBA Scripting',
      ),
      content: BilingualText(
        hi: '`Alt + F11` दबाने पर Visual Basic Editor (VBE) खुलता है जहां आप रिकॉर्ड किए गए मैक्रो को संपादित कर सकते हैं या नया `Sub` प्रोसीजर लिख सकते हैं। VBA में ऑब्जेक्ट हायरार्की `Application -> Workbook -> Worksheet -> Range` होती है। लूप (`For Each`) और कंडीशन (`If...Then`) की मदद से सैकड़ों शीट को सेकंडों में प्रोसेस किया जा सकता है।',
        en: 'Pressing `Alt + F11` opens the Visual Basic Editor (VBE), where recorded macros can be refined or new `Sub` procedures written from scratch. VBA navigates Excel\'s object hierarchy: `Application -> Workbook -> Worksheet -> Range`. Loops and conditionals enable batch updates across hundreds of sheets in seconds.',
        simpleHi: 'Macros से एक कदम आगे है VBA—यानी Excel का असली कंट्रोल रूम (`Alt + F11`)। यहां आप रिकॉर्ड किए गए कोड को सुधार सकते हैं या `For Each` लूप और `If...Then` शर्तों के साथ अपना स्मार्ट कोड लिख सकते हैं। बस ऑब्जेक्ट का रास्ता याद रखो: `Application -> Workbook -> Worksheet -> Range`। फिर चाहे 50 शीट अपडेट करनी हों या हज़ारों सेल्स रंगने हों, सब पलक झपकते हो जाता है।',
        simpleEn: 'VBA is the engine behind Macros—hit `Alt + F11` to step inside the Visual Basic Editor. Once you grasp the simple chain `Application -> Workbook -> Worksheet -> Range`, adding a quick `For Each` loop and `If...Then` check lets you update dozens of sheets or flag thousands of cells in a fraction of a second.',
      ),
      codeSnippet:
          'Sub HighlightHighSales()\n    Dim cell As Range\n    For Each cell In Range("D2:D100")\n        If cell.Value >= 50000 Then\n            cell.Interior.Color = vbGreen\n        End If\n    Next cell\nEnd Sub',
      keyPoints: [
        BilingualText(hi: 'तेज़ प्रदर्शन के लिए बड़े मैक्रो में `Application.ScreenUpdating = False` उपयोग करें।', en: 'Set `Application.ScreenUpdating = False` during heavy loops to dramatically speed execution.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n12',
      tag: BilingualText(hi: 'डैशबोर्ड', en: 'KPI Dashboard'),
      heading: BilingualText(
        hi: '12. इंटरैक्टिव KPI डैशबोर्ड आर्किटेक्चर',
        en: '12. Designing an Executive KPI Dashboard',
      ),
      content: BilingualText(
        hi: 'एक पेशेवर Excel डैशबोर्ड को तीन स्पष्ट शीट लेयर्स में बांटा जाता है: 1) `Data` (कच्ची Excel Table), 2) `Calc` (सहायक PivotTables व `SUMIFS` गणनाएं), और 3) `Dashboard` (केवल KPI कार्ड, चार्ट, Slicers व Timeline)। ग्रिडलाइन छुपाना, एकसमान कलर पैलेट (2–3 रंग), और सही शीर्षक डैशबोर्ड को बोर्डरूम-रेडी बनाते हैं।',
        en: 'A maintainable Excel dashboard separates architecture into three sheets: 1) `Data` (raw normalized Excel Table), 2) `Calc` (hidden engine containing PivotTables and formula aggregations), and 3) `Dashboard` (clean presentation canvas with KPI cards, charts, Slicers, and Timelines). Hiding gridlines and using a restrained 2–3 color palette ensures instant clarity.',
        simpleHi: 'कच्चे डेटा और फाइनल चार्ट्स को एक ही शीट पर कभी मत ठूंसीए! असली प्रोफेशनल हमेशा 3-लेयर आर्किटेक्चर रखते हैं: `Data` (साफ रॉ टेबल), `Calc` (छुपी हुई शीट जिसमें सारे PivotTables व `SUMIFS` चलें), और `Dashboard` (सिर्फ चमकदार KPI कार्ड्स, चार्ट्स व Slicers)। ग्रिडलाइंस छुपा दो, सिर्फ 2–3 रंग रखो, और आपका डैशबोर्ड सीधे बोर्डरूम प्रेजेंटेशन के लायक दिखेगा।',
        simpleEn: 'Never cram raw data, messy formulas, and charts onto one crowded sheet. Real analysts split every dashboard into three layers: `Data` (clean raw Excel Table), `Calc` (behind-the-scenes PivotTables and formulas), and `Dashboard` (only polished KPI cards, charts, and Slicers). Hide gridlines, stick to 2–3 calm colors, and your workbook instantly looks executive-ready.',
      ),
      keyPoints: [
        BilingualText(hi: 'KPI कार्ड में मुख्य मान के साथ लक्ष्य से तुलना (MoM / YoY % बदलाव) दिखाएं।', en: 'Pair headline KPI values with variance indicators such as MoM or YoY % change.'),
        BilingualText(hi: 'समान आकार के चार्ट अलाइन करने हेतु `Alt` दबाकर ड्रैग करें (Snap to Grid)।', en: 'Hold `Alt` while dragging charts or slicers to snap cleanly to worksheet grid borders.'),
      ],
    ),
    NoteSection(
      id: 'adca_2_n13',
      tag: BilingualText(hi: 'डेटा क्लीनिंग', en: 'Data Cleaning'),
      heading: BilingualText(
        hi: '13. डेटा क्लीनिंग: Text फंक्शन, Flash Fill व What-If',
        en: '13. Data Cleaning, Flash Fill & What-If Analysis',
      ),
      content: BilingualText(
        hi: 'विश्लेषण से पहले गंदा डेटा साफ करना आवश्यक है। `TRIM()` अतिरिक्त स्पेस हटाता है, `CLEAN()` अदृश्य करैक्टर निकालता है, `PROPER()` सही केस देता है, और `Flash Fill` (`Ctrl + E`) पैटर्न पहचानकर नाम या कोड स्वतः अलग करता है। वित्तीय योजना के लिए `Goal Seek` (लक्षित आउटपुट हेतु आवश्यक इनपुट खोजना) और `Scenario Manager` बेहद उपयोगी हैं।',
        en: 'Clean input guarantees trustworthy analytics. `TRIM()` strips stray spaces, `CLEAN()` deletes non-printable characters, `PROPER()` standardizes capitalization, and Flash Fill (`Ctrl + E`) extracts patterns automatically. For forecasting, `Goal Seek` back-calculates the required input to achieve a target result, while Scenario Manager compares best/base/worst cases.',
        simpleHi: 'डेटा एनालिसिस का 60% समय पहले डेटा की सफ़ाई में जाता है—क्योंकि गंदे डेटा से रिपोर्ट भी गलत ही निकलती है। `=PROPER(TRIM(CLEAN(A2)))` आपका रामबाण कॉम्बो है जो फालतू स्पेस, अजीब सिंबल और गलत कैपिटल लेटर्स एक साथ सुधार देता है। नाम अलग करने के लिए `Ctrl + E` (Flash Fill) जादू जैसा काम करता है। और बिज़नेस टारगेट निकालने के लिए `Goal Seek` बता देता है कि "इतना प्रॉफिट चाहिए तो कितनी सेल्स करनी होगी।"',
        simpleEn: 'Ask any analyst: garbage in, garbage out. Before building charts, run the golden cleanup trio `=PROPER(TRIM(CLEAN(A2)))` to zap extra spaces, invisible junk characters, and messy casing. Press `Ctrl + E` (Flash Fill) to split names or codes in seconds without a formula. For planning, `Goal Seek` works backward to tell you the exact input needed to hit your target profit.',
      ),
      codeSnippet:
          '=PROPER(TRIM(CLEAN(A2)))\n=TEXTJOIN(", ", TRUE, B2:D2)',
      keyPoints: [
        BilingualText(hi: '`Remove Duplicates` से दोहराई गई रिकॉर्ड पंक्तियाँ एक क्लिक में हटाएं।', en: 'Use Data -> Remove Duplicates to deduplicate transaction keys quickly.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'PivotTable', en: 'PivotTable'),
      definition: BilingualText(
        hi: 'विशाल डेटा को बिना फॉर्मूले के ग्रुप, फिल्टर और संक्षेप में देखने वाला इंटरैक्टिव Excel टूल।',
        en: 'An interactive summarization table that groups, pivots, and aggregates large datasets without manual formulas.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Slicer', en: 'Slicer'),
      definition: BilingualText(
        hi: 'PivotTable और PivotChart को एक क्लिक से फिल्टर करने वाले विजुअल बटन कंट्रोल।',
        en: 'On-screen button panels that visually filter one or more connected PivotTables and PivotCharts.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'KPI (Key Performance Indicator)', en: 'KPI (Key Performance Indicator)'),
      definition: BilingualText(
        hi: 'व्यवसाय के प्रमुख लक्ष्य (जैसे राजस्व, ग्रॉस मार्जिन, वृद्धि %) को मापने वाला महत्वपूर्ण मापदंड।',
        en: 'A quantifiable metric tracking strategic performance such as Revenue, Gross Margin, or Churn Rate.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'एब्सोल्यूट रेफरेंस', en: 'Absolute Reference'),
      definition: BilingualText(
        hi: '`\$` चिन्ह से लॉक किया गया सेल पता (`\$A\$1`) जो कॉपी करने पर नहीं बदलता।',
        en: 'A cell reference locked with dollar signs (`\$A\$1`) so it remains fixed when copied.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Data Validation', en: 'Data Validation'),
      definition: BilingualText(
        hi: 'सेल में स्वीकार्य इनपुट के नियम (सूची, सीमा, तिथि) निर्धारित कर त्रुटियां रोकने की सुविधा।',
        en: 'Feature restricting cell entry to permitted types, numeric ranges, or dropdown lists.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'VBA (Visual Basic for Applications)', en: 'VBA'),
      definition: BilingualText(
        hi: 'Microsoft Office में मैक्रो और स्वचालन स्क्रिप्ट लिखने की प्रोग्रामिंग भाषा।',
        en: 'Event-driven programming language embedded inside Excel for automating complex workflows.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Goal Seek', en: 'Goal Seek'),
      definition: BilingualText(
        hi: 'वांछित फॉर्मूला परिणाम पाने के लिए आवश्यक इनपुट मान को स्वतः खोजने वाला What-If टूल।',
        en: 'A What-If tool that solves backward for the input value required to reach a target formula outcome.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'स्पार्कलाइन (Sparkline)', en: 'Sparkline'),
      definition: BilingualText(
        hi: 'किसी एक सेल के भीतर बना छोटा लाइन या कॉलम चार्ट जो डेटा ट्रेंड दर्शाता है।',
        en: 'A miniature chart placed inside a single cell to display directional trends compactly.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'VLOOKUP बनाम INDEX-MATCH बनाम XLOOKUP',
        en: 'VLOOKUP vs INDEX-MATCH vs XLOOKUP',
      ),
      headers: [
        BilingualText(hi: 'क्षमता', en: 'Capability'),
        BilingualText(hi: 'VLOOKUP', en: 'VLOOKUP'),
        BilingualText(hi: 'INDEX-MATCH', en: 'INDEX-MATCH'),
        BilingualText(hi: 'XLOOKUP', en: 'XLOOKUP'),
      ],
      rows: [
        [
          BilingualText(hi: 'बाईं ओर खोज', en: 'Left Lookup'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
        ],
        [
          BilingualText(hi: 'डिफॉल्ट मिलान', en: 'Default Match'),
          BilingualText(hi: 'Approximate', en: 'Approximate'),
          BilingualText(hi: 'स्पष्ट 0 देना आवश्यक', en: 'Explicit 0 required'),
          BilingualText(hi: 'Exact Match', en: 'Exact Match'),
        ],
        [
          BilingualText(hi: 'इनबिल्ट त्रुटि हैंडलिंग', en: 'Built-in Not Found'),
          BilingualText(hi: 'नहीं (`IFERROR` चाहिए)', en: 'No (needs `IFERROR`)'),
          BilingualText(hi: 'नहीं (`IFNA` चाहिए)', en: 'No (needs `IFNA`)'),
          BilingualText(hi: 'हाँ (`if_not_found`)', en: 'Yes (`if_not_found`)'),
        ],
        [
          BilingualText(hi: 'कॉलम इंसर्ट सुरक्षा', en: 'Insert-Column Safe'),
          BilingualText(hi: 'टूट सकता है', en: 'Breaks easily'),
          BilingualText(hi: 'सुरक्षित', en: 'Safe'),
          BilingualText(hi: 'सुरक्षित', en: 'Safe'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'प्रमुख Excel त्रुटि कोड और उनके समाधान',
        en: 'Common Excel Error Codes & Fixes',
      ),
      headers: [
        BilingualText(hi: 'त्रुटि कोड', en: 'Error Code'),
        BilingualText(hi: 'कारण', en: 'Cause'),
        BilingualText(hi: 'समाधान', en: 'Resolution'),
      ],
      rows: [
        [
          BilingualText(hi: '#N/A', en: '#N/A'),
          BilingualText(hi: 'लुकअप मान नहीं मिला', en: 'Lookup value not found'),
          BilingualText(hi: 'स्पेस जांचें या `IFNA` लगाएं', en: 'Trim spaces or wrap in `IFNA`'),
        ],
        [
          BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
          BilingualText(hi: 'शून्य या खाली सेल से विभाजन', en: 'Division by zero or blank'),
          BilingualText(hi: '`IFERROR(A/B, 0)` प्रयोग करें', en: 'Wrap with `IFERROR(A/B, 0)`'),
        ],
        [
          BilingualText(hi: '#REF!', en: '#REF!'),
          BilingualText(hi: 'संदर्भित रो/कॉलम डिलीट हो गया', en: 'Referenced cell deleted'),
          BilingualText(hi: 'फॉर्मूला रेंज पुनः जोड़ें', en: 'Repair deleted reference'),
        ],
        [
          BilingualText(hi: '#VALUE!', en: '#VALUE!'),
          BilingualText(hi: 'गलत डेटा टाइप (टेक्स्ट से गणित)', en: 'Wrong data type in formula'),
          BilingualText(hi: 'संख्यात्मक फॉर्मेट जांचें', en: 'Convert text numbers properly'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: '3-लेयर इंटरैक्टिव Excel डैशबोर्ड आर्किटेक्चर',
        en: '3-Layer Interactive Excel Dashboard Architecture',
      ),
      ascii: '''[Sheet 1: RAW DATA]  (Ctrl+T Excel Table, Validated Inputs)
         |
         v
[Sheet 2: CALC ENGINE]  (PivotTables + SUMIFS/XLOOKUP + KPI Formulas)
         |
         v
[Sheet 3: DASHBOARD]  (KPI Cards + PivotCharts + Slicers + Timeline)
                             ^
                             |--- Report Connections sync all visuals''',
      caption: BilingualText(
        hi: 'डेटा, गणना और प्रस्तुति को अलग रखने से डैशबोर्ड सुरक्षित और आसानी से अपडेट करने योग्य बनता है।',
        en: 'Separating raw data, calculations, and visuals keeps dashboards scalable and error-free.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'INDEX-MATCH कार्य प्रवाह',
        en: 'INDEX-MATCH Execution Flow',
      ),
      ascii: '''Lookup Key ("EMP-104")
        |
        v
[MATCH("EMP-104", C2:C100, 0)] ---> returns Row Position (e.g., 14)
                                              |
                                              v
[INDEX(A2:A100, 14)]           ---> returns Employee Name at Row 14''',
      caption: BilingualText(
        hi: 'MATCH केवल स्थान संख्या निकालता है और INDEX उस पंक्ति से कोई भी बायां या दायां मान लौटाता है।',
        en: 'MATCH resolves the row position; INDEX fetches the value from any target column.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + T : Convert data range into an Excel Table',
    'F4 : Toggle Relative / Absolute / Mixed reference (\$)',
    'Alt + N + V : Insert PivotTable',
    'Alt + F5 : Refresh active PivotTable',
    'Ctrl + E : Trigger Flash Fill',
    'Alt + F11 : Open VBA Editor (VBE)',
    'Ctrl + Shift + L : Toggle AutoFilter',
    'Alt + = : Insert AutoSum formula',
    'Ctrl + ; : Insert current static date',
  ],
  summaryPoints: [
    BilingualText(hi: 'Excel Table (`Ctrl + T`) डैशबोर्ड और PivotTable को डायनामिक विस्तार क्षमता देती है।', en: 'Excel Tables (`Ctrl + T`) give PivotTables and dashboards automatic range expansion.'),
    BilingualText(hi: '`INDEX-MATCH` और `XLOOKUP` दोनों बाएं-से-दाएं और दाएं-से-बाएं सुरक्षित लुकअप करते हैं।', en: '`INDEX-MATCH` and `XLOOKUP` perform bidirectional lookups resilient to column changes.'),
    BilingualText(hi: '`SUMIFS` में पहला तर्क हमेशा `sum_range` होता है।', en: 'In `SUMIFS`, `sum_range` always appears as the very first argument.'),
    BilingualText(hi: '`IFERROR` और `IFNA` डैशबोर्ड को कच्चे त्रुटि कोड से बचाते हैं।', en: '`IFERROR` and `IFNA` keep executive dashboards free of raw error codes.'),
    BilingualText(hi: 'एक ही Slicer को `Report Connections` द्वारा कई PivotCharts से जोड़ा जाता है।', en: 'One Slicer synchronizes multiple PivotCharts through `Report Connections`.'),
    BilingualText(hi: 'मैक्रो युक्त वर्कबुक हमेशा `.xlsm` एक्सटेंशन में सहेजनी चाहिए।', en: 'Workbooks containing macros must always be saved in `.xlsm` format.'),
    BilingualText(hi: 'डेटा, गणना और डैशबोर्ड को अलग-अलग शीट में रखना सर्वोत्तम अभ्यास है।', en: 'Separating Data, Calculation, and Presentation layers creates maintainable dashboards.'),
  ],
  practicals: [
    PracticalTask(
      id: 'adca_2_p1',
      title: BilingualText(
        hi: 'INDEX-MATCH और SUMIFS के साथ सेल्स ट्रैकर',
        en: 'Sales Tracker Using INDEX-MATCH & SUMIFS',
      ),
      objective: BilingualText(
        hi: 'डायनामिक लुकअप और बहु-शर्त सारांश फॉर्मूलों का व्यावहारिक निर्माण करना।',
        en: 'Build a dynamic sales summary combining exact lookups, error trapping, and multi-criteria totals.',
      ),
      toolName: 'Microsoft Excel / LibreOffice Calc',
      duration: '40 mins',
      steps: [
        BilingualText(hi: '100 बिक्री पंक्तियों (Date, Region, Product, Rep, Units, Revenue) को Excel Table में बदलें।', en: 'Format 100 sales rows (Date, Region, Product, Rep, Units, Revenue) as an Excel Table.'),
        BilingualText(hi: 'सारांश शीट पर Region व Product का Data Validation ड्रॉपडाउन बनाएं।', en: 'Add Data Validation dropdowns for Region and Product on a Summary sheet.'),
        BilingualText(hi: '`SUMIFS` द्वारा चयनित Region और Product की कुल बिक्री निकालें।', en: 'Use `SUMIFS` to compute revenue matching both dropdown selections.'),
        BilingualText(hi: '`IFNA(INDEX-MATCH)` द्वारा किसी Invoice ID का प्रतिनिधि नाम खोजें।', en: 'Retrieve Sales Rep names safely using `IFNA` wrapping `INDEX-MATCH`.'),
      ],
      expectedOutput: BilingualText(
        hi: 'एक स्वच्छ सारांश शीट जो ड्रॉपडाउन बदलते ही बिना त्रुटि के तुरंत अपडेट होती है।',
        en: 'An error-free interactive sales tracker updating dynamically on dropdown changes.',
      ),
    ),
    PracticalTask(
      id: 'adca_2_p2',
      title: BilingualText(
        hi: 'फॉर्मेटिंग ऑटोमेशन Macro और VBA बटन',
        en: 'Report Formatting Macro & VBA Button',
      ),
      objective: BilingualText(
        hi: 'एक क्लिक में रिपोर्ट हेडर, करेंसी फॉर्मेट और बॉर्डर सेट करने वाला मैक्रो तैयार करना।',
        en: 'Record and refine a reusable formatting macro triggered from a worksheet button.',
      ),
      toolName: 'Microsoft Excel (.xlsm)',
      duration: '30 mins',
      steps: [
        BilingualText(hi: 'Developer -> Record Macro शुरू करें और नाम `FormatReport` रखें।', en: 'Start Developer -> Record Macro and name it `FormatReport`.'),
        BilingualText(hi: 'हेडर को बोल्ड/कलर, राशि को `₹ #,##0`, और कॉलम AutoFit करें।', en: 'Style headers, format revenue as currency, and AutoFit columns.'),
        BilingualText(hi: 'रिकॉर्डिंग रोककर एक Shape बटन जोड़ें और उस पर मैक्रो असाइन करें।', en: 'Stop recording, insert a button shape, and assign `FormatReport` to it.'),
        BilingualText(hi: 'फाइल को `.xlsm` फॉर्मेट में सेव करके दोबारा खोलकर परीक्षण करें।', en: 'Save as `.xlsm`, reopen, and test one-click execution.'),
      ],
      expectedOutput: BilingualText(
        hi: 'बटन क्लिक करते ही कच्चा डेटा पेशेवर तालिका में परिवर्तित हो जाए।',
        en: 'A working `.xlsm` template transforming raw tables into formatted reports in one click.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr2',
      title: BilingualText(
        hi: 'इंटरैक्टिव रिटेल सेल्स KPI डैशबोर्ड',
        en: 'Interactive Retail Sales KPI Dashboard',
      ),
      summary: BilingualText(
        hi: 'PivotTables, PivotCharts, Slicers, Timeline और कंडीशनल फॉर्मेटिंग का उपयोग करके एक सिंगल-स्क्रीन प्रबंधन डैशबोर्ड तैयार करें।',
        en: 'Design a single-screen executive sales dashboard driven by PivotTables, PivotCharts, linked Slicers, and a date Timeline.',
      ),
      difficulty: 'Advanced',
      estimatedHours: '4 Hours',
      technologies: ['Excel Tables', 'PivotTables', 'Slicers', 'SUMIFS', 'Conditional Formatting'],
      deliverables: [
        BilingualText(hi: '3-शीट संरचना वाली `.xlsx` डैशबोर्ड वर्कबुक।', en: '3-sheet structured `.xlsx` dashboard workbook.'),
        BilingualText(hi: '4 KPI कार्ड्स (Revenue, Orders, AOV, Profit %).', en: '4 dynamic KPI cards (Revenue, Orders, AOV, Profit %).'),
      ],
      steps: [
        BilingualText(hi: 'कच्चे ऑर्डर डेटा को साफ कर `OrdersTbl` नाम से Excel Table बनाएं।', en: 'Clean raw order rows and convert into an Excel Table named `OrdersTbl`.'),
        BilingualText(hi: 'Calc शीट पर Region, Category और Monthly Trend के लिए तीन PivotTables बनाएं।', en: 'Create three PivotTables on the Calc sheet for Region, Category, and Monthly Trend.'),
        BilingualText(hi: 'Dashboard शीट पर चार्ट, KPI कार्ड, Region Slicer और Date Timeline व्यवस्थित करें।', en: 'Arrange KPI cards, PivotCharts, Region Slicer, and Timeline on the Dashboard sheet.'),
        BilingualText(hi: '`Report Connections` से सभी Slicers को तीनों PivotTables से जोड़ें और ग्रिडलाइन छुपाएं।', en: 'Link Slicers to all PivotTables via `Report Connections` and hide gridlines.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'जब `C2` में कर्मचारी कोड हो और `A2:A50` में नाम तथा `C2:C50` में कोड हों, तो `VLOOKUP` क्यों काम नहीं करता और इसका सही फॉर्मूला क्या है?',
        en: 'If Employee Name sits in `A2:A50` and Code in `C2:C50`, why does `VLOOKUP` fail and what formula solves it?',
      ),
      answer: BilingualText(
        hi: '`VLOOKUP` केवल दाएं कॉलम से मान ला सकता है। सही समाधान: `=INDEX(A2:A50, MATCH(F2, C2:C50, 0))` या `=XLOOKUP(F2, C2:C50, A2:A50, "Not Found")`।',
        en: '`VLOOKUP` only looks rightward. Use `=INDEX(A2:A50, MATCH(F2, C2:C50, 0))` or `=XLOOKUP(F2, C2:C50, A2:A50, "Not Found")`.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'आप कैसे सुनिश्चित करेंगे कि एक ही Slicer डैशबोर्ड के तीनों PivotCharts को एक साथ फिल्टर करे?',
        en: 'How do you link a single Slicer to filter three PivotCharts simultaneously?',
      ),
      answer: BilingualText(
        hi: 'Slicer पर राइट-क्लिक करें -> `Report Connections` चुनें -> तीनों संबंधित PivotTables के चेकबॉक्स चुनकर OK दबाएं।',
        en: 'Right-click the Slicer -> choose `Report Connections` -> check all three backing PivotTables and click OK.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक यूजर ने Excel मैक्रो वाली फाइल `.xlsx` में सेव की और अगले दिन मैक्रो गायब हो गया। क्यों और क्या करना चाहिए था?',
        en: 'A user saved a macro workbook as `.xlsx` and lost all macros the next day. Why, and what format is required?',
      ),
      answer: BilingualText(
        hi: 'सुरक्षा कारणों से `.xlsx` फॉर्मेट VBA मैक्रो स्टोर नहीं करता। उसे `.xlsm` (Excel Macro-Enabled Workbook) में सेव करना चाहिए था।',
        en: 'For security reasons, `.xlsx` strips all VBA code. It must be saved as `.xlsm` (Excel Macro-Enabled Workbook).',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'adca_2_q1',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा सेल रेफरेंस पंक्ति और स्तंभ दोनों को लॉक करता है?', en: 'Which cell reference locks both the column and row when copied?'),
      options: [
        BilingualText(hi: 'A1', en: 'A1'),
        BilingualText(hi: '\$A1', en: '\$A1'),
        BilingualText(hi: 'A\$1', en: 'A\$1'),
        BilingualText(hi: '\$A\$1', en: '\$A\$1'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(hi: 'दोनों से पहले `\$` लगाने से एब्सोल्यूट रेफरेंस बनता है।', en: 'Placing `\$` before both column and row creates an absolute reference.'),
    ),
    ExamQuestion(
      id: 'adca_2_q2',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '`MATCH("Pen", B2:B20, 0)` क्या लौटाता है?', en: 'What does `MATCH("Pen", B2:B20, 0)` return?'),
      options: [
        BilingualText(hi: 'मिलान वाले सेल का मान', en: 'The value inside the matched cell'),
        BilingualText(hi: 'रेंज में मान की सापेक्ष स्थिति संख्या', en: 'Relative numeric position inside the range'),
        BilingualText(hi: 'सेल का रंग कोड', en: 'The cell color code'),
        BilingualText(hi: 'कुल पेन की संख्या', en: 'Total count of pens'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`MATCH` सटीक स्थान संख्या (1-आधारित इंडेक्स) लौटाता है।', en: '`MATCH` returns the 1-based relative index position of the match.'),
    ),
    ExamQuestion(
      id: 'adca_2_q3',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '`SUMIFS` फॉर्मूले में पहला अनिवार्य तर्क कौन-सा है?', en: 'Which argument always comes first in the `SUMIFS` function?'),
      options: [
        BilingualText(hi: 'criteria1', en: 'criteria1'),
        BilingualText(hi: 'criteria_range1', en: 'criteria_range1'),
        BilingualText(hi: 'sum_range', en: 'sum_range'),
        BilingualText(hi: 'logical_test', en: 'logical_test'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`SUMIF` के विपरीत `SUMIFS` में `sum_range` हमेशा सबसे पहले लिखा जाता है।', en: 'Unlike `SUMIF`, `SUMIFS` places `sum_range` as its first argument.'),
    ),
    ExamQuestion(
      id: 'adca_2_q4',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '`XLOOKUP` का डिफॉल्ट `match_mode` क्या होता है?', en: 'What is the default `match_mode` of `XLOOKUP`?'),
      options: [
        BilingualText(hi: 'Exact Match (0)', en: 'Exact Match (0)'),
        BilingualText(hi: 'Approximate smaller (-1)', en: 'Approximate smaller (-1)'),
        BilingualText(hi: 'Wildcard (2)', en: 'Wildcard (2)'),
        BilingualText(hi: 'First greater (1)', en: 'First greater (1)'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`XLOOKUP` डिफॉल्ट रूप से सटीक मिलान (0) करता है।', en: '`XLOOKUP` defaults to Exact Match (0), preventing accidental wrong lookups.'),
    ),
    ExamQuestion(
      id: 'adca_2_q5',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी संख्या को शून्य से भाग देने पर Excel कौन-सी त्रुटि दिखाता है?', en: 'Which error appears when a formula divides by zero?'),
      options: [
        BilingualText(hi: '#REF!', en: '#REF!'),
        BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
        BilingualText(hi: '#NAME?', en: '#NAME?'),
        BilingualText(hi: '#NUM!', en: '#NUM!'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`#DIV/0!` शून्य या खाली हर (denominator) होने पर आता है।', en: '`#DIV/0!` indicates division by zero or an empty cell.'),
    ),
    ExamQuestion(
      id: 'adca_2_q6',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Excel मैक्रो युक्त फाइल का सही फाइल एक्सटेंशन क्या है?', en: 'Which file extension preserves Excel VBA macros?'),
      options: [
        BilingualText(hi: '.xlsx', en: '.xlsx'),
        BilingualText(hi: '.csv', en: '.csv'),
        BilingualText(hi: '.xlsm', en: '.xlsm'),
        BilingualText(hi: '.xltx', en: '.xltx'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`.xlsm` (Macro-Enabled Workbook) मैक्रो कोड को सुरक्षित सहेजता है।', en: '`.xlsm` stores embedded VBA macro modules safely.'),
    ),
    ExamQuestion(
      id: 'adca_2_q7',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'डेटा रेंज को आधिकारिक Excel Table में बदलने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut converts a dataset into an official Excel Table?'),
      options: [
        BilingualText(hi: 'Ctrl + E', en: 'Ctrl + E'),
        BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + K', en: 'Ctrl + K'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`Ctrl + T` (या `Ctrl + L`) Create Table डायलॉग खोलता है।', en: '`Ctrl + T` opens the Create Table dialog.'),
    ),
    ExamQuestion(
      id: 'adca_2_q8',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक ही Slicer को कई PivotTables से जोड़ने के लिए किस विकल्प का उपयोग होता है?', en: 'Which option links one Slicer to multiple PivotTables?'),
      options: [
        BilingualText(hi: 'Data Model Link', en: 'Data Model Link'),
        BilingualText(hi: 'Report Connections', en: 'Report Connections'),
        BilingualText(hi: 'Goal Seek', en: 'Goal Seek'),
        BilingualText(hi: 'Consolidate', en: 'Consolidate'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`Report Connections` एक Slicer को कई PivotTables से सिंक करता है।', en: '`Report Connections` binds a single Slicer to multiple PivotTables.'),
    ),
    ExamQuestion(
      id: 'adca_2_q9',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Excel में VBA एडिटर (VBE) खोलने की शॉर्टकट कुंजी कौन-सी है?', en: 'Which shortcut opens the Visual Basic Editor (VBE) in Excel?'),
      options: [
        BilingualText(hi: 'Alt + F8', en: 'Alt + F8'),
        BilingualText(hi: 'Alt + F11', en: 'Alt + F11'),
        BilingualText(hi: 'Ctrl + F11', en: 'Ctrl + F11'),
        BilingualText(hi: 'Shift + F3', en: 'Shift + F3'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`Alt + F11` VBE खोलता है जबकि `Alt + F8` Macros डायलॉग खोलता है।', en: '`Alt + F11` opens VBE; `Alt + F8` opens the Macro run list.'),
    ),
    ExamQuestion(
      id: 'adca_2_q10',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'टेक्स्ट से अतिरिक्त शुरुआती, अंतिम और दोहरे स्पेस हटाने वाला फंक्शन कौन-सा है?', en: 'Which Excel function strips extra leading, trailing, and double spaces?'),
      options: [
        BilingualText(hi: 'CLEAN', en: 'CLEAN'),
        BilingualText(hi: 'TRIM', en: 'TRIM'),
        BilingualText(hi: 'LEFT', en: 'LEFT'),
        BilingualText(hi: 'MID', en: 'MID'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`TRIM()` अतिरिक्त स्पेस हटाकर शब्दों के बीच केवल एक स्पेस रखता है।', en: '`TRIM()` removes extra spaces while keeping single word separators.'),
    ),
    ExamQuestion(
      id: 'adca_2_q11',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'डिपेंडेंट ड्रॉपडाउन सूची बनाने के लिए Data Validation में प्रायः कौन-सा फंक्शन प्रयुक्त होता है?', en: 'Which function commonly powers dependent dropdown lists in Data Validation?'),
      options: [
        BilingualText(hi: 'INDIRECT', en: 'INDIRECT'),
        BilingualText(hi: 'OFFSET', en: 'OFFSET'),
        BilingualText(hi: 'LEN', en: 'LEN'),
        BilingualText(hi: 'NOW', en: 'NOW'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`INDIRECT(cell)` टेक्स्ट नाम को वास्तविक Named Range संदर्भ में बदलता है।', en: '`INDIRECT()` resolves a cell\'s text string into a named range reference.'),
    ),
    ExamQuestion(
      id: 'adca_2_q12',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'पैटर्न पहचानकर बिना फॉर्मूला डेटा अलग करने वाली सुविधा कौन-सी है?', en: 'Which Excel feature automatically splits/formats text by detecting patterns?'),
      options: [
        BilingualText(hi: 'AutoSum', en: 'AutoSum'),
        BilingualText(hi: 'Flash Fill', en: 'Flash Fill'),
        BilingualText(hi: 'Freeze Panes', en: 'Freeze Panes'),
        BilingualText(hi: 'Sparkline', en: 'Sparkline'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Flash Fill (`Ctrl + E`) उदाहरण देखकर बाकी कॉलम स्वतः भरता है।', en: 'Flash Fill (`Ctrl + E`) learns from your sample output and fills the column.'),
    ),
    ExamQuestion(
      id: 'adca_2_q13',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'लक्षित फॉर्मूला आउटपुट प्राप्त करने के लिए आवश्यक इनपुट खोजने वाला टूल कौन-सा है?', en: 'Which What-If tool calculates the input needed to reach a specific target output?'),
      options: [
        BilingualText(hi: 'Goal Seek', en: 'Goal Seek'),
        BilingualText(hi: 'Timeline', en: 'Timeline'),
        BilingualText(hi: 'Quick Analysis', en: 'Quick Analysis'),
        BilingualText(hi: 'Text to Columns', en: 'Text to Columns'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Goal Seek एक इनपुट सेल को समायोजित करके लक्ष्य परिणाम तक पहुंचता है।', en: 'Goal Seek iterates one input cell until the formula hits the target value.'),
    ),
    ExamQuestion(
      id: 'adca_2_q14',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कौन-सा फंक्शन केवल `#N/A` त्रुटि पकड़ता है और अन्य त्रुटियों को दिखाने देता है?', en: 'Which function catches only `#N/A` errors while leaving other errors visible?'),
      options: [
        BilingualText(hi: 'IFERROR', en: 'IFERROR'),
        BilingualText(hi: 'IFNA', en: 'IFNA'),
        BilingualText(hi: 'ISBLANK', en: 'ISBLANK'),
        BilingualText(hi: 'IFS', en: 'IFS'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`IFNA` वास्तविक फॉर्मूला बग जैसे `#REF!` को छुपने नहीं देता।', en: '`IFNA` handles missing lookup matches without masking bugs like `#REF!`.'),
    ),
    ExamQuestion(
      id: 'adca_2_q15',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'PivotTable को अपडेट (Refresh) करने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut refreshes an active PivotTable?'),
      options: [
        BilingualText(hi: 'Alt + F5', en: 'Alt + F5'),
        BilingualText(hi: 'Ctrl + R', en: 'Ctrl + R'),
        BilingualText(hi: 'Alt + F1', en: 'Alt + F1'),
        BilingualText(hi: 'F2', en: 'F2'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`Alt + F5` सक्रिय PivotTable और `Ctrl + Alt + F5` सभी कनेक्शन रिफ्रेश करता है।', en: '`Alt + F5` refreshes the selected PivotTable; `Ctrl + Alt + F5` refreshes all.'),
    ),
    ExamQuestion(
      id: 'adca_2_q16',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '`XLOOKUP` में अंतिम (नीचे से ऊपर) मिलान खोजने के लिए `search_mode` का मान क्या होगा?', en: 'Which `search_mode` value in `XLOOKUP` searches bottom-to-top for the last match?'),
      options: [
        BilingualText(hi: '1', en: '1'),
        BilingualText(hi: '2', en: '2'),
        BilingualText(hi: '-1', en: '-1'),
        BilingualText(hi: '0', en: '0'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`-1` अंतिम से प्रथम की दिशा में खोज करता है।', en: '`-1` performs a reverse search starting from the last entry.'),
    ),
    ExamQuestion(
      id: 'adca_2_q17',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी एक सेल में छोटा मासिक ट्रेंड चार्ट जोड़ने के लिए क्या उपयोग होता है?', en: 'What miniature chart fits directly inside a single worksheet cell?'),
      options: [
        BilingualText(hi: 'Radar Chart', en: 'Radar Chart'),
        BilingualText(hi: 'Sparkline', en: 'Sparkline'),
        BilingualText(hi: 'Slicer', en: 'Slicer'),
        BilingualText(hi: 'Macro Button', en: 'Macro Button'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Sparkline पंक्ति-दर-पंक्ति कॉम्पैक्ट ट्रेंड विजुअल देती है।', en: 'Sparklines embed compact Line, Column, or Win/Loss charts in individual cells.'),
    ),
    ExamQuestion(
      id: 'adca_2_q18',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'PivotTable में तारीख के आधार पर विजुअल स्लाइडर फिल्टर कौन-सा होता है?', en: 'Which PivotTable control provides an interactive visual date-range filter?'),
      options: [
        BilingualText(hi: 'Timeline', en: 'Timeline'),
        BilingualText(hi: 'Legend', en: 'Legend'),
        BilingualText(hi: 'Subtotal', en: 'Subtotal'),
        BilingualText(hi: 'Watch Window', en: 'Watch Window'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Timeline दिन, महीना, तिमाही और वर्ष स्तर पर तारीख फिल्टर करती है।', en: 'Timelines filter dates dynamically across days, months, quarters, or years.'),
    ),
    ExamQuestion(
      id: 'adca_2_q19',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'VBA कोड के दौरान स्क्रीन झिलमिलाहट बंद कर गति बढ़ाने वाला कथन कौन-सा है?', en: 'Which VBA statement disables screen redraws to accelerate long macros?'),
      options: [
        BilingualText(hi: 'Application.ScreenUpdating = False', en: 'Application.ScreenUpdating = False'),
        BilingualText(hi: 'Workbook.Visible = False', en: 'Workbook.Visible = False'),
        BilingualText(hi: 'Range.Clear', en: 'Range.Clear'),
        BilingualText(hi: 'Sheets.Delete', en: 'Sheets.Delete'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'अंत में `True` पर वापस सेट करना न भूलें ताकि ताज़ा परिणाम दिखें।', en: 'Always restore `ScreenUpdating = True` at the end of the procedure.'),
    ),
    ExamQuestion(
      id: 'adca_2_q20',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कंडीशनल फॉर्मेटिंग में `=\$F2="Delayed"` में `\$` केवल `F` से पहले क्यों लगाया जाता है?', en: 'Why is `\$` placed only before `F` in `=\$F2="Delayed"`?'),
      options: [
        BilingualText(hi: 'पूरे डेटा के लिए कॉलम F स्थिर रहे और पंक्ति संख्या बदल सके', en: 'So column F stays fixed while rows increment across the table'),
        BilingualText(hi: 'यह करेंसी को दर्शाता है', en: 'To format values as dollars'),
        BilingualText(hi: 'केवल एक सेल हाइलाइट करने हेतु', en: 'To highlight only cell F2'),
        BilingualText(hi: 'यह अनिवार्य सिंटैक्स त्रुटि है', en: 'It is a syntax error'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'मिक्स्ड रेफरेंस से पूरी पंक्ति कॉलम F की स्थिति देखकर रंग बदलती है।', en: 'Mixed referencing evaluates column F for every cell in each respective row.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb1',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'सटीक मिलान हेतु `MATCH` फंक्शन का तीसरा तर्क ________ होता है।', en: 'The third argument of `MATCH` for an exact lookup match is ________.'),
      acceptedAnswers: ['0', 'zero'],
      explanation: BilingualText(hi: '`0` सटीक मिलान के लिए प्रयुक्त होता है।', en: 'Argument `0` forces an exact match in `MATCH`.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb2',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'रिलेटिव से एब्सोल्यूट सेल रेफरेंस बदलने के लिए ________ फंक्शन कुंजी दबाते हैं।', en: 'Pressing the ________ key toggles between relative, absolute, and mixed references.'),
      acceptedAnswers: ['f4'],
      explanation: BilingualText(hi: '`F4` `A1`, `\$A\$1`, `A\$1` और `\$A1` के बीच घुमाता है।', en: '`F4` cycles dollar-sign locks automatically.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb3',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'अदालत/कॉर्पोरेट रिपोर्ट में `#REF!` या `#DIV/0!` छुपाने के लिए ________ फंक्शन प्रयोग होता है।', en: 'The ________ function catches any formula error and returns a custom fallback value.'),
      acceptedAnswers: ['iferror'],
      explanation: BilingualText(hi: '`IFERROR(formula, fallback)` सभी प्रकार की त्रुटियां संभालता है।', en: '`IFERROR` intercepts all Excel error types cleanly.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb4',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'मैक्रो समर्थित Excel वर्कबुक का एक्सटेंशन ________ है।', en: 'A macro-enabled Excel workbook uses the file extension ________.'),
      acceptedAnswers: ['.xlsm', 'xlsm'],
      explanation: BilingualText(hi: 'VBA कोड `.xlsm` फॉर्मेट में सुरक्षित रहता है।', en: 'Always save macro workbooks as `.xlsm`.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb5',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Flash Fill चलाने की शॉर्टकट कुंजी `Ctrl +` ________ है।', en: 'The keyboard shortcut for Flash Fill is `Ctrl +` ________.'),
      acceptedAnswers: ['e'],
      explanation: BilingualText(hi: '`Ctrl + E` पैटर्न के आधार पर कॉलम तुरंत भरता है।', en: '`Ctrl + E` executes Flash Fill.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb6',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Excel में किसी मान के अस्तित्व को गिनने के लिए बहु-शर्त फंक्शन ________ है।', en: 'The multi-criteria conditional counting function in Excel is ________.'),
      acceptedAnswers: ['countifs'],
      explanation: BilingualText(hi: '`COUNTIFS` एक साथ अनेक शर्तें जांचकर पंक्तियां गिनता है।', en: '`COUNTIFS` counts rows satisfying all provided criteria.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb7',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'PivotTable में तारीख-सीमा चुनने वाला विजुअल फिल्टर ________ कहलाता है।', en: 'The interactive date-range slider control attached to a PivotTable is called a ________.'),
      acceptedAnswers: ['timeline'],
      explanation: BilingualText(hi: 'Timeline तारीख फ़ील्ड को महीना/तिमाही/वर्ष में फिल्टर करती है।', en: 'Timelines filter date fields visually.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb8',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'कच्चे डेटा से डुप्लीकेट नाम हटाने के लिए Data टैब का ________ टूल प्रयोग होता है।', en: 'The tool on the Data tab that deletes repeated rows is ________.'),
      acceptedAnswers: ['remove duplicates'],
      explanation: BilingualText(hi: 'Remove Duplicates चयनित कुंजी कॉलम के आधार पर अद्वितीय रिकॉर्ड रखता है।', en: 'Remove Duplicates deduplicates records by selected key columns.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb9',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'VBA कोड की प्रक्रिया (Procedure) प्रायः ________ कीवर्ड से शुरू होती है।', en: 'A standard Excel VBA macro procedure begins with the keyword ________.'),
      acceptedAnswers: ['sub'],
      explanation: BilingualText(hi: '`Sub MacroName() ... End Sub` एक निष्पादन योग्य मैक्रो को परिभाषित करता है।', en: '`Sub` defines an executable macro routine.'),
    ),
    ExamQuestion(
      id: 'adca_2_fb10',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'टेक्स्ट के हर शब्द का पहला अक्षर बड़ा करने वाला Excel फंक्शन ________ है।', en: 'The Excel function that capitalizes the first letter of every word is ________.'),
      acceptedAnswers: ['proper'],
      explanation: BilingualText(hi: '`PROPER("rahul sharma")` का आउटपुट `Rahul Sharma` होता है।', en: '`PROPER` converts strings into Title Case.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf1',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`INDEX-MATCH` लुकअप कॉलम के बाईं ओर स्थित मान भी लौटा सकता है।', en: '`INDEX-MATCH` can return values located to the left of the lookup column.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। यह `VLOOKUP` की सबसे बड़ी सीमा को समाप्त करता है।', en: 'True. Unlike `VLOOKUP`, `INDEX-MATCH` works in any direction.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf2',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'स्रोत डेटा बदलने पर PivotTable हमेशा बिना रिफ्रेश किए अपने आप अपडेट हो जाती है।', en: 'A PivotTable always recalculates automatically without refreshing when source rows change.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। परिवर्तन दिखाने के लिए `Alt + F5` से Refresh करना आवश्यक है।', en: 'False. PivotTables require manual or VBA-triggered Refresh (`Alt + F5`).'),
    ),
    ExamQuestion(
      id: 'adca_2_tf3',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`.xlsx` फॉर्मेट VBA मैक्रो को सुरक्षित सहेजकर रखता है।', en: 'The `.xlsx` file format preserves embedded VBA macros.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। मैक्रो के लिए `.xlsm` फॉर्मेट अनिवार्य है।', en: 'False. Macros require `.xlsm` or `.xlsb`.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf4',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`XLOOKUP` बिना `IFERROR` लगाए कस्टम "Not Found" संदेश लौटा सकता है।', en: '`XLOOKUP` can return a custom "Not Found" message without wrapping it in `IFERROR`.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। चौथा तर्क `[if_not_found]` इसी उद्देश्य के लिए है।', en: 'True. The built-in 4th argument handles missing matches directly.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf5',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Data Validation सेल में गलत डेटा प्रविष्टि को रोककर डेटा गुणवत्ता सुधारती है।', en: 'Data Validation protects data integrity by rejecting disallowed entries.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। ड्रॉपडाउन और नियम टाइपो त्रुटियाँ समाप्त करते हैं।', en: 'True. Validation lists and numeric rules prevent typos.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf6',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`SUMIFS` में प्रत्येक `criteria_range` की पंक्तियों की संख्या `sum_range` से भिन्न हो सकती है।', en: 'In `SUMIFS`, criteria ranges can safely have different row counts than `sum_range`.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। सभी रेंज का आकार बिल्कुल समान होना अनिवार्य है अन्यथा `#VALUE!` आता है।', en: 'False. Mismatched dimensions trigger a `#VALUE!` error.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf7',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक ही Slicer को कई PivotTables से जोड़ा जा सकता है।', en: 'A single Slicer can control multiple PivotTables simultaneously.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। `Report Connections` द्वारा यह संभव है।', en: 'True. Configure bindings inside `Report Connections`.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf8',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Goal Seek एक साथ 20 अलग-अलग इनपुट सेल बदलकर हल निकाल सकता है।', en: 'Goal Seek can vary 20 input cells simultaneously to reach a target.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। Goal Seek केवल एक इनपुट सेल बदलता है; कई चरों के लिए Solver प्रयुक्त होता है।', en: 'False. Goal Seek changes one cell; multi-variable optimization requires Solver.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf9',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Sparkline एक सेल के भीतर दिखने वाला मिनी ट्रेंड चार्ट है।', en: 'A Sparkline is a miniature trend chart displayed inside a single cell.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। Sparklines तालिका में त्वरित दृश्य तुलना प्रदान करती हैं।', en: 'True. Sparklines summarize row trends inline.'),
    ),
    ExamQuestion(
      id: 'adca_2_tf10',
      courseId: 'adca',
      chapterId: 'adca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`VLOOKUP` के बीच में नया कॉलम जोड़ने से उसका कॉलम इंडेक्स अपने आप अपडेट हो जाता है।', en: 'Inserting a column inside a `VLOOKUP` table array automatically updates its hardcoded `col_index_num`.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। हार्डकोडेड संख्या न बदलने से गलत कॉलम का डेटा लौट सकता है।', en: 'False. Hardcoded column numbers do not adapt, unlike `INDEX-MATCH` or `XLOOKUP`.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: '`INDEX-MATCH` को `VLOOKUP` से बेहतर क्यों माना जाता है?', en: 'Why is `INDEX-MATCH` preferred over `VLOOKUP`?'), answer: BilingualText(hi: 'यह दाएं-से-बाएं दोनों दिशाओं में खोजता है, कॉलम इंसर्ट/डिलीट से नहीं टूटता, और बड़े डेटासेट पर तेज़ चलता है।', en: 'It performs left and right lookups, remains immune to inserted columns, and avoids scanning unneeded middle columns.')),
    ShortQuestion(question: BilingualText(hi: '`XLOOKUP` की तीन प्रमुख नई विशेषताएं बताइए।', en: 'State three key advantages of `XLOOKUP`.'), answer: BilingualText(hi: '1) डिफॉल्ट सटीक मिलान, 2) बिल्ट-इन `if_not_found` तर्क, और 3) रिवर्स सर्च (`-1`) व मल्टी-कॉलम स्पिल आउटपुट।', en: '1) Default exact match, 2) built-in `if_not_found` fallback, and 3) reverse search mode (`-1`) plus array spill returns.')),
    ShortQuestion(question: BilingualText(hi: 'रिलेटिव, एब्सोल्यूट और मिक्स्ड सेल रेफरेंस का एक-एक उदाहरण दें।', en: 'Give one example each of relative, absolute, and mixed cell references.'), answer: BilingualText(hi: 'रिलेटिव: `A1`, एब्सोल्यूट: `\$A\$1`, और मिक्स्ड: `\$A1` या `A\$1`।', en: 'Relative: `A1`, Absolute: `\$A\$1`, Mixed: `\$A1` or `A\$1`.')),
    ShortQuestion(question: BilingualText(hi: '`IFERROR` और `IFNA` में क्या अंतर है?', en: 'What is the difference between `IFERROR` and `IFNA`?'), answer: BilingualText(hi: '`IFERROR` सभी त्रुटियां पकड़ता है जबकि `IFNA` केवल `#N/A` पकड़ता है जिससे वास्तविक फॉर्मूला त्रुटियां नहीं छुपतीं।', en: '`IFERROR` suppresses every error type, whereas `IFNA` catches only `#N/A` so genuine formula mistakes stay visible.')),
    ShortQuestion(question: BilingualText(hi: 'PivotTable के चारों लेआउट क्षेत्रों के नाम लिखिए।', en: 'Name the four field areas inside a PivotTable.'), answer: BilingualText(hi: 'Filters, Columns, Rows और Values।', en: 'Filters, Columns, Rows, and Values.')),
    ShortQuestion(question: BilingualText(hi: 'Slicer और Timeline में क्या अंतर है?', en: 'Distinguish between a Slicer and a Timeline.'), answer: BilingualText(hi: 'Slicer टेक्स्ट व श्रेणी फ़ील्ड (जैसे Region) को बटन से फिल्टर करता है, जबकि Timeline केवल Date फ़ील्ड को दिन/माह/वर्ष में फिल्टर करती है।', en: 'Slicers filter categorical attributes (e.g., Region) via buttons; Timelines filter date columns across days, months, quarters, and years.')),
    ShortQuestion(question: BilingualText(hi: 'कच्चे डेटा को Excel Table (`Ctrl + T`) बनाने के दो लाभ बताइए।', en: 'List two benefits of converting raw data to an Excel Table (`Ctrl + T`).'), answer: BilingualText(hi: 'नई पंक्तियाँ जुड़ने पर फॉर्मूले व PivotTable रेंज स्वतः बढ़ती हैं और स्ट्रक्चर्ड रेफरेंस पठनीय होते हैं।', en: 'Ranges auto-expand for formulas/PivotTables when rows are appended, and structured names improve formula readability.')),
    ShortQuestion(question: BilingualText(hi: 'डिपेंडेंट ड्रॉपडाउन कैसे बनाया जाता है?', en: 'How do you create a dependent dropdown list?'), answer: BilingualText(hi: 'प्रत्येक श्रेणी की Named Range बनाकर दूसरे सेल के Data Validation List में `=INDIRECT(पहला_सेल)` लिखते हैं।', en: 'Create Named Ranges matching parent categories, then set child Data Validation List source to `=INDIRECT(parent_cell)`.')),
    ShortQuestion(question: BilingualText(hi: '`.xlsx` और `.xlsm` में मुख्य अंतर क्या है?', en: 'What separates `.xlsx` from `.xlsm` workbooks?'), answer: BilingualText(hi: '`.xlsx` मैक्रो स्टोर नहीं कर सकता जबकि `.xlsm` VBA कोड और मैक्रो सुरक्षित रखता है।', en: '`.xlsx` strips VBA code for security, whereas `.xlsm` explicitly supports and stores executable macros.')),
    ShortQuestion(question: BilingualText(hi: '`TRIM()` और `CLEAN()` का संयुक्त उपयोग क्यों किया जाता है?', en: 'Why are `TRIM()` and `CLEAN()` often nested together?'), answer: BilingualText(hi: '`CLEAN()` अदृश्य नॉन-प्रिंटेबल करैक्टर हटाता है और `TRIM()` अतिरिक्त स्पेस हटाता है, जिससे लुकअप मिलान सटीक रहता है।', en: '`CLEAN()` removes non-printable control characters while `TRIM()` collapses redundant spaces, preventing lookup mismatches.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'VLOOKUP की सीमाएं स्पष्ट करते हुए INDEX-MATCH और XLOOKUP की तुलना उदाहरण सहित कीजिए।', en: 'Explain VLOOKUP limitations and compare INDEX-MATCH and XLOOKUP with working formula examples.'),
      outlineAnswer: BilingualText(hi: '1. VLOOKUP सीमाएं: केवल बाएं-से-दाएं खोज, कॉलम इंसर्ट पर टूटना, Approximate डिफॉल्ट।\n2. INDEX-MATCH संरचना: `=INDEX(return_range, MATCH(key, lookup_range, 0))` तथा 2-way मैट्रिक्स उदाहरण।\n3. XLOOKUP आधुनिक विकल्प: सरल सिंटैक्स, इनबिल्ट `if_not_found`, रिवर्स सर्च (`-1`), मल्टी-कॉलम आउटपुट।\n4. निष्कर्ष: पुराने Excel हेतु INDEX-MATCH और 365/2021 हेतु XLOOKUP सर्वश्रेष्ठ।', en: '1. VLOOKUP limitations: Right-only search, breaks on column insertion, approximate default.\n2. INDEX-MATCH pattern: `=INDEX(return_col, MATCH(key, lookup_col, 0))` plus two-way matrix lookup.\n3. XLOOKUP advantages: Cleaner syntax, built-in `if_not_found`, reverse search (`-1`), dynamic array returns.\n4. Guidance: Use INDEX-MATCH for legacy compatibility and XLOOKUP on Excel 2021/365.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'एक पेशेवर इंटरैक्टिव KPI डैशबोर्ड बनाने के चरणबद्ध आर्किटेक्चर और सर्वोत्तम अभ्यास लिखिए।', en: 'Describe the step-by-step architecture and design best practices for building an interactive Excel KPI dashboard.'),
      outlineAnswer: BilingualText(hi: '1. 3-शीट डिजाइन: `Data` (Table), `Calc` (PivotTables/Formulas), `Dashboard` (Visuals)।\n2. डेटा तैयारी: क्लीनिंग, `TRIM`, डुप्लीकेट हटाना, `Ctrl + T`।\n3. KPI कार्ड्स: `SUMIFS`, `COUNTIFS`, लक्ष्य से तुलना व `IFERROR` सुरक्षा।\n4. विजुअल्स व इंटरैक्टिविटी: PivotCharts, Slicers, Timeline और `Report Connections`।\n5. पॉलिश: ग्रिडलाइन छुपाना, 2–3 रंग पैलेट, सही अलाइनमेंट (`Alt` स्नैप)।', en: '1. Three-sheet layout: `Data`, `Calc`, and `Dashboard`.\n2. Data Prep: Deduplicate, trim whitespace, format as Excel Table (`Ctrl + T`).\n3. KPI Strip: Headline metrics with `SUMIFS`/`COUNTIFS`, variance %, and `IFERROR`.\n4. Interactivity: PivotCharts paired with Slicers/Timelines linked via `Report Connections`.\n5. Visual Polish: Hide gridlines, consistent 2–3 color theme, snap-to-grid alignment.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Excel Macros और VBA क्या हैं? Macro रिकॉर्डिंग, `.xlsm` सुरक्षा और एक सरल VBA लूप उदाहरण लिखिए।', en: 'Explain Excel Macros and VBA, covering recording workflow, `.xlsm` security, and a practical VBA loop example.'),
      outlineAnswer: BilingualText(hi: '1. परिचय: दोहराए जाने वाले कार्यों का स्वचालन।\n2. रिकॉर्डिंग चरण: Developer टैब -> Record Macro -> क्रियाएं -> Stop -> बटन असाइन करना।\n3. फाइल सुरक्षा: `.xlsm` फॉर्मेट और केवल विश्वसनीय मैक्रो चलाना।\n4. VBA ऑब्जेक्ट मॉडल: `Application -> Workbook -> Worksheet -> Range`।\n5. उदाहरण: `For Each` लूप से 50000 से अधिक बिक्री वाली सेल हाइलाइट करना।', en: '1. Purpose: Automate repetitive reporting and formatting tasks.\n2. Recording Steps: Enable Developer tab, record actions, stop, and bind to a button.\n3. Format & Security: Save strictly as `.xlsm` and enable macros only from trusted sources.\n4. Object Hierarchy: `Application -> Workbook -> Worksheet -> Range`.\n5. Code Example: `For Each` loop highlighting cells above a threshold.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Data Validation, Conditional Formatting और What-If Analysis के व्यावसायिक उपयोगों का वर्णन कीजिए।', en: 'Discuss business use cases of Data Validation, Conditional Formatting, and What-If Analysis in Excel.'),
      outlineAnswer: BilingualText(hi: '1. Data Validation: लिस्ट, कस्टम डुप्लीकेट रोकथाम, और `INDIRECT()` डिपेंडेंट ड्रॉपडाउन।\n2. Conditional Formatting: कलर स्केल, आइकन सेट, और `=\$F2="Delayed"` द्वारा पूरी पंक्ति हाइलाइट।\n3. What-If Analysis: Goal Seek (लक्ष्य बिक्री/ब्रेक-ईवन), Scenario Manager (आशावादी/निराशावादी बजट)।\n4. संयुक्त प्रभाव: त्रुटि-रहित डेटा और त्वरित वित्तीय निर्णय।', en: '1. Data Validation: Controlled lists, duplicate blocking, and `INDIRECT()` cascading dropdowns.\n2. Conditional Formatting: Data bars, traffic lights, and row-level exception highlighting.\n3. What-If Tools: Goal Seek for break-even targets; Scenario Manager for multi-case budgets.\n4. Outcome: Higher input integrity and faster business scenario planning.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'PivotTable का संपूर्ण परिचय देते हुए Grouping, Calculated Fields और Refresh प्रबंधन समझाइए।', en: 'Provide a comprehensive guide to PivotTables covering field layout, grouping, calculated fields, and refresh management.'),
      outlineAnswer: BilingualText(hi: '1. परिभाषा व आवश्यकता: बड़े डेटा का त्वरित बहु-आयामी सारांश।\n2. स्रोत नियम: अद्वितीय हेडर, कोई खाली पंक्ति या मर्ज सेल नहीं।\n3. चार क्षेत्र: Filters, Columns, Rows, Values तथा `% of Grand Total` सेटिंग।\n4. ग्रुपिंग: तारीख को माह/तिमाही/वर्ष में और संख्याओं को ब्रैकेट में समूहित करना।\n5. Calculated Fields और `Alt + F5` Refresh/Data Source अद्यतन।', en: '1. Overview: Zero-formula multidimensional aggregation of large tables.\n2. Source Hygiene: Unique headers, tabular structure, zero merged cells.\n3. Quadrants & Calculations: Filters, Columns, Rows, Values plus `Show Values As`.\n4. Grouping: Dates into months/quarters/years and numeric histograms.\n5. Calculated Fields & Refresh: Custom formulas and updating ranges via `Alt + F5`.'),
    ),
  ],
);
