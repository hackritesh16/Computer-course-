import '../../../models/course_models.dart';

const Chapter adcaCh09 = Chapter(
  id: 'adca_9',
  courseId: 'adca',
  number: 9,
  title: BilingualText(
    hi: 'कंप्यूटर हार्डवेयर, PC असेंबली और ट्रबलशूटिंग',
    en: 'Computer Hardware, PC Assembly & Troubleshooting',
  ),
  summary: BilingualText(
    hi: 'मदरबोर्ड, CPU सॉकेट, DDR4/DDR5 RAM, NVMe/SATA SSD, SMPS/PSU, BIOS/UEFI, POST, कूलिंग व थर्मल पेस्ट, ESD सुरक्षा, स्टेप-बाई-स्टेप PC असेंबली और व्यवस्थित हार्डवेयर निदान।',
    en: 'Deep hardware handbook covering motherboards, CPU sockets, DDR4/DDR5 RAM, NVMe vs SATA SSDs, PSU/SMPS, BIOS/UEFI, POST beep codes, cooling and thermal paste, ESD safety, assembly steps, and diagnostics.',
  ),
  introduction: BilingualText(
    hi: 'सॉफ्टवेयर कितना भी उन्नत हो, उसकी गति, स्थिरता और विश्वसनीयता अंततः भौतिक हार्डवेयर पर निर्भर करती है। एक दक्ष ADCA तकनीशियन या IT सपोर्ट विशेषज्ञ को कंप्यूटर के हर आंतरिक घटक — मदरबोर्ड, प्रोसेसर, RAM, स्टोरेज, पावर सप्लाई (SMPS/PSU) और कूलिंग सिस्टम — की कार्यप्रणाली व अनुकूलता (Compatibility) समझनी चाहिए। इस अध्याय में आप स्थिर विद्युत सुरक्षा (ESD) के साथ संपूर्ण डेस्कटॉप PC असेंबली, BIOS/UEFI कॉन्फ़िगरेशन, POST बूट क्रम और वास्तविक दुनिया के "No Power" या "No Display" जैसे दोषों का वैज्ञानिक निदान सीखेंगे।',
    en: 'No matter how advanced software becomes, speed, uptime, and thermal stability depend directly on physical hardware. A competent ADCA technician or IT support engineer must understand how motherboards, CPUs, RAM generations, storage buses, PSUs, and cooling systems work together and remain compatible. This chapter covers ESD-safe desktop PC assembly, BIOS/UEFI tuning, POST diagnostics, and methodical troubleshooting for real-world issues like no power, no display, overheating, and storage failures.',
  ),
  durationMinutes: 140,
  notes: [
    NoteSection(
      id: 'adca_9_n1',
      tag: BilingualText(hi: 'सुरक्षा मानक', en: 'ESD Safety'),
      heading: BilingualText(
        hi: '1. ESD सुरक्षा और कार्यस्थल की तैयारी',
        en: '1. ESD Safety & Workshop Preparation',
      ),
      content: BilingualText(
        hi: 'हमारे शरीर में जमा स्थिर विद्युत (Electrostatic Discharge - ESD) संवेदनशील माइक्रोचिप्स (CPU, RAM, मदरबोर्ड) को एक अदृश्य चिंगारी से स्थायी रूप से खराब कर सकती है। मानव को ESD 3,000V पर महसूस होता है, जबकि चिप केवल 100V में नष्ट हो सकती है। असेंबली से पहले हमेशा बिजली प्लग निकालकर एंटी-स्टैटिक कलाई बैंड (ESD Wrist Strap) का उपयोग करें।',
        en: 'Electrostatic Discharge (ESD) from your hands can permanently damage sensitive silicon inside CPUs, RAM, and motherboards without any visible spark. Humans typically feel ESD around 3,000 volts, whereas MOSFETs inside modern ICs can fail below 100 volts. Always unplug AC mains, discharge residual power, and ground yourself with an ESD wrist strap.',
      ),
      keyPoints: [
        BilingualText(hi: 'कालीन (Carpet) की बजाय लकड़ी या रबर मैट वाले कार्यस्थल पर काम करें।', en: 'Work on wooden or anti-static bench mats instead of standing on carpet.'),
        BilingualText(hi: 'PSU का स्विच बंद कर प्लग निकालें और पावर बटन 10 सेकंड दबाकर कैपेसिटर डिस्चार्ज करें।', en: 'Unplug AC mains and hold the case power button for 10 seconds to drain residual capacitor charge.'),
        BilingualText(hi: 'RAM व GPU को सुनहरे कॉन्टैक्ट पिनों की बजाय किनारों से पकड़ें।', en: 'Hold RAM sticks, expansion cards, and CPUs strictly by their edges — never touch gold contacts.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n2',
      tag: BilingualText(hi: 'मुख्य बोर्ड', en: 'Motherboard'),
      heading: BilingualText(
        hi: '2. मदरबोर्ड फॉर्म फ़ैक्टर्स, चिपसेट और स्लॉट्स',
        en: '2. Motherboard Form Factors, Chipsets & Expansion Buses',
      ),
      content: BilingualText(
        hi: 'मदरबोर्ड (Mainboard) वह मुद्रित सर्किट बोर्ड (PCB) है जो CPU, RAM, स्टोरेज, ग्राफ़िक्स कार्ड और बाहरी पोर्ट्स को विद्युत पथों (Buses) से जोड़ता है। इसके मुख्य आकार ATX (पूर्ण विस्तार), Micro-ATX (संतुलित) और Mini-ITX (कॉम्पैक्ट) हैं। चिपसेट ओवरक्लॉकिंग, USB गति और PCIe लेन वितरण को नियंत्रित करता है।',
        en: 'The motherboard is the primary PCB backbone linking CPU, RAM, storage, GPUs, and external I/O via copper traces and high-speed buses. Standard form factors include ATX (full expansion), Micro-ATX (compact office/mid-tower), and Mini-ITX (small form factor). The chipset determines PCIe lanes, SATA/NVMe ports, USB bandwidth, and tuning capabilities.',
      ),
      keyPoints: [
        BilingualText(hi: 'PCIe x16 स्लॉट: समर्पित ग्राफ़िक्स कार्ड (GPU) हेतु सर्वाधिक बैंडविड्थ।', en: 'PCIe x16 slot: Dedicated high-bandwidth lane interface for discrete GPUs.'),
        BilingualText(hi: 'M.2 स्लॉट: कॉम्पैक्ट NVMe/SATA SSD और Wi-Fi कार्ड लगाने हेतु।', en: 'M.2 slots: Direct-mounted interfaces for fast NVMe SSDs and Wi-Fi modules.'),
        BilingualText(hi: 'VRM (Voltage Regulator Module): 12V पावर को CPU हेतु सटीक ~1.0–1.4V में बदलता है।', en: 'VRMs step down 12V rails into clean, stable ~1.0–1.4V power for the CPU cores.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n3',
      tag: BilingualText(hi: 'प्रोसेसर', en: 'CPU & Sockets'),
      heading: BilingualText(
        hi: '3. CPU आर्किटेक्चर और सॉकेट प्रकार (LGA बनाम PGA)',
        en: '3. CPU Architecture, Cores & Socket Types (LGA vs PGA)',
      ),
      content: BilingualText(
        hi: 'CPU कंप्यूटर का मस्तिष्क है। आधुनिक प्रोसेसर मल्टी-कोर (कई स्वतंत्र प्रोसेसिंग यूनिट) और मल्टी-थ्रेडिंग (SMT/Hyper-Threading) से एक साथ अनेक कार्य करते हैं। सॉकेट के मुख्य दो प्रकार हैं: LGA (Land Grid Array — पिन मदरबोर्ड पर होती हैं, जैसे Intel Core व आधुनिक AMD AM5) और PGA (Pin Grid Array — पिन CPU के नीचे होती हैं, जैसे पुराने AMD AM4)।',
        en: 'The CPU executes system instructions across multiple cores and threads (SMT / Hyper-Threading). Two socket families dominate: LGA (Land Grid Array, pins live inside the motherboard socket — used by modern Intel Core and AMD AM5) and PGA (Pin Grid Array, pins sit underneath the CPU — used by AMD AM4).',
      ),
      keyPoints: [
        BilingualText(hi: 'CPU पर बने सुनहरे त्रिकोण (Pin-1 Triangle) को सॉकेट के त्रिकोण से हमेशा मिलाकर रखें।', en: 'Always align the golden Pin-1 triangle on the CPU with the socket arrow before lowering.'),
        BilingualText(hi: 'ZIF (Zero Insertion Force) सॉकेट में कभी बल न लगाएँ; प्रोसेसर अपने भार से बैठता है।', en: 'Never apply downward force on a ZIF socket; a properly aligned CPU drops in effortlessly.'),
        BilingualText(hi: 'L1/L2/L3 Cache मेमोरी मुख्य RAM की तुलना में कई गुना तेज़ होती है।', en: 'On-die L1/L2/L3 caches dramatically reduce stalls compared to fetching from main RAM.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n4',
      tag: BilingualText(hi: 'मेमोरी', en: 'RAM'),
      heading: BilingualText(
        hi: '4. RAM तकनीक: DDR4 बनाम DDR5 और Dual-Channel',
        en: '4. System Memory: DDR4 vs DDR5 & Dual-Channel Mode',
      ),
      content: BilingualText(
        hi: 'RAM (Random Access Memory) एक अस्थायी (Volatile) कार्य मेमोरी है। DDR4 और DDR5 दोनों के नॉच (कट) अलग स्थान पर होते हैं इसलिए वे एक-दूसरे के स्लॉट में फिट नहीं हो सकते। DDR5 उच्च बैंडविड्थ, बेहतर ऊर्जा दक्षता (1.1V) और ऑन-डाई ECC प्रदान करती है। दो समान RAM स्टिक A2/B2 स्लॉट में लगाने से Dual-Channel बैंडविड्थ लगभग दोगुनी हो जाती है।',
        en: 'RAM (Random Access Memory) is high-speed volatile workspace memory. DDR4 and DDR5 modules have physically offset keying notches so they cannot be accidentally cross-installed. DDR5 delivers higher peak bandwidth, lower operating voltage (1.1V vs 1.2V), and on-die ECC. Populating matching sticks in dual-channel slots (commonly A2 & B2) doubles memory throughput.',
      ),
      keyPoints: [
        BilingualText(hi: 'सामान्य कार्यालय हेतु 8–16GB, ग्राफ़िक डिज़ाइन/वीडियो एडिटिंग हेतु 16–32GB उपयुक्त।', en: '8–16GB suits office productivity; 16–32GB+ suits Photoshop, SQL VMs, and editing workloads.'),
        BilingualText(hi: 'XMP/EXPO प्रोफ़ाइल BIOS में सक्षम करने से RAM अपनी विज्ञापित अधिकतम गति पर चलती है।', en: 'Enabling XMP (Intel) or EXPO (AMD) in BIOS runs RAM at its rated advertised MT/s speed.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n5',
      tag: BilingualText(hi: 'स्टोरेज', en: 'Storage'),
      heading: BilingualText(
        hi: '5. स्टोरेज ड्राइव्स: HDD, SATA SSD और M.2 NVMe SSD',
        en: '5. Storage Technologies: HDD vs SATA SSD vs M.2 NVMe',
      ),
      content: BilingualText(
        hi: 'पारंपरिक HDD चुंबकीय घूमने वाली प्लेटर्स (~100–160 MB/s) का उपयोग करती है जो गिरने पर खराब हो सकती है। SATA SSD फ़्लैश मेमोरी से ~550 MB/s गति देती है। सबसे आधुनिक M.2 NVMe SSD सीधे PCIe लेन से जुड़कर 3,500–7,000+ MB/s गति देती है जिससे Windows कुछ सेकंड में बूट हो जाता है।',
        en: 'Traditional HDDs rely on spinning magnetic platters (~100–160 MB/s) sensitive to physical shock. SATA 2.5-inch SSDs reach ~550 MB/s over the AHCI/SATA III bus. Modern M.2 NVMe SSDs attach straight onto PCIe lanes, hitting 3,500–7,000+ MB/s for near-instant OS boot and heavy project loading.',
      ),
      keyPoints: [
        BilingualText(hi: 'सर्वश्रेष्ठ बजट संयोजन: OS/सॉफ्टवेयर हेतु NVMe SSD + बड़े बैकअप हेतु HDD।', en: 'Smart hybrid setup: NVMe SSD for OS/apps + high-capacity HDD for cold backups.'),
        BilingualText(hi: 'SMART (Self-Monitoring, Analysis, and Reporting Technology) ड्राइव विफलता की पूर्व चेतावनी देती है।', en: 'SMART health telemetry alerts technicians to bad sectors and impending drive failure.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n6',
      tag: BilingualText(hi: 'पावर सप्लाई', en: 'PSU / SMPS'),
      heading: BilingualText(
        hi: '6. SMPS / PSU, वाट क्षमता और 80 PLUS रेटिंग',
        en: '6. Power Supply Unit (SMPS/PSU), Rails & 80 PLUS Efficiency',
      ),
      content: BilingualText(
        hi: 'SMPS (Switched-Mode Power Supply) दीवार से आने वाली उच्च-वोल्टेज AC बिजली (230V) को कंप्यूटर घटकों के लिए सुरक्षित स्थिर DC वोल्टेज (+12V, +5V, +3.3V) में बदलता है। सस्ता बिना ब्रांड वाला PSU पूरे सिस्टम को नुकसान पहुँचा सकता है; हमेशा 80 PLUS (Bronze/Gold) प्रमाणित PSU चुनें और कभी PSU खोलकर मरम्मत न करें (अंदर घातक कैपेसिटर चार्ज रहता है)।',
        en: 'The PSU (SMPS) converts high-voltage AC mains (230V in India) into regulated DC rails (+12V for CPU/GPU motors, +5V and +3.3V for logic/drives). Cheap uncertified units risk voltage ripple and component damage. Always choose 80 PLUS certified PSUs (Bronze/Gold) with headroom, and NEVER open a PSU casing due to lethal internal capacitor voltages.',
      ),
      keyPoints: [
        BilingualText(hi: '24-pin ATX: मुख्य मदरबोर्ड पावर।', en: '24-pin ATX connector: Primary motherboard power feed.'),
        BilingualText(hi: '4+4-pin EPS: CPU के लिए समर्पित 12V पावर।', en: '4+4-pin EPS connector: Dedicated 12V power for CPU VRMs.'),
        BilingualText(hi: '6+2-pin PCIe / 12VHPWR: ग्राफ़िक्स कार्ड हेतु अतिरिक्त पावर।', en: '6+2-pin PCIe / 12VHPWR: Dedicated power delivery for discrete GPUs.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n7',
      tag: BilingualText(hi: 'कूलिंग', en: 'Thermals'),
      heading: BilingualText(
        hi: '7. कूलिंग सिस्टम, एयरफ़्लो और थर्मल पेस्ट',
        en: '7. Cooling, Case Airflow & Thermal Paste Application',
      ),
      content: BilingualText(
        hi: 'अत्यधिक गर्मी (Overheating) से प्रोसेसर अपनी गति स्वतः घटा देता है (Thermal Throttling) या PC अचानक बंद हो जाता है। CPU हीटसिंक और मेटल कैप (IHS) के बीच सूक्ष्म हवा के अंतराल भरने के लिए मटर के दाने (Pea-sized) के बराबर थर्मल पेस्ट लगाया जाता है। कैबिनेट में सकारात्मक एयरफ़्लो (आगे/नीचे से ठंडी हवा अंदर — Intake, पीछे/ऊपर से गर्म हवा बाहर — Exhaust) बनाए रखें।',
        en: 'Excess heat triggers Thermal Throttling (sharp performance drops) or emergency thermal shutdowns. A pea-sized dot of thermal paste fills microscopic air gaps between the CPU heatspreader (IHS) and cooler baseplate so heat conducts efficiently. Maintain balanced directional airflow: cool Intake at front/bottom and warm Exhaust at rear/top.',
      ),
      keyPoints: [
        BilingualText(hi: 'कूलर की तांबे की बेस प्लेट से पारदर्शी प्लास्टिक सुरक्षा स्टिकर हटाना कभी न भूलें!', en: 'Never forget to peel the clear plastic protective film off a brand-new cooler baseplate!'),
        BilingualText(hi: 'अधिक थर्मल पेस्ट लगाने से हीट ट्रांसफ़र बेहतर होने की बजाय खराब हो सकता है।', en: 'Too little paste traps air; excessive paste spills over sockets without improving cooling.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n8',
      tag: BilingualText(hi: 'फ़र्मवेयर', en: 'BIOS / UEFI'),
      heading: BilingualText(
        hi: '8. BIOS बनाम UEFI, CMOS बैटरी और Secure Boot',
        en: '8. BIOS vs UEFI, CMOS Battery & Secure Boot',
      ),
      content: BilingualText(
        hi: 'मदरबोर्ड चिप पर सहेजा गया पहला प्रोग्राम फ़र्मवेयर कहलाता है। पुराना Legacy BIOS 16-bit, कीबोर्ड-आधारित था और MBR डिस्क (अधिकतम 2TB) तक सीमित था। आधुनिक UEFI माउस सपोर्ट, ग्राफ़िकल इंटरफ़ेस, 2TB+ GPT ड्राइव सपोर्ट, तेज़ बूट और Secure Boot सुरक्षा देता है। BIOS/UEFI की तारीख-समय व सेटिंग्स CR2032 कॉइन बैटरी से सुरक्षित रहती हैं।',
        en: 'Firmware initializes hardware immediately after power-on. Legacy BIOS ran in 16-bit text mode and was limited to MBR partitions (max 2TB). Modern UEFI supports graphical mouse-driven menus, GPT partitions exceeding 2TB, faster boot sequences, and Secure Boot signature checks against rootkits. A CR2032 CMOS coin battery preserves clock and settings when AC power is unplugged.',
      ),
      keyPoints: [
        BilingualText(hi: 'CMOS बैटरी कमजोर होने पर तारीख/समय रीसेट हो जाता है और "CMOS Checksum Error" दिखता है।', en: 'A dying CR2032 battery resets system clock and triggers CMOS checksum/date errors on boot.'),
        BilingualText(hi: 'BIOS/UEFI में प्रवेश कुंजियाँ सामान्यतः Del, F2, F10 या Esc होती हैं।', en: 'Common UEFI/BIOS entry keys are Del, F2, F10, or Esc depending on vendor.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n9',
      tag: BilingualText(hi: 'बूट परीक्षण', en: 'POST'),
      heading: BilingualText(
        hi: '9. बूटिंग क्रम और POST (Power-On Self-Test)',
        en: '9. Boot Sequence & POST Diagnostics',
      ),
      content: BilingualText(
        hi: 'पावर बटन दबाते ही CPU सबसे पहले POST (Power-On Self-Test) चलाकर जाँचता है कि RAM, GPU, कीबोर्ड और स्टोरेज ठीक जुड़े हैं या नहीं। सब सही होने पर एक छोटा बीप (या शांत बूट) सुनाई देता है। यदि कोई दोष हो तो मदरबोर्ड Beep Codes या Debug LED (CPU/DRAM/VGA/BOOT) से ठीक दोषपूर्ण हिस्सा बता देता है।',
        en: 'Immediately after powering on, firmware executes POST (Power-On Self-Test) to validate CPU, RAM, GPU, and boot controllers. A single short beep (or green LED) signals healthy boot handoff to the OS bootloader. Failures trigger audible Beep Codes or onboard EZ Debug LEDs labeled CPU, DRAM, VGA, and BOOT.',
      ),
      keyPoints: [
        BilingualText(hi: 'लगातार बार-बार बीप या DRAM LED जलना सामान्यतः ढीली या खराब RAM दर्शाता है।', en: 'Continuous/repeating beeps or a lit DRAM LED usually pinpoint unseated or faulty RAM.'),
        BilingualText(hi: 'VGA LED या डिस्प्ले न आना ग्राफ़िक्स कार्ड/केबल या गलत डिस्प्ले पोर्ट से जुड़ा होता है।', en: 'A lit VGA LED flags GPU seating, PCIe power, or display cable connection issues.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n10',
      tag: BilingualText(hi: 'PC असेंबली', en: 'Build Guide'),
      heading: BilingualText(
        hi: '10. स्टेप-बाई-स्टेप डेस्कटॉप PC असेंबली प्रक्रिया',
        en: '10. Step-by-Step Desktop PC Assembly Workflow',
      ),
      content: BilingualText(
        hi: 'एक साफ PC बिल्ड में धैर्य और सही क्रम सबसे ज़रूरी है। मदरबोर्ड को कैबिनेट के अंदर डालने से पहले उसके ऊपर CPU, RAM, M.2 SSD और CPU कूलर (यदि बड़ा न हो) लगा लेना आसान और सुरक्षित होता है। हमेशा मदरबोर्ड के डिब्बे (एंटी-स्टैटिक कार्डबोर्ड) के ऊपर रखकर काम करें — एंटी-स्टैटिक बैग के बाहर नहीं!',
        en: 'Clean PC assembly follows a deliberate sequence to minimize hand strain and protect components. Always install CPU, RAM, and M.2 SSD onto the motherboard outside the case first using the plain cardboard box top as a safe insulating bench (never set a powered board on the conductive outside of an anti-static bag).',
      ),
      steps: [
        BilingualText(hi: 'मदरबोर्ड पर CPU (त्रिकोण मिलाकर), RAM (क्लिक की आवाज़ आने तक) और M.2 SSD स्थापित करें।', en: 'Install CPU (align Pin-1 triangle), RAM (A2/B2 until latches click), and M.2 SSD.'),
        BilingualText(hi: 'मटर बराबर थर्मल पेस्ट लगाकर CPU कूलर कसें और CPU_FAN हेडर जोड़ें।', en: 'Apply pea-sized thermal paste, mount cooler (plastic removed!), and plug into CPU_FAN.'),
        BilingualText(hi: 'कैबिनेट में Standoffs सही स्थान पर जाँचें, I/O शील्ड लगाएँ और मदरबोर्ड स्क्रू से कसें।', en: 'Verify brass standoffs match board holes, snap in I/O shield, and screw motherboard in place.'),
        BilingualText(hi: 'PSU माउंट करें और 24-pin ATX, 4+4-pin EPS तथा SATA/GPU पावर केबल जोड़ें।', en: 'Mount PSU and route 24-pin ATX, 4+4-pin CPU, SATA, and GPU PCIe cables cleanly.'),
        BilingualText(hi: 'Front Panel हेडर (PWR_SW, RESET, HDD_LED, USB3, HD_AUDIO) मैनुअल देखकर लगाएँ।', en: 'Connect Front Panel headers (PWR_SW, HDD_LED, USB 3.0, HD Audio) per board manual.'),
        BilingualText(hi: 'केबल टाई से साफ़ केबल मैनेजमेंट करें, मॉनिटर जोड़ें और पहले POST का परीक्षण करें।', en: 'Tidy airflow paths with zip ties, connect display to the GPU port, and test first POST.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n11',
      tag: BilingualText(hi: 'निदान विधि', en: 'Methodology'),
      heading: BilingualText(
        hi: '11. व्यवस्थित हार्डवेयर ट्रबलशूटिंग (Divide & Conquer)',
        en: '11. Methodical Hardware Troubleshooting & Diagnostics',
      ),
      content: BilingualText(
        hi: 'अंदाज़े से पुर्जे बदलने की बजाय वैज्ञानिक विधि अपनाएँ: समस्या पहचानें, संभावित कारणों की सूची बनाएँ, सबसे सरल व सुरक्षित जाँच (केबल, पावर स्विच) पहले करें, और एक समय में केवल एक ही बदलाव करें। "No Display" जैसी समस्या में मॉनिटर केबल को मदरबोर्ड की बजाय GPU पोर्ट में लगी होने की जाँच पहली कड़ी है।',
        en: 'Effective technicians follow a disciplined troubleshooting loop instead of guessing: identify symptoms, list probable causes, check the simplest external items first (wall outlet, PSU I/O switch, cable), and test one change at a time. Document findings cleanly so recurring faults can be prevented.',
      ),
      keyPoints: [
        BilingualText(hi: 'No Power: वॉल सॉकेट → PSU स्विच (I/O) → 24-pin केबल → PWR_SW पिन जाँचें।', en: 'No Power: Check wall socket -> PSU rear switch (I) -> 24-pin cable -> PWR_SW header.'),
        BilingualText(hi: 'No Display (पंखें घूम रहे हैं): RAM निकालकर इरेज़र/साफ कपड़े से पोंछकर पुनः लगाएँ, GPU केबल जाँचें।', en: 'No Display (fans spin): Reseat RAM one stick at a time, confirm monitor plugs into GPU.'),
        BilingualText(hi: 'अचानक शटडाउन: CPU तापमान (HWMonitor) जाँचें — सूखा थर्मल पेस्ट या धूल भरा पंखा।', en: 'Sudden shutdowns: Monitor CPU/GPU temps — look for dust-clogged fans or dry paste.'),
      ],
    ),
    NoteSection(
      id: 'adca_9_n12',
      tag: BilingualText(hi: 'रखरखाव', en: 'Maintenance'),
      heading: BilingualText(
        hi: '12. निवारक रखरखाव (Preventive Maintenance) और टूल्स',
        en: '12. Preventive Maintenance, Cleaning & Diagnostic Tools',
      ),
      content: BilingualText(
        hi: 'धूल गर्मी की सबसे बड़ी दुश्मन है। हर 6 महीने में कैबिनेट के फ़िल्टर व पंखे कंप्रेस्ड एयर से साफ़ करने चाहिए (सफाई के दौरान पंखों को उंगली से रोकें ताकि वे उल्टा घूमकर बियरिंग/बोर्ड खराब न करें)। RAM की खराबी हेतु Windows Memory Diagnostic/MemTest86 और ड्राइव स्वास्थ्य हेतु CrystalDiskInfo जैसे टूल्स का प्रयोग करें।',
        en: 'Dust acts as an insulating blanket that accelerates fan wear and overheating. Blow out dust filters and heatsinks every 6 months using compressed air while holding fan blades still to avoid back-voltage or bearing stress. Pair physical cleaning with software checks like MemTest86 (RAM), CrystalDiskInfo (SMART), and HWInfo (temps/voltages).',
      ),
      keyPoints: [
        BilingualText(hi: 'वैक्यूम क्लीनर से बचें क्योंकि वह अत्यधिक स्थैतिक आवेश (ESD) उत्पन्न करता है।', en: 'Avoid household vacuum nozzles inside PC cases — they generate severe ESD charges.'),
        BilingualText(hi: 'वोल्टेज उतार-चढ़ाव व अचानक बिजली कट से बचने हेतु लाइन-इंटरैक्टिव UPS उपयोग करें।', en: 'Protect workstations against brownouts and unclean shutdowns with a quality UPS.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'POST (Power-On Self-Test)', en: 'POST'),
      definition: BilingualText(hi: 'कंप्यूटर चालू होते ही CPU, RAM, GPU आदि की स्वास्थ्य जाँच करने वाला फ़र्मवेयर स्व-परीक्षण।', en: 'Initial firmware diagnostic sequence verifying essential hardware components right after power-on.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ESD (स्थिर विद्युत निर्वहन)', en: 'ESD (Electrostatic Discharge)'),
      definition: BilingualText(hi: 'दो असमान आवेशित सतहों (जैसे हाथ और RAM चिप) के बीच अचानक विद्युत प्रवाह जो चिप नष्ट कर सकता है।', en: 'Sudden transfer of static electricity between charged objects capable of silently destroying sensitive ICs.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'थर्मल थ्रॉटलिंग', en: 'Thermal Throttling'),
      definition: BilingualText(hi: 'अत्यधिक तापमान से बचाव हेतु CPU/GPU द्वारा स्वतः अपनी क्लॉक स्पीड घटाने की प्रक्रिया।', en: 'Self-protective slowdown where a CPU/GPU lowers clock speeds to prevent overheating damage.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'CMOS बैटरी', en: 'CMOS Battery (CR2032)'),
      definition: BilingualText(hi: 'मदरबोर्ड पर लगी छोटी लिथियम कॉइन बैटरी जो बिजली बंद होने पर भी तारीख, समय और BIOS सेटिंग्स सहेजती है।', en: 'Small CR2032 lithium coin cell keeping real-time clock and BIOS/UEFI settings alive while powered off.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'स्टैंडऑफ़ (Standoffs)', en: 'Motherboard Standoffs'),
      definition: BilingualText(hi: 'पीतल के स्पेसर जो मदरबोर्ड को मेटल कैबिनेट से थोड़ा ऊपर उठाते हैं ताकि शॉर्ट-सर्किट न हो।', en: 'Threaded brass spacers elevating the motherboard away from the metal chassis to prevent short circuits.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'NVMe (Non-Volatile Memory Express)', en: 'NVMe'),
      definition: BilingualText(hi: 'PCIe बस पर सीधे कार्य करने वाला अत्यंत तीव्र SSD स्टोरेज प्रोटोकॉल।', en: 'Ultra-fast storage protocol communicating directly over PCIe lanes with low latency.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'XMP / EXPO', en: 'XMP / EXPO'),
      definition: BilingualText(hi: 'BIOS/UEFI में RAM को उसकी उच्च विज्ञापित गति पर चलाने वाली पूर्व-परीक्षित ओवरक्लॉक प्रोफ़ाइल।', en: 'Pre-tuned UEFI memory profiles allowing DDR4/DDR5 RAM to run at advertised rated speeds.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'VRM (वोल्टेज रेगुलेटर मॉड्यूल)', en: 'VRM'),
      definition: BilingualText(hi: 'मदरबोर्ड सर्किट जो 12V पावर को CPU कोर हेतु सटीक निम्न वोल्टेज में परिवर्तित करता है।', en: 'Motherboard power stage regulating 12V rails into clean low-voltage current for CPU cores.'),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'HDD बनाम SATA SSD बनाम M.2 NVMe SSD', en: 'HDD vs SATA SSD vs M.2 NVMe SSD'),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'HDD', en: 'HDD'),
        BilingualText(hi: 'SATA SSD', en: 'SATA SSD'),
        BilingualText(hi: 'M.2 NVMe SSD', en: 'M.2 NVMe SSD'),
      ],
      rows: [
        [
          BilingualText(hi: 'अनुमानित गति', en: 'Typical Speed'),
          BilingualText(hi: '100–160 MB/s', en: '100–160 MB/s'),
          BilingualText(hi: '500–550 MB/s', en: '500–550 MB/s'),
          BilingualText(hi: '3,500–7,000+ MB/s', en: '3,500–7,000+ MB/s'),
        ],
        [
          BilingualText(hi: 'यांत्रिक हिस्से', en: 'Moving Parts'),
          BilingualText(hi: 'हाँ (घूमती डिस्क)', en: 'Yes (platters)'),
          BilingualText(hi: 'नहीं (फ़्लैश)', en: 'No (solid-state)'),
          BilingualText(hi: 'नहीं (फ़्लैश)', en: 'No (solid-state)'),
        ],
        [
          BilingualText(hi: 'इंटरफ़ेस', en: 'Interface Bus'),
          BilingualText(hi: 'SATA III', en: 'SATA III'),
          BilingualText(hi: 'SATA III', en: 'SATA III'),
          BilingualText(hi: 'PCIe (x4 Lanes)', en: 'PCIe (x4 Lanes)'),
        ],
        [
          BilingualText(hi: 'श्रेष्ठ उपयोग', en: 'Best Use'),
          BilingualText(hi: 'बड़ा सस्ता बैकअप', en: 'Bulk archive storage'),
          BilingualText(hi: 'पुराने PC अपग्रेड', en: 'Budget upgrades'),
          BilingualText(hi: 'OS व भारी प्रोजेक्ट', en: 'OS, apps, heavy editing'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'Legacy BIOS बनाम आधुनिक UEFI', en: 'Legacy BIOS vs Modern UEFI'),
      headers: [
        BilingualText(hi: 'मापदंड', en: 'Criteria'),
        BilingualText(hi: 'Legacy BIOS', en: 'Legacy BIOS'),
        BilingualText(hi: 'UEFI', en: 'UEFI'),
      ],
      rows: [
        [
          BilingualText(hi: 'पार्टीशन व डिस्क सीमा', en: 'Drive Support'),
          BilingualText(hi: 'MBR (अधिकतम 2TB)', en: 'MBR (max ~2TB)'),
          BilingualText(hi: 'GPT (9.4 ZB तक)', en: 'GPT (>2TB easily)'),
        ],
        [
          BilingualText(hi: 'इंटरफ़ेस', en: 'Interface'),
          BilingualText(hi: 'केवल कीबोर्ड टेक्स्ट', en: 'Text-only keyboard'),
          BilingualText(hi: 'ग्राफ़िकल + माउस', en: 'Graphical + mouse'),
        ],
        [
          BilingualText(hi: 'सुरक्षा', en: 'Security'),
          BilingualText(hi: 'सीमित पासवर्ड', en: 'Basic passwords'),
          BilingualText(hi: 'Secure Boot समर्थन', en: 'Secure Boot anti-rootkit'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'डेस्कटॉप कैबिनेट एयरफ़्लो दिशा (Positive Pressure)', en: 'Optimal PC Case Airflow Diagram'),
      ascii: '''         ^  ^   (Top Exhaust - Warm Air Out)
      +-----------------------------------+
      |  [Fan]  [  CPU Cooler ]  [Fan]--> | (Rear Exhaust)
  --> |  Cool   +-------------+           |
  --> |  Air    |  Graphics   |           |
  --> |  In     +-------------+           |
(Front|  Intake    [PSU Bottom Intake]    |
      +-----------------------------------+''',
      caption: BilingualText(
        hi: 'आगे से ठंडी हवा अंदर (Intake) खींचें और पीछे व ऊपर से गर्म हवा बाहर (Exhaust) निकालें।',
        en: 'Draw cool ambient air from front/bottom intakes and expel heated air upward and out the rear exhaust.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(hi: '"No Display" दोष निदान फ़्लोचार्ट', en: 'No Display Troubleshooting Flowchart'),
      ascii: '''[Power On] -> Fans Spin? --NO--> Check AC Outlet / PSU Switch / 24-pin ATX
                 |
                YES
                 v
       Check Debug LED / Beeps
      /      |       |       \\
   [CPU]  [DRAM]   [VGA]    [BOOT]
     |       |       |        |
  Check   Reseat  Monitor   Check
  4+4-pin  RAM    in GPU    SSD/OS
  & cooler A2/B2  port?     order''',
      caption: BilingualText(
        hi: 'मदरबोर्ड Debug LED देखकर सीधे खराब उप-प्रणाली (CPU/DRAM/VGA/BOOT) तक पहुँचें।',
        en: 'Read onboard EZ Debug LEDs to jump directly to the failing hardware subsystem without blind guesswork.',
      ),
    ),
  ],
  summaryPoints: [
    BilingualText(hi: 'असेंबली से पहले हमेशा बिजली काटें और ESD सुरक्षा (Wrist Strap / Grounding) अपनाएँ।', en: 'Always unplug AC mains and follow ESD grounding precautions before touching internal components.'),
    BilingualText(hi: 'LGA में पिन मदरबोर्ड पर और PGA में पिन CPU के नीचे होती हैं; Pin-1 त्रिकोण अवश्य मिलाएँ।', en: 'LGA puts pins on the motherboard socket; PGA puts pins on the CPU — always match the Pin-1 triangle.'),
    BilingualText(hi: 'DDR4 और DDR5 आपस में बदल नहीं सकते; Dual-Channel हेतु समान स्टिक A2/B2 में लगाएँ।', en: 'DDR4 and DDR5 are physically incompatible; install matched sticks in A2/B2 for dual-channel speed.'),
    BilingualText(hi: 'NVMe SSD PCIe लेन पर काम करके SATA SSD और HDD से कई गुना तेज़ प्रदर्शन देती है।', en: 'M.2 NVMe SSDs leverage direct PCIe lanes to dramatically outperform SATA SSDs and mechanical HDDs.'),
    BilingualText(hi: 'सुरक्षा के लिए PSU केस कभी न खोलें; हमेशा 80 PLUS प्रमाणित पावर सप्लाई चुनें।', en: 'Never open a PSU casing due to lethal capacitors; select reputable 80 PLUS certified units.'),
    BilingualText(hi: 'UEFI GPT ड्राइव (2TB+) और Secure Boot समर्थन देता है; CR2032 बैटरी सेटिंग्स सहेजती है।', en: 'UEFI supports GPT drives above 2TB and Secure Boot, backed by a CR2032 CMOS coin battery.'),
    BilingualText(hi: 'POST के Beep Codes और Debug LEDs (CPU/DRAM/VGA/BOOT) दोष की सटीक पहचान करते हैं।', en: 'POST beep codes and EZ Debug LEDs pinpoint failing hardware subsystems rapidly.'),
  ],
  shortcuts: [
    'BIOS/UEFI Entry Keys: Del, F2, F10, or Esc (vendor dependent)',
    'One-Time Boot Menu Keys: F8, F11, or F12',
    'Windows Disk Health Tool: wmic diskdrive get status / CrystalDiskInfo',
    'Windows Memory Diagnostic: mdsched.exe (Win + R)',
    'Windows System Info & Board Model: msinfo32 (Win + R)',
    'DirectX & GPU Info: dxdiag (Win + R)',
    'Device Manager (Drivers Check): devmgmt.msc (Win + R)',
    'Standard RAM Dual-Channel Slots: A2 and B2 (check board silk-screen)',
  ],
  practicals: [
    PracticalTask(
      id: 'adca_9_p1',
      title: BilingualText(hi: 'PC घटक निरीक्षण और हार्डवेयर इन्वेंटरी ऑडिट', en: 'Complete Workstation Hardware Audit & Thermal Check'),
      objective: BilingualText(hi: 'Windows डायग्नोस्टिक टूल्स और भौतिक निरीक्षण से PC की पूरी कॉन्फ़िगरेशन व स्वास्थ्य रिपोर्ट तैयार करना।', en: 'Document exact CPU, RAM speed/channels, NVMe/SATA health, BIOS version, and idle/load temperatures.'),
      toolName: 'msinfo32 / CrystalDiskInfo / HWInfo / Physical Lab PC',
      duration: '35 min',
      steps: [
        BilingualText(hi: 'msinfo32 से मदरबोर्ड मॉडल, BIOS/UEFI मोड और कुल RAM दर्ज करें।', en: 'Capture motherboard model, UEFI vs Legacy mode, and installed RAM from msinfo32.'),
        BilingualText(hi: 'Task Manager → Performance → Memory में सक्रिय गति (MT/s) व प्रयुक्त स्लॉट जाँचें।', en: 'Check RAM speed (MT/s) and populated slot count under Task Manager > Performance > Memory.'),
        BilingualText(hi: 'SMART टूल से ड्राइव तापमान व Health % रिकॉर्ड करें।', en: 'Record drive health status, power-on hours, and temperature via SMART telemetry.'),
      ],
      expectedOutput: BilingualText(
        hi: 'हस्ताक्षरित PC हार्डवेयर ऑडिट शीट जिसमें अपग्रेड सुझाव (जैसे RAM/SSD) भी शामिल हों।',
        en: 'Structured hardware audit report noting verified specs, thermal status, and practical upgrade advice.',
      ),
    ),
    PracticalTask(
      id: 'adca_9_p2',
      title: BilingualText(hi: 'RAM, SSD और PSU केबल री-सीटिंग अभ्यास (लैब)', en: 'Safe ESD Tear-Down & Re-Seating Lab'),
      objective: BilingualText(hi: 'डमी/लैब डेस्कटॉप में सुरक्षित तरीके से RAM, GPU और SATA केबल निकालकर वापस लगाना।', en: 'Practice ESD-safe unplugging, capacitor drain, RAM reseating, and POST verification.'),
      toolName: 'Desktop Lab Kit + ESD Strap',
      duration: '40 min',
      steps: [
        BilingualText(hi: 'AC केबल हटाकर 10 सेकंड पावर बटन दबाएँ और ESD स्ट्रैप जोड़ें।', en: 'Unplug mains, hold power button 10s to drain capacitors, and wear an ESD wrist strap.'),
        BilingualText(hi: 'RAM क्लिप खोलकर स्टिक बाहर निकालें, सुनहरे किनारों को छूने से बचें और वापस क्लिक आने तक बैठाएँ।', en: 'Unlatch RAM gently, inspect gold contacts without touching, and reseat until side latches click.'),
        BilingualText(hi: 'सभी पावर कनेक्टर्स की मजबूती जाँचकर सिस्टम बूट करें और BIOS में सभी घटक सत्यापित करें।', en: 'Verify 24-pin, 8-pin CPU, and storage cables, then boot to confirm healthy POST detection.'),
      ],
      expectedOutput: BilingualText(
        hi: 'एकल बीप/सफल POST बूट और BIOS स्क्रीन पर सही RAM व ड्राइव पहचान।',
        en: 'Successful POST boot displaying full RAM capacity and attached drives inside UEFI.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr9',
      title: BilingualText(hi: '₹50,000 ऑफिस + डिज़ाइन वर्कस्टेशन PC बिल्ड प्रपोज़ल', en: 'Budget Workstation PC Build Specification & Compatibility Plan'),
      summary: BilingualText(
        hi: 'ग्राफ़िक डिज़ाइन और SQL/ऑफिस कार्यों हेतु पूर्णतः अनुकूल (compatible) पुर्जों की सूची, PSU गणना और अपग्रेड रोडमैप तैयार करें।',
        en: 'Draft a fully compatible workstation parts list (CPU socket, DDR4/5, NVMe, PSU wattage, airflow chassis) with pricing and justification.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '4 Hours',
      technologies: ['Hardware Compatibility', 'PSU Sizing', 'Airflow Design', 'Excel BOM'],
      deliverables: [
        BilingualText(hi: 'Excel में Bill of Materials (BOM) शीट (CPU, Board, RAM, NVMe, PSU, Case, UPS)।', en: 'Excel Bill of Materials verifying socket, RAM type, form factor, and total estimated wattage.'),
        BilingualText(hi: 'भविष्य में 3-वर्षीय अपग्रेड योजना और थर्मल/बैकअप रणनीति नोट।', en: 'Brief technical report justifying PSU headroom, dual-channel RAM, and 3-year upgrade path.'),
      ],
      steps: [
        BilingualText(hi: 'कार्यभार (Photoshop + Excel + DBMS) के आधार पर न्यूनतम CPU कोर, RAM व स्टोरेज तय करें।', en: 'Define workload targets (Photoshop + Excel + SQL) for core count, RAM, and NVMe space.'),
        BilingualText(hi: 'CPU सॉकेट, चिपसेट, RAM जनरेशन और ATX/mATX कैबिनेट आकार की शत-प्रतिशत अनुकूलता जाँचें।', en: 'Cross-check CPU socket, motherboard form factor, RAM notch generation, and cooler clearance.'),
        BilingualText(hi: 'कुल अनुमानित वाट क्षमता में कम से कम 25–30% सुरक्षित हेडरूम जोड़कर 80 PLUS PSU चुनें।', en: 'Select an 80 PLUS Bronze/Gold PSU offering 25–30% headroom above peak system draw.'),
      ],
    ),
    ProjectTask(
      id: 'adca_pr9_2',
      title: BilingualText(hi: 'IT लैब ट्रबलशूटिंग प्लेबुक (SOP हैंडबुक)', en: 'Hardware Support Troubleshooting SOP Playbook'),
      summary: BilingualText(
        hi: 'कॉलेज/ऑफिस लैब की 10 सामान्य हार्डवेयर समस्याओं के लिए चरण-दर-चरण निदान गाइड तैयार करें।',
        en: 'Author a crisp 10-scenario SOP handbook covering no power, no display, BSOD, overheating, and SMART failures.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '3 Hours',
      technologies: ['Diagnostics', 'POST Codes', 'Preventive Maintenance'],
      deliverables: [
        BilingualText(hi: '10 समस्याओं हेतु चेकलिस्ट तालिका (लक्षण, जाँच क्रम, समाधान, एस्केलेशन नियम)।', en: 'Structured 10-fault matrix detailing symptoms, ordered checks, fixes, and escalation criteria.'),
      ],
      steps: [
        BilingualText(hi: 'लक्षणों को पावर, डिस्प्ले, मेमोरी, स्टोरेज और थर्मल श्रेणियों में बाँटें।', en: 'Group faults into Power, Display, Memory, Storage, and Thermal categories.'),
        BilingualText(hi: 'हर श्रेणी के लिए सरल से जटिल क्रम में कम से कम 4 जाँच चरण लिखें।', en: 'Order checks from zero-cost external steps to component isolation testing.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'नया डेस्कटॉप PC चालू करने पर पंखे घूमते हैं लेकिन मॉनिटर पर "No Signal" आता है — आप कौन-से 4 जाँच चरण करेंगे?', en: 'A freshly built PC spins all fans, yet the monitor reads "No Signal". List your first 4 diagnostic checks.'),
      answer: BilingualText(hi: '1. पुष्टि करें कि HDMI/DP केबल मदरबोर्ड की बजाय डेडिकेटेड GPU पोर्ट में लगी है। 2. मदरबोर्ड की Debug LED (CPU/DRAM/VGA) देखें। 3. RAM स्टिक्स निकालकर एक-एक स्टिक A2 स्लॉट में पुनः ठीक क्लिक होने तक लगाएँ। 4. 4+4-pin CPU और PCIe GPU पावर केबल पूरी तरह लगी होने की जाँच करें।', en: '1. Confirm HDMI/DisplayPort plugs into the GPU rather than motherboard video out. 2. Check EZ Debug LEDs (CPU/DRAM/VGA). 3. Reseat RAM firmly, testing one stick at a time in slot A2. 4. Verify 4+4-pin EPS CPU and GPU PCIe power cables are fully latched.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'आप कैसे पहचानेंगे कि किसी PC की CMOS बैटरी खत्म हो गई है?', en: 'How do you identify a failing CR2032 CMOS battery on a motherboard?'),
      answer: BilingualText(hi: 'बिजली बंद करके पुनः चालू करने पर हर बार सिस्टम की तारीख व समय रीसेट हो जाना, कस्टम BIOS सेटिंग्स (जैसे बूट क्रम या XMP) खो जाना और स्क्रीन पर "CMOS Checksum Error" या "Press F1 to continue" दिखाई देना इसके मुख्य संकेत हैं।', en: 'Symptoms include system date/time resetting after power loss, custom UEFI boot order or XMP settings reverting to defaults, and startup warnings like "CMOS Checksum Error" or "Date/Time Not Set".'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'पावर सप्लाई (SMPS/PSU) का मेटल कवर खोलकर उसकी मरम्मत करना खतरनाक क्यों है?', en: 'Why must technicians never open a PSU/SMPS casing for internal repair?'),
      answer: BilingualText(hi: 'PSU के भीतर बड़े हाई-वोल्टेज फिल्टर कैपेसिटर लगे होते हैं जो प्लग निकालने के कई दिनों बाद भी घातक विद्युत आवेश (300V+) बनाए रख सकते हैं, जिससे गंभीर विद्युत झटका लग सकता है।', en: 'Internal high-voltage filter capacitors inside an SMPS can retain lethal stored electrical charges long after AC mains are unplugged. Faulty PSUs must be replaced, never opened.'),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'adca_9_q1',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'संवेदनशील कंप्यूटर चिप्स को स्थिर विद्युत (Static Electricity) से बचाने हेतु कौन-सा उपकरण उपयोग होता है?', en: 'Which safety accessory protects internal PC chips from Electrostatic Discharge (ESD)?'),
      options: [
        BilingualText(hi: 'वैक्यूम क्लीनर', en: 'Vacuum cleaner'),
        BilingualText(hi: 'एंटी-स्टैटिक कलाई बैंड (ESD Wrist Strap)', en: 'ESD wrist strap'),
        BilingualText(hi: 'चुंबकीय स्क्रूड्राइवर मात्र', en: 'Ordinary wool glove'),
        BilingualText(hi: 'गीला कपड़ा', en: 'Damp cloth'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'ESD Wrist Strap शरीर के स्थिर आवेश को सुरक्षित रूप से ग्राउंड करता है।', en: 'An ESD wrist strap continuously drains static buildup safely to ground.'),
    ),
    ExamQuestion(
      id: 'adca_9_q2',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किस CPU सॉकेट प्रकार में नाज़ुक पिन मदरबोर्ड पर स्थित होती हैं?', en: 'Which CPU socket type places the contact pins on the motherboard rather than the CPU?'),
      options: [
        BilingualText(hi: 'PGA', en: 'PGA'),
        BilingualText(hi: 'LGA', en: 'LGA'),
        BilingualText(hi: 'DIP', en: 'DIP'),
        BilingualText(hi: 'SATA', en: 'SATA'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'LGA (Land Grid Array) में पिन सॉकेट में और समतल पैड प्रोसेसर पर होते हैं।', en: 'LGA puts spring pins inside the motherboard socket and flat gold pads on the CPU.'),
    ),
    ExamQuestion(
      id: 'adca_9_q3',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा स्टोरेज ड्राइव सामान्यतः सबसे तेज़ Read/Write गति देता है?', en: 'Which storage drive type delivers the highest sequential read/write speeds?'),
      options: [
        BilingualText(hi: '7200 RPM HDD', en: '7200 RPM HDD'),
        BilingualText(hi: 'SATA 2.5-inch SSD', en: 'SATA 2.5-inch SSD'),
        BilingualText(hi: 'M.2 NVMe PCIe SSD', en: 'M.2 NVMe PCIe SSD'),
        BilingualText(hi: 'DVD-RW', en: 'DVD-RW'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'NVMe SSD सीधे PCIe लेन से जुड़कर 3,500–7,000+ MB/s तक गति प्राप्त करती है।', en: 'M.2 NVMe SSDs connect directly to PCIe lanes, far outperforming SATA and HDDs.'),
    ),
    ExamQuestion(
      id: 'adca_9_q4',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कंप्यूटर ऑन करते ही हार्डवेयर की प्रारंभिक जाँच करने वाली प्रक्रिया क्या कहलाती है?', en: 'What is the firmware hardware self-check run immediately upon turning on a PC?'),
      options: [
        BilingualText(hi: 'DMA', en: 'DMA'),
        BilingualText(hi: 'POST (Power-On Self-Test)', en: 'POST (Power-On Self-Test)'),
        BilingualText(hi: 'IRQ', en: 'IRQ'),
        BilingualText(hi: 'SMTP', en: 'SMTP'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'POST सुनिश्चित करता है कि बूटलोडर से पहले CPU, RAM और GPU कार्यशील हैं।', en: 'POST verifies critical hardware components before launching the OS bootloader.'),
    ),
    ExamQuestion(
      id: 'adca_9_q5',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मदरबोर्ड में मुख्य बिजली आपूर्ति देने वाला सबसे चौड़ा पावर कनेक्टर कौन-सा है?', en: 'Which is the primary wide power connector supplying the motherboard from the PSU?'),
      options: [
        BilingualText(hi: '4-pin Molex', en: '4-pin Molex'),
        BilingualText(hi: '24-pin ATX', en: '24-pin ATX'),
        BilingualText(hi: 'SATA Data', en: 'SATA Data'),
        BilingualText(hi: 'USB 2.0 Header', en: 'USB 2.0 Header'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '24-pin ATX कनेक्टर मदरबोर्ड को +12V, +5V और +3.3V पावर प्रदान करता है।', en: 'The 24-pin ATX harness feeds primary regulated DC rails to the motherboard.'),
    ),
    ExamQuestion(
      id: 'adca_9_q6',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: '2TB से बड़ी बूट ड्राइव और Secure Boot का समर्थन कौन-सा फ़र्मवेयर मानक देता है?', en: 'Which firmware standard supports boot drives larger than 2TB (GPT) and Secure Boot?'),
      options: [
        BilingualText(hi: '16-bit Legacy BIOS', en: '16-bit Legacy BIOS'),
        BilingualText(hi: 'UEFI', en: 'UEFI'),
        BilingualText(hi: 'FAT16', en: 'FAT16'),
        BilingualText(hi: 'PS/2', en: 'PS/2'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'आधुनिक UEFI GPT पार्टीशनिंग व क्रिप्टोग्राफ़िक Secure Boot का समर्थन करता है।', en: 'UEFI natively boots GPT volumes above 2TB and enforces Secure Boot verification.'),
    ),
    ExamQuestion(
      id: 'adca_9_q7',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'CPU और हीटसिंक के बीच थर्मल पेस्ट लगाने का मुख्य उद्देश्य क्या है?', en: 'What is the main purpose of applying thermal paste between a CPU and its cooler?'),
      options: [
        BilingualText(hi: 'CPU को गोंद की तरह चिपकाना', en: 'Glue the CPU permanently'),
        BilingualText(hi: 'सूक्ष्म हवा अंतराल भरकर ऊष्मा का संचरण सुधारना', en: 'Fill microscopic air gaps to improve heat transfer'),
        BilingualText(hi: 'बिजली का प्रवाह बढ़ाना', en: 'Increase electrical conductivity across pins'),
        BilingualText(hi: 'पंखे की गति घटाना', en: 'Stop cooling fans from spinning'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'हवा ऊष्मा की खराब चालक है; थर्मल पेस्ट सूक्ष्म दरारें भरकर हीटसिंक तक गर्मी पहुँचाता है।', en: 'Air insulates poorly; thermal compound bridges microscopic metal imperfections.'),
    ),
    ExamQuestion(
      id: 'adca_9_q8',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मदरबोर्ड में सामान्यतः उपयोग होने वाली CMOS बैटरी का मानक मॉडल नंबर क्या है?', en: 'What is the standard model code for a desktop motherboard CMOS coin battery?'),
      options: [
        BilingualText(hi: 'AA-1500', en: 'AA-1500'),
        BilingualText(hi: 'CR2032', en: 'CR2032'),
        BilingualText(hi: '9V-PP3', en: '9V-PP3'),
        BilingualText(hi: 'LR44', en: 'LR44'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'CR2032 3V लिथियम कॉइन सेल लगभग सभी डेस्कटॉप मदरबोर्ड में उपयोग होता है।', en: 'The 3V CR2032 lithium cell is the near-universal desktop CMOS battery.'),
    ),
    ExamQuestion(
      id: 'adca_9_q9',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'दो समान DDR4 RAM स्टिक को Dual-Channel मोड में चलाने हेतु प्रायः किन स्लॉट्स में लगाया जाता है?', en: 'On a 4-slot motherboard, which slots are commonly populated first for Dual-Channel RAM?'),
      options: [
        BilingualText(hi: 'A1 और A2', en: 'A1 and A2'),
        BilingualText(hi: 'A2 और B2', en: 'A2 and B2'),
        BilingualText(hi: 'केवल एक स्लॉट', en: 'Only one slot'),
        BilingualText(hi: 'PCIe x16 स्लॉट', en: 'PCIe x16 slot'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'अधिकांश 4-स्लॉट मदरबोर्ड सिग्नल स्थिरता के लिए A2 और B2 स्लॉट अनुशंसित करते हैं।', en: 'Most daisy-chain boards specify A2 and B2 for clean dual-channel signaling.'),
    ),
    ExamQuestion(
      id: 'adca_9_q10',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मदरबोर्ड को मेटल कैबिनेट से शॉर्ट-सर्किट होने से कौन बचाता है?', en: 'What prevents the back of a motherboard from short-circuiting against the metal PC case?'),
      options: [
        BilingualText(hi: 'थर्मल पेस्ट', en: 'Thermal paste'),
        BilingualText(hi: 'ब्रास स्टैंडऑफ़ (Standoffs)', en: 'Brass standoffs'),
        BilingualText(hi: 'CMOS बैटरी', en: 'CMOS battery'),
        BilingualText(hi: 'केबल टाई', en: 'Zip ties'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Standoffs मदरबोर्ड के सोल्डर जॉइंट्स को स्टील ट्रे से सुरक्षित दूरी पर रखते हैं।', en: 'Brass standoffs lift the motherboard PCB safely off the conductive steel tray.'),
    ),
    ExamQuestion(
      id: 'adca_9_q11',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'BIOS/UEFI में RAM को उसकी विज्ञापित अधिकतम गति पर चलाने वाली सेटिंग क्या कहलाती है?', en: 'Which UEFI setting unlocks a RAM kit\'s rated advertised speed?'),
      options: [
        BilingualText(hi: 'XMP / EXPO', en: 'XMP / EXPO'),
        BilingualText(hi: 'SMART', en: 'SMART'),
        BilingualText(hi: 'AHCI', en: 'AHCI'),
        BilingualText(hi: 'PXE', en: 'PXE'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Intel हेतु XMP और AMD हेतु EXPO प्रोफ़ाइल RAM को तेज़ रेटेड गति पर चलाती है।', en: 'XMP (Intel) and EXPO (AMD) apply factory-validated speed and timing profiles.'),
    ),
    ExamQuestion(
      id: 'adca_9_q12',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'हार्ड ड्राइव या SSD की सेहत और संभावित विफलता की पूर्व चेतावनी किस तकनीक से मिलती है?', en: 'Which built-in technology monitors drive health and warns of impending failure?'),
      options: [
        BilingualText(hi: 'RAID 0', en: 'RAID 0'),
        BilingualText(hi: 'SMART', en: 'SMART'),
        BilingualText(hi: 'POST', en: 'POST'),
        BilingualText(hi: 'ECC', en: 'ECC'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'SMART (Self-Monitoring, Analysis, and Reporting Technology) तापमान व खराब सेक्टर ट्रैक करती है।', en: 'SMART reports bad blocks, wear levels, and thermal errors before failure.'),
    ),
    ExamQuestion(
      id: 'adca_9_q13',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'अत्यधिक गर्मी के कारण प्रोसेसर द्वारा स्वतः गति घटाना क्या कहलाता है?', en: 'What occurs when a CPU automatically lowers clock speed due to high heat?'),
      options: [
        BilingualText(hi: 'ओवरक्लॉकिंग', en: 'Overclocking'),
        BilingualText(hi: 'थर्मल थ्रॉटलिंग', en: 'Thermal throttling'),
        BilingualText(hi: 'डीफ़्रैगमेंटेशन', en: 'Defragmentation'),
        BilingualText(hi: 'हाइबरनेशन', en: 'Hibernation'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Thermal Throttling चिप को जलने से बचाता है पर गति गिरा देता है।', en: 'Thermal throttling reduces frequency/voltage to keep silicon within safe limits.'),
    ),
    ExamQuestion(
      id: 'adca_9_q14',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'आधुनिक समर्पित ग्राफ़िक्स कार्ड (GPU) किस मदरबोर्ड स्लॉट में लगता है?', en: 'Which expansion slot hosts a modern discrete graphics card (GPU)?'),
      options: [
        BilingualText(hi: 'PCIe x16', en: 'PCIe x16'),
        BilingualText(hi: 'SATA III', en: 'SATA III'),
        BilingualText(hi: 'DDR4 DIMM', en: 'DDR4 DIMM'),
        BilingualText(hi: 'M.2 Key-E', en: 'M.2 Key-E'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'PCIe x16 GPU को सर्वाधिक डेटा बैंडविड्थ उपलब्ध कराता है।', en: 'PCIe x16 supplies 16 high-speed lanes required by modern graphics cards.'),
    ),
    ExamQuestion(
      id: 'adca_9_q15',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'PSU में "80 PLUS Gold" प्रमाणपत्र क्या दर्शाता है?', en: 'What does an "80 PLUS Gold" certification on a power supply measure?'),
      options: [
        BilingualText(hi: 'अंदर सोने के तार लगे हैं', en: 'Contains gold wiring'),
        BilingualText(hi: 'AC को DC में बदलने की उच्च ऊर्जा दक्षता', en: 'High AC-to-DC power conversion efficiency'),
        BilingualText(hi: 'यह पानी में चल सकता है', en: 'Waterproof casing rating'),
        BilingualText(hi: 'केवल 80W आउटपुट', en: 'Maximum 80W capacity'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'उच्च दक्षता वाला PSU कम बिजली बर्बाद करता है और कम गर्मी उत्पन्न करता है।', en: '80 PLUS ratings certify conversion efficiency, reducing wasted heat and electricity.'),
    ),
    ExamQuestion(
      id: 'adca_9_q16',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा मदरबोर्ड फॉर्म फ़ैक्टर आकार में सबसे छोटा होता है?', en: 'Which standard desktop motherboard form factor is physically the smallest?'),
      options: [
        BilingualText(hi: 'ATX', en: 'ATX'),
        BilingualText(hi: 'Micro-ATX', en: 'Micro-ATX'),
        BilingualText(hi: 'Mini-ITX', en: 'Mini-ITX'),
        BilingualText(hi: 'E-ATX', en: 'E-ATX'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'Mini-ITX का आकार केवल 170×170mm होता है, जो कॉम्पैक्ट PC बिल्ड हेतु उपयुक्त है।', en: 'Mini-ITX measures 170×170mm, ideal for compact small-form-factor builds.'),
    ),
    ExamQuestion(
      id: 'adca_9_q17',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'SMPS में 12V पावर को CPU कोर हेतु ~1.1V में बदलने वाला मदरबोर्ड सर्किट क्या है?', en: 'Which motherboard circuit steps down 12V rails into precise low voltage for the CPU?'),
      options: [
        BilingualText(hi: 'VRM', en: 'VRM'),
        BilingualText(hi: 'SATA Controller', en: 'SATA Controller'),
        BilingualText(hi: 'Audio Codec', en: 'Audio Codec'),
        BilingualText(hi: 'NIC', en: 'NIC'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'VRM (Voltage Regulator Module) प्रोसेसर को स्थिर व साफ़ वोल्टेज प्रदान करता है।', en: 'VRMs convert 12V power smoothly down to ~1.0–1.4V CPU core rails.'),
    ),
    ExamQuestion(
      id: 'adca_9_q18',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'अधिकांश डेस्कटॉप PSU/कैबिनेट में हवा का सही क्रम क्या होना चाहिए?', en: 'What is the ideal airflow path inside a standard desktop tower case?'),
      options: [
        BilingualText(hi: 'पीछे से अंदर और आगे से बाहर', en: 'Rear intake, front exhaust'),
        BilingualText(hi: 'आगे/नीचे से ठंडी हवा अंदर और पीछे/ऊपर से गर्म बाहर', en: 'Front/bottom intake, rear/top exhaust'),
        BilingualText(hi: 'सभी पंखे सिर्फ अंदर हवा फेंकें', en: 'All fans set to exhaust only'),
        BilingualText(hi: 'पंखों की आवश्यकता नहीं', en: 'Block all vents with foam'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गर्म हवा स्वाभाविक रूप से ऊपर उठती है, अतः फ्रंट-इनटेक और रियर/टॉप-एग्जॉस्ट सर्वोत्तम है।', en: 'Heat naturally rises; front/bottom intake paired with rear/top exhaust cools efficiently.'),
    ),
    ExamQuestion(
      id: 'adca_9_q19',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Windows में मदरबोर्ड मॉडल और सिस्टम जानकारी देखने का त्वरित रन कमांड कौन-सा है?', en: 'Which Windows Run command displays full motherboard, BIOS mode, and system specs?'),
      options: [
        BilingualText(hi: 'msinfo32', en: 'msinfo32'),
        BilingualText(hi: 'mspaint', en: 'mspaint'),
        BilingualText(hi: 'notepad', en: 'notepad'),
        BilingualText(hi: 'calc', en: 'calc'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'msinfo32 (System Information) हार्डवेयर व BIOS विवरण तुरंत दिखाता है।', en: 'msinfo32 launches System Information detailing board vendor, BIOS, and memory.'),
    ),
    ExamQuestion(
      id: 'adca_9_q20',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'यदि कैबिनेट का CPU कूलर चालू होने के बाद 2 सेकंड में गर्म होकर बंद हो रहा है, तो पहली जाँच क्या होगी?', en: 'If a brand-new PC hits 95°C+ and shuts down rapidly, what is a classic assembly oversight?'),
      options: [
        BilingualText(hi: 'माउस का DPI कम है', en: 'Mouse DPI set too low'),
        BilingualText(hi: 'हीटसिंक के नीचे से प्लास्टिक स्टिकर नहीं हटाया या पंखा प्लग नहीं हुआ', en: 'Plastic peel left on cooler base or CPU_FAN unplugged'),
        BilingualText(hi: 'वॉलपेपर गहरा है', en: 'Dark desktop wallpaper'),
        BilingualText(hi: 'SATA केबल लंबी है', en: 'SATA cable too long'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'नए कूलर के बेस से पारदर्शी फिल्म भूल जाना तुरंत ओवरहीटिंग करवाता है।', en: 'Leaving the factory plastic film between IHS and cooler severely insulates heat.'),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'adca_9_fb1',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SMPS का पूर्ण रूप Switched-Mode Power ______ है।', en: 'SMPS stands for Switched-Mode Power ______.'),
      acceptedAnswers: ['supply'],
      explanation: BilingualText(hi: 'SMPS AC बिजली को DC वोल्टेज में परिवर्तित करता है।', en: 'SMPS expands to Switched-Mode Power Supply.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb2',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'POST का पूरा नाम Power-On ______ Test है।', en: 'POST stands for Power-On ______ Test.'),
      acceptedAnswers: ['self', 'self-test'],
      explanation: BilingualText(hi: 'POST चालू होते ही हार्डवेयर का स्व-परीक्षण करता है।', en: 'POST verifies core components on boot before loading the OS.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb3',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'CPU कूलर के पंखे की केबल मदरबोर्ड पर ______ हेडर में जोड़ी जाती है।', en: 'Plug the processor heatsink fan cable into the ______ motherboard header.'),
      acceptedAnswers: ['cpu_fan', 'cpu fan'],
      explanation: BilingualText(hi: 'CPU_FAN हेडर तापमान के अनुसार पंखे की गति नियंत्रित करता है और न जुड़े होने पर चेतावनी देता है।', en: 'CPU_FAN reports RPM to firmware and adjusts fan curves dynamically.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb4',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'RAM मुख्यतः एक ______ (अस्थायी) मेमोरी है जो बिजली जाते ही डेटा खो देती है।', en: 'RAM is a ______ memory type that loses contents when power turns off.'),
      acceptedAnswers: ['volatile'],
      explanation: BilingualText(hi: 'बिजली बंद होते ही RAM खाली हो जाती है।', en: 'Volatile memory requires continuous power to retain data.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb5',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'ESD का पूर्ण रूप Electrostatic ______ है।', en: 'ESD stands for Electrostatic ______.'),
      acceptedAnswers: ['discharge'],
      explanation: BilingualText(hi: 'ESD चिप्स के लिए अदृश्य किंतु खतरनाक खतरा है।', en: 'ESD stands for Electrostatic Discharge.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb6',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'UEFI 2TB से बड़ी ड्राइव के लिए ______ पार्टीशन स्टाइल का उपयोग करता है।', en: 'UEFI uses the ______ partition table format to support drives larger than 2TB.'),
      acceptedAnswers: ['gpt'],
      explanation: BilingualText(hi: 'GPT (GUID Partition Table) MBR की 2TB सीमा को समाप्त करता है।', en: 'GPT replaces legacy MBR and supports multi-terabyte volumes.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb7',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'सामान्य CPU के लिए ______ दाने (pea-sized) के बराबर थर्मल पेस्ट पर्याप्त होता है।', en: 'A ______-sized dot of thermal paste is generally sufficient for standard desktop CPUs.'),
      acceptedAnswers: ['pea'],
      explanation: BilingualText(hi: 'दबाव पड़ने पर मटर बराबर बूंद बीच में समान रूप से फैल जाती है।', en: 'Mounting pressure spreads a pea-sized dot evenly across the die area.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb8',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows में RAM परीक्षण चलाने का रन कमांड ______ है।', en: 'The built-in Windows Memory Diagnostic launch command is ______.'),
      acceptedAnswers: ['mdsched', 'mdsched.exe'],
      explanation: BilingualText(hi: 'mdsched.exe रीबूट पर RAM की त्रुटियाँ जाँचता है।', en: 'Running mdsched.exe schedules a reboot memory scan.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb9',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'DDR5 RAM DDR4 की तुलना में कम ऑपरेटिंग वोल्टेज ______ V पर चलती है।', en: 'Standard DDR5 RAM operates at a lower base voltage of ______ V compared to DDR4\'s 1.2 V.'),
      acceptedAnswers: ['1.1', '1.1v'],
      explanation: BilingualText(hi: 'DDR5 1.1V पर बेहतर ऊर्जा दक्षता और ऑन-डाई PMIC प्रदान करती है।', en: 'DDR5 lowers base voltage from 1.2V to 1.1V for higher efficiency.'),
    ),
    ExamQuestion(
      id: 'adca_9_fb10',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'M.2 NVMe SSD पारंपरिक SATA बस की बजाय सीधे ______ लेन का उपयोग करती है।', en: 'An M.2 NVMe SSD communicates directly over high-speed ______ lanes.'),
      acceptedAnswers: ['pcie'],
      explanation: BilingualText(hi: 'PCIe लेन के कारण NVMe की गति SATA III की 600 MB/s सीमा पार कर जाती है।', en: 'Direct PCIe lanes eliminate the SATA III bandwidth bottleneck.'),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'adca_9_tf1',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'DDR4 RAM स्टिक को DDR5 मदरबोर्ड स्लॉट में जबरदस्ती लगाकर चलाया जा सकता है।', en: 'A DDR4 RAM module can be forced into a DDR5 motherboard slot and work normally.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'दोनों के नॉच (कट) व विद्युत नियम भिन्न हैं; जबरदस्ती करने पर स्लॉट टूट जाएगा।', en: 'Notches and signaling differ completely; forcing modules destroys hardware.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf2',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'कंप्यूटर कैबिनेट के अंदर धूल साफ़ करने हेतु सामान्य वैक्यूम क्लीनर का उपयोग असुरक्षित है।', en: 'Using a household vacuum cleaner nozzle directly inside a PC case risks ESD damage.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'वैक्यूम नोज़ल स्थिर विद्युत बनाता है; कंप्रेस्ड एयर उपयोग करें।', en: 'Vacuum airflow creates static buildup; use compressed air instead.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf3',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'CPU को ZIF सॉकेट में बैठाने के लिए भारी दबाव लगाकर दबाना चाहिए।', en: 'You should press firmly downward on a CPU to push it into a ZIF socket.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'सही त्रिकोण मिलान होने पर CPU बिना किसी दबाव के स्वयं बैठता है।', en: 'ZIF stands for Zero Insertion Force — pressing bends delicate socket or CPU pins.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf4',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'डेडिकेटेड GPU लगे होने पर मॉनिटर केबल हमेशा GPU पोर्ट में जोड़नी चाहिए, मदरबोर्ड पोर्ट में नहीं।', en: 'When a discrete GPU is installed, plug the monitor cable into the GPU rather than the motherboard.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'मदरबोर्ड पोर्ट में लगाने पर डिस्प्ले नहीं आएगा या GPU की शक्ति उपयोग नहीं होगी।', en: 'Connecting to motherboard I/O bypasses the discrete GPU completely.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf5',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'बिजली का प्लग निकलने के बाद PSU के अंदर के कैपेसिटर तुरंत शून्य वोल्ट हो जाते हैं।', en: 'Capacitors inside an unplugged SMPS/PSU immediately discharge to zero volts and become completely safe.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'हाई-वोल्टेज कैपेसिटर लंबे समय तक घातक आवेश रख सकते हैं; PSU कभी न खोलें।', en: 'PSU primary capacitors can retain dangerous voltage for days; never open the unit.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf6',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'कंप्रेस्ड एयर से पंखे साफ़ करते समय पंखे के ब्लेड उंगली से रोककर रखने चाहिए।', en: 'Hold cooling fan blades still while blowing compressed air on them.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'अत्यधिक तेज़ उल्टा घूमने से बियरिंग खराब हो सकती है और बैक-EMF वोल्टेज बन सकता है।', en: 'Free-spinning fans can overspeed bearings and induce reverse voltage onto fan headers.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf7',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'थर्मल पेस्ट की मोटी पूरी ट्यूब डालने से CPU 20°C अधिक ठंडा हो जाता है।', en: 'Squeezing an entire tube of thermal paste onto a CPU cools it significantly better.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'मटर बराबर पतली परत सर्वश्रेष्ठ है; अत्यधिक पेस्ट गंदगी और ऊष्मा अवरोध बढ़ाता है।', en: 'Only a thin interface layer is needed; excess paste spills and hurts tidiness/thermals.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf8',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Dual-Channel RAM सिंगल-चैनल की तुलना में मेमोरी बैंडविड्थ लगभग दोगुनी करती है।', en: 'Running matched RAM sticks in Dual-Channel mode roughly doubles theoretical memory bandwidth.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'दो चैनलों से प्रोसेसर एक साथ 128-bit डेटा पथ का लाभ लेता है।', en: 'Dual-channel interleaves parallel transfers across memory controllers.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf9',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'HDD में कोई घूमने वाला यांत्रिक भाग नहीं होता इसलिए वह गिरने पर बिल्कुल सुरक्षित रहती है।', en: 'Mechanical HDDs contain no moving parts and resist drops just like SSDs.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'HDD में 5400/7200 RPM पर घूमती प्लेटर्स और रीड/राइट हेड होते हैं जो झटके से खराब हो सकते हैं।', en: 'Spinning platters and delicate actuator heads make HDDs fragile against impact.'),
    ),
    ExamQuestion(
      id: 'adca_9_tf10',
      courseId: 'adca',
      chapterId: 'adca_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'UPS का उपयोग अचानक बिजली जाने पर सुरक्षित शटडाउन का समय देकर डेटा व OS की रक्षा करता है।', en: 'A UPS prevents abrupt shutdowns during power cuts, protecting filesystems and active work.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'UPS तुरंत बैटरी बैकअप प्रदान करता है जिससे कार्य सहेजकर PC ठीक से बंद किया जा सकता है।', en: 'Battery backup gives users minutes to save data and shut down cleanly.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'LGA और PGA CPU सॉकेट में अंतर स्पष्ट करें।', en: 'Differentiate between LGA and PGA CPU sockets.'),
      answer: BilingualText(hi: 'LGA (Land Grid Array) में पिन मदरबोर्ड सॉकेट में होती हैं और CPU पर समतल पैड होते हैं। PGA (Pin Grid Array) में पिन CPU के नीचे होती हैं और मदरबोर्ड में छेद (holes) होते हैं।', en: 'LGA places spring contact pins on the motherboard socket with flat pads on the CPU; PGA places pins directly under the CPU matching pinholes on the socket.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'थर्मल थ्रॉटलिंग क्या है और इसे कैसे ठीक करें?', en: 'What is thermal throttling and how do you fix it?'),
      answer: BilingualText(hi: 'अधिक तापमान होने पर नुकसान से बचने हेतु CPU/GPU द्वारा अपनी गति स्वतः घटा देना थर्मल थ्रॉटलिंग है। इसे धूल साफ़ कर, ताज़ा थर्मल पेस्ट लगाकर और बेहतर एयरफ़्लो से ठीक किया जाता है।', en: 'It is automatic clock reduction protecting overheating silicon. Fix it by clearing dust, repasting the cooler, verifying fan curves, and improving case intake/exhaust airflow.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Legacy BIOS और UEFI के दो मुख्य अंतर बताइए।', en: 'Give two major differences between Legacy BIOS and UEFI.'),
      answer: BilingualText(hi: '1. BIOS केवल MBR (अधिकतम 2TB) सपोर्ट करता है जबकि UEFI GPT (2TB+) सपोर्ट करता है। 2. UEFI में ग्राफ़िकल माउस इंटरफ़ेस और Secure Boot सुरक्षा उपलब्ध है।', en: '1. BIOS uses MBR (2TB limit) while UEFI supports GPT (>2TB). 2. UEFI adds mouse-driven graphical menus and Secure Boot protection.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '24-pin ATX और 4+4-pin EPS कनेक्टर में क्या अंतर है?', en: 'What are the roles of the 24-pin ATX and 4+4-pin EPS connectors?'),
      answer: BilingualText(hi: '24-pin ATX पूरे मदरबोर्ड को मुख्य बिजली देता है, जबकि 4+4-pin EPS केवल प्रोसेसर (CPU VRM) को समर्पित +12V पावर प्रदान करता है।', en: 'The 24-pin ATX powers general motherboard circuitry, while the 4+4-pin EPS delivers dedicated high-current +12V power strictly to the CPU VRMs.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'PC असेंबली में मदरबोर्ड के लिए Anti-Static Bag की बाहरी सतह क्यों असुरक्षित है?', en: 'Why shouldn\'t you test-boot a motherboard resting on the outside of an anti-static bag?'),
      answer: BilingualText(hi: 'कई एंटी-स्टैटिक बैग की बाहरी परत हल्की चालक (conductive) होती है जो नीचे के सोल्डर पिनों को शॉर्ट-सर्किट कर सकती है; हमेशा साधारण कार्डबोर्ड डिब्बे पर रखें।', en: 'The outer surface of metallic ESD bags can be slightly conductive and short exposed pins underneath. Always rest bare boards on dry plain cardboard.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'POST Beep Codes और Debug LEDs तकनीशियन की क्या मदद करते हैं?', en: 'How do POST beep codes and EZ Debug LEDs help diagnose faults?'),
      answer: BilingualText(hi: 'जब स्क्रीन पर कुछ न दिखे तब ये ठीक बताते हैं कि समस्या CPU, DRAM, VGA या BOOT किस हिस्से में अटकी है।', en: 'When there is no video output, beep patterns or lit CPU/DRAM/VGA/BOOT LEDs immediately identify which subsystem failed initialization.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Dual-Channel RAM कैसे सक्षम की जाती है और इसका लाभ क्या है?', en: 'How do you enable Dual-Channel RAM and what benefit does it offer?'),
      answer: BilingualText(hi: 'दो समान क्षमता व गति की स्टिक को मैनुअल अनुसार A2 और B2 स्लॉट में लगाने से यह स्वतः सक्रिय होती है और मेमोरी बैंडविड्थ बढ़ाती है।', en: 'Install matched capacity/speed sticks in paired channel slots (typically A2 & B2). It interleaves access across controllers, boosting throughput noticeably.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'SMART तकनीक क्या जानकारी देती है?', en: 'What metrics does SMART storage monitoring report?'),
      answer: BilingualText(hi: 'SMART ड्राइव का तापमान, पावर-ऑन घंटे, Reallocated/Bad सेक्टर और SSD वियर लेवल बताकर डेटा खोने से पहले बैकअप का अलर्ट देती है।', en: 'SMART tracks temperature, power-on hours, reallocated bad sectors, and SSD wear percentages, giving advance warning to back up failing drives.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '80 PLUS प्रमाणित PSU चुनना क्यों ज़रूरी है?', en: 'Why is an 80 PLUS certified PSU important?'),
      answer: BilingualText(hi: 'यह कम से कम 80% ऊर्जा दक्षता, कम गर्मी, बेहतर वोल्टेज स्थिरता और सुरक्षा (OVP/OCP/SCP) सुनिश्चित करता है।', en: 'Certified PSUs deliver verified AC-to-DC efficiency, lower wasted heat, tighter voltage regulation, and essential surge/short protections.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'ESD से बचने के तीन सरल उपाय लिखें।', en: 'List three practical steps to prevent ESD damage.'),
      answer: BilingualText(hi: '1. एंटी-स्टैटिक कलाई बैंड पहनें। 2. कालीन की बजाय ठोस/रबर मैट पर काम करें। 3. पुर्जों को सुनहरे पिनों की बजाय किनारों से पकड़ें।', en: '1. Wear a grounded ESD wrist strap. 2. Avoid working on carpet. 3. Handle PCBs/RAM strictly by edges rather than gold contacts.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'ESD सुरक्षा नियमों का पालन करते हुए एक डेस्कटॉप PC असेंबली की संपूर्ण स्टेप-बाई-स्टेप प्रक्रिया का वर्णन कीजिए।',
        en: 'Describe the complete step-by-step desktop PC assembly procedure including ESD safety rules.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. तैयारी व ESD सुरक्षा: साफ लकड़ी की मेज़, स्क्रूड्राइवर, ESD रिस्ट स्ट्रैप और सभी पुर्जों के मैनुअल तैयार रखें।\n2. प्री-बिल्ड (कार्डबोर्ड पर): मदरबोर्ड बॉक्स पर रखकर CPU (Pin-1 त्रिकोण मिलाकर), M.2 NVMe SSD और Dual-Channel RAM (A2/B2) इंस्टॉल करें।\n3. कूलिंग: CPU पर मटर बराबर थर्मल पेस्ट लगाकर (प्लास्टिक फिल्म हटाकर) कूलर कसें और CPU_FAN जोड़ें।\n4. कैबिनेट तैयारी: ब्रास Standoffs सही स्थान पर जांचें, I/O शील्ड लगाएँ और मदरबोर्ड को स्क्रू से स्थिर करें।\n5. पावर व केबल: PSU फिट करें, 24-pin ATX, 4+4-pin CPU, GPU PCIe और SATA केबल साफ़ मार्ग से जोड़ें।\n6. Front Panel & परीक्षण: PWR_SW/USB/Audio जोड़ें, मॉनिटर को GPU से जोड़कर पहला POST बूट व BIOS जांच पूरी करें।',
        en: '1. Workspace & ESD: Set up a non-carpeted desk, wear an ESD strap, and keep component manuals handy.\n2. Bench Prep: On the cardboard box top, install CPU (matching Pin-1 triangle), M.2 SSD, and matched RAM in A2/B2.\n3. Cooling: Peel protective cooler film, apply pea-sized thermal paste, mount cooler evenly, and plug into CPU_FAN.\n4. Chassis Mount: Verify brass standoffs match holes, insert I/O shield, and secure the motherboard cleanly.\n5. PSU & Cabling: Install PSU and route 24-pin ATX, 4+4-pin EPS, SATA, and GPU power neatly behind the tray.\n6. Front Panel & First POST: Attach PWR_SW, USB, HD Audio, connect monitor to GPU, boot into UEFI, and enable XMP/EXPO.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'HDD, SATA SSD और M.2 NVMe SSD की विस्तृत तुलना कीजिए तथा बताइए कि आधुनिक PC के लिए कौन-सा संयोजन श्रेष्ठ है।',
        en: 'Compare HDD, SATA SSD, and M.2 NVMe SSD in detail and recommend an optimal hybrid storage strategy.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. HDD: घूमने वाली चुंबकीय डिस्क, ~120 MB/s गति, सस्ती प्रति-GB लागत, पर झटके से खराब होने का जोखिम। बड़े बैकअप हेतु उपयोगी।\n2. SATA SSD: फ़्लैश आधारित, कोई मूविंग पार्ट नहीं, ~550 MB/s (SATA III सीमा), पुराने लैपटॉप/डेस्कटॉप को नया जीवन देने हेतु श्रेष्ठ।\n3. M.2 NVMe SSD: सीधे PCIe x4 लेन पर आधारित, 3,500–7,000+ MB/s गति, अत्यंत कॉम्पैक्ट, OS, Photoshop व SQL डेटाबेस हेतु सर्वोत्तम।\n4. श्रेष्ठ संयोजन: OS और सक्रिय एप्लिकेशन के लिए 500GB/1TB NVMe SSD + फ़ोटो/वीडियो आर्काइव व ऑटोमेटेड बैकअप के लिए 2TB HDD (या बाहरी SSD)।',
        en: '1. HDD: Mechanical magnetic platters (~100–160 MB/s), lowest cost per TB, vulnerable to shocks; ideal for cold archives.\n2. SATA SSD: Solid-state flash capped around ~550 MB/s by SATA III; great drop-in upgrade for older systems.\n3. M.2 NVMe SSD: Direct PCIe bus delivering 3,500–7,000+ MB/s in a stick-of-gum footprint; best for OS, creative apps, and databases.\n4. Optimal Strategy: Combine a 500GB–1TB NVMe boot/working drive with a 2TB secondary archive HDD plus an external backup drive.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'समस्या निदान (Troubleshooting) के लिए "No Power", "No Display" और "Overheating" के क्रमबद्ध जाँच चरण लिखिए।',
        en: 'Write structured troubleshooting checklists for No Power, No Display, and Overheating symptoms.',
      ),
      outlineAnswer: BilingualText(
        hi: 'A. No Power (कोई पंखा/लाइट नहीं):\n- दीवार का सॉकेट, पावर स्ट्रिप व PSU के पीछे का I/O स्विच जाँचें।\n- 24-pin ATX व फ्रंट पैनल PWR_SW कनेक्टर पुनः जाँचें; पेपरक्लिप टेस्ट से PSU की पुष्टि (अनुभवी तकनीशियन द्वारा)।\nB. No Display (पंखे घूम रहे हैं पर स्क्रीन काली):\n- केबल GPU पोर्ट में है या नहीं, मॉनिटर इनपुट स्रोत सही है या नहीं।\n- EZ Debug LED देखें; RAM निकालकर एक स्टिक A2 में टेस्ट करें; 4+4-pin EPS जाँचें।\nC. Overheating (अचानक शटडाउन/धीमा प्रदर्शन):\n- HWInfo से Idle व Load तापमान देखें।\n- पंखे, डस्ट फ़िल्टर साफ़ करें, थर्मल पेस्ट बदलें, कूलर प्लास्टिक स्टिकर व केस एयरफ़्लो दिशा जाँचें।',
        en: 'A. No Power: Check wall outlet, power cord, PSU rear switch (I), 24-pin ATX latch, and front-panel PWR_SW header.\nB. No Display (fans spin): Confirm display cable is seated in the GPU (not motherboard), monitor input matches HDMI/DP, read EZ Debug LEDs, reseat RAM one stick at a time, and inspect EPS/PCIe cables.\nC. Overheating: Log temperatures via HWInfo, verify all intake/exhaust fans spin properly, clean clogged dust filters, confirm cooler contact and fresh thermal paste, and ensure balanced directional airflow.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'SMPS/PSU की भूमिका, मुख्य पावर कनेक्टर्स और 80 PLUS दक्षता रेटिंग का महत्व समझाइए।',
        en: 'Explain the role of a PSU/SMPS, key motherboard power connectors, and the value of 80 PLUS certification.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. कार्य: 230V AC को स्थिर +12V, +5V और +3.3V DC में रूपांतरित करना।\n2. मुख्य कनेक्टर्स: 24-pin ATX (मदरबोर्ड), 4+4-pin EPS (CPU VRM), 6+2-pin PCIe/12VHPWR (GPU), SATA पावर (SSD/HDD)।\n3. 80 PLUS रेटिंग (White/Bronze/Silver/Gold/Platinum/Titanium): कम ऊर्जा हानि, कम बिजली बिल व कम ऊष्मा उत्सर्जन।\n4. सुरक्षा व हेडरूम: OVP/OCP/SCP सुरक्षा और पीक खपत से 25–30% अधिक वाट क्षमता।\n5. चेतावनी: हाई-वोल्टेज कैपेसिटर जोखिम के कारण PSU को कभी न खोलें।',
        en: '1. Role: Converts high-voltage AC mains into tightly regulated +12V, +5V, and +3.3V DC rails.\n2. Connectors: 24-pin ATX (board), 4+4-pin EPS (CPU), 6+2-pin PCIe / 12VHPWR (GPU), and SATA power (drives).\n3. 80 PLUS Certification: Verifies power conversion efficiency across load curves (Bronze/Gold/Platinum), cutting heat and utility loss.\n4. Safety & Headroom: Built-in OVP/OCP/SCP protections plus 25–30% extra wattage margin.\n5. Hazard Warning: Never open a PSU casing due to lethal stored capacitor charge.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'BIOS और UEFI क्या हैं? बूटिंग क्रम (POST से OS लोड होने तक) और CMOS बैटरी के महत्व को विस्तार से समझाइए।',
        en: 'Explain BIOS and UEFI, trace the complete boot sequence from power-on to OS load, and discuss the CMOS battery.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. फ़र्मवेयर परिचय: मदरबोर्ड ROM पर संग्रहित पहला कोड जो हार्डवेयर प्रारंभ करता है।\n2. BIOS बनाम UEFI: BIOS (16-bit, MBR/2TB, टेक्स्ट); UEFI (ग्राफ़िकल, माउस, GPT 2TB+, Secure Boot, तेज़ बूट)।\n3. बूट क्रम: पावर बटन → PSU से Power Good सिग्नल → CPU रीसेट → UEFI/BIOS POST परीक्षण (CPU/RAM/GPU) → Beep/LED → Boot Order के अनुसार EFI बूटलोडर → Windows/Linux कर्नेल लोड।\n4. CMOS (CR2032) बैटरी: सिस्टम घड़ी और BIOS सेटिंग्स को ऑफ़ होने पर भी सुरक्षित रखती है; समाप्त होने पर Checksum Error व समय रीसेट होता है।',
        en: '1. Firmware Role: Low-level initialization code stored on motherboard flash memory.\n2. BIOS vs UEFI: Legacy BIOS is 16-bit text/MBR (2TB max), whereas UEFI brings graphical mouse support, GPT (>2TB), faster init, and Secure Boot.\n3. Boot Pipeline: Power press -> PSU Power Good signal -> CPU reset -> POST checks (CPU/RAM/GPU) -> Debug status -> Boot target lookup -> EFI Bootloader -> OS Kernel handoff.\n4. CMOS Battery (CR2032): Sustains real-time clock and custom BIOS settings when unplugged; failure causes date resets and checksum warnings.',
      ),
    ),
  ],
);
