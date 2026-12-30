import '../../../models/course_models.dart';

const Chapter dcaCh11 = Chapter(
  id: 'dca_11',
  courseId: 'dca',
  number: 11,
  title: BilingualText(
    hi: 'DCA पुनरावृत्ति और वाइवा की तैयारी',
    en: 'DCA Revision & Viva Preparation',
  ),
  summary: BilingualText(
    hi: 'उच्च-आवृत्ति प्रोटोकॉल व पोर्ट, Excel त्रुटि कोड, डेटाबेस कुंजियाँ (Keys), Windows CMD पुनरावृत्ति, वाइवा शिष्टाचार और मॉडल प्रश्नोत्तर।',
    en: 'High-yield revision of networking protocols and ports, Excel error codes, DBMS keys, Windows CLI recap, viva etiquette, and model Q&A.',
  ),
  introduction: BilingualText(
    hi: 'छह महीने के डिप्लोमा इन कंप्यूटर एप्लीकेशन (DCA) पाठ्यक्रम में आपने कंप्यूटर आर्किटेक्चर, नंबर सिस्टम, ऑपरेटिंग सिस्टम, MS Office के चारों मुख्य अनुप्रयोग, नेटवर्किंग, सुरक्षा और ऑफिस ऑटोमेशन सीखा है। परीक्षा और प्रैक्टिकल वाइवा से ठीक पहले पूरा पाठ्यक्रम फिर से पढ़ना कठिन होता है; इसलिए यह अध्याय सबसे अधिक पूछे जाने वाले उच्च-आवृत्ति विषयों को एक ही संक्षिप्त, सुव्यवस्थित संदर्भ में प्रस्तुत करता है। यहाँ आप महत्वपूर्ण पोर्ट नंबर, Excel फ़ॉर्मूला त्रुटि कोड, MS Access कुंजियाँ, Windows CMD कमांड, पेशेवर वाइवा शिष्टाचार और परीक्षक द्वारा पूछे जाने वाले कठिन मॉडल प्रश्नोत्तर का अभ्यास करेंगे।',
    en: 'Across the six-month DCA syllabus, you have studied computer architecture, number systems, Windows CLI, MS Word, Excel formulas, PowerPoint, MS Access databases, networking, security, and office automation. Re-reading every chapter right before finals is inefficient; instead, this revision chapter distills the highest-frequency concepts tested in both written exams and oral viva assessments. You will review essential network protocols and ports, Excel error codes, DBMS keys, core CMD commands, confident viva etiquette, and realistic examiner Q&A scenarios.',
    simpleHi: 'परीक्षा और वाइवा से ठीक पहले पूरे छह महीने की किताब शुरू से पलटना न स्मार्ट है और न संभव! इसलिए यह अध्याय आपके लिए **सुपर-फास्ट मास्टर चीट-शीट** की तरह बनाया गया है। इसमें वही सबसे ज़रूरी चीज़ें एक जगह इकट्ठी हैं जो परीक्षक हर साल थ्योरी पेपर और मौखिक वाइवा में बार-बार पूछते हैं—नंबर सिस्टम, पोर्ट नंबर, ज़रूरी CMD कमांड, Excel एरर कोड व फ़ॉर्मूले, डेटाबेस कुंजियाँ, वाइवा कमरे में पेशेवर बर्ताव और कठिन सवालों को विनम्रता से संभालने के तरीके।',
    simpleEn: 'Flipping through six months of chapters the night before finals is stressful and inefficient—so think of this chapter as your high-yield **master cheat-sheet**. It gathers the exact staples examiners quiz year after year in both written papers and viva rooms: number systems, protocol ports, CMD commands, Excel errors and formulas, DBMS keys, smart viva etiquette, and calm ways to handle tough surprise questions.',
  ),
  durationMinutes: 90,
  notes: [
    NoteSection(
      id: 'dca_11_n1',
      tag: BilingualText(hi: 'त्वरित पुनरावृत्ति', en: 'Number Systems'),
      heading: BilingualText(
        hi: '1. नंबर सिस्टम और डेटा इकाइयों की त्वरित पुनरावृत्ति',
        en: '1. Quick Recap: Number Systems and Memory Units',
      ),
      content: BilingualText(
        hi: 'परीक्षा और वाइवा में नंबर सिस्टम के आधार (Base/Radix) व मेमोरी इकाइयों के रूपांतरण पर नियमित प्रश्न पूछे जाते हैं। Binary (आधार 2) केवल `0` और `1` का उपयोग करता है; Octal (आधार 8) में `0–7`; Decimal (आधार 10) में `0–9` और Hexadecimal (आधार 16) में `0–9` तथा `A–F` (10–15) प्रयुक्त होते हैं। मेमोरी में 4 बिट = 1 निबल, 8 बिट = 1 बाइट, और बाइनरी क्रम में 1024 बाइट = 1 KB, 1024 KB = 1 MB, 1024 MB = 1 GB तथा 1024 GB = 1 TB होता है।',
        en: 'Number system bases and storage units appear reliably in both written papers and viva rounds. Binary (base 2) uses `0–1`, Octal (base 8) uses `0–7`, Decimal (base 10) uses `0–9`, and Hexadecimal (base 16) uses `0–9` plus `A–F` (10–15). For storage units, 4 bits equal 1 nibble, 8 bits equal 1 byte, and in traditional binary multiples 1024 bytes = 1 KB, 1024 KB = 1 MB, 1024 MB = 1 GB, and 1024 GB = 1 TB.',
        simpleHi: 'एग्ज़ाम और वाइवा का सबसे पक्का "फ्री मार्क्स" वाला टॉपिक यही है! बस चार बेस उंगलियों पर रट लीजिए: **Binary** (बेस 2: `0, 1`), **Octal** (बेस 8: `0–7`), **Decimal** (बेस 10: `0–9`) और **Hexadecimal** (बेस 16: `0–9` और `A–F`)। मेमोरी सीढ़ी भी बिल्कुल सीधी है: `4 Bit = 1 Nibble`, `8 Bit = 1 Byte`, और उसके बाद हर कदम पर **1024** का गुणा—`KB → MB → GB → TB`। बस `Bit` और `Byte` आपस में उल्टा मत बोलिएगा!',
        simpleEn: 'Think of number systems and memory units as guaranteed "easy marks" in both theory and viva. Memorize the four bases on one hand: **Binary** (base 2: `0–1`), **Octal** (base 8: `0–7`), **Decimal** (base 10: `0–9`), and **Hexadecimal** (base 16: `0–9`, `A–F`). Then climb the memory ladder: `4 bits = 1 nibble`, `8 bits = 1 byte`, and every step after multiplies by **1024** (`KB → MB → GB → TB`). Examiners love tripping students up by swapping bits and bytes—stay sharp!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'सबसे छोटी इकाई Bit है और 1 अक्षर (ASCII) सामान्यतः 1 Byte (8 Bits) लेता है।',
          en: 'A Bit is the smallest unit; one standard ASCII character occupies 1 Byte (8 bits).',
        ),
        BilingualText(
          hi: 'MAC एड्रेस और HTML रंग कोड (`#FFFFFF`) Hexadecimal में लिखे जाते हैं।',
          en: 'MAC addresses and HTML color codes (`#FFFFFF`) are expressed in Hexadecimal.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n2',
      tag: BilingualText(hi: 'नेटवर्किंग', en: 'Protocols & Ports'),
      heading: BilingualText(
        hi: '2. उच्च-आवृत्ति इंटरनेट प्रोटोकॉल और डिफ़ॉल्ट पोर्ट नंबर',
        en: '2. High-Frequency Protocols and Default Port Numbers',
      ),
      content: BilingualText(
        hi: 'वाइवा परीक्षक अक्सर प्रमुख सेवाओं के पूर्ण रूप और पोर्ट नंबर पूछते हैं। HTTP (पोर्ट 80) सामान्य वेब पेज खोलता है जबकि सुरक्षित HTTPS (पोर्ट 443) एन्क्रिप्टेड कनेक्शन देता है। फ़ाइल ट्रांसफ़र हेतु FTP (21) और सुरक्षित SFTP/SSH (22) प्रयोग होते हैं। ईमेल भेजने के लिए SMTP (25/587), डाउनलोड करने हेतु POP3 (110) और सिंक करने हेतु IMAP (143/993) उपयोग में आते हैं। DNS पोर्ट 53 पर और DHCP पोर्ट 67/68 पर कार्य करता है।',
        en: 'Viva examiners love testing protocol acronyms paired with default TCP/UDP ports. Remember: HTTP (80) serves unencrypted web traffic while HTTPS (443) adds TLS encryption; FTP (21) transfers files while SSH/SFTP (22) secures remote access; SMTP (25/587) sends email, POP3 (110) downloads locally, and IMAP (143/993) syncs across devices; DNS resolves domains on port 53; and DHCP leases IP addresses on ports 67/68.',
        simpleHi: 'वाइवा में परीक्षक अक्सर सीधा सवाल दाग देते हैं—"अच्छा बताओ, HTTPS और DNS किस पोर्ट नंबर पर चलते हैं?" इन्हें जोड़े बनाकर याद रखिए तो कभी नहीं भूलेंगे: वेब की जोड़ी **HTTP (80) / HTTPS (443)**, फ़ाइल ट्रांसफ़र की **FTP (21) / SFTP (22)**, ईमेल की तिगड़ी **SMTP (25/587) भेजने के लिए, POP3 (110) डाउनलोड, IMAP (143/993) सिंक**—और **DNS (53)** नाम-से-IP बदलता है जबकि **DHCP (67/68)** अपने-आप IP बाँटता है।',
        simpleEn: 'Examiners love firing rapid-fire port questions during vivas—group them in pairs so they stick effortlessly. Web: **HTTP (80)** vs secure **HTTPS (443)**. File transfer: **FTP (21)** vs encrypted **SFTP/SSH (22)**. Email trio: **SMTP (25/587)** sends, **POP3 (110)** downloads locally, and **IMAP (143/993)** syncs across devices. Behind the scenes: **DNS (53)** acts like the phonebook and **DHCP (67/68)** hands out IP addresses automatically.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'TCP: विश्वसनीय, कनेक्शन-आधारित (Web, Email, FTP); UDP: तेज़, कनेक्शन-रहित (Streaming, DNS)।',
          en: 'TCP is reliable and connection-oriented; UDP is faster for live audio/video and DNS.',
        ),
        BilingualText(
          hi: 'IPv4 = 32-बिट, IPv6 = 128-बिट, MAC एड्रेस = 48-बिट।',
          en: 'IPv4 = 32 bits, IPv6 = 128 bits, and MAC hardware address = 48 bits.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n3',
      tag: BilingualText(hi: 'Windows CLI', en: 'CMD Recap'),
      heading: BilingualText(
        hi: '3. Windows Command Prompt (CMD) के आवश्यक कमांड',
        en: '3. Essential Windows Command Prompt (CMD) Recap',
      ),
      content: BilingualText(
        hi: 'GUI के अलावा कमांड लाइन (CLI) की जानकारी DCA छात्र को सामान्य उपयोगकर्ता से अलग पहचान दिलाती है। `dir` फ़ाइल सूची दिखाता है, `cd` फ़ोल्डर बदलता है, `md`/`mkdir` नया फ़ोल्डर बनाता है और `rd` खाली फ़ोल्डर हटाता है। सिस्टम व नेटवर्क जाँच में `ipconfig /all`, `ping`, `tracert`, `nslookup`, `systeminfo`, `cls` (स्क्रीन साफ़) और `sfc /scannow` (सिस्टम फ़ाइल मरम्मत) सर्वाधिक उपयोगी हैं।',
        en: 'Fluency with the Windows Command Prompt sets intermediate DCA graduates apart from casual PC users. File management commands include `dir` (list contents), `cd` (change directory), `md`/`mkdir` (make folder), `rd` (remove folder), `copy`, and `del`. Diagnostics rely on `ipconfig /all`, `ping`, `tracert`, `nslookup`, `systeminfo`, `tasklist`, `cls` (clear screen), and `sfc /scannow` (repair corrupted Windows files).',
        simpleHi: 'माउस से क्लिक तो हर कोई कर लेता है—पर जब प्रैक्टिकल या इंटरव्यू में आप काली स्क्रीन वाला CMD खोलकर 4 कमांड चलाते हैं, तो परीक्षक तुरंत समझ जाता है कि आपको असली जानकारी है! रोज़ के काम वाले कमांड एकदम सरल हैं: **`dir`** (सूची देखो), **`cd`** (फ़ोल्डर बदलो), **`mkdir`** (नया फ़ोल्डर), **`rd`** (हटाओ) और **`cls`** (स्क्रीन साफ़)। वहीं समस्या पकड़ने के लिए **`ipconfig /all`**, **`ping`**, **`tracert`**, **`nslookup`**, **`systeminfo`** और टूटी Windows फ़ाइलें ठीक करने वाला **`sfc /scannow`** हमेशा ज़ुबान पर रखें।',
        simpleEn: 'Anybody can double-click folders with a mouse—opening Command Prompt and calmly typing a few crisp commands is what makes a DCA graduate look truly skilled. Keep the everyday file commands handy: **`dir`** (list), **`cd`** (move), **`mkdir`** (create folder), **`rd`** (remove empty folder), and **`cls`** (clear screen). Pair them with diagnostic staples **`ipconfig /all`**, **`ping`**, **`tracert`**, **`nslookup`**, **`systeminfo`**, and **`sfc /scannow`** for repairing corrupted Windows files.',
      ),
      codeSnippet: '''dir /p               :: List files page by page
cd ..                :: Move up one folder
mkdir DCA_Revision   :: Create new directory
cls                  :: Clear CMD screen
ipconfig /flushdns   :: Clear stale DNS cache
ping -n 4 8.8.8.8    :: Test internet reachability
systeminfo           :: Display OS, RAM & BIOS details''',
    ),
    NoteSection(
      id: 'dca_11_n4',
      tag: BilingualText(hi: 'MS Word', en: 'Word Revision'),
      heading: BilingualText(
        hi: '4. MS Word के उच्च-आवृत्ति शॉर्टकट और मुख्य फ़ीचर',
        en: '4. High-Yield MS Word Features & Shortcuts Recap',
      ),
      content: BilingualText(
        hi: 'MS Word के वाइवा प्रश्नों में अक्सर Page Break (`Ctrl + Enter`), Section Break (एक ही फ़ाइल में Portrait और Landscape पेज मिलाने के लिए), Header/Footer, Styles व Table of Contents (TOC), Mail Merge, Footnote (पेज के नीचे) बनाम Endnote (अध्याय/दस्तावेज़ के अंत में) और Format Painter (`Ctrl + Shift + C` / `V`) पूछे जाते हैं। `Ctrl + Spacebar` चयनित टेक्स्ट की फ़ॉर्मैटिंग साफ़ करता है और `Shift + F3` Case बदलता है।',
        en: 'MS Word viva questions frequently test Page Break (`Ctrl + Enter`) vs Section Break (mixing Portrait and Landscape layouts inside one file), Styles + automatic Table of Contents, Mail Merge steps, Footnotes (bottom of page) vs Endnotes (end of document), and Format Painter (`Ctrl + Shift + C` / `V`). Remember `Shift + F3` cycles text casing and `Ctrl + [` / `Ctrl + ]` resizes fonts by 1 pt.',
        simpleHi: 'MS Word से परीक्षक ज़्यादातर दो चीज़ों का "फ़र्क" पूछते हैं! जैसे: **Page Break** (`Ctrl + Enter`) सिर्फ़ अगला पेज शुरू करता है, जबकि **Section Break** आपको एक ही फ़ाइल में एक पेज Portrait और अगला Landscape रखने की आज़ादी देता है। इसी तरह **Footnote** उसी पेज के नीचे आता है जबकि **Endnote** पूरी किताब या दस्तावेज़ के अंत में। साथ में `Shift + F3` (Case बदलना), `Format Painter`, `Styles + TOC`, Mail Merge और तीनों एक्सटेंशन (`.docx`, `.dotx`, `.docm`) ज़रूर दोहरा लें।',
        simpleEn: 'MS Word viva examiners love "what is the difference between…" questions. Be ready to nail them cleanly: **Page Break** (`Ctrl + Enter`) simply jumps to a new page, whereas **Section Break** lets you mix Portrait and Landscape pages inside one file! **Footnotes** sit at the bottom of the current page, while **Endnotes** wait at the very end of the document. Also keep `Shift + F3` (change case), Format Painter, Styles/TOC, Mail Merge, and `.docx` / `.dotx` / `.docm` sharp.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Drop Cap: पैराग्राफ़ के पहले अक्षर को बड़ा व सजावटी बनाता है।',
          en: 'Drop Cap enlarges the opening letter of a paragraph across multiple lines.',
        ),
        BilingualText(
          hi: '`.docx` = मानक दस्तावेज़, `.dotx` = टेम्पलेट, `.docm` = मैक्रो-सक्षम दस्तावेज़।',
          en: '`.docx` = standard document, `.dotx` = template, `.docm` = macro-enabled file.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n5',
      tag: BilingualText(hi: 'MS Excel', en: 'Excel Errors'),
      heading: BilingualText(
        hi: '5. MS Excel के सभी प्रमुख त्रुटि कोड (Error Codes) और उपाय',
        en: '5. MS Excel Formula Error Codes and Quick Fixes',
      ),
      content: BilingualText(
        hi: 'Excel प्रैक्टिकल परीक्षा व वाइवा में त्रुटि कोड सबसे लोकप्रिय प्रश्न हैं। `#DIV/0!` तब आता है जब किसी संख्या को शून्य या खाली सेल से भाग दिया जाए। `#N/A` तब दिखता है जब `VLOOKUP`/`XLOOKUP` को खोजा गया मान न मिले। `#NAME?` फ़ॉर्मूला नाम की वर्तनी गलत होने पर, `#VALUE!` गलत डेटा प्रकार (जैसे संख्या + टेक्स्ट) जोड़ने पर, `#REF!` डिलीट हो चुके सेल संदर्भ पर और `###` कॉलम की चौड़ाई कम होने पर दिखता है।',
        en: 'Excel error codes rank among the most frequently asked practical and viva questions. `#DIV/0!` happens when dividing by zero or a blank cell; `#N/A` occurs when `VLOOKUP`/`XLOOKUP` fails to find a match; `#NAME?` signals a misspelled function name or unquoted text; `#VALUE!` arises from invalid operand types (e.g., multiplying text); `#REF!` appears when a referenced row or column is deleted; `#NUM!` marks invalid numeric inputs; and `###` simply means the column is too narrow.',
        simpleHi: 'Excel का कोई भी प्रैक्टिकल वाइवा इन एरर कोड के बिना अधूरा है—अच्छी बात यह है कि हर एरर खुद अपना नाम बताकर बीमारी ज़ाहिर कर देता है! **`#DIV/0!`** = ज़ीरो या खाली सेल से भाग दिया। **`#N/A`** = `VLOOKUP` को नाम मिला ही नहीं। **`#NAME?`** = फ़ॉर्मूले की स्पेलिंग गलत लिख दी। **`#VALUE!`** = नंबर के साथ टेक्स्ट जोड़ने लगे। **`#REF!`** = जिस सेल से फ़ॉर्मूला जुड़ा था, वह रो/कॉलम ही डिलीट हो गया! और **`###`** तो सबसे मज़ेदार है—कोई एरर नहीं, बस कॉलम थोड़ा संकरा है, खींचकर चौड़ा कर दो!',
        simpleEn: 'Excel error codes pop up in nearly every practical and viva—luckily each one tells you its exact story! **`#DIV/0!`** means you divided by zero or a blank cell. **`#N/A`** means `VLOOKUP`/`XLOOKUP` could not find a match. **`#NAME?`** means a typo in the function name or missing quotes. **`#VALUE!`** means mixing text into math. **`#REF!`** means you deleted a row or column a formula relied on. And **`###`** is not even an error—just widen the narrow column! Wrap formulas in `IFERROR()` to keep reports spotless.',
      ),
      keyPoints: [
        BilingualText(
          hi: '`IFERROR( सूत्र, 0 )` किसी भी त्रुटि कोड को नियंत्रित करके साफ़ मान दिखाता है।',
          en: 'Wrap formulas in `IFERROR(formula, "Not Found")` to display clean fallback values.',
        ),
        BilingualText(
          hi: 'Relative (`A1`), Absolute (`\$A\$1`), और Mixed (`\$A1` या `A\$1`) संदर्भ याद रखें।',
          en: 'Know Relative (`A1`), Absolute (`\$A\$1`), and Mixed (`\$A1` / `A\$1`) cell references.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n6',
      tag: BilingualText(hi: 'Excel फ़ॉर्मूले', en: 'Excel Functions'),
      heading: BilingualText(
        hi: '6. सर्वाधिक पूछे जाने वाले Excel फ़ंक्शन का संक्षिप्त कोष',
        en: '6. Most-Tested Excel Functions Cheat Sheet',
      ),
      content: BilingualText(
        hi: 'परीक्षा के दौरान फ़ॉर्मूला सिंटैक्स बिल्कुल स्पष्ट होना चाहिए। `COUNT()` केवल संख्यात्मक सेल गिनता है, `COUNTA()` सभी गैर-खाली सेल और `COUNTBLANK()` खाली सेल गिनता है। `SUMIF`/`COUNTIF` एक शर्त के आधार पर योग व गणना करते हैं। `VLOOKUP(lookup_value, table_array, col_index, FALSE)` में `FALSE` (या `0`) सटीक मिलान (Exact Match) देता है। टेक्स्ट फ़ंक्शन में `LEFT()`, `RIGHT()`, `MID()`, `LEN()`, `TRIM()` और `CONCAT()` बार-बार पूछे जाते हैं।',
        en: 'Exact syntax matters in Excel exams. `COUNT()` tallies numbers only, `COUNTA()` tallies all non-empty cells, and `COUNTBLANK()` tallies empty cells. `SUMIF`/`COUNTIF` aggregate based on a single condition (`SUMIFS`/`COUNTIFS` for multiple conditions). In `VLOOKUP(lookup_value, table_array, col_index, FALSE)`, the fourth argument `FALSE` enforces exact matching. Commonly asked text helpers include `LEFT()`, `RIGHT()`, `MID()`, `LEN()`, `TRIM()`, and `CONCAT()`.',
        simpleHi: 'Excel फ़ॉर्मूलों में बच्चे अक्सर `COUNT` और `COUNTA` में फँस जाते हैं—तो ऐसे याद रखिए: **`COUNT`** सिर्फ़ गिनती (Numbers) गिनता है, **`COUNTA`** (A = All) भरे हुए सारे सेल गिनता है चाहे टेक्स्ट हो या नंबर, और **`COUNTBLANK`** सिर्फ़ खाली डिब्बे गिनता है! इसी तरह `VLOOKUP` में आखिरी **`FALSE` (या `0`)** बोलता है "भाई बिल्कुल सटीक मिलान (Exact Match) देना!"। साथ में `IF`, `SUMIF`, `COUNTIF`, `LEN`, `TRIM`, `LEFT/RIGHT/MID` और `IFERROR` का नीचे दिया उदाहरण एक बार लिखकर ज़रूर अभ्यास कर लें।',
        simpleEn: 'Students constantly trip over `COUNT` vs `COUNTA`, so use this quick memory hook: **`COUNT`** counts *numbers only*, **`COUNTA`** (think A = All) counts *every non-empty cell*, and **`COUNTBLANK`** counts *empty ones*. When writing `VLOOKUP`, remember that trailing **`FALSE` (or `0`)** demands an exact match. Keep `IF`, `SUMIF`, `COUNTIF`, `IFERROR`, and text helpers (`LEFT`, `RIGHT`, `MID`, `LEN`, `TRIM`, `CONCAT`) fluent—practice typing the snippet below once from memory!',
      ),
      codeSnippet: '''=IF(D2>=40, "Pass", "Fail")
=VLOOKUP(A2, \$G\$2:\$I\$20, 3, FALSE)
=SUMIF(B2:B50, "DCA", C2:C50)
=COUNTIF(E2:E50, "Present")
=IFERROR(C2/D2, 0)''',
    ),
    NoteSection(
      id: 'dca_11_n7',
      tag: BilingualText(hi: 'MS Access', en: 'DBMS Keys'),
      heading: BilingualText(
        hi: '7. MS Access और डेटाबेस कुंजियाँ (DBMS Keys)',
        en: '7. MS Access Objects and Relational Database Keys',
      ),
      content: BilingualText(
        hi: 'MS Access में चार प्रमुख ऑब्जेक्ट हैं: Tables (डेटा भंडारण), Queries (फ़िल्टर व विश्लेषण), Forms (सरल डेटा एंट्री इंटरफ़ेस) और Reports (प्रिंट-योग्य सारांश)। डेटाबेस में Primary Key प्रत्येक रिकॉर्ड को अनूठा (Unique) पहचानती है और कभी खाली (`NULL`) नहीं हो सकती। Foreign Key एक टेबल में दूसरे टेबल की Primary Key से जुड़कर रिलेशनशिप बनाती है। Candidate Key वे सभी कॉलम हैं जो Primary Key बन सकते हैं, जबकि Composite Key दो या अधिक कॉलम मिलाकर अनूठी पहचान बनाती है।',
        en: 'MS Access revolves around four core objects: Tables (storage), Queries (search/calculation), Forms (user-friendly data entry), and Reports (formatted summaries). In relational databases, a Primary Key uniquely identifies every row and cannot be `NULL` or duplicated. A Foreign Key links one table to another table\'s Primary Key to enforce referential integrity. Candidate Keys are eligible unique columns, Alternate Keys are unused candidate keys, and a Composite Key combines two or more columns to establish uniqueness.',
        simpleHi: 'MS Access के चार स्तंभ स्कूल के दफ़्तर जैसे हैं: **Tables** (असली रजिस्टर जहाँ डेटा रहता है), **Queries** (सवाल पूछकर छाँटना), **Forms** (डेटा भरने का आसान स्क्रीन फ़ॉर्म) और **Reports** (प्रिंसिपल के लिए साफ़ प्रिंट सारांश)। और डेटाबेस की चाबियाँ बिल्कुल आसान हैं: **Primary Key** हर छात्र के अनूठे Roll Number जैसी है—न दो लोगों का एक हो सकता है और न खाली (`NULL`) छूट सकता है! **Foreign Key** उसी Roll Number का इस्तेमाल दूसरी फ़ीस-टेबल में जोड़ने के लिए करती है ताकि बिना छात्र के कोई नकली फ़ीस रिकॉर्ड (Orphan Record) न बन सके।',
        simpleEn: 'Picture MS Access\'s four core objects like a school office: **Tables** are the master registers storing data, **Queries** ask filtered questions, **Forms** are friendly screens for typing entries, and **Reports** print crisp summaries. Database keys are equally simple: a **Primary Key** works like a student Roll Number—strictly unique and never blank (`NULL`). A **Foreign Key** sits in a second table (like Fee Receipts) pointing back to that Roll Number to enforce Referential Integrity so no orphan records can exist.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Referential Integrity: अनाथ रिकॉर्ड (Orphan Records) बनने से रोकता है।',
          en: 'Referential Integrity prevents orphan child records lacking a valid parent key.',
        ),
        BilingualText(
          hi: 'मुख्य डेटा प्रकार: Short Text, Long Text, Number, Currency, Date/Time, AutoNumber, Yes/No।',
          en: 'Key Access types: Short Text, Long Text, Number, Currency, Date/Time, AutoNumber, Yes/No.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n8',
      tag: BilingualText(hi: 'फ़ाइल एक्सटेंशन', en: 'File Extensions'),
      heading: BilingualText(
        hi: '8. महत्वपूर्ण फ़ाइल एक्सटेंशन की सूची',
        en: '8. Essential File Extensions Quick Reference',
      ),
      content: BilingualText(
        hi: 'फ़ाइल एक्सटेंशन ऑपरेटिंग सिस्टम को बताता है कि फ़ाइल किस प्रोग्राम में खुलेगी। प्रमुख ऑफिस एक्सटेंशन हैं: Word (`.docx`), Excel (`.xlsx`), PowerPoint (`.pptx`), Access (`.accdb`), PDF (`.pdf`), CSV कॉमा-अलग डेटा (`.csv`) और सादा टेक्स्ट (`.txt`)। मीडिया व वेब फ़ॉर्मैट में इमेज (`.jpg`, `.png`, `.svg`), ऑडियो (`.mp3`), वीडियो (`.mp4`), वेब पेज (`.html`) और संपीड़ित आर्काइव (`.zip`, `.7z`) आते हैं।',
        en: 'File extensions tell the operating system which program associates with a file. Key office formats include `.docx` (Word), `.xlsx` (Excel), `.pptx` (PowerPoint), `.accdb` (Access), `.pdf` (Portable Document Format), `.csv` (comma-separated values), and `.txt` (plain text). Common media and archive extensions include `.jpg`/`.png` (images), `.mp3` (audio), `.mp4` (video), `.html` (web page), and `.zip`/`.7z` (compressed archives).',
        simpleHi: 'फ़ाइल के नाम के पीछे लगा डॉट-वाला एक्सटेंशन बिल्कुल आदमी के सरनेम की तरह है—वही Windows को बताता है कि फ़ाइल किस ऐप के घर खुलेगी! ऑफिस वाले चार मुख्य नाम तुरंत याद रखो: `.docx` (Word), `.xlsx` (Excel), `.pptx` (PowerPoint) और `.accdb` (Access)। इनके अलावा `.pdf`, `.csv` (सिर्फ़ सादा कॉमा-अलग डेटा, कोई चार्ट या रंग नहीं!), `.txt`, `.jpg/.png`, `.mp3/.mp4`, `.html` और `.zip/.7z` पक्के पूछे जाते हैं। और हाँ, कभी `.pdf.exe` जैसा दोहरा एक्सटेंशन दिखे तो तुरंत समझ जाओ—यह वायरस का जाल है!',
        simpleEn: 'A file extension acts like a nameplate telling Windows which program opens that file. Lock down the Office quartet first: `.docx` (Word), `.xlsx` (Excel), `.pptx` (PowerPoint), and `.accdb` (Access). Keep `.pdf`, `.csv` (raw plain-text tables only—zero formulas or colors!), `.txt`, `.jpg`/`.png`, `.mp3`/`.mp4`, `.html`, and `.zip`/`.7z` sharp too. One security bonus tip: if you ever spot a sneaky double extension like `.pdf.exe`, never open it—that is a classic malware disguise.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Windows में अज्ञात एक्सटेंशन (जैसे `.pdf.exe`) संदिग्ध मैलवेयर हो सकता है।',
          en: 'Double extensions like `.pdf.exe` are a common malware disguise—never open them.',
        ),
        BilingualText(
          hi: 'MS Excel की `.csv` फ़ाइल में फ़ॉर्मैटिंग या चार्ट सेव नहीं होते, केवल सादा डेटा रहता है।',
          en: '`.csv` stores raw plain-text tables only—no formulas, colors, or charts survive.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n9',
      tag: BilingualText(hi: 'सुरक्षा पुनरावृत्ति', en: 'Security Recap'),
      heading: BilingualText(
        hi: '9. साइबर सुरक्षा, क्लाउड और ऑटोमेशन पुनरावृत्ति',
        en: '9. Security, Cloud & Automation Highlights',
      ),
      content: BilingualText(
        hi: 'अंतिम समय की पुनरावृत्ति में तीन मुख्य सूत्र अवश्य याद रखें: सुरक्षा के लिए CIA ट्रायड (Confidentiality, Integrity, Availability), डेटा बचाव के लिए 3-2-1 बैकअप नियम (3 प्रतियाँ, 2 मीडिया, 1 ऑफ़-साइट) और क्लाउड शेयरिंग में न्यूनतम अधिकार नियम (Viewer / Commenter / Editor)। इसके साथ OCR, PDF Redaction बनाम काला आयत, DSC डिजिटल सिग्नेचर और `Windows + V` क्लिपबोर्ड हिस्ट्री अक्सर मौखिक परीक्षा में पूछे जाते हैं।',
        en: 'Keep three anchor frameworks sharp before exams: the CIA Triad (Confidentiality, Integrity, Availability), the 3-2-1 Backup Rule (3 copies, 2 media types, 1 off-site), and Least-Privilege cloud sharing (Viewer, Commenter, Editor). Examiners also frequently quiz OCR vs image PDFs, true PDF Redaction vs drawing black boxes, Digital Signatures (IT Act 2000), and Windows Clipboard History (`Win + V`).',
        simpleHi: 'अध्याय 7–9 में से आखिरी दोहराव के लिए बस ये तीन जादुई सूत्र अपनी जेब में रखिए: सुरक्षा = **CIA ट्रायड** (Confidentiality, Integrity, Availability), डेटा बचाव = **3-2-1 बैकअप नियम** (3 कॉपियाँ, 2 अलग मीडिया, 1 ऑफ़-साइट/क्लाउड), और क्लाउड शेयरिंग = **Least Privilege** (Viewer / Commenter / Editor)। इनके साथ OCR, असली PDF Redaction बनाम काला डिब्बा, IT Act 2000 के तहत DSC डिजिटल सिग्नेचर और `Win + V` क्लिपबोर्ड हिस्ट्री दोहरा लो—बस तैयारी पक्की!',
        simpleEn: 'Before walking into the exam, keep three quick anchor formulas sharp from Chapters 7–9: security = **CIA Triad** (Confidentiality, Integrity, Availability), backups = **3-2-1 Rule** (3 copies, 2 media types, 1 off-site), and sharing = **Least Privilege** (Viewer / Commenter / Editor). Toss in OCR, real PDF Redaction vs drawing a black rectangle, IT Act 2000 Digital Signatures, and `Win + V` Clipboard History and you have that entire unit covered.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'System Restore OS सेटिंग्स लौटाता है; निजी दस्तावेज़ों को नहीं हटाता।',
          en: 'System Restore rolls back OS state without erasing personal files.',
        ),
        BilingualText(
          hi: 'रैंसमवेयर लक्षण दिखते ही सबसे पहले Wi-Fi और LAN केबल अलग करें।',
          en: 'On suspected ransomware, immediately disconnect Wi-Fi and Ethernet.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n10',
      tag: BilingualText(hi: 'वाइवा शिष्टाचार', en: 'Viva Etiquette'),
      heading: BilingualText(
        hi: '10. वाइवा (मौखिक परीक्षा) शिष्टाचार और प्रस्तुति कौशल',
        en: '10. Viva Voce Etiquette and Body Language',
      ),
      content: BilingualText(
        hi: 'वाइवा में केवल सही उत्तर ही नहीं, बल्कि आपका आत्मविश्वास, विनम्रता और प्रस्तुति भी अंक दिलाती है। कमरे में प्रवेश से पहले अनुमति लें ("May I come in, Sir/Ma\'am?"), साफ़-सुथरी औपचारिक पोशाक पहनें, अभिवादन करें और कुर्सी पर बिना आवाज़ के सीधे बैठें। प्रश्न ध्यान से पूरा सुनें, बीच में न काटें और स्पष्ट व संक्षिप्त उत्तर दें। अपनी प्रैक्टिकल फ़ाइल (रफ़ कॉपी नहीं) पहले से क्रमबद्ध रखें।',
        en: 'In a viva examination, poise and professionalism count alongside technical accuracy. Dress neatly, ask permission before entering, greet the examiner politely, sit upright, and maintain calm eye contact. Listen to the entire question before answering, never interrupt the examiner, and deliver concise structured responses instead of rambling. Carry a well-indexed practical file with signed lab sheets.',
        simpleHi: 'असली बात बताऊँ? वाइवा में परीक्षक सिर्फ़ किताब की परिभाषा नहीं देखता—वह देखता है कि यह बच्चा ऑफिस में बैठने के काबिल कितना है! साफ़-सुथरे कपड़ों में जाइए, दरवाज़े पर "May I come in, Sir/Ma\'am?" बोलिए, अभिवादन करके कहने पर ही बैठिए और सीधी नज़र मिलाकर शांत आवाज़ में बोलिए। हर जवाब का सीधा फॉर्मूला रखिए—**पहले 1 लाइन की सटीक परिभाषा, फिर 1 छोटा ऑफिस उदाहरण**। और हाँ, अपनी हस्ताक्षरित प्रैक्टिकल फ़ाइल पहले से सही क्रम में सजाकर ले जाइए!',
        simpleEn: 'Here is a little secret from examiners: a viva scores your *workplace polish* almost as much as your definitions. Dress neatly, ask permission at the door, greet calmly, sit upright, and let the examiner finish the whole question before jumping in. Use the winning two-step answer formula: **one crisp sentence defining the concept, followed by one real office example**. Keep your signed, indexed practical file ready on the table and thank the examiner politely on your way out.',
      ),
      steps: [
        BilingualText(
          hi: 'प्रवेश से पहले अनुमति लें और अभिवादन के बाद बैठने के लिए कहने पर ही बैठें।',
          en: 'Ask permission to enter, greet warmly, and sit only after being invited.',
        ),
        BilingualText(
          hi: 'आई-कॉन्टैक्ट बनाए रखें और तेज़ नहीं बल्कि संतुलित गति में बोलें।',
          en: 'Maintain steady eye contact and speak at a calm, audible pace.',
        ),
        BilingualText(
          hi: 'उत्तर में पहले परिभाषा, फिर 1 छोटा उदाहरण दें (जैसे "DNS नाम को IP में बदलता है...")।',
          en: 'Answer in two steps: crisp definition first, followed by one concrete example.',
        ),
        BilingualText(
          hi: 'बाहर निकलते समय परीक्षक को धन्यवाद ("Thank you") कहें और कुर्सी व्यवस्थित करें।',
          en: 'Thank the examiner politely when leaving and slide your chair neatly back.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n11',
      tag: BilingualText(hi: 'रणनीति', en: 'Handling Tough Qs'),
      heading: BilingualText(
        hi: '11. यदि किसी प्रश्न का उत्तर न आए तो कैसे संभालें',
        en: '11. How to Handle Difficult or Unknown Viva Questions',
      ),
      content: BilingualText(
        hi: 'हर विद्यार्थी से कोई न कोई ऐसा प्रश्न पूछा जा सकता है जिसका सटीक उत्तर उसे याद न हो। ऐसी स्थिति में गलत अनुमान लगाना या कहानी बनाना परीक्षक को नाराज़ करता है। इसके बजाय विनम्रता से कहें: "क्षमा करें सर/मैम, मुझे इस समय सटीक उत्तर याद नहीं आ रहा, लेकिन मैं इसके संबंधित विषय की जानकारी दे सकता हूँ।" इससे आपकी ईमानदारी और सीखने की सकारात्मक प्रवृत्ति झलकती है।',
        en: 'Even top students encounter occasional viva questions they cannot recall immediately. Guessing wildly or bluffing damages credibility instantly. Instead, respond honestly and gracefully: "Excuse me Sir/Ma\'am, I cannot recall the exact term at the moment, though I understand the related concept—may I explain that?" Calm honesty earns far more respect than fabricated answers.',
        simpleHi: 'एक बात से बिल्कुल मत डरिए—टॉपर बच्चों से भी कभी-न-कभी ऐसा सवाल पूछा जाता है जिसका जवाब उस पल याद नहीं आता! ऐसे समय तुक्का मारना या घुमा-फिराकर कहानी बनाना सबसे बड़ी गलती है; परीक्षक सेकंड भर में पकड़ लेते हैं। इसकी बजाय मुस्कुराकर ईमानदारी से कह दीजिए—"सॉरी सर/मैम, अभी सटीक शब्द याद नहीं आ रहा, क्या मैं इसके जुड़ा हुआ कॉन्सेप्ट बता सकता हूँ?" और एक अंदर की ट्रिक सुनिए: परीक्षक अक्सर वही अगला सवाल पूछते हैं जो शब्द आपने अपने पिछले जवाब में बोला हो—इसलिए वही तकनीकी शब्द बोलिए जिन्हें आप सच में समझा सकें!',
        simpleEn: 'Do not panic if a blank hits you mid-viva—even top scorers get stumped occasionally! Whatever you do, never bluff or spin a wild guess; examiners spot that instantly. Just pause calmly and say, "Excuse me Sir/Ma\'am, I am blanking on the exact term right now—may I explain the related idea instead?" And remember one golden insider tip: examiners almost always pull their *next* question straight from a buzzword you just dropped, so only mention terms you can actually back up!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'घबराहट या मौन से बेहतर है "मुझे पुनः दोहराने की अनुमति दें" पूछकर समय लेना।',
          en: 'Politely ask the examiner to rephrase if a question sounds unclear.',
        ),
        BilingualText(
          hi: 'अक्सर परीक्षक उसी विषय से प्रश्न पूछते हैं जो आपने अपने पिछले उत्तर में बोला हो—केवल वही शब्द बोलें जो आप समझा सकें!',
          en: 'Examiners often follow up on buzzwords you mention—only name terms you can explain.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_11_n12',
      tag: BilingualText(hi: 'मॉडल उत्तर', en: 'Model Viva Q&A'),
      heading: BilingualText(
        hi: '12. परीक्षक के पसंदीदा मॉडल वाइवा प्रश्नोत्तर',
        en: '12. Top Examiner Favorite Viva Questions & Crisp Answers',
      ),
      content: BilingualText(
        hi: 'निम्न उच्च-प्रभाव वाले प्रश्न अधिकांश DCA वाइवा परीक्षाओं में सीधे दोहराए जाते हैं। इन्हें ज़ोर से बोलकर अभ्यास करें ताकि परीक्षा हॉल में आपका उत्तर बिना अटके, सटीक और आत्मविश्वासपूर्ण निकले। याद रखें: परीक्षक लंबी किताबी भाषा की अपेक्षा स्पष्ट व्यावहारिक समझ पसंद करते हैं।',
        en: 'The questions below appear repeatedly across Indian DCA practical vivas. Practice answering them aloud in 15–20 seconds each so your responses sound crisp, natural, and accurate under exam pressure. Remember: examiners reward clear practical intuition over memorized paragraphs.',
        simpleHi: 'ये चारों जोड़े (`RAM vs ROM`, `Delete vs Backspace`, `Save vs Save As`, `CC vs BCC`) भारत के लगभग हर DCA वाइवा में फेवरेट सवाल हैं! इन्हें मन ही मन पढ़ने की बजाय घर में शीशे के सामने 15–20 सेकंड में ज़ोर से बोलकर अभ्यास कीजिए। जब आप बिना अटके साफ़, सीधी और व्यावहारिक भाषा में जवाब देंगे, तो परीक्षक के चेहरे पर खुद मुस्कान आ जाएगी!',
        simpleEn: 'These classic contrasts—`RAM vs ROM`, `Delete vs Backspace`, `Save vs Save As`, and `CC vs BCC`—show up in DCA vivas everywhere across India. Don\'t just skim them silently; practice saying each answer aloud in 15 crisp seconds so it rolls off your tongue naturally even when nerves kick in. Clear, practical phrasing always beats stiff memorized paragraphs.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'RAM बनाम ROM: RAM अस्थायी (Volatile) कार्य मेमोरी है; ROM स्थायी (Non-volatile) बूट निर्देश रखती है।',
          en: 'RAM vs ROM: RAM is volatile working memory; ROM is non-volatile holding boot firmware.',
        ),
        BilingualText(
          hi: 'Delete बनाम Backspace: Backspace कर्सर के बाएँ और Delete कर्सर के दाएँ अक्षर मिटाता है।',
          en: 'Backspace removes text left of the cursor; Delete removes text to the right.',
        ),
        BilingualText(
          hi: 'Save बनाम Save As: Save उसी फ़ाइल को अपडेट करता है; Save As नया नाम, फ़ॉर्मैट या लोकेशन देता है।',
          en: 'Save updates the current file; Save As creates a copy with a new name, format, or path.',
        ),
        BilingualText(
          hi: 'CC बनाम BCC: CC पते सबको दिखते हैं; BCC पते अन्य प्राप्तकर्ताओं से छिपे रहते हैं।',
          en: 'CC exposes recipient lists to everyone; BCC keeps them confidential.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Volatile Memory (अस्थायी मेमोरी)', en: 'Volatile Memory'),
      definition: BilingualText(
        hi: 'वह मेमोरी जो बिजली बंद होते ही अपना डेटा खो देती है (जैसे RAM)।',
        en: 'Memory that loses its stored contents immediately when power turns off (e.g., RAM).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Primary Key', en: 'Primary Key'),
      definition: BilingualText(
        hi: 'डेटाबेस टेबल का वह स्तंभ जो हर पंक्ति की अनूठी पहचान करता है और NULL नहीं हो सकता।',
        en: 'Unique, non-NULL column identifying each row in a relational database table.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Foreign Key', en: 'Foreign Key'),
      definition: BilingualText(
        hi: 'एक टेबल का फ़ील्ड जो दूसरे टेबल की Primary Key को संदर्भित कर संबंध स्थापित करता है।',
        en: 'A field in one table pointing to the Primary Key of another table to link records.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Referential Integrity', en: 'Referential Integrity'),
      definition: BilingualText(
        hi: 'वह नियम जो सुनिश्चित करता है कि Foreign Key हमेशा किसी वैध Primary Key से जुड़ी हो।',
        en: 'Database constraint preventing invalid or orphan relationships between tables.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: '#N/A त्रुटि', en: '#N/A Error'),
      definition: BilingualText(
        hi: 'Excel लुकअप फ़ंक्शन (`VLOOKUP`/`XLOOKUP`) में वांछित मान न मिलने पर दिखने वाला त्रुटि कोड।',
        en: 'Excel error indicating a lookup function could not locate the searched value.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: '#DIV/0! त्रुटि', en: '#DIV/0! Error'),
      definition: BilingualText(
        hi: 'किसी संख्या को शून्य या खाली सेल से भाग देने पर आने वाली Excel गणना त्रुटि।',
        en: 'Excel error triggered when a formula divides by zero or an empty cell.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Absolute Reference', en: 'Absolute Cell Reference'),
      definition: BilingualText(
        hi: 'Excel सेल संदर्भ जैसे `\$A\$1` जो फ़ॉर्मूला कॉपी करने पर भी स्थिर रहता है।',
        en: 'Excel cell reference locked with dollar signs (e.g., `\$A\$1`) so it never shifts on copy.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वाइवा (Viva Voce)', en: 'Viva Voce'),
      definition: BilingualText(
        hi: 'प्रैक्टिकल परीक्षा के साथ परीक्षक द्वारा ली जाने वाली मौखिक मूल्यांकन परीक्षा।',
        en: 'Oral examination testing conceptual clarity, reasoning, and practical confidence.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Excel त्रुटि कोड त्वरित संदर्भ तालिका',
        en: 'Excel Formula Error Codes Quick Reference',
      ),
      headers: [
        BilingualText(hi: 'त्रुटि कोड', en: 'Error Code'),
        BilingualText(hi: 'मुख्य कारण', en: 'Root Cause'),
        BilingualText(hi: 'सुधार उपाय', en: 'Quick Fix'),
      ],
      rows: [
        [
          BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
          BilingualText(hi: 'शून्य या खाली सेल से भाग', en: 'Division by zero / blank'),
          BilingualText(hi: 'भाजक जांचें या IFERROR लगाएँ', en: 'Check divisor or wrap IFERROR'),
        ],
        [
          BilingualText(hi: '#N/A', en: '#N/A'),
          BilingualText(hi: 'Lookup मान नहीं मिला', en: 'Lookup value missing'),
          BilingualText(hi: 'स्पेलिंग, TRIM व रेंज जाँचें', en: 'Verify spelling, TRIM & range'),
        ],
        [
          BilingualText(hi: '#NAME?', en: '#NAME?'),
          BilingualText(hi: 'गलत फ़ंक्शन नाम या बिना कोट्स टेक्स्ट', en: 'Typo in function name'),
          BilingualText(hi: 'फ़ॉर्मूला नाम की वर्तनी सुधारें', en: 'Correct spelling / add quotes'),
        ],
        [
          BilingualText(hi: '#VALUE!', en: '#VALUE!'),
          BilingualText(hi: 'गलत डेटा प्रकार (टेक्स्ट + संख्या)', en: 'Wrong argument data type'),
          BilingualText(hi: 'संख्या फ़ॉर्मैट और सेल मान जाँचें', en: 'Ensure numeric values only'),
        ],
        [
          BilingualText(hi: '#REF!', en: '#REF!'),
          BilingualText(hi: 'संदर्भित सेल/कॉलम डिलीट हुआ', en: 'Referenced cell deleted'),
          BilingualText(hi: 'Undo करें या नया सेल चुनें', en: 'Undo or restore valid cell ref'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'उच्च-आवृत्ति नेटवर्क प्रोटोकॉल और पोर्ट',
        en: 'High-Frequency Network Protocols & Ports',
      ),
      headers: [
        BilingualText(hi: 'प्रोटोकॉल', en: 'Protocol'),
        BilingualText(hi: 'पोर्ट नंबर', en: 'Default Port'),
        BilingualText(hi: 'मुख्य कार्य', en: 'Primary Purpose'),
      ],
      rows: [
        [
          BilingualText(hi: 'FTP / SFTP', en: 'FTP / SFTP'),
          BilingualText(hi: '21 / 22', en: '21 / 22'),
          BilingualText(hi: 'फ़ाइल ट्रांसफ़र (सादा / सुरक्षित)', en: 'File transfer (plain / secure)'),
        ],
        [
          BilingualText(hi: 'SMTP', en: 'SMTP'),
          BilingualText(hi: '25 / 587', en: '25 / 587'),
          BilingualText(hi: 'ईमेल भेजना', en: 'Outgoing email delivery'),
        ],
        [
          BilingualText(hi: 'DNS', en: 'DNS'),
          BilingualText(hi: '53', en: '53'),
          BilingualText(hi: 'डोमेन को IP में बदलना', en: 'Domain to IP lookup'),
        ],
        [
          BilingualText(hi: 'HTTP / HTTPS', en: 'HTTP / HTTPS'),
          BilingualText(hi: '80 / 443', en: '80 / 443'),
          BilingualText(hi: 'वेब ब्राउज़िंग (सादा / सुरक्षित)', en: 'Web browsing (plain / TLS)'),
        ],
        [
          BilingualText(hi: 'POP3 / IMAP', en: 'POP3 / IMAP'),
          BilingualText(hi: '110 / 143', en: '110 / 143'),
          BilingualText(hi: 'ईमेल प्राप्ति / मल्टी-डिवाइस सिंक', en: 'Mail download / sync'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'संबंधपरक डेटाबेस कुंजियों (Keys) का संबंध आरेख',
        en: 'Relational Database Primary & Foreign Key Relationship',
      ),
      ascii: '''[ Students Table ]                     [ FeePayments Table ]
+------------+---------+               +-----------+------------+--------+
| StudentID  | Name    |  1 --------> N| ReceiptNo | StudentID  | Amount |
| (PK)       |         |               | (PK)      | (FK)       |        |
+------------+---------+               +-----------+------------+--------+
  Unique, Not NULL                       Links back to Students.StudentID''',
      caption: BilingualText(
        hi: 'एक छात्र (Primary Key) के अनेक शुल्क भुगतान (Foreign Key) हो सकते हैं—इसे One-to-Many संबंध कहते हैं।',
        en: 'One Student (PK) maps to many FeePayments (FK) forming a classic One-to-Many relationship.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'वाइवा उत्तर देने की 3-चरण तकनीक (ACE विधि)',
        en: 'The 3-Step Viva Response Structure',
      ),
      ascii: '''[ Listen Carefully ] ---> [ 1. Direct Definition ]
                                    |
                          [ 2. Brief Real Example ]
                                    |
                          [ 3. Pause & Eye Contact ]''',
      caption: BilingualText(
        hi: 'स्पष्ट परिभाषा और एक व्यावहारिक उदाहरण देने के बाद रुकें ताकि परीक्षक अगला प्रश्न पूछ सके।',
        en: 'State a clear definition, follow with one crisp example, and pause confidently for the next question.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + Enter (Word) : नया पेज ब्रेक (Page Break) डालें',
    'Shift + F3 (Word) : चयनित टेक्स्ट का Case (UPPER/lower/Title) बदलें',
    'Ctrl + ` (Excel Backtick) : सभी सेल में परिणाम के बजाय फ़ॉर्मूले दिखाएँ/छिपाएँ (Show Formulas)',
    'F4 (Excel फ़ॉर्मूला बार में) : सेल संदर्भ को Relative ↔ Absolute (\$A\$1) बदलें',
    'Alt + = (Excel) : स्वतः `SUM()` फ़ॉर्मूला डालें (AutoSum)',
    'Ctrl + ; (Excel) : वर्तमान तारीख सीधे सेल में डालें (Ctrl + Shift + ; = समय)',
    'sfc /scannow (Admin CMD) : क्षतिग्रस्त Windows सिस्टम फ़ाइलों की जाँच व मरम्मत',
    'systeminfo (CMD) : OS बिल्ड, कुल RAM, होस्टनेम और नेटवर्क कार्ड विवरण देखें',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'नंबर सिस्टम आधार: Binary (2), Octal (8), Decimal (10), Hexadecimal (16); 1 Byte = 8 Bits।',
      en: 'Remember bases: Binary (2), Octal (8), Decimal (10), Hex (16), and 1 Byte = 8 Bits.',
    ),
    BilingualText(
      hi: 'मुख्य पोर्ट: FTP (21), SSH/SFTP (22), SMTP (25/587), DNS (53), HTTP (80), POP3 (110), IMAP (143), HTTPS (443)।',
      en: 'Key ports: FTP 21, SFTP 22, SMTP 25/587, DNS 53, HTTP 80, POP3 110, IMAP 143, HTTPS 443.',
    ),
    BilingualText(
      hi: 'CMD कमांड `dir`, `cd`, `md`, `cls`, `ipconfig /all`, `ping`, `nslookup` और `systeminfo` दोहराएँ।',
      en: 'Master essential CLI commands including `dir`, `cd`, `md`, `ipconfig`, `ping`, and `nslookup`.',
    ),
    BilingualText(
      hi: 'Excel त्रुटियाँ `#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!` व `###` को उदाहरण सहित याद रखें।',
      en: 'Know exact causes and fixes for `#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!`, and `###`.',
    ),
    BilingualText(
      hi: 'MS Access में Primary Key अनूठी/Non-NULL होती है और Foreign Key रिलेशनशिप बनाती है।',
      en: 'Primary Keys uniquely identify rows; Foreign Keys enforce relational links across tables.',
    ),
    BilingualText(
      hi: 'ऑफिस एक्सटेंशन `.docx`, `.xlsx`, `.pptx`, `.accdb`, `.csv`, `.pdf` और संदिग्ध डबल एक्सटेंशन पहचानें।',
      en: 'Recognize core office extensions and stay alert for double-extension malware like `.pdf.exe`.',
    ),
    BilingualText(
      hi: 'वाइवा में शांत स्वर, स्पष्ट परिभाषा + एक उदाहरण और विनम्र ईमानदारी सर्वोच्च प्रभाव डालती है।',
      en: 'Pair calm posture with crisp definitions, one example, and honest composure on unknown questions.',
    ),
    BilingualText(
      hi: 'कभी भी वाइवा में केवल अनुमान से गलत न बोलें और वही तकनीकी शब्द बोलें जिन्हें आप समझा सकें।',
      en: 'Never bluff or drop technical buzzwords you cannot defend in a follow-up question.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_11_p1',
      title: BilingualText(
        hi: 'रैपिड मॉक वाइवा और Excel त्रुटि सुधार अभ्यास (15 मिनट ड्रिल)',
        en: 'Rapid Mock Viva & Excel Error Debugging Drill',
      ),
      objective: BilingualText(
        hi: 'वास्तविक परीक्षा के दबाव में Excel की 5 त्रुटियों को तुरंत पहचानना, ठीक करना और मौखिक रूप से समझाना।',
        en: 'Identify, fix, and verbally explain 5 intentionally broken Excel formulas under timed exam conditions.',
      ),
      toolName: 'MS Excel & Practice Pair',
      duration: '20 Minutes',
      steps: [
        BilingualText(
          hi: 'एक नई Excel शीट में पाँच अलग-अलग जानबूझकर गलत फ़ॉर्मूले बनाएँ: `=10/0`, `=VLOOKUP("Z", A1:B5, 2, FALSE)`, `=SMU(A1:A5)`, `=A1+"Hello"`, और डिलीट किए कॉलम का संदर्भ।',
          en: 'Enter 5 broken formulas: `=10/0`, missing `VLOOKUP` key, typo `=SMU(A1:A5)`, `=A1+"Hello"`, and a deleted-column reference.',
        ),
        BilingualText(
          hi: 'प्रत्येक सेल पर दिखने वाला त्रुटि कोड (`#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!`) नोट करें।',
          en: 'Record each exact error code generated (`#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!`).',
        ),
        BilingualText(
          hi: 'स्टॉपवॉच चालू कर 5 मिनट में सभी 5 त्रुटियों को सही फ़ॉर्मूला या `IFERROR()` से सुधारें।',
          en: 'Start a 5-minute timer and resolve all 5 errors cleanly using fixes or `IFERROR()`.',
        ),
        BilingualText(
          hi: '`Ctrl + `` (बैक-टिक) दबाकर फ़ॉर्मूला व्यू में जाँचें कि सभी सूत्र साफ़ और सही हैं।',
          en: 'Press `Ctrl + `` (backtick) to toggle Show Formulas and audit every corrected formula.',
        ),
        BilingualText(
          hi: 'अपने सहपाठी को बिना स्क्रीन देखे प्रत्येक त्रुटि का कारण व समाधान 1 वाक्य में बोलकर सुनाएँ।',
          en: 'Explain the cause and fix of each error aloud in one crisp sentence to a study partner.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सभी 5 त्रुटियों से मुक्त Excel शीट और तेज़ व स्पष्ट मौखिक वाइवा अभ्यास।',
        en: 'A zero-error Excel workbook paired with confident 1-sentence oral explanations.',
      ),
    ),
    PracticalTask(
      id: 'dca_11_p2',
      title: BilingualText(
        hi: 'DCA संपूर्ण प्रैक्टिकल पोर्टफ़ोलियो और CMD चेकलिस्ट सत्यापन',
        en: 'Complete DCA Portfolio Audit & Rapid CMD Recap Drill',
      ),
      objective: BilingualText(
        hi: 'वाइवा परीक्षा से पूर्व प्रैक्टिकल फ़ाइल के क्रम, नाम और मुख्य CMD कमांडों का त्वरित परीक्षण करना।',
        en: 'Audit practical lab submissions and verify rapid fluency with essential Windows CMD commands.',
      ),
      toolName: 'Windows Explorer & CMD',
      duration: '20 Minutes',
      steps: [
        BilingualText(
          hi: 'अपने DCA प्रैक्टिकल फ़ोल्डर को खोलकर जाँचें कि Word, Excel, PowerPoint और Access के सभी अभ्यास फ़ाइल सही नाम से मौजूद हैं।',
          en: 'Review your practical folder to confirm Word, Excel, PowerPoint, and Access files are cleanly named.',
        ),
        BilingualText(
          hi: 'Command Prompt खोलें और क्रमशः `systeminfo | findstr /B /C:"OS"`, `ipconfig`, `dir` और `ping -n 2 127.0.0.1` चलाएँ।',
          en: 'Run `systeminfo | findstr /B /C:"OS"`, `ipconfig`, `dir`, and `ping -n 2 127.0.0.1` inside CMD.',
        ),
        BilingualText(
          hi: 'स्क्रीन पर आए आउटपुट को समझकर अपने सहपाठी को IPv4, OS बिल्ड और Loopback का अर्थ समझाएँ।',
          en: 'Walk a partner through reading your OS version, IPv4 address, and loopback test result.',
        ),
        BilingualText(
          hi: 'एक पेन ड्राइव और क्लाउड ड्राइव पर पूरे प्रैक्टिकल फ़ोल्डर का बैकअप लें ताकि परीक्षा के दिन कोई फ़ाइल न छूटे।',
          en: 'Back up the complete practical folder to both a USB drive and cloud storage before exam day.',
        ),
        BilingualText(
          hi: 'प्रैक्टिकल नोटबुक के इंडेक्स में तारीख, उद्देश्य और शिक्षक के हस्ताक्षर सत्यापित करें।',
          en: 'Verify your physical practical notebook index lists dates, objectives, and instructor signatures.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'पूर्णतः व्यवस्थित बैकअप-युक्त प्रैक्टिकल पोर्टफ़ोलियो और सहज CMD प्रदर्शन क्षमता।',
        en: 'A backed-up, indexed DCA practical portfolio and fluent command-line readiness.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'वाइवा परीक्षक पूछते हैं: "Excel में `COUNT` और `COUNTA` में क्या अंतर है? एक उदाहरण दीजिए।" आप क्या उत्तर देंगे?',
        en: 'A viva examiner asks: "Differentiate between `COUNT` and `COUNTA` in Excel with one example." How will you reply?',
      ),
      answer: BilingualText(
        hi: '`COUNT()` केवल उन सेल को गिनता है जिनमें संख्याएँ (Numbers/Dates) होती हैं, जबकि `COUNTA()` सभी गैर-खाली सेल को गिनता है चाहे उनमें टेक्स्ट हो या संख्या। उदाहरण: यदि `A1:A4` में `10`, `"DCA"`, `25`, और खाली सेल हो, तो `COUNT(A1:A4)` = `2` और `COUNTA(A1:A4)` = `3` आएगा।',
        en: '`COUNT()` tallies only cells containing numeric values (or dates), whereas `COUNTA()` tallies every non-empty cell including text. For example, if `A1:A4` holds `10`, `"DCA"`, `25`, and blank, `COUNT(A1:A4)` returns `2` while `COUNTA(A1:A4)` returns `3`.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'परीक्षक पूछते हैं: "क्या एक MS Access टेबल में दो अलग-अलग Primary Key बनाई जा सकती हैं?" स्पष्ट उत्तर दीजिए।',
        en: 'Examiner asks: "Can a single MS Access table contain two separate Primary Keys?" Give a precise answer.',
      ),
      answer: BilingualText(
        hi: 'नहीं, एक टेबल में केवल एक ही Primary Key हो सकती है। हाँ, आवश्यकता पड़ने पर दो या अधिक कॉलमों को एक साथ मिलाकर एक `Composite Primary Key` अवश्य बनाई जा सकती है ताकि उनका संयोजन अनूठा (Unique) रहे।',
        en: 'No, a table can have only one Primary Key. However, two or more columns can be combined together to form a single `Composite Primary Key` so their combined pair stays unique.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि वाइवा के दौरान परीक्षक आपसे ऐसा शॉर्टकट पूछें जो आपको बिल्कुल याद नहीं आ रहा, तो आप किस प्रकार उत्तर देंगे?',
        en: 'If an examiner asks for an obscure keyboard shortcut you genuinely cannot recall, how should you respond?',
      ),
      answer: BilingualText(
        hi: 'गलत अनुमान लगाए बिना शांत और विनम्र स्वर में कहूँगा: "क्षमा करें सर/मैम, मुझे अभी सटीक शॉर्टकट कुंजी याद नहीं आ रही है, पर मैं माउस/रिबन मेनू से उस कमांड तक पहुँचने का सही क्रम बता सकता हूँ।" फिर रिबन का सही टैब व विकल्प समझाऊँगा।',
        en: 'Avoid guessing. Say calmly: "Excuse me Sir/Ma\'am, I do not recall the exact shortcut key right now, though I can show the exact ribbon menu path to execute that command," and explain the menu steps accurately.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_11_q1',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'वाइवा रिवीज़न: Hexadecimal प्रणाली में 0–9 और A–F मिलाकर कुल आधार (Radix) कितना होता है?',
        en: 'Viva recap: combining digits 0–9 and A–F, what is the radix of Hexadecimal?',
      ),
      options: [
        BilingualText(hi: '2', en: '2'),
        BilingualText(hi: '8', en: '8'),
        BilingualText(hi: '10', en: '10'),
        BilingualText(hi: '16', en: '16'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Hexadecimal में 16 प्रतीक (`0–9` और `A–F`) होते हैं, इसलिए इसका आधार 16 है।',
        en: 'Hexadecimal uses 16 symbols (`0–9` and `A–F`), giving it base 16.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q2',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '1 Byte में कितने Bits होते हैं?',
        en: 'How many bits equal 1 byte?',
      ),
      options: [
        BilingualText(hi: '4 Bits', en: '4 bits'),
        BilingualText(hi: '8 Bits', en: '8 bits'),
        BilingualText(hi: '16 Bits', en: '16 bits'),
        BilingualText(hi: '1024 Bits', en: '1024 bits'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '4 बिट = 1 निबल और 8 बिट = 1 बाइट होता है।',
        en: '4 bits form 1 nibble, and 8 bits form 1 byte.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q3',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'DNS प्रोटोकॉल सामान्यतः किस डिफ़ॉल्ट पोर्ट नंबर का उपयोग करता है?',
        en: 'Which default port number is used by DNS?',
      ),
      options: [
        BilingualText(hi: '21', en: '21'),
        BilingualText(hi: '53', en: '53'),
        BilingualText(hi: '80', en: '80'),
        BilingualText(hi: '110', en: '110'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'DNS पोर्ट 53 (UDP/TCP) पर डोमेन नाम को IP एड्रेस में बदलता है।',
        en: 'DNS resolves domain names to IP addresses on port 53.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q4',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'FTP का डिफ़ॉल्ट पोर्ट नंबर कौन-सा है?',
        en: 'Which default port number does standard FTP use?',
      ),
      options: [
        BilingualText(hi: '21', en: '21'),
        BilingualText(hi: '443', en: '443'),
        BilingualText(hi: '143', en: '143'),
        BilingualText(hi: '587', en: '587'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'FTP नियंत्रण पोर्ट 21 और सुरक्षित SFTP/SSH पोर्ट 22 का उपयोग करता है।',
        en: 'FTP uses port 21 (control), while SFTP/SSH uses port 22.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q5',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में किसी संख्या को शून्य या खाली सेल से भाग देने पर कौन-सी त्रुटि आती है?',
        en: 'Which Excel error appears when a formula divides a number by zero or an empty cell?',
      ),
      options: [
        BilingualText(hi: '#REF!', en: '#REF!'),
        BilingualText(hi: '#NAME?', en: '#NAME?'),
        BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
        BilingualText(hi: '#N/A', en: '#N/A'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'गणित में शून्य से विभाजन परिभाषित नहीं है, इसलिए Excel `#DIV/0!` दिखाता है।',
        en: 'Division by zero is undefined, triggering `#DIV/0!`.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q6',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में `VLOOKUP` या `XLOOKUP` को वांछित मान न मिलने पर कौन-सी त्रुटि आती है?',
        en: 'Which Excel error indicates that `VLOOKUP` could not find a matching value?',
      ),
      options: [
        BilingualText(hi: '#N/A', en: '#N/A'),
        BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
        BilingualText(hi: '#NUM!', en: '#NUM!'),
        BilingualText(hi: '###', en: '###'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`#N/A` (Not Available) लुकअप टेबल में मान अनुपस्थित होने पर दिखता है।',
        en: '`#N/A` means the lookup value is Not Available in the target range.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q7',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में किसी फ़ंक्शन की वर्तनी गलत लिखने (जैसे `=SMU(A1:A5)`) पर कौन-सी त्रुटि दिखती है?',
        en: 'Which error occurs if a formula contains a misspelled function name like `=SMU(A1:A5)`?',
      ),
      options: [
        BilingualText(hi: '#VALUE!', en: '#VALUE!'),
        BilingualText(hi: '#NAME?', en: '#NAME?'),
        BilingualText(hi: '#REF!', en: '#REF!'),
        BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Excel जब लिखे हुए फ़ंक्शन नाम को पहचान नहीं पाता तो `#NAME?` दिखाता है।',
        en: '`#NAME?` signals Excel does not recognize the formula keyword.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q8',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Excel में किसी संदर्भित पंक्ति या कॉलम को डिलीट करने पर कौन-सी त्रुटि आती है?',
        en: 'Deleting a column referenced by an existing Excel formula triggers which error?',
      ),
      options: [
        BilingualText(hi: '#N/A', en: '#N/A'),
        BilingualText(hi: '#NAME?', en: '#NAME?'),
        BilingualText(hi: '#REF!', en: '#REF!'),
        BilingualText(hi: '#DIV/0!', en: '#DIV/0!'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`#REF!` का अर्थ Invalid Cell Reference है—डिलीट हुए सेल का पता टूट गया।',
        en: '`#REF!` denotes an invalid or deleted cell reference.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q9',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Excel में पूरी शीट के परिणामों की जगह सभी फ़ॉर्मूले दिखाने का शॉर्टकट क्या है?',
        en: 'Which shortcut toggles Show Formulas across an entire Excel worksheet?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + ` (Backtick)', en: 'Ctrl + ` (Backtick)'),
        BilingualText(hi: 'Ctrl + F', en: 'Ctrl + F'),
        BilingualText(hi: 'Alt + Enter', en: 'Alt + Enter'),
        BilingualText(hi: 'Ctrl + H', en: 'Ctrl + H'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '`Ctrl + `` (Tab के ऊपर वाली कुंजी) सभी सेल के सूत्र तुरंत प्रदर्शित या छिपाती है।',
        en: '`Ctrl + `` toggles between displaying calculated results and raw formulas.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q10',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'डेटाबेस में किस कुंजी (Key) का मान प्रत्येक रिकॉर्ड के लिए अनूठा होना चाहिए और NULL नहीं हो सकता?',
        en: 'Which database key must uniquely identify every record and cannot contain NULL values?',
      ),
      options: [
        BilingualText(hi: 'Foreign Key', en: 'Foreign Key'),
        BilingualText(hi: 'Primary Key', en: 'Primary Key'),
        BilingualText(hi: 'Non-Key Field', en: 'Non-Key Field'),
        BilingualText(hi: 'Caption Field', en: 'Caption Field'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Primary Key विशिष्टता (Uniqueness) और Not-NULL नियम दोनों का पालन करती है।',
        en: 'A Primary Key enforces uniqueness and forbids NULL entries.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q11',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक टेबल को दूसरी टेबल की Primary Key से जोड़कर संबंध बनाने वाली कुंजी कौन-सी है?',
        en: 'Which key connects a child table to the Primary Key of a parent table?',
      ),
      options: [
        BilingualText(hi: 'Primary Key', en: 'Primary Key'),
        BilingualText(hi: 'Default Key', en: 'Default Key'),
        BilingualText(hi: 'Foreign Key', en: 'Foreign Key'),
        BilingualText(hi: 'Mask Key', en: 'Mask Key'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Foreign Key दो टेबलों के बीच Referential Integrity के साथ संबंध जोड़ती है।',
        en: 'A Foreign Key establishes relational links across normalized tables.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q12',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows CMD में स्क्रीन को साफ़ (Clear) करने के लिए कौन-सा कमांड चलाते हैं?',
        en: 'Which Windows Command Prompt command clears the screen?',
      ),
      options: [
        BilingualText(hi: 'clear', en: 'clear'),
        BilingualText(hi: 'cls', en: 'cls'),
        BilingualText(hi: 'del', en: 'del'),
        BilingualText(hi: 'wipe', en: 'wipe'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Windows CMD में `cls` (Clear Screen) स्क्रीन खाली करता है।',
        en: '`cls` clears all previous output inside Windows CMD.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q13',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'CMD में क्षतिग्रस्त Windows सिस्टम फ़ाइलों की जाँच व मरम्मत करने वाला कमांड है:',
        en: 'Which elevated CMD command scans and repairs corrupted Windows system files?',
      ),
      options: [
        BilingualText(hi: 'ipconfig /all', en: 'ipconfig /all'),
        BilingualText(hi: 'dir /w', en: 'dir /w'),
        BilingualText(hi: 'sfc /scannow', en: 'sfc /scannow'),
        BilingualText(hi: 'md test', en: 'md test'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`sfc /scannow` (System File Checker) OS की मूल फ़ाइलों की जाँच व सुधार करता है।',
        en: '`sfc /scannow` runs the System File Checker utility to restore damaged OS files.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q14',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'DCA वाइवा जाँच: आधुनिक MS Access फ़ाइल किस एक्सटेंशन से सेव होती है?',
        en: 'DCA viva check: modern MS Access database files are saved with which extension?',
      ),
      options: [
        BilingualText(hi: '.accdb', en: '.accdb'),
        BilingualText(hi: '.xlsx', en: '.xlsx'),
        BilingualText(hi: '.pptx', en: '.pptx'),
        BilingualText(hi: '.docx', en: '.docx'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'MS Access 2007 और उसके बाद के संस्करण `.accdb` फ़ॉर्मैट का उपयोग करते हैं।',
        en: 'Modern Microsoft Access databases use the `.accdb` extension.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q15',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word में चयनित टेक्स्ट का Case (जैसे UPPER, lower, Capitalize Each Word) बदलने का शॉर्टकट है:',
        en: 'Which MS Word shortcut cycles selected text between UPPERCASE, lowercase, and Title Case?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + C', en: 'Ctrl + C'),
        BilingualText(hi: 'Shift + F3', en: 'Shift + F3'),
        BilingualText(hi: 'Alt + F3', en: 'Alt + F3'),
        BilingualText(hi: 'F7', en: 'F7'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`Shift + F3` चयनित शब्दों का केस तुरंत बदलता है।',
        en: '`Shift + F3` toggles letter casing directly inside MS Word.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q16',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Word की एक ही फ़ाइल में कुछ पेज Portrait और बीच का एक पेज Landscape रखने के लिए क्या जोड़ें?',
        en: 'To mix Portrait and Landscape pages inside one Word document, which break must be inserted?',
      ),
      options: [
        BilingualText(hi: 'Line Break', en: 'Line Break'),
        BilingualText(hi: 'Column Break', en: 'Column Break'),
        BilingualText(hi: 'Section Break (Next Page)', en: 'Section Break (Next Page)'),
        BilingualText(hi: 'Hyphenation', en: 'Hyphenation'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Section Break से अलग-अलग हिस्सों के ओरिएंटेशन, मार्जिन और हेडर स्वतंत्र रखे जा सकते हैं।',
        en: 'Section Breaks allow independent orientation, margins, and headers per section.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q17',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कर्सर के बाईं ओर के अक्षर को मिटाने के लिए कीबोर्ड की कौन-सी कुंजी दबाई जाती है?',
        en: 'Which key deletes the character immediately to the left of the text cursor?',
      ),
      options: [
        BilingualText(hi: 'Delete', en: 'Delete'),
        BilingualText(hi: 'Backspace', en: 'Backspace'),
        BilingualText(hi: 'Insert', en: 'Insert'),
        BilingualText(hi: 'Home', en: 'Home'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Backspace बाएँ और Delete दाएँ ओर का अक्षर हटाता है।',
        en: 'Backspace deletes left; Delete removes characters to the right.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q18',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MS Excel में किसी भी सेल में `Alt + =` दबाने पर कौन-सा फ़ॉर्मूला स्वतः जुड़ता है?',
        en: 'Which formula is inserted automatically in Excel when you press `Alt + =`?',
      ),
      options: [
        BilingualText(hi: 'AVERAGE()', en: 'AVERAGE()'),
        BilingualText(hi: 'AutoSum (SUM)', en: 'AutoSum (SUM)'),
        BilingualText(hi: 'COUNT()', en: 'COUNT()'),
        BilingualText(hi: 'MAX()', en: 'MAX()'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`Alt + =` निकटवर्ती संख्यात्मक रेंज पर `=SUM(...)` तुरंत डालता है।',
        en: '`Alt + =` triggers AutoSum over adjacent numeric cells.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q19',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी मेमोरी अस्थायी (Volatile) प्रकृति की होती है?',
        en: 'Which of the following memory types is volatile?',
      ),
      options: [
        BilingualText(hi: 'ROM', en: 'ROM'),
        BilingualText(hi: 'RAM', en: 'RAM'),
        BilingualText(hi: 'SSD', en: 'SSD'),
        BilingualText(hi: 'Hard Disk', en: 'Hard Disk'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'बिजली बंद होते ही RAM की सामग्री मिट जाती है, इसलिए यह Volatile है।',
        en: 'RAM clears completely when power is cut, making it volatile.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_q20',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'वाइवा परीक्षा के दौरान यदि किसी प्रश्न का सटीक उत्तर याद न हो, तो सबसे सही प्रतिक्रिया क्या होगी?',
        en: 'During a viva exam, what is the best response when you do not recall an exact answer?',
      ),
      options: [
        BilingualText(hi: 'गलत कहानी बनाकर बोल देना', en: 'Invent a guessed answer'),
        BilingualText(hi: 'परीक्षक से बहस करना', en: 'Argue with the examiner'),
        BilingualText(hi: 'विनम्रता से स्वीकार कर संबंधित अवधारणा बताना', en: 'Admit honestly and offer related knowledge'),
        BilingualText(hi: 'चुपचाप कमरे से बाहर चले जाना', en: 'Walk out silently'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'ईमानदारी और शांत व्यवहार परीक्षक पर सकारात्मक प्रभाव छोड़ते हैं।',
        en: 'Polite honesty preserves credibility and earns examiner respect.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_11_fb1',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '4 Bits के समूह को एक ______ कहा जाता है।',
        en: 'A group of 4 bits is known as a ______.',
      ),
      acceptedAnswers: ['nibble'],
      explanation: BilingualText(
        hi: '4 बिट = 1 निबल और 8 बिट = 1 बाइट।',
        en: '4 bits make 1 nibble; 8 bits make 1 byte.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb2',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'HTTPS प्रोटोकॉल डिफ़ॉल्ट रूप से पोर्ट ______ का उपयोग करता है।',
        en: 'HTTPS operates by default on TCP port ______.',
      ),
      acceptedAnswers: ['443'],
      explanation: BilingualText(
        hi: 'HTTP पोर्ट 80 और एन्क्रिप्टेड HTTPS पोर्ट 443 पर चलता है।',
        en: 'HTTP uses port 80; encrypted HTTPS uses port 443.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb3',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows CMD में एक डायरेक्टरी पीछे (Parent Folder) जाने का कमांड `cd ______` है।',
        en: 'In Windows CMD, the command to move up to the parent folder is `cd ______`.',
      ),
      acceptedAnswers: ['..'],
      explanation: BilingualText(
        hi: '`cd ..` वर्तमान फ़ोल्डर से एक स्तर ऊपर जाता है।',
        en: '`cd ..` navigates one directory level upward.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb4',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Excel में किसी गैर-खाली सेल की संख्या (टेक्स्ट सहित) गिनने हेतु ______ फ़ंक्शन प्रयुक्त होता है।',
        en: 'In Excel, the function that counts all non-empty cells including text is ______.',
      ),
      acceptedAnswers: ['counta', 'counta()'],
      explanation: BilingualText(
        hi: '`COUNT()` केवल संख्याएँ गिनता है, जबकि `COUNTA()` सभी भरे हुए सेल गिनता है।',
        en: '`COUNTA()` counts numeric as well as text-filled cells.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb5',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'जब दो या अधिक कॉलम मिलकर डेटाबेस रिकॉर्ड को अनूठा बनाते हैं, तो उसे ______ Key कहते हैं।',
        en: 'When two or more columns combine to uniquely identify a database row, it is called a ______ key.',
      ),
      acceptedAnswers: ['composite', 'composite primary'],
      explanation: BilingualText(
        hi: 'Composite Key दो या अधिक स्तंभों के संयोजन से विशिष्टता प्रदान करती है।',
        en: 'A Composite Key uses multiple fields together for row uniqueness.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb6',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Excel फ़ॉर्मूला बार में सेल संदर्भ को Absolute (`\$A\$1`) में बदलने हेतु ______ कुंजी दबाई जाती है।',
        en: 'Pressing ______ while editing a cell reference in Excel cycles it to Absolute (`\$A\$1`).',
      ),
      acceptedAnswers: ['f4'],
      explanation: BilingualText(
        hi: '`F4` Relative → Absolute → Mixed संदर्भों के बीच चक्र चलाता है।',
        en: '`F4` cycles through Relative, Absolute, and Mixed references.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb7',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word में वर्तमान पेज के नीचे जोड़ी गई टिप्पणी को ______ कहते हैं।',
        en: 'A citation note placed at the bottom of the current page in MS Word is called a ______.',
      ),
      acceptedAnswers: ['footnote'],
      explanation: BilingualText(
        hi: 'Footnote पेज के नीचे और Endnote दस्तावेज़/सेक्शन के अंत में दिखता है।',
        en: 'Footnotes appear at page bottom; Endnotes sit at document end.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb8',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Excel में आज की वर्तमान तारीख डालने का शॉर्टकट `Ctrl + ______` है।',
        en: 'The shortcut to insert today\'s static date inside an Excel cell is `Ctrl + ______`.',
      ),
      acceptedAnswers: [';', 'semicolon'],
      explanation: BilingualText(
        hi: '`Ctrl + ;` तारीख और `Ctrl + Shift + ;` वर्तमान समय डालता है।',
        en: '`Ctrl + ;` enters current date; `Ctrl + Shift + ;` enters current time.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb9',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CSV फ़ाइल का पूर्ण रूप Comma Separated ______ है।',
        en: 'CSV stands for Comma Separated ______.',
      ),
      acceptedAnswers: ['values'],
      explanation: BilingualText(
        hi: '`.csv` सादे टेक्स्ट में डेटा टेबल रखने का सरल सर्वमान्य प्रारूप है।',
        en: 'CSV stands for Comma Separated Values, storing plain tabular text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_fb10',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'MS Word में नया `Page Break` डालने की शॉर्टकट कुंजी ______ है।',
        en: 'The keyboard shortcut to insert a Page Break in MS Word is ______.',
      ),
      acceptedAnswers: ['ctrl+enter', 'ctrl + enter'],
      explanation: BilingualText(
        hi: '`Ctrl + Enter` कर्सर के बाद की सामग्री को सीधे अगले नए पृष्ठ पर ले जाता है।',
        en: '`Ctrl + Enter` immediately starts a new page at the cursor.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_11_tf1',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ही MS Access टेबल में दो अलग-अलग Primary Key बनाई जा सकती हैं।',
        en: 'A single MS Access table can hold two independent Primary Keys.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। प्रत्येक टेबल में केवल एक ही Primary Key हो सकती है (भले ही वह Composite हो)।',
        en: 'False. Only one Primary Key exists per table (though it may combine multiple columns).',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf2',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '`.csv` फ़ाइल के भीतर Excel के फ़ॉर्मैटिंग रंग और चार्ट स्थायी रूप से सेव रहते हैं।',
        en: 'Excel cell colors, fonts, and charts are preserved inside a saved `.csv` file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। `.csv` केवल सादा टेक्स्ट डेटा रखता है; फ़ॉर्मैटिंग व चार्ट हटा दिए जाते हैं।',
        en: 'False. `.csv` retains raw plain-text values only, dropping styles and charts.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf3',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'TCP प्रोटोकॉल विश्वसनीय और कनेक्शन-आधारित डेटा डिलीवरी प्रदान करता है।',
        en: 'TCP provides reliable, connection-oriented data delivery.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। TCP पैकेट के क्रम और त्रुटि-मुक्त पहुँच की गारंटी देता है।',
        en: 'True. TCP guarantees ordered, verified packet delivery.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf4',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Excel में `VLOOKUP` का चौथा तर्क `FALSE` सटीक मिलान (Exact Match) करवाता है।',
        en: 'Setting the fourth argument of Excel `VLOOKUP` to `FALSE` enforces an exact match.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। `FALSE` या `0` सटीक मिलान और `TRUE` या `1` लगभग मिलान देता है।',
        en: 'True. `FALSE` (or `0`) triggers exact matching.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf5',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ROM एक अस्थायी (Volatile) मेमोरी है जो कंप्यूटर बंद होते ही खाली हो जाती है।',
        en: 'ROM is volatile memory whose contents vanish when power is turned off.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। ROM स्थायी (Non-volatile) मेमोरी है; RAM अस्थायी होती है।',
        en: 'False. ROM is non-volatile firmware storage; RAM is volatile.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf6',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word का `Drop Cap` विकल्प पैराग्राफ़ के पहले अक्षर को बड़ा व सजावटी बनाता है।',
        en: 'Drop Cap in MS Word enlarges the opening character of a paragraph for decorative emphasis.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। पत्रिकाओं और किताबों में अध्याय की शुरुआत में Drop Cap प्रयोग होता है।',
        en: 'True. Drop Cap drops a large capital letter across multiple lines.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf7',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'वाइवा में अपना पिछला उत्तर देते समय ऐसे कठिन शब्द बोलना अच्छा है जिन्हें आप समझा न सकें।',
        en: 'Dropping impressive buzzwords you cannot explain is a smart viva strategy.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। परीक्षक अक्सर उसी शब्द पर अगला प्रश्न पूछ लेते हैं।',
        en: 'False. Examiners routinely probe terms you mention—stick to what you know well.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf8',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Referential Integrity नियम डेटाबेस में अनाथ (Orphan) रिकॉर्ड बनने से रोकता है।',
        en: 'Referential Integrity prevents orphan child records from existing without a valid parent key.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। यह टेबलों के बीच डेटाबेस संबंधों को सुसंगत रखता है।',
        en: 'True. It keeps parent-child foreign key references consistent.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf9',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ईमेल में `invoice.pdf.exe` नाम की अटैचमेंट फ़ाइल एक सुरक्षित सामान्य PDF होती है।',
        en: 'An email attachment named `invoice.pdf.exe` is a normal safe PDF document.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। वास्तविक एक्सटेंशन अंतिम `.exe` है—यह एक खतरनाक प्रोग्राम/मैलवेयर हो सकता है।',
        en: 'False. The real extension is `.exe`, a common malware trick.',
      ),
    ),
    ExamQuestion(
      id: 'dca_11_tf10',
      courseId: 'dca',
      chapterId: 'dca_11',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word में `Save As` पहले से सहेजी गई फ़ाइल को नए नाम या फ़ॉर्मैट (जैसे PDF) में सहेजता है।',
        en: 'In MS Word, `Save As` saves a copy under a new filename, location, or format such as PDF.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। `Save As` (`F12`) मूल फ़ाइल को सुरक्षित रखकर नई प्रति बनाता है।',
        en: 'True. `Save As` preserves the original while creating a separate copy.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'Binary, Octal, Decimal और Hexadecimal नंबर सिस्टम के आधार लिखिए।',
        en: 'Write the bases of Binary, Octal, Decimal, and Hexadecimal number systems.',
      ),
      answer: BilingualText(
        hi: 'Binary = 2 (`0–1`), Octal = 8 (`0–7`), Decimal = 10 (`0–9`), Hexadecimal = 16 (`0–9, A–F`)।',
        en: 'Binary = 2 (`0–1`), Octal = 8 (`0–7`), Decimal = 10 (`0–9`), Hexadecimal = 16 (`0–9, A–F`).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'SMTP, POP3 और IMAP में मुख्य अंतर लिखिए।',
        en: 'Differentiate briefly among SMTP, POP3, and IMAP.',
      ),
      answer: BilingualText(
        hi: 'SMTP (पोर्ट 25/587) ईमेल भेजने के लिए, POP3 (110) ईमेल लोकल कंप्यूटर पर डाउनलोड करने के लिए और IMAP (143/993) सभी डिवाइस पर सर्वर से ईमेल सिंक करने के लिए होता है।',
        en: 'SMTP sends outgoing mail, POP3 downloads mail locally, and IMAP syncs folders across multiple devices.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Excel की `#DIV/0!` और `#N/A` त्रुटियाँ कब आती हैं?',
        en: 'When do `#DIV/0!` and `#N/A` errors occur in Excel?',
      ),
      answer: BilingualText(
        hi: '`#DIV/0!` तब आता है जब किसी संख्या को शून्य या खाली सेल से भाग दें। `#N/A` तब दिखता है जब `VLOOKUP`/`XLOOKUP` को खोजा गया मान न मिले।',
        en: '`#DIV/0!` occurs on division by zero/blank; `#N/A` occurs when a lookup function fails to find its target.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Excel में `COUNT()` और `COUNTA()` का अंतर लिखिए।',
        en: 'State the difference between `COUNT()` and `COUNTA()` in Excel.',
      ),
      answer: BilingualText(
        hi: '`COUNT()` केवल संख्यात्मक सेल गिनता है, जबकि `COUNTA()` सभी गैर-खाली सेल (टेक्स्ट + संख्या) गिनता है।',
        en: '`COUNT()` counts numeric cells only, whereas `COUNTA()` counts all non-empty cells including text.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Access के चार मुख्य ऑब्जेक्ट कौन-से हैं?',
        en: 'Name the four core objects of MS Access.',
      ),
      answer: BilingualText(
        hi: 'Tables (डेटा स्टोर करने हेतु), Queries (प्रश्न व फ़िल्टर हेतु), Forms (आसान डेटा एंट्री हेतु) और Reports (प्रिंट-योग्य सारांश हेतु)।',
        en: 'Tables (storage), Queries (search/filtering), Forms (data entry UI), and Reports (formatted summaries).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Primary Key और Foreign Key में अंतर स्पष्ट कीजिए।',
        en: 'Differentiate between Primary Key and Foreign Key.',
      ),
      answer: BilingualText(
        hi: 'Primary Key उसी टेबल में प्रत्येक पंक्ति की अनूठी पहचान करती है और NULL नहीं हो सकती। Foreign Key दूसरी टेबल की Primary Key से जुड़कर संबंध बनाती है।',
        en: 'Primary Key uniquely identifies each row (not NULL); Foreign Key references another table\'s Primary Key to link data.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'RAM और ROM में दो मुख्य अंतर लिखिए।',
        en: 'List two key differences between RAM and ROM.',
      ),
      answer: BilingualText(
        hi: '(1) RAM अस्थायी (Volatile) है; ROM स्थायी (Non-volatile) है। (2) RAM वर्तमान चालू प्रोग्राम रखती है; ROM कंप्यूटर शुरू करने के BIOS/फर्मवेयर निर्देश रखती है।',
        en: '(1) RAM is volatile; ROM is non-volatile. (2) RAM holds active programs; ROM stores startup firmware/BIOS.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MS Word में Footnote और Endnote में क्या अंतर है?',
        en: 'What is the difference between a Footnote and an Endnote in MS Word?',
      ),
      answer: BilingualText(
        hi: 'Footnote उसी पृष्ठ के सबसे निचले हिस्से में दिखाई देता है, जबकि Endnote पूरे दस्तावेज़ या सेक्शन के अंत में एकत्र दिखता है।',
        en: 'Footnotes appear at the bottom of the current page; Endnotes collect at the end of the document or section.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'CMD में `systeminfo` और `sfc /scannow` कमांड क्या करते हैं?',
        en: 'What do the `systeminfo` and `sfc /scannow` commands do in Windows CMD?',
      ),
      answer: BilingualText(
        hi: '`systeminfo` कंप्यूटर के OS संस्करण, RAM और हार्डवेयर का विवरण देता है। `sfc /scannow` क्षतिग्रस्त Windows सिस्टम फ़ाइलों को खोजकर ठीक करता है।',
        en: '`systeminfo` displays OS build, RAM, and hardware specs; `sfc /scannow` scans and repairs corrupted system files.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'वाइवा परीक्षा में अच्छे अंक पाने के कोई दो व्यवहार नियम लिखिए।',
        en: 'Write two behavioral tips for scoring well in a viva examination.',
      ),
      answer: BilingualText(
        hi: '(1) प्रश्न पूरा ध्यान से सुनें और स्पष्ट परिभाषा + 1 उदाहरण देकर संक्षिप्त उत्तर दें। (2) उत्तर न आने पर अनुमान लगाने के बजाय विनम्रता से सच स्वीकार करें।',
        en: '(1) Listen completely and respond with a crisp definition plus one example. (2) Admit honestly if unsure rather than guessing.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'MS Excel के 6 प्रमुख त्रुटि कोड (`#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!`, `###`) का कारण और समाधान सहित वर्णन कीजिए।',
        en: 'Explain the causes and fixes of six common Excel errors: `#DIV/0!`, `#N/A`, `#NAME?`, `#VALUE!`, `#REF!`, and `###`.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. `#DIV/0!`: शून्य या खाली सेल से भाग। उपाय: भाजक जाँचें और `IFERROR(a/b, 0)` लगाएँ।\n2. `#N/A`: `VLOOKUP`/`XLOOKUP` को खोजा गया मान नहीं मिला। उपाय: वर्तनी, अतिरिक्त स्पेस (`TRIM`) और लुकअप रेंज सत्यापित करें।\n3. `#NAME?`: फ़ंक्शन नाम गलत लिखा या टेक्स्ट को कोट्स `""` में नहीं रखा। उपाय: सही स्पेलिंग (जैसे `SUM`) सुधारें।\n4. `#VALUE!`: गलत डेटा प्रकार (जैसे संख्या को टेक्स्ट से गुणा करना)। उपाय: सभी इनपुट सेल का संख्या फ़ॉर्मैट जाँचें।\n5. `#REF!`: फ़ॉर्मूला जिस सेल/कॉलम का उपयोग कर रहा था उसे हटा दिया गया। उपाय: `Ctrl + Z` या नया वैध सेल संदर्भ दें।\n6. `###`: कॉलम की चौड़ाई संख्या या तारीख दिखाने हेतु कम है। उपाय: कॉलम हेडर की दाईं सीमा पर डबल-क्लिक करके AutoFit करें।',
        en: '1. `#DIV/0!`: dividing by zero/blank. Fix: check denominators and wrap with `IFERROR()`.\n2. `#N/A`: lookup failed to match. Fix: inspect spelling, `TRIM()` spaces, and table bounds.\n3. `#NAME?`: misspelled function name or unquoted text. Fix: correct syntax.\n4. `#VALUE!`: mismatched data types (text in arithmetic). Fix: verify numeric cells.\n5. `#REF!`: referenced cells/columns were deleted. Fix: Undo or point to valid cells.\n6. `###`: narrow column hiding formatted numbers. Fix: double-click column border to AutoFit.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'उच्च-आवृत्ति नेटवर्किंग प्रोटोकॉल (FTP, SFTP, SMTP, POP3, IMAP, DNS, HTTP, HTTPS) को पोर्ट नंबर व उपयोग सहित समझाइए।',
        en: 'Review high-frequency networking protocols (FTP, SFTP, SMTP, POP3, IMAP, DNS, HTTP, HTTPS) with default ports and roles.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. FTP (21) व SFTP/SSH (22): रिमोट सर्वर पर फ़ाइल अपलोड/डाउनलोड; SFTP एन्क्रिप्टेड है।\n2. SMTP (25/587): क्लाइंट से मेल सर्वर तक ईमेल भेजना (Outgoing)।\n3. POP3 (110): सर्वर से ईमेल लोकल कंप्यूटर पर डाउनलोड करना।\n4. IMAP (143/993): फोन, टैबलेट और PC पर ईमेल फ़ोल्डर एक समान सिंक रखना।\n5. DNS (53): मानव-पठनीय डोमेन नाम को संख्यात्मक IP एड्रेस में बदलना।\n6. HTTP (80) व HTTPS (443): सामान्य वेब पेज बनाम SSL/TLS सुरक्षित एन्क्रिप्टेड वेब ब्राउज़िंग।',
        en: '1. FTP (21) & SFTP/SSH (22): remote file transfer; SFTP encrypts credentials and files.\n2. SMTP (25/587): sends outgoing email messages.\n3. POP3 (110): downloads messages locally from the mail server.\n4. IMAP (143/993): keeps mail states synchronized across multiple devices.\n5. DNS (53): resolves readable domain names to numeric IP addresses.\n6. HTTP (80) & HTTPS (443): standard vs TLS-encrypted web communication.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'MS Access डेटाबेस की प्रमुख कुंजियों (Primary, Foreign, Candidate, Alternate, Composite Key) का उदाहरण सहित वर्णन कीजिए।',
        en: 'Explain the major relational database keys (Primary, Foreign, Candidate, Alternate, Composite) with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Primary Key: रिकॉर्ड की अनूठी पहचान (जैसे `StudentID`), कभी NULL या डुप्लिकेट नहीं हो सकती।\n2. Foreign Key: दूसरी टेबल की Primary Key से जुड़कर संबंध बनाती है (जैसे `FeePayments` टेबल में `StudentID`)।\n3. Candidate Key: वे सभी कॉलम जिनमें अनूठी पहचान देने की क्षमता है (जैसे `RollNo`, `AadhaarNo`, `Email`)।\n4. Alternate Key: Candidate Keys में से जो Primary Key नहीं चुनी गईं।\n5. Composite Key: जब एक अकेला कॉलम अनूठा न हो तो दो या अधिक कॉलम मिलाकर बनी Key (जैसे `StudentID + SubjectCode`)।\n6. महत्व: Referential Integrity से डेटाबेस त्रुटि-मुक्त रहता है।',
        en: '1. Primary Key: unique non-NULL identifier per row (e.g., `StudentID`).\n2. Foreign Key: links child rows back to parent Primary Keys (e.g., `StudentID` in `FeePayments`).\n3. Candidate Key: any attribute capable of uniquely identifying rows (e.g., `RollNo`, `Email`).\n4. Alternate Key: candidate keys not selected as the Primary Key.\n5. Composite Key: combination of two or more columns ensuring uniqueness (e.g., `StudentID + SubjectCode`).\n6. Benefit: enforces Referential Integrity across normalized tables.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Windows Command Prompt (CMD) के 8 सर्वाधिक महत्वपूर्ण कमांड और उनके व्यावहारिक उपयोग लिखिए।',
        en: 'List and explain 8 essential Windows Command Prompt (CMD) commands and their practical uses.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. `dir` (`/p`, `/w`): वर्तमान फ़ोल्डर की फ़ाइलों व सबफ़ोल्डरों की सूची दिखाना।\n2. `cd` (`cd ..`): वर्तमान डायरेक्टरी बदलना या एक स्तर ऊपर जाना।\n3. `mkdir` / `md`: नया फ़ोल्डर बनाना।\n4. `cls`: CMD स्क्रीन साफ़ करना।\n5. `ipconfig /all` (व `/flushdns`): IPv4, MAC, गेटवे देखना व पुराना DNS कैश साफ़ करना।\n6. `ping`: वेबसाइट या अन्य कंप्यूटर की उपलब्धता व लेटेंसी जाँचना।\n7. `systeminfo`: OS बिल्ड, RAM, होस्टनेम और सिस्टम विवरण देखना।\n8. `sfc /scannow`: क्षतिग्रस्त Windows सिस्टम फ़ाइलों को खोजकर स्वतः सुधारना।',
        en: '1. `dir`: list directory contents (`/p` pauses per screen).\n2. `cd`: change directory (`cd ..` moves upward).\n3. `mkdir` / `md`: create new folders.\n4. `cls`: clear screen output.\n5. `ipconfig /all` & `/flushdns`: inspect IP/MAC/DNS and clear stale cache.\n6. `ping`: test network reachability and packet loss.\n7. `systeminfo`: review OS version, RAM, and BIOS metadata.\n8. `sfc /scannow`: repair damaged Windows OS files.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'DCA वाइवा (मौखिक परीक्षा) में उत्कृष्ट प्रदर्शन के लिए संपूर्ण तैयारी योजना, शिष्टाचार और कठिन प्रश्नों को संभालने की रणनीति लिखिए।',
        en: 'Outline a complete preparation plan, etiquette checklist, and strategy for handling difficult questions during a DCA viva exam.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. पूर्व तैयारी: अपनी हस्ताक्षरित प्रैक्टिकल फ़ाइल, USB बैकअप और उच्च-आवृत्ति नोट्स (पोर्ट, Excel त्रुटियाँ, DBMS कुंजियाँ, शॉर्टकट) दोहराएँ।\n2. पोशाक व प्रवेश: औपचारिक व साफ़-सुथरी पोशाक, प्रवेश से पहले अनुमति, विनम्र अभिवादन और सीधा आत्मविश्वासपूर्ण आसन।\n3. उत्तर शैली (3-चरण विधि): प्रश्न पूरा सुनें → संक्षिप्त परिभाषा दें → 1 छोटा व्यावहारिक उदाहरण जोड़ें और रुकें।\n4. सावधानियाँ: अनावश्यक कठिन शब्द न बोलें जिन्हें आप समझा न सकें; बहस न करें।\n5. कठिन प्रश्न प्रबंधन: गलत अनुमान लगाने के बजाय ईमानदारी से कहें कि सटीक शब्द याद नहीं है और संबंधित रिबन/अवधारणा बताने की अनुमति माँगें। अंत में धन्यवाद कहकर बाहर जाएँ।',
        en: '1. Preparation: review signed practical files, USB backups, ports, Excel errors, DBMS keys, and core shortcuts.\n2. Arrival & Posture: dress neatly, ask permission to enter, greet politely, and sit upright with eye contact.\n3. Response Structure: listen fully → direct definition → one concrete example → pause cleanly.\n4. Pitfalls to Avoid: never interrupt, argue, or drop buzzwords you cannot explain.\n5. Tough Questions: decline guessing; honestly admit uncertainty and offer the related menu path or concept. Thank the examiner when departing.',
      ),
      marks: 5,
    ),
  ],
);
