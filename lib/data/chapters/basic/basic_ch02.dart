import '../../../models/course_models.dart';

const Chapter basicCh02 = Chapter(
  id: 'basic_2',
  courseId: 'basic',
  number: 2,
  title: BilingualText(
    hi: 'कंप्यूटर फंडामेंटल्स',
    en: 'Computer Fundamentals',
  ),
  summary: BilingualText(
    hi: 'हार्डवेयर, सॉफ्टवेयर, CPU (ALU/CU/रजिस्टर), मदरबोर्ड, पोर्ट्स, बूटिंग प्रक्रिया और कंप्यूटर की देखभाल।',
    en: 'Hardware, software, CPU (ALU/CU/Registers), motherboard, ports, booting process, and basic system care.',
  ),
  introduction: BilingualText(
    hi: 'कंप्यूटर बाहर से एक साधारण बॉक्स और स्क्रीन जैसा दिखता है, लेकिन इसके अंदर कई विशेष भाग आपस में तालमेल से काम करते हैं। इस अध्याय में हम हार्डवेयर और सॉफ्टवेयर के अंतर, कंप्यूटर के मस्तिष्क CPU की आंतरिक संरचना, मदरबोर्ड, पावर सप्लाई (SMPS) और विभिन्न पोर्ट्स के बारे में पढ़ेंगे। साथ ही आप जानेंगे कि पावर बटन दबाने पर बूटिंग प्रक्रिया कैसे होती है और कंप्यूटर को सुरक्षित कैसे रखा जाता है।',
    en: 'From the outside, a computer looks like a simple box and screen, yet inside, many specialized parts collaborate seamlessly. In this chapter, we study the difference between hardware and software, the internal design of the CPU, the motherboard, power supply (SMPS), and common ports. You will also learn exactly what happens during booting after you press the power button and how to keep your system healthy.',
    simpleHi: 'चलिए अब कंप्यूटर के अंदर झांकते हैं! बाहर से तो ये बस एक बॉक्स और स्क्रीन लगता है, पर अंदर ढेर सारे छोटे-बड़े हिस्से मिलकर टीम की तरह काम करते हैं। इस चैप्टर में हम बिल्कुल आसान भाषा में CPU, Motherboard, Power Supply, पीछे वाले Ports, और बटन दबाने पर स्क्रीन चालू होने (Booting) तक का सफर समझेंगे — कोई भारी थ्योरी नहीं!',
    simpleEn: 'Let\'s peek inside the computer! Outside it looks like a plain box and screen, yet inside several parts work together like a team. Here we will casually explore the CPU, motherboard, power supply, everyday ports, and what happens right after you press the power button — keeping every technical term super simple.',
  ),
  durationMinutes: 80,
  notes: [
    NoteSection(
      id: 'basic_2_n1',
      tag: BilingualText(hi: 'संरचना', en: 'Architecture'),
      heading: BilingualText(
        hi: '1. कंप्यूटर सिस्टम के दो मुख्य स्तंभ: हार्डवेयर और सॉफ्टवेयर',
        en: '1. Two Pillars of a Computer System: Hardware and Software',
      ),
      content: BilingualText(
        hi: 'एक कंप्यूटर तभी कार्य करता है जब हार्डवेयर और सॉफ्टवेयर दोनों मिलकर काम करें। हार्डवेयर वे सभी यांत्रिक और इलेक्ट्रॉनिक भाग हैं जिन्हें हम देख और छू सकते हैं — जैसे मॉनिटर, कीबोर्ड, मदरबोर्ड और हार्ड डिस्क। सॉफ्टवेयर उन डिजिटल निर्देशों (Programs) का संग्रह है जो हार्डवेयर को संचालित करते हैं। अकेला हार्डवेयर एक खाली शरीर है और अकेला सॉफ्टवेयर बिना शरीर के विचार।',
        en: 'A computer works only when hardware and software cooperate. Hardware covers all mechanical and electronic parts you can physically see and touch — such as the monitor, keyboard, motherboard, and hard disk. Software is the set of digital instructions (programs) that tell hardware how to operate. Hardware alone is an empty shell, while software alone has no physical body to run on.',
        simpleHi: 'कंप्यूटर को मोबाइल फोन जैसा समझिए: फोन की बॉडी, स्क्रीन और बैटरी Hardware है (जिसे छू सकते हो)। पर बिना Apps और Android के वो बस एक कांच का टुकड़ा है! वही Apps और Windows Software हैं। दोनों मिलें तभी कंप्यूटर चलता है।',
        simpleEn: 'Compare a PC to your phone: the body, screen, and battery are Hardware (you can touch them). Without apps and Android/Windows, it is just a dead slab! Those apps are Software. Only when both team up does the computer actually work.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'हार्डवेयर को बाहरी (Peripheral) और आंतरिक (Internal) दो भागों में बांटा जाता है।',
          en: 'Hardware is divided into external (peripheral) and internal components.',
        ),
        BilingualText(
          hi: 'हार्डवेयर खराब होने पर रिपेयर या बदला जाता है; सॉफ्टवेयर को अपडेट या रीइंस्टॉल किया जाता है।',
          en: 'Damaged hardware is repaired or replaced; faulty software is updated or reinstalled.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n2',
      tag: BilingualText(hi: 'हार्डवेयर', en: 'Hardware'),
      heading: BilingualText(
        hi: '2. आंतरिक बनाम बाहरी हार्डवेयर (Internal vs External)',
        en: '2. Internal vs External Hardware Components',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर कैबिनेट (System Unit) के अंदर सुरक्षित रूप से लगे पुर्जे आंतरिक हार्डवेयर कहलाते हैं, जैसे CPU, RAM, मदरबोर्ड, SMPS और SSD/HDD। वहीं वे उपकरण जो केबल या वायरलेस तकनीक से बाहर जुड़ते हैं, बाहरी या पेरिफेरल हार्डवेयर कहलाते हैं, जैसे कीबोर्ड, माउस, मॉनिटर, प्रिंटर और स्पीकर।',
        en: 'Parts safely mounted inside the computer cabinet (system unit) are called internal hardware — including the CPU, RAM, motherboard, SMPS, and SSD/HDD. Devices attached outside via cables or wireless links are external or peripheral hardware — such as the keyboard, mouse, monitor, printer, and speakers.',
        simpleHi: 'बड़ा आसान फर्क है: जो पुर्जे CPU डिब्बे के अंदर बंद रहते हैं (CPU चिप, RAM, Motherboard, Hard Disk/SSD) वो Internal Hardware हैं। और जो बाहर तार या Bluetooth से जुड़ते हैं (Keyboard, Mouse, Monitor, Printer, Speaker) वो External यानी बाहरी Hardware हैं।',
        simpleEn: 'Super easy split: parts hidden safely inside the case (CPU chip, RAM, motherboard, SSD/HDD) are Internal Hardware. Things you plug in from the outside (keyboard, mouse, monitor, printer, speakers) are External Hardware.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'आंतरिक: Motherboard, CPU, RAM, ROM, SMPS, Hard Disk/SSD, Cooling Fan।',
          en: 'Internal: Motherboard, CPU, RAM, ROM, SMPS, Hard Disk/SSD, and cooling fan.',
        ),
        BilingualText(
          hi: 'बाहरी: Monitor, Keyboard, Mouse, Printer, Scanner, Speakers, Webcam।',
          en: 'External: Monitor, keyboard, mouse, printer, scanner, speakers, and webcam.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n3',
      tag: BilingualText(hi: 'सॉफ्टवेयर', en: 'Software Types'),
      heading: BilingualText(
        hi: '3. सॉफ्टवेयर के तीन प्रकार: सिस्टम, एप्लीकेशन और यूटिलिटी',
        en: '3. Three Types of Software: System, Application, and Utility',
      ),
      content: BilingualText(
        hi: 'सॉफ्टवेयर को उसके उद्देश्य के आधार पर तीन मुख्य श्रेणियों में बांटा जाता है। सिस्टम सॉफ्टवेयर (जैसे Windows, Linux) पूरे कंप्यूटर को नियंत्रित करता है और अन्य ऐप्स को चलने का प्लेटफॉर्म देता है। एप्लीकेशन सॉफ्टवेयर (जैसे MS Word, Paint, Chrome) उपयोगकर्ता के विशेष काम करता है। यूटिलिटी सॉफ्टवेयर (जैसे Antivirus, Disk Cleanup) सिस्टम के रखरखाव व सुरक्षा में मदद करता है।',
        en: 'Software is classified into three primary categories by purpose. System software (such as Windows or Linux) manages the hardware and provides a platform for other programs. Application software (such as MS Word, Paint, or Chrome) helps users complete specific tasks. Utility software (such as antivirus tools and Disk Cleanup) handles maintenance, optimization, and protection.',
        simpleHi: 'सॉफ्टवेयर तीन तरह के होते हैं। पहला System Software (जैसे Windows) — ये पूरे कंप्यूटर का मैनेजर है, बिना इसके कुछ नहीं चलता। दूसरा Application Software (जैसे MS Word, Chrome, Paint) — ये आपके काम के ऐप्स हैं। और तीसरा Utility Software (जैसे Antivirus, Disk Cleanup) — ये कंप्यूटर की साफ-सफाई और सुरक्षा का ध्यान रखता है।',
        simpleEn: 'Software falls into three handy buckets: System Software (like Windows) runs the whole PC. Application Software (like MS Word, Chrome, or Paint) helps you do your specific jobs. Utility Software (like Antivirus or Disk Cleanup) keeps the PC clean and safe.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'System Software: Operating System, Device Drivers, BIOS/UEFI।',
          en: 'System Software: Operating Systems, device drivers, and BIOS/UEFI.',
        ),
        BilingualText(
          hi: 'Application Software: MS Office, Tally, Photoshop, Web Browsers।',
          en: 'Application Software: MS Office, Tally, Photoshop, and web browsers.',
        ),
        BilingualText(
          hi: 'Utility Software: Antivirus, WinRAR/ZIP, Backup tools, Disk Defragmenter।',
          en: 'Utility Software: Antivirus, ZIP tools, backup utilities, and Disk Defragmenter.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n4',
      tag: BilingualText(hi: 'कंप्यूटर का मस्तिष्क', en: 'Brain of PC'),
      heading: BilingualText(
        hi: '4. CPU (Central Processing Unit) की संरचना',
        en: '4. Structure of the CPU (Central Processing Unit)',
      ),
      content: BilingualText(
        hi: 'CPU को कंप्यूटर का मस्तिष्क (Brain of the Computer) कहा जाता है। यह एक छोटी सिलिकॉन चिप होती है जो मदरबोर्ड के प्रोसेसर सॉकेट में लगी रहती है। सभी निर्देशों को पढ़ना, डिकोड करना, गणना करना और पूरे सिस्टम में डेटा का प्रवाह नियंत्रित करना CPU की जिम्मेदारी है। इसकी गति को गीगाहर्ट्ज (GHz) में मापा जाता है।',
        en: 'The CPU is famously called the brain of the computer. It is a compact silicon microprocessor mounted in the processor socket on the motherboard. Every instruction is fetched, decoded, and executed inside the CPU, which also coordinates data flow across the entire machine. CPU speed is typically measured in gigahertz (GHz).',
        simpleHi: 'लोग अक्सर बाहर रखे बड़े बॉक्स को ही CPU बोल देते हैं, पर असली CPU तो अंदर लगी एक छोटी-सी चिप (Processor) होती है! यही कंप्यूटर का दिमाग है। सारे जोड़-घटाव, फैसले और आदेश यहीं प्रोसेस होते हैं। बाजार में आपने Intel Core i3/i5 या AMD Ryzen के नाम सुने होंगे — वे सब CPU ही हैं।',
        simpleEn: 'Many beginners call the whole tower the "CPU", but the real CPU is just a small square chip inside! It is the computer\'s brain — handling all thinking and calculations. When you hear names like Intel Core i3/i5 or AMD Ryzen while buying a laptop, that is the CPU.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'CPU के तीन प्रमुख भाग हैं: ALU, CU और Registers।',
          en: 'The CPU has three major sections: ALU, CU, and Registers.',
        ),
        BilingualText(
          hi: 'प्रसिद्ध CPU निर्माता कंपनियां: Intel (Core i3/i5/i7) और AMD (Ryzen)।',
          en: 'Leading CPU makers include Intel (Core i3/i5/i7) and AMD (Ryzen).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n5',
      tag: BilingualText(hi: 'CPU भाग', en: 'ALU & CU'),
      heading: BilingualText(
        hi: '5. ALU, CU और रजिस्टर की भूमिका',
        en: '5. Roles of ALU, CU, and Registers',
      ),
      content: BilingualText(
        hi: 'ALU (Arithmetic Logic Unit) सभी गणितीय गणनाएं (+, −, ×, ÷) और तार्किक तुलनाएं (<, >, =, AND, OR) करती है। CU (Control Unit) एक ट्रैफिक पुलिस की तरह कार्य करती है — यह बताती है कि कौन-सा डेटा कब और किस भाग में जाएगा। रजिस्टर CPU के अंदर सबसे तेज छोटी मेमोरी होती है जो तुरंत उपयोग होने वाले डेटा और निर्देशों को क्षणभर रखती है।',
        en: 'The ALU (Arithmetic Logic Unit) performs all arithmetic calculations (+, −, ×, ÷) and logical comparisons (<, >, =, AND, OR). The CU (Control Unit) acts like a traffic controller, directing data and timing signals to the right hardware units. Registers are tiny, ultra-fast memory slots right inside the CPU holding the active data and instructions being executed.',
        simpleHi: 'CPU के अंदर तीन खास वर्कर होते हैं: ALU (गणित वाला दोस्त) जो सारा हिसाब और तुलना करता है, CU (ट्रैफिक पुलिस) जो बताता है कि कौन-सा डेटा किधर जाएगा, और Registers (छोटी जेब) जहाँ तुरंत काम आने वाला नंबर पल भर के लिए रखा जाता है। बस इतनी सी बात है!',
        simpleEn: 'Inside the CPU sit three helpers: the ALU does all the math and comparisons, the CU acts like a traffic cop telling data where to go, and Registers are tiny pockets holding the numbers being used right this second.',
      ),
      example: BilingualText(
        hi: 'जब आप जांचते हैं कि छात्र के अंक 40 से अधिक हैं या नहीं, तो यह तार्किक तुलना ALU करती है और परिणाम स्क्रीन तक भेजने का आदेश CU देती है।',
        en: 'When checking whether a student\'s marks exceed 40, the ALU executes the comparison while the CU coordinates sending the result to memory and screen.',
      ),
    ),
    NoteSection(
      id: 'basic_2_n6',
      tag: BilingualText(hi: 'मुख्य सर्किट', en: 'Motherboard'),
      heading: BilingualText(
        hi: '6. मदरबोर्ड और इसके मुख्य घटक',
        en: '6. The Motherboard and Its Key Parts',
      ),
      content: BilingualText(
        hi: 'मदरबोर्ड (Mainboard या System Board) कंप्यूटर का सबसे बड़ा प्रिंटेड सर्किट बोर्ड (PCB) है। इसे कंप्यूटर की रीढ़ की हड्डी भी कहा जाता है क्योंकि CPU, RAM, स्टोरेज ड्राइव, ग्राफिक्स कार्ड और सभी बाहरी पोर्ट्स इसी से जुड़ते हैं। इसमें मौजूद छोटी CMOS बैटरी तब भी सिस्टम की तारीख और समय याद रखती है जब कंप्यूटर बंद रहता है।',
        en: 'The motherboard (also called mainboard or system board) is the largest printed circuit board (PCB) inside the cabinet. It acts as the backbone of the computer because the CPU, RAM, storage drives, expansion cards, and external ports all connect to it. A small coin-shaped CMOS battery keeps the system clock and BIOS settings alive even when power is turned off.',
        simpleHi: 'Motherboard को कंप्यूटर की मेन प्लेट या रीढ़ की हड्डी समझिए। अंदर का हर बड़ा हिस्सा — CPU, RAM, Hard Disk/SSD और पीछे वाले USB/HDMI पोर्ट — सब इसी हरे-नीले बोर्ड से जुड़ते हैं। इसमें घड़ी के सेल जैसी एक छोटी CMOS बैटरी भी होती है, इसी वजह से बंद कंप्यूटर में भी तारीख और समय सही रहता है!',
        simpleEn: 'Think of the Motherboard as the main backbone board inside the PC. The CPU, RAM, SSD/HDD, and back ports all plug into it so they can talk to one another. It even holds a tiny coin-shaped CMOS battery — that is why your PC still knows the right date and time after being unplugged!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'CPU Socket: प्रोसेसर को सुरक्षित रखने और जोड़ने वाला स्थान।',
          en: 'CPU Socket: Slot that secures and electrically links the processor.',
        ),
        BilingualText(
          hi: 'RAM Slots (DIMM): मुख्य मेमोरी मॉड्यूल लगाने के स्लॉट।',
          en: 'RAM Slots (DIMM): Connectors where primary memory sticks snap in.',
        ),
        BilingualText(
          hi: 'SATA / M.2 Slots: HDD और तेज NVMe SSD जोड़ने के पोर्ट।',
          en: 'SATA / M.2 Slots: Interfaces for connecting HDDs and high-speed NVMe SSDs.',
        ),
        BilingualText(
          hi: 'CMOS Battery: बंद कंप्यूटर में भी तारीख, समय और BIOS सेटिंग सुरक्षित रखती है।',
          en: 'CMOS Battery: Preserves date, time, and BIOS settings when powered off.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n7',
      tag: BilingualText(hi: 'डेटा मार्ग', en: 'System Bus'),
      heading: BilingualText(
        hi: '7. सिस्टम बस: डेटा, एड्रेस और कंट्रोल बस',
        en: '7. System Bus: Data, Address, and Control Buses',
      ),
      content: BilingualText(
        hi: 'मदरबोर्ड पर बनी पतली तांबे की विद्युत लाइनें जो CPU, मेमोरी और अन्य उपकरणों के बीच डेटा ले जाती हैं, बस (Bus) कहलाती हैं। डेटा बस वास्तविक डेटा को दोनों दिशाओं में ले जाती है। एड्रेस बस यह बताती है कि डेटा किस मेमोरी स्थान से लाना या रखना है। कंट्रोल बस पूरे सिस्टम में नियंत्रण सिग्नल भेजती है।',
        en: 'The thin electrical pathways etched onto the motherboard that transfer signals between the CPU, memory, and devices are called buses. The Data Bus carries actual data both ways. The Address Bus specifies the exact memory location to read or write. The Control Bus transmits timing and command signals across components.',
        simpleHi: 'इस नाम से डरिए मत! Bus बस तारों का रास्ता है जिससे डेटा अंदर जाता और बाहर आता है। Motherboard पर पतली-पतली लाइनें बनी होती हैं: Data Bus असली सामान (डेटा) ढोती है, Address Bus पता बताती है कि कहां जाना है, और Control Bus सिग्नल (कब रुकना है, कब चलना है) देती है।',
        simpleEn: 'Don\'t let the fancy name fool you — a bus is just a set of tiny wire highways on the motherboard carrying data between parts! The Data Bus moves the actual data, the Address Bus carries the location (like a house address), and the Control Bus sends go/stop signals.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Data Bus: द्वि-दिशात्मक (Bidirectional) — वास्तविक डेटा ले जाती है।',
          en: 'Data Bus: Bidirectional — carries actual data between components.',
        ),
        BilingualText(
          hi: 'Address Bus: एक-दिशात्मक (Unidirectional) — मेमोरी का पता ले जाती है।',
          en: 'Address Bus: Unidirectional — carries memory location addresses from the CPU.',
        ),
        BilingualText(
          hi: 'Control Bus: रीड, राइट और क्लॉक नियंत्रण संकेत भेजती है।',
          en: 'Control Bus: Transmits read, write, and synchronization control signals.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n8',
      tag: BilingualText(hi: 'पावर यूनिट', en: 'Power Supply'),
      heading: BilingualText(
        hi: '8. SMPS और UPS की भूमिका',
        en: '8. Role of SMPS and UPS',
      ),
      content: BilingualText(
        hi: 'दीवार के सॉकेट से आने वाली उच्च वोल्टेज बिजली AC (Alternating Current) होती है, जबकि कंप्यूटर के नाजुक सर्किट कम वोल्टेज DC (Direct Current) पर चलते हैं। SMPS (Switched-Mode Power Supply) AC को सुरक्षित DC वोल्टेज (+3.3V, +5V, +12V) में बदलता है। वहीं UPS (Uninterruptible Power Supply) बिजली जाने पर कुछ मिनट बैटरी बैकअप देता है ताकि आप फाइल सहेज सकें।',
        en: 'Wall outlets supply high-voltage AC (Alternating Current), while delicate computer circuits require low-voltage DC (Direct Current). The SMPS (Switched-Mode Power Supply) converts AC into regulated DC voltages (+3.3V, +5V, +12V). Meanwhile, a UPS (Uninterruptible Power Supply) delivers temporary battery backup during outages so you can save work and shut down safely.',
        simpleHi: 'दीवार से आने वाली बिजली बहुत तेज (AC) होती है; सीधी लगाओगे तो कंप्यूटर के नाजुक हिस्से जल जाएंगे! SMPS बिल्कुल फोन चार्जर जैसा काम करता है — वो तेज AC बिजली को सही और हल्की DC बिजली में बदलता है। और UPS एक छोटी इन्वर्टर बैटरी है, ताकि लाइट जाने पर कंप्यूटर अचानक बंद न हो और आप फाइल सेव कर पाएं।',
        simpleEn: 'Power from the wall socket (AC) is too strong for delicate PC chips. The SMPS acts like a built-in charger — turning high-voltage AC into safe, gentle DC power. A UPS is a mini backup battery that keeps your desktop on for a few minutes when power cuts out, giving you time to save and shut down.',
      ),
    ),
    NoteSection(
      id: 'basic_2_n9',
      tag: BilingualText(hi: 'स्टार्टअप', en: 'Booting'),
      heading: BilingualText(
        hi: '9. बूटिंग प्रक्रिया (Booting Process): Cold और Warm Boot',
        en: '9. The Booting Process: Cold Boot vs Warm Boot',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर का पावर बटन दबाने से लेकर ऑपरेटिंग सिस्टम (जैसे Windows) के डेस्कटॉप स्क्रीन तक आने की पूरी प्रक्रिया को बूटिंग (Booting) कहते हैं। यह दो प्रकार की होती है: Cold Boot (पूरी तरह बंद कंप्यूटर को पहली बार चालू करना) और Warm Boot (चलते हुए कंप्यूटर को Restart करना)।',
        en: 'The entire startup sequence from pressing the power button until the operating system desktop appears is called booting. There are two types: Cold Boot (starting a completely powered-off computer) and Warm Boot (restarting a computer that is already running).',
        simpleHi: 'जब आप पावर बटन दबाते हैं और Desktop स्क्रीन खुलने तक थोड़ा इंतजार करते हैं — उस पूरे चालू होने के प्रोसेस को Booting कहते हैं! पहले कंप्यूटर खुद चेक करता है कि RAM, कीबोर्ड वगैरह ठीक हैं या नहीं, फिर Windows लोड करता है। बंद PC चालू करना Cold Boot है, और Restart करना Warm Boot।',
        simpleEn: 'Everything that happens between pressing the power button and seeing your desktop is called Booting. First the PC quickly checks its parts, then it loads Windows into memory. Turning on a completely off PC is a Cold Boot; clicking Restart is a Warm Boot.',
      ),
      steps: [
        BilingualText(
          hi: 'पावर ऑन: SMPS मदरबोर्ड और CPU को बिजली आपूर्ति शुरू करता है।',
          en: 'Power On: SMPS supplies regulated power to the motherboard and CPU.',
        ),
        BilingualText(
          hi: 'BIOS / UEFI सक्रिय: ROM चिप में मौजूद फर्मवेयर चालू होता है।',
          en: 'BIOS / UEFI Starts: Built-in firmware stored in ROM wakes up.',
        ),
        BilingualText(
          hi: 'POST (Power-On Self Test): RAM, कीबोर्ड और स्टोरेज की जांच होती है।',
          en: 'POST (Power-On Self Test): System verifies RAM, keyboard, display, and drives.',
        ),
        BilingualText(
          hi: 'Bootloader: हार्ड डिस्क/SSD से OS खोजकर उसे RAM में लोड करता है।',
          en: 'Bootloader: Locates the operating system on SSD/HDD and loads it into RAM.',
        ),
        BilingualText(
          hi: 'Desktop तैयार: अब उपयोगकर्ता लॉगिन करके काम शुरू कर सकता है।',
          en: 'Desktop Ready: Login screen or desktop appears for the user.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n10',
      tag: BilingualText(hi: 'कनेक्टिविटी', en: 'Ports'),
      heading: BilingualText(
        hi: '10. कंप्यूटर के प्रमुख पोर्ट्स और कनेक्टर्स',
        en: '10. Common Computer Ports and Connectors',
      ),
      content: BilingualText(
        hi: 'CPU कैबिनेट के आगे और पीछे विभिन्न आकार के पोर्ट्स होते हैं जिनमें बाहरी उपकरण जोड़े जाते हैं। आजकल USB सबसे लोकप्रिय पोर्ट है जिससे कीबोर्ड, माउस, पेन ड्राइव और प्रिंटर जुड़ते हैं। मॉनिटर या प्रोजेक्टर के लिए HDMI व VGA तथा इंटरनेट केबल के लिए Ethernet (RJ-45) पोर्ट प्रयोग होता है।',
        en: 'The front and rear panels of a CPU cabinet provide ports for attaching external devices. USB is the most versatile port, connecting keyboards, mice, pen drives, and printers. HDMI and VGA carry display signals to monitors and projectors, while Ethernet (RJ-45) handles wired internet connections.',
        simpleHi: 'Ports मतलब कंप्यूटर के वे छोटे छेद जिनमें आप केबल लगाते हैं! रोज़ की ज़रूरत में बस 4 नाम जान लीजिए: USB (पेन ड्राइव, कीबोर्ड, माउस के लिए), HDMI (मॉनिटर या TV के लिए — इसमें पिक्चर और आवाज दोनों जाती हैं), Audio Jack (हेडफोन के लिए), और इंटरनेट तार के लिए Ethernet। पुराना नीला VGA पोर्ट अब धीरे-धीरे कम हो रहा है।',
        simpleEn: 'Ports are simply the sockets where you plug cables in! For everyday use, just spot the big four: USB (pen drive, mouse, keyboard), HDMI (monitor or TV — carries both picture and sound), the round Audio Jack (headphones), and Ethernet (wired internet cable). The old blue VGA port is mostly on older screens now.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'USB (Universal Serial Bus): कीबोर्ड, माउस, पेन ड्राइव, चार्जिंग।',
          en: 'USB (Universal Serial Bus): Keyboards, mice, flash drives, and accessories.',
        ),
        BilingualText(
          hi: 'HDMI: एक ही केबल से HD वीडियो और ऑडियो दोनों।',
          en: 'HDMI: Carries both high-definition video and digital audio in one cable.',
        ),
        BilingualText(
          hi: 'VGA: पुराना 15-पिन नीला वीडियो पोर्ट (केवल वीडियो)।',
          en: 'VGA: Older 15-pin blue video-only display connector.',
        ),
        BilingualText(
          hi: 'Ethernet (RJ-45): तेज व स्थिर वायर्ड नेटवर्क/इंटरनेट कनेक्शन।',
          en: 'Ethernet (RJ-45): Fast, stable wired network and internet port.',
        ),
        BilingualText(
          hi: 'Audio Jack (3.5 mm): स्पीकर, हेडफोन और माइक्रोफोन जोड़ने हेतु।',
          en: 'Audio Jack (3.5 mm): Connects speakers, headphones, or a microphone.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_2_n11',
      tag: BilingualText(hi: 'सेतु तकनीक', en: 'Firmware & Drivers'),
      heading: BilingualText(
        hi: '11. फर्मवेयर और डिवाइस ड्राइवर',
        en: '11. Firmware and Device Drivers',
      ),
      content: BilingualText(
        hi: 'फर्मवेयर ऐसा स्थायी सॉफ्टवेयर है जो हार्डवेयर चिप के अंदर (जैसे BIOS/UEFI) पहले से सेव रहता है। वहीं डिवाइस ड्राइवर एक छोटे अनुवादक सॉफ्टवेयर की तरह होते हैं जो ऑपरेटिंग सिस्टम को बताते हैं कि किसी विशेष प्रिंटर, ग्राफिक्स कार्ड या साउंड कार्ड के साथ कैसे संवाद करना है।',
        en: 'Firmware is permanent low-level software embedded directly inside hardware chips (such as BIOS/UEFI). A device driver works like a translator program that teaches the operating system how to communicate properly with a specific printer, graphics card, or audio device.',
        simpleHi: 'इसे दो शब्दों में याद रखिए: Firmware वो पक्का सॉफ्टवेयर है जो मशीन की चिप के अंदर कंपनी से पहले ही डला होता है (जैसे TV या BIOS में) — इसे हम आम तौर पर छेड़ते नहीं। और Driver एक दुभाषिए (translator) जैसा छोटा ऐप है, जो Windows को बताता है कि नया प्रिंटर या साउंड कार्ड कैसे चलाना है।',
        simpleEn: 'Keep it simple: Firmware is built-in mini software already stamped inside a chip at the factory (you rarely touch it). A Driver is a tiny translator app that teaches Windows how to talk to a new printer, webcam, or speaker.',
      ),
      example: BilingualText(
        hi: 'यदि नया प्रिंटर कंप्यूटर से जोड़ने पर प्रिंट नहीं निकाल रहा, तो अक्सर उसका सही Printer Driver इंस्टॉल करना आवश्यक होता है।',
        en: 'If a newly attached printer does not print, installing its matching printer driver usually solves the communication gap.',
      ),
    ),
    NoteSection(
      id: 'basic_2_n12',
      tag: BilingualText(hi: 'बाइनरी परिचय', en: 'Binary Basics'),
      heading: BilingualText(
        hi: '12. कंप्यूटर की भाषा: बिट, बाइट और बाइनरी संख्या',
        en: '12. Computer Language: Bits, Bytes, and Binary',
      ),
      content: BilingualText(
        hi: 'इंसान हिंदी, अंग्रेजी या संख्याएं (0–9) समझते हैं, लेकिन कंप्यूटर के सर्किट केवल दो स्थितियां पहचानते हैं — चालू (1 / ON) और बंद (0 / OFF)। इसी प्रणाली को बाइनरी संख्या प्रणाली कहते हैं। सबसे छोटी इकाई Bit (0 या 1) है और 8 Bits मिलकर 1 Byte बनाते हैं, जिससे एक अक्षर (जैसे "A") स्टोर होता है।',
        en: 'Humans read languages and decimal numbers (0–9), yet electronic circuits only recognize two voltage states — ON (1) and OFF (0). This two-digit language is the binary number system. A single binary digit is a Bit (0 or 1), and 8 Bits group together to form 1 Byte, enough to store one standard character such as "A".',
        simpleHi: 'जैसे बिजली का स्विच या तो ON होता है या OFF — कंप्यूटर भी अंदर बस यही दो बातें समझता है: 1 (ON) और 0 (OFF)! इसे Binary कहते हैं। हर एक 0 या 1 को Bit बोलते हैं, और ऐसे 8 Bit मिलकर 1 Byte बनाते हैं। एक अक्षर जैसे "A" सेव करने में लगभग 1 Byte लगता है।',
        simpleEn: 'Just like a light switch is only ON or OFF, computer circuits only understand two states: 1 (ON) and 0 (OFF). That language is called Binary! One single 0 or 1 is a Bit, and 8 Bits make 1 Byte — roughly enough space to hold one letter like "A".',
      ),
      keyPoints: [
        BilingualText(
          hi: '1 Bit = 0 या 1 (सबसे छोटी डेटा इकाई)।',
          en: '1 Bit = 0 or 1 (smallest unit of data).',
        ),
        BilingualText(
          hi: '4 Bits = 1 Nibble; 8 Bits = 1 Byte।',
          en: '4 Bits = 1 Nibble; 8 Bits = 1 Byte.',
        ),
        BilingualText(
          hi: 'हर अक्षर, फोटो और वीडियो अंदर बाइनरी कोड में ही सहेजा जाता है।',
          en: 'Every letter, photo, and video is ultimately stored as binary patterns.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'हार्डवेयर (Hardware)', en: 'Hardware'),
      definition: BilingualText(
        hi: 'कंप्यूटर के सभी भौतिक पुर्जे जिन्हें देखा और स्पर्श किया जा सकता है।',
        en: 'All physical components of a computer system that can be seen and touched.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सॉफ्टवेयर (Software)', en: 'Software'),
      definition: BilingualText(
        hi: 'प्रोग्रामों और निर्देशों का समूह जो हार्डवेयर को कार्य करने के आदेश देता है।',
        en: 'A collection of programs and instructions telling hardware what tasks to perform.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ALU', en: 'ALU'),
      definition: BilingualText(
        hi: 'Arithmetic Logic Unit — CPU का वह भाग जो गणितीय व तार्किक गणनाएं करता है।',
        en: 'Arithmetic Logic Unit — the CPU unit executing math and logical comparisons.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'CU (Control Unit)', en: 'CU (Control Unit)'),
      definition: BilingualText(
        hi: 'CPU का नियंत्रक भाग जो सभी यूनिटों के बीच डेटा प्रवाह और समय को समन्वित करता है।',
        en: 'The coordinator inside the CPU that directs instruction flow and hardware timing.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'मदरबोर्ड (Motherboard)', en: 'Motherboard'),
      definition: BilingualText(
        hi: 'मुख्य सर्किट बोर्ड जिससे CPU, RAM, स्टोरेज और सभी पोर्ट्स जुड़ते हैं।',
        en: 'The main printed circuit board connecting the CPU, RAM, storage, and ports.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'BIOS / UEFI', en: 'BIOS / UEFI'),
      definition: BilingualText(
        hi: 'बूटिंग के समय हार्डवेयर की जांच और OS लोड करने वाला स्थायी फर्मवेयर।',
        en: 'Built-in firmware that checks hardware and starts the operating system at boot.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'POST', en: 'POST'),
      definition: BilingualText(
        hi: 'Power-On Self Test — स्टार्टअप पर RAM, कीबोर्ड व अन्य पुर्जों की स्वतः जांच।',
        en: 'Power-On Self Test — automatic hardware self-check run immediately at startup.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'SMPS', en: 'SMPS'),
      definition: BilingualText(
        hi: 'Switched-Mode Power Supply — AC बिजली को कंप्यूटर योग्य DC वोल्टेज में बदलने वाली इकाई।',
        en: 'Switched-Mode Power Supply — converts wall AC power into safe DC voltages for PC parts.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'हार्डवेयर बनाम सॉफ्टवेयर',
        en: 'Hardware vs Software',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'हार्डवेयर', en: 'Hardware'),
        BilingualText(hi: 'सॉफ्टवेयर', en: 'Software'),
      ],
      rows: [
        [
          BilingualText(hi: 'प्रकृति', en: 'Nature'),
          BilingualText(hi: 'भौतिक (छू सकते हैं)', en: 'Physical (tangible)'),
          BilingualText(hi: 'अभौतिक (छू नहीं सकते)', en: 'Logical (intangible)'),
        ],
        [
          BilingualText(hi: 'वायरस का असर', en: 'Virus Impact'),
          BilingualText(hi: 'सीधे प्रभावित नहीं', en: 'Not directly infected'),
          BilingualText(hi: 'वायरस से खराब हो सकता है', en: 'Can be corrupted by malware'),
        ],
        [
          BilingualText(hi: 'निर्माण', en: 'Creation'),
          BilingualText(hi: 'इलेक्ट्रॉनिक घटकों से निर्मित', en: 'Manufactured from electronics'),
          BilingualText(hi: 'कोडिंग भाषाओं से विकसित', en: 'Developed with code'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Examples'),
          BilingualText(hi: 'CPU, मॉनिटर, कीबोर्ड', en: 'CPU, Monitor, Keyboard'),
          BilingualText(hi: 'Windows, MS Word, Chrome', en: 'Windows, MS Word, Chrome'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'कोल्ड बूट बनाम वॉर्म बूट',
        en: 'Cold Boot vs Warm Boot',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'कोल्ड बूट (Cold Boot)', en: 'Cold Boot'),
        BilingualText(hi: 'वॉर्म बूट (Warm Boot)', en: 'Warm Boot'),
      ],
      rows: [
        [
          BilingualText(hi: 'अर्थ', en: 'Meaning'),
          BilingualText(hi: 'बंद कंप्यूटर को चालू करना', en: 'Starting a fully powered-off PC'),
          BilingualText(hi: 'चलते कंप्यूटर को रीस्टार्ट करना', en: 'Restarting an already running PC'),
        ],
        [
          BilingualText(hi: 'पावर स्थिति', en: 'Power State'),
          BilingualText(hi: 'पावर पहले बंद रहती है', en: 'Power is completely off initially'),
          BilingualText(hi: 'पावर लगातार चालू रहती है', en: 'Power remains supplied throughout'),
        ],
        [
          BilingualText(hi: 'विधि', en: 'How Triggered'),
          BilingualText(hi: 'पावर बटन दबाकर', en: 'Pressing the Power button'),
          BilingualText(hi: 'Start -> Restart विकल्प से', en: 'Via Start -> Restart option'),
        ],
        [
          BilingualText(hi: 'POST जांच', en: 'POST Check'),
          BilingualText(hi: 'पूर्ण हार्डवेयर जांच होती है', en: 'Performs full initial POST'),
          BilingualText(hi: 'संक्षिप्त या तेज री-इनिशियलाइज़', en: 'Faster restart sequence'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'CPU की आंतरिक ब्लॉक संरचना',
        en: 'Internal Block Diagram of a CPU',
      ),
      ascii: r'''
+------------------------------------------+
|         CPU (Central Processing Unit)    |
|  +------------------+  +--------------+  |
|  |   Control Unit   |  |  Registers   |  |
|  |       (CU)       |  | (Fast Temp)  |  |
|  +--------+---------+  +------+-------+  |
|           |                   |          |
|           v                   v          |
|  +------------------------------------+  |
|  |  ALU (Arithmetic & Logic Unit)     |  |
|  |   Math: + - * /   Logic: < > =     |  |
|  +------------------------------------+  |
+------------------------------------------+
           ^                    |
           | Data/Address/Ctrl  v
     [ Primary Memory (RAM / ROM) ]
''',
      caption: BilingualText(
        hi: 'चित्र 2.1: CPU के भीतर CU, ALU और रजिस्टर मिलकर प्राथमिक मेमोरी से डेटा का आदान-प्रदान करते हैं।',
        en: 'Fig 2.1: Inside the CPU, the CU, ALU, and registers collaborate closely with primary memory.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'कंप्यूटर बूटिंग प्रवाह (Startup Sequence)',
        en: 'Computer Booting Flow (Startup Sequence)',
      ),
      ascii: r'''
[ Power Button ] -> [ SMPS Power ] -> [ BIOS / UEFI ]
                                             |
                                             v
[ OS Desktop ]   <- [ Load OS to RAM ] <- [ POST Check ]
''',
      caption: BilingualText(
        hi: 'चित्र 2.2: पावर ऑन से लेकर डेस्कटॉप दिखने तक की क्रमिक बूटिंग प्रक्रिया।',
        en: 'Fig 2.2: Step-by-step startup path from pressing power to reaching the OS desktop.',
      ),
    ),
  ],
  shortcuts: [
    'CPU stands for Central Processing Unit — the brain of the computer.',
    'ALU stands for Arithmetic Logic Unit; CU stands for Control Unit.',
    'BIOS stands for Basic Input/Output System; POST stands for Power-On Self Test.',
    'SMPS converts high-voltage AC power into low-voltage DC power.',
    'CMOS battery keeps system date and time running while the PC is off.',
    'USB stands for Universal Serial Bus; HDMI carries both HD video and audio.',
    '1 Byte = 8 Bits; 1 Nibble = 4 Bits.',
    'Cold Boot = Power on from off state; Warm Boot = Restart a running PC.',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कंप्यूटर हार्डवेयर (भौतिक) और सॉफ्टवेयर (निर्देश) के तालमेल से चलता है।',
      en: 'A computer functions only when hardware (physical) and software (instructions) work together.',
    ),
    BilingualText(
      hi: 'सॉफ्टवेयर तीन प्रकार के होते हैं: सिस्टम, एप्लीकेशन और यूटिलिटी।',
      en: 'Software falls into three types: system, application, and utility.',
    ),
    BilingualText(
      hi: 'CPU के तीन मुख्य भाग ALU, CU और रजिस्टर हैं।',
      en: 'The CPU consists of the ALU, CU, and ultra-fast internal registers.',
    ),
    BilingualText(
      hi: 'मदरबोर्ड पर बसों (Data, Address, Control) से डेटा संचारित होता है।',
      en: 'Data moves across the motherboard via Data, Address, and Control buses.',
    ),
    BilingualText(
      hi: 'SMPS AC को DC में बदलता है और UPS बिजली कटने पर बैकअप देता है।',
      en: 'SMPS converts AC to DC, while UPS gives battery backup during outages.',
    ),
    BilingualText(
      hi: 'बूटिंग में BIOS/UEFI और POST जांच के बाद OS RAM में लोड होता है।',
      en: 'During booting, BIOS/UEFI runs POST before loading the OS into RAM.',
    ),
    BilingualText(
      hi: 'USB, HDMI, VGA, RJ-45 और 3.5 mm Audio प्रमुख कनेक्टिविटी पोर्ट्स हैं।',
      en: 'USB, HDMI, VGA, RJ-45, and 3.5 mm audio are standard connectivity ports.',
    ),
    BilingualText(
      hi: 'कंप्यूटर बाइनरी अंकों (0 और 1) में काम करता है; 8 Bits से 1 Byte बनता है।',
      en: 'Computers operate in binary (0 and 1), where 8 bits form 1 byte.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_2_p1',
      title: BilingualText(
        hi: 'CPU कैबिनेट के पीछे मौजूद पोर्ट्स की पहचान',
        en: 'Identifying Rear Ports on a CPU Cabinet',
      ),
      objective: BilingualText(
        hi: 'मदरबोर्ड I/O पैनल के प्रमुख पोर्ट्स और उनसे जुड़े उपकरणों को पहचानना।',
        en: 'Recognize the standard ports on a desktop I/O panel and their matching devices.',
      ),
      toolName: 'Desktop CPU Cabinet',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'सुनिश्चित करें कि कंप्यूटर सुरक्षित ढंग से बंद है और बिना बल लगाए पीछे की ओर देखें।',
          en: 'Ensure the system is off, then inspect the back panel carefully without pulling cables.',
        ),
        BilingualText(
          hi: 'USB, HDMI/VGA, Ethernet (RJ-45), Power Socket और 3.5 mm Audio पोर्ट पहचानें।',
          en: 'Locate the USB, HDMI/VGA, Ethernet (RJ-45), power socket, and 3.5 mm audio jacks.',
        ),
        BilingualText(
          hi: 'नोटबुक में प्रत्येक पोर्ट के आगे उसमें जुड़े डिवाइस का नाम लिखें।',
          en: 'Write down each port name beside the device currently plugged into it.',
        ),
        BilingualText(
          hi: 'चेक करें कि HDMI पोर्ट में वीडियो व ऑडियो दोनों केबल की जरूरत होती है या एक ही पर्याप्त है।',
          en: 'Note whether the display uses VGA (video only) or HDMI (video + audio).',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सभी मुख्य पोर्ट्स की सही सूची और उनके उपयोग की व्यावहारिक पहचान।',
        en: 'An accurate labeled list of rear ports and their corresponding peripherals.',
      ),
    ),
    PracticalTask(
      id: 'basic_2_p2',
      title: BilingualText(
        hi: 'Windows में अपने कंप्यूटर के CPU और RAM विवरण जांचना',
        en: 'Checking CPU and RAM Specifications in Windows',
      ),
      objective: BilingualText(
        hi: 'सिस्टम सेटिंग्स खोलकर प्रोसेसर का नाम, गति और स्थापित RAM की जांच करना।',
        en: 'Use System Information to inspect the installed processor model, speed, and RAM size.',
      ),
      toolName: 'Windows Settings -> System -> About',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'कीबोर्ड पर Windows + I दबाकर Settings विंडो खोलें।',
          en: 'Press Windows + I on the keyboard to open the Settings app.',
        ),
        BilingualText(
          hi: 'System -> About (या "This PC" पर राइट-क्लिक -> Properties) चुनें।',
          en: 'Select System -> About (or right-click "This PC" -> Properties).',
        ),
        BilingualText(
          hi: 'Processor का नाम व GHz गति तथा Installed RAM (जैसे 8 GB) नोटबुक में लिखें।',
          en: 'Record the processor model, GHz rating, and installed RAM amount (e.g., 8 GB).',
        ),
        BilingualText(
          hi: 'System Type (जैसे 64-bit OS) और Windows संस्करण की जानकारी भी लिखें।',
          en: 'Also note the system type (e.g., 64-bit OS) and Windows edition.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'लैब कंप्यूटर के हार्डवेयर (CPU, RAM) और सॉफ्टवेयर (OS संस्करण) की सटीक जानकारी।',
        en: 'A neat specification summary covering both hardware (CPU, RAM) and OS details.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि कंप्यूटर बंद रहने के बाद भी बार-बार तारीख और समय गलत हो जाता है, तो कौन-सा पुर्जा जांचना चाहिए?',
        en: 'If a computer keeps resetting its date and time every time it is turned off, which part should be checked?',
      ),
      answer: BilingualText(
        hi: 'मदरबोर्ड पर लगी छोटी गोल CMOS बैटरी कमजोर या खत्म हो सकती है। उसे बदलने पर सिस्टम घड़ी और BIOS सेटिंग पुनः सुरक्षित रहने लगती हैं।',
        en: 'The small coin-shaped CMOS battery on the motherboard is likely weak or dead. Replacing it restores accurate clock and BIOS retention.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'नया मॉनिटर जोड़ने के लिए VGA और HDMI में से कौन-सा पोर्ट बेहतर है और क्यों?',
        en: 'When connecting a modern monitor, why is HDMI generally preferred over VGA?',
      ),
      answer: BilingualText(
        hi: 'HDMI डिजिटल सिग्नल भेजता है, बेहतर HD रेज़ोल्यूशन देता है और एक ही केबल में वीडियो के साथ ऑडियो भी ले जाता है, जबकि VGA पुराना एनालॉग पोर्ट है और केवल वीडियो भेजता है।',
        en: 'HDMI transmits a sharp digital signal at HD resolutions and carries audio alongside video in one cable, whereas VGA is an older analog video-only interface.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'आप अपने कंप्यूटर का सिस्टम विवरण जल्दी कैसे देख सकते हैं?',
        en: 'How can you quickly inspect your Windows computer specifications?',
      ),
      answer: BilingualText(
        hi: 'कीबोर्ड पर Windows + I दबाकर Settings खोलें, फिर System -> About पर क्लिक करें। वहां CPU, RAM, System Type और Windows संस्करण दिखता है।',
        en: 'Press Windows + I to open Settings and go to System -> About. You will see the CPU, installed RAM, system type, and Windows edition immediately.',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_2_q1',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'कंप्यूटर का मस्तिष्क किसे कहा जाता है?',
        en: 'Which component is known as the brain of the computer?',
      ),
      options: [
        BilingualText(hi: 'RAM', en: 'RAM'),
        BilingualText(hi: 'CPU', en: 'CPU'),
        BilingualText(hi: 'SMPS', en: 'SMPS'),
        BilingualText(hi: 'मॉनिटर', en: 'Monitor'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'CPU (Central Processing Unit) सभी गणनाओं और नियंत्रण का मुख्य केंद्र है।',
        en: 'The CPU handles instruction execution and system control.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q2',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'ALU का पूर्ण रूप क्या है?',
        en: 'What is the full form of ALU?',
      ),
      options: [
        BilingualText(hi: 'Arithmetic Logic Unit', en: 'Arithmetic Logic Unit'),
        BilingualText(hi: 'Automatic Load Unit', en: 'Automatic Load Unit'),
        BilingualText(hi: 'Applied Link Utility', en: 'Applied Link Utility'),
        BilingualText(hi: 'Active Logic User', en: 'Active Logic User'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ALU गणितीय और तार्किक दोनों प्रकार के संचालन करता है।',
        en: 'ALU stands for Arithmetic Logic Unit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q3',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा सॉफ्टवेयर नहीं है?',
        en: 'Which of the following is NOT software?',
      ),
      options: [
        BilingualText(hi: 'Windows 11', en: 'Windows 11'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
        BilingualText(hi: 'मदरबोर्ड (Motherboard)', en: 'Motherboard'),
        BilingualText(hi: 'एंटीवायरस', en: 'Antivirus'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'मदरबोर्ड एक भौतिक हार्डवेयर घटक है, सॉफ्टवेयर नहीं।',
        en: 'The motherboard is physical hardware, not software.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q4',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'कंप्यूटर में सभी आंतरिक पुर्जे मुख्यतः किस बोर्ड से जुड़ते हैं?',
        en: 'All internal components mainly connect to which large circuit board?',
      ),
      options: [
        BilingualText(hi: 'कीबोर्ड', en: 'Keyboard'),
        BilingualText(hi: 'मदरबोर्ड', en: 'Motherboard'),
        BilingualText(hi: 'साउंड बार', en: 'Soundbar'),
        BilingualText(hi: 'स्कैनर प्लेट', en: 'Scanner Plate'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'मदरबोर्ड CPU, RAM, स्टोरेज और पोर्ट्स को आपस में जोड़ता है।',
        en: 'The motherboard links the CPU, RAM, storage, and external ports.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q5',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा सिस्टम सॉफ्टवेयर का उदाहरण है?',
        en: 'Which of the following is an example of system software?',
      ),
      options: [
        BilingualText(hi: 'MS Word', en: 'MS Word'),
        BilingualText(hi: 'Photoshop', en: 'Photoshop'),
        BilingualText(hi: 'Windows ऑपरेटिंग सिस्टम', en: 'Windows Operating System'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम मुख्य सिस्टम सॉफ्टवेयर है जो हार्डवेयर और ऐप्स का प्रबंधन करता है।',
        en: 'An operating system is core system software managing hardware and apps.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q6',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'एंटीवायरस किस श्रेणी का सॉफ्टवेयर है?',
        en: 'Antivirus belongs to which category of software?',
      ),
      options: [
        BilingualText(hi: 'यूटिलिटी सॉफ्टवेयर', en: 'Utility Software'),
        BilingualText(hi: 'हार्डवेयर ड्राइव', en: 'Hardware Drive'),
        BilingualText(hi: 'फर्मवेयर चिप', en: 'Firmware Chip'),
        BilingualText(hi: 'सिस्टम बस', en: 'System Bus'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'एंटीवायरस और बैकअप टूल सिस्टम रखरखाव करने वाले यूटिलिटी सॉफ्टवेयर हैं।',
        en: 'Antivirus and cleanup tools are utility software for maintenance and safety.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q7',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'AC बिजली को कंप्यूटर के लिए DC वोल्टेज में कौन बदलता है?',
        en: 'Which unit converts wall AC power into DC voltage for computer components?',
      ),
      options: [
        BilingualText(hi: 'CPU', en: 'CPU'),
        BilingualText(hi: 'ALU', en: 'ALU'),
        BilingualText(hi: 'CMOS', en: 'CMOS'),
        BilingualText(hi: 'SMPS', en: 'SMPS'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'SMPS (Switched-Mode Power Supply) सुरक्षित DC वोल्टेज प्रदान करता है।',
        en: 'The SMPS converts incoming AC power into regulated DC power.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q8',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'बंद कंप्यूटर में तारीख और समय सुरक्षित रखने में कौन मदद करता है?',
        en: 'Which component preserves the system date and time when the PC is off?',
      ),
      options: [
        BilingualText(hi: 'CMOS बैटरी', en: 'CMOS Battery'),
        BilingualText(hi: 'HDMI केबल', en: 'HDMI Cable'),
        BilingualText(hi: 'स्पीकर', en: 'Speaker'),
        BilingualText(hi: 'कीबोर्ड LED', en: 'Keyboard LED'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'मदरबोर्ड की CMOS बैटरी घड़ी और BIOS सेटिंग चालू रखती है।',
        en: 'The CMOS coin cell powers the real-time clock and BIOS settings.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q9',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'चलते हुए कंप्यूटर को रीस्टार्ट करना क्या कहलाता है?',
        en: 'Restarting an already running computer is called:',
      ),
      options: [
        BilingualText(hi: 'Cold Boot', en: 'Cold Boot'),
        BilingualText(hi: 'Warm Boot', en: 'Warm Boot'),
        BilingualText(hi: 'Hard Copy', en: 'Hard Copy'),
        BilingualText(hi: 'Deep Sleep', en: 'Deep Sleep'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'चलते सिस्टम को Restart करना Warm Boot कहलाता है।',
        en: 'Restarting a powered-on machine is known as a warm boot.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q10',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'POST का पूर्ण रूप क्या है?',
        en: 'What is the full form of POST?',
      ),
      options: [
        BilingualText(hi: 'Print Output System Test', en: 'Print Output System Test'),
        BilingualText(hi: 'Port Operation Start Tool', en: 'Port Operation Start Tool'),
        BilingualText(hi: 'Power-On Self Test', en: 'Power-On Self Test'),
        BilingualText(hi: 'Primary OS Setup Task', en: 'Primary OS Setup Task'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'POST स्टार्टअप पर RAM व हार्डवेयर की स्वतः जांच करता है।',
        en: 'POST stands for Power-On Self Test run during boot.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q11',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'कौन-सी बस केवल एक ही दिशा में मेमोरी का पता ले जाती है?',
        en: 'Which bus carries memory addresses in a single direction from the CPU?',
      ),
      options: [
        BilingualText(hi: 'Data Bus', en: 'Data Bus'),
        BilingualText(hi: 'Address Bus', en: 'Address Bus'),
        BilingualText(hi: 'USB Cable', en: 'USB Cable'),
        BilingualText(hi: 'Audio Line', en: 'Audio Line'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Address Bus एक-दिशात्मक (Unidirectional) होती है।',
        en: 'The Address Bus is unidirectional from CPU to memory/devices.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q12',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'एक ही केबल में HD वीडियो और ऑडियो दोनों कौन-सा पोर्ट भेजता है?',
        en: 'Which port transmits both HD video and digital audio through a single cable?',
      ),
      options: [
        BilingualText(hi: 'VGA', en: 'VGA'),
        BilingualText(hi: 'RJ-45', en: 'RJ-45'),
        BilingualText(hi: '3.5 mm Jack', en: '3.5 mm Jack'),
        BilingualText(hi: 'HDMI', en: 'HDMI'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'HDMI एक साथ डिजिटल वीडियो और ऑडियो दोनों ले जाता है।',
        en: 'HDMI carries high-definition video and audio in one cable.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q13',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'वायर्ड इंटरनेट केबल जोड़ने के लिए किस पोर्ट का उपयोग होता है?',
        en: 'Which port is used to plug in a wired internet cable?',
      ),
      options: [
        BilingualText(hi: 'Ethernet (RJ-45)', en: 'Ethernet (RJ-45)'),
        BilingualText(hi: 'HDMI', en: 'HDMI'),
        BilingualText(hi: 'VGA', en: 'VGA'),
        BilingualText(hi: 'Audio Jack', en: 'Audio Jack'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Ethernet (RJ-45) पोर्ट LAN व वायर्ड इंटरनेट कनेक्शन देता है।',
        en: 'Ethernet (RJ-45) supports stable wired LAN/internet connections.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q14',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'प्रोसेसर की गति सामान्यतः किस इकाई में मापी जाती है?',
        en: 'Processor clock speed is commonly measured in which unit?',
      ),
      options: [
        BilingualText(hi: 'मीटर (Meter)', en: 'Meter'),
        BilingualText(hi: 'वाट (Watt)', en: 'Watt'),
        BilingualText(hi: 'गीगाहर्ट्ज (GHz)', en: 'Gigahertz (GHz)'),
        BilingualText(hi: 'पिक्सेल (Pixel)', en: 'Pixel'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'CPU की घड़ी गति गीगाहर्ट्ज (GHz) में व्यक्त की जाती है।',
        en: 'Modern CPU clock speed is measured in gigahertz (GHz).',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q15',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'CPU के अंदर मौजूद सबसे तेज अस्थायी मेमोरी क्या कहलाती है?',
        en: 'What is the fastest tiny temporary storage located inside the CPU?',
      ),
      options: [
        BilingualText(hi: 'हार्ड डिस्क', en: 'Hard Disk'),
        BilingualText(hi: 'रजिस्टर (Registers)', en: 'Registers'),
        BilingualText(hi: 'पेन ड्राइव', en: 'Pen Drive'),
        BilingualText(hi: 'DVD', en: 'DVD'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'रजिस्टर CPU के भीतर ही मौजूद होते हैं और सबसे तेज कार्य करते हैं।',
        en: 'Registers sit right inside the CPU core for ultra-fast access.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q16',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: '1 Byte में कितने Bits होते हैं?',
        en: 'How many Bits make 1 Byte?',
      ),
      options: [
        BilingualText(hi: '4 Bits', en: '4 Bits'),
        BilingualText(hi: '6 Bits', en: '6 Bits'),
        BilingualText(hi: '16 Bits', en: '16 Bits'),
        BilingualText(hi: '8 Bits', en: '8 Bits'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: '8 बाइनरी अंकों (Bits) के समूह से 1 Byte बनता है।',
        en: 'One byte consists of exactly 8 bits.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q17',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'नए प्रिंटर को Windows के साथ जोड़कर चलाने के लिए कौन-सा सॉफ्टवेयर चाहिए?',
        en: 'Which software helps Windows communicate properly with a newly attached printer?',
      ),
      options: [
        BilingualText(hi: 'डिवाइस ड्राइवर', en: 'Device Driver'),
        BilingualText(hi: 'पेंट ऐप', en: 'Paint App'),
        BilingualText(hi: 'कैलकुलेटर', en: 'Calculator'),
        BilingualText(hi: 'वॉलपेपर पैक', en: 'Wallpaper Pack'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'डिवाइस ड्राइवर OS और हार्डवेयर उपकरण के बीच अनुवादक का कार्य करता है।',
        en: 'A device driver translates between the OS and a hardware device.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q18',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'अचानक बिजली जाने पर कंप्यूटर को कुछ मिनट बैटरी बैकअप कौन देता है?',
        en: 'Which device gives a desktop temporary battery backup during a power cut?',
      ),
      options: [
        BilingualText(hi: 'VGA', en: 'VGA'),
        BilingualText(hi: 'USB Hub', en: 'USB Hub'),
        BilingualText(hi: 'UPS', en: 'UPS'),
        BilingualText(hi: 'Scanner', en: 'Scanner'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'UPS (Uninterruptible Power Supply) फाइल सहेजने व सुरक्षित बंद करने का समय देता है।',
        en: 'A UPS keeps the desktop running long enough to save files and shut down.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q19',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'Windows Settings खोलने की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut opens Windows Settings quickly?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Windows + I', en: 'Windows + I'),
        BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'),
        BilingualText(hi: 'Alt + F1', en: 'Alt + F1'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Windows + I सीधे Settings ऐप खोलता है।',
        en: 'Pressing Windows + I launches the Settings app.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_q20',
      courseId: 'basic',
      chapterId: 'basic_2',
      prompt: BilingualText(
        hi: 'USB का सही पूर्ण रूप क्या है?',
        en: 'What is the correct full form of USB?',
      ),
      options: [
        BilingualText(hi: 'Universal Serial Bus', en: 'Universal Serial Bus'),
        BilingualText(hi: 'United System Box', en: 'United System Box'),
        BilingualText(hi: 'User Software Base', en: 'User Software Base'),
        BilingualText(hi: 'Unified Screen Board', en: 'Unified Screen Board'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'USB का पूरा नाम Universal Serial Bus है।',
        en: 'USB stands for Universal Serial Bus.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb1',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CPU का पूर्ण रूप ________ है।',
        en: 'CPU stands for ________.',
      ),
      acceptedAnswers: ['central processing unit'],
      explanation: BilingualText(
        hi: 'CPU का पूरा नाम Central Processing Unit होता है।',
        en: 'CPU expands to Central Processing Unit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb2',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'गणितीय और तार्किक तुलना करने वाले CPU भाग को ________ कहते हैं।',
        en: 'The CPU unit that performs math and logic comparisons is the ________.',
      ),
      acceptedAnswers: ['alu', 'arithmetic logic unit'],
      explanation: BilingualText(
        hi: 'ALU सभी गणनात्मक व तार्किक कार्य संपन्न करती है।',
        en: 'The ALU handles arithmetic and logical operations.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb3',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रोग्रामों व निर्देशों के समूह को ________ कहा जाता है।',
        en: 'A collection of programs and instructions is called ________.',
      ),
      acceptedAnswers: ['software'],
      explanation: BilingualText(
        hi: 'हार्डवेयर को संचालित करने वाले प्रोग्राम सॉफ्टवेयर कहलाते हैं।',
        en: 'Programs directing hardware form software.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb4',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CPU कैबिनेट के अंदर स्थित सबसे बड़ा सर्किट बोर्ड ________ कहलाता है।',
        en: 'The largest main circuit board inside the CPU cabinet is the ________.',
      ),
      acceptedAnswers: ['motherboard', 'mainboard'],
      explanation: BilingualText(
        hi: 'सभी आंतरिक पुर्जे मदरबोर्ड से जुड़े रहते हैं।',
        en: 'All core internal parts plug into the motherboard.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb5',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बंद कंप्यूटर को पावर बटन से पहली बार चालू करना ________ कहलाता है।',
        en: 'Starting a completely powered-off computer is called ________ boot.',
      ),
      acceptedAnswers: ['cold', 'cold boot'],
      explanation: BilingualText(
        hi: 'पूरी तरह बंद अवस्था से स्टार्ट करना Cold Boot कहलाता है।',
        en: 'Starting from an off state is called a cold boot.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb6',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'स्टार्टअप पर हार्डवेयर की स्वतः जांच प्रक्रिया ________ कहलाती है।',
        en: 'The automatic hardware check performed at startup is called ________.',
      ),
      acceptedAnswers: ['post', 'power-on self test'],
      explanation: BilingualText(
        hi: 'BIOS/UEFI द्वारा की गई इस प्रारंभिक जांच को POST कहते हैं।',
        en: 'This initial check run by BIOS/UEFI is POST.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb7',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ इकाई AC वोल्टेज को कंप्यूटर योग्य DC में बदलती है।',
        en: 'The ________ converts AC wall power into regulated DC power.',
      ),
      acceptedAnswers: ['smps'],
      explanation: BilingualText(
        hi: 'SMPS कंप्यूटर के सभी पुर्जों को सही DC वोल्टेज देता है।',
        en: 'The SMPS delivers safe DC voltages to internal components.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb8',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '4 Bits मिलकर 1 ________ बनाते हैं।',
        en: '4 Bits together make 1 ________.',
      ),
      acceptedAnswers: ['nibble'],
      explanation: BilingualText(
        hi: '4 Bits = 1 Nibble और 8 Bits = 1 Byte।',
        en: '4 bits equal one nibble; 8 bits equal one byte.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb9',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'VGA पोर्ट में ________ पिन होते हैं और यह केवल वीडियो भेजता है।',
        en: 'A VGA connector is a ________-pin video-only display port.',
      ),
      acceptedAnswers: ['15'],
      explanation: BilingualText(
        hi: 'VGA एक मानक 15-पिन नीला वीडियो कनेक्टर है।',
        en: 'VGA uses a standard 15-pin blue video-only connector.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_fb10',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ सॉफ्टवेयर का उपयोग OS और किसी नए हार्डवेयर के बीच संवाद के लिए होता है।',
        en: 'A device ________ enables communication between the OS and a hardware device.',
      ),
      acceptedAnswers: ['driver', 'device driver'],
      explanation: BilingualText(
        hi: 'ड्राइवर बिना प्रिंटर या ग्राफिक्स कार्ड सही से नहीं चलते।',
        en: 'Hardware such as printers rely on drivers to work with the OS.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf1',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर केवल हार्डवेयर से चल सकता है, सॉफ्टवेयर की कोई आवश्यकता नहीं।',
        en: 'A computer can work with hardware alone without any software.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — बिना सॉफ्टवेयर के हार्डवेयर को कोई निर्देश नहीं मिलते।',
        en: 'False — without software, hardware cannot perform useful tasks.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf2',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Control Unit (CU) डेटा प्रवाह को ट्रैफिक कंट्रोलर की तरह नियंत्रित करती है।',
        en: 'The Control Unit (CU) directs data flow like a traffic controller.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — CU सभी इकाइयों को उचित समय पर संकेत भेजती है।',
        en: 'True — the CU sends timing and control signals across units.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf3',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MS Word एक सिस्टम सॉफ्टवेयर है।',
        en: 'MS Word is system software.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — MS Word एक एप्लीकेशन सॉफ्टवेयर है।',
        en: 'False — MS Word is application software for document creation.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf4',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'VGA पोर्ट वीडियो के साथ डिजिटल ऑडियो भी भेजता है।',
        en: 'A VGA port carries digital audio along with video.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — VGA केवल वीडियो भेजता है; HDMI दोनों भेजता है।',
        en: 'False — VGA carries video only; HDMI transmits both video and audio.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf5',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'CMOS बैटरी बंद कंप्यूटर में भी तारीख और समय चालू रखती है।',
        en: 'The CMOS battery keeps date and time active while the computer is off.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — CMOS सेल मदरबोर्ड पर यही कार्य करती है।',
        en: 'True — the coin-cell battery powers the clock and BIOS memory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf6',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Data Bus द्वि-दिशात्मक (Bidirectional) होती है।',
        en: 'The Data Bus is bidirectional.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — डेटा CPU से मेमोरी और मेमोरी से CPU दोनों ओर आता-जाता है।',
        en: 'True — data travels both to and from the CPU.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf7',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'बूटिंग प्रक्रिया के दौरान ऑपरेटिंग सिस्टम RAM में लोड होता है।',
        en: 'During booting, the operating system is loaded into RAM.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — तेज निष्पादन के लिए OS स्टोरेज से RAM में लोड किया जाता है।',
        en: 'True — the bootloader copies the OS from storage into RAM.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf8',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर सीधे हिंदी वाक्य को इलेक्ट्रॉनिक सर्किट में समझता है।',
        en: 'Electronic computer circuits directly understand Hindi sentences without binary.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — अंदर सभी डेटा 0 और 1 के बाइनरी कोड में बदलता है।',
        en: 'False — circuits only operate on binary digits 0 and 1.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf9',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एंटीवायरस और डिस्क क्लीनअप यूटिलिटी सॉफ्टवेयर के उदाहरण हैं।',
        en: 'Antivirus and Disk Cleanup are examples of utility software.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — ये सिस्टम की सुरक्षा और देखभाल में सहायक होते हैं।',
        en: 'True — both utilities maintain, clean, and protect the system.',
      ),
    ),
    ExamQuestion(
      id: 'basic_2_tf10',
      courseId: 'basic',
      chapterId: 'basic_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Warm Boot करने के लिए कंप्यूटर का मुख्य बिजली प्लग खींचना पड़ता है।',
        en: 'Performing a warm boot requires unplugging the main power cable.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Warm Boot को Start -> Restart विकल्प से सुरक्षित रूप से किया जाता है।',
        en: 'False — a warm boot is safely performed via Start -> Restart.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'हार्डवेयर और सॉफ्टवेयर में क्या अंतर है?',
        en: 'Differentiate between hardware and software.',
      ),
      answer: BilingualText(
        hi: 'हार्डवेयर कंप्यूटर के भौतिक भाग हैं जिन्हें छुआ जा सकता है (जैसे मॉनिटर, CPU)। सॉफ्टवेयर निर्देशों का समूह है जो हार्डवेयर को चलाता है (जैसे Windows, MS Word)।',
        en: 'Hardware consists of tangible physical parts (monitor, CPU), while software consists of intangible programs that control hardware (Windows, MS Word).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'ALU और CU के कार्य संक्षेप में लिखिए।',
        en: 'Briefly explain the functions of ALU and CU.',
      ),
      answer: BilingualText(
        hi: 'ALU गणितीय गणनाएं और तार्किक तुलनाएं करती है, जबकि CU निर्देशों को डिकोड करके पूरे सिस्टम में डेटा प्रवाह और समय को नियंत्रित करती है।',
        en: 'The ALU performs arithmetic and logical operations, while the CU decodes instructions and directs data flow and timing across all units.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'मदरबोर्ड क्या होता है?',
        en: 'What is a motherboard?',
      ),
      answer: BilingualText(
        hi: 'मदरबोर्ड कैबिनेट के अंदर लगा मुख्य सर्किट बोर्ड है जिससे CPU, RAM, स्टोरेज ड्राइव, CMOS बैटरी और बाहरी पोर्ट्स जुड़ते हैं।',
        en: 'The motherboard is the main circuit board inside the cabinet connecting the CPU, RAM, storage drives, CMOS battery, and external ports.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'BIOS और POST में क्या संबंध है?',
        en: 'How are BIOS and POST related?',
      ),
      answer: BilingualText(
        hi: 'पावर ऑन होते ही BIOS/UEFI फर्मवेयर सबसे पहले POST (Power-On Self Test) चलाकर जांचता है कि RAM, कीबोर्ड और स्टोरेज ठीक कार्य कर रहे हैं या नहीं।',
        en: 'Right after power-on, BIOS/UEFI firmware runs POST (Power-On Self Test) to verify that RAM, keyboard, and drives are working properly.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Cold Boot और Warm Boot में अंतर बताइए।',
        en: 'Distinguish between Cold Boot and Warm Boot.',
      ),
      answer: BilingualText(
        hi: 'पूरी तरह बंद कंप्यूटर को पावर बटन से चालू करना Cold Boot है, जबकि चलते कंप्यूटर को Restart विकल्प से पुनः प्रारंभ करना Warm Boot है।',
        en: 'Starting a completely powered-off PC is a cold boot, whereas restarting an already running PC is a warm boot.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'SMPS का मुख्य कार्य क्या है?',
        en: 'What is the main function of an SMPS?',
      ),
      answer: BilingualText(
        hi: 'SMPS दीवार के सॉकेट की AC बिजली को मदरबोर्ड, CPU और ड्राइव के लिए आवश्यक सुरक्षित कम वोल्टेज DC बिजली में बदलता है।',
        en: 'The SMPS converts high-voltage AC wall power into regulated low-voltage DC power required by internal PC parts.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'फर्मवेयर और डिवाइस ड्राइवर में एक अंतर लिखिए।',
        en: 'Write one difference between firmware and a device driver.',
      ),
      answer: BilingualText(
        hi: 'फर्मवेयर हार्डवेयर चिप में स्थायी रूप से सेव होता है (जैसे BIOS), जबकि ड्राइवर OS में इंस्टॉल होने वाला सॉफ्टवेयर है जो बाहरी उपकरण से संवाद कराता है।',
        en: 'Firmware is permanently embedded inside hardware chips (like BIOS), whereas a driver is installed in the OS to talk to peripherals.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'तीन प्रकार की सिस्टम बसों के नाम लिखिए।',
        en: 'Name the three types of system buses.',
      ),
      answer: BilingualText(
        hi: 'तीन प्रमुख सिस्टम बसें हैं: Data Bus, Address Bus और Control Bus।',
        en: 'The three main system buses are the Data Bus, Address Bus, and Control Bus.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'HDMI और VGA में मुख्य अंतर क्या है?',
        en: 'What is the main difference between HDMI and VGA?',
      ),
      answer: BilingualText(
        hi: 'HDMI डिजिटल सिग्नल के साथ HD वीडियो और ऑडियो दोनों भेजता है, जबकि VGA पुराना एनालॉग पोर्ट है जो केवल वीडियो भेजता है।',
        en: 'HDMI sends digital HD video and audio over one cable, while VGA is an older analog connector carrying video only.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'बिट, निबल और बाइट को परिभाषित कीजिए।',
        en: 'Define bit, nibble, and byte.',
      ),
      answer: BilingualText(
        hi: 'एक बाइनरी अंक (0 या 1) Bit कहलाता है। 4 Bits से 1 Nibble और 8 Bits से 1 Byte बनता है।',
        en: 'A single binary digit (0 or 1) is a bit. Four bits make one nibble, and eight bits make one byte.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'सॉफ्टवेयर के तीनों प्रकारों (System, Application, Utility) को उदाहरण सहित समझाइए।',
        en: 'Explain the three types of software (System, Application, Utility) with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. सिस्टम सॉफ्टवेयर: कंप्यूटर हार्डवेयर को नियंत्रित करता है और अन्य प्रोग्रामों को प्लेटफॉर्म देता है। उदाहरण: Windows, Linux, BIOS, Device Drivers।\n2. एप्लीकेशन सॉफ्टवेयर: उपयोगकर्ता के विशेष कार्य पूरा करता है। उदाहरण: MS Word (टाइपिंग), MS Excel (गणना), Chrome (ब्राउजिंग), MS Paint (ड्राइंग)।\n3. यूटिलिटी सॉफ्टवेयर: कंप्यूटर की सुरक्षा, सफाई व प्रदर्शन बेहतर करता है। उदाहरण: Antivirus, Disk Cleanup, Backup Tools, ZIP Archiver।',
        en: '1. System Software: Manages hardware and provides a platform for other programs. Examples: Windows, Linux, BIOS, Device Drivers.\n2. Application Software: Built for specific user tasks. Examples: MS Word (documents), MS Excel (spreadsheets), Chrome (web), MS Paint (drawing).\n3. Utility Software: Maintains, optimizes, and secures the system. Examples: Antivirus, Disk Cleanup, Backup Tools, ZIP Archivers.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'CPU की आंतरिक संरचना तथा ALU, CU और रजिस्टरों की कार्यप्रणाली का वर्णन कीजिए।',
        en: 'Describe the internal structure of the CPU and explain how ALU, CU, and registers work.',
      ),
      outlineAnswer: BilingualText(
        hi: 'CPU कंप्यूटर का मस्तिष्क है जिसके तीन मुख्य घटक हैं:\n1. ALU (Arithmetic Logic Unit): सभी गणितीय क्रियाएं (+, −, ×, ÷) और तार्किक तुलनाएं (<, >, =, AND, OR) करती है।\n2. CU (Control Unit): मेमोरी से निर्देश लाती है, डिकोड करती है और अन्य सभी उपकरणों को नियंत्रण सिग्नल भेजती है।\n3. Registers: CPU के भीतर अत्यंत तेज छोटी मेमोरी होती है जो सक्रिय डेटा, पता व परिणाम क्षणभर रखती है।\n\nतीनों घटक सिस्टम बसों के माध्यम से RAM और इनपुट/आउटपुट डिवाइस से जुड़े रहते हैं।',
        en: 'The CPU is the computer\'s brain made up of three cooperating sections:\n1. ALU (Arithmetic Logic Unit): Performs all arithmetic (+, −, ×, ÷) and logical comparisons (<, >, =, AND, OR).\n2. CU (Control Unit): Fetches instructions from memory, decodes them, and dispatches control signals across hardware.\n3. Registers: Ultra-fast mini-memory inside the CPU holding active data, addresses, and intermediate values.\n\nAll three connect to RAM and peripherals through motherboard system buses.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की बूटिंग प्रक्रिया को चरणबद्ध समझाइए तथा Cold व Warm बूट का अंतर स्पष्ट करें।',
        en: 'Explain the booting process step by step and differentiate between Cold and Warm boot.',
      ),
      outlineAnswer: BilingualText(
        hi: 'बूटिंग चरण:\n1. Power On: SMPS सभी आंतरिक घटकों को DC बिजली देता है।\n2. BIOS/UEFI Start: मदरबोर्ड की ROM चिप का फर्मवेयर सक्रिय होता है।\n3. POST (Power-On Self Test): RAM, डिस्प्ले, कीबोर्ड व ड्राइव की जांच।\n4. Bootloader: स्टोरेज से ऑपरेटिंग सिस्टम खोजकर RAM में लोड करता है।\n5. Desktop Ready: लॉगिन स्क्रीन व कार्य वातावरण तैयार होता है।\n\nअंतर:\n- Cold Boot: पूरी तरह बंद सिस्टम को पावर बटन से चालू करना।\n- Warm Boot: चलते सिस्टम को Start -> Restart से पुनः लोड करना।',
        en: 'Booting Steps:\n1. Power On: SMPS delivers regulated DC power to internal hardware.\n2. BIOS/UEFI Start: Permanent firmware inside ROM activates.\n3. POST (Power-On Self Test): Checks RAM, display, keyboard, and storage.\n4. Bootloader: Finds the OS on SSD/HDD and copies it into RAM.\n5. Desktop Ready: User login or desktop workspace opens.\n\nDifference:\n- Cold Boot: Powering on a completely off computer.\n- Warm Boot: Restarting an already running computer via Start -> Restart.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'मदरबोर्ड क्या है? इस पर स्थित प्रमुख स्लॉट्स, बैटरी और पोर्ट्स का वर्णन कीजिए।',
        en: 'What is a motherboard? Describe its key slots, battery, and external ports.',
      ),
      outlineAnswer: BilingualText(
        hi: 'मदरबोर्ड कंप्यूटर का मुख्य सर्किट बोर्ड है जो हर घटक को विद्युत व डेटा संपर्क प्रदान करता है।\nप्रमुख भाग:\n1. CPU Socket: प्रोसेसर लगाने का स्थान।\n2. RAM Slots (DIMM): मुख्य मेमोरी मॉड्यूल के लिए।\n3. SATA / M.2 Slots: HDD और तेज NVMe SSD जोड़ने के लिए।\n4. CMOS Battery: बंद स्थिति में तारीख, समय व BIOS सेटिंग सुरक्षित रखती है।\n5. System Buses: Data, Address और Control बसें।\n6. बाहरी पोर्ट्स: USB, HDMI, VGA, RJ-45 (Ethernet) और 3.5 mm Audio Jack।',
        en: 'The motherboard is the main printed circuit board providing electrical power and data pathways to every component.\nKey Parts:\n1. CPU Socket: Holds and links the processor.\n2. RAM Slots (DIMM): Houses primary memory modules.\n3. SATA / M.2 Slots: Connects HDDs and high-speed NVMe SSDs.\n4. CMOS Battery: Retains date, time, and BIOS settings while powered off.\n5. System Buses: Data, Address, and Control pathways.\n6. External Ports: USB, HDMI, VGA, RJ-45 (Ethernet), and 3.5 mm audio jacks.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर के पांच प्रमुख बाहरी पोर्ट्स और उनके उपयोग लिखिए तथा SMPS व UPS का महत्व समझाइए।',
        en: 'List five common external computer ports with uses, and explain the importance of SMPS and UPS.',
      ),
      outlineAnswer: BilingualText(
        hi: 'पांच प्रमुख पोर्ट्स:\n1. USB: कीबोर्ड, माउस, पेन ड्राइव और प्रिंटर जोड़ने हेतु।\n2. HDMI: HD वीडियो और डिजिटल ऑडियो दोनों के लिए।\n3. VGA: पुराने मॉनिटर/प्रोजेक्टर के लिए 15-पिन वीडियो पोर्ट।\n4. Ethernet (RJ-45): स्थिर वायर्ड नेटवर्क व इंटरनेट कनेक्शन।\n5. Audio Jack (3.5 mm): हेडफोन, स्पीकर व माइक्रोफोन।\n\nSMPS और UPS का महत्व:\n- SMPS दीवार के AC को सुरक्षित DC वोल्टेज में बदलकर सभी पुर्जों को नुकसान से बचाता है।\n- UPS बिजली जाने पर बैटरी बैकअप देता है ताकि डेटा सुरक्षित रहे और सिस्टम को ठीक से बंद किया जा सके।',
        en: 'Five Common Ports:\n1. USB: Connects keyboards, mice, pen drives, and printers.\n2. HDMI: Transmits digital HD video and audio together.\n3. VGA: 15-pin analog video-only display port.\n4. Ethernet (RJ-45): Reliable wired LAN/internet port.\n5. Audio Jack (3.5 mm): Connects speakers, headphones, and mics.\n\nImportance of SMPS & UPS:\n- SMPS safely converts AC mains power into low-voltage DC power for internal circuits.\n- UPS supplies backup battery power during outages so files can be saved and the PC shut down safely.',
      ),
    ),
  ],
);
