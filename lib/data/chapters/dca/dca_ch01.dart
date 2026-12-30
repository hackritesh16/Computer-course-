import '../../../models/course_models.dart';

const Chapter dcaCh01 = Chapter(
  id: 'dca_1',
  courseId: 'dca',
  number: 1,
  title: BilingualText(
    hi: 'कंप्यूटर आर्किटेक्चर व नंबर सिस्टम',
    en: 'Computer Architecture & Number Systems',
  ),
  summary: BilingualText(
    hi: 'वॉन न्यूमैन आर्किटेक्चर, सिस्टम बस, बाइनरी/ऑक्टल/डेसिमल/हेक्साडेसिमल नंबर सिस्टम, संख्या रूपांतरण, बाइनरी अंकगणित और लॉजिक गेट्स की विस्तृत समझ।',
    en: 'In-depth study of Von Neumann architecture, system bus, binary/octal/decimal/hexadecimal number systems, conversions, binary arithmetic, and logic gates.',
  ),
  introduction: BilingualText(
    hi: 'कंप्यूटर केवल विद्युत संकेतों (ON और OFF) को समझता है, जिन्हें गणितीय रूप में 1 और 0 से दर्शाया जाता है। किसी भी प्रोग्राम, टेक्स्ट, इमेज या वीडियो को प्रोसेस करने के लिए कंप्यूटर की आंतरिक संरचना (आर्किटेक्चर) और नंबर सिस्टम का सटीक तालमेल आवश्यक होता है। इस अध्याय में आप वॉन न्यूमैन मॉडल, CPU के घटकों, सिस्टम बस, चारों प्रमुख नंबर सिस्टम, उनके आपसी रूपांतरण तथा डिजिटल सर्किट के मूल निर्माण खंड लॉजिक गेट्स का व्यावहारिक अध्ययन करेंगे। यह अध्याय DCA के सभी आगे के तकनीकी विषयों की मजबूत नींव तैयार करता है।',
    en: 'A computer understands only electrical signals (ON and OFF), represented mathematically as 1 and 0. Processing any program, text, image, or video depends on the precise coordination between internal computer architecture and number systems. In this chapter, you will study the Von Neumann model, CPU components, the system bus, the four major number systems, step-by-step base conversions, binary arithmetic, and logic gates—the building blocks of digital circuits. This chapter establishes a strong technical foundation for all subsequent DCA modules.',
    simpleHi: 'सोचकर देखिए, बिजली के एक स्विच की तरह कंप्यूटर भी अंदर से सिर्फ दो ही चीज़ें समझता है — ON (1) और OFF (0)! फिर भी वही कंप्यूटर गाना भी बजाता है, वीडियो भी चलाता है और बड़े-बड़े हिसाब भी लगाता है। कैसे? इसी का असली राज़ हम इस चैप्टर में समझेंगे। यहाँ आप जानेंगे कि कंप्यूटर अंदर से कैसे बना है (Von Neumann model और CPU के हिस्से), डेटा किन तारों (System Bus) से घूमता है, Binary से Decimal या Hexadecimal में नंबर आसानी से कैसे बदलते हैं, और छोटे-छोटे Logic Gates मिलकर कैसे पूरा प्रोसेसर चलाते हैं। एक बार ये नींव पक्की हो गई, तो आगे पूरा DCA आपके लिए बहुत आसान लगेगा।',
    simpleEn: 'Think of a light switch—deep inside, a computer only understands two states: ON (1) and OFF (0). Yet it somehow plays videos, renders Hindi fonts, and crunches huge spreadsheets! In this chapter, we pull back the hood to see how that actually works. You will learn how a computer is organized inside (the Von Neumann model and CPU parts), how data travels over the System Bus, how to convert smoothly between Binary, Octal, Decimal, and Hexadecimal, and how tiny Logic Gates power every decision the processor makes. Master this chapter, and the rest of DCA will click into place.',
  ),
  durationMinutes: 110,
  notes: [
    NoteSection(
      id: 'dca_1_n1',
      tag: BilingualText(hi: 'आर्किटेक्चर', en: 'Architecture'),
      heading: BilingualText(
        hi: '1. वॉन न्यूमैन आर्किटेक्चर और कंप्यूटर के मुख्य घटक',
        en: '1. Von Neumann Architecture & Core Components',
      ),
      content: BilingualText(
        hi: '1945 में जॉन वॉन न्यूमैन द्वारा प्रस्तावित आर्किटेक्चर को स्टोर्ड-प्रोग्राम कंप्यूटर मॉडल कहा जाता है। इसकी मुख्य विशेषता यह है कि निर्देश (Instructions) और डेटा (Data) दोनों एक ही मुख्य मेमोरी (RAM) में बाइनरी रूप में संग्रहीत होते हैं। CPU मेमोरी से निर्देशों को एक-एक करके प्राप्त (Fetch), डीकोड (Decode) और निष्पादित (Execute) करता है।',
        en: 'Proposed by John von Neumann in 1945, this architecture is known as the stored-program computer model. Its defining principle is that both program instructions and data reside together in the same main memory (RAM) in binary form. The CPU fetches, decodes, and executes instructions sequentially from memory.',
        simpleHi: 'इसे एक रसोई की तरह समझिए। जॉन वॉन न्यूमैन ने 1945 में बड़ा कमाल का आइडिया दिया: रेसिपी (Instructions) और कच्चा सामान (Data), दोनों को एक ही किचन अलमारी यानी RAM में 0 और 1 के रूप में रख दो! फिर CPU एक-एक करके काम उठाता है (Fetch), समझता है कि क्या करना है (Decode), और उसे पूरा करता है (Execute)। आज का लगभग हर लैपटॉप और फोन इसी स्मार्ट आइडिया पर चलता है। बस एक छोटी कमी है—एक ही रास्ते से सामान और रेसिपी दोनों आने-जाने के कारण कभी-कभी ट्रैफिक जाम जैसा असर पड़ता है, जिसे Von Neumann Bottleneck कहते हैं।',
        simpleEn: 'Picture a kitchen where both the recipe (instructions) and the ingredients (data) sit together on the same main shelf—that shelf is RAM. John von Neumann\'s 1945 breakthrough was storing programs right alongside data in binary form. The CPU simply grabs one step at a time (Fetch), figures out what it means (Decode), and carries it out (Execute). Almost every modern laptop and phone still follows this design. Its only catch is traffic on that single shared path, known as the Von Neumann Bottleneck.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'पाँच प्रमुख इकाइयाँ: इनपुट यूनिट, मेमोरी यूनिट, कंट्रोल यूनिट (CU), ALU और आउटपुट यूनिट।',
          en: 'Five main units: Input Unit, Memory Unit, Control Unit (CU), ALU, and Output Unit.',
        ),
        BilingualText(
          hi: 'डेटा और प्रोग्राम एक ही एड्रेस स्पेस व बस साझा करते हैं।',
          en: 'Data and instructions share a single address space and memory bus.',
        ),
        BilingualText(
          hi: 'वॉन न्यूमैन बॉटलनेक: एक साथ निर्देश और डेटा ट्रांसफर न हो पाने से गति की सीमा बनती है।',
          en: 'Von Neumann Bottleneck: limited throughput because instructions and data cannot be transferred simultaneously over the shared bus.',
        ),
      ],
      diagram: NoteDiagram(
        title: BilingualText(
          hi: 'वॉन न्यूमैन ब्लॉक आरेख',
          en: 'Von Neumann Block Diagram',
        ),
        ascii: '''+-----------+      +----------------------------+      +------------+
|   INPUT   | ---> |            CPU             | ---> |   OUTPUT   |
|   UNIT    |      |  +----------------------+  |      |    UNIT    |
+-----------+      |  |  Control Unit (CU)   |  |      +------------+
                   |  +----------------------+  |
                   |  |         ALU          |  |
                   |  +----------------------+  |
                   |  |      Registers       |  |
                   |  +----------------------+  |
                   +-------------^--------------+
                                 | System Bus
                   +-------------v--------------+
                   |    Main Memory (RAM/ROM)   |
                   |     [Data + Programs]      |
                   +----------------------------+''',
        caption: BilingualText(
          hi: 'CPU, मेमोरी और I/O यूनिट्स के बीच डेटा व नियंत्रण प्रवाह।',
          en: 'Data and control flow between CPU, main memory, and I/O units.',
        ),
      ),
    ),
    NoteSection(
      id: 'dca_1_n2',
      tag: BilingualText(hi: 'CPU घटक', en: 'CPU Internals'),
      heading: BilingualText(
        hi: '2. ALU, Control Unit और रजिस्टर्स',
        en: '2. ALU, Control Unit & Registers',
      ),
      content: BilingualText(
        hi: 'CPU के भीतर ALU (Arithmetic Logic Unit) सभी गणितीय (+, -, *, /) और तार्किक (=, <, >, AND, OR, NOT) गणनाएँ करती है। Control Unit (CU) ट्रैफिक पुलिस की तरह कार्य करते हुए टाइमिंग और कंट्रोल सिग्नल भेजती है ताकि हर घटक सही क्रम में चले। रजिस्टर्स CPU के अंदर स्थित अत्यंत तेज़, कम क्षमता वाली मेमोरी इकाइयाँ होती हैं जो वर्तमान निर्देश और मध्यवर्ती परिणाम रखती हैं।',
        en: 'Inside the CPU, the ALU (Arithmetic Logic Unit) performs all arithmetic (+, -, *, /) and logical (=, <, >, AND, OR, NOT) operations. The Control Unit (CU) acts as a coordinator, issuing timing and control signals so every unit works in order. Registers are ultra-fast, tiny storage cells inside the CPU holding the active instruction, addresses, and intermediate results.',
        simpleHi: 'चलिए CPU के अंदर झाँककर देखते हैं—यहाँ तीन पक्के साथी काम करते हैं। पहला है ALU, जो असली हिसाब-किताब और तुलना (जैसे कौन बड़ा है, कौन छोटा) करता है। दूसरा है Control Unit (CU), जो बिल्कुल चौराहे की ट्रैफिक पुलिस जैसा है; ये खुद हिसाब नहीं करता, बल्कि सबको सही समय पर सिग्नल देता है कि किसको कब काम करना है। और तीसरा है Registers—ये CPU की जेब में रखी सुपर-फास्ट छोटी नोटबुक जैसी होती हैं, जहाँ अभी चल रहा काम और तुरंत वाला रिज़ल्ट रखा जाता है ताकि बार-बार RAM तक भागना न पड़े।',
        simpleEn: 'Peek inside the CPU and you will find a tight three-part team. The ALU is the math whiz handling calculations (+, -, *, /) and comparisons (<, >, =, AND, OR, NOT). The Control Unit (CU) works like a traffic cop—it does not do the math itself, it sends timing signals so every part moves in sync. Registers are tiny, blazing-fast scratchpads right inside the CPU, holding the exact instruction and numbers being worked on right now.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Program Counter (PC): अगले निष्पादित होने वाले निर्देश का मेमोरी एड्रेस रखता है।',
          en: 'Program Counter (PC): holds the memory address of the next instruction to execute.',
        ),
        BilingualText(
          hi: 'Instruction Register (IR): वर्तमान में डीकोड हो रहे निर्देश को सुरक्षित रखता है।',
          en: 'Instruction Register (IR): stores the instruction currently being decoded.',
        ),
        BilingualText(
          hi: 'Accumulator (AC): ALU की गणना के मध्यवर्ती व अंतिम परिणाम रखता है।',
          en: 'Accumulator (AC): holds intermediate and final results produced by the ALU.',
        ),
        BilingualText(
          hi: 'MAR और MBR/MDR: मेमोरी एड्रेस और मेमोरी से आने-जाने वाले डेटा को संभालते हैं।',
          en: 'MAR and MBR/MDR: hold the target memory address and the data being read from or written to memory.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n3',
      tag: BilingualText(hi: 'प्रोसेसिंग चक्र', en: 'Machine Cycle'),
      heading: BilingualText(
        hi: '3. इंस्ट्रक्शन चक्र (Fetch-Decode-Execute Cycle)',
        en: '3. Instruction Cycle (Fetch-Decode-Execute Cycle)',
      ),
      content: BilingualText(
        hi: 'जब CPU किसी प्रोग्राम को चलाता है, तो वह प्रति सेकंड अरबों बार एक चार-चरणीय मशीन चक्र दोहराता है। यह चक्र सुनिश्चित करता है कि हर निर्देश मेमोरी से सही ढंग से लाया जाए, उसका अर्थ समझा जाए, उस पर क्रिया हो और परिणाम सही स्थान पर सुरक्षित हो।',
        en: 'Whenever the CPU executes a program, it repeats a four-stage machine cycle billions of times per second. This cycle guarantees that each instruction is fetched accurately from memory, decoded into control signals, executed by the ALU or other units, and its result stored properly.',
        simpleHi: 'जब भी आप कोई ऐप या गाना चलाते हैं, CPU सेकंड के अंदर अरबों बार एक ही 4-स्टेप लूप दोहराता है। पहले मेमोरी से अगला निर्देश उठाकर लाता है (Fetch), फिर पढ़कर समझता है कि काम जोड़ने का है या कुछ और (Decode), उसके बाद ALU से वह काम करवाता है (Execute), और आखिर में जवाब वापस संभालकर रख देता है (Store)। बिल्कुल वैसे ही जैसे आप सवाल पढ़ें, समझें, हल करें और कॉपी में उत्तर लिखें—बस CPU यही काम बिजली की रफ़्तार से करता है!',
        simpleEn: 'Every time you open an app or click a button, the CPU runs the exact same four-beat rhythm billions of times per second. First it grabs the next instruction from RAM (Fetch), then figures out what action is needed (Decode), carries it out (Execute), and finally saves the answer back (Store). It is just like reading an exam question, understanding it, solving it, and writing down the answer—only at lightning speed.',
      ),
      steps: [
        BilingualText(
          hi: 'Fetch: PC में दिए गए एड्रेस से निर्देश को RAM से IR में लाया जाता है।',
          en: 'Fetch: The instruction at the address stored in PC is copied from RAM into the IR.',
        ),
        BilingualText(
          hi: 'Decode: कंट्रोल यूनिट निर्देश के OpCode और Operand का विश्लेषण करती है।',
          en: 'Decode: The Control Unit interprets the instruction opcode and operands.',
        ),
        BilingualText(
          hi: 'Execute: ALU गणना करती है या निर्धारित डेटा ट्रांसफर/कंट्रोल कार्य किया जाता है।',
          en: 'Execute: The ALU performs the required computation or data transfer/control action.',
        ),
        BilingualText(
          hi: 'Store (Write-back): परिणाम को रजिस्टर या RAM में सहेजा जाता है और PC आगे बढ़ता है।',
          en: 'Store (Write-back): The result is written to a register or RAM, and PC advances.',
        ),
      ],
      example: BilingualText(
        hi: 'यदि निर्देश "ADD R1, R2" हो, तो CPU इसे लाएगा, जोड़े जाने के रूप में डीकोड करेगा, ALU से R1+R2 करेगा और परिणाम Accumulator/R1 में सहेजेगा।',
        en: 'For "ADD R1, R2", the CPU fetches the opcode, decodes it as addition, computes R1+R2 in the ALU, and stores the sum back in R1/Accumulator.',
      ),
    ),
    NoteSection(
      id: 'dca_1_n4',
      tag: BilingualText(hi: 'सिस्टम बस', en: 'System Bus'),
      heading: BilingualText(
        hi: '4. सिस्टम बस: डेटा, एड्रेस और कंट्रोल बस',
        en: '4. System Bus: Data, Address & Control Bus',
      ),
      content: BilingualText(
        hi: 'मदरबोर्ड पर तांबे की समानांतर विद्युत लाइनों का वह समूह जो CPU, RAM और I/O डिवाइस को आपस में जोड़ता है, सिस्टम बस कहलाता है। कार्य के आधार पर इसे तीन भागों में बाँटा जाता है: डेटा बस, एड्रेस बस और कंट्रोल बस।',
        en: 'A system bus is a collection of parallel electrical pathways on the motherboard that interconnects the CPU, RAM, and I/O devices. Based on function, it is divided into three buses: the Data Bus, Address Bus, and Control Bus.',
        simpleHi: 'System Bus को मदरबोर्ड पर बनी तीन-लेन वाली सड़क समझ लीजिए, जिस पर CPU, RAM और बाकी डिवाइस आपस में बातचीत करते हैं। Data Bus दोनों तरफ जाती है—इसी से असली डेटा आता-जाता है (64-bit बस मतलब एक बार में 64 लेन का बड़ा ट्रक!)। Address Bus एकतरफ़ा है—सिर्फ CPU बताता है कि किस घर (memory address) पर जाना है। और Control Bus "Read करो", "Write करो" या "रुको" जैसे ट्रैफिक सिग्नल भेजती है।',
        simpleEn: 'Think of the System Bus as a three-lane highway etched onto the motherboard linking the CPU, RAM, and peripherals. The Data Bus is two-way and hauls the actual cargo—a 64-bit bus is like a wider highway moving more bits at once. The Address Bus is one-way from the CPU, telling memory exactly which house number to visit. And the Control Bus carries command signals like Read, Write, and Interrupt to keep traffic safe.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Data Bus (द्वि-दिशात्मक / Bidirectional): वास्तविक डेटा ले जाती है; इसकी चौड़ाई (जैसे 32-bit, 64-bit) तय करती है कि एक बार में कितने बिट ट्रांसफर होंगे।',
          en: 'Data Bus (Bidirectional): carries actual data; its width (e.g., 32-bit, 64-bit) determines how many bits travel simultaneously.',
        ),
        BilingualText(
          hi: 'Address Bus (एक-दिशात्मक / Unidirectional): CPU से मेमोरी या I/O का एड्रेस भेजती है; n-बिट बस अधिकतम 2^n मेमोरी लोकेशन एड्रेस कर सकती है।',
          en: 'Address Bus (Unidirectional): carries memory or I/O addresses from the CPU; an n-bit bus addresses up to 2^n distinct locations.',
        ),
        BilingualText(
          hi: 'Control Bus (द्वि-दिशात्मक / मिश्रित): Read, Write, Interrupt, Clock और Reset जैसे नियंत्रण सिग्नल संचारित करती है।',
          en: 'Control Bus (Bidirectional/Mixed): carries command and timing signals such as Read, Write, Interrupt, Clock, and Reset.',
        ),
      ],
      example: BilingualText(
        hi: '16-बिट एड्रेस बस 2^16 = 65,536 (64 KB) बाइट मेमोरी लोकेशन को सीधे संबोधित कर सकती है।',
        en: 'A 16-bit address bus can directly address 2^16 = 65,536 (64 KB) byte memory locations.',
      ),
    ),
    NoteSection(
      id: 'dca_1_n5',
      tag: BilingualText(hi: 'मेमोरी पदानुक्रम', en: 'Memory Hierarchy'),
      heading: BilingualText(
        hi: '5. मेमोरी पदानुक्रम और कैश मेमोरी',
        en: '5. Memory Hierarchy & Cache Memory',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर में सभी डेटा को एक ही प्रकार की मेमोरी में रखना या तो बहुत महंगा या बहुत धीमा होता है। इसलिए गति, कीमत और क्षमता के संतुलन हेतु मेमोरी पदानुक्रम (Hierarchy) बनाया जाता है—शीर्ष पर अत्यंत तेज़ रजिस्टर्स व कैश, बीच में RAM और नीचे बड़ी लेकिन धीमी सेकेंडरी स्टोरेज।',
        en: 'Storing all data in a single memory type would be either prohibitively expensive or far too slow. A memory hierarchy balances speed, cost, and capacity: ultra-fast registers and cache sit at the top, main memory (RAM) in the middle, and large non-volatile secondary storage at the bottom.',
        simpleHi: 'जैसे हम पढ़ाई करते वक्त सबसे ज़रूरी किताब हाथ में रखते हैं (Registers), बाकी किताबें स्टडी टेबल पर (Cache), कुछ बैग में (RAM) और पूरी लाइब्रेरी अलमारी में (HDD/SSD)—कंप्यूटर भी बिल्कुल यही चाल चलता है! पूरी मेमोरी को सुपर-फास्ट बनाना बहुत महंगा पड़ता, और सिर्फ धीमी डिस्क से काम चलाना बोरिंग हो जाता। इसलिए ऊपर तेज़ लेकिन छोटी मेमोरी (L1/L2/L3 Cache) और नीचे बड़ी लेकिन सस्ती स्टोरेज रखकर स्पीड और बजट दोनों का बेस्ट बैलेंस बनाया जाता है।',
        simpleEn: 'Just like you keep a pen in your hand (Registers), today\'s notes on your desk (Cache), a few textbooks in your bag (RAM), and the rest on a bookshelf (SSD/HDD), computers organize memory in smart layers. Making everything ultra-fast would cost a fortune, while running off a slow disk would crawl. So the hierarchy puts tiny, super-fast memory right next to the CPU and massive, affordable storage at the bottom.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'L1 कैश सबसे तेज़ व CPU कोर के अंदर होती है; L2 मध्यम व L3 सभी कोर में साझा होती है।',
          en: 'L1 cache is fastest and embedded inside each CPU core; L2 is intermediate; L3 is larger and shared across cores.',
        ),
        BilingualText(
          hi: 'ऊपर से नीचे जाने पर गति घटती है, प्रति-बिट कीमत घटती है और संग्रहण क्षमता बढ़ती है।',
          en: 'Moving down the hierarchy decreases speed and cost per bit while increasing total storage capacity.',
        ),
        BilingualText(
          hi: 'Locality of Reference के सिद्धांत से कैश हिट रेट बहुत उच्च रहता है।',
          en: 'The Principle of Locality of Reference keeps cache hit rates very high.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n6',
      tag: BilingualText(hi: 'नंबर सिस्टम', en: 'Number Systems'),
      heading: BilingualText(
        hi: '6. नंबर सिस्टम का परिचय व स्थानीय मान (Positional Value)',
        en: '6. Introduction to Number Systems & Positional Value',
      ),
      content: BilingualText(
        hi: 'किसी नंबर सिस्टम का आधार या रेडिक्स (Base/Radix) यह बताता है कि उसमें कुल कितने विशिष्ट अंक (Digits/Symbols) उपयोग किए जाते हैं। आधुनिक डिजिटल सिस्टम पोजिशनल नंबर सिस्टम पर कार्य करते हैं, जहाँ प्रत्येक अंक का मान उसके स्थान (base की घात) से गुणा होकर निर्धारित होता है।',
        en: 'The base or radix of a number system indicates the total count of unique digits/symbols it uses. Modern digital systems rely on positional notation, where each digit\'s contribution equals the digit multiplied by the base raised to its position power.',
        simpleHi: 'आसान भाषा में Base (या Radix) बस यह बताता है कि गिनती लिखने के लिए आपके पास कितने अलग-अलग निशान (symbols) हैं। हमारे रोज़ वाले Decimal में 10 अंक (0–9) हैं, इसलिए Base 10। कंप्यूटर के Binary में सिर्फ 2 (0 और 1), Octal में 8 (0–7), और Hexadecimal में 16 (0–9 और फिर A से F)। हर अंक की कीमत उसकी जगह से तय होती है—जैसे Decimal में 345 का 3 असल में 300 है, वैसे ही Binary में हर कदम बाईं ओर बढ़ने पर जगह की कीमत 2 गुना बढ़ती जाती है।',
        simpleEn: 'Base (or Radix) simply tells you how many unique symbols a counting system has. Everyday Decimal uses 10 digits (0–9), so it is Base 10. Binary uses just 2 (0 and 1), Octal uses 8 (0–7), and Hexadecimal uses 16 (0–9 plus A–F for 10–15). What matters most is position: just like the 3 in 345 actually means 300 in Decimal, every step left in Binary multiplies a digit\'s value by 2 instead of 10.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'बाइनरी (Base 2): अंक 0, 1 — डिजिटल सर्किट की मूल भाषा।',
          en: 'Binary (Base 2): digits 0, 1 — the native language of digital circuits.',
        ),
        BilingualText(
          hi: 'ऑक्टल (Base 8): अंक 0 से 7 — 3 बाइनरी बिट्स का संक्षिप्त समूह।',
          en: 'Octal (Base 8): digits 0 to 7 — compact shorthand for 3 binary bits.',
        ),
        BilingualText(
          hi: 'डेसिमल (Base 10): अंक 0 से 9 — दैनिक मानव गणना में प्रयुक्त।',
          en: 'Decimal (Base 10): digits 0 to 9 — everyday human counting system.',
        ),
        BilingualText(
          hi: 'हेक्साडेसिमल (Base 16): 0–9 और A–F (जहाँ A=10, B=11, C=12, D=13, E=14, F=15)।',
          en: 'Hexadecimal (Base 16): 0–9 and A–F (where A=10, B=11, C=12, D=13, E=14, F=15).',
        ),
      ],
      example: BilingualText(
        hi: 'डेसिमल में (345)10 = 3×10^2 + 4×10^1 + 5×10^0 = 300 + 40 + 5; बाइनरी में (101)2 = 1×2^2 + 0×2^1 + 1×2^0 = 5।',
        en: 'In decimal, (345)10 = 3×10^2 + 4×10^1 + 5×10^0; in binary, (101)2 = 1×2^2 + 0×2^1 + 1×2^0 = 5.',
      ),
    ),
    NoteSection(
      id: 'dca_1_n7',
      tag: BilingualText(hi: 'रूपांतरण भाग-1', en: 'Conversions Part 1'),
      heading: BilingualText(
        hi: '7. डेसिमल से बाइनरी, ऑक्टल और हेक्साडेसिमल रूपांतरण',
        en: '7. Decimal to Binary, Octal & Hexadecimal Conversion',
      ),
      content: BilingualText(
        hi: 'किसी भी डेसिमल पूर्णांक को अन्य आधार (b) में बदलने के लिए बार-बार विभाजन (Repeated Division) विधि का उपयोग किया जाता है। भागफल शून्य होने तक संख्या को नए आधार से भाग देते रहें और शेषफलों (Remainders) को नीचे से ऊपर (MSB से LSB) क्रम में लिखें। भिन्नात्मक भाग (Fractional part) को बार-बार आधार से गुणा करके ऊपर से नीचे पूर्णांक भाग लिया जाता है।',
        en: 'To convert a decimal integer to another base (b), apply the repeated division method. Divide successively by the target base until the quotient reaches 0, then read the remainders from bottom to top (MSB to LSB). For fractional parts, repeatedly multiply by the target base and collect integer carries from top to bottom.',
        simpleHi: 'डेसिमल से किसी भी दूसरे बेस (Binary में 2, Octal में 8, Hex में 16) में बदलना बहुत मज़ेदार है—बस दो ही आसान ट्रिक याद रखो! पूरे नंबर (integer) को तब तक नए बेस से भाग देते जाओ जब तक नीचे 0 न आ जाए, और साइड में जो Remainders बचें उन्हें नीचे से ऊपर उल्टा पढ़ लो। और अगर दशमलव के बाद वाला हिस्सा (fraction) हो, तो भाग की जगह बार-बार गुणा करो और पॉइंट के आगे आए नंबरों को ऊपर से नीचे लिख लो। थोड़ी प्रैक्टिस में आप ये मन में करने लगोगे!',
        simpleEn: 'Converting a Decimal number to Binary (÷2), Octal (÷8), or Hex (÷16) comes down to one repeatable recipe. For the whole-number part, keep dividing by the target base until the quotient hits 0, save every remainder on the side, and read those remainders from bottom to top (never top to bottom!). For decimals after the point, flip it: multiply repeatedly by the target base and read the whole-number digits from top to bottom.',
      ),
      steps: [
        BilingualText(
          hi: 'उदाहरण: (25)10 को बाइनरी में बदलना: 25÷2 = 12 शेष 1; 12÷2 = 6 शेष 0; 6÷2 = 3 शेष 0; 3÷2 = 1 शेष 1; 1÷2 = 0 शेष 1।',
          en: 'Example: (25)10 to Binary: 25÷2 = 12 R1; 12÷2 = 6 R0; 6÷2 = 3 R0; 3÷2 = 1 R1; 1÷2 = 0 R1.',
        ),
        BilingualText(
          hi: 'नीचे से ऊपर शेषफल लिखें -> (11001)2।',
          en: 'Read remainders bottom-to-top -> (11001)2.',
        ),
        BilingualText(
          hi: 'ऑक्टल: (98)10 -> 98÷8=12 R2, 12÷8=1 R4, 1÷8=0 R1 -> (142)8।',
          en: 'Octal: (98)10 -> 98÷8=12 R2, 12÷8=1 R4, 1÷8=0 R1 -> (142)8.',
        ),
        BilingualText(
          hi: 'हेक्स: (254)10 -> 254÷16=15 R14(E), 15÷16=0 R15(F) -> (FE)16।',
          en: 'Hex: (254)10 -> 254÷16=15 R14(E), 15÷16=0 R15(F) -> (FE)16.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n8',
      tag: BilingualText(hi: 'रूपांतरण भाग-2', en: 'Conversions Part 2'),
      heading: BilingualText(
        hi: '8. बाइनरी/ऑक्टल/हेक्साडेसिमल से डेसिमल व समूह रूपांतरण',
        en: '8. Converting Back to Decimal & Direct Bit Grouping',
      ),
      content: BilingualText(
        hi: 'बाइनरी, ऑक्टल या हेक्साडेसिमल को डेसिमल में बदलने के लिए प्रत्येक अंक को उसके स्थानीय भार (base^position) से गुणा कर जोड़ दिया जाता है। चूँकि 8 = 2^3 और 16 = 2^4 होता है, इसलिए बाइनरी और ऑक्टल/हेक्स के बीच रूपांतरण सीधे बिट समूह बनाकर बेहद तेज़ी से किया जा सकता है।',
        en: 'To convert binary, octal, or hexadecimal back to decimal, multiply each digit by its positional weight (base^position) and sum the products. Because 8 = 2^3 and 16 = 2^4, direct conversion between binary and octal/hex uses fast 3-bit or 4-bit grouping without passing through decimal.',
        simpleHi: 'वापस Decimal में आना तो और भी सीधा है—हर अंक को उसकी जगह की पावर (Binary में 1, 2, 4, 8, 16...) से गुणा करके सब जोड़ दो। और हाँ, एक शॉर्टकट जो परीक्षा और प्रैक्टिकल दोनों में बहुत समय बचाता है: Binary से Octal बदलने के लिए दाईं ओर से 3-3 बिट के जोड़े बनाओ (क्योंकि 2³ = 8), और Binary से Hex के लिए 4-4 बिट के जोड़े बनाओ (क्योंकि 2⁴ = 16)। डेसिमल के चक्कर में पड़ने की कोई ज़रूरत ही नहीं!',
        simpleEn: 'Going back to Decimal is super straightforward: multiply each digit by its place weight (in Binary that is 1, 2, 4, 8, 16... from right to left) and add them up. And here is the exam-saving shortcut: because 8 = 2³ and 16 = 2⁴, you can jump straight between Binary and Octal by grouping bits in threes from the right, and between Binary and Hex by grouping bits in fours—no Decimal detour required!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'बाइनरी से ऑक्टल: दाएँ से बाएँ 3-3 बिट्स का समूह बनाएँ। जैसे (110101)2 = [110][101] = (65)8।',
          en: 'Binary to Octal: group bits in threes from right to left. E.g., (110101)2 = [110][101] = (65)8.',
        ),
        BilingualText(
          hi: 'बाइनरी से हेक्स: दाएँ से बाएँ 4-4 बिट्स का समूह बनाएँ। जैसे (10111110)2 = [1011][1110] = (BE)16।',
          en: 'Binary to Hex: group bits in fours from right to left. E.g., (10111110)2 = [1011][1110] = (BE)16.',
        ),
        BilingualText(
          hi: 'ऑक्टल से हेक्स: पहले ऑक्टल को 3-बिट बाइनरी में बदलें, फिर 4-बिट समूह बनाकर हेक्स लिखें।',
          en: 'Octal to Hex: expand each octal digit to 3 bits, then regroup into 4-bit hex nibbles.',
        ),
      ],
      example: BilingualText(
        hi: '(2A)16 को डेसिमल में: 2×16^1 + 10×16^0 = 32 + 10 = (42)10।',
        en: '(2A)16 to decimal: 2×16^1 + 10×16^0 = 32 + 10 = (42)10.',
      ),
    ),
    NoteSection(
      id: 'dca_1_n9',
      tag: BilingualText(hi: 'बाइनरी गणित', en: 'Binary Arithmetic'),
      heading: BilingualText(
        hi: '9. बाइनरी जोड़, घटाव और 1\'s/2\'s कॉम्प्लिमेंट',
        en: '9. Binary Addition, Subtraction & 1\'s/2\'s Complement',
      ),
      content: BilingualText(
        hi: 'बाइनरी जोड़ में केवल चार नियम होते हैं: 0+0=0, 0+1=1, 1+0=1 और 1+1=10 (0 लिखें, 1 कैरी)। कंप्यूटर नकारात्मक संख्याओं को दर्शाने और घटाव को जोड़ के रूप में हल करने के लिए कॉम्प्लिमेंट प्रणाली का उपयोग करते हैं। 1\'s कॉम्प्लिमेंट में हर 0 को 1 और 1 को 0 बदला जाता है, जबकि 2\'s कॉम्प्लिमेंट में 1\'s कॉम्प्लिमेंट में 1 जोड़ा जाता है।',
        en: 'Binary addition follows four basic rules: 0+0=0, 0+1=1, 1+0=1, and 1+1=10 (write 0, carry 1). Computers represent signed negative integers and convert subtraction into addition using complements. The 1\'s complement flips every bit (0↔1), and the 2\'s complement equals the 1\'s complement plus 1.',
        simpleHi: 'Binary जोड़ने का नियम तो सिर्फ एक लाइन में याद हो जाएगा: 1+1 होता है 10 (यानी 0 लिखो और 1 हासिल आगे भेज दो)। मज़ेदार बात यह है कि कंप्यूटर के अंदर अलग से "घटाने" वाला सर्किट नहीं होता—वह 2\'s Complement की ट्रिक से घटाव को भी जोड़ बनाकर हल कर लेता है! बस दो स्टेप हैं: पहले हर बिट पलट दो (0 को 1 और 1 को 0 — यही 1\'s complement है), और फिर उसमें 1 जोड़ दो (यही 2\'s complement है)। इससे नेगेटिव नंबर भी एकदम साफ-सुथरे ढंग से स्टोर होते हैं।',
        simpleEn: 'You only need one quirk to add in Binary: 1 + 1 equals 10 (write down 0, carry 1 to the next column). Here is the clever part: computers do not even need a separate subtraction circuit! Using 2\'s complement, they turn subtraction into simple addition. Just flip every bit (0 becomes 1, 1 becomes 0—that is 1\'s complement), then add 1 to get the 2\'s complement. It also gives zero one clean representation, so modern CPUs love it.',
      ),
      codeSnippet: '''Binary Addition Example:
    1 0 1 1  (11)
  + 0 1 1 0  ( 6)
  ---------
  1 0 0 0 1  (17)

2's Complement of 0101 (5):
  Step 1 (1's comp): 1010
  Step 2 (+1)      : 1011  (-5 in 4-bit signed 2's complement)''',
      keyPoints: [
        BilingualText(
          hi: '2\'s कॉम्प्लिमेंट में शून्य का केवल एक ही निरूपण होता है, इसलिए आधुनिक CPU यही उपयोग करते हैं।',
          en: '2\'s complement has only one representation of zero, making it standard in modern CPUs.',
        ),
        BilingualText(
          hi: 'सबसे बायाँ बिट (MSB) साइन बिट कहलाता है: 0 धनात्मक और 1 ऋणात्मक दर्शाता है।',
          en: 'The Most Significant Bit (MSB) acts as the sign bit: 0 for positive, 1 for negative.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n10',
      tag: BilingualText(hi: 'कैरेक्टर कोड', en: 'Encoding'),
      heading: BilingualText(
        hi: '10. कैरेक्टर कोडिंग: ASCII, BCD और Unicode',
        en: '10. Character Encoding: ASCII, BCD & Unicode',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर केवल संख्याएँ संग्रहीत कर सकता है, इसलिए अक्षरों और चिह्नों को विशेष कोडिंग मानकों द्वारा बाइनरी में बदला जाता है। ASCII (American Standard Code for Information Interchange) 7-बिट कोड है जो 128 कैरेक्टर दर्शाता है। Unicode (जैसे UTF-8, UTF-16) विश्व की सभी भाषाओं, जिनमें हिंदी देवनागरी भी शामिल है, के लाखों चिह्नों को मानक कोड देता है।',
        en: 'Because computers store only numbers, text characters and symbols are mapped to binary codes via encoding standards. ASCII is a 7-bit standard representing 128 characters. Unicode (e.g., UTF-8, UTF-16) assigns unique code points to characters across nearly every world writing system, including Hindi Devanagari and emojis.',
        simpleHi: 'कंप्यूटर को "A", "क" या इमोजी कुछ समझ नहीं आता—उसे तो बस नंबर की चिट चाहिए! इसी के लिए Character Encoding बनी है। ASCII एक पुराना और आसान टेबल है जिसमें इंग्लिश के अक्षरों, नंबरों और चिह्नों के 128 कोड तय हैं (जैसे A का मतलब 65 और a का 97)। लेकिन दुनिया में हिंदी, अरबी, जापानी और इमोजी भी तो हैं! इसलिए Unicode (खासकर UTF-8) बनाया गया, जो एक विशाल इंटरनेशनल डिक्शनरी की तरह हर भाषा के हर अक्षर को अपना यूनिक नंबर देता है।',
        simpleEn: 'A computer has no idea what the letter "A", a Hindi character, or a smiley emoji looks like—it only stores numbers. Encoding standards act like a secret codebook. ASCII is the classic 7-bit codebook with 128 English letters and symbols (A = 65, a = 97, 0 = 48). To cover Hindi Devanagari, Japanese, Arabic, and emojis too, the world adopted Unicode (especially UTF-8), a giant universal codebook giving every character its own unique number.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ASCII में \'A\' = 65, \'a\' = 97 और \'0\' = 48 होता है।',
          en: 'In ASCII, \'A\' = 65, \'a\' = 97, and \'0\' = 48.',
        ),
        BilingualText(
          hi: 'BCD (Binary Coded Decimal) में प्रत्येक डेसिमल अंक (0–9) को 4 बिट में दर्शाया जाता है।',
          en: 'In BCD (Binary Coded Decimal), each decimal digit (0–9) is encoded in 4 bits.',
        ),
        BilingualText(
          hi: 'UTF-8 वेब का सबसे लोकप्रिय वेरिएबल-लेंथ Unicode एन्कोडिंग मानक है।',
          en: 'UTF-8 is the dominant variable-length Unicode encoding on the web.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n11',
      tag: BilingualText(hi: 'लॉजिक गेट्स', en: 'Logic Gates'),
      heading: BilingualText(
        hi: '11. बेसिक लॉजिक गेट्स: AND, OR और NOT',
        en: '11. Basic Logic Gates: AND, OR & NOT',
      ),
      content: BilingualText(
        hi: 'लॉजिक गेट्स इलेक्ट्रॉनिक सर्किट होते हैं जो एक या अधिक बाइनरी इनपुट पर बूलियन लॉजिक नियम लगाकर एक बाइनरी आउटपुट देते हैं। AND, OR और NOT तीन मूलभूत गेट्स हैं जिनसे जटिल सर्किट जैसे Adder, Multiplexer और ALU बनाए जाते हैं।',
        en: 'Logic gates are electronic circuits that apply Boolean algebra to one or more binary inputs to produce a single binary output. AND, OR, and NOT are the three fundamental gates from which adders, multiplexers, and complete ALUs are constructed.',
        simpleHi: 'लॉजिक गेट्स को तीन छोटे पहरेदार समझ लीजिए जो 0 और 1 पर फैसला लेते हैं। AND गेट बड़ा सख्त है—जब तक सारे इनपुट 1 (ON) न हों, यह आउटपुट 1 नहीं देगा (जैसे दो ताले एक साथ खुलें तभी दरवाज़ा खुले)। OR गेट उदार है—कोई भी एक इनपुट 1 हो गया तो आउटपुट 1 दे देता है। और NOT गेट हमेशा उल्टा चलता है—1 दोगे तो 0, और 0 दोगे तो 1! इन्हीं तीन छोटे टुकड़ों को जोड़कर CPU का पूरा ALU तैयार होता है।',
        simpleEn: 'Picture Logic Gates as tiny decision-making switches for 0s and 1s. The AND gate is strict: it outputs 1 only when ALL inputs are 1 (like needing two keys at once to open a vault). The OR gate is relaxed: if at least ONE input is 1, it outputs 1. And the NOT gate is a pure rebel—feed it 1 and it returns 0, feed it 0 and it returns 1. Stack enough of these three simple gates together and you can build an entire CPU!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'AND गेट (Y = A·B): आउटपुट तभी 1 होगा जब सभी इनपुट 1 हों।',
          en: 'AND Gate (Y = A·B): output is 1 only when all inputs are 1.',
        ),
        BilingualText(
          hi: 'OR गेट (Y = A+B): यदि कोई भी एक इनपुट 1 हो तो आउटपुट 1 होता है।',
          en: 'OR Gate (Y = A+B): output is 1 if at least one input is 1.',
        ),
        BilingualText(
          hi: 'NOT गेट / Inverter (Y = A\'): इनपुट को उलट देता है (0 का 1 और 1 का 0)।',
          en: 'NOT Gate / Inverter (Y = A\'): outputs the logical opposite of its single input.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n12',
      tag: BilingualText(hi: 'यूनिवर्सल गेट्स', en: 'Universal Gates'),
      heading: BilingualText(
        hi: '12. यूनिवर्सल व विशेष गेट्स: NAND, NOR, XOR और XNOR',
        en: '12. Universal & Special Gates: NAND, NOR, XOR & XNOR',
      ),
      content: BilingualText(
        hi: 'NAND और NOR को यूनिवर्सल गेट्स कहा जाता है क्योंकि केवल इन्हीं में से किसी एक का उपयोग करके AND, OR, NOT सहित कोई भी डिजिटल लॉजिक सर्किट बनाया जा सकता है। XOR (Exclusive-OR) का आउटपुट तब 1 होता है जब दोनों इनपुट भिन्न हों, इसलिए यह बाइनरी जोड़ (Half Adder) और पेरिटी जाँच में महत्वपूर्ण है।',
        en: 'NAND and NOR are called Universal Gates because any Boolean function—including AND, OR, and NOT—can be implemented using only NAND gates or only NOR gates. The XOR (Exclusive-OR) gate outputs 1 when its inputs differ, making it vital for binary adders and parity error checking.',
        simpleHi: 'NAND और NOR को "ऑल-राउंडर" या Universal Gates कहते हैं—क्योंकि सिर्फ अकेले NAND (या सिर्फ अकेले NOR) की मदद से आप AND, OR, NOT और यहाँ तक कि पूरा कंप्यूटर सर्किट बना सकते हैं! फैक्ट्री में चिप बनाना इससे सस्ता और आसान हो जाता है। और XOR गेट बड़ा खास है—यह तभी 1 देता है जब दोनों इनपुट एक-दूसरे से अलग हों (जैसे एक 0 और दूसरा 1)। इसीलिए बाइनरी जोड़ने वाले Adder सर्किट और गलती पकड़ने (parity check) में XOR खूब काम आता है।',
        simpleEn: 'NAND and NOR are the LEGO bricks of electronics—called Universal Gates because you can build ANY circuit (including AND, OR, and NOT) using only NAND gates or only NOR gates, which makes manufacturing chips cheaper and simpler. Then there is XOR, the "different-detector": it outputs 1 only when its two inputs do not match (one 0, one 1). That makes XOR perfect for binary addition and error checking.',
      ),
      advantages: [
        BilingualText(
          hi: 'NAND/NOR से चिप निर्माण सस्ता और एकसमान (standardized) होता है।',
          en: 'Implementing circuits with NAND/NOR simplifies and reduces IC manufacturing cost.',
        ),
        BilingualText(
          hi: 'XOR गेट बिट तुलना और एरर डिटेक्शन (Parity Check) में अत्यधिक उपयोगी है।',
          en: 'XOR enables fast equality comparison and parity-based error detection.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'बड़े सर्किट को केवल NAND/NOR से बनाने पर गेट संख्या व विलंब (Propagation Delay) बढ़ सकता है।',
          en: 'Expressing complex logic solely with NAND/NOR can increase gate count and propagation delay.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_1_n13',
      tag: BilingualText(hi: 'बूलियन नियम', en: 'Boolean Laws'),
      heading: BilingualText(
        hi: '13. बूलियन बीजगणित और डी मॉर्गन के नियम',
        en: '13. Boolean Algebra & De Morgan\'s Laws',
      ),
      content: BilingualText(
        hi: 'बूलियन बीजगणित डिजिटल सर्किट को सरल (simplify) करने की गणितीय विधि है, जिससे कम गेट्स और कम बिजली खपत में वही कार्य होता है। डी मॉर्गन के दोनों प्रमेय NAND/NOR रूपांतरण के लिए अत्यंत महत्वपूर्ण हैं।',
        en: 'Boolean algebra provides rules to simplify digital logic expressions, reducing gate count and power consumption without changing circuit behavior. De Morgan\'s two theorems are essential for converting between AND/OR and NAND/NOR forms.',
        simpleHi: 'बूलियन अलजेब्रा को सर्किट को "शॉर्ट और स्मार्ट" बनाने की गणित समझ लीजिए। अगर कोई काम 10 गेट्स की बजाय सिर्फ 3 गेट्स से हो जाए, तो चिप सस्ती भी बनेगी, तेज़ भी चलेगी और बिजली भी कम खाएगी! इसमें De Morgan\'s Laws सबसे काम की ट्रिक हैं—आसान भाषा में याद रखो: "लाइन तोड़ो और निशान पलट दो" (Break the bar, change the sign)। बस इसी नियम से AND वाला काम OR में और NAND/NOR में चुटकियों में बदल जाता है।',
        simpleEn: 'Boolean algebra is basically a shortcut toolkit for shrinking bulky circuits. If 3 logic gates can do the exact same job as 10, your chip becomes cheaper, faster, and cooler! The star players here are De Morgan\'s Laws. Remember the handy classroom chant: "Break the bar, flip the sign"—turn a barred AND into OR of bars, and a barred OR into AND of bars. That simple rule makes converting circuits to NAND/NOR effortless.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'पहला डी मॉर्गन नियम: (A·B)\' = A\' + B\' (NAND एक बबल्ड-OR के बराबर है)।',
          en: 'First De Morgan\'s Law: (A·B)\' = A\' + B\' (NAND equals a bubbled-OR).',
        ),
        BilingualText(
          hi: 'दूसरा डी मॉर्गन नियम: (A+B)\' = A\' · B\' (NOR एक बबल्ड-AND के बराबर है)।',
          en: 'Second De Morgan\'s Law: (A+B)\' = A\' · B\' (NOR equals a bubbled-AND).',
        ),
        BilingualText(
          hi: 'पहचान नियम: A + 0 = A, A · 1 = A, A + A\' = 1, A · A\' = 0।',
          en: 'Identity & Complement laws: A + 0 = A, A · 1 = A, A + A\' = 1, A · A\' = 0.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'रेडिक्स / आधार (Radix / Base)', en: 'Radix / Base'),
      definition: BilingualText(
        hi: 'किसी नंबर सिस्टम में उपलब्ध कुल विशिष्ट अंकों की संख्या (जैसे बाइनरी=2, हेक्स=16)।',
        en: 'The total number of unique digits/symbols used in a positional number system (e.g., Binary=2, Hex=16).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'MSB व LSB', en: 'MSB & LSB'),
      definition: BilingualText(
        hi: 'बाइनरी संख्या का सबसे बायाँ (अधिकतम भार वाला) बिट MSB और सबसे दायाँ (न्यूनतम भार वाला) बिट LSB कहलाता है।',
        en: 'In binary, the leftmost bit with highest positional weight is the Most Significant Bit (MSB); the rightmost bit is the Least Significant Bit (LSB).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'निबल (Nibble)', en: 'Nibble'),
      definition: BilingualText(
        hi: '4 बिट्स का समूह, जो ठीक एक हेक्साडेसिमल अंक के बराबर होता है।',
        en: 'A group of 4 bits, corresponding exactly to one hexadecimal digit.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ट्रुथ टेबल (Truth Table)', en: 'Truth Table'),
      definition: BilingualText(
        hi: 'वह सारणी जो किसी लॉजिक गेट या सर्किट के सभी संभावित इनपुट संयोजनों और उनके संबंधित आउटपुट दर्शाती है।',
        en: 'A tabular listing of every possible input combination and the resulting output of a logic gate or circuit.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रजिस्टर (Register)', en: 'Register'),
      definition: BilingualText(
        hi: 'CPU के अंदर मौजूद उच्च गति वाली अस्थायी स्टोरेज इकाई।',
        en: 'A small, ultra-fast temporary storage location located directly inside the CPU.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सिस्टम बस (System Bus)', en: 'System Bus'),
      definition: BilingualText(
        hi: 'CPU, मेमोरी और पेरिफेरल डिवाइस के बीच डेटा, एड्रेस और कंट्रोल सिग्नल ले जाने वाला संचार मार्ग।',
        en: 'A shared set of conductive pathways carrying data, addresses, and control signals between CPU, memory, and I/O.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: '2\'s कॉम्प्लिमेंट', en: '2\'s Complement'),
      definition: BilingualText(
        hi: 'बाइनरी संख्या के सभी बिट उलटकर उसमें 1 जोड़ने से प्राप्त ऋणात्मक संख्या निरूपण विधि।',
        en: 'A signed binary representation formed by inverting all bits (1\'s complement) and adding 1.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'चार प्रमुख नंबर सिस्टम की तुलना',
        en: 'Comparison of Four Major Number Systems',
      ),
      headers: [
        BilingualText(hi: 'सिस्टम', en: 'System'),
        BilingualText(hi: 'आधार (Base)', en: 'Base'),
        BilingualText(hi: 'अंक / प्रतीक', en: 'Digits / Symbols'),
        BilingualText(hi: 'उदाहरण (15 का मान)', en: 'Value of 15'),
      ],
      rows: [
        [
          BilingualText(hi: 'बाइनरी', en: 'Binary'),
          BilingualText(hi: '2', en: '2'),
          BilingualText(hi: '0, 1', en: '0, 1'),
          BilingualText(hi: '(1111)2', en: '(1111)2'),
        ],
        [
          BilingualText(hi: 'ऑक्टल', en: 'Octal'),
          BilingualText(hi: '8', en: '8'),
          BilingualText(hi: '0–7', en: '0–7'),
          BilingualText(hi: '(17)8', en: '(17)8'),
        ],
        [
          BilingualText(hi: 'डेसिमल', en: 'Decimal'),
          BilingualText(hi: '10', en: '10'),
          BilingualText(hi: '0–9', en: '0–9'),
          BilingualText(hi: '(15)10', en: '(15)10'),
        ],
        [
          BilingualText(hi: 'हेक्साडेसिमल', en: 'Hexadecimal'),
          BilingualText(hi: '16', en: '16'),
          BilingualText(hi: '0–9, A–F', en: '0–9, A–F'),
          BilingualText(hi: '(F)16', en: '(F)16'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: '2-इनपुट लॉजिक गेट्स की संयुक्त ट्रुथ टेबल',
        en: 'Combined Truth Table of 2-Input Logic Gates',
      ),
      headers: [
        BilingualText(hi: 'A, B', en: 'A, B'),
        BilingualText(hi: 'AND', en: 'AND'),
        BilingualText(hi: 'OR', en: 'OR'),
        BilingualText(hi: 'NAND / NOR / XOR', en: 'NAND / NOR / XOR'),
      ],
      rows: [
        [
          BilingualText(hi: '0, 0', en: '0, 0'),
          BilingualText(hi: '0', en: '0'),
          BilingualText(hi: '0', en: '0'),
          BilingualText(hi: '1 / 1 / 0', en: '1 / 1 / 0'),
        ],
        [
          BilingualText(hi: '0, 1', en: '0, 1'),
          BilingualText(hi: '0', en: '0'),
          BilingualText(hi: '1', en: '1'),
          BilingualText(hi: '1 / 0 / 1', en: '1 / 0 / 1'),
        ],
        [
          BilingualText(hi: '1, 0', en: '1, 0'),
          BilingualText(hi: '0', en: '0'),
          BilingualText(hi: '1', en: '1'),
          BilingualText(hi: '1 / 0 / 1', en: '1 / 0 / 1'),
        ],
        [
          BilingualText(hi: '1, 1', en: '1, 1'),
          BilingualText(hi: '1', en: '1'),
          BilingualText(hi: '1', en: '1'),
          BilingualText(hi: '0 / 0 / 0', en: '0 / 0 / 0'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'तीन सिस्टम बस संरचना',
        en: 'Three-Bus System Architecture',
      ),
      ascii: '''+--------+         Address Bus (Unidirectional)        +--------+
|        | ------------------------------------------> |        |
|  CPU   |          Data Bus (Bidirectional)           | Memory |
|        | <=========================================> |  & I/O |
|        |        Control Bus (Read/Write/IRQ)         |        |
+--------+ <-----------------------------------------> +--------+''',
      caption: BilingualText(
        hi: 'एड्रेस बस केवल एक दिशा (CPU से मेमोरी/I/O) में जाती है जबकि डेटा बस द्वि-दिशात्मक होती है।',
        en: 'Address bus flows one-way from CPU to memory/I/O, while the data bus transfers data in both directions.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'लॉजिक गेट प्रतीक (ASCII)',
        en: 'Basic Logic Gate Symbols (ASCII)',
      ),
      ascii: '''AND:  A ---|    )--- Y = A.B        OR:  A ---\\    )--- Y = A+B
      B ---|___)                         B ---/___)

NOT:  A ---|>o--- Y = A'            XOR: A --))   )--- Y = A (+) B
                                         B --))/__)''',
      caption: BilingualText(
        hi: 'प्रमुख डिजिटल गेट्स और उनके बूलियन आउटपुट व्यंजक।',
        en: 'Key digital logic gates and their Boolean output expressions.',
      ),
    ),
  ],
  shortcuts: [
    'Windows Calculator Programmer Mode: Alt + 3 (BIN/OCT/DEC/HEX conversion)',
    '4 bits = 1 Nibble = 1 Hexadecimal digit (0-F)',
    '3 bits = 1 Octal digit (0-7)',
    '8 bits = 1 Byte = 2 Hexadecimal digits',
    'Addressable Memory = 2^(Address Bus Width)',
    '2\'s Complement = (Invert all bits) + 1',
    'De Morgan: (A·B)\' = A\' + B\'  |  (A+B)\' = A\' · B\'',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'वॉन न्यूमैन आर्किटेक्चर में डेटा और प्रोग्राम दोनों एक ही मुख्य मेमोरी में संग्रहीत होते हैं।',
      en: 'In Von Neumann architecture, both data and program instructions share the same main memory.',
    ),
    BilingualText(
      hi: 'CPU का Fetch-Decode-Execute चक्र हर सेकंड अरबों बार निर्देश प्रोसेस करता है।',
      en: 'The CPU Fetch-Decode-Execute cycle processes instructions billions of times per second.',
    ),
    BilingualText(
      hi: 'सिस्टम बस के तीन भाग हैं: एड्रेस बस (एक-दिशात्मक), डेटा बस (द्वि-दिशात्मक) और कंट्रोल बस।',
      en: 'The system bus consists of the unidirectional address bus, bidirectional data bus, and control bus.',
    ),
    BilingualText(
      hi: 'डेसिमल से अन्य आधार में बदलने हेतु बार-बार विभाजन और वापस लाने हेतु स्थानीय मान गुणा विधि उपयोग होती है।',
      en: 'Decimal-to-base conversion uses repeated division, while base-to-decimal uses positional weight summation.',
    ),
    BilingualText(
      hi: 'ऑक्टल के लिए 3-बिट समूह और हेक्साडेसिमल के लिए 4-बिट समूह बनाकर सीधा रूपांतरण किया जाता है।',
      en: 'Direct binary conversion uses 3-bit groups for octal and 4-bit groups for hexadecimal.',
    ),
    BilingualText(
      hi: 'NAND और NOR यूनिवर्सल गेट्स हैं जिनसे कोई भी बूलियन सर्किट बनाया जा सकता है।',
      en: 'NAND and NOR are universal gates capable of building any digital logic circuit.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_1_p1',
      title: BilingualText(
        hi: 'प्रैक्टिकल 1: मैनुअल और कैलकुलेटर द्वारा नंबर सिस्टम रूपांतरण',
        en: 'Practical 1: Manual & Calculator Verification of Base Conversions',
      ),
      objective: BilingualText(
        hi: 'दी गई संख्याओं को बाइनरी, ऑक्टल, डेसिमल और हेक्साडेसिमल में मैनुअली बदलकर Windows Calculator (Programmer Mode) से सत्यापित करना।',
        en: 'Convert given integers manually between binary, octal, decimal, and hexadecimal, then verify results using Windows Calculator in Programmer Mode.',
      ),
      toolName: 'Notebook + Windows Calculator (Alt+3)',
      duration: '30 min',
      steps: [
        BilingualText(
          hi: 'कॉपी में डेसिमल संख्याएँ 45, 128 और 255 लिखें।',
          en: 'Write down the decimal numbers 45, 128, and 255 in your lab notebook.',
        ),
        BilingualText(
          hi: 'बार-बार 2 से भाग देकर तीनों का बाइनरी मान निकालें।',
          en: 'Use repeated division by 2 to compute the binary equivalent of each number.',
        ),
        BilingualText(
          hi: 'प्राप्त बाइनरी को दाएँ से 3-बिट और 4-बिट में बाँटकर क्रमशः ऑक्टल और हेक्साडेसिमल लिखें।',
          en: 'Group the binary digits in 3s for octal and 4s for hexadecimal from right to left.',
        ),
        BilingualText(
          hi: 'Windows में `calc` खोलें और Alt+3 दबाकर Programmer Mode चुनें।',
          en: 'Launch `calc` in Windows and press Alt+3 to switch to Programmer Mode.',
        ),
        BilingualText(
          hi: 'DEC पर क्लिक कर 45, 128 और 255 टाइप करें और BIN, OCT तथा HEX आउटपुट मिलाएँ।',
          en: 'Select DEC, enter 45, 128, and 255, and verify the displayed BIN, OCT, and HEX values.',
        ),
        BilingualText(
          hi: 'चारों मानों की तुलनात्मक सत्यापन तालिका तैयार करें।',
          en: 'Record a verified conversion summary table showing all four bases.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: '45 = (101101)2 = (55)8 = (2D)16; 128 = (10000000)2 = (200)8 = (80)16; 255 = (11111111)2 = (377)8 = (FF)16।',
        en: '45 = (101101)2 = (55)8 = (2D)16; 128 = (10000000)2 = (200)8 = (80)16; 255 = (11111111)2 = (377)8 = (FF)16.',
      ),
    ),
    PracticalTask(
      id: 'dca_1_p2',
      title: BilingualText(
        hi: 'प्रैक्टिकल 2: 2-इनपुट लॉजिक गेट्स की ट्रुथ टेबल व सत्यापन',
        en: 'Practical 2: Truth Table Construction & Universal Gate Verification',
      ),
      objective: BilingualText(
        hi: 'केवल NAND गेट से NOT, AND और OR गेट बनाने के बूलियन समीकरणों को ट्रुथ टेबल द्वारा सिद्ध करना।',
        en: 'Verify Boolean equations for building NOT, AND, and OR gates using only NAND gates via truth tables.',
      ),
      toolName: 'Logic Simulator / Lab Notebook',
      duration: '25 min',
      steps: [
        BilingualText(
          hi: 'दो इनपुट A व B के चारों संयोजन (00, 01, 10, 11) लिखें।',
          en: 'List all four combinations of inputs A and B (00, 01, 10, 11).',
        ),
        BilingualText(
          hi: 'NAND(A, A) का आउटपुट निकालें और जाँचें कि यह NOT(A) के बराबर है।',
          en: 'Evaluate NAND(A, A) and confirm it matches NOT(A).',
        ),
        BilingualText(
          hi: 'दो NAND गेट जोड़कर NAND(NAND(A,B), NAND(A,B)) की गणना करें और AND(A,B) से मिलाएँ।',
          en: 'Compute NAND(NAND(A,B), NAND(A,B)) and verify it matches AND(A,B).',
        ),
        BilingualText(
          hi: 'डी मॉर्गन नियम द्वारा NAND(NAND(A,A), NAND(B,B)) का मान निकालकर OR(A,B) से मिलाएँ।',
          en: 'Evaluate NAND(NAND(A,A), NAND(B,B)) and confirm it matches OR(A,B).',
        ),
        BilingualText(
          hi: 'सभी निष्कर्षों को सिमुलेटर या आरेख सहित लैब फाइल में दर्ज करें।',
          en: 'Document the verified truth tables and circuit diagrams in your lab record.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'तीनों बेसिक गेट्स के आउटपुट केवल NAND गेट संयोजन से 100% मेल खाते हैं।',
        en: 'All three basic gate truth tables match the NAND-only implementations exactly.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि किसी सिस्टम में 20-बिट एड्रेस बस है, तो वह अधिकतम कितनी मेमोरी लोकेशन संबोधित कर सकता है?',
        en: 'If a system has a 20-bit address bus, what is the maximum memory it can address (assuming byte-addressable RAM)?',
      ),
      answer: BilingualText(
        hi: 'अधिकतम लोकेशन = 2^20 = 1,048,576 बाइट्स = 1 MB।',
        en: 'Maximum addressable locations = 2^20 = 1,048,576 bytes = 1 MB.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: '(3B)16 को पहले बाइनरी और फिर डेसिमल में बदलकर दिखाएँ।',
        en: 'Convert (3B)16 first to binary and then to decimal with steps.',
      ),
      answer: BilingualText(
        hi: '3 = 0011 और B(11) = 1011, अतः बाइनरी = (00111011)2। डेसिमल: 3×16 + 11×1 = 48 + 11 = (59)10।',
        en: '3 = 0011 and B(11) = 1011, so binary = (00111011)2. Decimal: 3×16 + 11×1 = 48 + 11 = (59)10.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'रंग कोड #FF0080 हेक्साडेसिमल में क्यों लिखा जाता है, बाइनरी में क्यों नहीं?',
        en: 'Why are color codes like #FF0080 written in hexadecimal rather than binary?',
      ),
      answer: BilingualText(
        hi: 'क्योंकि 24-बिट RGB रंग को बाइनरी में लिखने पर 24 अंक लिखने पड़ते हैं, जबकि 4-बिट = 1 हेक्स अंक के कारण वही मान मात्र 6 संक्षिप्त व पढ़ने योग्य अंकों में आ जाता है।',
        en: 'A 24-bit RGB color requires 24 binary digits, whereas hexadecimal compresses every 4 bits into 1 digit, expressing the exact same value in just 6 readable characters.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'dca_1_q1',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'वॉन न्यूमैन आर्किटेक्चर की मुख्य विशेषता क्या है?',
        en: 'What is the defining feature of Von Neumann architecture?',
      ),
      options: [
        BilingualText(hi: 'डेटा और निर्देश एक ही मेमोरी में रहते हैं', en: 'Data and instructions share the same main memory'),
        BilingualText(hi: 'डेटा के लिए कोई RAM नहीं होती', en: 'No RAM is used for data'),
        BilingualText(hi: 'केवल ऑक्टल नंबर सिस्टम उपयोग होता है', en: 'Only the octal number system is used'),
        BilingualText(hi: 'इसमें कंट्रोल यूनिट नहीं होती', en: 'It lacks a Control Unit'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'स्टोर्ड-प्रोग्राम मॉडल के अनुसार डेटा व प्रोग्राम निर्देश दोनों एक ही मुख्य मेमोरी साझा करते हैं।',
        en: 'Under the stored-program concept, both program instructions and data reside in the same memory.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q2',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा रजिस्टर अगले निष्पादित होने वाले निर्देश का पता (Address) रखता है?',
        en: 'Which register holds the address of the next instruction to be executed?',
      ),
      options: [
        BilingualText(hi: 'Accumulator', en: 'Accumulator'),
        BilingualText(hi: 'Instruction Register', en: 'Instruction Register'),
        BilingualText(hi: 'Program Counter (PC)', en: 'Program Counter (PC)'),
        BilingualText(hi: 'Flag Register', en: 'Flag Register'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Program Counter (PC) सदैव अगले निर्देश का मेमोरी एड्रेस संग्रहीत करता है।',
        en: 'The Program Counter (PC) always points to the memory address of the next instruction.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q3',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी बस एक-दिशात्मक (Unidirectional) होती है?',
        en: 'Which of the following buses is unidirectional?',
      ),
      options: [
        BilingualText(hi: 'Data Bus', en: 'Data Bus'),
        BilingualText(hi: 'Address Bus', en: 'Address Bus'),
        BilingualText(hi: 'USB Bus', en: 'USB Bus'),
        BilingualText(hi: 'External Network Bus', en: 'External Network Bus'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'एड्रेस बस केवल CPU से मेमोरी या I/O डिवाइस की दिशा में एड्रेस भेजती है।',
        en: 'The address bus sends memory addresses one-way from the CPU to memory or I/O devices.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q4',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'हेक्साडेसिमल नंबर सिस्टम का आधार (Base) कितना होता है?',
        en: 'What is the base (radix) of the hexadecimal number system?',
      ),
      options: [
        BilingualText(hi: '2', en: '2'),
        BilingualText(hi: '8', en: '8'),
        BilingualText(hi: '10', en: '10'),
        BilingualText(hi: '16', en: '16'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'हेक्साडेसिमल में 16 प्रतीक (0–9 तथा A–F) होते हैं।',
        en: 'Hexadecimal uses 16 unique symbols: digits 0–9 and letters A–F.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q5',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'डेसिमल संख्या (13)10 का बाइनरी मान क्या होगा?',
        en: 'What is the binary equivalent of decimal (13)10?',
      ),
      options: [
        BilingualText(hi: '1011', en: '1011'),
        BilingualText(hi: '1101', en: '1101'),
        BilingualText(hi: '1110', en: '1110'),
        BilingualText(hi: '1001', en: '1001'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '13 = 8 + 4 + 0 + 1 = (1101)2।',
        en: '13 = 8 + 4 + 0 + 1 = (1101)2.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q6',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'हेक्साडेसिमल अंक "C" डेसिमल में किसके बराबर होता है?',
        en: 'Which decimal value corresponds to the hexadecimal digit "C"?',
      ),
      options: [
        BilingualText(hi: '10', en: '10'),
        BilingualText(hi: '11', en: '11'),
        BilingualText(hi: '12', en: '12'),
        BilingualText(hi: '14', en: '14'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'A=10, B=11, C=12, D=13, E=14, F=15।',
        en: 'In hexadecimal, A=10, B=11, C=12, D=13, E=14, and F=15.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q7',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'बाइनरी संख्या (110010)2 का ऑक्टल मान क्या है?',
        en: 'What is the octal equivalent of binary (110010)2?',
      ),
      options: [
        BilingualText(hi: '52', en: '52'),
        BilingualText(hi: '62', en: '62'),
        BilingualText(hi: '64', en: '64'),
        BilingualText(hi: '72', en: '72'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '3-बिट समूह: [110]=6 और [010]=2, अतः (62)8।',
        en: 'Grouping in threes: [110]=6 and [010]=2, giving (62)8.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q8',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'बाइनरी में 1 + 1 का परिणाम क्या होता है?',
        en: 'What is the result of 1 + 1 in binary addition?',
      ),
      options: [
        BilingualText(hi: '2', en: '2'),
        BilingualText(hi: '11', en: '11'),
        BilingualText(hi: '10 (Sum 0, Carry 1)', en: '10 (Sum 0, Carry 1)'),
        BilingualText(hi: '01', en: '01'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'बाइनरी आधार 2 होने के कारण 1+1 = 0 लिखकर 1 कैरी आगे बढ़ाया जाता है।',
        en: 'In base 2, 1 + 1 produces sum 0 with a carry of 1, written as 10.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q9',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक हेक्साडेसिमल अंक को दर्शाने के लिए कितने बाइनरी बिट्स चाहिए?',
        en: 'How many binary bits are needed to represent one hexadecimal digit?',
      ),
      options: [
        BilingualText(hi: '2', en: '2'),
        BilingualText(hi: '3', en: '3'),
        BilingualText(hi: '4', en: '4'),
        BilingualText(hi: '8', en: '8'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'क्योंकि 2^4 = 16, इसलिए हर हेक्स अंक ठीक 4 बिट्स (1 निबल) का होता है।',
        en: 'Since 2^4 = 16, each hexadecimal digit maps to exactly 4 bits (1 nibble).',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q10',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किस लॉजिक गेट का आउटपुट केवल तभी 1 होता है जब सभी इनपुट 1 हों?',
        en: 'Which logic gate outputs 1 only when all of its inputs are 1?',
      ),
      options: [
        BilingualText(hi: 'OR', en: 'OR'),
        BilingualText(hi: 'AND', en: 'AND'),
        BilingualText(hi: 'XOR', en: 'XOR'),
        BilingualText(hi: 'NOR', en: 'NOR'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'AND गेट तार्किक गुणा (A·B) करता है; किसी एक इनपुट के 0 होने पर आउटपुट 0 हो जाता है।',
        en: 'The AND gate computes logical multiplication (A·B); any 0 input yields 0.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q11',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से किन्हें यूनिवर्सल लॉजिक गेट्स कहा जाता है?',
        en: 'Which pair are known as Universal Logic Gates?',
      ),
      options: [
        BilingualText(hi: 'AND और OR', en: 'AND and OR'),
        BilingualText(hi: 'XOR और XNOR', en: 'XOR and XNOR'),
        BilingualText(hi: 'NAND और NOR', en: 'NAND and NOR'),
        BilingualText(hi: 'NOT और AND', en: 'NOT and AND'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'केवल NAND या केवल NOR गेट से कोई भी लॉजिक सर्किट बनाया जा सकता है।',
        en: 'Any Boolean logic circuit can be constructed solely from NAND gates or solely from NOR gates.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q12',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'XOR गेट का आउटपुट 1 कब होता है (2 इनपुट के लिए)?',
        en: 'When does a 2-input XOR gate produce an output of 1?',
      ),
      options: [
        BilingualText(hi: 'जब दोनों इनपुट समान हों', en: 'When both inputs are the same'),
        BilingualText(hi: 'जब दोनों इनपुट भिन्न हों', en: 'When the two inputs differ'),
        BilingualText(hi: 'केवल जब दोनों 0 हों', en: 'Only when both inputs are 0'),
        BilingualText(hi: 'केवल जब दोनों 1 हों', en: 'Only when both inputs are 1'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'XOR (0,1) और (1,0) पर 1 देता है, तथा (0,0) व (1,1) पर 0 देता है।',
        en: 'XOR outputs 1 for (0,1) and (1,0), and 0 when inputs match.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q13',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'डी मॉर्गन के पहले नियम के अनुसार (A·B)\' किसके बराबर है?',
        en: 'According to De Morgan\'s first law, (A·B)\' equals what?',
      ),
      options: [
        BilingualText(hi: 'A\' · B\'', en: 'A\' · B\''),
        BilingualText(hi: 'A\' + B\'', en: 'A\' + B\''),
        BilingualText(hi: 'A + B', en: 'A + B'),
        BilingualText(hi: 'A · B', en: 'A · B'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '(A·B)\' = A\' + B\' डी मॉर्गन का प्रथम प्रमेय है।',
        en: '(A·B)\' = A\' + B\' is De Morgan\'s first theorem.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q14',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'मेमोरी पदानुक्रम में सबसे तेज़ मेमोरी कौन-सी होती है?',
        en: 'Which is the fastest memory in the computer memory hierarchy?',
      ),
      options: [
        BilingualText(hi: 'RAM', en: 'RAM'),
        BilingualText(hi: 'L3 Cache', en: 'L3 Cache'),
        BilingualText(hi: 'CPU Registers', en: 'CPU Registers'),
        BilingualText(hi: 'SSD', en: 'SSD'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'CPU के भीतर स्थित रजिस्टर्स को बिना किसी बस विलंब के एक्सेस किया जाता है।',
        en: 'Registers sit inside the CPU core and have the lowest latency in the hierarchy.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q15',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'मानक ASCII कोड में कुल कितने बिट्स उपयोग होते हैं?',
        en: 'How many bits does standard ASCII use per character?',
      ),
      options: [
        BilingualText(hi: '4 बिट्स', en: '4 bits'),
        BilingualText(hi: '7 बिट्स', en: '7 bits'),
        BilingualText(hi: '16 बिट्स', en: '16 bits'),
        BilingualText(hi: '32 बिट्स', en: '32 bits'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'मानक ASCII 7-बिट कोड है जो 2^7 = 128 कैरेक्टर दर्शाता है।',
        en: 'Standard ASCII is a 7-bit code representing 2^7 = 128 characters.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q16',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '8-बिट बाइनरी संख्या (1010)2 का 2\'s कॉम्प्लिमेंट (4-बिट में) क्या होगा?',
        en: 'What is the 4-bit 2\'s complement of (1010)2?',
      ),
      options: [
        BilingualText(hi: '0101', en: '0101'),
        BilingualText(hi: '0110', en: '0110'),
        BilingualText(hi: '1011', en: '1011'),
        BilingualText(hi: '0100', en: '0100'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '1\'s कॉम्प्लिमेंट = 0101; उसमें 1 जोड़ने पर 0110 मिलता है।',
        en: '1\'s complement of 1010 is 0101; adding 1 yields 0110.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q17',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑक्टल संख्या (25)8 का डेसिमल मान क्या होगा?',
        en: 'What is the decimal value of octal (25)8?',
      ),
      options: [
        BilingualText(hi: '19', en: '19'),
        BilingualText(hi: '21', en: '21'),
        BilingualText(hi: '23', en: '23'),
        BilingualText(hi: '25', en: '25'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '2×8^1 + 5×8^0 = 16 + 5 = 21।',
        en: '2×8^1 + 5×8^0 = 16 + 5 = 21.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q18',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इंस्ट्रक्शन चक्र का सही क्रम क्या है?',
        en: 'What is the correct sequence of the instruction cycle?',
      ),
      options: [
        BilingualText(hi: 'Execute -> Fetch -> Decode', en: 'Execute -> Fetch -> Decode'),
        BilingualText(hi: 'Decode -> Fetch -> Store', en: 'Decode -> Fetch -> Store'),
        BilingualText(hi: 'Fetch -> Decode -> Execute -> Store', en: 'Fetch -> Decode -> Execute -> Store'),
        BilingualText(hi: 'Store -> Decode -> Fetch', en: 'Store -> Decode -> Fetch'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'CPU पहले निर्देश लाता (Fetch) है, समझता (Decode) है, चलाता (Execute) है और फिर परिणाम सहेजता (Store) है।',
        en: 'The CPU fetches the instruction, decodes it, executes the operation, and stores the result.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q19',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा मानक हिंदी देवनागरी लिपि को डिजिटल रूप में सपोर्ट करता है?',
        en: 'Which encoding standard natively supports Hindi Devanagari script?',
      ),
      options: [
        BilingualText(hi: '4-bit BCD', en: '4-bit BCD'),
        BilingualText(hi: '7-bit ASCII', en: '7-bit ASCII'),
        BilingualText(hi: 'Unicode (UTF-8)', en: 'Unicode (UTF-8)'),
        BilingualText(hi: 'EBCDIC Basic', en: 'EBCDIC Basic'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Unicode विश्व की लगभग सभी लिपियों, जिसमें देवनागरी भी है, को विशिष्ट कोड देता है।',
        en: 'Unicode assigns unique code points to virtually all writing systems including Devanagari.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_q20',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '10-बिट एड्रेस बस अधिकतम कितनी मेमोरी लोकेशन एड्रेस कर सकती है?',
        en: 'How many memory locations can a 10-bit address bus address?',
      ),
      options: [
        BilingualText(hi: '512', en: '512'),
        BilingualText(hi: '1000', en: '1000'),
        BilingualText(hi: '1024', en: '1024'),
        BilingualText(hi: '2048', en: '2048'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '2^10 = 1024 मेमोरी लोकेशन।',
        en: 'An n-bit address bus addresses 2^n locations, so 2^10 = 1024.',
      ),
    ),
    // Fill in the Blanks (10)
    ExamQuestion(
      id: 'dca_1_fb1',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ऑक्टल नंबर सिस्टम का आधार ______ होता है।',
        en: 'The radix (base) of the octal number system is ______.',
      ),
      acceptedAnswers: ['8', 'eight'],
      explanation: BilingualText(
        hi: 'ऑक्टल में 0 से 7 तक कुल 8 अंक होते हैं।',
        en: 'Octal uses eight digits: 0 through 7.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb2',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '4 बिट्स के समूह को एक ______ कहा जाता है।',
        en: 'A group of 4 bits is called a ______.',
      ),
      acceptedAnswers: ['nibble', '1 nibble'],
      explanation: BilingualText(
        hi: 'एक निबल में 4 बिट्स होते हैं और दो निबल से 1 बाइट बनता है।',
        en: 'A nibble equals 4 bits (half a byte).',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb3',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'NOT गेट को ______ के नाम से भी जाना जाता है।',
        en: 'The NOT gate is also known as an ______.',
      ),
      acceptedAnswers: ['inverter', 'logic inverter'],
      explanation: BilingualText(
        hi: 'यह इनपुट को उलट देता है इसलिए इसे इन्वर्टर कहते हैं।',
        en: 'Because it flips 0 to 1 and 1 to 0, it is called an inverter.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb4',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CPU का वह भाग जो सभी गणितीय और तार्किक गणनाएँ करता है, ______ कहलाता है।',
        en: 'The part of the CPU that executes arithmetic and logical calculations is the ______.',
      ),
      acceptedAnswers: ['alu', 'arithmetic logic unit'],
      explanation: BilingualText(
        hi: 'ALU (Arithmetic Logic Unit) सभी गणनाओं व तुलनाओं के लिए उत्तरदायी है।',
        en: 'The ALU handles arithmetic operations and logical comparisons.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb5',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'हेक्साडेसिमल में सबसे बड़ा एकल अंक ______ है जो डेसिमल 15 दर्शाता है।',
        en: 'The largest single digit in hexadecimal representing decimal 15 is ______.',
      ),
      acceptedAnswers: ['f'],
      explanation: BilingualText(
        hi: 'हेक्स अंक 0–9 और A–F तक होते हैं, जिनमें F = 15।',
        en: 'Hex digits span 0–9 and A–F, with F equal to 15.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb6',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बाइनरी संख्या का सबसे बायाँ बिट ______ कहलाता है।',
        en: 'The leftmost bit of a binary number is called the ______.',
      ),
      acceptedAnswers: ['msb', 'most significant bit'],
      explanation: BilingualText(
        hi: 'MSB का स्थानीय मान सर्वाधिक होता है।',
        en: 'The Most Significant Bit (MSB) holds the greatest positional weight.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb7',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'BCD का पूर्ण रूप Binary Coded ______ है।',
        en: 'BCD stands for Binary Coded ______.',
      ),
      acceptedAnswers: ['decimal'],
      explanation: BilingualText(
        hi: 'BCD प्रत्येक डेसिमल अंक को 4-बिट बाइनरी में कोड करता है।',
        en: 'BCD encodes each decimal digit separately into 4 bits.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb8',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '______ बस CPU और RAM के बीच दोनों दिशाओं में वास्तविक डेटा ले जाती है।',
        en: 'The ______ bus carries actual data bidirectionally between the CPU and RAM.',
      ),
      acceptedAnswers: ['data', 'data bus'],
      explanation: BilingualText(
        hi: 'डेटा बस द्वि-दिशात्मक होती है।',
        en: 'The Data Bus transfers data to and from the CPU.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb9',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'किसी बाइनरी संख्या के 1\'s कॉम्प्लिमेंट में 1 जोड़ने पर ______ कॉम्प्लिमेंट मिलता है।',
        en: 'Adding 1 to the 1\'s complement of a binary number produces the ______ complement.',
      ),
      acceptedAnswers: ['2\'s', '2s', 'two\'s', 'twos'],
      explanation: BilingualText(
        hi: '2\'s कॉम्प्लिमेंट = 1\'s कॉम्प्लिमेंट + 1।',
        en: 'By definition, 2\'s complement = 1\'s complement + 1.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_fb10',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'वर्तमान में डीकोड हो रहे निर्देश को ______ रजिस्टर में रखा जाता है।',
        en: 'The instruction currently being decoded is stored in the ______ register.',
      ),
      acceptedAnswers: ['ir', 'instruction', 'instruction register'],
      explanation: BilingualText(
        hi: 'Instruction Register (IR) सक्रिय निर्देश को सुरक्षित रखता है।',
        en: 'The Instruction Register (IR) holds the active instruction during decoding.',
      ),
    ),
    // True / False (10)
    ExamQuestion(
      id: 'dca_1_tf1',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अंक "8" एक वैध ऑक्टल संख्या है।',
        en: 'The digit "8" is a valid octal digit.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत, ऑक्टल में केवल 0 से 7 तक के अंक ही मान्य होते हैं।',
        en: 'False. Octal uses only digits 0 through 7.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf2',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'आर्किटेक्चर में डेटा बस CPU और मेमोरी के बीच दोनों दिशाओं में डेटा ले जाती है।',
        en: 'In system architecture, the data bus carries signals in both directions between CPU and memory.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, डेटा CPU से मेमोरी में लिखा भी जा सकता है और पढ़ा भी जा सकता है।',
        en: 'True. Data moves both to and from the CPU along the data bus.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf3',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'NAND गेट एक यूनिवर्सल लॉजिक गेट है।',
        en: 'The NAND gate is a universal logic gate.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, केवल NAND गेट्स से कोई भी डिजिटल लॉजिक सर्किट बनाया जा सकता है।',
        en: 'True. Any Boolean logic function can be implemented using only NAND gates.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf4',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'OR गेट का आउटपुट 0 केवल तभी होता है जब सभी इनपुट 0 हों।',
        en: 'An OR gate outputs 0 only when all its inputs are 0.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, किसी एक भी इनपुट के 1 होने पर OR गेट 1 आउटपुट देता है।',
        en: 'True. Even a single 1 input drives the OR gate output to 1.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf5',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'हेक्साडेसिमल (10)16 का मान डेसिमल 10 के बराबर होता है।',
        en: 'Hexadecimal (10)16 equals decimal 10.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत, (10)16 = 1×16 + 0 = (16)10 होता है।',
        en: 'False. (10)16 equals 1×16 + 0 = 16 in decimal.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf6',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'रजिस्टर्स की संग्रहण क्षमता RAM से कम परंतु गति बहुत अधिक होती है।',
        en: 'Registers have smaller capacity than RAM but operate much faster.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, रजिस्टर्स CPU के अंदर सबसे तेज़ मेमोरी होते हैं।',
        en: 'True. Located inside the CPU core, registers trade capacity for maximum speed.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf7',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ऑक्टल अंक को दर्शाने के लिए 4 बाइनरी बिट्स चाहिए।',
        en: 'Representing one octal digit requires 4 binary bits.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत, 2^3 = 8 होने से केवल 3 बाइनरी बिट्स पर्याप्त होते हैं।',
        en: 'False. Since 2^3 = 8, each octal digit needs exactly 3 bits.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf8',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '2\'s कॉम्प्लिमेंट प्रणाली में शून्य (+0 और -0) का केवल एक ही मान होता है।',
        en: 'Two\'s complement representation has only a single representation of zero.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, यही कारण है कि आधुनिक कंप्यूटर 2\'s कॉम्प्लिमेंट उपयोग करते हैं।',
        en: 'True. Eliminating negative zero simplifies CPU arithmetic hardware.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf9',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंट्रोल यूनिट सीधे गणितीय जोड़ और गुणा करती है।',
        en: 'The Control Unit directly performs arithmetic addition and multiplication.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत, गणनाएँ ALU करती है; कंट्रोल यूनिट केवल सिग्नल भेजकर नियंत्रण रखती है।',
        en: 'False. The ALU executes calculations while the CU coordinates control signals.',
      ),
    ),
    ExamQuestion(
      id: 'dca_1_tf10',
      courseId: 'dca',
      chapterId: 'dca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'वॉन न्यूमैन बॉटलनेक डेटा और निर्देशों द्वारा एक ही बस साझा करने के कारण उत्पन्न होता है।',
        en: 'The Von Neumann bottleneck arises because data and instructions share the same memory bus.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही, एक ही समय पर डेटा व निर्देश ट्रांसफर न हो पाने से CPU प्रतीक्षा करता है।',
        en: 'True. Sharing one bus limits simultaneous fetching of instructions and data.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'वॉन न्यूमैन बॉटलनेक से क्या तात्पर्य है?',
        en: 'What is meant by the Von Neumann bottleneck?',
      ),
      answer: BilingualText(
        hi: 'एक ही सिस्टम बस और मुख्य मेमोरी साझा करने के कारण CPU एक साथ निर्देश व डेटा नहीं ला सकता, जिससे प्रोसेसिंग गति सीमित हो जाती है। कैश मेमोरी इसे कम करने में मदद करती है।',
        en: 'Because instructions and data share a single memory bus, the CPU cannot fetch both simultaneously, limiting throughput. Cache memory helps mitigate this bottleneck.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'ALU और CU में मुख्य अंतर बताइए।',
        en: 'State the key difference between ALU and CU.',
      ),
      answer: BilingualText(
        hi: 'ALU सभी गणितीय व तार्किक गणनाएँ निष्पादित करती है, जबकि Control Unit (CU) निर्देश डीकोड करके टाइमिंग व कंट्रोल सिग्नल भेजती है और सभी इकाइयों का समन्वय करती है।',
        en: 'The ALU executes arithmetic and logical operations, whereas the Control Unit (CU) decodes instructions and directs all components using timing and control signals.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Program Counter (PC) और Instruction Register (IR) का कार्य लिखिए।',
        en: 'Explain the roles of Program Counter (PC) and Instruction Register (IR).',
      ),
      answer: BilingualText(
        hi: 'PC अगले चलने वाले निर्देश का मेमोरी एड्रेस रखता है, जबकि IR वर्तमान में मेमोरी से लाए गए और डीकोड किए जा रहे निर्देश को अस्थायी रूप से संग्रहीत करता है।',
        en: 'PC stores the address of the next instruction to fetch; IR temporarily holds the instruction currently being decoded and executed.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डेटा बस और एड्रेस बस में क्या अंतर है?',
        en: 'Differentiate between the Data Bus and the Address Bus.',
      ),
      answer: BilingualText(
        hi: 'डेटा बस द्वि-दिशात्मक होती है और वास्तविक डेटा ले जाती है। एड्रेस बस एक-दिशात्मक होती है और CPU द्वारा पढ़ी/लिखी जाने वाली मेमोरी लोकेशन का पता भेजती है।',
        en: 'The data bus is bidirectional and transfers actual data. The address bus is unidirectional and sends the target memory address from the CPU.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर में हेक्साडेसिमल नंबर सिस्टम क्यों लोकप्रिय है?',
        en: 'Why is the hexadecimal number system widely used in computing?',
      ),
      answer: BilingualText(
        hi: 'क्योंकि यह लंबी बाइनरी स्ट्रिंग को 4-बिट समूहों में संक्षिप्त कर पढ़ने योग्य बनाता है; जैसे मेमोरी एड्रेस, MAC एड्रेस और RGB रंग कोड।',
        en: 'It compacts long binary strings by mapping every 4 bits to a single digit, making memory addresses, MAC addresses, and RGB color codes concise and readable.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'MSB और LSB को परिभाषित कीजिए।',
        en: 'Define MSB and LSB.',
      ),
      answer: BilingualText(
        hi: 'बाइनरी संख्या का सबसे बायाँ बिट MSB (सर्वाधिक भार वाला) और सबसे दायाँ बिट LSB (सबसे कम भार वाला) कहलाता है।',
        en: 'MSB (Most Significant Bit) is the leftmost bit carrying the highest weight; LSB (Least Significant Bit) is the rightmost bit carrying the lowest weight.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '1\'s कॉम्प्लिमेंट और 2\'s कॉम्प्लिमेंट में अंतर बताइए।',
        en: 'Distinguish between 1\'s complement and 2\'s complement.',
      ),
      answer: BilingualText(
        hi: '1\'s कॉम्प्लिमेंट सभी बिट्स को उलटकर (0↔1) मिलता है और इसमें दो शून्य होते हैं। 2\'s कॉम्प्लिमेंट = 1\'s कॉम्प्लिमेंट + 1, जिसमें केवल एक ही शून्य होता है।',
        en: '1\'s complement flips all bits and creates two zeros (+0/-0). 2\'s complement adds 1 to the 1\'s complement and provides a single unique zero.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'ASCII और Unicode में क्या अंतर है?',
        en: 'What is the difference between ASCII and Unicode?',
      ),
      answer: BilingualText(
        hi: 'ASCII 7-बिट कोड है जो केवल 128 अंग्रेज़ी व नियंत्रण कैरेक्टर दर्शाता है। Unicode एक अंतरराष्ट्रीय मानक है जो हिंदी सहित विश्व की लगभग सभी भाषाओं को सपोर्ट करता है।',
        en: 'ASCII is a 7-bit code limited to 128 English and control characters. Unicode covers nearly all world scripts including Hindi Devanagari and symbols.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'NAND और NOR को यूनिवर्सल गेट क्यों कहते हैं?',
        en: 'Why are NAND and NOR called universal gates?',
      ),
      answer: BilingualText(
        hi: 'क्योंकि केवल NAND या केवल NOR गेट्स का उचित संयोजन करके AND, OR, NOT सहित किसी भी जटिल लॉजिक सर्किट को बनाया जा सकता है।',
        en: 'Because AND, OR, NOT, and every other Boolean circuit can be built using only NAND gates or only NOR gates.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डी मॉर्गन के दोनों नियम लिखिए।',
        en: 'State both of De Morgan\'s laws.',
      ),
      answer: BilingualText(
        hi: 'प्रथम नियम: (A·B)\' = A\' + B\'। द्वितीय नियम: (A+B)\' = A\' · B\'। ये NAND/NOR आधारित सर्किट सरलीकरण में उपयोग होते हैं।',
        en: 'First law: (A·B)\' = A\' + B\'. Second law: (A+B)\' = A\' · B\'. Both are essential for simplifying logic and converting to NAND/NOR forms.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'वॉन न्यूमैन आर्किटेक्चर का सचित्र वर्णन करते हुए इसके सभी घटकों एवं इंस्ट्रक्शन चक्र को समझाइए।',
        en: 'Describe Von Neumann architecture with a neat diagram, detailing its components and the instruction cycle.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: 1945 में जॉन वॉन न्यूमैन द्वारा प्रस्तावित स्टोर्ड-प्रोग्राम मॉडल जहाँ डेटा और निर्देश एक ही RAM में रहते हैं।\n2. मुख्य इकाइयाँ: इनपुट यूनिट, मुख्य मेमोरी, ALU (गणितीय/तार्किक कार्य), Control Unit (सिग्नल समन्वय), रजिस्टर्स (PC, IR, AC, MAR, MBR) और आउटपुट यूनिट।\n3. सिस्टम बस: एड्रेस, डेटा और कंट्रोल बस के माध्यम से सभी घटक जुड़े रहते हैं।\n4. इंस्ट्रक्शन चक्र: (i) Fetch—PC के पते से निर्देश IR में आता है, (ii) Decode—CU अर्थ समझती है, (iii) Execute—ALU या I/O कार्य होता है, (iv) Store—परिणाम रजिस्टर/RAM में सुरक्षित होता है।\n5. सीमा (Bottleneck): एक साझा बस के कारण एक साथ डेटा और निर्देश ट्रांसफर न हो पाना, जिसे आधुनिक CPU में कैश मेमोरी व पाइपलाइनिंग से कम किया जाता है।',
        en: '1. Overview: Stored-program model (1945) where both instructions and data reside in the same RAM.\n2. Core Units: Input Unit, Main Memory, ALU (arithmetic/logic), Control Unit (coordination & timing signals), CPU Registers (PC, IR, AC, MAR, MBR), and Output Unit.\n3. System Bus: Connects components via Address, Data, and Control buses.\n4. Instruction Cycle: (i) Fetch instruction into IR via PC, (ii) Decode opcode in CU, (iii) Execute operation in ALU/I/O, (iv) Store result and increment PC.\n5. Von Neumann Bottleneck: Shared bus prevents simultaneous instruction and data transfer; modern processors mitigate it with multi-level caches and pipelining.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'चारों नंबर सिस्टम (Binary, Octal, Decimal, Hexadecimal) का वर्णन करें और (173)10 को अन्य तीनों आधारों में बदलकर दिखाएँ।',
        en: 'Explain the four major number systems and convert (173)10 into Binary, Octal, and Hexadecimal step by step.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. नंबर सिस्टम परिचय: किसी सिस्टम का आधार (Base) कुल विशिष्ट अंकों की संख्या दर्शाता है—Binary (2: 0–1), Octal (8: 0–7), Decimal (10: 0–9), Hexadecimal (16: 0–9, A–F)।\n2. (173)10 से Binary: 173÷2=86 R1, 86÷2=43 R0, 43÷2=21 R1, 21÷2=10 R1, 10÷2=5 R0, 5÷2=2 R1, 2÷2=1 R0, 1÷2=0 R1। नीचे से ऊपर: (10101101)2।\n3. (173)10 से Octal: बाइनरी को 3-बिट समूह [010][101][101] में बाँटें -> (255)8। (सत्यापन: 2×64+5×8+5 = 173)।\n4. (173)10 से Hexadecimal: 4-बिट समूह [1010][1101] = [A][D] -> (AD)16। (सत्यापन: 10×16+13 = 173)।',
        en: '1. Overview: Radix/Base defines available symbols—Binary (2: 0–1), Octal (8: 0–7), Decimal (10: 0–9), Hexadecimal (16: 0–9, A–F).\n2. (173)10 to Binary (repeated division by 2): 173÷2=86 R1, 86÷2=43 R0, 43÷2=21 R1, 21÷2=10 R1, 10÷2=5 R0, 5÷2=2 R1, 2÷2=1 R0, 1÷2=0 R1 -> (10101101)2.\n3. (173)10 to Octal (3-bit grouping): [010][101][101] -> (255)8. Check: 2×64 + 5×8 + 5 = 173.\n4. (173)10 to Hexadecimal (4-bit grouping): [1010][1101] -> (AD)16. Check: 10×16 + 13 = 173.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'सिस्टम बस के तीनों प्रकारों (Data, Address, Control Bus) की विस्तृत व्याख्या करें और मेमोरी पदानुक्रम का महत्व बताइए।',
        en: 'Explain the three types of system buses in detail and discuss the importance of the memory hierarchy.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. डेटा बस: द्वि-दिशात्मक, वास्तविक डेटा व निर्देश ले जाती है; बस चौड़ाई (32/64-बिट) प्रति चक्र ट्रांसफर गति तय करती है।\n2. एड्रेस बस: एक-दिशात्मक, CPU से मेमोरी या I/O पोर्ट का पता भेजती है; n-बिट एड्रेस बस 2^n स्थान संबोधित करती है।\n3. कंट्रोल बस: Read, Write, Clock, Reset और Interrupt सिग्नल ले जाकर संचालन में तालमेल रखती है।\n4. मेमोरी पदानुक्रम: Registers -> L1/L2/L3 Cache -> Main Memory (RAM) -> Secondary Storage (SSD/HDD)।\n5. महत्व: गति, प्रति-बिट लागत और क्षमता का सर्वोत्तम संतुलन प्रदान करता है जिससे CPU खाली नहीं बैठता।',
        en: '1. Data Bus: bidirectional lines carrying actual data/instructions; bus width (32/64-bit) governs transfer size per cycle.\n2. Address Bus: unidirectional lines transmitting target addresses from CPU to memory/I/O; n bits address 2^n locations.\n3. Control Bus: coordinates operations using Read, Write, Clock, Reset, and Interrupt signals.\n4. Memory Hierarchy: Registers -> L1/L2/L3 Cache -> Main Memory (RAM) -> Secondary Storage (SSD/HDD).\n5. Importance: Achieves optimal balance between speed, cost per bit, and total capacity while leveraging locality of reference.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'सभी प्रमुख लॉजिक गेट्स (AND, OR, NOT, NAND, NOR, XOR) का कार्य, बूलियन सूत्र और ट्रुथ टेबल लिखिए।',
        en: 'Explain the operation, Boolean expression, and truth table of AND, OR, NOT, NAND, NOR, and XOR logic gates.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. AND (Y=A·B): केवल (1,1) पर 1; शेष पर 0।\n2. OR (Y=A+B): केवल (0,0) पर 0; शेष पर 1।\n3. NOT (Y=A\'): एकल इनपुट इन्वर्टर (0->1, 1->0)।\n4. NAND (Y=(A·B)\'): AND का उल्टा; (1,1) पर 0 और शेष पर 1 (यूनिवर्सल गेट)।\n5. NOR (Y=(A+B)\'): OR का उल्टा; (0,0) पर 1 और शेष पर 0 (यूनिवर्सल गेट)।\n6. XOR (Y=A⊕B): असमान इनपुट (0,1) व (1,0) पर 1; समान पर 0।\n7. उपयोग: Adders, comparators, parity generators और कंट्रोल सर्किट।',
        en: '1. AND (Y=A·B): outputs 1 only for (1,1); 0 otherwise.\n2. OR (Y=A+B): outputs 0 only for (0,0); 1 otherwise.\n3. NOT (Y=A\'): single-input inverter (0->1, 1->0).\n4. NAND (Y=(A·B)\'): inverted AND; outputs 0 only for (1,1) (universal gate).\n5. NOR (Y=(A+B)\'): inverted OR; outputs 1 only for (0,0) (universal gate).\n6. XOR (Y=A⊕B): outputs 1 when inputs differ (0,1) or (1,0); 0 when equal.\n7. Applications: binary adders, comparators, parity checkers, and digital control circuits.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'बाइनरी अंकगणित में 1\'s व 2\'s कॉम्प्लिमेंट की भूमिका समझाएँ और उदाहरण सहित 2\'s कॉम्प्लिमेंट विधि से 12 - 7 की गणना करें।',
        en: 'Explain the role of 1\'s and 2\'s complement in binary arithmetic and compute 12 - 7 using 5-bit 2\'s complement subtraction.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. भूमिका: डिजिटल सर्किट में अलग से सब्ट्रैक्टर बनाने की बजाय कॉम्प्लिमेंट से घटाव को जोड़ के रूप में किया जाता है, जिससे हार्डवेयर सरल बनता है।\n2. 1\'s कॉम्प्लिमेंट: हर बिट को उलटना (0↔1); दो शून्य (+0/-0) की सीमा।\n3. 2\'s कॉम्प्लिमेंट: 1\'s कॉम्प्लिमेंट + 1; एकल शून्य और आसान साइन-बिट प्रोसेसिंग।\n4. उदाहरण (5-बिट में 12 - 7): +12 = 01100; +7 = 00111।\n5. -7 का 2\'s कॉम्प्लिमेंट: 1\'s = 11000, +1 = 11001।\n6. जोड़ें: 01100 + 11001 = 1 00101। एंड-अराउंड कैरी (छठा बिट 1) छोड़ने पर परिणाम = 00101 = +5।',
        en: '1. Role: Complements turn subtraction into addition, allowing CPUs to use a single adder circuit for both operations.\n2. 1\'s Complement: bitwise inversion (0↔1); suffers from dual zero representations.\n3. 2\'s Complement: 1\'s complement + 1; unique zero and simplified signed arithmetic.\n4. Example (5-bit 12 - 7): +12 = 01100; +7 = 00111.\n5. Compute -7: 1\'s complement = 11000; add 1 -> 11001.\n6. Add: 01100 + 11001 = 1 00101. Discard the carry-out bit (6th bit) -> 00101 = +5.',
      ),
    ),
  ],
);
