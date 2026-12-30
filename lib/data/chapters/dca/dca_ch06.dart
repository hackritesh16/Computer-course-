import '../../../models/course_models.dart';

const Chapter dcaCh06 = Chapter(
  id: 'dca_6',
  courseId: 'dca',
  number: 6,
  title: BilingualText(
    hi: 'डेटाबेस बेसिक्स (MS Access)',
    en: 'Database Basics (MS Access)',
  ),
  summary: BilingualText(
    hi: 'RDBMS अवधारणा, MS Access ऑब्जेक्ट्स, Tables/Fields/Records, Data Types, Primary व Foreign Key, Relationships, Queries, Forms और Reports का पूर्ण अभ्यास।',
    en: 'Comprehensive study of RDBMS concepts, MS Access objects, Tables/Fields/Records, Data Types, Primary & Foreign Keys, Relationships, Queries, Forms, and Reports.',
  ),
  introduction: BilingualText(
    hi: 'जैसे-जैसे किसी संस्था के छात्रों, ग्राहकों, उत्पादों या खातों की संख्या हजारों तक पहुँचती है, साधारण स्प्रेडशीट में डेटा दोहराव (Redundancy) और त्रुटियाँ बढ़ने लगती हैं। रिलेशनल डेटाबेस मैनेजमेंट सिस्टम (RDBMS) इस समस्या को अलग-अलग संबंधित तालिकाओं (Tables), सख्त डेटा प्रकारों और कुंजियों (Keys) के माध्यम से हल करता है। इस अध्याय में आप MS Access के चारों मुख्य ऑब्जेक्ट्स—Tables, Queries, Forms और Reports—तथा डेटाबेस रिलेशनशिप डिज़ाइन करने की व्यावहारिक प्रक्रिया सीखेंगे।',
    en: 'As an organization grows to thousands of students, customers, products, or transactions, flat spreadsheets suffer from redundancy, update anomalies, and accidental errors. A Relational Database Management System (RDBMS) solves this using linked tables, strict data types, and relational keys. In this chapter, you will master MS Access\'s four core objects—Tables, Queries, Forms, and Reports—along with keys, relationships, and basic query design.',
    simpleHi: 'जब डेटा छोटा हो तो Excel शानदार है—लेकिन सोचिए किसी कॉलेज में 5,000 छात्र हों और हर बार फीस भरने पर आप उनका नाम, पता और फोन नंबर दोबारा टाइप करें! बस यहीं गलतियाँ और दोहराव शुरू हो जाते हैं। इसका पक्का हल है Relational Database (RDBMS), जैसे MS Access—जहाँ जानकारी को साफ-सुथरी जुड़ी हुई Tables में एक ही बार सुरक्षित रखा जाता है। इस चैप्टर में हम Tables, Primary/Foreign Keys, Relationships, Normalization, Queries, आसान डेटा एंट्री Forms और प्रिंट-रेडी Reports बनाना आसानी से सीखेंगे।',
    simpleEn: 'Spreadsheets feel great until a college hits 5,000 students and you are retyping the same names, addresses, and phone numbers on every fee sheet—inviting typos and duplicate chaos! A Relational Database (RDBMS) like MS Access fixes that by splitting data into clean, connected Tables so every fact is stored once and linked everywhere. In this chapter, you will learn Tables, Primary and Foreign Keys, Relationships, Normalization, Queries, friendly Entry Forms, and print-ready Reports.',
  ),
  durationMinutes: 105,
  notes: [
    NoteSection(
      id: 'dca_6_n1',
      tag: BilingualText(hi: 'डेटाबेस परिचय', en: 'DBMS Basics'),
      heading: BilingualText(
        hi: '1. डेटा, सूचना, DBMS और RDBMS का परिचय',
        en: '1. Data, Information, DBMS & RDBMS Concepts',
      ),
      content: BilingualText(
        hi: 'असंसाधित कच्चे तथ्य (जैसे "85", "Ravi") Data कहलाते हैं; प्रोसेस होकर अर्थपूर्ण रूप लेने पर यही Information बन जाते हैं। DBMS (Database Management System) वह सॉफ्टवेयर है जो बड़े डेटा को व्यवस्थित रूप में संग्रहीत, संशोधित व खोजने देता है। RDBMS (जैसे MS Access, MySQL, Oracle) डेटा को आपस में जुड़ी हुई 2D तालिकाओं (Tables) में रखता है।',
        en: 'Raw, unprocessed facts (like "85" or "Ravi") are Data; once organized and interpreted, they become Information. A DBMS manages structured storage, retrieval, and updates efficiently. An RDBMS (such as MS Access, MySQL, or Oracle) stores data across related two-dimensional Tables.',
        simpleHi: 'कच्चे शब्द या नंबर (जैसे सिर्फ "85" या "Ravi") अकेले हों तो वह Data है; जब उन्हें जोड़कर मतलब निकाला जाए ("Ravi को गणित में 85 मिले"), तब वह Information बन जाता है। DBMS वह स्मार्ट सॉफ्टवेयर है जो लाखों रिकॉर्ड सुरक्षित रखकर तुरंत ढूँढकर देता है। और जब यही सॉफ्टवेयर डेटा को अलग-अलग लेकिन आपस में जुड़ी हुई Tables में सहेजता है, तब उसे RDBMS कहते हैं (जैसे MS Access, MySQL या Oracle)।',
        simpleEn: 'By itself, "85" or "Ravi" is just raw Data with no context. Organize it into "Ravi scored 85 in Math," and it becomes useful Information. A DBMS is the software vault that stores, updates, and searches massive collections of data safely. Add the ability to link multiple two-dimensional Tables together, and you get an RDBMS—like MS Access, MySQL, or Oracle.',
      ),
      advantages: [
        BilingualText(hi: 'डेटा दोहराव (Redundancy) और असंगति (Inconsistency) में भारी कमी।', en: 'Drastically reduces data redundancy and inconsistency.'),
        BilingualText(hi: 'तेज़ खोज, सुरक्षा नियंत्रण और मल्टी-यूज़र साझाकरण।', en: 'Enables fast querying, strict validation, security, and sharing.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n2',
      tag: BilingualText(hi: 'Access ऑब्जेक्ट्स', en: '4 Core Objects'),
      heading: BilingualText(
        hi: '2. MS Access (`.accdb`) के चार मुख्य ऑब्जेक्ट्स',
        en: '2. The Four Core Objects of MS Access (`.accdb`)',
      ),
      content: BilingualText(
        hi: 'MS Access एक ही डेटाबेस फाइल (`.accdb`) के भीतर चारों प्रमुख घटक एक साथ सहेजता है। प्रत्येक ऑब्जेक्ट की स्पष्ट भूमिका होती है जो डेटा संग्रह से लेकर प्रिंटेड रिपोर्ट तक संपूर्ण चक्र पूरा करती है।',
        en: 'MS Access bundles all database components inside a single `.accdb` file. Its four core objects cover the complete lifecycle from raw storage to formatted printed output.',
        simpleHi: 'MS Access की सबसे बढ़िया बात ये है कि आपकी पूरी `.accdb` फाइल के अंदर चार पक्के दोस्त एक साथ रहते हैं! Table डेटा की असली अलमारी है जहाँ सारा रिकॉर्ड जमा रहता है। Query डेटा से सवाल पूछकर काम की जानकारी छानती है। Form डेटा आसानी से भरने का सुंदर दरवाज़ा है। और Report प्रिंट करने योग्य शानदार बिल या मार्कशीट तैयार करती है!',
        simpleEn: 'One nice thing about MS Access is that everything lives neatly inside a single `.accdb` file, run by four specialized teammates: Tables store the actual raw data, Queries ask questions to filter what you need, Forms give users a friendly screen for typing new records, and Reports turn results into polished printable bills, receipts, or marksheets.',
      ),
      keyPoints: [
        BilingualText(hi: 'Tables: वास्तविक डेटा को पंक्तियों (Records) व कॉलम (Fields) में संग्रहीत करती हैं।', en: 'Tables: store raw data in rows (records) and columns (fields).'),
        BilingualText(hi: 'Queries: शर्त लगाकर डेटा छानती, जोड़ती, गणना व अपडेट करती हैं।', en: 'Queries: filter, join, sort, calculate, and modify selected data.'),
        BilingualText(hi: 'Forms: डेटा प्रविष्टि (Data Entry) के लिए सरल, उपयोगकर्ता-अनुकूल स्क्रीन।', en: 'Forms: user-friendly graphical interfaces for safe data entry and editing.'),
        BilingualText(hi: 'Reports: सारांश, समूह व कुल योग सहित प्रिंट करने योग्य पेशेवर रिपोर्ट।', en: 'Reports: formatted, printable summaries featuring grouping and totals.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n3',
      tag: BilingualText(hi: 'टेबल संरचना', en: 'Fields & Records'),
      heading: BilingualText(
        hi: '3. Table, Field, Record और Primary View मोड',
        en: '3. Tables, Fields, Records & Datasheet vs Design View',
      ),
      content: BilingualText(
        hi: 'रिलेशनल टेबल में प्रत्येक कॉलम को Field (Attribute) कहते हैं जैसे `Student_ID`, `Name`, `Phone`। प्रत्येक पंक्ति को Record (Tuple) कहते हैं जो एक संपूर्ण व्यक्ति या वस्तु का विवरण रखती है। MS Access में टेबल के दो मुख्य व्यू होते हैं: Datasheet View (डेटा भरने/देखने हेतु) और Design View (फ़ील्ड नाम, डेटा टाइप व नियम सेट करने हेतु)।',
        en: 'In a database table, each column is a Field (attribute) representing one property (e.g., `Student_ID`, `Name`), and each row is a Record (tuple) representing one entity. Datasheet View displays and edits rows directly, while Design View defines field names, data types, keys, and validation properties.',
        simpleHi: 'टेबल को बिल्कुल रजिस्टर जैसा देखिए: हर खड़ी लाइन (Column) एक Field है (जैसे Name, Phone), और हर आड़ी लाइन (Row) एक Record है (जैसे एक पूरे छात्र की जानकारी)। Access में टेबल को दो चश्मों से देखा जाता है—Design View वह जगह है जहाँ आप टेबल की नींव (फ़ील्ड नाम, डेटा टाइप, नियम) तय करते हैं, और Datasheet View वह जगह है जहाँ आप असली डेटा भरते और देखते हैं।',
        simpleEn: 'Picture a table like a class register. Every vertical column is a Field (one detail such as Name or Phone), and every horizontal row is a Record (one complete student). Access gives you two views of that table: Design View is the architect\'s desk where you choose field names, data types, and rules, while Datasheet View is where you actually type and browse records.',
      ),
    ),
    NoteSection(
      id: 'dca_6_n4',
      tag: BilingualText(hi: 'Data Types', en: 'Data Types'),
      heading: BilingualText(
        hi: '4. MS Access के प्रमुख डेटा प्रकार (Data Types)',
        en: '4. Essential Data Types in MS Access',
      ),
      content: BilingualText(
        hi: 'सही डेटा टाइप चुनने से मेमोरी बचती है, खोज तेज़ होती है और गलत मान प्रवेश नहीं होते। फोन नंबर या पिन कोड जैसे अंक जिन पर जोड़/गुणा नहीं होना है, उन्हें हमेशा Short Text में रखना सर्वोत्तम अभ्यास है।',
        en: 'Choosing the right Data Type conserves storage, speeds queries, and blocks invalid entries. Numeric-looking codes that are never added or multiplied—such as phone numbers, PIN/ZIP codes, or leading-zero IDs—belong in Short Text.',
        simpleHi: 'हर फ़ील्ड के लिए सही Data Type चुनना समझदारी है—इससे जगह भी बचती है और कोई उम्र में नाम नहीं लिख पाता! एक बड़ा मज़ेदार नियम जो परीक्षा में भी अक्सर पूछा जाता है: Phone Number और PIN Code दिखते तो नंबर जैसे हैं, पर हम उन्हें कभी जोड़ते-घटाते नहीं—ऊपर से Number टाइप रखने पर आगे वाला `0` भी गायब हो जाता है! इसलिए इन्हें हमेशा Short Text में ही रखना चाहिए।',
        simpleEn: 'Picking the right Data Type keeps your database lean, fast, and clean. Here is a classic real-world rule students love: even though phone numbers and PIN/ZIP codes are made of digits, you never add or multiply them—and storing them as Number can strip important leading zeros! Always save those as Short Text.',
      ),
      keyPoints: [
        BilingualText(hi: 'Short Text: अधिकतम 255 अक्षर (नाम, शहर, फोन, ईमेल)।', en: 'Short Text: up to 255 characters (names, cities, phone numbers).'),
        BilingualText(hi: 'Long Text: बड़े विवरण या नोट्स (~65,535+ अक्षर)।', en: 'Long Text: lengthy descriptions, addresses, or notes.'),
        BilingualText(hi: 'Number / Currency: गणना योग्य अंक तथा ₹ मुद्रा मान।', en: 'Number / Currency: numeric measurements and fixed-decimal financial values.'),
        BilingualText(hi: 'Date/Time: दिनांक व समय मान।', en: 'Date/Time: validated dates and timestamps.'),
        BilingualText(hi: 'AutoNumber: प्रत्येक नए रिकॉर्ड पर स्वतः बढ़ने वाली अद्वितीय संख्या (ID हेतु सर्वोत्तम)।', en: 'AutoNumber: automatically increments a unique ID for each new record.'),
        BilingualText(hi: 'Yes/No, Attachment, Hyperlink, Calculated: बूलियन चेकबॉक्स, फाइल, लिंक व सूत्र।', en: 'Yes/No, Attachment, Hyperlink, Calculated: booleans, files, URLs, and computed fields.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n5',
      tag: BilingualText(hi: 'फील्ड गुण', en: 'Field Properties'),
      heading: BilingualText(
        hi: '5. Field Properties: Validation, Input Mask व Default Value',
        en: '5. Field Properties: Field Size, Input Mask & Validation Rule',
      ),
      content: BilingualText(
        hi: 'Design View के निचले हिस्से में Field Properties डेटा गुणवत्ता की रक्षा करती हैं। Required=Yes किसी अनिवार्य फ़ील्ड को खाली छोड़ने से रोकता है, Default Value नया मान स्वतः भरता है (जैसे "India"), और Validation Rule नियम लागू करता है (जैसे `>=0 And <=100`)।',
        en: 'Field Properties at the bottom of Design View enforce data integrity directly inside the table. `Required = Yes` prevents blanks, `Default Value` pre-fills common entries (e.g., "India"), `Input Mask` formats phone/PIN patterns, and `Validation Rule` rejects invalid values (e.g., `>=0 And <=100`).',
        simpleHi: 'Design View में नीचे मिलने वाली Field Properties आपके डेटा की पक्की सुरक्षा करती हैं! `Required = Yes` मतलब यह बॉक्स खाली छोड़कर आगे नहीं बढ़ सकते। `Default Value` से बार-बार आने वाली चीज़ (जैसे शहर `"Jaipur"` या देश `"India"`) अपने आप भरी मिलती है। `Input Mask` फोन नंबर को सही पैटर्न में डलवाता है, और `Validation Rule` (`>=0 And <=100`) गलत अंक घुसते ही रोक देता है।',
        simpleEn: 'Field Properties at the bottom of Design View work like built-in guardrails for data quality. `Required = Yes` refuses to leave essential blanks. `Default Value` auto-fills frequent answers like `"India"` to save typing. `Input Mask` shapes phone numbers or PINs neatly, and `Validation Rule` (like `>=0 And <=100`) blocks impossible values right at the door.',
      ),
      example: BilingualText(
        hi: 'Validation Rule: `>=18` और Validation Text: `"उम्र कम से कम 18 वर्ष होनी चाहिए"`।',
        en: 'Validation Rule: `>=18` paired with Validation Text: `"Age must be 18 or above"`.',
      ),
    ),
    NoteSection(
      id: 'dca_6_n6',
      tag: BilingualText(hi: 'कुंजियाँ (Keys)', en: 'Keys'),
      heading: BilingualText(
        hi: '6. Primary Key, Foreign Key और Composite Key',
        en: '6. Primary Key, Foreign Key & Composite Key',
      ),
      content: BilingualText(
        hi: 'Primary Key वह फ़ील्ड (या फ़ील्ड समूह) है जो टेबल के हर रिकॉर्ड को विशिष्ट रूप से (Uniquely) पहचानता है। इसमें कभी भी दोहराव (Duplicate) या खाली (NULL) मान नहीं हो सकता। Foreign Key दूसरी टेबल में मौजूद वह फ़ील्ड है जो पहली टेबल की Primary Key को संदर्भित कर दोनों तालिकाओं को जोड़ती है।',
        en: 'A Primary Key uniquely identifies every record in a table—it can NEVER contain duplicate values or NULL (blank) entries. A Foreign Key is a column in a child table that points to the Primary Key of a parent table to link related records together.',
        simpleHi: 'कक्षा में एक ही नाम के दो "राहुल" हो सकते हैं, इसलिए नाम से पहचान करना खतरनाक है—लेकिन Roll Number हर छात्र का अलग होता है! यही Primary Key है: न कभी दो बार आ सकती है (No Duplicate), न कभी खाली रह सकती है (No NULL)। अब मान लीजिए Fees वाली दूसरी टेबल को Students टेबल से जोड़ना है—तो हम `Roll_No` को Fees टेबल में भी रखते हैं; वहाँ यही कॉलम Foreign Key कहलाता है जो दोनों तालिकाओं के बीच पुल का काम करता है!',
        simpleEn: 'Two students in a class can easily share the name "Rahul"—that is why databases rely on a unique Primary Key like `Student_ID` or Roll Number. It can NEVER repeat and can NEVER be blank (NULL). Now, when a second table (say, `Fees`) wants to point back to a specific student, it keeps a matching `Student_ID` column—inside the `Fees` table, that linking column is called a Foreign Key. Think of Primary Key as a person\'s Aadhaar number and Foreign Key as referencing that ID on a form!',
      ),
      keyPoints: [
        BilingualText(hi: 'Composite Key: जब दो या अधिक फ़ील्ड मिलकर (जैसे Student_ID + Course_ID) विशिष्ट पहचान बनाएँ।', en: 'Composite Key: a Primary Key formed by combining two or more fields together.'),
        BilingualText(hi: 'Foreign Key में डुप्लीकेट मान आ सकते हैं (जैसे एक कोर्स में अनेक छात्र)।', en: 'Unlike Primary Keys, Foreign Keys may contain repeated values (e.g., many students per course).'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n7',
      tag: BilingualText(hi: 'रिलेशनशिप', en: 'Relationships'),
      heading: BilingualText(
        hi: '7. Relationships के प्रकार और Referential Integrity',
        en: '7. Table Relationships & Referential Integrity',
      ),
      content: BilingualText(
        hi: 'Database Tools -> Relationships द्वारा तालिकाओं को जोड़ा जाता है। तीन प्रकार की रिलेशनशिप होती हैं: One-to-One (1:1), One-to-Many (1:M — सर्वाधिक प्रचलित, जैसे 1 Course -> अनेक Students), और Many-to-Many (M:N — Junction Table से हल)।',
        en: 'Link tables under Database Tools -> Relationships. Relational design defines three relationship types: One-to-One (1:1), One-to-Many (1:M — the most common, e.g., one Department to many Employees), and Many-to-Many (M:N — resolved using a junction table).',
        simpleHi: 'अलग-अलग टेबल बनाने का असली फायदा तब मिलता है जब आप उन्हें `Relationships` से जोड़ देते हैं। असली ज़िंदगी में ये तीन रिश्ते होते हैं: 1:1 (जैसे एक व्यक्ति का एक ही पासपोर्ट), 1:M (सबसे आम—जैसे एक कोर्स में कई छात्र पढ़ते हैं), और M:N (जैसे कई छात्र कई विषय पढ़ते हैं, जिसे बीच में एक छोटी तीसरी Junction Table रखकर हल किया जाता है)। Referential Integrity चालू रखने से कोई ऐसे छात्र की फीस दर्ज नहीं हो सकती जो मौजूद ही न हो!',
        simpleEn: 'Linked tables mirror real-world connections: One-to-One (1:1) like one person having one passport; One-to-Many (1:M)—the everyday favorite—like one Course enrolling many Students; and Many-to-Many (M:N) like students taking multiple courses, which you solve neatly with a small bridge (Junction) table in between. Turn on Referential Integrity so Access blocks accidental orphan records—like recording fees for a student ID that does not exist.',
      ),
      keyPoints: [
        BilingualText(hi: 'Enforce Referential Integrity: यह अनाथ रिकॉर्ड (Orphan Record) बनने से रोकता है—जैसे बिना मौजूद Course_ID के छात्र नहीं जोड़ा जा सकता।', en: 'Enforce Referential Integrity prevents orphan records—e.g., you cannot enroll a student into a non-existent Course_ID.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n8',
      tag: BilingualText(hi: 'नॉर्मलाइजेशन', en: 'Normalization'),
      heading: BilingualText(
        hi: '8. डेटाबेस नॉर्मलाइजेशन (1NF, 2NF, 3NF) का संक्षिप्त परिचय',
        en: '8. Introduction to Normalization (1NF, 2NF, 3NF)',
      ),
      content: BilingualText(
        hi: 'Normalization एक बड़ी अव्यवस्थित टेबल को साफ, छोटी व संबंधित तालिकाओं में तोड़ने की तकनीक है ताकि दोहराव व Insert/Update/Delete विसंगतियाँ समाप्त हों। DCA स्तर पर तीन बुनियादी रूप महत्वपूर्ण हैं।',
        en: 'Normalization organizes a bulky flat table into clean, linked tables to eliminate redundancy and Insert/Update/Delete anomalies. The first three normal forms establish sound everyday design.',
        simpleHi: 'Normalization को घर की साफ-सफाई समझिए—एक ही भारी भरकम अलमारी में सारे कपड़े, बर्तन और किताबें ठूँसने की बजाय सबके लिए अलग-अलग साफ़ दराज़ बना देना! अगर सारा डेटा एक ही बड़ी टेबल में होगा, तो पता बदलने पर 100 जगह बदलना पड़ेगा। 1NF हर खाने में एक ही मान रखवाता है, 2NF अधूरी निर्भरता हटाता है, और 3NF बेमतलब के आपसी लिंक हटाकर डेटा को एकदम चुस्त और बिना दोहराव वाला बनाता है।',
        simpleEn: 'Think of Normalization as decluttering one overcrowded giant table into clean, focused smaller tables. When everything is stuffed into one sheet, changing one phone number forces you to edit fifty rows! 1NF keeps just one value per cell, 2NF separates fields that depend only on part of a composite key, and 3NF removes indirect dependencies—so every fact lives neatly in one true home.',
      ),
      keyPoints: [
        BilingualText(hi: '1NF: हर सेल में एकल परमाणु मान (Atomic Value) हो, कोई दोहराई जाने वाली सूची न हो।', en: '1NF: every cell holds a single atomic value with no repeating groups.'),
        BilingualText(hi: '2NF: 1NF में हो और सभी गैर-कुंजी फ़ील्ड संपूर्ण Primary Key पर निर्भर हों।', en: '2NF: meets 1NF and removes partial dependencies on composite keys.'),
        BilingualText(hi: '3NF: 2NF में हो और गैर-कुंजी फ़ील्ड का अन्य गैर-कुंजी फ़ील्ड पर निर्भर न होना (No transitive dependency)।', en: '3NF: meets 2NF and eliminates transitive dependencies among non-key fields.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n9',
      tag: BilingualText(hi: 'Queries', en: 'Queries'),
      heading: BilingualText(
        hi: '9. Select Query, Criteria, Parameter व SQL View',
        en: '9. Select Queries, Criteria, Parameters & SQL View',
      ),
      content: BilingualText(
        hi: 'Query डेटाबेस से पूछे जाने वाले प्रश्न की तरह है। MS Access के Query Design ग्रिड (QBE) में आप अपनी टेबल से मनचाहे फ़ील्ड चुनकर Criteria लगा सकते हैं, जैसे `City = "Jaipur"` और `Marks >= 60`। हर Access क्वेरी के पीछे मानक SQL भाषा चलती है जिसे SQL View में देखा जा सकता है।',
        en: 'A Query asks a targeted question of your database. In Access\'s Query Design grid (QBE), you select fields, sort order, and criteria such as `City = "Jaipur"` and `Marks >= 60`. Behind the scenes, Access translates every visual query into SQL, viewable in SQL View.',
        simpleHi: 'Query मतलब डेटाबेस से सीधा सवाल पूछना—जैसे "मुझे सिर्फ Jaipur वाले वो छात्र दिखाओ जिनके नंबर 60 से ऊपर हैं!" MS Access में इसके लिए कोडिंग रटने की ज़रूरत नहीं; Query Design ग्रिड में बस फ़ील्ड चुनकर Criteria बॉक्स में शर्त लिख दीजिए (`City = "Jaipur"` और `Marks >= 60`)। मज़ेदार बात यह है कि पीछे Access खुद इसे असली SQL भाषा में बदल देता है, जिसे आप SQL View दबाकर देख भी सकते हैं!',
        simpleEn: 'A Query is simply asking your database a sharp question—like "Show me every student from Jaipur scoring 60 or above!" You do not even need to memorize code in Access: drag the columns into the visual Query Design grid, type your criteria (`"Jaipur"`, `>= 60`), and hit Run. Curious about real database code? Switch to SQL View and watch how Access translated your clicks into standard SQL behind the scenes.',
      ),
      codeSnippet: '''SELECT Student_ID, Name, Marks
FROM Students
WHERE City = 'Jaipur' AND Marks >= 60
ORDER BY Marks DESC;''',
    ),
    NoteSection(
      id: 'dca_6_n10',
      tag: BilingualText(hi: 'Action Queries', en: 'Action Queries'),
      heading: BilingualText(
        hi: '10. Action Queries व वाइल्डकार्ड फ़िल्टरिंग',
        en: '10. Wildcard Searches & Overview of Action Queries',
      ),
      content: BilingualText(
        hi: 'MS Access क्वेरी में `Like "A*"` उन सभी नामों को खोजता है जो "A" से शुरू होते हैं (`*` अनेक अक्षर, `?` एकल अक्षर)। सामान्य Select Query के अलावा Action Queries (Make Table, Append, Update और Delete) सीधे डेटा में थोक परिवर्तन करती हैं—इन्हें चलाने से पहले डेटाबेस का बैकअप हमेशा लें।',
        en: 'Using `Like "A*"` matches all entries beginning with "A" (`*` matches any sequence, `?` matches one character). Beyond read-only Select Queries, Action Queries (Make Table, Append, Update, Delete) modify stored data in bulk—always back up before running them.',
        simpleHi: 'जब पूरा नाम याद न हो तो Wildcards बड़े काम आते हैं! `Like "A*"` लिखते ही "A" से शुरू होने वाले सारे नाम (Amit, Anjali, Arjun) सामने आ जाते हैं—यहाँ `*` कितने भी अक्षरों के लिए और `?` ठीक एक अक्षर के लिए है। और हाँ, सामान्य Select Query तो सिर्फ डेटा दिखाती है, लेकिन Action Queries (Update, Append, Delete, Make Table) एक क्लिक में हज़ारों रिकॉर्ड बदल या उड़ा सकती हैं—इसलिए इन्हें चलाने से पहले बैकअप कॉपी लेना कभी न भूलें!',
        simpleEn: 'Forget the exact spelling? Wildcards save the day: `Like "A*"` grabs every name starting with "A" (`*` matches any number of characters; `?` matches just one). While everyday Select Queries only look at data, Action Queries (Update, Delete, Append, Make Table) actually change or erase rows in bulk—so always make a quick backup copy before clicking Run!',
      ),
    ),
    NoteSection(
      id: 'dca_6_n11',
      tag: BilingualText(hi: 'Forms', en: 'Forms'),
      heading: BilingualText(
        hi: '11. Forms: डेटा एंट्री के लिए उपयोगकर्ता-अनुकूल इंटरफ़ेस',
        en: '11. Designing User-Friendly Data Entry Forms',
      ),
      content: BilingualText(
        hi: 'सीधे Datasheet में काम करने से गलती से पुराने रिकॉर्ड कटने का डर रहता है। Form एक समय में एक रिकॉर्ड को सुंदर लेआउट, लेबल, ड्रॉप-डाउन (Combo Box), चेकबॉक्स और कमांड बटन (Add New, Save, Delete, Next) के साथ दिखाता है।',
        en: 'Typing directly into raw datasheets invites accidental overwrites. Forms display one record cleanly using labels, Combo Boxes, check boxes, and navigation/action buttons (Add New, Save, Delete, Print).',
        simpleHi: 'ऑफिस के हर कर्मचारी को सीधे कच्ची टेबल (Datasheet) दे देना जोखिम भरा होता है—एक गलती और किसी पुराने छात्र का डेटा उड़ सकता है! इसकी जगह आप एक साफ-सुथरा Form बना दीजिए, जो किसी असली ऐप की तरह एक बार में सिर्फ एक रिकॉर्ड दिखाता है—बड़े लेबल, ड्रॉप-डाउन (Combo Box), चेकबॉक्स और Add/Save/Next बटन के साथ। इससे नया कर्मचारी भी बिना गलती किए आराम से डेटा भर सकता है।',
        simpleEn: 'Letting staff type directly inside a raw datasheet is asking for accidental overwrites! Build a friendly Form instead—it looks like a clean mini-app showing one record at a time, complete with clear labels, drop-down Combo Boxes, check boxes, and clickable `Add New`, `Save`, and `Next` buttons so data entry stays fast and stress-free.',
      ),
      keyPoints: [
        BilingualText(hi: 'Form Wizard कुछ क्लिक में बाउंड (Bound) फॉर्म बना देता है।', en: 'Form Wizard builds a table-bound form in seconds.'),
        BilingualText(hi: 'Combo Box Foreign Key चुनने में टाइपो त्रुटियाँ समाप्त करता है।', en: 'Combo Boxes eliminate typing errors when picking Foreign Key values.'),
      ],
    ),
    NoteSection(
      id: 'dca_6_n12',
      tag: BilingualText(hi: 'Reports', en: 'Reports'),
      heading: BilingualText(
        hi: '12. Reports: समूहीकरण, सारांश व प्रिंटिंग',
        en: '12. Reports: Grouping, Totals & Print-Ready Output',
      ),
      content: BilingualText(
        hi: 'Report डेटाबेस के अंतिम आउटपुट को पेशेवर व प्रिंट करने योग्य रूप में प्रस्तुत करती है—जैसे फीस रसीद, मार्कशीट, मासिक बिक्री सारांश या छात्र निर्देशिका। यह केवल पढ़ने/प्रिंट करने के लिए होती है; इसमें डेटा एडिट नहीं किया जा सकता। Group & Sort द्वारा कोर्स या विभाग अनुसार उप-योग (`=Sum([Fees])`) और कुल योग आसानी से जुड़ते हैं।',
        en: 'Reports transform table or query data into polished, read-only printable documents such as invoices, marksheets, receipts, or monthly summaries. Grouping and Sorting support subtotals (`=Sum([Fees])`) and grand totals cleanly across pages.',
        simpleHi: 'सारी मेहनत का चमकदार फाइनल रिज़ल्ट होती है Report! चाहे फीस की रसीद प्रिंट करनी हो, छात्रों की मार्कशीट या मासिक बिक्री रिपोर्ट—Report डेटा को खूबसूरत पन्नों पर सजा देती है। बस यह ध्यान रखिए कि रिपोर्ट केवल पढ़ने और प्रिंट करने के लिए (read-only) होती है, वहाँ से डेटा बदला नहीं जाता। और Group & Sort लगाकर आप हर कोर्स का अलग टोटल (`=Sum([Fees])`) और सबसे नीचे ग्रैंड टोटल कुछ ही सेकंड में निकाल सकते हैं!',
        simpleEn: 'If Tables are the storeroom, Reports are the polished display window. They turn raw records or query results into crisp, print-ready invoices, receipts, marksheets, and monthly summaries. Remember that Reports are strictly read-only—you present data here, you do not edit it. Using Grouping and Sorting, Access even calculates clean course-wise subtotals (`=Sum([Fees])`) and grand totals automatically.',
      ),
    ),
  ],
  terminology: [
    TermDefinition(term: BilingualText(hi: 'RDBMS', en: 'RDBMS'), definition: BilingualText(hi: 'Relational Database Management System—आपस में जुड़ी तालिकाओं पर आधारित डेटाबेस प्रणाली।', en: 'Relational Database Management System storing data across linked two-dimensional tables.')),
    TermDefinition(term: BilingualText(hi: 'Primary Key', en: 'Primary Key'), definition: BilingualText(hi: 'टेबल के प्रत्येक रिकॉर्ड को अद्वितीय रूप से पहचानने वाला नॉन-NULL फ़ील्ड।', en: 'Unique, non-null column (or column set) identifying each row in a table.')),
    TermDefinition(term: BilingualText(hi: 'Foreign Key', en: 'Foreign Key'), definition: BilingualText(hi: 'दूसरी टेबल की Primary Key को संदर्भित कर संबंध बनाने वाला फ़ील्ड।', en: 'A field referencing another table\'s Primary Key to establish a relationship.')),
    TermDefinition(term: BilingualText(hi: 'Referential Integrity', en: 'Referential Integrity'), definition: BilingualText(hi: 'संबंधित तालिकाओं के बीच डेटा संगति सुनिश्चित करने वाला नियम जो अनाथ रिकॉर्ड रोकता है।', en: 'Constraint ensuring child Foreign Keys always match an existing parent Primary Key.')),
    TermDefinition(term: BilingualText(hi: 'Query', en: 'Query'), definition: BilingualText(hi: 'शर्तों के आधार पर डेटा छानने, जोड़ने या गणना करने वाला डेटाबेस प्रश्न।', en: 'A saved database request that filters, sorts, joins, or summarizes table data.')),
    TermDefinition(term: BilingualText(hi: 'Record व Field', en: 'Record & Field'), definition: BilingualText(hi: 'टेबल की एक पंक्ति Record (Tuple) और एक कॉलम Field (Attribute) कहलाता है।', en: 'One row in a table is a Record (tuple); one column is a Field (attribute).')),
    TermDefinition(term: BilingualText(hi: 'Normalization', en: 'Normalization'), definition: BilingualText(hi: 'डेटा दोहराव व त्रुटियाँ घटाने हेतु तालिकाओं को संरचित करने की प्रक्रिया।', en: 'Systematic decomposition of tables to reduce redundancy and update anomalies.')),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'Primary Key बनाम Foreign Key', en: 'Primary Key vs Foreign Key'),
      headers: [
        BilingualText(hi: 'गुण', en: 'Property'),
        BilingualText(hi: 'Primary Key', en: 'Primary Key'),
        BilingualText(hi: 'Foreign Key', en: 'Foreign Key'),
      ],
      rows: [
        [BilingualText(hi: 'उद्देश्य', en: 'Purpose'), BilingualText(hi: 'रिकॉर्ड की विशिष्ट पहचान', en: 'Uniquely identify rows'), BilingualText(hi: 'दो तालिकाओं को जोड़ना', en: 'Link child table to parent table')],
        [BilingualText(hi: 'डुप्लीकेट मान', en: 'Duplicates Allowed?'), BilingualText(hi: 'नहीं (अद्वितीय)', en: 'No (must be unique)'), BilingualText(hi: 'हाँ (सामान्य)', en: 'Yes (allowed in 1:M)')],
        [BilingualText(hi: 'NULL / रिक्त मान', en: 'NULL Allowed?'), BilingualText(hi: 'कभी नहीं', en: 'Never'), BilingualText(hi: 'सामान्यतः हाँ (नियम अनुसार)', en: 'Allowed unless set Required')],
        [BilingualText(hi: 'प्रति टेबल संख्या', en: 'Count per Table'), BilingualText(hi: 'केवल 1', en: 'Exactly one'), BilingualText(hi: 'एक या अधिक संभव', en: 'Zero, one, or many')],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'Forms बनाम Reports', en: 'Forms vs Reports in MS Access'),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Form', en: 'Form'),
        BilingualText(hi: 'Report', en: 'Report'),
      ],
      rows: [
        [BilingualText(hi: 'मुख्य कार्य', en: 'Primary Purpose'), BilingualText(hi: 'डेटा प्रविष्टि व संपादन', en: 'Interactive data entry & editing'), BilingualText(hi: 'प्रिंट/PDF सारांश आउटपुट', en: 'Formatted summary & printing')],
        [BilingualText(hi: 'डेटा बदलना संभव?', en: 'Can Edit Data?'), BilingualText(hi: 'हाँ', en: 'Yes'), BilingualText(hi: 'नहीं (Read-only)', en: 'No (read-only output)')],
        [BilingualText(hi: 'सामान्य उपयोग', en: 'Typical Example'), BilingualText(hi: 'छात्र प्रवेश फॉर्म', en: 'Student admission screen'), BilingualText(hi: 'मासिक फीस रिपोर्ट / मार्कशीट', en: 'Fee receipt / monthly report')],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'One-to-Many (1:M) रिलेशनशिप आरेख', en: 'One-to-Many (1:M) Relationship Diagram'),
      ascii: '''+----------------------+           +--------------------------+
|       COURSES        |           |         STUDENTS         |
+----------------------+           +--------------------------+
| PK  Course_ID        | 1 ------* | PK  Student_ID           |
|     Course_Name      |           |     Student_Name         |
|     Duration_Months  |           | FK  Course_ID            |
|     Fees             |           |     Join_Date            |
+----------------------+           +--------------------------+''',
      caption: BilingualText(hi: 'एक कोर्स (1) में कई छात्र (M) पंजीकृत हो सकते हैं; `Course_ID` दोनों को जोड़ता है।', en: 'One course maps to many students; `Course_ID` links parent PK to child FK.')),
    NoteDiagram(
      title: BilingualText(hi: 'MS Access डेटा प्रवाह (Storage to Print)', en: 'MS Access Object Workflow'),
      ascii: '''[ Table ]  --->  [ Form ]   (Safe Data Entry into Tables)
    |
    +--------->  [ Query ]  (Filter / Join / Calculate)
                     |
                     v
                 [ Report ] (Group, Total & Print / Export PDF)''',
      caption: BilingualText(hi: 'डेटा Table में रहता है, Form से भरा जाता है, Query से छनता है और Report से छपता है।', en: 'Tables store records, Forms capture them, Queries filter them, and Reports print them.')),
  ],
  shortcuts: [
    'F11 : Show/Hide the MS Access Navigation Pane',
    'Ctrl + S : Save current table/query/form/report design',
    'Ctrl + ; : Insert current Date into a field',
    'Tab / Enter : Move to next field in Datasheet or Form',
    'Ctrl + + : Jump to a new blank record',
    'Ctrl + F : Find text inside records',
    'F5 : Refresh data view',
  ],
  summaryPoints: [
    BilingualText(hi: 'MS Access (`.accdb`) चारों ऑब्जेक्ट्स—Tables, Queries, Forms, Reports—को एक फाइल में सहेजता है।', en: 'MS Access (`.accdb`) bundles Tables, Queries, Forms, and Reports inside one database file.'),
    BilingualText(hi: 'प्रत्येक कॉलम Field और प्रत्येक पंक्ति Record है; सही Data Type से त्रुटियाँ व आकार घटते हैं।', en: 'Columns are Fields and rows are Records; well-chosen Data Types ensure accuracy and efficiency.'),
    BilingualText(hi: 'Primary Key अद्वितीय व नॉन-NULL होती है; Foreign Key दूसरी टेबल की PK से संबंध बनाती है।', en: 'Primary Keys are unique and non-null; Foreign Keys link child tables to parent Primary Keys.'),
    BilingualText(hi: 'Referential Integrity अनाथ (Orphan) रिकॉर्ड बनने से रोकती है।', en: 'Referential Integrity prevents orphaned records across linked tables.'),
    BilingualText(hi: 'Queries (QBE/SQL) डेटा छानती व गणना करती हैं, Forms सुरक्षित एंट्री देते हैं और Reports प्रिंट आउटपुट देती हैं।', en: 'Queries filter and calculate, Forms enable safe entry, and Reports deliver printable summaries.'),
    BilingualText(hi: 'फोन नंबर व पिन कोड को हमेशा Short Text डेटा टाइप में रखना चाहिए।', en: 'Store non-calculated numeric identifiers like phone numbers and PIN codes as Short Text.'),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_6_p1',
      title: BilingualText(hi: 'प्रैक्टिकल 1: दो-टेबल छात्र-कोर्स रिलेशनल डेटाबेस व Query', en: 'Practical 1: Two-Table Relational Database with Query'),
      objective: BilingualText(hi: '`Courses` और `Students` टेबल बनाकर 1:M रिलेशनशिप (Referential Integrity सहित) जोड़ना और DCA छात्रों की Select Query चलाना।', en: 'Create `Courses` and `Students` tables, enforce a 1:M relationship with Referential Integrity, and build a filtered Select Query.'),
      toolName: 'MS Access / LibreOffice Base',
      duration: '40 min',
      steps: [
        BilingualText(hi: 'नया डेटाबेस `InstituteDB.accdb` बनाएँ।', en: 'Create a new blank database named `InstituteDB.accdb`.'),
        BilingualText(hi: '`Courses` टेबल बनाएँ: `Course_ID` (Short Text, PK), `Course_Name`, `Fees` (Currency) और 3 कोर्स भरें (DCA, PGDCA, BCC)।', en: 'Build `Courses` with `Course_ID` (Short Text, PK), `Course_Name`, and `Fees` (Currency); insert 3 rows.'),
        BilingualText(hi: '`Students` टेबल बनाएँ: `Student_ID` (AutoNumber, PK), `Name`, `City`, `Course_ID` (Short Text, FK), `Marks` (Number, Validation `>=0 And <=100`)।', en: 'Build `Students` with `Student_ID` (AutoNumber, PK), `Name`, `City`, `Course_ID` (FK), and `Marks` (rule `>=0 And <=100`).'),
        BilingualText(hi: 'Database Tools -> Relationships में `Courses.Course_ID` को `Students.Course_ID` पर ड्रैग करें और Enforce Referential Integrity चुनें।', en: 'Link `Courses.Course_ID` to `Students.Course_ID` inside Relationships with Enforce Referential Integrity checked.'),
        BilingualText(hi: '`Students` में 6 रिकॉर्ड भरें (कम से कम 3 DCA में)।', en: 'Enter 6 student records distributed across the 3 courses.'),
        BilingualText(hi: 'Query Design से दोनों टेबल जोड़ें और Criteria `"DCA"` व `>=60` लगाकर परिणाम चलाएँ।', en: 'Create a Select Query joining both tables filtered for `Course_ID = "DCA"` and `Marks >= 60`.'),
      ],
      expectedOutput: BilingualText(hi: '1:M रिलेशनशिप सक्रिय होती है और Query केवल 60+ अंक वाले DCA छात्रों के नाम व कोर्स शुल्क दिखाती है।', en: 'Referential integrity blocks invalid course codes, and the query displays qualifying DCA students with their course fees.'),
    ),
    PracticalTask(
      id: 'dca_6_p2',
      title: BilingualText(hi: 'प्रैक्टिकल 2: Data Entry Form और Grouped Summary Report', en: 'Practical 2: Student Entry Form & Grouped Fee Report'),
      objective: BilingualText(hi: '`Students` टेबल हेतु Form Wizard से एंट्री फॉर्म और Query आधारित कोर्स-वार Report तैयार करना।', en: 'Generate a user-friendly Form for student entry and a course-grouped printable Report showing student counts and fee totals.'),
      toolName: 'MS Access',
      duration: '30 min',
      steps: [
        BilingualText(hi: '`Students` चुनें -> Create -> Form Wizard चलाकर Columnar लेआउट के साथ `frmStudents` बनाएँ।', en: 'Select `Students`, run Form Wizard with a Columnar layout, and save as `frmStudents`.'),
        BilingualText(hi: 'फॉर्म का उपयोग करके 1 नया छात्र रिकॉर्ड सफलतापूर्वक जोड़ें।', en: 'Use `frmStudents` to add one new student record cleanly.'),
        BilingualText(hi: 'पिछली Query चुनें -> Create -> Report Wizard चलाकर `Course_Name` के आधार पर Grouping चुनें।', en: 'Run Report Wizard on the joined query, grouping records by `Course_Name`.'),
        BilingualText(hi: 'Summary Options में `Fees` का `Sum` जोड़ें और Report को Print Preview में जाँचें।', en: 'Add a `Sum` summary for `Fees` in Summary Options and inspect the layout in Print Preview.'),
      ],
      expectedOutput: BilingualText(hi: 'सुगम एंट्री फॉर्म तथा कोर्स-वार समूहीकृत कुल योग वाली प्रिंट-तैयार रिपोर्ट।', en: 'A functional entry form and a cleanly grouped, print-ready course fee summary report.'),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(question: BilingualText(hi: 'फोन नंबर और पिन कोड को `Number` की बजाय `Short Text` डेटा टाइप में क्यों सहेजना चाहिए?', en: 'Why should phone numbers and PIN/ZIP codes use `Short Text` instead of `Number`?'), answer: BilingualText(hi: 'क्योंकि उन पर कोई गणितीय गणना नहीं होती, `Short Text` शुरुआती शून्य (leading zero) सुरक्षित रखता है और बड़े 10-अंकीय नंबर ओवरफ़्लो नहीं होते।', en: 'Because no arithmetic is performed on them, `Short Text` preserves leading zeros and avoids 32-bit integer overflow.'), marks: 3),
    PracticalQuestion(question: BilingualText(hi: 'Referential Integrity चालू होने पर यदि कोई `Course_ID = "XYZ"` प्रविष्ट करे जो `Courses` टेबल में नहीं है, तो क्या होगा?', en: 'With Referential Integrity enabled, what happens if someone enters `Course_ID = "XYZ"` when "XYZ" does not exist in `Courses`?'), answer: BilingualText(hi: 'MS Access उस रिकॉर्ड को सहेजने से तुरंत मना कर देगा और त्रुटि संदेश दिखाएगा, ताकि अनाथ (Orphan) रिकॉर्ड न बने।', en: 'MS Access rejects the entry immediately with an error message, preventing an orphaned record.'), marks: 3),
    PracticalQuestion(question: BilingualText(hi: 'यदि किसी Query में केवल "S" से शुरू होने वाले छात्र नाम खोजने हों, तो Criteria में क्या लिखेंगे?', en: 'What Criteria expression retrieves all student names starting with "S" in MS Access?'), answer: BilingualText(hi: '`Like "S*"` — जहाँ `*` शून्य या अधिक अक्षरों से मेल खाता है।', en: '`Like "S*"` — where `*` matches any trailing sequence of characters.'), marks: 3),
  ],
  questions: [
    ExamQuestion(id: 'dca_6_q1', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'आधुनिक MS Access डेटाबेस फाइल का मानक एक्सटेंशन क्या है?', en: 'What is the standard file extension of a modern MS Access database?'), options: [BilingualText(hi: '.xlsx', en: '.xlsx'), BilingualText(hi: '.accdb', en: '.accdb'), BilingualText(hi: '.docx', en: '.docx'), BilingualText(hi: '.pptx', en: '.pptx')], correctOptionIndex: 1, explanation: BilingualText(hi: 'MS Access 2007+ `.accdb` एक्सटेंशन उपयोग करता है।', en: 'Modern MS Access uses `.accdb` (Access Database).')),
    ExamQuestion(id: 'dca_6_q2', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'टेबल के प्रत्येक रिकॉर्ड को अद्वितीय रूप से पहचानने वाली कुंजी कौन-सी है?', en: 'Which key uniquely identifies every row in a database table?'), options: [BilingualText(hi: 'Foreign Key', en: 'Foreign Key'), BilingualText(hi: 'Primary Key', en: 'Primary Key'), BilingualText(hi: 'Sort Key', en: 'Sort Key'), BilingualText(hi: 'Search Key', en: 'Search Key')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Primary Key में डुप्लीकेट व NULL मान वर्जित होते हैं।', en: 'A Primary Key enforces uniqueness and disallows NULLs.')),
    ExamQuestion(id: 'dca_6_q3', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'रिलेशनल टेबल में एक संपूर्ण पंक्ति (Row) को क्या कहा जाता है?', en: 'What is a complete horizontal row in a database table called?'), options: [BilingualText(hi: 'Field', en: 'Field'), BilingualText(hi: 'Record (Tuple)', en: 'Record (Tuple)'), BilingualText(hi: 'Schema', en: 'Schema'), BilingualText(hi: 'Query', en: 'Query')], correctOptionIndex: 1, explanation: BilingualText(hi: 'पंक्ति को Record/Tuple और कॉलम को Field/Attribute कहते हैं।', en: 'Rows are Records (tuples); columns are Fields (attributes).')),
    ExamQuestion(id: 'dca_6_q4', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'निम्न में से कौन-सा MS Access का मुख्य ऑब्जेक्ट नहीं है?', en: 'Which of the following is NOT one of the four core MS Access objects?'), options: [BilingualText(hi: 'Table', en: 'Table'), BilingualText(hi: 'Query', en: 'Query'), BilingualText(hi: 'Slide Master', en: 'Slide Master'), BilingualText(hi: 'Report', en: 'Report')], correctOptionIndex: 2, explanation: BilingualText(hi: 'Slide Master MS PowerPoint में होता है।', en: 'Slide Master belongs to PowerPoint, not Access.')),
    ExamQuestion(id: 'dca_6_q5', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'प्रत्येक नए रिकॉर्ड पर स्वतः बढ़ने वाली ID के लिए सर्वोत्तम डेटा टाइप क्या है?', en: 'Which Data Type automatically assigns a sequential unique ID to each new record?'), options: [BilingualText(hi: 'Short Text', en: 'Short Text'), BilingualText(hi: 'AutoNumber', en: 'AutoNumber'), BilingualText(hi: 'Yes/No', en: 'Yes/No'), BilingualText(hi: 'Date/Time', en: 'Date/Time')], correctOptionIndex: 1, explanation: BilingualText(hi: '`AutoNumber` Primary Key हेतु सबसे सुविधाजनक है।', en: '`AutoNumber` increments automatically and uniquely.')),
    ExamQuestion(id: 'dca_6_q6', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'कौन-सा ऑब्जेक्ट केवल पढ़ने और प्रिंट करने योग्य सारांश आउटपुट देता है?', en: 'Which MS Access object produces formatted, read-only printable summaries?'), options: [BilingualText(hi: 'Table', en: 'Table'), BilingualText(hi: 'Form', en: 'Form'), BilingualText(hi: 'Report', en: 'Report'), BilingualText(hi: 'Macro', en: 'Macro')], correctOptionIndex: 2, explanation: BilingualText(hi: 'Reports प्रिंटिंग, ग्रुपिंग व कुल योग हेतु बनती हैं।', en: 'Reports format data for printing with grouping and totals.')),
    ExamQuestion(id: 'dca_6_q7', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: '1 कोर्स में अनेक छात्र किस प्रकार की रिलेशनशिप का उदाहरण है?', en: 'One course enrolling many students represents which relationship type?'), options: [BilingualText(hi: 'One-to-One (1:1)', en: 'One-to-One (1:1)'), BilingualText(hi: 'One-to-Many (1:M)', en: 'One-to-Many (1:M)'), BilingualText(hi: 'None-to-Many', en: 'None-to-Many'), BilingualText(hi: 'Circular', en: 'Circular')], correctOptionIndex: 1, explanation: BilingualText(hi: '1:M डेटाबेस की सर्वाधिक प्रचलित रिलेशनशिप है।', en: 'One-to-Many (1:M) is the most common relational link.')),
    ExamQuestion(id: 'dca_6_q8', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'अनाथ (Orphan) रिकॉर्ड बनने से रोकने वाला नियम क्या कहलाता है?', en: 'Which rule prevents creating orphan records across linked tables?'), options: [BilingualText(hi: 'Data Sorting', en: 'Data Sorting'), BilingualText(hi: 'Referential Integrity', en: 'Referential Integrity'), BilingualText(hi: 'AutoFilter', en: 'AutoFilter'), BilingualText(hi: 'Input Mask', en: 'Input Mask')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Referential Integrity यह पक्का करती है कि हर FK किसी वैध PK से जुड़ी हो।', en: 'Referential Integrity ensures every Foreign Key references an existing Primary Key.')),
    ExamQuestion(id: 'dca_6_q9', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'Short Text डेटा टाइप में अधिकतम कितने अक्षर रखे जा सकते हैं?', en: 'What is the maximum character length of the Short Text data type in MS Access?'), options: [BilingualText(hi: '50', en: '50'), BilingualText(hi: '128', en: '128'), BilingualText(hi: '255', en: '255'), BilingualText(hi: '1024', en: '1024')], correctOptionIndex: 2, explanation: BilingualText(hi: 'Short Text की अधिकतम सीमा 255 कैरेक्टर होती है।', en: 'Short Text holds up to 255 characters.')),
    ExamQuestion(id: 'dca_6_q10', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'Access Query में "R" से शुरू होने वाले नाम खोजने के लिए सही Criteria है:', en: 'Which Query criterion matches all names beginning with "R" in MS Access?'), options: [BilingualText(hi: '="R"', en: '="R"'), BilingualText(hi: 'Like "R*"', en: 'Like "R*"'), BilingualText(hi: 'Find R', en: 'Find R'), BilingualText(hi: 'StartWith R', en: 'StartWith R')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Access वाइल्डकार्ड `Like "R*"` उपयोग करता है।', en: '`Like "R*"` matches any string starting with R.')),
    ExamQuestion(id: 'dca_6_q11', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'फ़ील्ड के नाम, डेटा टाइप और नियम सेट करने हेतु कौन-सा टेबल व्यू प्रयुक्त होता है?', en: 'Which table view defines field names, data types, keys, and validation rules?'), options: [BilingualText(hi: 'Datasheet View', en: 'Datasheet View'), BilingualText(hi: 'Design View', en: 'Design View'), BilingualText(hi: 'Print Preview', en: 'Print Preview'), BilingualText(hi: 'Slide View', en: 'Slide View')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Design View टेबल का ढाँचा तय करता है।', en: 'Design View defines table schema and properties.')),
    ExamQuestion(id: 'dca_6_q12', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'RDBMS का पूर्ण रूप क्या है?', en: 'What does RDBMS stand for?'), options: [BilingualText(hi: 'Rapid Data Basic Management System', en: 'Rapid Data Basic Management System'), BilingualText(hi: 'Relational Database Management System', en: 'Relational Database Management System'), BilingualText(hi: 'Remote Document Backup System', en: 'Remote Document Backup System'), BilingualText(hi: 'Row Data Base Mode System', en: 'Row Data Base Mode System')], correctOptionIndex: 1, explanation: BilingualText(hi: 'RDBMS = Relational Database Management System।', en: 'RDBMS stands for Relational Database Management System.')),
    ExamQuestion(id: 'dca_6_q13', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'Many-to-Many (M:N) रिलेशनशिप को डेटाबेस में कैसे हल किया जाता है?', en: 'How is a Many-to-Many (M:N) relationship implemented in a relational database?'), options: [BilingualText(hi: 'एक ही सेल में कॉमा सूची लिखकर', en: 'Comma-separated lists in one cell'), BilingualText(hi: 'तीसरी Junction Table बनाकर', en: 'Using a third Junction Table'), BilingualText(hi: 'Primary Key हटाकर', en: 'Deleting all Primary Keys'), BilingualText(hi: 'केवल एक Report से', en: 'Using a single Report')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Junction Table M:N संबंध को दो 1:M संबंधों में तोड़ती है।', en: 'A junction table splits M:N into two 1:M relationships.')),
    ExamQuestion(id: 'dca_6_q14', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'निम्न में से कौन-सा Query प्रकार सीधे डेटाबेस की पंक्तियाँ बदलता या हटाता है?', en: 'Which class of queries modifies or deletes table rows in bulk?'), options: [BilingualText(hi: 'Select Query', en: 'Select Query'), BilingualText(hi: 'Action Query', en: 'Action Query'), BilingualText(hi: 'Report View', en: 'Report View'), BilingualText(hi: 'Navigation Query', en: 'Navigation Query')], correctOptionIndex: 1, explanation: BilingualText(hi: 'Update, Append, Delete और Make Table सभी Action Queries हैं।', en: 'Update, Append, Delete, and Make Table are Action Queries.')),
    ExamQuestion(id: 'dca_6_q15', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'अंक केवल 0 से 100 के बीच ही स्वीकार हों, इसके लिए कौन-सी फील्ड प्रॉपर्टी सेट होगी?', en: 'Which field property restricts marks strictly between 0 and 100?'), options: [BilingualText(hi: 'Default Value', en: 'Default Value'), BilingualText(hi: 'Validation Rule', en: 'Validation Rule'), BilingualText(hi: 'Caption', en: 'Caption'), BilingualText(hi: 'Format', en: 'Format')], correctOptionIndex: 1, explanation: BilingualText(hi: '`Validation Rule` में `>=0 And <=100` लिखा जाता है।', en: '`Validation Rule` checks values before saving.')),
    ExamQuestion(id: 'dca_6_q16', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: '1NF (First Normal Form) की मुख्य शर्त क्या है?', en: 'What is the core requirement of First Normal Form (1NF)?'), options: [BilingualText(hi: 'हर सेल में केवल एक परमाणु (Atomic) मान हो', en: 'Every cell contains a single atomic value'), BilingualText(hi: 'सभी मान केवल संख्या हों', en: 'Every column is numeric'), BilingualText(hi: 'कोई Primary Key न हो', en: 'No Primary Key exists'), BilingualText(hi: 'सब कुछ एक ही कॉलम में हो', en: 'Everything sits in one column')], correctOptionIndex: 0, explanation: BilingualText(hi: '1NF दोहराए जाने वाले समूह और बहु-मान वाली सेल्स रोकता है।', en: '1NF eliminates multi-valued cells and repeating groups.')),
    ExamQuestion(id: 'dca_6_q17', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'SQL कमांड जो किसी टेबल से डेटा चुनकर लाता है:', en: 'Which SQL keyword retrieves records from a table?'), options: [BilingualText(hi: 'FETCH', en: 'FETCH'), BilingualText(hi: 'SELECT', en: 'SELECT'), BilingualText(hi: 'SHOW', en: 'SHOW'), BilingualText(hi: 'PULL', en: 'PULL')], correctOptionIndex: 1, explanation: BilingualText(hi: '`SELECT ... FROM ... WHERE ...` मानक डेटा क्वेरी कथन है।', en: '`SELECT` is the fundamental SQL read statement.')),
    ExamQuestion(id: 'dca_6_q18', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'दो या अधिक कॉलम मिलाकर बनी Primary Key क्या कहलाती है?', en: 'What is a Primary Key composed of two or more columns called?'), options: [BilingualText(hi: 'Composite Key', en: 'Composite Key'), BilingualText(hi: 'Simple Key', en: 'Simple Key'), BilingualText(hi: 'Temp Key', en: 'Temp Key'), BilingualText(hi: 'Null Key', en: 'Null Key')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Composite Key एकाधिक फ़ील्ड संयोजन से विशिष्टता बनाती है।', en: 'Composite Keys combine multiple attributes for uniqueness.')),
    ExamQuestion(id: 'dca_6_q19', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'MS Access में Navigation Pane दिखाने/छिपाने की फंक्शन कुंजी है:', en: 'Which function key toggles the MS Access Navigation Pane?'), options: [BilingualText(hi: 'F1', en: 'F1'), BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'F11', en: 'F11'), BilingualText(hi: 'F12', en: 'F12')], correctOptionIndex: 2, explanation: BilingualText(hi: 'F11 से Navigation Pane खुलता/बंद होता है।', en: 'Pressing F11 shows or hides the Navigation Pane.')),
    ExamQuestion(id: 'dca_6_q20', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.mcq, prompt: BilingualText(hi: 'एक ही डेटा को बार-बार अलग जगह दोहराने की समस्या क्या कहलाती है?', en: 'What is unwanted repetition of the same data across tables called?'), options: [BilingualText(hi: 'Data Redundancy', en: 'Data Redundancy'), BilingualText(hi: 'Data Atomicity', en: 'Data Atomicity'), BilingualText(hi: 'Data Indexing', en: 'Data Indexing'), BilingualText(hi: 'Data Validation', en: 'Data Validation')], correctOptionIndex: 0, explanation: BilingualText(hi: 'Normalization द्वारा Data Redundancy समाप्त की जाती है।', en: 'Data Redundancy wastes space and invites inconsistencies.')),
    // Fill in the Blanks (10)
    ExamQuestion(id: 'dca_6_fb1', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'डेटाबेस टेबल के एक कॉलम को ______ या Attribute कहा जाता है।', en: 'A single column inside a database table is called a ______ (or attribute).',), acceptedAnswers: ['field'], explanation: BilingualText(hi: 'कॉलम = Field, पंक्ति = Record।', en: 'Each column stores one field/attribute.')),
    ExamQuestion(id: 'dca_6_fb2', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Primary Key में कभी भी ______ (खाली) या डुप्लीकेट मान नहीं हो सकता।', en: 'A Primary Key can never contain ______ (empty) or duplicate values.',), acceptedAnswers: ['null'], explanation: BilingualText(hi: 'Entity Integrity नियम Primary Key को नॉन-NULL रखता है।', en: 'Primary Keys must be unique and NOT NULL.')),
    ExamQuestion(id: 'dca_6_fb3', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'दूसरी टेबल की Primary Key को संदर्भित करने वाला फ़ील्ड ______ Key कहलाता है।', en: 'A column pointing to another table\'s Primary Key is called a ______ Key.',), acceptedAnswers: ['foreign'], explanation: BilingualText(hi: 'Foreign Key तालिकाओं में संबंध स्थापित करती है।', en: 'Foreign Keys link child records to parent rows.')),
    ExamQuestion(id: 'dca_6_fb4', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'MS Access डेटाबेस में उपयोगकर्ता-अनुकूल डेटा एंट्री हेतु ______ ऑब्जेक्ट बनता है।', en: 'The MS Access object built specifically for easy data entry is a ______.',), acceptedAnswers: ['form', 'forms'], explanation: BilingualText(hi: 'Form एक समय में एक रिकॉर्ड साफ-सुथरे ढंग से दिखाता है।', en: 'Forms streamline safe, record-by-record entry.')),
    ExamQuestion(id: 'dca_6_fb5', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'नए रिकॉर्ड में स्वतः भरने वाला पूर्व-निर्धारित मान ______ Value कहलाता है।', en: 'A value pre-filled automatically for new records is called a ______ Value.',), acceptedAnswers: ['default'], explanation: BilingualText(hi: 'जैसे शहर या देश फ़ील्ड में "India"।', en: 'Default Values save repetitive typing.')),
    ExamQuestion(id: 'dca_6_fb6', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'MS Access और RDBMS में प्रयुक्त SQL का पूरा नाम Structured ______ Language है।', en: 'In MS Access and RDBMS systems, SQL stands for Structured ______ Language.',), acceptedAnswers: ['query'], explanation: BilingualText(hi: 'हर RDBMS क्वेरी का मानक भाषा आधार SQL है।', en: 'SQL is the standard relational query language.')),
    ExamQuestion(id: 'dca_6_fb7', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'सत्यापन नियम विफल होने पर दिखने वाला कस्टम संदेश Validation ______ कहलाता है।', en: 'The custom error message shown when a Validation Rule fails is called Validation ______.',), acceptedAnswers: ['text'], explanation: BilingualText(hi: 'Validation Text उपयोगकर्ता को स्पष्ट सुधार निर्देश देता है।', en: 'Validation Text explains what valid input is expected.')),
    ExamQuestion(id: 'dca_6_fb8', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'हाँ/नहीं या सत्य/असत्य विकल्प के लिए MS Access का ______ डेटा टाइप प्रयुक्त होता है।', en: 'Boolean true/false fields in MS Access use the ______ data type.',), acceptedAnswers: ['yes/no', 'yes no'], explanation: BilingualText(hi: 'यह चेकबॉक्स के रूप में दिखाई देता है।', en: 'Yes/No stores binary checkboxes cleanly.')),
    ExamQuestion(id: 'dca_6_fb9', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'असंसाधित कच्चे तथ्यों को ______ कहा जाता है।', en: 'Raw, unprocessed facts entered into a database are called ______.',), acceptedAnswers: ['data'], explanation: BilingualText(hi: 'प्रोसेस होने पर Data ही Information बनता है।', en: 'Data becomes Information once processed meaningfully.')),
    ExamQuestion(id: 'dca_6_fb10', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'फ़ील्ड में डेटा भरने से पहले सीधे रिकॉर्ड देखने व एडिट करने वाला टेबल व्यू ______ View है।', en: 'The grid view used to browse and type rows directly in an Access table is ______ View.',), acceptedAnswers: ['datasheet'], explanation: BilingualText(hi: 'Datasheet View में Excel जैसी ग्रिड दिखती है।', en: 'Datasheet View renders rows and columns interactively.')),
    // True / False (10)
    ExamQuestion(id: 'dca_6_tf1', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'एक ही टेबल में दो अलग-अलग Primary Keys हो सकती हैं।', en: 'A single table can have two separate Primary Keys.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, एक टेबल में केवल एक ही Primary Key होती है (जो अनेक कॉलम की Composite हो सकती है)।', en: 'False. Each table has only one Primary Key (possibly composite).')),
    ExamQuestion(id: 'dca_6_tf2', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Foreign Key कॉलम में डुप्लीकेट मान आ सकते हैं।', en: 'A Foreign Key column is allowed to contain duplicate values.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, जैसे एक ही Course_ID अनेक छात्रों के रिकॉर्ड में दिखती है।', en: 'True. Multiple child rows often reference the same parent key.')),
    ExamQuestion(id: 'dca_6_tf3', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'MS Access Report से आप सीधे टेबल में नए छात्र का डेटा टाइप कर सकते हैं।', en: 'MS Access Reports allow users to directly type and edit table records.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, डेटा प्रविष्टि के लिए Form उपयोग होता है; Report Read-only आउटपुट है।', en: 'False. Reports are strictly read-only formatted outputs.')),
    ExamQuestion(id: 'dca_6_tf4', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Normalization डेटा दोहराव (Redundancy) को कम करता है।', en: 'Database normalization reduces data redundancy.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, इससे अपडेट विसंगतियाँ भी घटती हैं।', en: 'True. Normalization eliminates duplicate storage and anomalies.')),
    ExamQuestion(id: 'dca_6_tf5', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'मुद्रा (जैसे ₹ फीस या वेतन) सहेजने हेतु Currency डेटा टाइप उपयुक्त है।', en: 'The Currency data type is recommended for storing fees and salaries.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, यह राउंडिंग त्रुटियों से बचाता है।', en: 'True. Currency preserves fixed decimal precision.')),
    ExamQuestion(id: 'dca_6_tf6', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'AutoNumber फ़ील्ड के मान उपयोगकर्ता द्वारा मैनुअली दोहराए जा सकते हैं।', en: 'Users can freely type duplicate values into an AutoNumber column.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, AutoNumber को Access स्वतः अद्वितीय रूप में जनरेट करता है।', en: 'False. Access manages AutoNumber generation automatically.')),
    ExamQuestion(id: 'dca_6_tf7', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'हर MS Access विज़ुअल Query के पीछे SQL कोड कार्य करता है।', en: 'Every visual query created in MS Access corresponds to SQL code underneath.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, SQL View से आप वही कोड देख व बदल सकते हैं।', en: 'True. Switch to SQL View anytime to inspect or edit it.')),
    ExamQuestion(id: 'dca_6_tf8', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Delete या Update Action Query चलाने से पहले डेटाबेस का बैकअप लेना अनावश्यक है।', en: 'Backing up the database before running Update or Delete Action Queries is unnecessary.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, Action Queries डेटा को स्थायी रूप से बदल/हटा सकती हैं।', en: 'False. Action Queries make permanent bulk changes.')),
    ExamQuestion(id: 'dca_6_tf9', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Long Text डेटा टाइप 255 अक्षरों से बहुत अधिक विवरण सहेज सकता है।', en: 'The Long Text data type can store far more than 255 characters.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, बड़े नोट्स व विवरणों के लिए Long Text प्रयुक्त होता है।', en: 'True. Long Text handles lengthy paragraphs and notes.')),
    ExamQuestion(id: 'dca_6_tf10', courseId: 'dca', chapterId: 'dca_6', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'फ़ील्ड में `Required = Yes` लगाने पर उपयोगकर्ता उस फ़ील्ड को खाली नहीं छोड़ सकता।', en: 'Setting `Required = Yes` prevents leaving that field blank.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, रिकॉर्ड सेव होने से पहले मान भरना अनिवार्य हो जाता है।', en: 'True. Access enforces non-blank input before saving.')),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: 'Data और Information में उदाहरण सहित अंतर बताइए।', en: 'Differentiate between Data and Information with an example.'), answer: BilingualText(hi: 'कच्चे तथ्य (जैसे "78, 84, 91") Data हैं। जब इन्हें औसत या प्रतिशत में बदलकर "रवि का परिणाम 84.3% (Distinction)" बनाया जाता है, तब यह Information कहलाता है।', en: 'Raw facts (e.g., "78, 84, 91") are Data; processing them into "Ravi scored 84.3% Distinction" yields Information.')),
    ShortQuestion(question: BilingualText(hi: 'MS Access के चारों प्रमुख ऑब्जेक्ट्स के नाम व कार्य लिखिए।', en: 'Name the four core objects of MS Access and their roles.'), answer: BilingualText(hi: 'Tables (डेटा संग्रह), Queries (डेटा छानना व गणना), Forms (उपयोगकर्ता-अनुकूल एंट्री स्क्रीन), और Reports (प्रिंट-तैयार सारांश आउटपुट)।', en: 'Tables store data, Queries filter/calculate, Forms provide entry screens, and Reports generate printable summaries.')),
    ShortQuestion(question: BilingualText(hi: 'Primary Key और Foreign Key में मुख्य अंतर क्या है?', en: 'State the key difference between Primary Key and Foreign Key.'), answer: BilingualText(hi: 'Primary Key एक टेबल के हर रिकॉर्ड को अद्वितीय पहचान देती है और NULL/डुप्लीकेट नहीं हो सकती। Foreign Key दूसरी टेबल की PK को संदर्भित कर संबंध बनाती है और इसमें दोहराव हो सकता है।', en: 'Primary Keys uniquely identify rows and disallow NULL/duplicates; Foreign Keys reference parent PKs and may repeat.')),
    ShortQuestion(question: BilingualText(hi: 'Referential Integrity क्यों आवश्यक है?', en: 'Why is Referential Integrity essential in an RDBMS?'), answer: BilingualText(hi: 'यह सुनिश्चित करता है कि चाइल्ड टेबल में वही Foreign Key आए जो पैरेंट टेबल में पहले से मौजूद है, जिससे अनाथ (Orphan) रिकॉर्ड व टूटे लिंक नहीं बनते।', en: 'It keeps relationships valid by preventing orphan records pointing to non-existent parent keys.')),
    ShortQuestion(question: BilingualText(hi: 'Datasheet View और Design View में अंतर बताइए।', en: 'Differentiate between Datasheet View and Design View.'), answer: BilingualText(hi: 'Datasheet View ग्रिड रूप में वास्तविक रिकॉर्ड देखने/भरने हेतु है, जबकि Design View फ़ील्ड नाम, डेटा टाइप, कुंजियाँ और नियम तय करने हेतु है।', en: 'Datasheet View displays and edits rows; Design View defines field schema, data types, keys, and rules.')),
    ShortQuestion(question: BilingualText(hi: 'MS Access में Validation Rule और Validation Text का उपयोग लिखिए।', en: 'Explain Validation Rule and Validation Text properties.'), answer: BilingualText(hi: 'Validation Rule प्रवेश मान पर शर्त लगाता है (जैसे `>=18`), और शर्त टूटने पर Validation Text उपयोगकर्ता को स्पष्ट त्रुटि संदेश दिखाता है।', en: 'Validation Rule enforces entry conditions (e.g., `>=18`); Validation Text shows the helpful error message if violated.')),
    ShortQuestion(question: BilingualText(hi: '1NF, 2NF और 3NF को एक-एक पंक्ति में परिभाषित कीजिए।', en: 'Summarize 1NF, 2NF, and 3NF in one line each.'), answer: BilingualText(hi: '1NF: हर सेल में एकल परमाणु मान। 2NF: आंशिक निर्भरता हटाना। 3NF: गैर-कुंजी से गैर-कुंजी निर्भरता (Transitive dependency) हटाना।', en: '1NF: atomic single values per cell. 2NF: no partial key dependencies. 3NF: no transitive non-key dependencies.')),
    ShortQuestion(question: BilingualText(hi: 'Select Query और Action Query में क्या अंतर है?', en: 'What distinguishes a Select Query from an Action Query?'), answer: BilingualText(hi: 'Select Query केवल सुरक्षित रूप से डेटा दिखाती है, जबकि Action Query (Update/Append/Delete/Make Table) मूल तालिकाओं का डेटा थोक में बदल या हटा सकती है।', en: 'Select Queries only retrieve/view data; Action Queries modify, insert, or delete stored data in bulk.')),
    ShortQuestion(question: BilingualText(hi: 'MS Access में Form उपयोग करने के दो लाभ बताइए।', en: 'List two benefits of entering data through a Form rather than a Datasheet.'), answer: BilingualText(hi: '1. एक बार में एक रिकॉर्ड दिखने से ओवरराइट त्रुटियाँ घटती हैं; 2. Combo Box और बटन डेटा प्रविष्टि को तेज़ व सटीक बनाते हैं।', en: '1. Record-at-a-time layouts prevent accidental edits; 2. Combo Boxes and buttons streamline accurate entry.')),
    ShortQuestion(question: BilingualText(hi: 'Composite Key कब बनाई जाती है?', en: 'When is a Composite Key used?'), answer: BilingualText(hi: 'जब कोई एकल कॉलम रिकॉर्ड को विशिष्ट रूप से न पहचान पाए—जैसे `Enrollments` टेबल में `(Student_ID + Course_ID)` मिलकर विशिष्ट जोड़ी बनाते हैं।', en: 'When no single column guarantees uniqueness—for example, `(Student_ID, Course_ID)` inside an enrollment junction table.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'MS Access के चारों प्रमुख ऑब्जेक्ट्स (Tables, Queries, Forms, Reports) की भूमिका एवं आपसी कार्यप्रवाह विस्तार से समझाइए।', en: 'Explain the roles and interconnected workflow of Tables, Queries, Forms, and Reports in MS Access.'),
      outlineAnswer: BilingualText(
        hi: '1. Tables: डेटाबेस की नींव जहाँ डेटा Fields व Records में सुरक्षित रहता है।\n2. Forms: डेटा प्रविष्टि व संशोधन का सुरक्षित GUI माध्यम (Combo Box, बटन्स)।\n3. Queries: QBE या SQL द्वारा एकाधिक तालिकाओं से डेटा छानना, जोड़ना व गणना करना।\n4. Reports: ग्रुपिंग, उप-योग और कुल योग के साथ Read-only प्रिंट/PDF सारांश।\n5. एकीकरण: सभी एक ही `.accdb` फाइल में जुड़कर संपूर्ण सूचना प्रबंधन प्रणाली बनाते हैं।',
        en: '1. Tables: foundational row/column storage.\n2. Forms: friendly screens protecting tables during entry/edits.\n3. Queries: filter, join, sort, and calculate data using QBE or SQL.\n4. Reports: polished read-only summaries with grouping and totals.\n5. Workflow: all four live inside one `.accdb` file covering storage through presentation.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'MS Access के प्रमुख Data Types और Field Properties का वर्णन उदाहरण सहित करें।', en: 'Describe key MS Access Data Types and Field Properties with appropriate practical examples.'),
      outlineAnswer: BilingualText(
        hi: '1. प्रमुख Data Types: Short Text (नाम/फोन/पिन, 255 तक), Long Text (विवरण), Number (गणना अंक), Currency (₹ शुल्क), Date/Time, AutoNumber (स्वचालित ID), Yes/No, Attachment, Hyperlink।\n2. Field Properties: Field Size (स्थान नियंत्रण), Format (प्रदर्शन शैली), Input Mask (फोन/डेट पैटर्न), Default Value (पूर्व-निर्धारित मान), Required (अनिवार्य प्रविष्टि), Validation Rule व Validation Text (`>=0 And <=100`)।\n3. महत्व: सही चयन से स्टोरेज बचता है और डेटा सटीकता सुनिश्चित होती है।',
        en: '1. Data Types: Short Text (names/phones/PINs), Long Text (notes), Number, Currency, Date/Time, AutoNumber, Yes/No, Attachment, Hyperlink.\n2. Field Properties: Field Size, Format, Input Mask, Default Value, Required, Validation Rule, and Validation Text.\n3. Importance: safeguards integrity and optimizes storage.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Primary Key, Foreign Key, तीनों प्रकार की Relationships (1:1, 1:M, M:N) और Referential Integrity को आरेख सहित समझाइए।', en: 'Explain Primary Key, Foreign Key, the three relationship types (1:1, 1:M, M:N), and Referential Integrity with examples.'),
      outlineAnswer: BilingualText(
        hi: '1. Primary Key: अद्वितीय व NOT NULL पहचान।\n2. Foreign Key: चाइल्ड टेबल में पैरेंट PK का संदर्भ।\n3. 1:1 संबंध: एक रिकॉर्ड दूसरे के ठीक एक रिकॉर्ड से जुड़ा (जैसे Student और Hostel_Locker)।\n4. 1:M संबंध: सर्वाधिक प्रचलित (1 Course -> अनेक Students)।\n5. M:N संबंध: Junction Table से दो 1:M में विभाजित (Students <-> Enrollments <-> Courses)।\n6. Referential Integrity: अनाथ रिकॉर्ड रोकता है व Cascade Update/Delete नियंत्रण देता है।',
        en: '1. Primary Key: unique, non-null row identifier.\n2. Foreign Key: child column pointing to a parent PK.\n3. 1:1: one-to-one mapping (e.g., Employee <-> Locker).\n4. 1:M: most common (1 Course -> many Students).\n5. M:N: decomposed via a junction table (Students <-> Enrollments <-> Courses).\n6. Referential Integrity: forbids orphaned foreign keys and keeps linked records consistent.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'डेटाबेस नॉर्मलाइजेशन क्या है? उदाहरण द्वारा समझाइए कि एक बड़ी टेबल को 1NF, 2NF और 3NF में क्यों विभाजित किया जाता है।', en: 'What is database normalization? Explain why flat tables are decomposed through 1NF, 2NF, and 3NF.'),
      outlineAnswer: BilingualText(
        hi: '1. समस्याएँ (Redundancy व Anomalies): एक ही टेबल में बार-बार कोर्स शुल्क व पता लिखने से Insert, Update और Delete विसंगतियाँ आती हैं।\n2. 1NF: हर सेल में एकल परमाणु मान (कोई कॉमा-युक्त बहु-मान सूची नहीं)।\n3. 2NF: Composite Key के किसी एक भाग पर निर्भर फ़ील्ड अलग टेबल में भेजना।\n4. 3NF: गैर-कुंजी से गैर-कुंजी निर्भरता (जैसे Course_ID -> Course_Fee) को अलग `Courses` टेबल में रखना।\n5. परिणाम: स्वच्छ, तेज़ व त्रुटि-मुक्त रिलेशनल डिज़ाइन।',
        en: '1. Unnormalized Problems: repeating details cause wasted storage plus Insert, Update, and Delete anomalies.\n2. 1NF: enforce single atomic values per cell.\n3. 2NF: eliminate partial dependencies on composite keys.\n4. 3NF: move transitive dependencies (e.g., Course_ID -> Fees) into separate tables.\n5. Outcome: consistent, maintainable relational schema.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'MS Access में Select Query बनाने की प्रक्रिया और SQL View का परिचय उदाहरण सहित दीजिए।', en: 'Describe the process of creating a Select Query in MS Access and illustrate its equivalent SQL View.'),
      outlineAnswer: BilingualText(
        hi: '1. प्रक्रिया: Create -> Query Design -> संबंधित टेबल जोड़ें -> आवश्यक फ़ील्ड ग्रिड में लाएँ -> Sort व Criteria (`"Jaipur"`, `>=60`, `Like "A*"`) निर्धारित करें -> Run (`!`) क्लिक करें।\n2. Multi-table Query: PK-FK लिंक होने पर `Courses` और `Students` दोनों से संयुक्त डेटा आता है।\n3. SQL उदाहरण: `SELECT S.Name, C.Course_Name, S.Marks FROM Courses AS C INNER JOIN Students AS S ON C.Course_ID = S.Course_ID WHERE S.Marks >= 60 ORDER BY S.Marks DESC;`।\n4. उपयोग: सटीक रिपोर्ट स्रोत, फ़िल्टरिंग और त्वरित विश्लेषण।',
        en: '1. Steps: Create -> Query Design -> add tables -> pick fields -> set Sort and Criteria (`"Jaipur"`, `>=60`, `Like "A*"`) -> click Run (`!`).\n2. Joins: pull related fields across `Courses` and `Students` seamlessly.\n3. SQL View: `SELECT S.Name, C.Course_Name, S.Marks FROM Courses AS C INNER JOIN Students AS S ON C.Course_ID = S.Course_ID WHERE S.Marks >= 60 ORDER BY S.Marks DESC;`.\n4. Role: feeds both ad-hoc answers and formatted Reports.',
      ),
    ),
  ],
);
