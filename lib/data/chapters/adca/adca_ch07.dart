import '../../../models/course_models.dart';

const Chapter adcaCh07 = Chapter(
  id: 'adca_7',
  courseId: 'adca',
  number: 7,
  title: BilingualText(
    hi: 'डेटाबेस मैनेजमेंट सिस्टम (DBMS) और SQL',
    en: 'Database Management Systems (DBMS) & SQL',
  ),
  summary: BilingualText(
    hi: 'RDBMS अवधारणाएँ, ER मॉडलिंग, DDL/DML/DCL/TCL कमांड, SELECT/JOIN/GROUP BY/Subqueries, नॉर्मलाइज़ेशन (1NF–3NF), ACID गुण और इंडेक्सिंग का संपूर्ण व्यावहारिक अध्ययन।',
    en: 'Complete textbook coverage of RDBMS concepts, ER modeling, DDL/DML/DCL/TCL commands, SELECT/JOIN/GROUP BY/subqueries, normalization (1NF–3NF), ACID properties, and indexing.',
  ),
  introduction: BilingualText(
    hi: 'आधुनिक बैंकिंग, ई-कॉमर्स, अस्पताल प्रबंधन और कॉलेज ERP जैसी हर डिजिटल प्रणाली की नींव डेटाबेस मैनेजमेंट सिस्टम (DBMS) है। पारंपरिक फ़ाइल सिस्टम में डेटा दोहराव (Redundancy), असंगति (Inconsistency) और सुरक्षा की कमी जैसी गंभीर समस्याएँ होती हैं। रिलेशनल DBMS (RDBMS) और स्ट्रक्चर्ड क्वेरी लैंग्वेज (SQL) हमें डेटा को टेबल्स, संबंधों (Relationships) और नियमों (Constraints) के माध्यम से सटीक, सुरक्षित और तेज़ ढंग से प्रबंधित करने की शक्ति देते हैं। इस अध्याय में आप ER डायग्राम बनाने से लेकर जटिल SQL JOIN, Subquery, Normalization, ACID ट्रांज़ैक्शन और Indexing तक का उद्योग-स्तरीय ज्ञान प्राप्त करेंगे।',
    en: 'A Database Management System (DBMS) forms the backbone of every modern digital platform, from core banking and e-commerce to hospital information systems and college ERPs. Traditional flat-file storage suffers from data redundancy, update anomalies, weak concurrency control, and poor security. Relational DBMS (RDBMS) powered by Structured Query Language (SQL) organizes data into related tables governed by strict integrity constraints, enabling fast, accurate, and secure data management. In this chapter, you will master ER modeling, SQL command families (DDL/DML/DCL/TCL), advanced querying with JOINs and subqueries, normalization up to 3NF, ACID transactions, and indexing.',
    simpleHi: 'सोचिए अगर किसी बैंक या Amazon के लाखों ग्राहकों का डेटा अलग-अलग Excel फ़ाइलों में पड़ा हो — कितना बड़ा कन्फ़्यूज़न और गड़बड़ हो जाएगी! बस इसी समस्या को सुलझाने के लिए DBMS और SQL बने हैं। इस अध्याय में हम बिल्कुल आसान भाषा में समझेंगे कि असली कंपनियाँ अपना डेटा कैसे सजाती हैं — ER डायग्राम का ब्लूप्रिंट बनाने से लेकर SQL JOIN, Normalization (1NF–3NF), ACID ट्रांज़ैक्शन और तेज़ Indexing तक, ताकि आप इंटरव्यू और असली प्रोजेक्ट दोनों में कॉन्फ़िडेंट रहें।',
    simpleEn: 'Imagine a bank or Amazon tracking millions of customers across scattered spreadsheets — one edit mismatch and chaos breaks loose. That is exactly why DBMS and SQL exist. In this chapter, we break down how real companies organize production data cleanly: from sketching ER blueprints and writing sharp SQL JOINs to mastering 3NF Normalization, ACID transactions, and Indexes without feeling overwhelmed.',
  ),
  durationMinutes: 150,
  notes: [
    NoteSection(
      id: 'adca_7_n1',
      tag: BilingualText(hi: 'मूल सिद्धांत', en: 'Core Concept'),
      heading: BilingualText(
        hi: '1. डेटा, सूचना, DBMS और फ़ाइल सिस्टम की सीमाएँ',
        en: '1. Data, Information, DBMS & Limitations of File Systems',
      ),
      content: BilingualText(
        hi: 'कच्चे तथ्यों और आँकड़ों को डेटा (Data) कहते हैं, जबकि प्रोसेस किए गए अर्थपूर्ण डेटा को सूचना (Information) कहा जाता है। DBMS एक ऐसा सॉफ्टवेयर पैकेज है (जैसे MySQL, PostgreSQL, Oracle, SQL Server) जो डेटाबेस को बनाने, संग्रहित करने, अद्यतन करने, खोजने और सुरक्षित रखने का नियंत्रित वातावरण देता है। पारंपरिक फ़ाइल सिस्टम में एक ही छात्र का पता तीन अलग फ़ाइलों में होने से डेटा दोहराव और असंगति बढ़ती थी, जिसे DBMS केंद्रीयकृत नियंत्रण से समाप्त करता है।',
        en: 'Raw facts and figures are called data, whereas processed, meaningful data ready for decision-making is information. A DBMS (such as MySQL, PostgreSQL, Oracle, or Microsoft SQL Server) is system software that provides a controlled environment to create, store, retrieve, update, and secure structured databases. Unlike legacy file systems where storing the same student address in multiple files caused redundancy and update anomalies, a DBMS enforces centralized control and data independence.',
        simpleHi: 'बिखरे हुए नंबर जैसे "92, 85, 78" सिर्फ़ Data हैं, लेकिन जब वही बता दे कि "रोहित के औसत 85% आए", तो वह काम की Information बन जाती है। DBMS (जैसे MySQL या PostgreSQL) डेटा का स्मार्ट मैनेजर है — यह सब कुछ एक ही सुरक्षित जगह पर रखता है। पुराने फ़ाइल सिस्टम में एक छात्र का पता बदलना हो तो तीन अलग फ़ाइलें ठीक करनी पड़ती थीं; DBMS में एक जगह बदलो और हर जगह तुरंत सही!',
        simpleEn: 'Loose numbers like "92, 85, 78" are raw Data; knowing "Rohit averaged 85%" is useful Information. A DBMS (like MySQL or PostgreSQL) acts like a smart central librarian for your records. In old file folders, changing one student\'s address meant editing three separate files and hoping none got missed — a DBMS updates it once and keeps every team in sync.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'डेटा रिडंडेंसी (दोहराव) और डेटा इनकंसिस्टेंसी (असंगति) में भारी कमी।',
          en: 'Eliminates uncontrolled data redundancy and inconsistency across departments.',
        ),
        BilingualText(
          hi: 'डेटा इंडिपेंडेंस: लॉजिकल स्कीमा बदलने पर एप्लिकेशन कोड नहीं टूटता।',
          en: 'Data independence separates physical storage from logical application views.',
        ),
        BilingualText(
          hi: 'मल्टी-यूज़र कॉनकरेंसी और रोल-आधारित सुरक्षा (RBAC)।',
          en: 'Supports multi-user concurrency control and role-based access security.',
        ),
      ],
      advantages: [
        BilingualText(hi: 'सेंट्रलाइज़्ड बैकअप और रिकवरी सुविधा।', en: 'Centralized backup, point-in-time recovery, and audit logging.'),
        BilingualText(hi: 'इंटीग्रिटी कंसट्रेंट्स द्वारा सटीक डेटा।', en: 'High accuracy enforced via declarative integrity constraints.'),
      ],
      disadvantages: [
        BilingualText(hi: 'प्रारंभिक सेटअप, लाइसेंस और हार्डवेयर लागत अधिक।', en: 'Higher initial setup, licensing, RAM, and DBA maintenance costs.'),
        BilingualText(hi: 'छोटे स्थिर डेटासेट के लिए ओवरहेड बढ़ जाता है।', en: 'Adds unnecessary overhead for tiny static datasets or simple scripts.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n2',
      tag: BilingualText(hi: 'RDBMS संरचना', en: 'RDBMS Model'),
      heading: BilingualText(
        hi: '2. RDBMS अवधारणाएँ और कुंजियाँ (Keys)',
        en: '2. RDBMS Architecture & Relational Keys',
      ),
      content: BilingualText(
        hi: 'रिलेशनल मॉडल (E.F. Codd, 1970) डेटा को द्वि-आयामी टेबल्स (Relations) में प्रस्तुत करता है। प्रत्येक पंक्ति को टपल (Tuple/Record) और प्रत्येक स्तंभ को एट्रीब्यूट (Attribute/Field) कहते हैं। कुल स्तंभों की संख्या Degree और कुल पंक्तियों की संख्या Cardinality कहलाती है। रिकॉर्ड को विशिष्ट रूप से पहचानने और दो टेबल्स को जोड़ने के लिए विभिन्न कुंजियाँ (Keys) प्रयुक्त होती हैं।',
        en: 'Proposed by E.F. Codd in 1970, the relational model organizes data into two-dimensional tables called relations. Each row is a tuple (record), each column is an attribute (field), the column count is the degree, and the row count is the cardinality. Relational keys uniquely identify tuples and establish reliable links between separate tables.',
        simpleHi: 'RDBMS को बस स्मार्ट और आपस में जुड़ी हुई Excel शीट्स की तरह समझें। यहाँ Row को Tuple और Column को Attribute कहते हैं — कॉलम की गिनती Degree और रो की गिनती Cardinality होती है। और Keys? जैसे हर छात्र का Roll Number उसे बाकी क्लास से अलग पहचानता है, वैसे ही Primary Key हर रिकॉर्ड की यूनीक पहचान होती है, और Foreign Key दो अलग टेबल्स के बीच का पुल (Bridge) बनती है।',
        simpleEn: 'Think of RDBMS as supercharged, connected tables. Developers call a row a Tuple and a column an Attribute — column count is Degree and row count is Cardinality. Keys are what hold the system together: a Primary Key acts like a unique Roll Number so no two rows collide, and a Foreign Key acts as the bridge linking one table cleanly to another.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Super Key: एक या अधिक कॉलम का वह समूह जो पंक्ति को विशिष्ट रूप से पहचाने।',
          en: 'Super Key: Any set of one or more attributes that uniquely identifies a tuple.',
        ),
        BilingualText(
          hi: 'Candidate Key: न्यूनतम (Minimal) Super Key; कोई अनावश्यक कॉलम नहीं।',
          en: 'Candidate Key: A minimal super key with no redundant attributes.',
        ),
        BilingualText(
          hi: 'Primary Key: चुना गया विशिष्ट पहचानकर्ता जो NULL और Duplicate नहीं हो सकता।',
          en: 'Primary Key: The chosen candidate key; strictly UNIQUE and NOT NULL.',
        ),
        BilingualText(
          hi: 'Foreign Key: वह कॉलम जो किसी अन्य टेबल की Primary/Unique Key को संदर्भित करता है।',
          en: 'Foreign Key: An attribute referencing the Primary/Unique Key of another table to maintain referential integrity.',
        ),
        BilingualText(
          hi: 'Composite Key: दो या अधिक कॉलम को मिलाकर बनी Primary Key (जैसे order_id + product_id)।',
          en: 'Composite Key: A primary key composed of two or more columns (e.g., order_id + product_id).',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_7_n3',
      tag: BilingualText(hi: 'डेटाबेस डिज़ाइन', en: 'Design'),
      heading: BilingualText(
        hi: '3. ER मॉडलिंग (Entity-Relationship Modeling)',
        en: '3. ER Modeling & Cardinality Mapping',
      ),
      content: BilingualText(
        hi: 'डेटाबेस को SQL में बनाने से पहले उसका ब्लूप्रिंट Entity-Relationship (ER) डायग्राम के रूप में तैयार किया जाता है। इसमें Entity (आयत - जैसे Student, Course), Attribute (अंडाकार - जैसे roll_no, name), Primary Key (रेखांकित नाम) और Relationship (डायमंड - जैसे Enrolls) दर्शाए जाते हैं। Cardinality यह तय करती है कि एक एंटिटी के रिकॉर्ड दूसरी एंटिटी के कितने रिकॉर्ड से जुड़ सकते हैं: 1:1, 1:N, या M:N।',
        en: 'Before writing CREATE TABLE statements, database architects design a visual blueprint called an Entity-Relationship (ER) diagram. Rectangles represent entities (Student, Course), ovals denote attributes (roll_no, name), underlined attributes mark primary keys, and diamonds express relationships (Enrolls). Cardinality defines numeric association rules: One-to-One (1:1), One-to-Many (1:N), and Many-to-Many (M:N).',
        simpleHi: 'घर बनाने से पहले नक्शा बनाते हैं, ठीक वैसे ही SQL टेबल लिखने से पहले ER Diagram बनता है! Rectangle असली चीज़ें (Student, Course) दिखाता है, Oval उनकी जानकारी (नाम, ईमेल), और Diamond उनके बीच का रिश्ता। Cardinality बस यह गिनती है कि किसका किससे कितना नाता है — एक विभाग में कई कर्मचारी (1:N), या एक छात्र कई कोर्स ले सकता है और एक कोर्स में कई छात्र (M:N)।',
        simpleEn: 'Just like architects draw a floor plan before pouring concrete, database pros sketch an ER Diagram before writing SQL. Rectangles show real-world things (Student, Course), ovals show their details (name, email), and diamonds show how they connect. Cardinality simply defines the "how many" rule — like one department having many employees (1:N) or students enrolling in many courses and vice versa (M:N).',
      ),
      keyPoints: [
        BilingualText(hi: '1:1 उदाहरण: प्रत्येक कर्मचारी के लिए एक ही पार्किंग स्लॉट।', en: '1:1 example: One employee assigned one dedicated access badge.'),
        BilingualText(hi: '1:N उदाहरण: एक विभाग (Department) में अनेक कर्मचारी (Employees)।', en: '1:N example: One department contains many employees.'),
        BilingualText(hi: 'M:N उदाहरण: छात्र और कोर्स — इसे Junction Table (Enrollments) से हल किया जाता है।', en: 'M:N example: Students and courses — resolved physically via a junction table (Enrollments).'),
      ],
      example: BilingualText(
        hi: 'Weak Entity (जैसे Dependent) के पास अपनी स्वतंत्र Primary Key नहीं होती और वह दोहरे आयत से दर्शाई जाती है।',
        en: 'A weak entity (such as Employee Dependents) lacks its own primary key and depends on an owner entity, drawn with a double rectangle.',
      ),
    ),
    NoteSection(
      id: 'adca_7_n4',
      tag: BilingualText(hi: 'SQL परिवार', en: 'SQL Families'),
      heading: BilingualText(
        hi: '4. SQL कमांड श्रेणियाँ: DDL, DML, DQL, DCL और TCL',
        en: '4. SQL Sub-Languages: DDL, DML, DQL, DCL & TCL',
      ),
      content: BilingualText(
        hi: 'SQL (Structured Query Language) एक डिक्लेरेटिव भाषा है जिसे पाँच मुख्य उप-भाषाओं में बाँटा गया है। आप बताते हैं कि "क्या" चाहिए, डेटाबेस इंजन तय करता है कि उसे "कैसे" प्राप्त करना है। सही श्रेणी की समझ साक्षात्कार और दैनिक एडमिनिस्ट्रेशन दोनों में अत्यंत आवश्यक है।',
        en: 'SQL is a declarative relational language organized into five sub-languages. Developers specify what result they need while the query optimizer determines how to fetch it efficiently. Knowing each command family is essential for exams, interviews, and production database administration.',
        simpleHi: 'SQL की सबसे अच्छी बात यह है कि आपको डेटाबेस से बस इतना कहना है कि "मुझे क्या चाहिए" — अंदरूनी रास्ता वह खुद ढूँढ लेता है! इसे पाँच आसान ग्रुप में बाँटकर याद रखिए: DDL (ढाँचा बनाना/हटाना), DML (डेटा डालना/बदलना), DQL (SELECT से सवाल पूछना), DCL (किसको कितनी इजाज़त देनी है), और TCL (बदलाव पक्का करें या वापस पलटें)।',
        simpleEn: 'The beauty of SQL is that you only tell the database what you want — its engine figures out how to grab it fastest. Memorize the five families by their job: DDL builds or drops table structure, DML inserts/edits/deletes rows, DQL queries with SELECT, DCL hands out permissions, and TCL saves or rolls back transactions.',
      ),
      keyPoints: [
        BilingualText(hi: 'DDL (Definition): CREATE, ALTER, DROP, TRUNCATE, RENAME — स्कीमा बदलता है (Auto-commit)।', en: 'DDL (Definition): CREATE, ALTER, DROP, TRUNCATE, RENAME — modifies structure (typically auto-committed).'),
        BilingualText(hi: 'DML (Manipulation): INSERT, UPDATE, DELETE — पंक्तियाँ बदलता है (Rollback संभव)।', en: 'DML (Manipulation): INSERT, UPDATE, DELETE — modifies row data (rollbackable inside transactions).'),
        BilingualText(hi: 'DQL (Query): SELECT — डेटा पढ़ने व विश्लेषण हेतु।', en: 'DQL (Query): SELECT — retrieves and analyzes stored records.'),
        BilingualText(hi: 'DCL (Control): GRANT, REVOKE — यूज़र अनुमतियाँ नियंत्रित करता है।', en: 'DCL (Control): GRANT, REVOKE — manages user access privileges.'),
        BilingualText(hi: 'TCL (Transaction): COMMIT, ROLLBACK, SAVEPOINT — ट्रांज़ैक्शन नियंत्रण।', en: 'TCL (Transaction): COMMIT, ROLLBACK, SAVEPOINT — manages atomic transaction boundaries.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n5',
      tag: BilingualText(hi: 'टेबल निर्माण', en: 'DDL Lab'),
      heading: BilingualText(
        hi: '5. CREATE TABLE, डेटा टाइप और Constraints',
        en: '5. CREATE TABLE, Data Types & Integrity Constraints',
      ),
      content: BilingualText(
        hi: 'टेबल बनाते समय प्रत्येक कॉलम के लिए उपयुक्त डेटा टाइप (INT, DECIMAL, VARCHAR, CHAR, DATE, BOOLEAN) और नियम (Constraints) निर्धारित करना डेटा गुणवत्ता की पहली दीवार है। DECIMAL(10,2) वित्तीय राशियों के लिए सटीक है क्योंकि FLOAT में राउंडिंग त्रुटियाँ आ सकती हैं।',
        en: 'Selecting accurate data types (INT, DECIMAL, VARCHAR, CHAR, DATE, BOOLEAN) and declarative constraints during table creation is your first line of defense against corrupt data. Always prefer DECIMAL(10,2) for monetary amounts because floating-point types introduce rounding inaccuracies.',
        simpleHi: 'टेबल बनाते समय ही सही Data Type और Constraints लगा देना गेट पर चौकीदार खड़ा करने जैसा है — गलत डेटा अंदर घुस ही नहीं पाएगा! प्रो टिप: पैसों और फीस के लिए कभी FLOAT इस्तेमाल मत करिए, वरना दशमलव की राउंडिंग में 1 पैसे का फ़र्क़ आ सकता है; हमेशा DECIMAL(10,2) ही चुनिए।',
        simpleEn: 'Setting strict data types and constraints inside CREATE TABLE is like posting a bouncer at the door — junk data never gets in. Real-world pro tip: never store money or fees in FLOAT, because rounding quirks can quietly lose paise or cents; always use DECIMAL(10,2) for exact financial math.',
      ),
      codeSnippet: '''CREATE TABLE students (
  student_id INT PRIMARY KEY,
  full_name  VARCHAR(80) NOT NULL,
  email      VARCHAR(100) UNIQUE NOT NULL,
  course_id  INT,
  fee_paid   DECIMAL(10,2) DEFAULT 0.00 CHECK (fee_paid >= 0),
  joined_on  DATE NOT NULL,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
    ON DELETE SET NULL
);''',
      keyPoints: [
        BilingualText(hi: 'NOT NULL कॉलम में खाली (अज्ञात) मान स्वीकार नहीं करता।', en: 'NOT NULL rejects missing values during INSERT or UPDATE.'),
        BilingualText(hi: 'CHECK कंसट्रेंट व्यवसाय नियम लागू करता है, जैसे शुल्क >= 0।', en: 'CHECK enforces custom business predicates such as fee_paid >= 0.'),
        BilingualText(hi: 'ON DELETE CASCADE मूल पंक्ति हटते ही जुड़ी चाइल्ड पंक्तियाँ हटा देता है।', en: 'ON DELETE CASCADE automatically deletes dependent child rows when a parent row is removed.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n6',
      tag: BilingualText(hi: 'DML कार्य', en: 'DML Ops'),
      heading: BilingualText(
        hi: '6. INSERT, UPDATE, DELETE और सुरक्षित संपादन',
        en: '6. INSERT, UPDATE, DELETE & Safe Data Mutation',
      ),
      content: BilingualText(
        hi: 'डेटाबेस में नई पंक्तियाँ जोड़ने के लिए INSERT INTO, मौजूदा मान बदलने के लिए UPDATE और पंक्तियाँ हटाने के लिए DELETE FROM का उपयोग होता है। UPDATE या DELETE चलाते समय WHERE क्लॉज़ भूल जाना सबसे खतरनाक गलती है, क्योंकि इससे पूरी टेबल के सभी रिकॉर्ड प्रभावित हो सकते हैं।',
        en: 'Use INSERT INTO to add rows, UPDATE to modify existing records, and DELETE FROM to remove selected tuples. Omitting the WHERE clause in an UPDATE or DELETE statement is a classic production disaster that alters or wipes every row in the table.',
        simpleHi: 'डेटा डालना (INSERT), बदलना (UPDATE), और हटाना (DELETE) सुनने में आसान हैं — पर हर सीनियर डेवलपर एक डरावनी कहानी जानता है: UPDATE या DELETE में WHERE लिखना भूल जाना! बिना WHERE के पूरी टेबल की हर लाइन बदल या उड़ जाती है। इसलिए हमेशा पहले वही WHERE लगाकर SELECT से चेक करें, फिर सुरक्षित Transaction में बदलाव करें।',
        simpleEn: 'INSERT, UPDATE, and DELETE look simple — until someone forgets the WHERE clause and wipes an entire live table! Every seasoned engineer lives by one golden habit: run a SELECT with that exact WHERE clause first to inspect the rows you are about to touch, and wrap risky edits in a transaction so you can ROLLBACK if anything looks off.',
      ),
      codeSnippet: '''INSERT INTO students (student_id, full_name, email, course_id, fee_paid, joined_on)
VALUES (101, 'Aarav Sharma', 'aarav@example.edu', 3, 15000.00, '2026-07-10');

UPDATE students
SET fee_paid = fee_paid + 5000.00
WHERE student_id = 101;

DELETE FROM students
WHERE student_id = 101;''',
      steps: [
        BilingualText(hi: 'पहले उसी WHERE शर्त के साथ SELECT चलाकर प्रभावित पंक्तियों की पुष्टि करें।', en: 'Run a SELECT query with the exact same WHERE condition first to verify target rows.'),
        BilingualText(hi: 'प्रोडक्शन डेटा बदलते समय BEGIN/START TRANSACTION के भीतर काम करें।', en: 'Wrap risky changes inside BEGIN / START TRANSACTION so you can ROLLBACK if needed.'),
        BilingualText(hi: 'आउटपुट में प्रभावित पंक्तियों की संख्या जाँचकर ही COMMIT करें।', en: 'Confirm affected row count before issuing COMMIT.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n7',
      tag: BilingualText(hi: 'क्वेरी इंजन', en: 'Querying'),
      heading: BilingualText(
        hi: '7. SELECT, WHERE, DISTINCT और ORDER BY',
        en: '7. SELECT, WHERE, DISTINCT & ORDER BY',
      ),
      content: BilingualText(
        hi: 'SELECT कथन SQL का सबसे अधिक उपयोग होने वाला भाग है। WHERE पंक्तियों को फ़िल्टर करता है (AND, OR, NOT, BETWEEN, IN, LIKE, IS NULL के साथ), DISTINCT डुप्लिकेट परिणाम हटाता है, और ORDER BY आउटपुट को आरोही (ASC) या अवरोही (DESC) क्रम में सजाता है। ध्यान रहे कि NULL की तुलना = NULL से नहीं बल्कि IS NULL से की जाती है।',
        en: 'SELECT is the workhorse of SQL analytics. WHERE filters rows using logical and pattern operators (AND, OR, NOT, BETWEEN, IN, LIKE, IS NULL), DISTINCT eliminates duplicate result tuples, and ORDER BY sorts rows ascending (ASC) or descending (DESC). Remember to test missing values with IS NULL rather than = NULL.',
        simpleHi: 'डेली जॉब में आपका 80% काम SELECT के आसपास घूमता है। WHERE से काम की लाइनें छानिए, DISTINCT से दोहराव हटाइए, और ORDER BY से लिस्ट को ऊपर-नीचे सजाइए। बस एक कॉमन ट्रिक याद रखिए जो इंटरव्यू में खूब पूछी जाती है: SQL में खाली (NULL) वैल्यू का मतलब "अज्ञात" होता है, इसलिए = NULL नहीं चलता — हमेशा IS NULL लिखिए।',
        simpleEn: 'About 80% of daily SQL work revolves around SELECT. Use WHERE to filter what you care about, DISTINCT to drop duplicates, and ORDER BY to sort results neatly. One classic interview catch: NULL means "unknown," not zero or blank text, so = NULL will fail — always test missing values using IS NULL.',
      ),
      codeSnippet: '''SELECT DISTINCT full_name, fee_paid
FROM students
WHERE course_id IN (1, 3)
  AND full_name LIKE 'A%'
  AND email IS NOT NULL
ORDER BY fee_paid DESC
LIMIT 10;''',
      keyPoints: [
        BilingualText(hi: 'LIKE में % शून्य या अधिक अक्षरों और _ ठीक एक अक्षर का प्रतिनिधित्व करता है।', en: 'In LIKE patterns, % matches zero or more characters and _ matches exactly one character.'),
        BilingualText(hi: 'BETWEEN सीमा मानों सहित (inclusive) रेंज जाँचता है।', en: 'BETWEEN performs an inclusive range filter on numbers or dates.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n8',
      tag: BilingualText(hi: 'एग्रीगेशन', en: 'Analytics'),
      heading: BilingualText(
        hi: '8. Aggregate फ़ंक्शन, GROUP BY और HAVING',
        en: '8. Aggregate Functions, GROUP BY & HAVING',
      ),
      content: BilingualText(
        hi: 'रिपोर्टिंग के लिए SQL पाँच प्रमुख एग्रीगेट फ़ंक्शन देता है: COUNT(), SUM(), AVG(), MIN() और MAX()। GROUP BY समान मान वाली पंक्तियों को समूह में बाँटता है ताकि प्रत्येक विभाग या कोर्स का कुल/औसत निकल सके। WHERE समूह बनने से पहले पंक्तियाँ फ़िल्टर करता है, जबकि HAVING समूह बनने के बाद एग्रीगेट परिणाम फ़िल्टर करता है।',
        en: 'SQL summarizes large datasets through five core aggregate functions: COUNT(), SUM(), AVG(), MIN(), and MAX(). GROUP BY partitions tuples into buckets so summaries are computed per category. Crucially, WHERE filters individual rows before grouping, whereas HAVING filters grouped summaries after aggregation.',
        simpleHi: 'जब बॉस कहे "हर कोर्स की कुल फीस और छात्र संख्या निकालो", तो GROUP BY और Aggregate फ़ंक्शन (COUNT, SUM, AVG, MIN, MAX) आपके सबसे बड़े दोस्त बनते हैं। और WHERE बनाम HAVING का फ़र्क़ बिल्कुल सीधा है: ग्रुप बनने से पहले एक-एक रो छाननी हो तो WHERE, और ग्रुप बनने के बाद टोटल/काउंट पर शर्त लगानी हो तो HAVING!',
        simpleEn: 'Whenever your manager asks for "total revenue and headcount per course," GROUP BY paired with COUNT, SUM, AVG, MIN, and MAX saves the day. And here is the effortless way to separate WHERE vs HAVING: WHERE filters raw rows before they enter buckets; HAVING filters the finished bucket totals afterward.',
      ),
      codeSnippet: '''SELECT course_id,
       COUNT(*) AS total_students,
       SUM(fee_paid) AS revenue,
       AVG(fee_paid) AS avg_fee
FROM students
WHERE joined_on >= '2026-01-01'
GROUP BY course_id
HAVING COUNT(*) >= 5
ORDER BY revenue DESC;''',
      keyPoints: [
        BilingualText(hi: 'COUNT(*) सभी पंक्तियाँ गिनता है, जबकि COUNT(col) NULL मान छोड़ देता है।', en: 'COUNT(*) counts all rows, whereas COUNT(column) ignores NULL entries.'),
        BilingualText(hi: 'SELECT में आने वाला प्रत्येक नॉन-एग्रीगेट कॉलम GROUP BY में होना अनिवार्य है।', en: 'Every non-aggregated column in the SELECT list must appear in GROUP BY.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n9',
      tag: BilingualText(hi: 'टेबल संबंध', en: 'SQL JOINs'),
      heading: BilingualText(
        hi: '9. SQL JOINs: INNER, LEFT, RIGHT, FULL और SELF JOIN',
        en: '9. SQL JOINs: INNER, LEFT, RIGHT, FULL & SELF JOIN',
      ),
      content: BilingualText(
        hi: 'नॉर्मलाइज़्ड डेटाबेस में जानकारी कई टेबल्स में बँटी रहती है, जिन्हें रिपोर्ट बनाते समय JOIN की सहायता से जोड़ा जाता है। INNER JOIN केवल मेल खाने वाली पंक्तियाँ लाता है। LEFT JOIN बाएँ टेबल की सभी पंक्तियाँ रखता है और मेल न मिलने पर दाएँ कॉलम NULL भरता है। SELF JOIN एक ही टेबल को दो अलग एलियास से जोड़ता है (जैसे कर्मचारी और उसका मैनेजर)।',
        en: 'Normalized schemas split entities across separate tables that are recombined during reporting via JOINs. INNER JOIN returns only matching pairs. LEFT JOIN preserves every row from the left table and fills unmatched right columns with NULLs. SELF JOIN joins a table to itself using distinct aliases, such as matching employees with their managers.',
        simpleHi: 'असल डेटाबेस में एक ही टेबल में सब कुछ नहीं ठूँसते — छात्रों की डिटेल एक टेबल में और कोर्स की दूसरी में रहती है। रिपोर्ट निकालते वक्त JOIN उन्हें फिर से जोड़ देता है! INNER JOIN सिर्फ़ दोनों तरफ़ मैच होने वाले रिकॉर्ड लाता है। LEFT JOIN बाएँ टेबल का एक भी रिकॉर्ड नहीं छोड़ता (मैच न हो तो NULL दिखा देगा)। और SELF JOIN तो कमाल की ट्रिक है — एक ही कर्मचारी टेबल को दो नाम देकर बॉस और स्टाफ़ की जोड़ी निकालना!',
        simpleEn: 'Real databases split data into neat tables — students here, courses there — and JOIN stitches them back together when you need a report. INNER JOIN keeps only rows that match on both sides. LEFT JOIN keeps every single row from the left table even if the right side comes back NULL. And SELF JOIN compares a table to itself with two aliases, like pairing each employee with their manager.',
      ),
      codeSnippet: '''SELECT s.full_name, c.course_name
FROM students s
LEFT JOIN courses c ON s.course_id = c.course_id;

-- Self Join example: Employee & Manager
SELECT e.emp_name AS employee, m.emp_name AS manager
FROM employees e
LEFT JOIN employees m ON e.manager_id = m.emp_id;''',
      keyPoints: [
        BilingualText(hi: 'ON शर्त के बिना CROSS JOIN कार्टेशियन गुणनफल (m × n पंक्तियाँ) देता है।', en: 'Omitting a join predicate produces a Cartesian product (m × n rows) via CROSS JOIN.'),
        BilingualText(hi: 'MySQL में FULL OUTER JOIN के लिए LEFT JOIN और RIGHT JOIN को UNION से मिलाया जाता है।', en: 'Engines without native FULL OUTER JOIN (like MySQL) simulate it with LEFT JOIN UNION RIGHT JOIN.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n10',
      tag: BilingualText(hi: 'उन्नत क्वेरी', en: 'Subqueries'),
      heading: BilingualText(
        hi: '10. Subqueries, CTE और Views',
        en: '10. Subqueries, CTEs (WITH) & Views',
      ),
      content: BilingualText(
        hi: 'किसी एक SQL क्वेरी के भीतर लिखी दूसरी क्वेरी को Subquery (Nested Query) कहते हैं। आधुनिक SQL में पठनीयता बढ़ाने के लिए Common Table Expressions (WITH cte AS ...) उपयोग होते हैं। View एक वर्चुअल टेबल है जो केवल SQL क्वेरी की परिभाषा संग्रहित करती है और सुरक्षा (केवल चुनिंदा कॉलम दिखाना) व पुनः उपयोग में अत्यंत उपयोगी है।',
        en: 'A subquery is a query nested inside another SELECT, INSERT, UPDATE, or DELETE statement. Modern SQL favors Common Table Expressions (WITH cte AS ...) to break complex multi-step analytics into readable stages. A View is a saved virtual table storing only query logic, widely used for row/column security and simplified reporting.',
        simpleHi: 'जब एक सवाल का जवाब दूसरे सवाल की इनपुट बने — जैसे "उन छात्रों के नाम जो औसत फीस से ज़्यादा भरते हैं" — तो हम क्वेरी के अंदर क्वेरी (Subquery) लिखते हैं। बड़ी रिपोर्ट को साफ़-सुथरे स्टेप्स में पढ़ने के लिए आजकल CTE (WITH ... AS) बहुत पसंद किया जाता है। और View को समझें एक सेव किए हुए फ़िल्टर शॉर्टकट की तरह — डेटा की कॉपी नहीं बनाता, पर टीम को सिर्फ़ वही कॉलम दिखाता है जिनकी ज़रूरत है।',
        simpleEn: 'When one question feeds the next — like finding students paying above average — you nest a Subquery inside your main query. For messy multi-step analytics, CTEs (WITH ... AS) keep your SQL clean and readable like chapters of a story. And a View is simply a saved query shortcut: it stores no duplicate rows, just safe, reusable access to selected columns.',
      ),
      codeSnippet: '''-- Subquery: students paying above average fee
SELECT full_name, fee_paid
FROM students
WHERE fee_paid > (SELECT AVG(fee_paid) FROM students);

-- View for public directory without private email
CREATE VIEW v_course_enrollment AS
SELECT c.course_name, COUNT(s.student_id) AS enrolled
FROM courses c
LEFT JOIN students s ON c.course_id = s.course_id
GROUP BY c.course_name;''',
      keyPoints: [
        BilingualText(hi: 'Correlated Subquery बाहरी क्वेरी की प्रत्येक पंक्ति के लिए दोबारा चलती है।', en: 'A correlated subquery references outer columns and re-evaluates per outer row.'),
        BilingualText(hi: 'EXISTS ऑपरेटर बड़े डेटासेट में IN की तुलना में प्रायः अधिक तेज़ चलता है।', en: 'EXISTS short-circuits on the first match and handles NULLs more safely than NOT IN.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n11',
      tag: BilingualText(hi: 'नॉर्मलाइज़ेशन', en: 'Normal Forms'),
      heading: BilingualText(
        hi: '11. डेटाबेस नॉर्मलाइज़ेशन: 1NF, 2NF और 3NF',
        en: '11. Database Normalization: 1NF, 2NF & 3NF',
      ),
      content: BilingualText(
        hi: 'नॉर्मलाइज़ेशन एक व्यवस्थित प्रक्रिया है जिसमें बड़ी असंगठित टेबल्स को छोटे सुव्यवस्थित टेबल्स में बाँटा जाता है ताकि Insert, Update और Delete Anomalies समाप्त हों। प्रत्येक सामान्य रूप (Normal Form) पिछली शर्त को पूरा करते हुए नई डेटा शुद्धि शर्त जोड़ता है। अधिकांश व्यावसायिक OLTP सिस्टम 3NF तक नॉर्मलाइज़्ड होते हैं।',
        en: 'Normalization systematically decomposes large redundant tables into smaller, well-structured relations to eliminate insert, update, and delete anomalies. Each normal form builds on the rules of the previous level. Most production OLTP business databases target Third Normal Form (3NF).',
        simpleHi: 'Normalization को बस डेटा की अलमारी साफ़ करने की कला समझिए ताकि एक ही जानकारी दस जगह दोहराकर गड़बड़ न करे। इसका आसान मंत्र याद रखिए: 1NF में हर सेल में सिर्फ़ एक ही मान रखो (कॉमा लगाकर लिस्ट नहीं), 2NF में हर कॉलम पूरी Primary Key से जुड़ा हो, और 3NF में कोई नॉन-की कॉलम दूसरे नॉन-की कॉलम पर निर्भर न रहे। ज़्यादातर असली कंपनियाँ 3NF पर ही टिकती हैं!',
        simpleEn: 'Think of Normalization as decluttering your database so changing one fact never leaves stale copies behind. Remember this crisp rule of thumb: 1NF means one atomic value per cell (no comma-packed lists), 2NF means non-key columns depend on the entire composite key, and 3NF means no non-key column depends on another non-key column. Hit 3NF and most production OLTP systems are rock solid!',
      ),
      keyPoints: [
        BilingualText(hi: '1NF (First Normal Form): प्रत्येक सेल में परमाणु (Atomic/एकल) मान हो और कोई दोहराए जाने वाले कॉलम समूह न हों।', en: '1NF: Every cell holds a single atomic value with no repeating column groups or comma-separated lists.'),
        BilingualText(hi: '2NF: 1NF में हो और कोई आंशिक निर्भरता (Partial Dependency) न हो — नॉन-की कॉलम पूरी Composite Key पर निर्भर हों।', en: '2NF: Meets 1NF and removes partial dependencies so non-key columns depend on the whole composite primary key.'),
        BilingualText(hi: '3NF: 2NF में हो और कोई संक्रमणीय निर्भरता (Transitive Dependency) न हो — नॉन-की कॉलम दूसरे नॉन-की कॉलम पर निर्भर न हो।', en: '3NF: Meets 2NF and eliminates transitive dependencies (non-key attributes depend only on the key).'),
      ],
      example: BilingualText(
        hi: 'यदि student_id → dept_id और dept_id → dept_head हो, तो 3NF के लिए dept_id व dept_head को अलग departments टेबल में रखें।',
        en: 'If student_id -> dept_id and dept_id -> dept_head, move dept_id and dept_head into a separate departments table to achieve 3NF.',
      ),
    ),
    NoteSection(
      id: 'adca_7_n12',
      tag: BilingualText(hi: 'ट्रांज़ैक्शन व गति', en: 'ACID & Index'),
      heading: BilingualText(
        hi: '12. ACID गुण, ट्रांज़ैक्शन और इंडेक्सिंग',
        en: '12. ACID Properties, Transactions & Indexing',
      ),
      content: BilingualText(
        hi: 'बैंक ट्रांसफ़र में एक खाते से पैसा कटना और दूसरे में जुड़ना दोनों काम एक इकाई (Transaction) में होते हैं। विश्वसनीयता के लिए RDBMS चार ACID गुणों का पालन करता है। वहीं बड़े टेबल्स में तेज़ खोज के लिए B-Tree इंडेक्स बनाए जाते हैं जो किताब की अनुक्रमणिका (Index) की तरह Full Table Scan को रोकते हैं।',
        en: 'A bank transfer must debit one account and credit another as one indivisible transaction. Relational engines preserve reliability via four ACID guarantees. For read performance on millions of rows, B-Tree indexes work like a textbook index to locate records in logarithmic time without performing a full table scan.',
        simpleHi: 'सोचिए आप किसी को UPI भेज रहे हों — आपके खाते से पैसे कट जाएँ और सामने वाले को न मिलें, तो कैसा लगेगा! इसी से बचाने के लिए ACID होता है: पूरा काम एक साथ हो या बिल्कुल न हो (Atomicity), नियम न टूटें (Consistency), दो लोग एक-दूसरे का आधा काम न देखें (Isolation), और सेव होने के बाद बिजली जाए तब भी डेटा पक्का रहे (Durability)। वहीं Index मोटी किताब के पहले पन्ने वाली सूची जैसा है — हर पन्ना पलटने की बजाय सीधे सही रिकॉर्ड पर जंप!',
        simpleEn: 'Imagine sending a bank transfer where money leaves your account and vanishes before reaching your friend — nightmare! ACID prevents that: all-or-nothing execution (Atomicity), valid rules always (Consistency), parallel users never stepping on half-finished edits (Isolation), and committed data surviving crashes (Durability). Meanwhile, an Index works like the index at the back of a textbook so queries jump straight to the row instead of reading millions of lines.',
      ),
      keyPoints: [
        BilingualText(hi: 'Atomicity (परमाणुकता): या तो पूरा ट्रांज़ैक्शन सफल होगा या कुछ भी नहीं।', en: 'Atomicity: All-or-nothing execution; partial changes roll back completely.'),
        BilingualText(hi: 'Consistency (संगतता): हर ट्रांज़ैक्शन डेटाबेस को एक वैध अवस्था से दूसरी वैध अवस्था में लाता है।', en: 'Consistency: Transactions always leave constraints and invariants valid.'),
        BilingualText(hi: 'Isolation (पृथक्करण): एक साथ चलने वाले ट्रांज़ैक्शन एक-दूसरे का अधूरा डेटा नहीं बिगाड़ते।', en: 'Isolation: Concurrent transactions do not corrupt each other with uncommitted intermediate states.'),
        BilingualText(hi: 'Durability (स्थायित्व): COMMIT के बाद बिजली जाने पर भी डेटा सुरक्षित रहता है (Write-Ahead Log द्वारा)।', en: 'Durability: Committed changes survive crashes and power loss via write-ahead logs.'),
      ],
      advantages: [
        BilingualText(hi: 'इंडेक्स WHERE, JOIN और ORDER BY क्वेरी को कई गुना तेज़ बनाते हैं।', en: 'Indexes dramatically accelerate SELECT, JOIN, WHERE, and ORDER BY lookups.'),
      ],
      disadvantages: [
        BilingualText(hi: 'अधिक इंडेक्स से डिस्क स्पेस बढ़ता है और INSERT/UPDATE/DELETE थोड़ा धीमा होता है।', en: 'Too many indexes consume extra storage and slow down INSERT, UPDATE, and DELETE writes.'),
      ],
    ),
    NoteSection(
      id: 'adca_7_n13',
      tag: BilingualText(hi: 'सुरक्षा व प्रदर्शन', en: 'Security'),
      heading: BilingualText(
        hi: '13. DCL सुरक्षा, SQL Injection बचाव और बैकअप',
        en: '13. DCL Security, SQL Injection Prevention & Backups',
      ),
      content: BilingualText(
        hi: 'किसी भी संगठन में हर कर्मचारी को DELETE या DROP का अधिकार नहीं देना चाहिए; इसे Principle of Least Privilege कहते हैं। इसके अलावा वेब एप्लिकेशन में यूज़र इनपुट को सीधे SQL स्ट्रिंग में जोड़ने से SQL Injection हमला हो सकता है। इससे बचने के लिए हमेशा Parameterized Queries (Prepared Statements) और नियमित बैकअप रणनीति उपयोग करें।',
        en: 'Follow the Principle of Least Privilege using GRANT and REVOKE so reporting accounts cannot execute DROP or DELETE. Concatenating raw user input into SQL strings exposes applications to devastating SQL Injection attacks. Always use parameterized queries (prepared statements) and maintain tested automated backups.',
        simpleHi: 'ऑफिस के हर इंटर्न को तिजोरी की चाबी नहीं देते — डेटाबेस में यही नियम Principle of Least Privilege है (जितना काम, उतनी ही permission)। और वेबसाइट पर यूज़र का लिखा टेक्स्ट सीधे SQL में चिपका देना सबसे बड़ी सुरक्षा चूक है (SQL Injection — हैकर लॉगिन बायपास कर टेबल उड़ा सकता है!)। हमेशा Prepared Statements यूज़ करें और बैकअप सिर्फ़ लें नहीं, बीच-बीच में Restore करके भी टेस्ट करें।',
        simpleEn: 'You wouldn\'t hand every intern the master vault key — databases follow the same Least Privilege rule using GRANT and REVOKE. And never glue raw user text straight into SQL strings, or attackers can sneak in SQL Injection commands and dump or wipe your tables. Always use parameterized queries, and remember: an untested backup isn\'t really a backup until you verify a restore.',
      ),
      codeSnippet: '''GRANT SELECT, INSERT ON college_db.students TO 'clerk_user'@'localhost';
REVOKE DELETE ON college_db.students FROM 'clerk_user'@'localhost';

-- Safe parameterized query pattern (never concatenate user text!)
-- SELECT * FROM users WHERE email = ? AND status = ?;''',
      keyPoints: [
        BilingualText(hi: 'नियमित लॉजिकल बैकअप (mysqldump/pg_dump) को ऑफ़-साइट सुरक्षित रखें।', en: 'Schedule automated logical dumps (mysqldump/pg_dump) and store copies off-site.'),
        BilingualText(hi: 'बैकअप की Restore टेस्टिंग करना उतना ही ज़रूरी है जितना बैकअप लेना।', en: 'Regularly test backup restoration on a staging server; untested backups are risky.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'टपल (Tuple)', en: 'Tuple'),
      definition: BilingualText(hi: 'रिलेशनल टेबल की एक एकल पंक्ति (Row/Record) जो किसी एक वस्तु का पूरा विवरण रखती है।', en: 'A single horizontal row/record in a relational table representing one entity instance.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'कार्डिनैलिटी (Cardinality)', en: 'Cardinality'),
      definition: BilingualText(hi: 'किसी टेबल में कुल पंक्तियों (Rows) की संख्या, या ER मॉडल में दो एंटिटीज़ के बीच संबंध अनुपात (1:1, 1:N, M:N)।', en: 'Total number of rows in a table, or the relationship ratio (1:1, 1:N, M:N) between entities in an ER model.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डिग्री (Degree)', en: 'Degree'),
      definition: BilingualText(hi: 'किसी टेबल में उपस्थित कुल स्तंभों (Columns/Attributes) की संख्या।', en: 'Total number of columns (attributes) defined in a relation.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'स्कीमा (Schema)', en: 'Schema'),
      definition: BilingualText(hi: 'डेटाबेस की तार्किक संरचना — टेबल्स, कॉलम्स, डेटा टाइप और संबंधों का पूर्ण ब्लूप्रिंट।', en: 'The logical structural blueprint of a database including tables, columns, types, and constraints.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रेफ़रेंशियल इंटीग्रिटी', en: 'Referential Integrity'),
      definition: BilingualText(hi: 'यह नियम कि प्रत्येक Foreign Key मान या तो NULL हो या पैरेंट टेबल की वैध Primary Key में मौजूद हो।', en: 'Constraint ensuring every non-null Foreign Key value matches an existing Primary Key in the referenced table.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ट्रांज़िटिव डिपेंडेंसी', en: 'Transitive Dependency'),
      definition: BilingualText(hi: 'जब कोई नॉन-की कॉलम सीधे Primary Key पर न होकर किसी अन्य नॉन-की कॉलम पर निर्भर हो (A -> B -> C)।', en: 'An indirect functional dependency where a non-key attribute depends on another non-key attribute (A -> B -> C).'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'B-Tree इंडेक्स', en: 'B-Tree Index'),
      definition: BilingualText(hi: 'एक संतुलित ट्री डेटा संरचना जो SQL खोज, रेंज क्वेरी और सॉर्टिंग को O(log n) में तेज़ करती है।', en: 'A self-balancing tree structure enabling logarithmic-time equality, range, and sorted lookups.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डेटा अनॉमली (Anomaly)', en: 'Data Anomaly'),
      definition: BilingualText(hi: 'खराब डिज़ाइन या दोहराव के कारण डेटा जोड़ने (Insert), बदलने (Update) या हटाने (Delete) में उत्पन्न त्रुटि।', en: 'Inconsistency or unintended data loss triggered during insert, update, or delete operations on unnormalized tables.'),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'DELETE बनाम TRUNCATE बनाम DROP', en: 'DELETE vs TRUNCATE vs DROP'),
      headers: [
        BilingualText(hi: 'आधार', en: 'Criteria'),
        BilingualText(hi: 'DELETE', en: 'DELETE'),
        BilingualText(hi: 'TRUNCATE', en: 'TRUNCATE'),
        BilingualText(hi: 'DROP', en: 'DROP'),
      ],
      rows: [
        [
          BilingualText(hi: 'SQL श्रेणी', en: 'Command Type'),
          BilingualText(hi: 'DML', en: 'DML'),
          BilingualText(hi: 'DDL', en: 'DDL'),
          BilingualText(hi: 'DDL', en: 'DDL'),
        ],
        [
          BilingualText(hi: 'WHERE क्लॉज़', en: 'WHERE Clause'),
          BilingualText(hi: 'समर्थित', en: 'Supported'),
          BilingualText(hi: 'असमर्थित', en: 'Not supported'),
          BilingualText(hi: 'असमर्थित', en: 'Not supported'),
        ],
        [
          BilingualText(hi: 'टेबल संरचना', en: 'Table Structure'),
          BilingualText(hi: 'सुरक्षित रहती है', en: 'Remains intact'),
          BilingualText(hi: 'सुरक्षित रहती है', en: 'Remains intact'),
          BilingualText(hi: 'पूरी तरह हट जाती है', en: 'Completely removed'),
        ],
        [
          BilingualText(hi: 'Rollback व गति', en: 'Rollback & Speed'),
          BilingualText(hi: 'Rollback संभव, अपेक्षाकृत धीमा', en: 'Rollbackable, slower row-by-row'),
          BilingualText(hi: 'सामान्यतः Auto-commit, बहुत तेज़', en: 'Usually auto-committed, very fast'),
          BilingualText(hi: 'सामान्यतः Auto-commit, तत्काल', en: 'Usually auto-committed, instant'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'WHERE बनाम HAVING क्लॉज़', en: 'WHERE vs HAVING Clause'),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'WHERE', en: 'WHERE'),
        BilingualText(hi: 'HAVING', en: 'HAVING'),
      ],
      rows: [
        [
          BilingualText(hi: 'कब लागू होता है', en: 'Execution Stage'),
          BilingualText(hi: 'GROUP BY से पहले', en: 'Before GROUP BY'),
          BilingualText(hi: 'GROUP BY के बाद', en: 'After GROUP BY'),
        ],
        [
          BilingualText(hi: 'फ़िल्टर लक्ष्य', en: 'Filters On'),
          BilingualText(hi: 'व्यक्तिगत पंक्तियाँ (Rows)', en: 'Individual rows'),
          BilingualText(hi: 'समूह (Groups) और Aggregates', en: 'Aggregated groups'),
        ],
        [
          BilingualText(hi: 'SUM/COUNT अनुमति', en: 'Allows Aggregates'),
          BilingualText(hi: 'सीधे नहीं', en: 'No (except in subquery)'),
          BilingualText(hi: 'हाँ, मुख्य उपयोग', en: 'Yes, primary purpose'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'ER संबंध: छात्र–नामांकन–कोर्स (M:N समाधान)', en: 'ER Mapping: M:N Resolution via Junction Table'),
      ascii: '''+--------------+       1       +-------------------+       N       +--------------+
|   STUDENTS   |-------------->|    ENROLLMENTS    |<--------------|   COURSES    |
+--------------+               +-------------------+               +--------------+
| PK student_id|               | PK enroll_id      |               | PK course_id |
|    full_name |               | FK student_id     |               |    title     |
|    email     |               | FK course_id      |               |    fee       |
+--------------+               |    enroll_date    |               +--------------+
                               +-------------------+''',
      caption: BilingualText(
        hi: 'Many-to-Many संबंध को दो 1:N संबंधों में तोड़ने के लिए ENROLLMENTS जंक्शन टेबल का उपयोग होता है।',
        en: 'A Many-to-Many relationship is physically decomposed into two 1:N relationships using the ENROLLMENTS junction table.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'SQL SELECT लॉजिकल निष्पादन क्रम', en: 'Logical Execution Order of a SQL SELECT Query'),
      ascii: '''[1] FROM / JOIN   -->  [2] WHERE       -->  [3] GROUP BY
        |                                          |
        v                                          v
[6] ORDER BY      <--  [5] SELECT      <--  [4] HAVING
        |
        v
[7] LIMIT / OFFSET''',
      caption: BilingualText(
        hi: 'हम SELECT पहले लिखते हैं, लेकिन डेटाबेस इंजन उसे FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY → LIMIT क्रम में चलाता है।',
        en: 'Although written first, SELECT is evaluated after FROM/JOIN, WHERE, GROUP BY, and HAVING — explaining why column aliases cannot be used in WHERE.',
      ),
    ),
  ],
  summaryPoints: [
    BilingualText(hi: 'RDBMS डेटा को टेबल्स, Primary Key और Foreign Key से जोड़कर Redundancy समाप्त करता है।', en: 'RDBMS eliminates uncontrolled redundancy by linking structured tables via Primary and Foreign Keys.'),
    BilingualText(hi: 'SQL पाँच श्रेणियों में बँटा है: DDL, DML, DQL, DCL और TCL।', en: 'SQL commands fall into five distinct sub-languages: DDL, DML, DQL, DCL, and TCL.'),
    BilingualText(hi: 'WHERE व्यक्तिगत पंक्तियाँ और HAVING समूहीकृत Aggregate परिणाम फ़िल्टर करता है।', en: 'WHERE filters individual rows before grouping; HAVING filters grouped aggregate results.'),
    BilingualText(hi: 'INNER, LEFT, RIGHT और SELF JOIN अलग-अलग रिपोर्टिंग आवश्यकताओं को पूरा करते हैं।', en: 'INNER, LEFT, RIGHT, and SELF JOINs reconstruct normalized relationships for analytics.'),
    BilingualText(hi: '1NF (Atomic), 2NF (No Partial Dependency), और 3NF (No Transitive Dependency) अनॉमली रोकते हैं।', en: '1NF (atomic cells), 2NF (no partial dependency), and 3NF (no transitive dependency) prevent anomalies.'),
    BilingualText(hi: 'ACID गुण डेटाबेस ट्रांज़ैक्शन को विश्वसनीय, सुसंगत और क्रैश-सुरक्षित बनाते हैं।', en: 'ACID properties keep multi-step transactions reliable, consistent, isolated, and durable.'),
    BilingualText(hi: 'B-Tree इंडेक्स पढ़ना तेज़ करते हैं पर लिखने पर थोड़ा ओवरहेड जोड़ते हैं।', en: 'B-Tree indexes speed up read queries at the cost of extra disk space and minor write overhead.'),
    BilingualText(hi: 'SQL Injection से बचने के लिए हमेशा Parameterized Queries का प्रयोग करें।', en: 'Always prevent SQL Injection by using parameterized queries and least-privilege DB users.'),
  ],
  shortcuts: [
    'DDL (Auto-commit): CREATE, ALTER, DROP, TRUNCATE, RENAME',
    'DML (Rollbackable): INSERT, UPDATE, DELETE',
    'DQL: SELECT | DCL: GRANT, REVOKE | TCL: COMMIT, ROLLBACK, SAVEPOINT',
    'SQL Execution Order: FROM -> WHERE -> GROUP BY -> HAVING -> SELECT -> ORDER BY -> LIMIT',
    'Wildcards in LIKE: % (0 or more chars), _ (single char)',
    'NULL check syntax: IS NULL / IS NOT NULL (never = NULL)',
    'MySQL CLI: SHOW DATABASES; | USE db_name; | SHOW TABLES; | DESC table_name;',
    'MySQL Explain Query Plan: EXPLAIN SELECT ...;',
    'PostgreSQL CLI: \\l (list DBs), \\dt (list tables), \\d tbl (describe table)',
  ],
  practicals: [
    PracticalTask(
      id: 'adca_7_p1',
      title: BilingualText(hi: 'छात्र शुल्क और कोर्स प्रबंधन डेटाबेस बनाना', en: 'Build a Student Fee & Course Management Database'),
      objective: BilingualText(hi: 'SQLite या MySQL में नॉर्मलाइज़्ड 3NF टेबल्स, Constraints और JOIN रिपोर्ट तैयार करना।', en: 'Design 3NF tables with Foreign Keys, CHECK constraints, and JOIN analytics queries in MySQL or SQLite.'),
      toolName: 'MySQL Workbench / DB Browser for SQLite',
      duration: '45 min',
      steps: [
        BilingualText(hi: 'courses, students और payments नाम की तीन टेबल्स उचित Primary/Foreign Keys के साथ बनाएँ।', en: 'Create three tables: courses, students, and payments with PK, FK, UNIQUE, and CHECK constraints.'),
        BilingualText(hi: 'प्रत्येक टेबल में कम से कम 5–10 सार्थक रिकॉर्ड INSERT करें।', en: 'Insert at least 5 courses, 10 students, and 12 payment records covering partial and full fees.'),
        BilingualText(hi: 'LEFT JOIN का उपयोग कर हर छात्र का कुल जमा शुल्क और बकाया राशि निकालें।', en: 'Write a LEFT JOIN + GROUP BY query displaying each student\'s total paid fee and pending balance.'),
        BilingualText(hi: 'HAVING का प्रयोग कर केवल उन कोर्स की सूची निकालें जिनमें 2 से अधिक छात्र नामांकित हैं।', en: 'Filter courses having more than 2 enrolled students using HAVING COUNT(*) > 2.'),
      ],
      expectedOutput: BilingualText(
        hi: 'त्रुटि-रहित स्कीमा और सटीक छात्र-वार बकाया व कोर्स-वार राजस्व रिपोर्ट।',
        en: 'Zero-error normalized SQL script plus accurate pending-fee and course-wise revenue query outputs.',
      ),
    ),
    PracticalTask(
      id: 'adca_7_p2',
      title: BilingualText(hi: 'ट्रांज़ैक्शन (COMMIT/ROLLBACK) और इंडेक्स परफॉर्मेंस लैब', en: 'Transactions (COMMIT/ROLLBACK) & Index Performance Lab'),
      objective: BilingualText(hi: 'बैंक ट्रांसफ़र ट्रांज़ैक्शन का परीक्षण करना और EXPLAIN द्वारा इंडेक्स का प्रभाव देखना।', en: 'Verify ACID rollback safety on account transfers and compare query plans before and after indexing.'),
      toolName: 'MySQL / PostgreSQL CLI',
      duration: '35 min',
      steps: [
        BilingualText(hi: 'accounts टेबल बनाकर दो खाते 10,000 और 5,000 रुपये से जोड़ें।', en: 'Create an accounts table with two balances: 10000 and 5000.'),
        BilingualText(hi: 'START TRANSACTION के बाद 2,000 डेबिट करें और ROLLBACK चलाकर पुष्टि करें कि बैलेंस नहीं बदला।', en: 'Start a transaction, debit 2000 from account A, execute ROLLBACK, and verify original balances remain intact.'),
        BilingualText(hi: 'एक ईमेल कॉलम पर EXPLAIN चलाएँ, फिर CREATE INDEX बनाएँ और दोबारा EXPLAIN की तुलना करें।', en: 'Run EXPLAIN on a WHERE email search before and after creating a B-Tree index to observe reduced scanned rows.'),
      ],
      expectedOutput: BilingualText(
        hi: 'ROLLBACK से सुरक्षित बैलेंस और इंडेक्स के बाद तेज़ क्वेरी प्लान का स्क्रीनशॉट/लॉग।',
        en: 'Verified atomic rollback behavior and documented EXPLAIN plan showing index seek instead of full table scan.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr7',
      title: BilingualText(hi: 'कंप्यूटर संस्थान ERP डेटाबेस डिज़ाइन और रिपोर्टिंग सूट', en: 'Training Institute ERP Database Design & Reporting Suite'),
      summary: BilingualText(
        hi: 'एक पूर्ण 3NF ER मॉडल, DDL स्कीमा, Views, 15 एनालिटिकल SQL क्वेरीज़ और बैकअप स्क्रिप्ट तैयार करें।',
        en: 'Architect a complete 3NF relational database with ER diagram, DDL schema, reporting views, 15 analytical SQL queries, and backup script.',
      ),
      difficulty: 'Advanced',
      estimatedHours: '6 Hours',
      technologies: ['MySQL / PostgreSQL', 'SQL', 'ER Modeling', 'Normalization (3NF)'],
      deliverables: [
        BilingualText(hi: 'ER डायग्राम (कम से कम 6 एंटिटीज़ और स्पष्ट कार्डिनैलिटी)।', en: 'ER diagram covering at least 6 normalized entities with explicit cardinalities.'),
        BilingualText(hi: 'schema.sql और seed_data.sql (कम से कम 50 कुल पंक्तियाँ)।', en: 'Executable schema.sql and seed_data.sql with realistic multi-table sample data.'),
        BilingualText(hi: 'reports.sql (JOIN, Subquery, CTE, GROUP BY/HAVING और 2 Views)।', en: 'reports.sql featuring 15 business queries (JOINs, CTEs, subqueries, HAVING) plus 2 Views.'),
      ],
      steps: [
        BilingualText(hi: 'संस्थान की आवश्यकताओं (छात्र, बैच, शिक्षक, पाठ्यक्रम, उपस्थिति, शुल्क) को सूचीबद्ध करें।', en: 'Document requirements for students, batches, instructors, courses, attendance, and fee receipts.'),
        BilingualText(hi: 'ER मॉडल बनाकर प्रत्येक संबंध को 3NF तक नॉर्मलाइज़ करें।', en: 'Draw the ER diagram and verify zero partial or transitive dependencies (3NF).'),
        BilingualText(hi: 'स्कीमा, इंडेक्स और DCL यूज़र अनुमतियाँ (admin बनाम clerk) लागू करें।', en: 'Implement tables, foreign keys, B-Tree indexes, and role-based GRANT/REVOKE privileges.'),
        BilingualText(hi: 'बकाया शुल्क, बैच-वार उपस्थिति प्रतिशत और मासिक राजस्व रिपोर्ट Views द्वारा तैयार करें।', en: 'Build reusable Views for fee defaulters, attendance percentages, and monthly revenue dashboards.'),
      ],
    ),
    ProjectTask(
      id: 'adca_pr7_2',
      title: BilingualText(hi: 'ऑनलाइन रिटेल इन्वेंटरी और ऑर्डर ट्रैकिंग SQL मॉडल', en: 'Retail Inventory & Order Tracking SQL Backend'),
      summary: BilingualText(
        hi: 'ग्राहकों, उत्पादों, ऑर्डर और ऑर्डर आइटम्स के बीच M:N संबंधों व सुरक्षित स्टॉक कटौती ट्रांज़ैक्शन का निर्माण।',
        en: 'Design an e-commerce schema resolving M:N orders-to-products with transactional stock decrement and sales analytics.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '4 Hours',
      technologies: ['SQLite / MySQL', 'SQL Transactions', 'Views'],
      deliverables: [
        BilingualText(hi: 'ऑर्डर-आइटम्स जंक्शन टेबल सहित पूर्ण DDL स्क्रिप्ट।', en: 'DDL script including customers, products, orders, and order_items junction table.'),
        BilingualText(hi: 'कम से कम 5 बिक्री विश्लेषण क्वेरीज़ (टॉप उत्पाद, ग्राहक व्यय, लो स्टॉक)।', en: 'Five analytical queries: top-selling SKUs, top customers, low-stock alerts, monthly sales, unsold items.'),
      ],
      steps: [
        BilingualText(hi: 'products टेबल में stock_qty >= 0 का CHECK कंसट्रेंट लगाएँ।', en: 'Apply CHECK (stock_qty >= 0) on products to prevent negative inventory.'),
        BilingualText(hi: 'नए ऑर्डर और स्टॉक कटौती को एक START TRANSACTION / COMMIT ब्लॉक में लिखें।', en: 'Bundle order insertion and stock deduction inside an atomic transaction block.'),
        BilingualText(hi: 'LEFT JOIN से कभी न बिके उत्पादों (unsold products) की पहचान करें।', en: 'Use LEFT JOIN ... WHERE oi.item_id IS NULL to identify unsold inventory.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'किसी टेबल से दूसरा सबसे अधिक वेतन (Second Highest Salary) निकालने की SQL क्वेरी लिखें।',
        en: 'Write an SQL query to retrieve the second highest salary from an employees table.',
      ),
      answer: BilingualText(
        hi: 'SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees); — यह क्वेरी डुप्लिकेट अधिकतम वेतन होने पर भी सही परिणाम देती है। वैकल्पिक रूप से DISTINCT + ORDER BY salary DESC LIMIT 1 OFFSET 1 का उपयोग भी किया जा सकता है।',
        en: 'SELECT MAX(salary) AS second_highest FROM employees WHERE salary < (SELECT MAX(salary) FROM employees); — This safely handles duplicate maximum salaries. An alternative is SELECT DISTINCT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 1;',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'students टेबल में डुप्लिकेट ईमेल वाले रिकॉर्ड खोजने की क्वेरी लिखें।',
        en: 'Write a query to detect duplicate email addresses in the students table.',
      ),
      answer: BilingualText(
        hi: 'SELECT email, COUNT(*) AS dup_count FROM students GROUP BY email HAVING COUNT(*) > 1; — GROUP BY समान ईमेल को जोड़ता है और HAVING केवल एक से अधिक आवृत्ति वाले समूह दिखाता है।',
        en: 'SELECT email, COUNT(*) AS dup_count FROM students GROUP BY email HAVING COUNT(*) > 1; — GROUP BY collapses identical emails while HAVING returns only groups appearing more than once.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'आप कैसे सुनिश्चित करेंगे कि बच्चे की पंक्ति हटाने या जोड़ने पर Orphan Record न बने?',
        en: 'How do you prevent orphan records when deleting or inserting linked parent-child data?',
      ),
      answer: BilingualText(
        hi: 'चाइल्ड टेबल पर FOREIGN KEY कंसट्रेंट लागू करें जो पैरेंट टेबल की Primary Key को संदर्भित करे, तथा आवश्यकतानुसार ON DELETE RESTRICT या ON DELETE CASCADE विकल्प चुनें।',
        en: 'Declare a FOREIGN KEY constraint on the child table referencing the parent\'s Primary Key, choosing ON DELETE RESTRICT (to block unsafe deletes) or ON DELETE CASCADE (to clean up children automatically).',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'adca_7_q1',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'रिलेशनल मॉडल में किसी टेबल की पंक्तियों (Rows) की कुल संख्या क्या कहलाती है?', en: 'In the relational model, what is the total number of rows in a table called?'),
      options: [
        BilingualText(hi: 'डिग्री (Degree)', en: 'Degree'),
        BilingualText(hi: 'कार्डिनैलिटी (Cardinality)', en: 'Cardinality'),
        BilingualText(hi: 'डोमेन (Domain)', en: 'Domain'),
        BilingualText(hi: 'स्कीमा (Schema)', en: 'Schema'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'पंक्तियों की संख्या को Cardinality और स्तंभों की संख्या को Degree कहते हैं।', en: 'Row count is cardinality, whereas column count is degree.'),
    ),
    ExamQuestion(
      id: 'adca_7_q2',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सी SQL कमांड DML (Data Manipulation Language) श्रेणी में आती है?', en: 'Which SQL command belongs to DML (Data Manipulation Language)?'),
      options: [
        BilingualText(hi: 'CREATE', en: 'CREATE'),
        BilingualText(hi: 'TRUNCATE', en: 'TRUNCATE'),
        BilingualText(hi: 'UPDATE', en: 'UPDATE'),
        BilingualText(hi: 'GRANT', en: 'GRANT'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'INSERT, UPDATE और DELETE पंक्तियों का डेटा बदलते हैं, इसलिए ये DML हैं।', en: 'INSERT, UPDATE, and DELETE modify row data and belong to DML.'),
    ),
    ExamQuestion(
      id: 'adca_7_q3',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Primary Key पर कौन-से दो नियम अनिवार्य रूप से लागू होते हैं?', en: 'Which two constraints are strictly enforced by a Primary Key?'),
      options: [
        BilingualText(hi: 'DEFAULT और CHECK', en: 'DEFAULT and CHECK'),
        BilingualText(hi: 'UNIQUE और NOT NULL', en: 'UNIQUE and NOT NULL'),
        BilingualText(hi: 'INDEX और AUTO_INCREMENT', en: 'INDEX and AUTO_INCREMENT'),
        BilingualText(hi: 'FOREIGN और UNIQUE', en: 'FOREIGN and UNIQUE'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Primary Key का प्रत्येक मान अद्वितीय (UNIQUE) होना चाहिए और NULL नहीं हो सकता।', en: 'A Primary Key guarantees unique non-null identification for every tuple.'),
    ),
    ExamQuestion(
      id: 'adca_7_q4',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'ER डायग्राम में Relationship (संबंध) किस आकृति से दर्शाया जाता है?', en: 'In an ER diagram, which shape represents a relationship?'),
      options: [
        BilingualText(hi: 'आयत (Rectangle)', en: 'Rectangle'),
        BilingualText(hi: 'अंडाकार (Oval)', en: 'Oval'),
        BilingualText(hi: 'डायमंड (Diamond)', en: 'Diamond'),
        BilingualText(hi: 'वृत्त (Circle)', en: 'Circle'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'Entity आयत, Attribute अंडाकार और Relationship डायमंड आकृति से दर्शाया जाता है।', en: 'Entities use rectangles, attributes use ovals, and relationships use diamonds.'),
    ),
    ExamQuestion(
      id: 'adca_7_q5',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा क्लॉज़ GROUP BY के बाद Aggregate मान फ़िल्टर करने के लिए उपयोग होता है?', en: 'Which SQL clause filters grouped aggregate results after GROUP BY?'),
      options: [
        BilingualText(hi: 'WHERE', en: 'WHERE'),
        BilingualText(hi: 'HAVING', en: 'HAVING'),
        BilingualText(hi: 'ORDER BY', en: 'ORDER BY'),
        BilingualText(hi: 'DISTINCT', en: 'DISTINCT'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'HAVING समूह बनने के बाद SUM, AVG, COUNT जैसी शर्तों को फ़िल्टर करता है।', en: 'HAVING filters groups created by GROUP BY using aggregate conditions.'),
    ),
    ExamQuestion(
      id: 'adca_7_q6',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किस JOIN में बाएँ टेबल की सभी पंक्तियाँ आती हैं भले ही दाएँ टेबल में मिलान न हो?', en: 'Which JOIN returns all rows from the left table even when no match exists on the right?'),
      options: [
        BilingualText(hi: 'INNER JOIN', en: 'INNER JOIN'),
        BilingualText(hi: 'LEFT OUTER JOIN', en: 'LEFT OUTER JOIN'),
        BilingualText(hi: 'CROSS JOIN', en: 'CROSS JOIN'),
        BilingualText(hi: 'NATURAL INNER JOIN', en: 'NATURAL INNER JOIN'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'LEFT JOIN बाएँ टेबल की प्रत्येक पंक्ति को सुरक्षित रखते हुए दाएँ के अनमैच मान NULL भरता है।', en: 'LEFT OUTER JOIN keeps every left-side row and fills unmatched right columns with NULL.'),
    ),
    ExamQuestion(
      id: 'adca_7_q7',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SQL में ट्रांज़िटिव डिपेंडेंसी (Transitive Dependency) किस नॉर्मल फॉर्म में हटाई जाती है?', en: 'Which normal form specifically eliminates transitive dependencies?'),
      options: [
        BilingualText(hi: '1NF', en: '1NF'),
        BilingualText(hi: '2NF', en: '2NF'),
        BilingualText(hi: '3NF', en: '3NF'),
        BilingualText(hi: '0NF', en: '0NF'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '3NF यह सुनिश्चित करता है कि कोई भी नॉन-की कॉलम दूसरे नॉन-की कॉलम पर निर्भर न हो।', en: '3NF removes indirect dependencies among non-key attributes.'),
    ),
    ExamQuestion(
      id: 'adca_7_q8',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'ACID में "A" का अर्थ क्या है?', en: 'What does the "A" stand for in ACID database properties?'),
      options: [
        BilingualText(hi: 'Availability', en: 'Availability'),
        BilingualText(hi: 'Atomicity', en: 'Atomicity'),
        BilingualText(hi: 'Authentication', en: 'Authentication'),
        BilingualText(hi: 'Aggregation', en: 'Aggregation'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Atomicity का अर्थ है "सब कुछ या कुछ भी नहीं" — अधूरा ट्रांज़ैक्शन रद्द हो जाता है।', en: 'Atomicity guarantees all-or-nothing execution for every transaction.'),
    ),
    ExamQuestion(
      id: 'adca_7_q9',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SQL के LIKE ऑपरेटर में ठीक एक अक्षर (single character) को दर्शाने वाला वाइल्डकार्ड कौन-सा है?', en: 'Which LIKE wildcard matches exactly one single character in SQL?'),
      options: [
        BilingualText(hi: '%', en: '%'),
        BilingualText(hi: '_', en: '_'),
        BilingualText(hi: '*', en: '*'),
        BilingualText(hi: '?', en: '?'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'अंडरस्कोर (_) एक अक्षर और प्रतिशत (%) शून्य या अधिक अक्षरों से मेल खाता है।', en: 'Underscore (_) matches a single character while percent (%) matches zero or more.'),
    ),
    ExamQuestion(
      id: 'adca_7_q10',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'टेबल के सभी रिकॉर्ड तेज़ी से हटाकर संरचना सुरक्षित रखने वाली DDL कमांड कौन-सी है?', en: 'Which DDL command rapidly removes all rows while preserving the table structure?'),
      options: [
        BilingualText(hi: 'DROP TABLE', en: 'DROP TABLE'),
        BilingualText(hi: 'TRUNCATE TABLE', en: 'TRUNCATE TABLE'),
        BilingualText(hi: 'ALTER TABLE', en: 'ALTER TABLE'),
        BilingualText(hi: 'REMOVE TABLE', en: 'REMOVE TABLE'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'TRUNCATE टेबल को खाली कर देता है लेकिन कॉलम संरचना व स्कीमा सुरक्षित रहता है।', en: 'TRUNCATE deallocates all rows immediately without dropping the schema definition.'),
    ),
    ExamQuestion(
      id: 'adca_7_q11',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा Aggregate फ़ंक्शन NULL मानों को गिनते समय छोड़ देता है?', en: 'Which expression ignores NULL values while counting non-empty entries in a column?'),
      options: [
        BilingualText(hi: 'COUNT(*)', en: 'COUNT(*)'),
        BilingualText(hi: 'COUNT(email)', en: 'COUNT(email)'),
        BilingualText(hi: 'TOTAL(email)', en: 'TOTAL(email)'),
        BilingualText(hi: 'ROWS(email)', en: 'ROWS(email)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'COUNT(column_name) केवल गैर-NULL मान गिनता है, जबकि COUNT(*) सभी पंक्तियाँ गिनता है।', en: 'COUNT(email) skips NULL values, whereas COUNT(*) counts every row.'),
    ),
    ExamQuestion(
      id: 'adca_7_q12',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'बैंक/वित्तीय राशि संग्रहित करने हेतु कौन-सा SQL डेटा टाइप सबसे उपयुक्त है?', en: 'Which SQL data type is recommended for storing exact financial/currency amounts?'),
      options: [
        BilingualText(hi: 'FLOAT', en: 'FLOAT'),
        BilingualText(hi: 'VARCHAR(10)', en: 'VARCHAR(10)'),
        BilingualText(hi: 'DECIMAL(10,2)', en: 'DECIMAL(10,2)'),
        BilingualText(hi: 'BOOLEAN', en: 'BOOLEAN'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'DECIMAL निश्चित सटीकता (Fixed-point precision) देता है और राउंडिंग त्रुटि से बचाता है।', en: 'DECIMAL provides exact fixed-point precision free from binary floating-point rounding bugs.'),
    ),
    ExamQuestion(
      id: 'adca_7_q13',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी यूज़र से दिए गए SQL अधिकार वापस लेने की कमांड कौन-सी है?', en: 'Which DCL command removes previously granted privileges from a database user?'),
      options: [
        BilingualText(hi: 'DENY', en: 'DENY'),
        BilingualText(hi: 'REVOKE', en: 'REVOKE'),
        BilingualText(hi: 'ROLLBACK', en: 'ROLLBACK'),
        BilingualText(hi: 'REMOVE', en: 'REMOVE'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'GRANT अधिकार देता है और REVOKE उन्हें वापस लेता है।', en: 'GRANT assigns permissions and REVOKE withdraws them.'),
    ),
    ExamQuestion(
      id: 'adca_7_q14',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'दो टेबल्स के बीच Many-to-Many (M:N) संबंध को फिजिकल डेटाबेस में कैसे लागू किया जाता है?', en: 'How is a Many-to-Many (M:N) relationship implemented physically in an RDBMS?'),
      options: [
        BilingualText(hi: 'एक ही सेल में कॉमा से मान लिखकर', en: 'Storing comma-separated IDs in one column'),
        BilingualText(hi: 'एक अलग Junction/Associative टेबल बनाकर', en: 'Creating a separate junction (associative) table'),
        BilingualText(hi: 'Primary Key हटाकर', en: 'Removing the Primary Key from both tables'),
        BilingualText(hi: 'सिर्फ View बनाकर', en: 'Creating a read-only View only'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'जंक्शन टेबल दोनों मूल टेबल्स की Primary Key को Foreign Key के रूप में रखकर M:N को दो 1:N संबंधों में तोड़ती है।', en: 'A junction table holds foreign keys referencing both parent tables, decomposing M:N into two 1:N links.'),
    ),
    ExamQuestion(
      id: 'adca_7_q15',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SQL SELECT क्वेरी के तार्किक निष्पादन (logical execution) में सबसे पहले कौन-सा चरण चलता है?', en: 'Which clause executes first logically when an SQL SELECT statement runs?'),
      options: [
        BilingualText(hi: 'SELECT', en: 'SELECT'),
        BilingualText(hi: 'ORDER BY', en: 'ORDER BY'),
        BilingualText(hi: 'FROM / JOIN', en: 'FROM / JOIN'),
        BilingualText(hi: 'LIMIT', en: 'LIMIT'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'डेटाबेस पहले FROM और JOIN से स्रोत डेटासेट तैयार करता है, फिर फ़िल्टर व प्रोजेक्ट करता है।', en: 'The engine resolves FROM and JOIN sources before applying WHERE, GROUP BY, or SELECT.'),
    ),
    ExamQuestion(
      id: 'adca_7_q16',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SQL Injection हमले से बचाव की सबसे विश्वसनीय तकनीक क्या है?', en: 'What is the most reliable defense against SQL Injection vulnerabilities?'),
      options: [
        BilingualText(hi: 'टेबल के नाम छोटे अक्षरों में लिखना', en: 'Using lowercase table names'),
        BilingualText(hi: 'Parameterized Queries / Prepared Statements', en: 'Parameterized queries / prepared statements'),
        BilingualText(hi: 'अधिक इंडेक्स बनाना', en: 'Adding extra B-Tree indexes'),
        BilingualText(hi: 'WHERE क्लॉज़ हटा देना', en: 'Avoiding WHERE clauses completely'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Prepared Statements कोड (SQL) और यूज़र डेटा को पूरी तरह अलग रखते हैं।', en: 'Prepared statements separate SQL structure from bound parameter values.'),
    ),
    ExamQuestion(
      id: 'adca_7_q17',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा एक वर्चुअल टेबल है जो केवल क्वेरी परिभाषा संग्रहित करता है?', en: 'Which database object acts as a virtual table storing only a SELECT query definition?'),
      options: [
        BilingualText(hi: 'Index', en: 'Index'),
        BilingualText(hi: 'View', en: 'View'),
        BilingualText(hi: 'Constraint', en: 'Constraint'),
        BilingualText(hi: 'Log File', en: 'Log File'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'View सामान्यतः डेटा की अलग प्रति न रखकर सहेजी गई SELECT क्वेरी से डायनामिक आउटपुट देता है।', en: 'A standard View saves a query definition and dynamically presents matching rows when queried.'),
    ),
    ExamQuestion(
      id: 'adca_7_q18',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '2NF (Second Normal Form) प्राप्त करने के लिए क्या हटाया जाता है?', en: 'What type of dependency must be eliminated to achieve 2NF?'),
      options: [
        BilingualText(hi: 'आंशिक निर्भरता (Partial Dependency)', en: 'Partial dependency'),
        BilingualText(hi: 'Foreign Key', en: 'Foreign Key'),
        BilingualText(hi: 'Primary Key', en: 'Primary Key'),
        BilingualText(hi: 'CHECK कंसट्रेंट', en: 'CHECK constraints'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '2NF में प्रत्येक नॉन-की कॉलम को पूरी Composite Primary Key पर निर्भर होना चाहिए।', en: '2NF removes partial dependencies where a non-key attribute relies on only part of a composite key.'),
    ),
    ExamQuestion(
      id: 'adca_7_q19',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'ACID का "D" (Durability) क्या सुनिश्चित करता है?', en: 'What does Durability ("D") guarantee in ACID transactions?'),
      options: [
        BilingualText(hi: 'क्वेरी हमेशा 1ms में पूरी हो', en: 'Every query finishes in 1ms'),
        BilingualText(hi: 'COMMIT के बाद क्रैश होने पर भी डेटा सुरक्षित रहे', en: 'Committed data survives power loss and crashes'),
        BilingualText(hi: 'सारे डेटाबेस डिलीट हो सकें', en: 'Tables can be dropped cleanly'),
        BilingualText(hi: 'डुप्लिकेट पंक्तियाँ जुड़ें', en: 'Duplicate rows are automatically merged'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Write-Ahead Logging (WAL) के कारण COMMIT हो चुका डेटा सिस्टम क्रैश के बाद भी रिकवर हो जाता है।', en: 'Committed changes are persisted to durable storage/logs so they survive crashes.'),
    ),
    ExamQuestion(
      id: 'adca_7_q20',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक ही टेबल को उसके अपने किसी अन्य कॉलम (जैसे manager_id) से जोड़ने की तकनीक क्या कहलाती है?', en: 'What is joining a table to itself using distinct aliases called?'),
      options: [
        BilingualText(hi: 'CROSS JOIN', en: 'CROSS JOIN'),
        BilingualText(hi: 'SELF JOIN', en: 'SELF JOIN'),
        BilingualText(hi: 'UNION ALL', en: 'UNION ALL'),
        BilingualText(hi: 'GROUP JOIN', en: 'GROUP JOIN'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'SELF JOIN पदानुक्रमित संबंध (जैसे कर्मचारी–मैनेजर) निकालने में प्रयुक्त होता है।', en: 'SELF JOIN resolves hierarchical self-references such as employee-to-manager mappings.'),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'adca_7_fb1',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SQL का पूरा नाम Structured ______ Language है।', en: 'SQL stands for Structured ______ Language.'),
      acceptedAnswers: ['query'],
      explanation: BilingualText(hi: 'SQL का पूर्ण रूप Structured Query Language है।', en: 'SQL expands to Structured Query Language.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb2',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी टेबल में कुल स्तंभों (Columns) की संख्या को उसकी ______ कहा जाता है।', en: 'The total number of columns in a relational table is called its ______.'),
      acceptedAnswers: ['degree'],
      explanation: BilingualText(hi: 'स्तंभों की संख्या Degree और पंक्तियों की संख्या Cardinality कहलाती है।', en: 'Degree measures attribute count; cardinality measures tuple count.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb3',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SQL में अज्ञात (missing) मान की जाँच के लिए ______ ऑपरेटर प्रयोग होता है।', en: 'To test whether a column has a missing value in SQL, use the ______ operator.'),
      acceptedAnswers: ['is null'],
      explanation: BilingualText(hi: 'NULL किसी मान के बराबर नहीं होता; इसकी जाँच IS NULL या IS NOT NULL से होती है।', en: 'NULL comparisons require IS NULL or IS NOT NULL rather than = NULL.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb4',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'अपूर्ण ट्रांज़ैक्शन के सभी बदलावों को वापस पूर्व अवस्था में लाने वाली TCL कमांड ______ है।', en: 'The TCL command that undoes uncommitted changes in a transaction is ______.'),
      acceptedAnswers: ['rollback'],
      explanation: BilingualText(hi: 'ROLLBACK ट्रांज़ैक्शन को पूर्व स्थिर अवस्था में लौटाता है।', en: 'ROLLBACK reverts all mutations performed since the transaction started.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb5',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'परिणाम से डुप्लिकेट पंक्तियाँ हटाने के लिए SELECT के साथ ______ कीवर्ड उपयोग होता है।', en: 'Use the ______ keyword with SELECT to eliminate duplicate rows from query output.'),
      acceptedAnswers: ['distinct'],
      explanation: BilingualText(hi: 'SELECT DISTINCT अद्वितीय परिणाम पंक्तियाँ लौटाता है।', en: 'DISTINCT deduplicates identical tuples in the result set.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb6',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी अन्य टेबल की Primary Key को संदर्भित करने वाला कॉलम ______ Key कहलाता है।', en: 'A column referencing the Primary Key of another table is called a ______ key.'),
      acceptedAnswers: ['foreign'],
      explanation: BilingualText(hi: 'Foreign Key टेबल्स के बीच Referential Integrity बनाए रखती है।', en: 'A Foreign Key enforces referential integrity across related tables.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb7',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'डेटाबेस के हर सेल में केवल एक परमाणु (single) मान होना ______ नॉर्मल फॉर्म की शर्त है।', en: 'Ensuring every cell holds a single atomic value satisfies ______ normal form.'),
      acceptedAnswers: ['1nf', 'first'],
      explanation: BilingualText(hi: 'First Normal Form (1NF) परमाणु मान और दोहराव-रहित कॉलम की माँग करता है।', en: '1NF mandates atomic values with no repeating groups.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb8',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'तेज़ खोज और रेंज क्वेरी के लिए डेटाबेस सामान्यतः ______ इंडेक्स संरचना का उपयोग करते हैं।', en: 'Databases commonly use a ______ tree structure for general-purpose indexing.'),
      acceptedAnswers: ['b-tree', 'btree', 'b tree'],
      explanation: BilingualText(hi: 'B-Tree इंडेक्स समानता व रेंज खोज को O(log n) में निष्पादित करता है।', en: 'B-Tree indexes optimize both equality lookups and sorted range scans.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb9',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी टेबल की संरचना के साथ डेटा दोनों स्थायी रूप से हटाने की कमांड ______ TABLE है।', en: 'The DDL command that permanently deletes both a table and its schema is ______ TABLE.'),
      acceptedAnswers: ['drop'],
      explanation: BilingualText(hi: 'DROP TABLE टेबल और उसकी पूरी संरचना को हटा देता है।', en: 'DROP TABLE removes all data along with table metadata and indexes.'),
    ),
    ExamQuestion(
      id: 'adca_7_fb10',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SQL में ट्रांज़ैक्शन परिवर्तनों को स्थायी रूप से सहेजने वाली कमांड ______ है।', en: 'The TCL command that permanently saves transaction changes is ______.'),
      acceptedAnswers: ['commit'],
      explanation: BilingualText(hi: 'COMMIT किए गए परिवर्तन सभी अन्य यूज़र्स के लिए स्थायी व दृश्य हो जाते हैं।', en: 'COMMIT finalizes all changes made during the active transaction.'),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'adca_7_tf1',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक Primary Key में NULL मान संग्रहित किया जा सकता है।', en: 'A Primary Key column is allowed to contain NULL values.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Primary Key सख्ती से UNIQUE और NOT NULL होती है।', en: 'Primary Keys strictly disallow NULL values to guarantee entity integrity.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf2',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'WHERE क्लॉज़ का उपयोग GROUP BY के बाद Aggregate फ़िल्टरिंग हेतु सीधे किया जा सकता है।', en: 'The WHERE clause can directly filter aggregate sums like SUM(sales) > 1000.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'समूह और एग्रीगेट मान फ़िल्टर करने के लिए HAVING का उपयोग किया जाता है, WHERE का नहीं।', en: 'Aggregate conditions belong in HAVING, not WHERE.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf3',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'अधिक इंडेक्स जोड़ने से SELECT तेज़ हो सकता है, लेकिन INSERT/UPDATE थोड़ा धीमा हो सकता है।', en: 'Adding many indexes can speed up SELECT reads while slowing down INSERT and UPDATE writes.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'हर लिखने की क्रिया पर डेटाबेस को सभी संबंधित इंडेक्स भी अद्यतन करने पड़ते हैं।', en: 'Every write operation must also maintain index structures.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf4',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Foreign Key कॉलम में सामान्यतः NULL या डुप्लिकेट मान अनुमत हो सकते हैं।', en: 'A Foreign Key column can typically store duplicate or NULL values unless constrained otherwise.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'उदाहरण के लिए एक ही course_id कई छात्रों में दोहराया जाता है।', en: 'In a 1:N link, many child rows reference the same parent key.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf5',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'WHERE क्लॉज़ के बिना DELETE चलाने से केवल पहली पंक्ति हटती है।', en: 'Running DELETE FROM table_name without a WHERE clause removes only the first row.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'WHERE के बिना DELETE टेबल की सभी पंक्तियों को हटा देता है।', en: 'Omitting WHERE causes DELETE to wipe every row in the table.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf6',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'ACID में "I" (Isolation) एक साथ चलने वाले ट्रांज़ैक्शन को एक-दूसरे से सुरक्षित रखता है।', en: 'In ACID, Isolation protects concurrent transactions from interfering with each other.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Isolation सुनिश्चित करता है कि अधूरा डेटा दूसरे यूज़र को गलत स्थिति में न दिखे।', en: 'Isolation controls visibility of intermediate uncommitted changes across concurrent sessions.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf7',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '1:N संबंध बनाने के लिए Foreign Key को "One" वाले टेबल में रखा जाता है।', en: 'To implement a 1:N relationship, the Foreign Key is placed on the "One" side table.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Foreign Key हमेशा "Many" (N) वाली टेबल में रखी जाती है।', en: 'The Foreign Key must live on the "Many" (child) table referencing the "One" (parent) table.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf8',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'SELECT query में LIKE \'R%\' उन सभी नामों को खोजेगा जो R से शुरू होते हैं।', en: 'In SQL, LIKE \'R%\' matches all strings starting with the letter R.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '% शून्य या अधिक अक्षरों से मेल खाता है, अतः \'R%\' R से प्रारंभ होने वाले नाम लाता है।', en: 'The trailing % matches any sequence of zero or more characters after R.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf9',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'डेटाबेस नॉर्मलाइज़ेशन से डेटा दोहराव (redundancy) बढ़ जाता है।', en: 'Database normalization increases uncontrolled data redundancy.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'नॉर्मलाइज़ेशन का मुख्य उद्देश्य दोहराव और अनॉमली को कम करना है।', en: 'Normalization specifically reduces redundancy and update anomalies.'),
    ),
    ExamQuestion(
      id: 'adca_7_tf10',
      courseId: 'adca',
      chapterId: 'adca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक View संवेदनशील कॉलम छिपाकर केवल आवश्यक डेटा दिखाने की सुरक्षा परत बन सकता है।', en: 'A SQL View can serve as a security layer by exposing only selected non-sensitive columns.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'रिपोर्टिंग यूज़र को मूल टेबल की बजाय सीमित कॉलम वाले View पर SELECT अनुमति देना सर्वोत्तम अभ्यास है।', en: 'Granting SELECT on scoped Views prevents direct exposure of confidential columns.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'Candidate Key और Primary Key में क्या अंतर है?', en: 'Differentiate between a Candidate Key and a Primary Key.'),
      answer: BilingualText(hi: 'टेबल में पंक्ति की अद्वितीय पहचान करने वाली प्रत्येक न्यूनतम कुंजी Candidate Key है (जैसे email और roll_no)। इनमें से जिस एक कुंजी को डिज़ाइनर मुख्य पहचानकर्ता चुनता है, वह Primary Key बनती है।', en: 'Every minimal attribute set uniquely identifying a row is a candidate key (e.g., roll_no, email). The single candidate key chosen by the designer as the table\'s main identifier becomes the Primary Key.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'DELETE और TRUNCATE के दो मुख्य अंतर लिखें।', en: 'State two key differences between DELETE and TRUNCATE.'),
      answer: BilingualText(hi: '1. DELETE एक DML कमांड है जो WHERE स्वीकार करती है और Rollback हो सकती है। 2. TRUNCATE एक DDL कमांड है जो एक साथ पूरी टेबल खाली करती है, तेज़ है और सामान्यतः Auto-commit होती है।', en: '1. DELETE is DML, accepts a WHERE clause, and can be rolled back. 2. TRUNCATE is DDL, clears all rows at once much faster, does not support WHERE, and typically auto-commits.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Referential Integrity से आप क्या समझते हैं?', en: 'What is Referential Integrity?'),
      answer: BilingualText(hi: 'यह Foreign Key द्वारा लागू नियम है जो सुनिश्चित करता है कि चाइल्ड टेबल का मान या तो NULL हो या पैरेंट टेबल की वैध Primary Key से मेल खाए, जिससे Orphan Records नहीं बनते।', en: 'It is a relational constraint enforced via Foreign Keys ensuring that child records always reference an existing parent Primary Key (or remain NULL), preventing orphan rows.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'INNER JOIN और LEFT JOIN में अंतर स्पष्ट करें।', en: 'Explain the difference between INNER JOIN and LEFT JOIN.'),
      answer: BilingualText(hi: 'INNER JOIN केवल दोनों टेबल्स में मेल खाने वाली पंक्तियाँ दिखाता है। LEFT JOIN बाएँ टेबल की सभी पंक्तियाँ लौटाता है और दाएँ में मिलान न मिलने पर NULL दिखाता है।', en: 'INNER JOIN outputs only matching rows from both tables. LEFT JOIN returns all rows from the left table and fills non-matching right-table columns with NULL.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'SQL में View के दो लाभ बताइए।', en: 'List two advantages of using SQL Views.'),
      answer: BilingualText(hi: '1. जटिल JOIN क्वेरी को बार-बार लिखने से बचाकर रिपोर्टिंग सरल बनाता है। 2. संवेदनशील कॉलम छिपाकर डेटाबेस सुरक्षा बढ़ाता है।', en: '1. Encapsulates complex multi-table joins for reusable reporting. 2. Enhances security by exposing only authorized rows and columns.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '1NF (First Normal Form) की शर्तें क्या हैं?', en: 'What are the rules of First Normal Form (1NF)?'),
      answer: BilingualText(hi: 'प्रत्येक कॉलम में एक ही प्रकार का परमाणु (atomic) मान हो, किसी सेल में कॉमा-युक्त सूची न हो, दोहराए जाने वाले कॉलम समूह न हों, और प्रत्येक पंक्ति अद्वितीय हो।', en: 'Every attribute must contain atomic (indivisible) values of a single domain, no repeating column groups or comma-separated lists, and every row must be uniquely identifiable.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'ACID में Consistency का अर्थ उदाहरण सहित बताएं।', en: 'Explain Consistency in ACID with an example.'),
      answer: BilingualText(hi: 'प्रत्येक ट्रांज़ैक्शन से पहले और बाद में डेटाबेस के सभी नियम (जैसे कुल बैलेंस व CHECK कंसट्रेंट) वैध बने रहने चाहिए। यदि A से 500 कटें तो B में 500 जुड़ना आवश्यक है।', en: 'Every transaction moves the database from one valid state to another without violating constraints or business invariants. In a transfer, debiting 500 from A must credit 500 to B.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'इंडेक्स हर कॉलम पर क्यों नहीं बनाना चाहिए?', en: 'Why shouldn\'t we create indexes on every column of a table?'),
      answer: BilingualText(hi: 'क्योंकि प्रत्येक अतिरिक्त इंडेक्स डिस्क स्पेस लेता है और हर INSERT, UPDATE तथा DELETE पर इंडेक्स ट्री को अपडेट करने के कारण लेखन गति धीमी हो जाती है।', en: 'Each extra index consumes disk/RAM overhead and forces the engine to update additional tree structures on every INSERT, UPDATE, and DELETE, degrading write throughput.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Subquery और CTE में मुख्य अंतर क्या है?', en: 'What is the main advantage of a CTE over nested subqueries?'),
      answer: BilingualText(hi: 'CTE (WITH क्लॉज़) जटिल क्वेरी को क्रमिक व पठनीय चरणों में तोड़ता है और एक ही क्वेरी में कई बार संदर्भित किया जा सकता है, जबकि गहरी Subqueries पढ़ना कठिन होता है।', en: 'CTEs (WITH clauses) break complex multi-step logic into readable, named blocks that can be referenced multiple times, unlike deeply nested subqueries.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'SQL Injection से बचने के लिए Prepared Statement कैसे काम करता है?', en: 'How do Prepared Statements prevent SQL Injection?'),
      answer: BilingualText(hi: 'Prepared Statement पहले SQL ढाँचे को संकलित (compile) करता है और यूज़र इनपुट को केवल डेटा मान के रूप में अलग बाँधता है, इसलिए इनपुट में लिखे SQL कोड निष्पादित नहीं हो पाते।', en: 'The database compiles the SQL query structure separately from user-supplied parameter values, ensuring malicious input is always treated strictly as literal data, never executable SQL.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'डेटाबेस नॉर्मलाइज़ेशन क्या है? उपयुक्त उदाहरण सहित 1NF, 2NF और 3NF की विस्तृत व्याख्या कीजिए।',
        en: 'What is Database Normalization? Explain 1NF, 2NF, and 3NF in detail with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: डेटाबेस नॉर्मलाइज़ेशन बड़ी दोहराव वाली टेबल्स को छोटे सुव्यवस्थित टेबल्स में बाँटने की प्रक्रिया है जिससे Insert, Update और Delete Anomalies समाप्त होती हैं।\n2. Unnormalized समस्या: एक ही Student_Course टेबल में छात्र नाम, फ़ोन, कई कोर्स और विभाग अध्यक्ष साथ रखने पर डेटा दोहराव व असंगति आती है।\n3. 1NF (First Normal Form): प्रत्येक सेल में केवल परमाणु मान हों; कॉमा से अलग विषय सूची को अलग पंक्तियों में बदलें और Primary Key तय करें।\n4. 2NF (Second Normal Form): 1NF पूरा हो और आंशिक निर्भरता हटे — जैसे (student_id, course_id) की स्थिति में student_name केवल student_id पर निर्भर है, अतः छात्रों को students टेबल में अलग करें।\n5. 3NF (Third Normal Form): 2NF पूरा हो और संक्रमणीय निर्भरता हटे — जैसे student_id → dept_id → dept_head, अतः विभाग विवरण अलग departments टेबल में रखें।\n6. निष्कर्ष: 3NF डेटा शुद्धता, कम स्टोरेज और सुरक्षित अपडेट सुनिश्चित करता है।',
        en: '1. Definition: Normalization decomposes redundant tables into clean, logically related relations to eliminate insert, update, and delete anomalies.\n2. Unnormalized Problem: Storing student info, multiple comma-separated courses, and department head in one flat sheet causes duplicate updates and deletion loss.\n3. 1NF: Make every cell hold an atomic single value, remove repeating groups, and assign a proper primary key.\n4. 2NF: Satisfy 1NF and eliminate partial dependencies — with composite key (student_id, course_id), move student_name (dependent only on student_id) into a Students table and course_fee into Courses.\n5. 3NF: Satisfy 2NF and remove transitive dependencies — if student_id -> dept_id -> dept_head, extract department details into a dedicated Departments table.\n6. Summary: Reaching 3NF ensures integrity, minimal redundancy, and reliable OLTP operations.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'SQL की पाँचों उप-भाषाओं (DDL, DML, DQL, DCL, TCL) को उदाहरण कमांड सहित समझाइए।',
        en: 'Explain the five SQL sub-languages (DDL, DML, DQL, DCL, TCL) with command examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. DDL (Data Definition Language): स्कीमा बनाने व बदलने हेतु — CREATE TABLE, ALTER TABLE, DROP TABLE, TRUNCATE। ये सामान्यतः Auto-commit होते हैं।\n2. DML (Data Manipulation Language): पंक्तियाँ जोड़ने, बदलने, हटाने हेतु — INSERT INTO, UPDATE ... SET ... WHERE, DELETE FROM ... WHERE।\n3. DQL (Data Query Language): डेटा विश्लेषण व खोज हेतु — SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY।\n4. DCL (Data Control Language): सुरक्षा व अनुमति प्रबंधन हेतु — GRANT SELECT ON ... TO user; तथा REVOKE DELETE ON ... FROM user;।\n5. TCL (Transaction Control Language): परमाणु कार्य नियंत्रण हेतु — BEGIN/START TRANSACTION, SAVEPOINT, ROLLBACK और COMMIT।\n6. निष्कर्ष: इन पाँच परिवारों की समन्वित भूमिका सुरक्षित एवं उच्च-स्तरीय डेटाबेस प्रशासन संभव बनाती है।',
        en: '1. DDL (Definition): Creates or alters schema structures — CREATE, ALTER, DROP, TRUNCATE, RENAME (generally auto-committed).\n2. DML (Manipulation): Mutates row data inside tables — INSERT, UPDATE, DELETE (rollbackable inside transactions).\n3. DQL (Query): Retrieves and aggregates data — SELECT combined with WHERE, JOIN, GROUP BY, HAVING, and ORDER BY.\n4. DCL (Control): Administers user permissions under least privilege — GRANT and REVOKE.\n5. TCL (Transaction): Governs multi-step atomic execution — START TRANSACTION, SAVEPOINT, ROLLBACK, and COMMIT.\n6. Conclusion: Separating commands by intent improves maintainability, auditing, and safety.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'ACID गुणों का बैंक फंड ट्रांसफ़र उदाहरण सहित विस्तृत वर्णन कीजिए।',
        en: 'Describe the four ACID properties in detail using a bank fund transfer example.',
      ),
      outlineAnswer: BilingualText(
        hi: 'परिदृश्य: खाता A से ₹5,000 निकालकर खाता B में जमा करना।\n1. Atomicity (परमाणुकता): डेबिट और क्रेडिट दोनों साथ होने चाहिए। यदि क्रेडिट से पहले सर्वर क्रैश हो जाए तो पूरा ट्रांसफ़र ROLLBACK हो जाए ताकि ₹5,000 गायब न हों।\n2. Consistency (संगतता): ट्रांसफ़र से पहले और बाद में दोनों खातों का कुल योग समान रहेगा और balance >= 0 जैसा CHECK नियम कभी नहीं टूटेगा।\n3. Isolation (पृथक्करण): यदि दो ट्रांसफ़र एक साथ चलें, तो लॉक/MVCC द्वारा अधूरा डेबिट दूसरे यूज़र को गलत बैलेंस नहीं दिखाएगा।\n4. Durability (स्थायित्व): COMMIT के तुरंत बाद बिजली गुल होने पर भी Write-Ahead Log के माध्यम से नया बैलेंस सुरक्षित रिकवर हो जाएगा।\n5. निष्कर्ष: ACID गारंटी ही वित्तीय एवं मिशन-क्रिटिकल सिस्टम में RDBMS को भरोसेमंद बनाती है।',
        en: 'Scenario: Transferring 5,000 from Account A to Account B.\n1. Atomicity: Debit and credit form an indivisible unit. If the server crashes mid-way, the debit rolls back completely so money never vanishes.\n2. Consistency: Total funds across A + B remain conserved and constraints like balance >= 0 stay valid before and after the transaction.\n3. Isolation: Concurrent transfers execute safely via locking/MVCC so another session cannot read uncommitted intermediate balances.\n4. Durability: Once COMMIT completes, write-ahead logs ensure the updated balances survive crashes and power outages.\n5. Conclusion: ACID guarantees make RDBMS engines indispensable for banking, billing, and inventory systems.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'SQL JOINs के प्रकारों की तुलना करते हुए बताइए कि कब किस JOIN का उपयोग किया जाता है।',
        en: 'Compare the different types of SQL JOINs and explain when to use each.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. INNER JOIN: केवल दोनों टेबल्स में मेल खाने वाले रिकॉर्ड लौटाता है — उदाहरण: केवल वे छात्र जिनका किसी कोर्स में नामांकन है।\n2. LEFT (OUTER) JOIN: बाएँ टेबल की सभी पंक्तियाँ और दाएँ से मिलान होने पर मान, अन्यथा NULL — उदाहरण: वे छात्र भी खोजें जिन्होंने अभी कोई शुल्क भुगतान नहीं किया (WHERE p.id IS NULL)।\n3. RIGHT (OUTER) JOIN: दाएँ टेबल की सभी पंक्तियाँ सुरक्षित रखता है — उदाहरण: वे कोर्स भी दिखें जिनमें अभी कोई छात्र नहीं है।\n4. FULL OUTER JOIN: दोनों तरफ़ की सभी पंक्तियाँ जोड़ता है (MySQL में LEFT JOIN UNION RIGHT JOIN से लागू)।\n5. CROSS JOIN: कार्टेशियन गुणनफल (m × n) बनाता है — उदाहरण: सभी आकार और रंगों के उत्पाद कॉम्बिनेशन बनाना।\n6. SELF JOIN: एक ही टेबल की पंक्तियों की तुलना उसी से करता है — उदाहरण: कर्मचारी और उसका रिपोर्टिंग मैनेजर।',
        en: '1. INNER JOIN: Returns only matching pairs across both tables (e.g., students enrolled in valid courses).\n2. LEFT OUTER JOIN: Keeps every left-side row and fills missing right matches with NULL (ideal for finding unpaid students via WHERE payment_id IS NULL).\n3. RIGHT OUTER JOIN: Keeps every right-side row (e.g., listing courses even with zero enrollments).\n4. FULL OUTER JOIN: Retains all unmatched rows from both sides (emulated in MySQL using LEFT JOIN UNION RIGHT JOIN).\n5. CROSS JOIN: Produces the Cartesian product (m × n), useful for generating size × color SKU matrices.\n6. SELF JOIN: Links a table to itself via aliases for hierarchical reporting such as employee-to-manager trees.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'ER मॉडलिंग के प्रमुख घटक समझाइए और एक कॉलेज पुस्तकालय डेटाबेस की संरचना डिज़ाइन कीजिए।',
        en: 'Explain the key components of ER Modeling and outline a design for a College Library Database.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. ER घटक: Entity (आयत), Weak Entity (दोहरा आयत), Attribute (अंडाकार), Primary Key (रेखांकित), Relationship (डायमंड) और Cardinality अनुपात (1:1, 1:N, M:N)।\n2. पुस्तकालय एंटिटीज़: Books (book_id PK, title, isbn UNIQUE, copies), Authors (author_id PK, name), Members (member_id PK, full_name, dept) और Loans (loan_id PK, book_id FK, member_id FK, issue_date, due_date, return_date)।\n3. संबंध: Authors और Books के बीच M:N (Book_Authors जंक्शन टेबल); Members और Books के बीच समय-आधारित इश्यू इतिहास Loans टेबल द्वारा।\n4. नियम (Constraints): copies >= 0 CHECK, isbn UNIQUE, तथा return_date >= issue_date CHECK।\n5. रिपोर्टिंग: ओवरड्यू किताबें निकालने हेतु WHERE return_date IS NULL AND due_date < CURRENT_DATE।',
        en: '1. Core Symbols: Entities (rectangles), Weak Entities (double rectangles), Attributes (ovals), Primary Keys (underlined), Relationships (diamonds), and Cardinality labels (1:1, 1:N, M:N).\n2. Library Entities: Books (book_id PK, title, isbn UNIQUE, copies), Authors (author_id PK, name), Members (member_id PK, full_name, department), and Loans (loan_id PK, book_id FK, member_id FK, issue_date, due_date, return_date).\n3. Relationships: Resolve M:N Authors-to-Books via a Book_Authors junction table; track borrowing history via Loans.\n4. Integrity Rules: CHECK (copies >= 0), UNIQUE isbn, Foreign Keys linking Loans cleanly, and date validation.\n5. Overdue Reporting: Query WHERE return_date IS NULL AND due_date < CURRENT_DATE joined with Members and Books.',
      ),
    ),
  ],
);
