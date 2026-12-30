import '../../../models/course_models.dart';

const Chapter basicCh04 = Chapter(
  id: 'basic_4',
  courseId: 'basic',
  number: 4,
  title: BilingualText(
    hi: 'मेमोरी और स्टोरेज',
    en: 'Memory and Storage',
  ),
  summary: BilingualText(
    hi: 'मेमोरी इकाइयां (Bit से PB), प्राथमिक बनाम द्वितीयक मेमोरी, RAM, ROM, कैश, HDD/SSD, ऑप्टिकल, फ्लैश और क्लाउड स्टोरेज।',
    en: 'Memory units (Bit to PB), primary vs secondary memory, RAM, ROM, cache, HDD/SSD, optical, flash, and cloud storage.',
  ),
  introduction: BilingualText(
    hi: 'जिस प्रकार मनुष्य याद रखने और बाद में उपयोग करने के लिए अपने मस्तिष्क व नोटबुक का सहारा लेता है, उसी प्रकार कंप्यूटर में भी डेटा व प्रोग्राम रखने के लिए मेमोरी और स्टोरेज होते हैं। इस अध्याय में हम Bit से Petabyte तक की मापन इकाइयों, अस्थायी RAM बनाम स्थायी ROM, तेज कैश मेमोरी, HDD व आधुनिक SSD, तथा पेन ड्राइव और क्लाउड स्टोरेज को सरल भाषा में समझेंगे।',
    en: 'Just as humans rely on both short-term mental recall and notebooks to save notes for later, computers depend on memory and storage. In this chapter, we learn memory units from Bit to Petabyte, volatile RAM versus non-volatile ROM, high-speed cache, HDDs and modern SSDs, pen drives, optical discs, and cloud storage — explained clearly for beginners.',
    simpleHi: 'फोन या लैपटॉप खरीदते वक्त आप हमेशा पूछते हो ना — "RAM कितनी है? स्टोरेज कितना है?" इस चैप्टर में वही असल ज़िंदगी की सबसे जरूरी बातें साफ होंगी! हम Bit से GB/TB तक नापना सीखेंगे, RAM और SSD vs HDD का फर्क जानेंगे, और Pen Drive व Google Drive जैसी Cloud Storage का सही इस्तेमाल समझेंगे। Floppy या Tape जैसे पुराने आइटम अब काम के नहीं रहे, इसलिए फोकस आज के उपकरणों पर रहेगा।',
    simpleEn: 'Whenever you shop for a phone or laptop, the first question is always: "How much RAM and storage?" This chapter makes that crystal clear! We will focus on everyday essentials — RAM, SSD vs HDD, Pen Drives, Cloud Drives (like Google Drive), and how to understand MB/GB/TB — while noting that old Floppy disks and tapes are long outdated.',
  ),
  durationMinutes: 85,
  notes: [
    NoteSection(
      id: 'basic_4_n1',
      tag: BilingualText(hi: 'मूल अवधारणा', en: 'Concept'),
      heading: BilingualText(
        hi: '1. मेमोरी और स्टोरेज की आवश्यकता',
        en: '1. Why Computers Need Memory and Storage',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर में हर काम के लिए डेटा को तुरंत उपलब्ध कराना और काम पूरा होने के बाद उसे सुरक्षित सहेजना दोनों जरूरी हैं। इसलिए सिस्टम दो तरह के भंडारण रखता है: तेज अस्थायी मेमोरी (RAM) जो चलते समय काम करती है, और बड़ी स्थायी स्टोरेज (HDD/SSD) जो फाइलों, फोटो और सॉफ्टवेयर को बिजली बंद होने के बाद भी सुरक्षित रखती है।',
        en: 'Computers must both access active data instantly and preserve files safely long term. To balance speed and capacity, systems combine fast working memory (RAM) for running apps with large permanent storage (HDD/SSD) that retains files, photos, and programs even when power is switched off.',
        simpleHi: 'कंप्यूटर में याददाश्त दो तरह की होती है। एक स्टडी टेबल जैसी (RAM) — जो काम अभी चल रहा है, वो फटाफट सामने रहता है। दूसरी अलमारी जैसी (SSD या HDD) — जहाँ आपकी फोटो, वीडियो और फाइलें हमेशा के लिए सुरक्षित रखी रहती हैं, भले ही बिजली बंद हो जाए!',
        simpleEn: 'Think of computer memory like your study room: RAM is your desk (holding whatever you are working on right now), while your SSD or HDD is your bookshelf (keeping all your files, photos, and apps safe even when the PC is switched off).',
      ),
      example: BilingualText(
        hi: 'आपकी स्टडी टेबल RAM जैसी है (तुरंत काम के लिए) और किताबों की अलमारी Hard Disk/SSD जैसी है (स्थायी भंडारण के लिए)।',
        en: 'Think of your study desk as RAM (for active work right now) and your bookshelf as an HDD/SSD (for long-term storage).',
      ),
    ),
    NoteSection(
      id: 'basic_4_n2',
      tag: BilingualText(hi: 'मापन इकाइयां', en: 'Memory Units'),
      heading: BilingualText(
        hi: '2. मेमोरी की इकाइयां (Bit से Petabyte तक)',
        en: '2. Units of Memory (Bit to Petabyte)',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर मेमोरी की क्षमता बाइनरी गुणकों (1024 = 2^10) के आधार पर मापी जाती है। सबसे छोटी इकाई Bit (0 या 1) है। एक सामान्य टेक्स्ट अक्षर 1 Byte जगह लेता है, एक हाई-क्वालिटी फोटो कुछ MB की होती है और पूरी फिल्म कुछ GB की होती है। आजकल लैपटॉप की स्टोरेज 512 GB या 1 TB (Terabyte) आम है।',
        en: 'Computer memory capacity is traditionally measured using binary multiples of 1024 (2^10). The smallest unit is a Bit (0 or 1). One plain character consumes about 1 Byte, a sharp photo uses a few megabytes (MB), and an HD movie uses a few gigabytes (GB). Modern laptops commonly include 512 GB or 1 TB of storage.',
        simpleHi: 'जैसे वजन ग्राम-किलो में नापते हैं, वैसे डेटा MB, GB और TB में नापते हैं। अंदाजा लगाइए: 1 अक्षर = 1 Byte, एक साफ फोटो या गाना = कुछ MB, पूरी HD फिल्म = 1–3 GB। आजकल Windows में "This PC" खोलकर आप खुद देख सकते हैं कि आपकी C: और D: ड्राइव में कितने GB खाली बचे हैं! 1024 MB = 1 GB और 1024 GB = 1 TB।',
        simpleEn: 'Just like we measure weight in grams and kilos, we measure storage in MB, GB, and TB. Rough guide: one letter is 1 Byte, a clear photo or song is a few MB, and an HD movie is a couple of GB. Open "This PC" in Windows anytime to see how many GB remain free on your drives!',
      ),
      keyPoints: [
        BilingualText(
          hi: '1 Nibble = 4 Bits | 1 Byte = 8 Bits।',
          en: '1 Nibble = 4 Bits | 1 Byte = 8 Bits.',
        ),
        BilingualText(
          hi: '1 KB (Kilobyte) = 1024 Bytes | 1 MB = 1024 KB।',
          en: '1 KB (Kilobyte) = 1024 Bytes | 1 MB = 1024 KB.',
        ),
        BilingualText(
          hi: '1 GB (Gigabyte) = 1024 MB | 1 TB = 1024 GB | 1 PB = 1024 TB।',
          en: '1 GB (Gigabyte) = 1024 MB | 1 TB = 1024 GB | 1 PB = 1024 TB.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_4_n3',
      tag: BilingualText(hi: 'मेमोरी पदानुक्रम', en: 'Hierarchy'),
      heading: BilingualText(
        hi: '3. प्राथमिक बनाम द्वितीयक मेमोरी',
        en: '3. Primary Memory vs Secondary Memory',
      ),
      content: BilingualText(
        hi: 'प्राथमिक मेमोरी (Primary/Main Memory) सीधे CPU से जुड़ी होती है और बहुत तेज होती है, लेकिन इसकी क्षमता सीमित व कीमत अधिक होती है (जैसे RAM, ROM)। द्वितीयक मेमोरी (Secondary Storage) स्थायी, सस्ती और बहुत बड़ी क्षमता वाली होती है, जिसका उपयोग डेटा व ऐप्स को वर्षों सुरक्षित रखने के लिए होता है (जैसे HDD, SSD, पेन ड्राइव)।',
        en: 'Primary (main) memory connects directly to the CPU for rapid access, though it is smaller and pricier per gigabyte (RAM, ROM). Secondary storage is permanent, affordable, and spacious, designed to keep files, videos, and software safely for years (HDD, SSD, USB flash drives).',
        simpleHi: 'Primary Memory (RAM, ROM) सीधे CPU से जुड़ी रहती है — बहुत तेज होती है पर छोटी (जैसे 8 GB/16 GB RAM)। Secondary Storage (SSD, HDD, Pen Drive) बड़ी और सस्ती होती है (जैसे 512 GB या 1 TB) — यहीं आपकी सारी फाइलें, फोटो और गाने सालों-साल सेव रहते हैं।',
        simpleEn: 'Primary Memory (RAM, ROM) sits right beside the CPU — super fast, smaller in size. Secondary Storage (SSD, HDD, Pen Drive) is huge, cheaper, and permanent — that is where your files, movies, and apps stay safely for years.',
      ),
    ),
    NoteSection(
      id: 'basic_4_n4',
      tag: BilingualText(hi: 'अस्थायी मेमोरी', en: 'RAM'),
      heading: BilingualText(
        hi: '4. RAM (Random Access Memory): कंप्यूटर की कार्यस्थल मेमोरी',
        en: '4. RAM (Random Access Memory): Working Memory',
      ),
      content: BilingualText(
        hi: 'RAM को Read/Write या मुख्य कार्य मेमोरी कहते हैं। जो भी प्रोग्राम, ब्राउज़र टैब या फाइल आप अभी खोलते हैं, वह पहले स्टोरेज से RAM में आती है ताकि CPU उसे तुरंत प्रोसेस कर सके। RAM Volatile (अस्थायी) होती है — यानी बिजली बंद होते ही या बिना सेव किए रीस्टार्ट होने पर इसका सारा डेटा मिट जाता है।',
        en: 'RAM is the computer\'s fast Read/Write working memory. Every app, browser tab, or document you open loads into RAM so the CPU can process it instantaneously. RAM is volatile — meaning all unsaved data inside it vanishes immediately if power is cut or the system restarts.',
        simpleHi: 'RAM आपके कंप्यूटर का "वर्क डेस्क" है! जब आप एक साथ Chrome, MS Word और YouTube खोलते हो तो ये सब RAM में खुलते हैं। जितनी बड़ी RAM (आजकल कम से कम 8 GB, बढ़िया के लिए 16 GB), उतने ही ज्यादा ऐप बिना हैंग हुए चलेंगे! बस याद रखो — RAM अस्थायी (Volatile) होती है; बिना Save किए लाइट गई तो उस पर किया काम उड़ जाएगा!',
        simpleEn: 'RAM is your PC\'s active workspace! Every open app and Chrome tab sits in RAM. More RAM (8 GB minimum today, 16 GB is smooth) means you can run many apps together without freezing. Just remember RAM is temporary (volatile) — if power cuts before you hit Save, unsaved work is gone!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'अधिक RAM होने से एक साथ कई ऐप बिना हैंग हुए (Multitasking) चलते हैं।',
          en: 'More RAM allows smoother multitasking across multiple open apps and tabs.',
        ),
        BilingualText(
          hi: 'आधुनिक PC व लैपटॉप में सामान्यतः 8 GB या 16 GB DDR4/DDR5 RAM होती है।',
          en: 'Modern PCs and laptops commonly ship with 8 GB or 16 GB of DDR4/DDR5 RAM.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_4_n5',
      tag: BilingualText(hi: 'RAM प्रकार', en: 'SRAM vs DRAM'),
      heading: BilingualText(
        hi: '5. RAM के प्रकार: SRAM और DRAM',
        en: '5. Types of RAM: SRAM and DRAM',
      ),
      content: BilingualText(
        hi: 'RAM मुख्य रूप से दो प्रकार की होती है: SRAM (Static RAM) और DRAM (Dynamic RAM)। SRAM अधिक तेज और महंगी होती है, इसे बार-बार रिफ्रेश नहीं करना पड़ता और यह मुख्यतः CPU की कैश मेमोरी बनाने में प्रयुक्त होती है। DRAM सस्ती व सघन होती है जिसे बार-बार रिफ्रेश करना पड़ता है — हमारे कंप्यूटर की मुख्य RAM स्टिक DRAM (DDR4/DDR5) होती है।',
        en: 'RAM comes in two main forms: SRAM (Static RAM) and DRAM (Dynamic RAM). SRAM is faster, pricier, needs no constant refreshing, and is used to build CPU cache. DRAM is cheaper and denser, needs periodic refreshing, and serves as the main RAM modules inside desktops and laptops (DDR4/DDR5).',
        simpleHi: 'बस एक लाइन में समझ लें: RAM के दो टाइप होते हैं — SRAM (सुपर तेज व महंगी, CPU के अंदर Cache बनाने में काम आती है) और DRAM (हमारे PC या लैपटॉप की असल RAM स्टिक, जैसे DDR4 या DDR5)। रोज़ के इस्तेमाल में जब आप 8 GB RAM खरीदते हैं, तो वो DRAM ही होती है!',
        simpleEn: 'Here is the short version: SRAM is ultra-fast and pricey (used as tiny Cache inside the CPU), while DRAM is the everyday RAM stick (DDR4/DDR5) installed in your desktop or laptop.',
      ),
    ),
    NoteSection(
      id: 'basic_4_n6',
      tag: BilingualText(hi: 'स्थायी मेमोरी', en: 'ROM'),
      heading: BilingualText(
        hi: '6. ROM (Read Only Memory): स्टार्टअप निर्देशों की तिजोरी',
        en: '6. ROM (Read Only Memory): Permanent Startup Memory',
      ),
      content: BilingualText(
        hi: 'ROM एक Non-Volatile (स्थायी) प्राथमिक मेमोरी है, जिसका अर्थ है कि बिजली बंद रहने पर भी इसमें लिखा डेटा कभी नहीं मिटता। सामान्य उपयोगकर्ता इसमें बार-बार बदलाव नहीं कर सकते। कंप्यूटर को चालू करने वाले महत्वपूर्ण निर्देश (BIOS/UEFI फर्मवेयर और POST) निर्माण के समय ही ROM चिप में स्थायी रूप से सहेज दिए जाते हैं।',
        en: 'ROM is non-volatile primary memory, meaning its contents stay intact even without power. Normal users cannot casually overwrite it. Essential startup instructions — such as BIOS/UEFI firmware and POST routines — are stored permanently inside ROM chips.',
        simpleHi: 'ROM एक पक्की तिजोरी जैसी मेमोरी है — बिजली जाए या आए, इसका डेटा कभी नहीं मिटता! कंपनी वाले इसमें कंप्यूटर चालू करने वाले जरूरी निर्देश (BIOS) पहले ही लिखकर दे देते हैं। आम यूजर इसमें रोज़ कुछ सेव नहीं करते, वो काम Hard Disk/SSD का है।',
        simpleEn: 'ROM is permanent memory — turning off power never wipes it. The maker stores essential startup instructions (BIOS) inside it before you even buy the PC. You don\'t save your photos in ROM; it only helps your computer wake up properly.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'PROM (Programmable ROM): केवल एक बार प्रोग्राम की जा सकती है।',
          en: 'PROM: Programmable once after manufacturing.',
        ),
        BilingualText(
          hi: 'EPROM (Erasable PROM): पराबैंगनी (UV) रोशनी से मिटाकर दोबारा लिखी जाती है।',
          en: 'EPROM: Erased using ultraviolet (UV) light and reprogrammed.',
        ),
        BilingualText(
          hi: 'EEPROM (Electrically Erasable PROM): बिजली संकेत से मिटाई व अपडेट की जाती है (आधुनिक BIOS व Flash इसी सिद्धांत पर)।',
          en: 'EEPROM: Erased and updated electrically (basis of modern BIOS updates and flash).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_4_n7',
      tag: BilingualText(hi: 'अति तेज मेमोरी', en: 'Cache & Registers'),
      heading: BilingualText(
        hi: '7. कैश मेमोरी (Cache) और रजिस्टर',
        en: '7. Cache Memory and CPU Registers',
      ),
      content: BilingualText(
        hi: 'CPU की कार्यगति RAM की तुलना में कहीं अधिक तेज होती है। इस गति अंतर को पाटने के लिए दोनों के बीच बहुत तेज कैश मेमोरी (L1, L2, L3 Cache) रखी जाती है। इसमें वह डेटा और निर्देश रखे जाते हैं जिनका CPU बार-बार उपयोग कर रहा होता है, जिससे पूरा कंप्यूटर काफी तेज महसूस होता है।',
        en: 'CPUs process instructions far faster than regular RAM can supply them. Cache memory (L1, L2, L3) bridges this speed gap by keeping frequently used data and instructions right next to the CPU cores, boosting overall responsiveness dramatically.',
        simpleHi: 'Cache मेमोरी को जेब में रखे जरूरी सामान जैसा समझिए! बार-बार अलमारी (SSD) या मेज (RAM) तक जाने के बजाय, CPU बार-बार काम आने वाला डेटा बिल्कुल पास ही Cache में रख लेता है। इससे कंप्यूटर तुरंत रिस्पॉन्स देता है।',
        simpleEn: 'Cache is like keeping your most-used pen right in your shirt pocket! Instead of walking back to RAM repeatedly, the CPU keeps frequently needed data right beside it in Cache so everything feels snappy.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'गति क्रम (सबसे तेज से धीमा): Registers > L1/L2/L3 Cache > RAM > SSD > HDD।',
          en: 'Speed order (fastest to slowest): Registers > Cache (L1/L2/L3) > RAM > SSD > HDD.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_4_n8',
      tag: BilingualText(hi: 'चुंबकीय स्टोरेज', en: 'Magnetic Storage'),
      heading: BilingualText(
        hi: '8. चुंबकीय स्टोरेज: HDD, फ्लॉपी डिस्क और मैग्नेटिक टेप',
        en: '8. Magnetic Storage: HDD, Floppy Disk, and Magnetic Tape',
      ),
      content: BilingualText(
        hi: 'हार्ड डिस्क ड्राइव (HDD) में घूमती हुई चुंबकीय प्लेटें (Platters) और Read/Write हेड होते हैं जो डेटा स्टोर करते हैं। यह कम कीमत में बड़ी स्टोरेज (1 TB–4 TB+) देती है, लेकिन इसमें घूमने वाले यांत्रिक पुर्जे होने के कारण यह SSD से धीमी और गिरने पर नाजुक होती है। फ्लॉपी डिस्क (1.44 MB) अब पुरानी हो चुकी है और मैग्नेटिक टेप बड़े सर्वर बैकअप के काम आता है।',
        en: 'A Hard Disk Drive (HDD) stores data magnetically on spinning metallic platters read by a moving arm. HDDs deliver huge capacity (1 TB–4 TB+) at low cost, yet moving mechanical parts make them slower and sensitive to drops. Floppy disks (1.44 MB) are obsolete today, while magnetic tape still serves massive enterprise backups.',
        simpleHi: 'सीधी बात: Floppy Disk (जिसमें एक फोटो भी नहीं आती थी!) और Magnetic Tape अब आम लोगों के लिए बिल्कुल पुराने (outdated) हो चुके हैं — इन्हें बस इतिहास के तौर पर जान लीजिए। आज की असली चुंबकीय ड्राइव है HDD (Hard Disk Drive): सस्ते में ढेर सारी जगह (1 TB–4 TB), पर अंदर घूमने वाली डिस्क होने की वजह से यह SSD से धीमी होती है और झटके से खराब हो सकती है।',
        simpleEn: 'Let\'s be honest: Floppy disks (tiny 1.44 MB — smaller than one photo!) and magnetic tapes are completely outdated for everyday users. The classic drive still seen for cheap bulk storage is the HDD (Hard Disk Drive) — great for storing terabytes of movies/backups, though slower and more delicate than an SSD because it has spinning parts inside.',
      ),
    ),
    NoteSection(
      id: 'basic_4_n9',
      tag: BilingualText(hi: 'फ्लैश / सॉलिड-स्टेट', en: 'SSD & Flash'),
      heading: BilingualText(
        hi: '9. सॉलिड-स्टेट और फ्लैश स्टोरेज: SSD, पेन ड्राइव व मेमोरी कार्ड',
        en: '9. Solid-State & Flash Storage: SSD, Pen Drive, and SD Card',
      ),
      content: BilingualText(
        hi: 'SSD (Solid State Drive) आधुनिक कंप्यूटरों की सबसे लोकप्रिय स्थायी ड्राइव है। इसमें कोई घूमने वाला पुर्जा नहीं होता, बल्कि डेटा इलेक्ट्रॉनिक फ्लैश मेमोरी चिप में स्टोर होता है। इसलिए SSD में कंप्यूटर कुछ ही सेकंड में बूट होता है, आवाज नहीं होती और झटके लगने पर डेटा सुरक्षित रहता है। पेन ड्राइव (USB Flash Drive) और SD/MicroSD कार्ड भी इसी तकनीक के पोर्टेबल रूप हैं।',
        en: 'An SSD (Solid State Drive) is the modern replacement for HDDs. Having no moving parts, it stores data on fast flash memory chips — enabling seconds-fast boot times, silent operation, and better shock resistance. USB pen drives and SD/MicroSD cards use the same portable flash technology.',
        simpleHi: 'नया लैपटॉप लेते वक्त हमेशा SSD वाला ही चुनना! SSD में कोई घूमने वाला पुर्जा नहीं होता, इसलिए Windows बस कुछ सेकंड में चालू हो जाता है, आवाज नहीं आती और फाइलें पलक झपकते खुलती हैं। HDD के मुकाबले यह बहुत तेज और मजबूत है। और आपकी जेब वाली Pen Drive व फोन का Memory Card भी इसी Flash चिप तकनीक से बने हैं!',
        simpleEn: 'Pro tip when buying a PC or laptop: always pick an SSD! With zero moving parts, Windows boots in seconds, apps open instantly, and it runs completely silent. Your pocket Pen Drive and phone Memory Card use this exact same flash memory technology for easy everyday file carrying.',
      ),
    ),
    NoteSection(
      id: 'basic_4_n10',
      tag: BilingualText(hi: 'ऑप्टिकल स्टोरेज', en: 'Optical Discs'),
      heading: BilingualText(
        hi: '10. ऑप्टिकल डिस्क: CD, DVD और Blu-ray',
        en: '10. Optical Storage: CD, DVD, and Blu-ray Discs',
      ),
      content: BilingualText(
        hi: 'ऑप्टिकल डिस्क गोल प्लास्टिक की चमकदार डिस्क होती हैं जिन्हें लेजर किरणों से पढ़ा व लिखा जाता है। CD की क्षमता लगभग 700 MB होती है, DVD की 4.7 GB (सिंगल लेयर) और Blu-ray डिस्क की 25 GB से 50 GB तक होती है। आजकल पेन ड्राइव और ऑनलाइन स्ट्रीमिंग के कारण इनका उपयोग कम हो गया है।',
        en: 'Optical discs are shiny circular plastic media read and written using laser beams. Standard CDs store around 700 MB, single-layer DVDs hold 4.7 GB, and Blu-ray discs reach 25 GB to 50 GB. Though largely overtaken by flash drives and streaming today, they remain key exam topics.',
        simpleHi: 'चमकीली गोल CD (लगभग 700 MB) और DVD (4.7 GB) अब बहुत कम दिखती हैं — इनकी जगह Pen Drive और ऑनलाइन वीडियो स्ट्रीमिंग ने ले ली है। फिर भी एग्जाम में इनका साइज जरूर पूछते हैं, इसलिए CD = 700 MB, DVD = 4.7 GB और Blu-ray = 25–50 GB बस याद रख लीजिए!',
        simpleEn: 'Shiny CDs (700 MB) and DVDs (4.7 GB) are mostly retired today thanks to Pen Drives and streaming. Still, exams love asking their sizes — so just keep CD = 700 MB, DVD = 4.7 GB, and Blu-ray = 25–50 GB in the back of your mind!',
      ),
    ),
    NoteSection(
      id: 'basic_4_n11',
      tag: BilingualText(hi: 'ऑनलाइन स्टोरेज', en: 'Cloud Storage'),
      heading: BilingualText(
        hi: '11. क्लाउड स्टोरेज (Cloud Storage)',
        en: '11. Cloud Storage (Google Drive, OneDrive, Dropbox)',
      ),
      content: BilingualText(
        hi: 'क्लाउड स्टोरेज का अर्थ है अपनी फाइलों को केवल कंप्यूटर की हार्ड डिस्क पर रखने के बजाय इंटरनेट के माध्यम से सुरक्षित ऑनलाइन सर्वरों पर सहेजना। Google Drive, Microsoft OneDrive और Dropbox इसके प्रसिद्ध उदाहरण हैं। इससे आप किसी भी फोन या कंप्यूटर से कभी भी अपनी फाइलें एक्सेस और शेयर कर सकते हैं तथा कंप्यूटर खराब होने पर भी डेटा सुरक्षित रहता है।',
        en: 'Cloud storage lets you save files on secure remote servers over the internet rather than relying only on your local drive. Popular services include Google Drive, Microsoft OneDrive, and Dropbox. You can access, sync, and share files from any device anywhere — protecting your work even if your PC is lost or damaged.',
        simpleHi: 'Cloud Drive मतलब इंटरनेट पर आपकी अपनी सुरक्षित अलमारी — जैसे Google Drive या Microsoft OneDrive! इसका सबसे बड़ा फायदा ये है कि अगर आपका फोन या लैपटॉप खराब भी हो जाए, तो भी आपके जरूरी फोटो और डॉक्यूमेंट सुरक्षित रहते हैं और कहीं से भी दूसरे फोन पर खुल जाते हैं। बस इंटरनेट और पासवर्ड की जरूरत है!',
        simpleEn: 'Cloud Drive is like your personal online locker — think Google Drive or OneDrive! Save important documents and photos there over the internet, and you can open them from any phone or PC anytime. Even if your laptop breaks or gets lost, your files stay safe!',
      ),
      advantages: [
        BilingualText(
          hi: 'कहीं से भी, किसी भी डिवाइस पर फाइल एक्सेस और ऑटोमैटिक बैकअप।',
          en: 'Access files anywhere on any device with automatic backups.',
        ),
        BilingualText(
          hi: 'डिवाइस खोने या खराब होने पर भी डेटा सुरक्षित रहता है।',
          en: 'Data remains safe even if your computer is damaged or stolen.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'इंटरनेट कनेक्शन की आवश्यकता और सीमित मुफ्त स्टोरेज सीमा।',
          en: 'Requires internet access and offers limited free storage space.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_4_n12',
      tag: BilingualText(hi: 'सुरक्षा व बैकअप', en: 'Backup & Care'),
      heading: BilingualText(
        hi: '12. वर्चुअल मेमोरी, बैकअप और सुरक्षित हटाना (Safely Eject)',
        en: '12. Virtual Memory, Backup, and Safely Ejecting Drives',
      ),
      content: BilingualText(
        hi: 'जब RAM भर जाती है तो ऑपरेटिंग सिस्टम हार्ड डिस्क/SSD का एक छोटा हिस्सा अस्थायी रूप से RAM की तरह उपयोग करता है, जिसे वर्चुअल मेमोरी कहते हैं। महत्वपूर्ण फाइलों को नुकसान से बचाने के लिए नियमित बैकअप (3-2-1 नियम: 3 प्रतियां, 2 अलग माध्यम, 1 ऑफ-साइट/क्लाउड) लेना चाहिए। पेन ड्राइव सीधे न खींचें — हमेशा "Safely Remove Hardware" विकल्प का प्रयोग करें।',
        en: 'When RAM fills up, the operating system temporarily borrows a slice of your SSD/HDD as virtual memory to keep apps running. To safeguard important work, follow regular backups (such as keeping a local copy plus a cloud copy). Never yank a USB flash drive mid-transfer — always click "Safely Remove Hardware" first.',
        simpleHi: 'स्टोरेज की 3 स्मार्ट आदतें अपनाइए: 1) जब RAM भर जाती है तो Windows थोड़ी मदद SSD/HDD से लेता है (इसे Virtual Memory कहते हैं), इसलिए C: ड्राइव को बिल्कुल फुल मत होने दीजिए। 2) जरूरी फाइलों की एक कॉपी हमेशा Cloud Drive या Pen Drive में रखिए। 3) काम खत्म होने पर Pen Drive सीधे मत खींचिए — राइट-क्लिक करके Eject / Safely Remove दबाइए ताकि फाइल खराब न हो!',
        simpleEn: 'Three smart everyday habits: 1) Don\'t fill your main C: drive completely — Windows borrows a little free space when RAM gets tight (Virtual Memory). 2) Keep backups of important files on a Cloud Drive or Pen Drive. 3) Always click Eject / Safely Remove before unplugging a Pen Drive so files never corrupt!',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Volatile Memory (अस्थायी मेमोरी)', en: 'Volatile Memory'),
      definition: BilingualText(
        hi: 'वह मेमोरी जिसका डेटा बिजली बंद होते ही मिट जाता है, जैसे RAM।',
        en: 'Memory that loses all stored contents immediately when power is turned off (e.g., RAM).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Non-Volatile Memory (स्थायी मेमोरी)', en: 'Non-Volatile Memory'),
      definition: BilingualText(
        hi: 'वह मेमोरी जिसमें बिजली बंद होने के बाद भी डेटा सुरक्षित रहता है, जैसे ROM, SSD, HDD।',
        en: 'Memory that retains data permanently even without power (e.g., ROM, SSD, HDD).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'RAM', en: 'RAM'),
      definition: BilingualText(
        hi: 'Random Access Memory — चलते प्रोग्राम और खुले डेटा को रखने वाली तेज अस्थायी मेमोरी।',
        en: 'Random Access Memory — fast temporary memory holding currently running apps and data.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ROM', en: 'ROM'),
      definition: BilingualText(
        hi: 'Read Only Memory — बूटिंग निर्देश (BIOS) रखने वाली स्थायी प्राथमिक मेमोरी।',
        en: 'Read Only Memory — permanent primary memory storing startup firmware like BIOS.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'कैश मेमोरी (Cache Memory)', en: 'Cache Memory'),
      definition: BilingualText(
        hi: 'CPU और RAM के बीच स्थित अति तेज SRAM मेमोरी जो बार-बार उपयोग होने वाला डेटा रखती है।',
        en: 'Ultra-fast SRAM placed between CPU and RAM storing frequently accessed instructions.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'SSD', en: 'SSD'),
      definition: BilingualText(
        hi: 'Solid State Drive — बिना घूमने वाले पुर्जों वाली तेज फ्लैश-आधारित स्थायी ड्राइव।',
        en: 'Solid State Drive — fast permanent flash storage with no moving mechanical parts.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'क्लाउड स्टोरेज (Cloud Storage)', en: 'Cloud Storage'),
      definition: BilingualText(
        hi: 'इंटरनेट के जरिये रिमोट सर्वरों (जैसे Google Drive, OneDrive) पर सुरक्षित ऑनलाइन भंडारण।',
        en: 'Online storage hosted on remote internet servers (Google Drive, OneDrive).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'बैकअप (Backup)', en: 'Backup'),
      definition: BilingualText(
        hi: 'डेटा खोने से बचाव हेतु महत्वपूर्ण फाइलों की अतिरिक्त सुरक्षित प्रतिलिपि बनाना।',
        en: 'Creating extra safe copies of important files to recover from accidental loss.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'RAM बनाम ROM',
        en: 'RAM vs ROM',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'RAM', en: 'RAM'),
        BilingualText(hi: 'ROM', en: 'ROM'),
      ],
      rows: [
        [
          BilingualText(hi: 'पूरा नाम', en: 'Full Form'),
          BilingualText(hi: 'Random Access Memory', en: 'Random Access Memory'),
          BilingualText(hi: 'Read Only Memory', en: 'Read Only Memory'),
        ],
        [
          BilingualText(hi: 'प्रकृति', en: 'Volatility'),
          BilingualText(hi: 'Volatile (अस्थायी)', en: 'Volatile (temporary)'),
          BilingualText(hi: 'Non-Volatile (स्थायी)', en: 'Non-Volatile (permanent)'),
        ],
        [
          BilingualText(hi: 'पढ़ना/लिखना', en: 'Read/Write'),
          BilingualText(hi: 'आसानी से पढ़ व लिख सकते हैं', en: 'Both Read and Write'),
          BilingualText(hi: 'मुख्यतः केवल पढ़ने योग्य', en: 'Primarily Read-only'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Primary Use'),
          BilingualText(hi: 'सक्रिय ऐप्स व फाइलें चलाना', en: 'Running active apps & data'),
          BilingualText(hi: 'BIOS / बूट निर्देश रखना', en: 'Storing BIOS / boot firmware'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'HDD बनाम SSD',
        en: 'HDD vs SSD',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'HDD (Hard Disk Drive)', en: 'HDD (Hard Disk Drive)'),
        BilingualText(hi: 'SSD (Solid State Drive)', en: 'SSD (Solid State Drive)'),
      ],
      rows: [
        [
          BilingualText(hi: 'तकनीक', en: 'Technology'),
          BilingualText(hi: 'घूमती चुंबकीय डिस्क', en: 'Spinning magnetic platters'),
          BilingualText(hi: 'इलेक्ट्रॉनिक फ्लैश चिप', en: 'Electronic flash memory chips'),
        ],
        [
          BilingualText(hi: 'गति', en: 'Speed'),
          BilingualText(hi: 'मध्यम / धीमी', en: 'Moderate / slower'),
          BilingualText(hi: 'अत्यंत तेज', en: 'Very fast'),
        ],
        [
          BilingualText(hi: 'शोर व मजबूती', en: 'Noise & Durability'),
          BilingualText(hi: 'हल्का शोर, झटके से नाजुक', en: 'Slight noise, shock-sensitive'),
          BilingualText(hi: 'पूरी तरह शांत व अधिक टिकाऊ', en: 'Silent and shock-resistant'),
        ],
        [
          BilingualText(hi: 'लागत (प्रति GB)', en: 'Cost per GB'),
          BilingualText(hi: 'अधिक सस्ती', en: 'Lower cost per GB'),
          BilingualText(hi: 'तुलनात्मक रूप से अधिक', en: 'Higher cost per GB'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'मेमोरी पदानुक्रम (गति बनाम क्षमता)',
        en: 'Memory Hierarchy (Speed vs Capacity)',
      ),
      ascii: r'''
              /\
             /  \      CPU Registers      (Fastest, Smallest)
            /----\
           /      \    Cache (L1/L2/L3)
          /--------\
         /          \  Main Memory (RAM)
        /------------\
       /              \ Secondary (SSD / HDD / Cloud)  (Largest, Permanent)
      /________________\
''',
      caption: BilingualText(
        hi: 'चित्र 4.1: ऊपर से नीचे जाने पर क्षमता बढ़ती है और प्रति GB कीमत घटती है, जबकि गति नीचे से ऊपर बढ़ती है।',
        en: 'Fig 4.1: Moving downward increases capacity and lowers cost; moving upward increases access speed.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'मेमोरी इकाइयों की सीढ़ी (Memory Units Ladder)',
        en: 'Memory Units Ladder',
      ),
      ascii: r'''
  Bit (0/1) -> Nibble (4 Bits) -> Byte (8 Bits)
                                     |
                                     v
  KB (1024 B) -> MB (1024 KB) -> GB (1024 MB) -> TB (1024 GB) -> PB (1024 TB)
''',
      caption: BilingualText(
        hi: 'चित्र 4.2: डिजिटल स्टोरेज मापन की प्रत्येक बड़ी इकाई पिछली इकाई के 1024 गुना के बराबर होती है।',
        en: 'Fig 4.2: Each binary storage step multiplies the previous unit by 1024.',
      ),
    ),
  ],
  shortcuts: [
    '1 Nibble = 4 Bits; 1 Byte = 8 Bits.',
    '1 KB = 1024 Bytes; 1 MB = 1024 KB; 1 GB = 1024 MB; 1 TB = 1024 GB.',
    'RAM is Volatile (temporary); ROM, HDD, SSD, and Pen Drives are Non-Volatile (permanent).',
    'SRAM is faster and used for Cache; DRAM is used for main system RAM.',
    'CD ≈ 700 MB | DVD ≈ 4.7 GB | Blu-ray ≈ 25–50 GB.',
    'Speed order: Registers > Cache > RAM > SSD > HDD.',
    'Floppy Disk capacity (standard 3.5-inch) was 1.44 MB.',
    'Always use "Safely Remove Hardware" before unplugging a USB flash drive.',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कंप्यूटर में तेज कार्य के लिए मेमोरी (RAM/Cache) और स्थायी डेटा हेतु स्टोरेज (SSD/HDD) दोनों होते हैं।',
      en: 'Computers pair fast memory (RAM/Cache) for active work with permanent storage (SSD/HDD).',
    ),
    BilingualText(
      hi: 'मेमोरी की सबसे छोटी इकाई Bit है और 8 Bits से 1 Byte बनता है।',
      en: 'A Bit is the smallest unit of memory; 8 bits form 1 byte.',
    ),
    BilingualText(
      hi: 'RAM अस्थायी (Volatile) होती है जबकि ROM स्थायी (Non-Volatile) होती है।',
      en: 'RAM is volatile (loses data on power-off) whereas ROM is non-volatile.',
    ),
    BilingualText(
      hi: 'ROM के प्रमुख प्रकार PROM, EPROM और EEPROM हैं।',
      en: 'Major types of ROM include PROM, EPROM, and EEPROM.',
    ),
    BilingualText(
      hi: 'कैश मेमोरी CPU और RAM के बीच गति का अंतर कम करती है।',
      en: 'Cache memory bridges the speed gap between the CPU and main RAM.',
    ),
    BilingualText(
      hi: 'SSD में कोई घूमने वाला पुर्जा नहीं होता, इसलिए यह HDD से कहीं तेज व शांत होती है।',
      en: 'SSDs lack moving parts, making them far faster, quieter, and tougher than HDDs.',
    ),
    BilingualText(
      hi: 'CD (700 MB), DVD (4.7 GB) और Blu-ray (25–50 GB) ऑप्टिकल डिस्क के उदाहरण हैं।',
      en: 'CD (700 MB), DVD (4.7 GB), and Blu-ray (25–50 GB) are optical storage media.',
    ),
    BilingualText(
      hi: 'क्लाउड स्टोरेज इंटरनेट पर सुरक्षित बैकअप और किसी भी डिवाइस से पहुंच प्रदान करता है।',
      en: 'Cloud storage enables safe internet backups and access across devices.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_4_p1',
      title: BilingualText(
        hi: 'File Explorer में ड्राइव क्षमता और खाली स्थान जांचना',
        en: 'Checking Drive Capacity and Free Space in File Explorer',
      ),
      objective: BilingualText(
        hi: 'कंप्यूटर में मौजूद ड्राइव (C:, D:) का कुल आकार और उपलब्ध खाली स्थान जांचना।',
        en: 'Inspect total capacity and free space across local drives (C:, D:) using File Explorer.',
      ),
      toolName: 'Windows File Explorer (This PC)',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'कीबोर्ड पर Windows + E दबाकर File Explorer खोलें।',
          en: 'Press Windows + E to open File Explorer.',
        ),
        BilingualText(
          hi: 'बाएं पैनल में "This PC" पर क्लिक करें।',
          en: 'Click "This PC" from the left navigation pane.',
        ),
        BilingualText(
          hi: 'Local Disk (C:) और अन्य ड्राइव का कुल आकार (GB/TB) तथा फ्री स्पेस नोटबुक में लिखें।',
          en: 'Record the total size (GB/TB) and available free space of Local Disk (C:) and other drives.',
        ),
        BilingualText(
          hi: 'गणना करें कि कुल स्थान में से कितना प्रतिशत उपयोग में है।',
          en: 'Estimate roughly what percentage of the primary drive is currently used.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सिस्टम की सभी ड्राइवों की क्षमता और खाली स्थान का सटीक विवरण।',
        en: 'A clear written table of drive letters, total capacities, and remaining free space.',
      ),
    ),
    PracticalTask(
      id: 'basic_4_p2',
      title: BilingualText(
        hi: 'पेन ड्राइव को सुरक्षित कॉपी व Safely Eject करना',
        en: 'Copying a File to a USB Drive and Safely Ejecting It',
      ),
      objective: BilingualText(
        hi: 'डेटा भ्रष्टाचार से बचने के लिए USB फ्लैश ड्राइव में फाइल कॉपी करके सुरक्षित तरीके से बाहर निकालना सीखना।',
        en: 'Practice copying a file onto a USB pen drive and ejecting it cleanly without data loss.',
      ),
      toolName: 'Windows Taskbar & USB Flash Drive',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'USB पेन ड्राइव लगाएं और "This PC" में उसके ड्राइव लेटर की पहचान करें।',
          en: 'Insert a USB flash drive and locate its drive letter inside "This PC".',
        ),
        BilingualText(
          hi: 'एक छोटी टेक्स्ट फाइल पेन ड्राइव में कॉपी करें और उसके आकार (KB/Bytes) को देखें।',
          en: 'Copy a small test text file to the USB drive and check its file size (Bytes/KB).',
        ),
        BilingualText(
          hi: 'सीधे ड्राइव न खींचें; टास्कबार के नीचे दाएं "Safely Remove Hardware and Eject Media" आइकन पर क्लिक करें।',
          en: 'Do not yank it out; click the "Safely Remove Hardware and Eject Media" icon on the taskbar.',
        ),
        BilingualText(
          hi: '"Safe to Remove Hardware" संदेश दिखने पर ही पेन ड्राइव निकालें।',
          en: 'Unplug the USB drive only after Windows displays "Safe to Remove Hardware".',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'पेन ड्राइव में सुरक्षित कॉपी की गई फाइल और बिना त्रुटि सही इजेक्शन।',
        en: 'Verified file copy on the flash drive and clean, error-free hardware removal.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'जब कोई कंप्यूटर बहुत धीरे बूट होता है, तो HDD को SSD से बदलने पर क्या लाभ होगा?',
        en: 'If a computer boots very slowly, what improves when upgrading from an HDD to an SSD?',
      ),
      answer: BilingualText(
        hi: 'SSD में कोई घूमने वाला पुर्जा नहीं होता और डेटा सीधे फ्लैश चिप से पढ़ा जाता है। इससे बूट समय 1–2 मिनट से घटकर 10–15 सेकंड रह जाता है और ऐप्स तुरंत खुलने लगते हैं।',
        en: 'Because an SSD reads data electronically from flash chips with no moving platters, boot time drops dramatically (often under 15 seconds) and apps launch almost instantly.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'पेन ड्राइव को फाइल कॉपी करने के तुरंत बाद सीधे क्यों नहीं खींचना चाहिए?',
        en: 'Why should you never unplug a USB flash drive immediately after copying a file?',
      ),
      answer: BilingualText(
        hi: 'Windows कुछ डेटा कैश में रखकर पीछे से लिख रहा हो सकता है। सीधे खींचने पर फाइल अधूरी या करप्ट हो सकती है; इसलिए हमेशा "Safely Remove Hardware / Eject" का प्रयोग करें।',
        en: 'Windows may still be flushing buffered writes onto the drive. Pulling it out directly can corrupt files or the file system; always use Eject first.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक छात्र को अपनी असाइनमेंट फाइलें कंप्यूटर के साथ-साथ Google Drive पर भी क्यों रखनी चाहिए?',
        en: 'Why should a student save important assignments on Google Drive in addition to their PC?',
      ),
      answer: BilingualText(
        hi: 'क्लाउड बैकअप से कंप्यूटर खराब होने, वायरस आने या गुम होने पर भी फाइलें सुरक्षित रहती हैं और किसी भी फोन या लैपटॉप से कहीं भी खोली जा सकती हैं।',
        en: 'Cloud backup protects assignments from hard-drive failure, malware, or theft, and lets the student access them from any device anywhere.',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_4_q1',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'कंप्यूटर मेमोरी की सबसे छोटी इकाई क्या है?',
        en: 'What is the smallest unit of computer memory?',
      ),
      options: [
        BilingualText(hi: 'Byte', en: 'Byte'),
        BilingualText(hi: 'Bit', en: 'Bit'),
        BilingualText(hi: 'KB', en: 'KB'),
        BilingualText(hi: 'Nibble', en: 'Nibble'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'एक एकल बाइनरी अंक (0 या 1) Bit कहलाता है।',
        en: 'A single binary digit (0 or 1) is a Bit.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q2',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: '1 Kilobyte (KB) कितने Bytes के बराबर होता है?',
        en: '1 Kilobyte (KB) equals how many Bytes?',
      ),
      options: [
        BilingualText(hi: '1000 Bytes', en: '1000 Bytes'),
        BilingualText(hi: '512 Bytes', en: '512 Bytes'),
        BilingualText(hi: '1024 Bytes', en: '1024 Bytes'),
        BilingualText(hi: '2048 Bytes', en: '2048 Bytes'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'बाइनरी प्रणाली में 1 KB = 2^10 = 1024 Bytes होता है।',
        en: 'In binary memory measurement, 1 KB = 1024 Bytes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q3',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी अस्थायी (Volatile) मेमोरी है?',
        en: 'Which of the following is volatile memory?',
      ),
      options: [
        BilingualText(hi: 'RAM', en: 'RAM'),
        BilingualText(hi: 'ROM', en: 'ROM'),
        BilingualText(hi: 'SSD', en: 'SSD'),
        BilingualText(hi: 'HDD', en: 'HDD'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'बिजली बंद होते ही RAM का डेटा मिट जाता है, अतः यह Volatile है।',
        en: 'RAM loses all data as soon as power is turned off.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q4',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'ROM का सही पूर्ण रूप क्या है?',
        en: 'What is the full form of ROM?',
      ),
      options: [
        BilingualText(hi: 'Random Open Memory', en: 'Random Open Memory'),
        BilingualText(hi: 'Read Once Module', en: 'Read Once Module'),
        BilingualText(hi: 'Run Only Memory', en: 'Run Only Memory'),
        BilingualText(hi: 'Read Only Memory', en: 'Read Only Memory'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'ROM एक स्थायी Read Only Memory है जिसमें BIOS रहता है।',
        en: 'ROM stands for Read Only Memory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q5',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'CPU और मुख्य RAM के बीच गति अंतर को कौन-सी मेमोरी कम करती है?',
        en: 'Which memory bridges the speed gap between the CPU and main RAM?',
      ),
      options: [
        BilingualText(hi: 'कैश मेमोरी (Cache)', en: 'Cache memory'),
        BilingualText(hi: 'DVD', en: 'DVD'),
        BilingualText(hi: 'फ्लॉपी डिस्क', en: 'Floppy disk'),
        BilingualText(hi: 'पेन ड्राइव', en: 'Pen drive'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'कैश मेमोरी (L1/L2/L3) बार-बार प्रयुक्त डेटा को CPU के पास तेज रखती है।',
        en: 'Cache memory keeps frequently used instructions ultra-close to the CPU.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q6',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'कैश मेमोरी सामान्यतः किस प्रकार की RAM से बनाई जाती है?',
        en: 'Cache memory is typically built using which type of RAM?',
      ),
      options: [
        BilingualText(hi: 'DRAM', en: 'DRAM'),
        BilingualText(hi: 'SRAM', en: 'SRAM'),
        BilingualText(hi: 'PROM', en: 'PROM'),
        BilingualText(hi: 'CD-ROM', en: 'CD-ROM'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'SRAM अत्यधिक तेज होती है और इसे बार-बार रिफ्रेश नहीं करना पड़ता।',
        en: 'Static RAM (SRAM) is ideal for high-speed CPU cache.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q7',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'पराबैंगनी (UV) रोशनी से मिटाकर दोबारा प्रोग्राम की जाने वाली ROM कौन-सी है?',
        en: 'Which type of ROM can be erased using ultraviolet (UV) light?',
      ),
      options: [
        BilingualText(hi: 'PROM', en: 'PROM'),
        BilingualText(hi: 'DRAM', en: 'DRAM'),
        BilingualText(hi: 'EPROM', en: 'EPROM'),
        BilingualText(hi: 'SRAM', en: 'SRAM'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'EPROM (Erasable PROM) को UV लाइट से मिटाया जाता है।',
        en: 'EPROM is erased by exposing its chip window to UV light.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q8',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'एक मानक सिंगल-लेयर DVD की संग्रहण क्षमता लगभग कितनी होती है?',
        en: 'What is the approximate storage capacity of a single-layer DVD?',
      ),
      options: [
        BilingualText(hi: '1.44 MB', en: '1.44 MB'),
        BilingualText(hi: '700 MB', en: '700 MB'),
        BilingualText(hi: '25 GB', en: '25 GB'),
        BilingualText(hi: '4.7 GB', en: '4.7 GB'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'CD = 700 MB, सिंगल-लेयर DVD = 4.7 GB, और Blu-ray = 25 GB।',
        en: 'A standard single-layer DVD stores about 4.7 GB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q9',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'एक मानक CD (Compact Disc) की भंडारण क्षमता कितनी होती है?',
        en: 'What is the typical storage capacity of a standard CD?',
      ),
      options: [
        BilingualText(hi: '700 MB', en: '700 MB'),
        BilingualText(hi: '4.7 GB', en: '4.7 GB'),
        BilingualText(hi: '1.44 MB', en: '1.44 MB'),
        BilingualText(hi: '1 TB', en: '1 TB'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सामान्य डेटा/म्यूजिक CD लगभग 700 MB डेटा रख सकती है।',
        en: 'Standard CDs hold approximately 700 MB of data.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q10',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'निम्न में से किस ड्राइव में कोई घूमने वाला यांत्रिक पुर्जा नहीं होता?',
        en: 'Which storage drive has NO moving mechanical parts?',
      ),
      options: [
        BilingualText(hi: 'HDD', en: 'HDD'),
        BilingualText(hi: 'SSD', en: 'SSD'),
        BilingualText(hi: 'फ्लॉपी डिस्क', en: 'Floppy Disk'),
        BilingualText(hi: 'DVD ड्राइव', en: 'DVD Drive'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'SSD इलेक्ट्रॉनिक फ्लैश चिप्स पर आधारित होती है इसलिए पूरी तरह शांत व तेज होती है।',
        en: 'SSDs store data electronically on flash chips without spinning platters.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q11',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'पुरानी 3.5-इंच फ्लॉपी डिस्क की अधिकतम क्षमता कितनी होती थी?',
        en: 'What was the storage capacity of a standard 3.5-inch floppy disk?',
      ),
      options: [
        BilingualText(hi: '100 MB', en: '100 MB'),
        BilingualText(hi: '700 MB', en: '700 MB'),
        BilingualText(hi: '1.44 MB', en: '1.44 MB'),
        BilingualText(hi: '4.7 GB', en: '4.7 GB'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'प्रसिद्ध 3.5-इंच फ्लॉपी डिस्क की क्षमता मात्र 1.44 MB थी।',
        en: 'The classic 3.5-inch floppy disk stored 1.44 MB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q12',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी क्लाउड स्टोरेज सेवा है?',
        en: 'Which of the following is a cloud storage service?',
      ),
      options: [
        BilingualText(hi: 'Google Drive', en: 'Google Drive'),
        BilingualText(hi: 'BIOS', en: 'BIOS'),
        BilingualText(hi: 'SMPS', en: 'SMPS'),
        BilingualText(hi: 'VGA', en: 'VGA'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Google Drive, OneDrive और Dropbox लोकप्रिय क्लाउड स्टोरेज सेवाएं हैं।',
        en: 'Google Drive stores your files safely on remote cloud servers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q13',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: '1024 GB किस बड़ी इकाई के बराबर होता है?',
        en: '1024 GB is equal to which larger unit?',
      ),
      options: [
        BilingualText(hi: '1 MB', en: '1 MB'),
        BilingualText(hi: '1 KB', en: '1 KB'),
        BilingualText(hi: '1 PB', en: '1 PB'),
        BilingualText(hi: '1 TB', en: '1 TB'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: '1 TB (Terabyte) = 1024 GB।',
        en: 'One Terabyte (TB) equals 1024 Gigabytes (GB).',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q14',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'गति के अनुसार निम्न में से कौन-सा सही अवरोही (तेज से धीमा) क्रम है?',
        en: 'Which sequence lists storage from fastest to slowest?',
      ),
      options: [
        BilingualText(hi: 'HDD > RAM > Cache', en: 'HDD > RAM > Cache'),
        BilingualText(hi: 'Cache > RAM > SSD > HDD', en: 'Cache > RAM > SSD > HDD'),
        BilingualText(hi: 'RAM > Cache > HDD', en: 'RAM > Cache > HDD'),
        BilingualText(hi: 'DVD > SSD > Cache', en: 'DVD > SSD > Cache'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'कैश सबसे तेज है, फिर RAM, उसके बाद SSD और फिर HDD।',
        en: 'Cache is fastest, followed by RAM, then SSD, then HDD.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q15',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'ऑप्टिकल डिस्क को पढ़ने और लिखने के लिए किस तकनीक का प्रयोग होता है?',
        en: 'Which technology is used to read and write optical discs like CDs and DVDs?',
      ),
      options: [
        BilingualText(hi: 'लेजर किरणें (Laser)', en: 'Laser beam'),
        BilingualText(hi: 'चुंबकीय पिन', en: 'Magnetic pins'),
        BilingualText(hi: 'तरल स्याही', en: 'Liquid ink'),
        BilingualText(hi: 'ताप पट्टी', en: 'Heating strip'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'CD, DVD और Blu-ray को पढ़ने-लिखने में लेजर तकनीक प्रयुक्त होती है।',
        en: 'Optical drives rely on focused laser light to read/write data.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q16',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'RAM भर जाने पर स्टोरेज ड्राइव के एक हिस्से को अस्थायी RAM की तरह उपयोग करना क्या कहलाता है?',
        en: 'Using a slice of SSD/HDD space temporarily as extra RAM is called:',
      ),
      options: [
        BilingualText(hi: 'BIOS Memory', en: 'BIOS Memory'),
        BilingualText(hi: 'Optical Memory', en: 'Optical Memory'),
        BilingualText(hi: 'Virtual Memory', en: 'Virtual Memory'),
        BilingualText(hi: 'ROM Memory', en: 'ROM Memory'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'इसे वर्चुअल मेमोरी (Virtual Memory) कहते हैं।',
        en: 'Virtual memory extends usable working memory using disk space.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q17',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'बिजली के संकेतों से मिटाई और अपडेट की जाने वाली ROM का नाम क्या है?',
        en: 'Which ROM type can be erased and rewritten electrically?',
      ),
      options: [
        BilingualText(hi: 'PROM', en: 'PROM'),
        BilingualText(hi: 'EEPROM', en: 'EEPROM'),
        BilingualText(hi: 'EPROM', en: 'EPROM'),
        BilingualText(hi: 'MROM', en: 'MROM'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'EEPROM (Electrically Erasable PROM) बिजली संकेत से अपडेट होती है।',
        en: 'EEPROM stands for Electrically Erasable Programmable ROM.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q18',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'पेन ड्राइव किस प्रकार की स्टोरेज तकनीक पर आधारित होती है?',
        en: 'A USB pen drive is built using which storage technology?',
      ),
      options: [
        BilingualText(hi: 'ऑप्टिकल', en: 'Optical'),
        BilingualText(hi: 'चुंबकीय टेप', en: 'Magnetic tape'),
        BilingualText(hi: 'पंच कार्ड', en: 'Punched card'),
        BilingualText(hi: 'फ्लैश मेमोरी', en: 'Flash memory'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'पेन ड्राइव और मेमोरी कार्ड नॉन-वोलेटाइल फ्लैश मेमोरी का उपयोग करते हैं।',
        en: 'USB flash drives store data on non-volatile flash memory chips.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q19',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'Windows में File Explorer तुरंत खोलने के लिए कौन-सा शॉर्टकट प्रयोग होता है?',
        en: 'Which shortcut opens Windows File Explorer instantly?',
      ),
      options: [
        BilingualText(hi: 'Windows + E', en: 'Windows + E'),
        BilingualText(hi: 'Ctrl + P', en: 'Ctrl + P'),
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
        BilingualText(hi: 'Windows + L', en: 'Windows + L'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Windows + E सीधे File Explorer खोलता है।',
        en: 'Pressing Windows + E launches File Explorer.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_q20',
      courseId: 'basic',
      chapterId: 'basic_4',
      prompt: BilingualText(
        hi: 'Blu-ray डिस्क (सिंगल लेयर) की लगभग क्षमता कितनी होती है?',
        en: 'What is the approximate capacity of a single-layer Blu-ray disc?',
      ),
      options: [
        BilingualText(hi: '700 MB', en: '700 MB'),
        BilingualText(hi: '4.7 GB', en: '4.7 GB'),
        BilingualText(hi: '25 GB', en: '25 GB'),
        BilingualText(hi: '1.44 MB', en: '1.44 MB'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'HD फिल्मों हेतु Blu-ray डिस्क सिंगल लेयर में लगभग 25 GB डेटा रखती है।',
        en: 'A single-layer Blu-ray disc stores roughly 25 GB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb1',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'RAM का पूर्ण रूप ________ है।',
        en: 'RAM stands for ________.',
      ),
      acceptedAnswers: ['random access memory'],
      explanation: BilingualText(
        hi: 'RAM मुख्य अस्थायी कार्य मेमोरी है।',
        en: 'RAM expands to Random Access Memory.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb2',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '1 MB में ________ KB होते हैं।',
        en: '1 MB is equal to ________ KB.',
      ),
      acceptedAnswers: ['1024'],
      explanation: BilingualText(
        hi: '1 Megabyte = 1024 Kilobytes।',
        en: '1 MB equals 1024 KB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb3',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'SSD का पूर्ण रूप ________ है।',
        en: 'SSD stands for ________.',
      ),
      acceptedAnswers: ['solid state drive'],
      explanation: BilingualText(
        hi: 'SSD तेज फ्लैश-आधारित स्थायी ड्राइव है।',
        en: 'SSD stands for Solid State Drive.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb4',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'वह मेमोरी जो बिजली बंद होने पर भी डेटा सुरक्षित रखती है, ________ कहलाती है।',
        en: 'Memory that keeps data safely even when power is off is called ________ memory.',
      ),
      acceptedAnswers: ['non-volatile', 'nonvolatile'],
      explanation: BilingualText(
        hi: 'ROM, HDD और SSD Non-Volatile मेमोरी हैं।',
        en: 'ROM, HDD, and SSD are non-volatile.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb5',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '1024 TB मिलकर 1 ________ (Petabyte) बनाते हैं।',
        en: '1024 TB together equal 1 ________ (PB).',
      ),
      acceptedAnswers: ['petabyte', 'pb'],
      explanation: BilingualText(
        hi: 'Terabyte के बाद अगली बड़ी इकाई Petabyte (PB) है।',
        en: 'The unit right above Terabyte is Petabyte (PB).',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb6',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'HDD में डेटा घूमती हुई ________ प्लेटों पर स्टोर होता है।',
        en: 'Inside an HDD, data is stored on spinning ________ platters.',
      ),
      acceptedAnswers: ['magnetic'],
      explanation: BilingualText(
        hi: 'हार्ड डिस्क चुंबकीय भंडारण तकनीक पर कार्य करती है।',
        en: 'HDDs use magnetic recording on spinning platters.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb7',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बूटिंग निर्देश (BIOS) स्थायी रूप से ________ चिप में रखे जाते हैं।',
        en: 'Startup instructions (BIOS) are stored permanently inside a ________ chip.',
      ),
      acceptedAnswers: ['rom'],
      explanation: BilingualText(
        hi: 'BIOS फर्मवेयर ROM में सहेजा जाता है ताकि बंद करने पर मिटे नहीं।',
        en: 'BIOS lives inside non-volatile ROM.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb8',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कैश मेमोरी ________ और RAM के बीच स्थित होती है।',
        en: 'Cache memory sits between the ________ and main RAM.',
      ),
      acceptedAnswers: ['cpu', 'processor'],
      explanation: BilingualText(
        hi: 'कैश CPU और RAM के बीच तेज बफर का काम करती है।',
        en: 'Cache bridges the speed difference between CPU and RAM.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb9',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'महत्वपूर्ण फाइलों की अतिरिक्त सुरक्षित कॉपी बनाना ________ कहलाता है।',
        en: 'Creating extra safe copies of important files is called taking a ________.',
      ),
      acceptedAnswers: ['backup'],
      explanation: BilingualText(
        hi: 'नियमित बैकअप डेटा हानि से सुरक्षा देता है।',
        en: 'Backups help recover data after accidents or failures.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_fb10',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ डिस्क की सामान्य क्षमता 700 MB होती है।',
        en: 'A standard ________ disc has a capacity of 700 MB.',
      ),
      acceptedAnswers: ['cd', 'compact disc'],
      explanation: BilingualText(
        hi: 'Compact Disc (CD) लगभग 700 MB डेटा स्टोर करती है।',
        en: 'A standard CD stores roughly 700 MB.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf1',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर बंद करने पर RAM में रखा बिना सेव किया गया डेटा मिट जाता है।',
        en: 'Unsaved data stored in RAM is lost when the computer powers off.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — RAM एक अस्थायी (Volatile) मेमोरी है।',
        en: 'True — RAM is volatile and clears when power stops.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf2',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'HDD की गति आधुनिक SSD से अधिक तेज होती है।',
        en: 'An HDD is faster than a modern SSD.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — SSD बिना घूमने वाले पुर्जों वाली फ्लैश ड्राइव है जो HDD से कहीं तेज है।',
        en: 'False — SSDs are significantly faster than mechanical HDDs.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf3',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ROM एक Non-Volatile मेमोरी है।',
        en: 'ROM is non-volatile memory.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — बिजली बंद रहने पर भी ROM का डेटा सुरक्षित रहता है।',
        en: 'True — ROM retains its startup instructions without power.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf4',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक DVD की क्षमता CD से कम होती है।',
        en: 'A DVD has less storage capacity than a CD.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — CD 700 MB और DVD 4.7 GB रखती है।',
        en: 'False — a DVD holds ~4.7 GB compared to ~700 MB for a CD.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf5',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'SRAM को मुख्यतः CPU की कैश मेमोरी बनाने में प्रयोग किया जाता है।',
        en: 'SRAM is mainly used to build CPU cache memory.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — तेज गति के कारण SRAM कैश के लिए श्रेष्ठ है।',
        en: 'True — SRAM\'s high speed makes it ideal for cache.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf6',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'क्लाउड स्टोरेज का उपयोग बिना किसी इंटरनेट कनेक्शन के नए अपलोड के लिए किया जा सकता है।',
        en: 'Cloud storage can upload new files to online servers without internet access.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — क्लाउड सर्वर पर फाइल अपलोड या डाउनलोड करने के लिए इंटरनेट आवश्यक है।',
        en: 'False — syncing or uploading files to the cloud requires internet access.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf7',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '1 Byte में 8 Bits होते हैं और 1 Nibble में 4 Bits।',
        en: 'One Byte contains 8 Bits, and one Nibble contains 4 Bits.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यह बाइनरी डेटा मापन का मूल नियम है।',
        en: 'True — these are the foundational binary unit definitions.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf8',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'फाइल कॉपी होने के दौरान पेन ड्राइव को तुरंत खींच लेना सुरक्षित होता है।',
        en: 'It is safe to yank out a USB drive while files are copying.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — इससे फाइल खराब (corrupt) हो सकती है; हमेशा Safely Eject करें।',
        en: 'False — interrupting writes can corrupt files; always eject safely.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf9',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कैश मेमोरी RAM की तुलना में तेज लेकिन आकार में बहुत छोटी होती है।',
        en: 'Cache memory is faster than RAM but much smaller in size.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — कैश केवल कुछ MB की होती है जबकि RAM कई GB की होती है।',
        en: 'True — cache is typically a few megabytes while RAM is gigabytes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_4_tf10',
      courseId: 'basic',
      chapterId: 'basic_4',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '1 TB (Terabyte) 100 GB से छोटा होता है।',
        en: '1 TB (Terabyte) is smaller than 100 GB.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — 1 TB = 1024 GB होता है जो 100 GB से दस गुना से भी बड़ा है।',
        en: 'False — 1 TB equals 1024 GB, over ten times larger than 100 GB.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'Volatile और Non-Volatile मेमोरी में उदाहरण सहित अंतर बताइए।',
        en: 'Differentiate between volatile and non-volatile memory with examples.',
      ),
      answer: BilingualText(
        hi: 'Volatile मेमोरी बिजली बंद होते ही डेटा खो देती है (जैसे RAM)। Non-Volatile मेमोरी में बिजली बंद होने पर भी डेटा सुरक्षित रहता है (जैसे ROM, HDD, SSD)।',
        en: 'Volatile memory loses data when power turns off (e.g., RAM). Non-volatile memory keeps data permanently without power (e.g., ROM, HDD, SSD).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '1 KB, 1 MB, 1 GB और 1 TB के मान लिखिए।',
        en: 'Write the values of 1 KB, 1 MB, 1 GB, and 1 TB.',
      ),
      answer: BilingualText(
        hi: '1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB और 1 TB = 1024 GB।',
        en: '1 KB = 1024 Bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, and 1 TB = 1024 GB.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'RAM कंप्यूटर की गति में कैसे मदद करती है?',
        en: 'How does RAM help improve a computer\'s multitasking performance?',
      ),
      answer: BilingualText(
        hi: 'RAM सक्रिय ऐप्स और खुली फाइलों को CPU के लिए तुरंत उपलब्ध रखती है। पर्याप्त RAM होने से कई ऐप बिना धीमे हुए एक साथ चलते हैं।',
        en: 'RAM keeps active apps and open files instantly ready for the CPU. Having enough RAM lets multiple programs run smoothly at once.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'SRAM और DRAM में मुख्य अंतर क्या है?',
        en: 'What is the main difference between SRAM and DRAM?',
      ),
      answer: BilingualText(
        hi: 'SRAM तेज व महंगी होती है, रिफ्रेश की जरूरत नहीं पड़ती और यह कैश मेमोरी में लगती है। DRAM सस्ती व सघन होती है और मुख्य सिस्टम RAM में प्रयुक्त होती है।',
        en: 'SRAM is faster, pricier, needs no refresh, and powers cache. DRAM is cheaper, denser, needs refreshing, and serves as main RAM.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'कैश मेमोरी क्या होती है?',
        en: 'What is cache memory?',
      ),
      answer: BilingualText(
        hi: 'कैश मेमोरी CPU और RAM के बीच स्थित बहुत तेज छोटी मेमोरी है, जो बार-बार उपयोग किए जाने वाले डेटा व निर्देशों को तुरंत उपलब्ध कराती है।',
        en: 'Cache memory is a small, ultra-fast memory layer between the CPU and RAM storing frequently used instructions for instant access.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'ROM के तीन प्रमुख प्रकारों के नाम लिखिए।',
        en: 'Name the three main types of ROM.',
      ),
      answer: BilingualText(
        hi: 'ROM के तीन प्रमुख प्रकार हैं: PROM, EPROM और EEPROM।',
        en: 'The three main types of ROM are PROM, EPROM, and EEPROM.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'CD, DVD और Blu-ray की सामान्य भंडारण क्षमता बताइए।',
        en: 'State the standard capacities of CD, DVD, and Blu-ray discs.',
      ),
      answer: BilingualText(
        hi: 'CD ≈ 700 MB, सिंगल-लेयर DVD ≈ 4.7 GB, और सिंगल-लेयर Blu-ray ≈ 25 GB।',
        en: 'CD ≈ 700 MB, single-layer DVD ≈ 4.7 GB, and single-layer Blu-ray ≈ 25 GB.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'SSD को HDD से बेहतर क्यों माना जाता है?',
        en: 'Why is an SSD generally preferred over an HDD?',
      ),
      answer: BilingualText(
        hi: 'SSD में कोई घूमने वाला पुर्जा नहीं होता, इसलिए यह कहीं तेज बूट करती है, आवाज नहीं करती, कम बिजली खाती है और झटकों में अधिक सुरक्षित रहती है।',
        en: 'Having no moving parts, an SSD boots much faster, runs silently, consumes less power, and resists physical shock better.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'क्लाउड स्टोरेज के दो उदाहरण व एक लाभ लिखिए।',
        en: 'Give two examples and one benefit of cloud storage.',
      ),
      answer: BilingualText(
        hi: 'उदाहरण: Google Drive और Microsoft OneDrive। लाभ: इंटरनेट के जरिये कहीं से भी किसी भी डिवाइस पर फाइल एक्सेस और सुरक्षित बैकअप।',
        en: 'Examples: Google Drive and Microsoft OneDrive. Benefit: access files from any device anywhere with automatic backup protection.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'वर्चुअल मेमोरी क्या है?',
        en: 'What is virtual memory?',
      ),
      answer: BilingualText(
        hi: 'जब भौतिक RAM भर जाती है तो OS स्टोरेज ड्राइव के एक छोटे हिस्से को अस्थायी RAM की तरह उपयोग करता है, जिसे वर्चुअल मेमोरी कहते हैं।',
        en: 'Virtual memory is a temporary portion of storage space used by the OS when physical RAM fills up.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'RAM और ROM की विस्तृत तुलना कीजिए तथा उनके सभी प्रकारों का उल्लेख कीजिए।',
        en: 'Compare RAM and ROM in detail and describe all major types of each.',
      ),
      outlineAnswer: BilingualText(
        hi: 'RAM (Random Access Memory):\n- प्रकृति: Volatile (अस्थायी), Read/Write मुख्य कार्य मेमोरी।\n- प्रकार: SRAM (तेज, कैश हेतु) और DRAM (मुख्य सिस्टम RAM — DDR4/DDR5)।\n\nROM (Read Only Memory):\n- प्रकृति: Non-Volatile (स्थायी), बूटिंग/BIOS निर्देश रखती है।\n- प्रकार:\n  1. PROM: केवल एक बार प्रोग्राम योग्य।\n  2. EPROM: UV रोशनी से मिटाकर दोबारा लिखने योग्य।\n  3. EEPROM: बिजली संकेत से मिटाकर अपडेट करने योग्य।',
        en: 'RAM (Random Access Memory):\n- Nature: Volatile (temporary), fast Read/Write working memory.\n- Types: SRAM (faster, used in cache) and DRAM (main system RAM — DDR4/DDR5).\n\nROM (Read Only Memory):\n- Nature: Non-Volatile (permanent), holds BIOS/boot instructions.\n- Types:\n  1. PROM: Programmable once.\n  2. EPROM: Erased via UV light and rewritten.\n  3. EEPROM: Erased and updated electrically.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'मेमोरी इकाइयों (Bit से Petabyte) और मेमोरी पदानुक्रम को समझाइए।',
        en: 'Explain computer memory units (Bit to Petabyte) and the memory hierarchy.',
      ),
      outlineAnswer: BilingualText(
        hi: 'मापन इकाइयां:\n- 1 Bit = 0 या 1 | 4 Bits = 1 Nibble | 8 Bits = 1 Byte\n- 1 KB = 1024 Bytes | 1 MB = 1024 KB | 1 GB = 1024 MB\n- 1 TB = 1024 GB | 1 PB = 1024 TB\n\nमेमोरी पदानुक्रम (तेज व महंगा -> बड़ा व सस्ता):\n1. CPU Registers: सबसे तेज व सबसे छोटा।\n2. Cache Memory (L1/L2/L3): अति तेज SRAM।\n3. Main Memory (RAM): सक्रिय कार्यस्थल।\n4. Secondary Storage (SSD/HDD/Cloud): विशाल स्थायी भंडारण।',
        en: 'Measurement Units:\n- 1 Bit = 0 or 1 | 4 Bits = 1 Nibble | 8 Bits = 1 Byte\n- 1 KB = 1024 Bytes | 1 MB = 1024 KB | 1 GB = 1024 MB\n- 1 TB = 1024 GB | 1 PB = 1024 TB\n\nMemory Hierarchy (Fastest & Smallest -> Largest & Cheapest):\n1. CPU Registers: Fastest internal CPU storage.\n2. Cache Memory (L1/L2/L3): High-speed SRAM buffer.\n3. Main Memory (RAM): Active workspace.\n4. Secondary Storage (SSD/HDD/Cloud): Spacious permanent storage.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'द्वितीयक स्टोरेज के विभिन्न प्रकारों (चुंबकीय, ऑप्टिकल और फ्लैश) का वर्णन कीजिए।',
        en: 'Describe the three categories of secondary storage: magnetic, optical, and flash.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. चुंबकीय स्टोरेज (Magnetic): घूमती प्लेट या टेप पर डेटा — HDD (1 TB+), फ्लॉपी डिस्क (1.44 MB), मैग्नेटिक टेप (बैकअप)। कम लागत पर बड़ी क्षमता।\n2. ऑप्टिकल स्टोरेज (Optical): लेजर किरणों से पढ़ना/लिखना — CD (700 MB), DVD (4.7 GB), Blu-ray (25–50 GB)।\n3. फ्लैश / सॉलिड-स्टेट स्टोरेज (Flash): इलेक्ट्रॉनिक चिप पर बिना घूमने वाले पुर्जे — SSD, USB पेन ड्राइव और SD/MicroSD कार्ड। सबसे तेज व पोर्टेबल।',
        en: '1. Magnetic Storage: Stores bits magnetically on platters or tape — HDD (1 TB+), floppy disk (1.44 MB), magnetic tape (archives).\n2. Optical Storage: Read/written by lasers — CD (700 MB), DVD (4.7 GB), Blu-ray (25–50 GB).\n3. Flash / Solid-State Storage: Chip-based with no moving parts — SSD, USB flash drives, and SD/MicroSD cards. Fastest and most durable.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'HDD और SSD में विस्तृत तुलना कीजिए। एक छात्र के लैपटॉप के लिए कौन-सा बेहतर है?',
        en: 'Compare HDD and SSD thoroughly. Which is better for a student laptop and why?',
      ),
      outlineAnswer: BilingualText(
        hi: 'तुलना बिंदु:\n1. तकनीक: HDD (घूमती चुंबकीय डिस्क) बनाम SSD (फ्लैश चिप)।\n2. गति: SSD में OS बूट व ऐप ओपन कई गुना तेज होते हैं।\n3. टिकाऊपन: SSD गिरने या झटके से कम प्रभावित होती है और शांत रहती है।\n4. बैटरी व गर्मी: SSD कम बिजली लेती है और कम गर्म होती है।\n5. कीमत: प्रति GB HDD सस्ती है, पर प्रदर्शन के लिए SSD सर्वश्रेष्ठ है।\n\nनिष्कर्ष: एक छात्र के लैपटॉप के लिए 512 GB SSD सर्वोत्तम चुनाव है क्योंकि यह तेज, हल्का, शांत और सुरक्षित है।',
        en: 'Comparison:\n1. Technology: HDD (spinning platters) vs SSD (flash chips).\n2. Speed: SSD boots Windows and opens apps drastically faster.\n3. Durability: SSD has no moving parts, staying silent and shock-resistant.\n4. Battery & Heat: SSD draws less power and runs cooler.\n5. Cost: HDD costs less per GB, but SSD delivers far superior responsiveness.\n\nConclusion: For a student laptop, a 512 GB SSD is ideal for speed, portability, and durability.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'क्लाउड स्टोरेज क्या है? इसके लाभ, सीमाएं और सुरक्षित डेटा बैकअप के उपाय बताइए।',
        en: 'What is cloud storage? Discuss its benefits, limitations, and safe backup habits.',
      ),
      outlineAnswer: BilingualText(
        hi: 'क्लाउड स्टोरेज इंटरनेट आधारित रिमोट सर्वरों पर फाइल सहेजने की सुविधा है (जैसे Google Drive, OneDrive, Dropbox)।\nलाभ:\n1. किसी भी डिवाइस से कहीं भी पहुंच।\n2. हार्डवेयर खराब होने पर भी डेटा सुरक्षित।\n3. लिंक द्वारा आसान फाइल साझाकरण।\n\nसीमाएं:\n1. इंटरनेट पर निर्भरता।\n2. सीमित फ्री स्पेस (अतिरिक्त हेतु शुल्क)।\n\nबैकअप उपाय:\n1. महत्वपूर्ण फाइलों की एक स्थानीय कॉपी व एक क्लाउड कॉपी रखें।\n2. मजबूत पासवर्ड व 2-Step Verification चालू रखें।\n3. USB ड्राइव को हमेशा Safely Eject करें।',
        en: 'Cloud storage saves your files on secure internet servers (Google Drive, OneDrive, Dropbox).\nBenefits:\n1. Anywhere, any-device access.\n2. Protects against hardware loss or damage.\n3. Easy sharing via secure links.\n\nLimitations:\n1. Requires internet access for syncing.\n2. Limited free capacity before paid plans.\n\nSafe Backup Habits:\n1. Keep both a local drive copy and a cloud copy.\n2. Enable strong passwords and 2-step verification.\n3. Always Safely Eject external USB drives.',
      ),
    ),
  ],
);
