import '../../../models/course_models.dart';

const Chapter dcaCh08 = Chapter(
  id: 'dca_8',
  courseId: 'dca',
  number: 8,
  title: BilingualText(
    hi: 'कंप्यूटर सुरक्षा, बैकअप और एंटीवायरस',
    en: 'Computer Security, Backup & Antivirus',
  ),
  summary: BilingualText(
    hi: 'मैलवेयर के प्रकार, फ़ायरवॉल, Windows Defender, एन्क्रिप्शन, 3-2-1 बैकअप नियम, सिस्टम रिस्टोर और सुरक्षित ब्राउज़िंग अभ्यास।',
    en: 'Covers malware categories, firewalls, Windows Defender, encryption, the 3-2-1 backup strategy, System Restore, and safe browsing habits.',
  ),
  introduction: BilingualText(
    hi: 'डिजिटल युग में हर कंप्यूटर और कार्यालय का सबसे कीमती संसाधन उसका डेटा है—चाहे वे छात्र रिकॉर्ड हों, बैंक विवरण हों या व्यवसायिक दस्तावेज़। लेकिन इंटरनेट से जुड़ते ही कंप्यूटर वायरस, रैंसमवेयर, फ़िशिंग ईमेल और अनधिकृत पहुँच जैसे खतरों का सामना करता है। यह अध्याय आपको विभिन्न मैलवेयर की पहचान, फ़ायरवॉल व Windows Defender की सुरक्षा सेटिंग्स, पासवर्ड सुरक्षा और डेटा एन्क्रिप्शन के बारे में विस्तार से सिखाता है। इसके अलावा आप 3-2-1 बैकअप नियम, System Restore और सुरक्षित वेब ब्राउज़िंग की व्यावहारिक आदतें अपनाकर डेटा हानि से स्थायी सुरक्षा सुनिश्चित करना सीखेंगे।',
    en: 'In the digital workplace, data is the most valuable asset on any computer—whether it consists of student records, accounting books, or legal contracts. However, connecting to the internet exposes systems to viruses, ransomware, phishing emails, and unauthorized intrusion. This chapter teaches how to identify different categories of malware, configure firewalls and Windows Defender, enforce strong authentication, and protect files with encryption. You will also master the 3-2-1 backup strategy, Windows System Restore, and everyday safe-browsing habits to safeguard against permanent data loss.',
    simpleHi: 'कंप्यूटर खराब हो जाए तो दूसरा खरीदा जा सकता है, पर अगर ऑफिस का सालों का डेटा—जैसे छात्र रिकॉर्ड, अकाउंट्स या ज़रूरी कागज़ात—खो जाए या कोई चुरा ले, तो भारी नुकसान हो जाता है। इंटरनेट से जुड़ते ही वायरस, रैंसमवेयर और नकली फ़िशिंग ईमेल जैसे खतरे मंडराने लगते हैं। इस अध्याय में हम एकदम प्रैक्टिकल तरीके से सीखेंगे कि अलग-अलग मैलवेयर को कैसे पहचानें, फ़ायरवॉल और Windows Defender को सही कैसे रखें, मज़बूत पासवर्ड व BitLocker एन्क्रिप्शन से फ़ाइलें कैसे लॉक करें, और सुनहरे 3-2-1 बैकअप नियम से अपने डेटा को हमेशा सुरक्षित कैसे रखें।',
    simpleEn: 'Hardware can always be replaced, but losing years of student records, accounting ledgers, or signed office contracts can paralyze an organization overnight. The moment a PC goes online, threats like viruses, ransomware, and convincing phishing emails start knocking. In this chapter, you will learn practical defenses in plain terms: spotting different malware tricks, keeping your Firewall and Windows Defender sharp, locking drives with BitLocker encryption, and following the golden 3-2-1 Backup Rule alongside System Restore so no single accident can ever wipe out your work.',
  ),
  durationMinutes: 100,
  notes: [
    NoteSection(
      id: 'dca_8_n1',
      tag: BilingualText(hi: 'मूल सिद्धांत', en: 'Security Core'),
      heading: BilingualText(
        hi: '1. कंप्यूटर सुरक्षा और CIA ट्रायड (Confidentiality, Integrity, Availability)',
        en: '1. Computer Security and the CIA Triad',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर सुरक्षा का उद्देश्य हार्डवेयर, सॉफ्टवेयर और डिजिटल डेटा को चोरी, क्षति या अनधिकृत पहुँच से बचाना है। साइबर सुरक्षा के तीन मुख्य स्तंभ हैं जिन्हें CIA ट्रायड कहते हैं: Confidentiality (गोपनीयता—डेटा केवल अधिकृत व्यक्ति देखें), Integrity (अखंडता—डेटा बिना अनुमति के न बदले) और Availability (उपलब्धता—ज़रूरत पड़ने पर डेटा समय पर उपलब्ध हो)। हर पासवर्ड, एंटीवायरस, एन्क्रिप्शन और बैकअप नीति इन्हीं तीनों में से किसी न किसी स्तंभ को मज़बूत करती है।',
        en: 'Computer security aims to protect hardware, software, and digital records from theft, corruption, and unauthorized access. Cybersecurity rests on three foundational pillars known as the CIA Triad: Confidentiality (data is viewed only by authorized people), Integrity (data stays accurate and unaltered without permission), and Availability (systems and files stay accessible whenever needed). Every password rule, firewall policy, encryption tool, and backup routine reinforces one or more of these three pillars.',
        simpleHi: 'साइबर सुरक्षा कोई जटिल रॉकेट साइंस नहीं है—यह सिर्फ़ तीन बुनियादी स्तंभों पर टिकी है, जिन्हें CIA ट्रायड कहते हैं। किसी बैंक की पासबुक से समझिए: पहली बात, उसे सिर्फ़ आप देख सकें (Confidentiality—गोपनीयता, जिसके लिए पासवर्ड/OTP और एन्क्रिप्शन लगते हैं)। दूसरी, आपके खाते की राशि बिना अनुमति के कोई बदल न पाए (Integrity—सही और अछूता डेटा)। तीसरी, जब भी आपको पैसों की ज़रूरत हो तो ATM और ऐप चालू मिलें (Availability—जिसके लिए बैकअप और UPS काम आते हैं)। बस, दुनिया की हर सिक्योरिटी सेटिंग इन्हीं तीनों में से किसी एक की रखवाली करती है।',
        simpleEn: 'Think of cybersecurity like keeping your bank passbook safe—it boils down to three simple promises called the CIA Triad. Confidentiality means only authorized eyes can read your data (protected by passwords, 2FA, and encryption). Integrity means nobody sneaks in and alters your figures or contracts without permission. Availability means your files and office systems are actually up and working whenever you need them (backed by UPS power and regular backups). Every security rule you practice simply guards one of these three pillars.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Confidentiality: पासवर्ड, OTP और एन्क्रिप्शन द्वारा सुरक्षित।',
          en: 'Confidentiality: enforced through passwords, OTP/2FA, and encryption.',
        ),
        BilingualText(
          hi: 'Integrity: डिजिटल सिग्नेचर, चेकसम और रीड-ओनली परमिशन द्वारा सुरक्षित।',
          en: 'Integrity: preserved via digital signatures, checksums, and access permissions.',
        ),
        BilingualText(
          hi: 'Availability: नियमित बैकअप, UPS और ड्यूल सर्वर द्वारा सुनिश्चित।',
          en: 'Availability: maintained using regular backups, UPS power, and redundancy.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n2',
      tag: BilingualText(hi: 'खतरे', en: 'Malware Types'),
      heading: BilingualText(
        hi: '2. मैलवेयर क्या है और इसके प्रमुख प्रकार',
        en: '2. What is Malware and Its Major Types',
      ),
      content: BilingualText(
        hi: 'मैलवेयर (Malicious Software) वह हानिकारक प्रोग्राम है जिसे कंप्यूटर को नुकसान पहुँचाने, डेटा चुराने या जासूसी करने के लिए बनाया जाता है। वायरस स्वयं को किसी अन्य फ़ाइल से जोड़ता है और उपयोगकर्ता के चलाने पर फैलता है, जबकि वॉर्म बिना उपयोगकर्ता की मदद के नेटवर्क पर स्वतः फैल जाता है। ट्रोजन हॉर्स एक उपयोगी ऐप बनकर अंदर आता है और गुप्त रास्ता खोल देता है। रैंसमवेयर आपकी सारी फ़ाइलों को लॉक (एन्क्रिप्ट) करके फिरौती माँगता है।',
        en: 'Malware (Malicious Software) is any program designed to damage a computer, steal credentials, or spy on users. A virus attaches itself to a legitimate host file and spreads when executed, whereas a worm self-replicates across networks automatically without user action. A Trojan horse disguises itself as a harmless utility or game to open a hidden backdoor. Ransomware encrypts a victim\'s important documents and demands payment for the decryption key.',
        simpleHi: 'सारे खतरनाक प्रोग्रामों को एक साथ Malware कहते हैं, पर हर किसी के हमला करने का अंदाज़ अलग है। Virus को किसी सही फ़ाइल के सहारे की ज़रूरत होती है—जब आप वह फ़ाइल चलाते हैं तब वह फैलता है। Worm ज़्यादा चालाक है; उसे आपके क्लिक की ज़रूरत नहीं, वह नेटवर्क पर खुद-ब-खुद कॉपी होकर फैल जाता है। Trojan किसी मुफ्त गेम या क्रैक सॉफ्टवेयर के भेष में आता है और चुपके से हैकर के लिए पिछला दरवाज़ा खोल देता है। और Ransomware सबसे खतरनाक डाकू है—यह आपकी सारी फ़ाइलों पर डिजिटल ताला (एन्क्रिप्शन) लगाकर खोलने के बदले फिरौती माँगता है।',
        simpleEn: 'Malware is the catch-all name for bad software, and each type behaves like a different kind of intruder. A Virus hitches a ride inside a normal file and spreads once you run it. A Worm does not even wait for your click—it copies itself straight across networks on its own. A Trojan disguises itself as a helpful tool or free cracked app, sneaking a hidden backdoor inside your PC. And Ransomware is the digital kidnapper: it locks up every file with tough encryption and demands cash to hand back the key.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Spyware व Keylogger: आपके टाइप किए गए पासवर्ड व बैंक पिन चुपके से रिकॉर्ड करते हैं।',
          en: 'Spyware & Keylogger: secretly record typed passwords, PINs, and browsing activity.',
        ),
        BilingualText(
          hi: 'Adware: ब्राउज़र में अनचाहे पॉप-अप विज्ञापन दिखाकर सिस्टम धीमा करता है।',
          en: 'Adware: injects unwanted pop-up ads and tracks user clicks.',
        ),
        BilingualText(
          hi: 'Rootkit: सिस्टम में गहराई से छुपकर एंटीवायरस से अपनी मौजूदगी छिपा लेता है।',
          en: 'Rootkit: hides deep inside the OS to conceal other malware from detection.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n3',
      tag: BilingualText(hi: 'सोशल इंजीनियरिंग', en: 'Phishing'),
      heading: BilingualText(
        hi: '3. फ़िशिंग, विशिंग और सोशल इंजीनियरिंग हमले',
        en: '3. Phishing, Vishing, and Social Engineering Attacks',
      ),
      content: BilingualText(
        hi: 'हर हमला सॉफ्टवेयर की कमज़ोरी से नहीं होता; कई बार ठग सीधे मनुष्य को धोखा देते हैं जिसे सोशल इंजीनियरिंग कहते हैं। फ़िशिंग में नकली बैंक या सरकारी ईमेल भेजकर कहा जाता है कि "आपका खाता 24 घंटे में बंद हो जाएगा, तुरंत क्लिक करें"। SMS द्वारा ऐसे धोखे को Smishing और फ़ोन कॉल पर OTP माँगने को Vishing कहते हैं। हमेशा प्रेषक का वास्तविक ईमेल पता और लिंक का डोमेन नाम ध्यान से जाँचना चाहिए।',
        en: 'Not every cyberattack exploits software bugs; many attackers manipulate human trust through social engineering. Phishing uses forged emails pretending to be from a bank or government agency warning "Account suspended—verify now!" Fraudulent SMS messages are called Smishing, while phone calls tricking victims into revealing OTPs are called Vishing. Always inspect the sender\'s exact email domain and hover over links before clicking.',
        simpleHi: 'ध्यान रखिए, हर हैकर ताला तोड़कर अंदर नहीं घुसता—कई बार वह सीधे इंसान के डर या जल्दबाज़ी का फ़ायदा उठाकर चाबी माँग लेता है! इसी धोखाधड़ी को सोशल इंजीनियरिंग कहते हैं। अगर नकली बैंक ईमेल आए कि "खाता आज रात बंद होगा, KYC अपडेट करें" तो यह Phishing है। वही झाँसा SMS से आए तो Smishing, और फ़ोन कॉल पर खुद को बैंक मैनेजर बताकर OTP माँगे तो Vishing! सुनहरा नियम याद रखें: कोई भी असली बैंक कॉल, SMS या ईमेल पर कभी OTP या पासवर्ड नहीं माँगता। क्लिक करने से पहले प्रेषक का असली डोमेन ज़रूर जाँचें।',
        simpleEn: 'Not every attack breaks through software—often scammers simply trick people into handing over the keys. When a panicked email shouts "Your bank account expires tonight—click here!" that is Phishing. The exact same scam arriving by SMS is Smishing, and a smooth-talking caller pretending to be bank staff asking for your OTP is Vishing. Train yourself to pause whenever urgency hits: real banks never ask for OTPs or passwords over phone, SMS, or email, and a quick look at the sender\'s actual domain usually exposes the fake.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'असली बैंक कभी भी कॉल, SMS या ईमेल पर OTP, PIN या पासवर्ड नहीं माँगता।',
          en: 'Legitimate banks never ask for OTP, PIN, or passwords over calls, SMS, or email.',
        ),
        BilingualText(
          hi: 'संदिग्ध वर्तनी वाले डोमेन (जैसे `sbi-kyc-update.xyz`) से सावधान रहें।',
          en: 'Beware lookalike domains such as `sbi-kyc-update.xyz` instead of official portals.',
        ),
        BilingualText(
          hi: 'अज्ञात अटैचमेंट (`.exe`, `.scr`, `.js`, मैक्रो `.docm`) कभी न खोलें।',
          en: 'Never open unexpected `.exe`, `.scr`, `.js`, or macro-enabled `.docm` attachments.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n4',
      tag: BilingualText(hi: 'सुरक्षा कवच', en: 'Firewall'),
      heading: BilingualText(
        hi: '4. फ़ायरवॉल (Firewall) की कार्यप्रणाली और प्रकार',
        en: '4. How Firewalls Work and Their Types',
      ),
      content: BilingualText(
        hi: 'फ़ायरवॉल एक डिजिटल सुरक्षा द्वारपाल है जो आपके कंप्यूटर या ऑफिस नेटवर्क में आने-जाने वाले नेटवर्क ट्रैफ़िक की निगरानी करता है। यह पूर्व-निर्धारित नियमों के आधार पर सुरक्षित कनेक्शन की अनुमति देता है और संदिग्ध पोर्ट या अनधिकृत प्रवेश को रोक देता है। फ़ायरवॉल सॉफ्टवेयर आधारित (जैसे Windows Defender Firewall) या हार्डवेयर आधारित (ऑफिस के राउटर के साथ अलग उपकरण) हो सकता है। इसे कभी अनावश्यक रूप से बंद (Turn Off) नहीं करना चाहिए।',
        en: 'A firewall acts as a digital gatekeeper inspecting incoming and outgoing network traffic between your device and the wider internet. Based on predefined security rules, it allows legitimate connections while blocking suspicious ports or unauthorized intrusion attempts. Firewalls exist in both software form (such as Windows Defender Firewall) and dedicated hardware form installed at office network gateways. Keep your firewall enabled at all times, especially on public Wi-Fi.',
        simpleHi: 'फ़ायरवॉल को ऑफिस बिल्डिंग के मेन गेट पर बैठे सख्त सिक्योरिटी गार्ड की तरह समझिए। अंदर आने और बाहर जाने वाले हर डेटा पैकेट का आईडी कार्ड जाँचा जाता है—जो नियम के हिसाब से भरोसेमंद है वही अंदर आ पाता है, बाकी संदिग्ध ट्रैफ़िक को गार्ड बाहर ही रोक देता है। आपके कंप्यूटर में Windows Defender Firewall (सॉफ्टवेयर गार्ड) पहले से रहता है, और बड़े ऑफिस अलग हार्डवेयर फ़ायरवॉल डिवाइस भी लगाते हैं। कभी किसी ऐप के चक्कर में इसे बंद न छोड़ें, और रेलवे स्टेशन या कैफ़े जैसे पब्लिक Wi-Fi पर हमेशा नेटवर्क प्रोफ़ाइल "Public" ही चुनें।',
        simpleEn: 'Picture a firewall as the alert security guard stationed at your office front door. Every single packet trying to enter or leave your computer gets checked against your security rules—legitimate connections pass through smoothly, while suspicious ports or uninvited probes get turned away. Windows includes its own software firewall right out of the box, and larger companies also place dedicated hardware firewalls at the office gateway. Leave it switched on continuously, and always mark unfamiliar cafe or hotel Wi-Fi as "Public" so others cannot snoop on your PC.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Inbound Rules: बाहर से कंप्यूटर की ओर आने वाले कनेक्शन को नियंत्रित करते हैं।',
          en: 'Inbound Rules control connections attempting to enter your workstation.',
        ),
        BilingualText(
          hi: 'Outbound Rules: कंप्यूटर से बाहर जाने वाले डेटा ट्रैफ़िक की निगरानी करते हैं।',
          en: 'Outbound Rules filter traffic sent by installed apps out to the internet.',
        ),
        BilingualText(
          hi: 'पब्लिक Wi-Fi पर नेटवर्क प्रोफ़ाइल को हमेशा "Public" रखें न कि "Private"।',
          en: 'Set unfamiliar Wi-Fi profiles to "Public" so device discovery stays hidden.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n5',
      tag: BilingualText(hi: 'एंटीवायरस', en: 'Antivirus'),
      heading: BilingualText(
        hi: '5. एंटीवायरस और Windows Defender (Microsoft Defender)',
        en: '5. Antivirus Software and Windows Defender',
      ),
      content: BilingualText(
        hi: 'एंटीवायरस सॉफ्टवेयर मैलवेयर की पहचान करने, उन्हें क्वारंटीन (अलग-थलग) करने और सुरक्षित रूप से हटाने के लिए काम करता है। Windows 10 और 11 में Microsoft Defender Antivirus पहले से अंतर्निर्मित आता है और रियल-टाइम सुरक्षा, क्लाउड सुरक्षा तथा रैंसमवेयर रोकथाम (Controlled Folder Access) प्रदान करता है। एंटीवायरस का वायरस डेफ़िनिशन डेटाबेस नियमित अपडेट होना अनिवार्य है ताकि वह नए खतरों को भी पहचान सके।',
        en: 'Antivirus software scans files and active memory to detect, quarantine, and remove malicious programs. Windows 10 and 11 include Microsoft Defender Antivirus built in, delivering real-time protection, cloud-delivered threat signatures, and Controlled Folder Access against ransomware. Keeping virus definition databases updated daily is critical because new malware variants appear continuously.',
        simpleHi: 'कई छात्र पूछते हैं—"क्या मुझे अलग से महँगा एंटीवायरस खरीदना ही पड़ेगा?" सच यह है कि Windows 10 और 11 में पहले से दिया गया Microsoft Defender आम ऑफिस व छात्र उपयोग के लिए बेहद दमदार और मुफ्त सुरक्षा देता है। यह लगातार बैकग्राउंड में पहरा देकर संदिग्ध फ़ाइल को तुरंत Quarantine (अलग सुरक्षित पिंजरे) में बंद कर देता है, और Controlled Folder Access से रैंसमवेयर को रोकता है। बस दो बातों का ध्यान रखें: इसके अपडेट रोज़ चालू रखें ताकि नए वायरस पकड़ में आएँ, और कभी एक ही पीसी पर दो अलग एंटीवायरस एक साथ इंस्टॉल न करें वरना दोनों आपस में लड़कर कंप्यूटर धीमा कर देंगे।',
        simpleEn: 'Students often ask whether they must buy a separate paid antivirus subscription. Truthfully, Microsoft Defender built right into Windows 10 and 11 handles everyday office and home threats remarkably well—offering real-time scanning, cloud threat checks, and Controlled Folder Access against ransomware. Just remember two golden habits: keep virus definitions updating automatically so new threats stay recognized, and never install two real-time antivirus apps side by side, because they compete with each other and bog down your PC.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Quick Scan: केवल मुख्य सिस्टम फ़ोल्डर व मेमोरी जाँचता है (5–10 मिनट)।',
          en: 'Quick Scan checks critical OS locations and running processes rapidly.',
        ),
        BilingualText(
          hi: 'Full Scan: संपूर्ण हार्ड ड्राइव की गहन जाँच करता है (सप्ताह में एक बार उपयुक्त)।',
          en: 'Full Scan inspects every file across all drives (recommended weekly).',
        ),
        BilingualText(
          hi: 'Offline Scan: रीबूट होकर छिपे हुए Rootkit और कठिन मैलवेयर को हटाता है।',
          en: 'Microsoft Defender Offline Scan reboots the PC to eliminate stealth rootkits.',
        ),
        BilingualText(
          hi: 'एक ही PC पर दो अलग एंटीवायरस एक साथ चलाने से टकराव व सिस्टम धीमा हो सकता है।',
          en: 'Running two real-time antivirus engines together causes conflicts and slowdowns.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n6',
      tag: BilingualText(hi: 'प्रमाणीकरण', en: 'Passwords & 2FA'),
      heading: BilingualText(
        hi: '6. मज़बूत पासवर्ड और टू-फ़ैक्टर ऑथेंटिकेशन (2FA/MFA)',
        en: '6. Strong Passwords and Two-Factor Authentication (2FA/MFA)',
      ),
      content: BilingualText(
        hi: 'कमज़ोर पासवर्ड जैसे `123456`, `password` या जन्मतिथि हैकर्स सेकंडों में तोड़ सकते हैं। एक मज़बूत पासवर्ड कम से कम 12 अक्षरों का होना चाहिए जिसमें बड़े अक्षर, छोटे अक्षर, अंक और विशेष चिह्न (`@`, `#`, `!`) शामिल हों। टू-फ़ैक्टर ऑथेंटिकेशन (2FA) सुरक्षा की दूसरी परत जोड़ता है—पासवर्ड डालने के बाद मोबाइल OTP या Authenticator ऐप से पुष्टि करनी पड़ती है। अलग-अलग खातों के लिए अलग पासवर्ड याद रखने हेतु पासवर्ड मैनेजर सुरक्षित विकल्प है।',
        en: 'Weak passwords such as `123456`, `password`, or birthdates can be cracked within seconds using automated tools. A strong password uses at least 12 characters combining uppercase letters, lowercase letters, numbers, and symbols (or a memorable passphrase). Two-Factor Authentication (2FA) adds a vital second lock: even if someone steals your password, they cannot sign in without your mobile OTP or authenticator app code.',
        simpleHi: 'अगर आपका पासवर्ड `123456`, नाम या जन्मतिथि है, तो हैकर का प्रोग्राम उसे एक सेकंड से भी कम समय में तोड़ देगा—यह बिल्कुल साइकिल में कागज़ का ताला लगाने जैसा है! मज़बूत पासवर्ड कम से कम 12 अक्षरों का रखें जिसमें बड़े-छोटे अक्षर, नंबर और चिह्न (`@`, `#`, `!`) मिले हों, और हर ज़रूरी खाते का पासवर्ड अलग हो। इसके ऊपर टू-फ़ैक्टर ऑथेंटिकेशन (2FA) ज़रूर चालू करें—यह घर के दरवाज़े पर दूसरा ताला है, जहाँ पासवर्ड पता चल जाने पर भी बिना आपके मोबाइल OTP या Authenticator ऐप कोड के कोई अंदर लॉगिन नहीं कर पाएगा।',
        simpleEn: 'Using `123456`, your first name, or a birthday as a password is like locking an office safe with tape—automated guessing tools crack it in under a second. Aim for at least 12 characters mixing uppercase, lowercase, numbers, and symbols (or a unique passphrase you can picture easily), and never reuse that password across banking and social media. Turn on Two-Factor Authentication (2FA) everywhere you can: even if a thief steals your password, they still hit a brick wall without the one-time code from your authenticator app or phone.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'एक ही पासवर्ड को बैंक, ईमेल और सोशल मीडिया सभी पर न दोहराएँ।',
          en: 'Never reuse the same password across email, banking, and social accounts.',
        ),
        BilingualText(
          hi: 'पासवर्ड लिखकर मॉनिटर पर चिपकाना गंभीर सुरक्षा चूक है।',
          en: 'Writing passwords on sticky notes attached to monitors defeats access control.',
        ),
        BilingualText(
          hi: 'Authenticator ऐप (जैसे Google/Microsoft Authenticator) SMS OTP से अधिक सुरक्षित है।',
          en: 'App-based TOTP authenticators are safer than SMS OTPs against SIM-swap attacks.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n7',
      tag: BilingualText(hi: 'गोपनीयता', en: 'Encryption'),
      heading: BilingualText(
        hi: '7. डेटा एन्क्रिप्शन और BitLocker सुरक्षा',
        en: '7. Data Encryption and BitLocker Drive Security',
      ),
      content: BilingualText(
        hi: 'एन्क्रिप्शन वह प्रक्रिया है जिसमें सामान्य पठनीय डेटा (Plaintext) को गणितीय कुंजी की मदद से अपठनीय कोड (Ciphertext) में बदल दिया जाता है। बिना सही कुंजी या पासवर्ड के कोई भी उस डेटा को नहीं पढ़ सकता। Windows Pro संस्करणों में BitLocker पूरी हार्ड ड्राइव या USB पेन ड्राइव को एन्क्रिप्ट कर देता है, जिससे लैपटॉप चोरी होने पर भी डेटा सुरक्षित रहता है। इसी प्रकार MS Word/Excel और ZIP आर्काइव में भी पासवर्ड-एन्क्रिप्शन लगाया जा सकता है।',
        en: 'Encryption transforms readable data (plaintext) into scrambled unreadable code (ciphertext) using a secret mathematical key. Without the matching decryption key or password, intercepted or stolen files remain useless. On Windows Pro editions, BitLocker encrypts entire hard drives or removable USB drives so a lost laptop exposes zero confidential records. Office documents (Word/Excel) and archive tools like 7-Zip also support AES password encryption.',
        simpleHi: 'मान लीजिए आपने किसी दोस्त को गुप्त चिट्ठी ऐसे कोड में लिखकर भेजी जिसे सिर्फ़ आप दोनों के पास मौजूद चाबी से ही पढ़ा जा सकता है—बस यही Encryption है! सामान्य साफ़ डेटा (Plaintext) को उलझे हुए अपठनीय कोड (Ciphertext) में बदल दिया जाता है। Windows Pro में मिलने वाला BitLocker आपकी पूरी हार्ड ड्राइव या पेन ड्राइव पर यही डिजिटल ताला लगा देता है। अगर ऑफिस का लैपटॉप कहीं खो भी जाए या चोरी हो जाए, तो चोर हार्ड डिस्क निकालकर भी आपकी कोई फ़ाइल नहीं पढ़ सकता। बस एक चेतावनी: BitLocker की 48 अंकों वाली Recovery Key कहीं अलग सुरक्षित लिखकर या Microsoft खाते में ज़रूर सेव रखिए!',
        simpleEn: 'Imagine writing a confidential office memo in a secret cipher that looks like complete gibberish to anyone without the decoder ring—that is Encryption in action. Readable plaintext turns into scrambled ciphertext, keeping stolen files completely useless without the matching key. On Windows Pro PCs, BitLocker wraps your entire hard drive or USB flash drive in that protection, so even if a thief removes the drive from a lost laptop, your data stays unreadable. Just be smart and store your BitLocker Recovery Key somewhere safely off that computer!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Symmetric एन्क्रिप्शन: लॉक और अनलॉक के लिए एक ही गुप्त कुंजी (जैसे AES)।',
          en: 'Symmetric encryption uses the same key to lock and unlock data (e.g., AES).',
        ),
        BilingualText(
          hi: 'Asymmetric एन्क्रिप्शन: Public Key और Private Key की जोड़ी (जैसे HTTPS/SSL)।',
          en: 'Asymmetric encryption uses paired Public and Private keys (e.g., RSA, TLS).',
        ),
        BilingualText(
          hi: 'BitLocker रिकवरी की को अलग सुरक्षित स्थान (Microsoft खाता या प्रिंट) पर रखें।',
          en: 'Always back up your BitLocker recovery key off the encrypted computer.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n8',
      tag: BilingualText(hi: 'डेटा बचाव', en: 'Backup Rule'),
      heading: BilingualText(
        hi: '8. बैकअप का महत्व और सुनहरा 3-2-1 बैकअप नियम',
        en: '8. Importance of Backups and the Golden 3-2-1 Backup Rule',
      ),
      content: BilingualText(
        hi: 'हार्ड डिस्क किसी भी समय खराब हो सकती है, लैपटॉप चोरी हो सकता है या रैंसमवेयर फ़ाइलों को लॉक कर सकता है—ऐसे में बैकअप ही एकमात्र जीवनरेखा है। दुनिया भर में आईटी विशेषज्ञ "3-2-1 बैकअप नियम" अपनाते हैं: अपने महत्वपूर्ण डेटा की कम से कम 3 प्रतियाँ रखें (1 मूल + 2 बैकअप), उन्हें 2 अलग-अलग स्टोरेज माध्यमों पर सहेजें (जैसे इंटरनल SSD + एक्सटर्नल HDD), और कम से कम 1 प्रति ऑफ़-साइट यानी किसी अलग स्थान या क्लाउड ड्राइव पर रखें।',
        en: 'Hard drives can fail suddenly, laptops can be stolen, and ransomware can lock every local file—making reliable backups your ultimate safety net. IT professionals worldwide follow the 3-2-1 Backup Rule: keep at least 3 total copies of critical data (1 original plus 2 backups), store them on 2 different types of media (such as internal SSD plus external USB drive), and keep 1 copy off-site (in the cloud or at a separate physical location) to survive fire, theft, or flood.',
        simpleHi: 'एक कहावत है—"डेटा दो तरह का होता है: एक जिसका बैकअप है, और एक जो खोने वाला है!" हार्ड डिस्क बिना बताए बंद हो जाती है, इसलिए दुनिया भर के IT प्रोफेशनल्स सुनहरा **3-2-1 Backup Rule** मानते हैं। इसे उंगलियों पर गिनिए: **3** कुल प्रतियाँ रखें (1 असली + 2 बैकअप), उन्हें **2** अलग-अलग तरह के माध्यमों पर रखें (जैसे कंप्यूटर की SSD + एक एक्सटर्नल HDD), और उनमें से कम से कम **1** कॉपी ऑफ़-साइट यानी किसी दूसरी जगह या क्लाउड ड्राइव (Google Drive/OneDrive) पर रखें—ताकि अगर ऑफिस में आग, पानी या चोरी भी हो जाए तो आपका काम दोबारा शुरू हो सके।',
        simpleEn: 'IT veterans love saying there are only two kinds of files: backed-up files and files waiting to be lost. Because drives die without warning, protect important office work with the golden **3-2-1 Backup Rule**: keep **3** total copies (your live original plus two backups), spread across **2** different types of storage (for example, your PC\'s internal SSD and an external USB hard drive), with at least **1** copy stored off-site (in the cloud or a separate building). That way neither ransomware, fire, nor theft can permanently wipe you out—and remember to test-open a backup occasionally to prove it works!',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Full Backup: हर बार पूरे डेटा की पूर्ण प्रति (समय अधिक, रिस्टोर सबसे तेज़)।',
          en: 'Full Backup copies all selected data every time (slower backup, fastest restore).',
        ),
        BilingualText(
          hi: 'Incremental Backup: केवल पिछले बैकअप के बाद बदली फ़ाइलें सहेजता है (तेज़ और कम जगह)।',
          en: 'Incremental Backup stores only changes since the last backup (fast, saves space).',
        ),
        BilingualText(
          hi: 'बैकअप की समय-समय पर टेस्ट रिस्टोर करके जाँच करें कि फ़ाइलें वास्तव में खुल रही हैं।',
          en: 'Periodically test-restore backed-up files to confirm they are not corrupted.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n9',
      tag: BilingualText(hi: 'पुनर्प्राप्ति', en: 'System Restore'),
      heading: BilingualText(
        hi: '9. Windows System Restore और File History',
        en: '9. Windows System Restore and File History',
      ),
      content: BilingualText(
        hi: 'जब कोई गलत सॉफ्टवेयर इंस्टॉल होने या ड्राइवर अपडेट के बाद Windows अस्थिर हो जाए, तो System Restore कंप्यूटर की सेटिंग्स, रजिस्ट्री और सिस्टम फ़ाइलों को पिछली सुरक्षित तिथि (Restore Point) पर लौटा देता है। ध्यान रहे कि System Restore आपके निजी दस्तावेज़ों (Word, Excel, फ़ोटो) को नहीं हटाता। इसके विपरीत, Windows File History आपके व्यक्तिगत फ़ोल्डरों की पुरानी प्रतियाँ एक्सटर्नल ड्राइव पर सहेजता है।',
        en: 'When a faulty driver update or bad program makes Windows unstable, System Restore rolls system files, installed drivers, and registry settings back to an earlier healthy Restore Point. Importantly, System Restore leaves personal documents, photos, and emails untouched. In contrast, Windows File History continuously backs up revisions of personal user folders onto an external drive or network share.',
        simpleHi: 'क्या कभी ऐसा हुआ है कि नया ड्राइवर या सॉफ्टवेयर डालते ही Windows अटकने या एरर देने लगे? ऐसी घड़ी में System Restore बिल्कुल टाइम-मशीन की तरह काम करता है! यह कंप्यूटर की सिस्टम सेटिंग्स, ड्राइवर और रजिस्ट्री को पिछले ठीक-ठाक समय (Restore Point) पर वापस घुमा देता है—और सबसे बढ़िया बात, इससे आपकी Word, Excel, फ़ोटो या पर्सनल फ़ाइलें बिल्कुल नहीं हटतीं! वहीं अगर आपको अपनी पुरानी Word/Excel फ़ाइलों के पिछले वर्ज़न बचाने हों, तो उसके लिए File History एक्सटर्नल ड्राइव पर बैकअप रखती है।',
        simpleEn: 'Ever installed a sketchy utility or bad driver update only to watch Windows suddenly start freezing? System Restore acts like a time machine for your operating system—rolling Windows files, drivers, and registry settings back to an earlier healthy snapshot called a Restore Point. Even better, it never touches your personal Word docs, Excel sheets, or photos. If you specifically want older versions of your personal documents backed up automatically to an external drive, pair it with Windows File History.',
      ),
      steps: [
        BilingualText(
          hi: 'Start मेनू में "Create a restore point" खोजें और खोलें।',
          en: 'Search for "Create a restore point" in the Start menu and open System Properties.',
        ),
        BilingualText(
          hi: 'C: ड्राइव चुनें और Configure पर क्लिक करके System Protection चालू (Turn on) करें।',
          en: 'Select the C: drive, click Configure, and ensure System Protection is turned on.',
        ),
        BilingualText(
          hi: 'Create बटन पर क्लिक करके स्पष्ट नाम दें (जैसे "Before_Office_Update")।',
          en: 'Click Create and enter a descriptive label such as "Before_Office_Update".',
        ),
        BilingualText(
          hi: 'समस्या आने पर इसी विंडो में "System Restore..." बटन दबाकर पिछला बिंदु चुनें।',
          en: 'When issues arise, launch "System Restore..." here and pick the saved point.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n10',
      tag: BilingualText(hi: 'इंटरनेट सुरक्षा', en: 'Safe Browsing'),
      heading: BilingualText(
        hi: '10. सुरक्षित वेब ब्राउज़िंग और डाउनलोडिंग की आदतें',
        en: '10. Safe Web Browsing and Downloading Habits',
      ),
      content: BilingualText(
        hi: 'इंटरनेट से डाउनलोड की गई पायरेटेड फ़ाइलें, क्रैक सॉफ्टवेयर और अज्ञात पॉप-अप मैलवेयर के सबसे बड़े स्रोत हैं। बैंकिंग या लॉगिन करते समय एड्रेस बार में `https://` और सुरक्षित पैडलॉक चिह्न अवश्य देखें। सॉफ्टवेयर केवल आधिकारिक वेबसाइट या सत्यापित ऐप स्टोर से ही डाउनलोड करें। सार्वजनिक साइबर कैफ़े के कंप्यूटर पर कार्य के बाद लॉगआउट करें और Incognito/InPrivate विंडो का उपयोग करें ताकि पासवर्ड व हिस्ट्री सेव न हो।',
        en: 'Pirated software cracks, unverified downloads, and deceptive pop-ups are the leading carriers of malware. Before entering passwords or card details, verify `https://` and the browser padlock icon in the address bar. Install software exclusively from official vendor websites or trusted app stores. On shared cyber-cafe computers, use Incognito/InPrivate browsing and always sign out explicitly when finished.',
        simpleHi: 'इंटरनेट पर "मुफ्त क्रैक सॉफ्टवेयर" या स्क्रीन पर चमकता पॉप-अप "आपके पीसी में 14 वायरस हैं!" असल में खुद सबसे बड़ा जाल होता है—इन्हें बिल्कुल क्लिक मत कीजिए! बैंकिंग या कोई भी लॉगिन करने से पहले ऊपर एड्रेस बार में `https://` और ताले का निशान जरूर देखें, और सॉफ्टवेयर हमेशा कंपनी की असली वेबसाइट से ही डाउनलोड करें। साइबर कैफ़े या किसी दूसरे के कंप्यूटर पर काम करना पड़े तो Incognito/InPrivate विंडो खोलें और उठने से पहले साफ़-साफ़ Sign Out करना न भूलें।',
        simpleEn: 'Free pirated cracks and dramatic browser pop-ups screaming "Your PC has 14 viruses!" are among the biggest malware traps on the web—close them immediately. Always double-check for `https://` and the padlock icon before typing any password or card detail, and grab software strictly from official vendor sites. Whenever you must borrow a shared cyber-cafe PC, open an Incognito/InPrivate window and explicitly click Sign Out before walking away so your session stays private.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ब्राउज़र, OS और सॉफ्टवेयर को नियमित अपडेट रखें (Security Patches)।',
          en: 'Keep browsers, operating systems, and apps patched with latest updates.',
        ),
        BilingualText(
          hi: 'फ्री एंटीवायरस पॉप-अप "Your PC has 14 viruses!" प्रायः नकली (Scareware) होते हैं।',
          en: 'Browser pop-ups screaming "Your PC has 14 viruses!" are usually scareware scams.',
        ),
        BilingualText(
          hi: 'USB पेन ड्राइव लगाने के बाद उसे सीधे खोलने से पहले एंटीवायरस से स्कैन करें।',
          en: 'Scan unfamiliar USB flash drives with antivirus before opening files.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n11',
      tag: BilingualText(hi: 'ऑफिस नीति', en: 'USB & Physical'),
      heading: BilingualText(
        hi: '11. भौतिक सुरक्षा, USB सावधानी और स्क्रीन लॉक',
        en: '11. Physical Security, USB Hygiene, and Screen Locking',
      ),
      content: BilingualText(
        hi: 'केवल एंटीवायरस ही पर्याप्त नहीं; कार्यालय में भौतिक सुरक्षा भी उतनी ही ज़रूरी है। सीट छोड़ते समय मात्र 1 सेकंड के लिए भी कंप्यूटर खुला न छोड़ें—तुरंत `Windows + L` दबाकर स्क्रीन लॉक करें। किसी लावारिस या अनजान पेन ड्राइव को कभी ऑफिस पीसी में न लगाएँ क्योंकि उसमें ऑटो-रन मैलवेयर या BadUSB अटैक हो सकता है। संवेदनशील कागज़ात नष्ट करने के लिए पेपर श्रेडर और बिजली कटने से बचाने के लिए UPS का उपयोग करें।',
        en: 'Digital defenses alone cannot stop physical threats in a busy office. Whenever stepping away from your desk—even briefly—press `Windows + L` to lock the screen immediately. Never plug found or unknown USB drives into a work PC, as they may carry malicious payloads. Use a UPS to prevent sudden power-cut corruption and a paper shredder when discarding printed confidential statements.',
        simpleHi: 'कई लोग दुनिया भर के एंटीवायरस लगा लेते हैं, पर पानी पीने उठते वक्त कंप्यूटर खुला छोड़ देते हैं! ऑफिस में एक पक्की आदत बना लीजिए—कुर्सी से एक मिनट के लिए भी उठें तो तुरंत **`Windows + L`** दबाकर स्क्रीन लॉक करें। इसी तरह पार्किंग या रास्ते में पड़ी किसी अनजान पेन ड्राइव को उत्सुकता में ऑफिस पीसी में कभी न लगाएँ—हो सकता है उसमें खतरनाक वायरस हो। साथ ही, अचानक बिजली कटने से फ़ाइल खराब न हो इसलिए UPS लगाएँ और पुराने बैंक/ऑफिस प्रिंटआउट फेंकने से पहले पेपर श्रेडर से बारीक काट दें।',
        simpleEn: 'Even the strongest antivirus cannot stop someone standing right in front of your unlocked desk. Build one automatic office reflex: the moment you step away—even for a glass of water—tap **`Windows + L`** to lock the screen instantly. Never plug a random found USB stick into a work PC out of curiosity, since hidden scripts can run the second it connects. Round out physical safety with a UPS to guard against sudden power-cut corruption and a paper shredder before tossing printed confidential records.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Windows + L: एक पल में सत्र लॉक करने की अनिवार्य आदत।',
          en: 'Windows + L: essential habit to lock active desktop sessions immediately.',
        ),
        BilingualText(
          hi: 'ऑटो-प्ले (AutoPlay) बंद रखें ताकि पेन ड्राइव का कोई प्रोग्राम स्वतः न चले।',
          en: 'Keep AutoPlay disabled so connected media cannot launch scripts automatically.',
        ),
        BilingualText(
          hi: 'पुराने कंप्यूटर बेचने से पहले हार्ड डिस्क को सुरक्षित रूप से वाइप (Secure Erase) करें।',
          en: 'Securely wipe old drives before selling, donating, or recycling computers.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_8_n12',
      tag: BilingualText(hi: 'आपातकालीन उपाय', en: 'Incident Response'),
      heading: BilingualText(
        hi: '12. रैंसमवेयर या वायरस संक्रमण होने पर तुरंत क्या करें',
        en: '12. Immediate Steps If Infected by Malware or Ransomware',
      ),
      content: BilingualText(
        hi: 'यदि स्क्रीन अचानक लॉक हो जाए, फ़ाइलों के एक्सटेंशन बदल जाएँ या सिस्टम असामान्य रूप से धीमा हो जाए, तो घबराएँ नहीं और तुरंत सही कदम उठाएँ। सबसे पहले कंप्यूटर को इंटरनेट और ऑफिस LAN से अलग करें (Wi-Fi बंद करें / ईथरनेट केबल निकालें) ताकि संक्रमण अन्य कंप्यूटरों में न फैले। फिर किसी दूसरे सुरक्षित डिवाइस से अपने महत्वपूर्ण पासवर्ड बदलें और एंटीवायरस Offline Scan या आईटी विशेषज्ञ की सहायता लें। रैंसमवेयर फिरौती कभी नहीं देनी चाहिए।',
        en: 'If files suddenly gain strange extensions, ransom notes appear, or a PC behaves erratically, respond calmly in order. First, immediately disconnect the computer from Wi-Fi and unplug Ethernet to stop malware from spreading across shared network drives. Next, use a separate clean device to change critical banking and email passwords. Run a Defender Offline Scan or seek IT assistance, and restore clean data from offline backups rather than paying ransoms.',
        simpleHi: 'अगर अचानक किसी दिन फ़ाइलों के नाम अजीब दिखने लगें, स्क्रीन पर फिरौती वाला मैसेज आ जाए या कंप्यूटर बहुत अजीब हरकत करे, तो घबराकर बार-बार रीस्टार्ट मत कीजिए! पहला और सबसे ज़रूरी कदम: तुरंत Wi-Fi बंद करें और पीछे से LAN केबल खींच दें ताकि वायरस ऑफिस के बाकी कंप्यूटरों में न फैले। फिर किसी दूसरे साफ़ फ़ोन या पीसी से अपने मुख्य ईमेल व बैंक पासवर्ड बदल लें, IT टीम को बताकर स्क्रीन की फ़ोटो रखें, और Defender Offline Scan चलाने के बाद ऑफ़लाइन बैकअप से साफ़ डेटा वापस लाएँ। याद रखिए—रैंसमवेयर की फिरौती कभी न दें, क्योंकि पैसा देने पर भी फ़ाइलें वापस मिलने की कोई गारंटी नहीं होती।',
        simpleEn: 'If your screen suddenly locks up with a ransom note or files sprout weird new extensions, stay calm and act in the exact right order. Step one is cutting the spread: turn off Wi-Fi and yank the Ethernet cable immediately so ransomware cannot chew through shared office drives. Snap a quick photo of any error message, then grab a separate clean phone or PC to change your email and banking passwords right away. Run a Defender Offline Scan (or call IT), wipe the machine if needed, and restore clean files from your offline backups—never pay the ransom.',
      ),
      steps: [
        BilingualText(
          hi: 'नेटवर्क से तुरंत काटें (Wi-Fi बंद करें और LAN केबल हटाएँ)।',
          en: 'Isolate immediately: turn off Wi-Fi and unplug Ethernet cables.',
        ),
        BilingualText(
          hi: 'कंप्यूटर को रीस्टार्ट करने के बजाय संदिग्ध स्क्रीन या एरर की फ़ोटो सुरक्षित रखें।',
          en: 'Photograph any ransom notice or error message for IT documentation.',
        ),
        BilingualText(
          hi: 'किसी सुरक्षित फ़ोन या अन्य PC से सभी मुख्य ईमेल व बैंक पासवर्ड बदलें।',
          en: 'Change email, banking, and cloud passwords from a clean separate device.',
        ),
        BilingualText(
          hi: 'Microsoft Defender Offline Scan चलाएँ या स्वच्छ OS इंस्टॉल करें।',
          en: 'Run Defender Offline Scan or perform a clean OS reinstall if compromised.',
        ),
        BilingualText(
          hi: 'ऑफ़लाइन एक्सटर्नल हार्ड डिस्क या क्लाउड वर्ज़न हिस्ट्री से डेटा रिस्टोर करें।',
          en: 'Restore verified clean files from offline backups or cloud version history.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'मैलवेयर (Malware)', en: 'Malware'),
      definition: BilingualText(
        hi: 'किसी भी प्रकार का दुर्भावनापूर्ण सॉफ्टवेयर जैसे वायरस, वॉर्म, ट्रोजन या रैंसमवेयर।',
        en: 'Umbrella term for malicious software including viruses, worms, trojans, and ransomware.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रैंसमवेयर (Ransomware)', en: 'Ransomware'),
      definition: BilingualText(
        hi: 'वह हमला जो उपयोगकर्ता की फ़ाइलों को एन्क्रिप्ट करके खोलने के बदले फिरौती माँगता है।',
        en: 'Malware that encrypts victim files and demands payment for decryption.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'फ़ायरवॉल (Firewall)', en: 'Firewall'),
      definition: BilingualText(
        hi: 'नेटवर्क सुरक्षा प्रणाली जो नियमों के आधार पर ट्रैफ़िक को अनुमति देती या रोकती है।',
        en: 'Security filter monitoring and controlling inbound and outbound network traffic.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'क्वारंटीन (Quarantine)', en: 'Quarantine'),
      definition: BilingualText(
        hi: 'संदिग्ध या संक्रमित फ़ाइल को अलग सुरक्षित हिस्से में बंद करना ताकि वह चल न सके।',
        en: 'Isolating a detected malicious file so it cannot execute or spread.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'फ़िशिंग (Phishing)', en: 'Phishing'),
      definition: BilingualText(
        hi: 'नकली ईमेल या वेबसाइट के माध्यम से पासवर्ड और बैंक विवरण चुराने की ठगी।',
        en: 'Deceptive emails or fake websites crafted to steal login and financial details.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'एन्क्रिप्शन (Encryption)', en: 'Encryption'),
      definition: BilingualText(
        hi: 'सामान्य पठनीय डेटा को सुरक्षित कुंजी द्वारा अपठनीय गुप्त कोड में बदलना।',
        en: 'Converting readable plaintext into unreadable ciphertext protected by a key.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: '2FA / MFA', en: 'Two-Factor Authentication'),
      definition: BilingualText(
        hi: 'पासवर्ड के साथ OTP या Authenticator ऐप जैसी दूसरी सुरक्षा परत जोड़ना।',
        en: 'Requiring a second verification step (OTP or app token) beyond a password.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'रिस्टोर पॉइंट (Restore Point)', en: 'Restore Point'),
      definition: BilingualText(
        hi: 'Windows सिस्टम सेटिंग्स और ड्राइवर का पिछला सुरक्षित स्नैपशॉट।',
        en: 'A saved snapshot of Windows system files, drivers, and registry state.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'प्रमुख मैलवेयर प्रकारों की तुलना',
        en: 'Comparison of Major Malware Types',
      ),
      headers: [
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'फैलने का तरीका', en: 'How It Spreads'),
        BilingualText(hi: 'मुख्य प्रभाव', en: 'Primary Impact'),
      ],
      rows: [
        [
          BilingualText(hi: 'Virus', en: 'Virus'),
          BilingualText(hi: 'होस्ट फ़ाइल चलाने पर', en: 'Needs infected host file'),
          BilingualText(hi: 'फ़ाइलें खराब या सिस्टम क्रैश', en: 'Corrupts files and apps'),
        ],
        [
          BilingualText(hi: 'Worm', en: 'Worm'),
          BilingualText(hi: 'नेटवर्क पर स्वतः फैलता है', en: 'Self-replicates over network'),
          BilingualText(hi: 'बैंडविड्थ और सिस्टम धीमा करना', en: 'Consumes bandwidth & slows PCs'),
        ],
        [
          BilingualText(hi: 'Trojan Horse', en: 'Trojan Horse'),
          BilingualText(hi: 'उपयोगी सॉफ्टवेयर का भेष बदलकर', en: 'Disguised as legit app'),
          BilingualText(hi: 'बैकडोर खोलना, डेटा चोरी', en: 'Opens backdoor for attackers'),
        ],
        [
          BilingualText(hi: 'Ransomware', en: 'Ransomware'),
          BilingualText(hi: 'फ़िशिंग लिंक / कमजोर पोर्ट', en: 'Phishing links / open ports'),
          BilingualText(hi: 'फ़ाइलें लॉक कर फिरौती माँगना', en: 'Encrypts files for ransom'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Full, Incremental और Differential बैकअप की तुलना',
        en: 'Full vs Incremental vs Differential Backup',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'Full', en: 'Full'),
        BilingualText(hi: 'Incremental', en: 'Incremental'),
        BilingualText(hi: 'Differential', en: 'Differential'),
      ],
      rows: [
        [
          BilingualText(hi: 'क्या सेव होता है', en: 'What Is Copied'),
          BilingualText(hi: 'पूरा चयनित डेटा', en: 'All selected data'),
          BilingualText(hi: 'पिछले किसी भी बैकअप के बाद बदलाव', en: 'Changes since last backup'),
          BilingualText(hi: 'पिछले Full बैकअप के बाद बदलाव', en: 'Changes since last Full'),
        ],
        [
          BilingualText(hi: 'बैकअप समय', en: 'Backup Speed'),
          BilingualText(hi: 'सबसे धीमा', en: 'Slowest'),
          BilingualText(hi: 'सबसे तेज़', en: 'Fastest'),
          BilingualText(hi: 'मध्यम', en: 'Moderate'),
        ],
        [
          BilingualText(hi: 'स्टोरेज आवश्यकता', en: 'Storage Space'),
          BilingualText(hi: 'सबसे अधिक', en: 'Highest'),
          BilingualText(hi: 'सबसे कम', en: 'Lowest'),
          BilingualText(hi: 'मध्यम', en: 'Moderate'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: '3-2-1 बैकअप रणनीति का आरेख',
        en: 'The 3-2-1 Backup Strategy Architecture',
      ),
      ascii: '''         [ ORIGINAL DATA (Copy 1) ]
               Workstation SSD
                  /         \\
                 /           \\
  [ LOCAL BACKUP (Copy 2) ]  [ OFF-SITE CLOUD (Copy 3) ]
    External USB HDD           Google Drive / OneDrive
    (Different Media)          (Separate Location)''',
      caption: BilingualText(
        hi: '3 प्रतियाँ, 2 अलग माध्यम और 1 ऑफ़-साइट प्रति होने से हार्डवेयर खराबी, चोरी व आपदा में भी डेटा सुरक्षित रहता है।',
        en: 'Keeping 3 copies across 2 media types with 1 off-site guarantees recovery against drive failure, theft, or disaster.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'सुरक्षा परतों का मॉडल (Defense in Depth)',
        en: 'Defense-in-Depth Layered Security Model',
      ),
      ascii: '''[ Internet ] -> [ Firewall ] -> [ Antivirus / Defender ]
                                          |
[ 3-2-1 Backup ] <- [ Encryption ] <- [ Strong Password + 2FA ]''',
      caption: BilingualText(
        hi: 'कई सुरक्षा परतें होने से यदि एक परत विफल हो जाए तब भी डेटा अगली परत से सुरक्षित रहता है।',
        en: 'Layered defenses ensure that if one control is bypassed, subsequent layers still safeguard your data.',
      ),
    ),
  ],
  shortcuts: [
    'Windows + L : कार्य छोड़ते ही कंप्यूटर स्क्रीन तुरंत लॉक करें (Lock Workstation)',
    'Windows + I → Privacy & security → Windows Security : Defender सुरक्षा डैशबोर्ड खोलें',
    'Ctrl + Shift + N : Chrome/Edge में नया Incognito/InPrivate सुरक्षित टैब खोलें',
    'Ctrl + Shift + Esc : संदिग्ध भारी प्रोसेस जाँचने के लिए Task Manager खोलें',
    'Windows + R → sysdm.cpl : System Properties और System Restore विंडो सीधे खोलें',
    'Windows + R → firewall.cpl : Windows Defender Firewall सेटिंग्स सीधे खोलें',
    'Windows + R → mrt : Microsoft Windows Malicious Software Removal Tool चलाएँ',
    'Ctrl + Shift + Delete : ब्राउज़र का कैश, कुकीज़ और ब्राउज़िंग इतिहास साफ़ करें',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'साइबर सुरक्षा के तीन मुख्य स्तंभ हैं: Confidentiality, Integrity और Availability (CIA)।',
      en: 'Security protects Confidentiality, Integrity, and Availability (the CIA Triad).',
    ),
    BilingualText(
      hi: 'मैलवेयर में वायरस, वॉर्म, ट्रोजन, स्पाइवेयर और रैंसमवेयर शामिल हैं; प्रत्येक का व्यवहार अलग होता है।',
      en: 'Viruses, worms, trojans, spyware, and ransomware each attack and spread differently.',
    ),
    BilingualText(
      hi: 'फ़िशिंग और विशिंग तकनीक मनुष्य की सावधानी की कमी का फ़ायदा उठाकर OTP व पासवर्ड चुराती हैं।',
      en: 'Phishing and vishing exploit human trust rather than software flaws to steal credentials.',
    ),
    BilingualText(
      hi: 'फ़ायरवॉल ट्रैफ़िक फ़िल्टर करता है और Windows Defender नियमित स्कैन व रैंसमवेयर सुरक्षा देता है।',
      en: 'Firewalls filter network traffic; Windows Defender scans and blocks active malware.',
    ),
    BilingualText(
      hi: '12+ अक्षर वाले मज़बूत पासवर्ड और 2FA खाता हैक होने के जोखिम को लगभग समाप्त कर देते हैं।',
      en: '12+ character unique passwords paired with 2FA drastically reduce account takeover risk.',
    ),
    BilingualText(
      hi: 'एन्क्रिप्शन (जैसे BitLocker) चोरी हुए ड्राइव के डेटा को अपठनीय और सुरक्षित रखता है।',
      en: 'Encryption like BitLocker renders stolen drives unreadable without the key.',
    ),
    BilingualText(
      hi: '3-2-1 बैकअप नियम डेटा की स्थायी क्षति के विरुद्ध सबसे विश्वसनीय बीमा है।',
      en: 'The 3-2-1 backup strategy provides reliable recovery against catastrophic loss.',
    ),
    BilingualText(
      hi: 'System Restore OS सेटिंग्स लौटाता है जबकि निजी फ़ाइलें File History या बैकअप से सुरक्षित होती हैं।',
      en: 'System Restore rolls back OS state, while File History protects personal documents.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_8_p1',
      title: BilingualText(
        hi: 'Windows Security, Firewall और Quick Scan की संपूर्ण जाँच',
        en: 'Configuring Windows Security, Firewall & Running a Quick Scan',
      ),
      objective: BilingualText(
        hi: 'Windows Defender की रियल-टाइम सुरक्षा, वायरस अपडेट, फ़ायरवॉल स्थिति की जाँच करना और सुरक्षा स्कैन पूरा करना।',
        en: 'Verify Windows Defender real-time protection, signature updates, firewall profiles, and perform a malware scan.',
      ),
      toolName: 'Windows Security / Microsoft Defender',
      duration: '20 Minutes',
      steps: [
        BilingualText(
          hi: 'Start मेनू में "Windows Security" खोजकर डैशबोर्ड खोलें और सभी हरे टिक चिह्न जाँचें।',
          en: 'Open "Windows Security" from the Start menu and inspect all status cards for green checkmarks.',
        ),
        BilingualText(
          hi: 'Virus & threat protection में जाकर "Check for updates" पर क्लिक कर नए वायरस डेफ़िनिशन डाउनलोड करें।',
          en: 'Navigate to Virus & threat protection and click "Check for updates" under Protection updates.',
        ),
        BilingualText(
          hi: 'वापस आकर "Quick scan" बटन दबाएँ और स्कैन परिणाम (0 threats found) दर्ज करें।',
          en: 'Return to Current threats, run a "Quick scan", and record the duration and result.',
        ),
        BilingualText(
          hi: 'Manage settings में जाँचें कि Real-time protection और Cloud-delivered protection चालू हैं।',
          en: 'Under Manage settings, confirm Real-time protection and Cloud-delivered protection are ON.',
        ),
        BilingualText(
          hi: 'Firewall & network protection खोलें और पुष्टि करें कि Domain, Private और Public तीनों फ़ायरवॉल सक्रिय हैं।',
          en: 'Open Firewall & network protection and verify Domain, Private, and Public profiles are Active.',
        ),
        BilingualText(
          hi: 'Ransomware protection → Controlled folder access विकल्प की स्थिति का अवलोकन करें।',
          en: 'Review Ransomware protection and note the status of Controlled folder access.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'अपडेटेड वायरस डेफ़िनिशन, सभी सक्रिय फ़ायरवॉल प्रोफ़ाइल और स्वच्छ Quick Scan रिपोर्ट।',
        en: 'Up-to-date threat definitions, active firewall across all profiles, and a verified clean Quick Scan report.',
      ),
    ),
    PracticalTask(
      id: 'dca_8_p2',
      title: BilingualText(
        hi: 'System Restore Point बनाना और पासवर्ड-सुरक्षित बैकअप तैयार करना',
        en: 'Creating a System Restore Point & Password-Protected Archive',
      ),
      objective: BilingualText(
        hi: 'OS सुरक्षा के लिए मैनुअल Restore Point बनाना और महत्वपूर्ण अभ्यास फ़ाइलों का सुरक्षित एन्क्रिप्टेड बैकअप सहेजना।',
        en: 'Create a manual Windows Restore Point and archive important files with AES password protection.',
      ),
      toolName: 'Windows System Protection & 7-Zip',
      duration: '25 Minutes',
      steps: [
        BilingualText(
          hi: 'Windows + R दबाएँ, `sysdm.cpl` लिखें और Enter दबाकर System Properties खोलें।',
          en: 'Press Windows + R, type `sysdm.cpl`, and press Enter to open System Properties.',
        ),
        BilingualText(
          hi: 'System Protection टैब पर क्लिक करें और जाँचें कि C: ड्राइव के सामने "On" लिखा है।',
          en: 'Switch to the System Protection tab and verify Protection is "On" for drive C:.',
        ),
        BilingualText(
          hi: 'Create बटन पर क्लिक करें, नाम `DCA_Lab_Safe_Point` दें और निर्माण पूर्ण होने दें।',
          en: 'Click Create, enter the name `DCA_Lab_Safe_Point`, and wait for completion confirmation.',
        ),
        BilingualText(
          hi: 'Documents में एक फ़ोल्डर `Backup_Demo` बनाकर उसमें दो सैंपल Word/Excel फ़ाइलें रखें।',
          en: 'Create a folder `Backup_Demo` inside Documents containing two sample office files.',
        ),
        BilingualText(
          hi: 'फ़ोल्डर पर राइट-क्लिक करें → 7-Zip → Add to archive, फ़ॉर्मैट `7z` चुनें और एक मज़बूत 12+ अक्षर का पासवर्ड व "Encrypt file names" सेट करें।',
          en: 'Right-click the folder → 7-Zip → Add to archive, select `7z`, enter a strong 12+ char password, and enable "Encrypt file names".',
        ),
        BilingualText(
          hi: 'बने हुए `.7z` आर्काइव की एक प्रति क्लाउड ड्राइव या USB में कॉपी कर 3-2-1 नियम का अभ्यास करें।',
          en: 'Copy the resulting encrypted `.7z` archive to a USB drive or cloud folder following the 3-2-1 rule.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सफलतापूर्वक निर्मित System Restore Point और पासवर्ड-एन्क्रिप्टेड `.7z` ऑफ़-साइट बैकअप फ़ाइल।',
        en: 'A verified System Restore Point and an AES-encrypted `.7z` backup copied to secondary storage.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'आपको एक SMS मिला जिसमें लिखा है कि "बिजली कनेक्शन आज रात कट जाएगा, तुरंत दिए गए नंबर पर कॉल करें"। आप इसे कैसे जाँचेंगे?',
        en: 'You receive an SMS stating "Electricity will be cut tonight; call this number immediately." How should you handle it?',
      ),
      answer: BilingualText(
        hi: 'यह स्पष्ट Smishing/फ़िशिंग ठगी है। दिए गए नंबर या लिंक पर कभी क्लिक या कॉल न करें। आधिकारिक बिजली बोर्ड की वेबसाइट या बिजली बिल पर छपे टोल-फ़्री नंबर से ही स्थिति की पुष्टि करें और ठगी वाले संदेश की रिपोर्ट कर ब्लॉक कर दें।',
        en: 'This is a classic smishing scam. Never click the link or call the number inside the message. Verify billing status strictly via the official utility website or the customer-care number printed on your bill, then block and report the sender.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि Windows अपडेट के बाद सिस्टम बार-बार क्रैश हो रहा हो पर आपकी व्यक्तिगत फ़ाइलें सुरक्षित रखनी हों, तो आप कौन-सा टूल प्रयोग करेंगे?',
        en: 'If Windows crashes repeatedly after an update but you must keep personal documents safe, which tool should you use?',
      ),
      answer: BilingualText(
        hi: 'System Restore का उपयोग करेंगे। यह Windows रजिस्ट्री, सिस्टम फ़ाइलों और हाल ही में इंस्टॉल ड्राइवरों को पिछले सुरक्षित Restore Point पर लौटा देता है, जबकि Documents, Pictures और Desktop पर सहेजी गई निजी फ़ाइलों को बिल्कुल प्रभावित नहीं करता।',
        en: 'Use System Restore. It reverts Windows system files, registry entries, and recent drivers back to a prior healthy Restore Point without deleting personal documents, photos, or desktop files.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक छोटे स्कूल के 500 छात्रों के रिकॉर्ड के लिए 3-2-1 बैकअप योजना कैसे तैयार करेंगे?',
        en: 'Design a practical 3-2-1 backup plan for a school storing 500 student records.',
      ),
      answer: BilingualText(
        hi: '(1) पहली प्रति स्कूल के मुख्य कंप्यूटर की हार्ड डिस्क/SSD पर रहेगी। (2) दूसरी प्रति हर शुक्रवार को एक अलग एक्सटर्नल USB हार्ड डिस्क पर एन्क्रिप्टेड रूप में सेव की जाएगी। (3) तीसरी प्रति संस्था के सुरक्षित Google Drive/OneDrive क्लाउड खाते पर स्वचालित रूप से सिंक होगी ताकि चोरी या आग में भी डेटा बच सके।',
        en: '(1) Copy 1 stays on the office PC\'s internal SSD. (2) Copy 2 is saved weekly as an encrypted archive onto an external USB hard drive kept locked in a cabinet. (3) Copy 3 syncs automatically to an institutional Google Drive or OneDrive account off-site.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_8_q1',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'साइबर सुरक्षा में CIA ट्रायड का \'C\' किस शब्द के लिए प्रयुक्त होता है?',
        en: 'In the cybersecurity CIA Triad, what does \'C\' stand for?',
      ),
      options: [
        BilingualText(hi: 'Compression', en: 'Compression'),
        BilingualText(hi: 'Confidentiality', en: 'Confidentiality'),
        BilingualText(hi: 'Connectivity', en: 'Connectivity'),
        BilingualText(hi: 'Compilation', en: 'Compilation'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'CIA का अर्थ Confidentiality (गोपनीयता), Integrity (अखंडता) और Availability (उपलब्धता) है।',
        en: 'CIA stands for Confidentiality, Integrity, and Availability.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q2',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा मैलवेयर बिना उपयोगकर्ता की किसी क्रिया के नेटवर्क पर स्वतः फैल जाता है?',
        en: 'Which malware self-replicates across networks automatically without user interaction?',
      ),
      options: [
        BilingualText(hi: 'Worm', en: 'Worm'),
        BilingualText(hi: 'Adware', en: 'Adware'),
        BilingualText(hi: 'Screen Saver', en: 'Screen Saver'),
        BilingualText(hi: 'Macro', en: 'Macro'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Worm को फैलने के लिए किसी होस्ट फ़ाइल की ज़रूरत नहीं होती; यह नेटवर्क कमज़ोरियों से स्वतः फैलता है।',
        en: 'A worm propagates independently across networks exploiting security vulnerabilities.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q3',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा हमलावर प्रोग्राम आपकी फ़ाइलों को एन्क्रिप्ट (लॉक) करके पैसे/फिरौती माँगता है?',
        en: 'Which type of malware encrypts a victim\'s files and demands payment to unlock them?',
      ),
      options: [
        BilingualText(hi: 'Keylogger', en: 'Keylogger'),
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Ransomware', en: 'Ransomware'),
        BilingualText(hi: 'Spyware', en: 'Spyware'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Ransomware डेटा को अपठनीय बनाकर डिक्रिप्शन कुंजी के बदले फिरौती माँगता है।',
        en: 'Ransomware locks user data via encryption and extorts payment for recovery.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q4',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक उपयोगी सॉफ्टवेयर का रूप धारण करके सिस्टम में प्रवेश करने वाला मैलवेयर क्या कहलाता है?',
        en: 'What is malware disguised as a legitimate or useful program called?',
      ),
      options: [
        BilingualText(hi: 'Worm', en: 'Worm'),
        BilingualText(hi: 'Trojan Horse', en: 'Trojan Horse'),
        BilingualText(hi: 'BitLocker', en: 'BitLocker'),
        BilingualText(hi: 'Backup', en: 'Backup'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Trojan Horse वास्तविक सॉफ्टवेयर जैसा दिखता है पर गुप्त रूप से हानिकारक कार्य करता है।',
        en: 'A Trojan Horse hides malicious payloads inside seemingly benign applications.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q5',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'उपयोगकर्ता द्वारा कीबोर्ड पर दबाए गए प्रत्येक बटन (पासवर्ड सहित) को चुपके से रिकॉर्ड करने वाला प्रोग्राम है:',
        en: 'A covert program that records every keystroke typed on the keyboard is called a:',
      ),
      options: [
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Disk Cleanup', en: 'Disk Cleanup'),
        BilingualText(hi: 'Defragmenter', en: 'Defragmenter'),
        BilingualText(hi: 'Keylogger', en: 'Keylogger'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Keylogger एक स्पाइवेयर है जो पासवर्ड, पिन व निजी संदेश चोरी करने के लिए की-स्ट्रोक सहेजता है।',
        en: 'Keyloggers capture keystrokes stealthily to steal passwords and confidential text.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q6',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'नकली बैंक ईमेल द्वारा पासवर्ड व कार्ड जानकारी चुराने की तकनीक क्या कहलाती है?',
        en: 'Stealing passwords or bank data through forged emails is known as:',
      ),
      options: [
        BilingualText(hi: 'Phishing', en: 'Phishing'),
        BilingualText(hi: 'Archiving', en: 'Archiving'),
        BilingualText(hi: 'Rendering', en: 'Rendering'),
        BilingualText(hi: 'Formatting', en: 'Formatting'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Phishing में हमलावर भरोसेमंद संस्थान का रूप धरकर नकली लिंक पर विवरण भरवाते हैं।',
        en: 'Phishing impersonates trusted entities via email to harvest sensitive credentials.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q7',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कंप्यूटर नेटवर्क में आने-जाने वाले ट्रैफ़िक की नियमों के आधार पर निगरानी कौन करता है?',
        en: 'Which security component monitors and filters incoming and outgoing network traffic?',
      ),
      options: [
        BilingualText(hi: 'Notepad', en: 'Notepad'),
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Scanner', en: 'Scanner'),
        BilingualText(hi: 'Clipboard', en: 'Clipboard'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'फ़ायरवॉल अनधिकृत पोर्ट और संदिग्ध कनेक्शन को रोककर सुरक्षा प्रदान करता है।',
        en: 'A Firewall enforces traffic rules to block unauthorized network access.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q8',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows 10/11 में पहले से अंतर्निर्मित एंटीवायरस का नाम क्या है?',
        en: 'What is the name of the built-in antivirus included with Windows 10 and 11?',
      ),
      options: [
        BilingualText(hi: 'Microsoft Paint', en: 'Microsoft Paint'),
        BilingualText(hi: 'Microsoft WordPad', en: 'Microsoft WordPad'),
        BilingualText(hi: 'Microsoft Defender', en: 'Microsoft Defender'),
        BilingualText(hi: 'Microsoft Access', en: 'Microsoft Access'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Microsoft Defender (पूर्व नाम Windows Defender) निःशुल्क रियल-टाइम सुरक्षा प्रदान करता है।',
        en: 'Microsoft Defender Antivirus ships built into Windows 10/11 at no extra cost.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q9',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एंटीवायरस द्वारा किसी संक्रमित फ़ाइल को अलग सुरक्षित डिब्बे में बंद करने को क्या कहते हैं?',
        en: 'Isolating a suspected malicious file so it cannot run or spread is called:',
      ),
      options: [
        BilingualText(hi: 'Defragmentation', en: 'Defragmentation'),
        BilingualText(hi: 'Quarantine', en: 'Quarantine'),
        BilingualText(hi: 'Encryption', en: 'Encryption'),
        BilingualText(hi: 'Partitioning', en: 'Partitioning'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Quarantine में फ़ाइल चल नहीं सकती और उपयोगकर्ता या एंटीवायरस उसे सुरक्षित जांच/हटा सकता है।',
        en: 'Quarantine walls off infected files so they remain harmless until deleted or reviewed.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q10',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा पासवर्ड सबसे अधिक मज़बूत है?',
        en: 'Which of the following is the strongest password?',
      ),
      options: [
        BilingualText(hi: '12345678', en: '12345678'),
        BilingualText(hi: 'rohan1998', en: 'rohan1998'),
        BilingualText(hi: 'Password@1', en: 'Password@1'),
        BilingualText(hi: 'K9#mP2!vQ8&xR', en: 'K9#mP2!vQ8&xR'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: '12+ अक्षर, बड़े-छोटे अक्षर, अंक और विशेष चिह्नों का अनियमित संयोजन सबसे सुरक्षित है।',
        en: 'A random 12+ character mix of uppercase, lowercase, digits, and symbols resists cracking best.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q11',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows में संपूर्ण हार्ड ड्राइव को एन्क्रिप्ट करने वाला अंतर्निर्मित टूल कौन-सा है?',
        en: 'Which built-in Windows feature encrypts entire hard drives and USB drives?',
      ),
      options: [
        BilingualText(hi: 'BitLocker', en: 'BitLocker'),
        BilingualText(hi: 'Snipping Tool', en: 'Snipping Tool'),
        BilingualText(hi: 'Sticky Notes', en: 'Sticky Notes'),
        BilingualText(hi: 'Narrator', en: 'Narrator'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'BitLocker ड्राइव एन्क्रिप्शन चोरी या खोए लैपटॉप का डेटा अनधिकृत पहुँच से बचाता है।',
        en: 'BitLocker Drive Encryption protects entire volumes against unauthorized offline access.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q12',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '3-2-1 बैकअप नियम में \'1\' का क्या अर्थ है?',
        en: 'In the 3-2-1 backup rule, what does the \'1\' represent?',
      ),
      options: [
        BilingualText(hi: '1 दिन में 1 फ़ाइल', en: '1 file per day'),
        BilingualText(hi: 'केवल 1 पासवर्ड', en: '1 single password'),
        BilingualText(hi: '1 प्रति ऑफ़-साइट या क्लाउड पर', en: '1 copy stored off-site / cloud'),
        BilingualText(hi: 'केवल 1 पेन ड्राइव', en: '1 USB drive only'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '3-2-1 नियम: 3 कुल प्रतियाँ, 2 अलग मीडिया प्रकार और 1 प्रति ऑफ़-साइट (अलग स्थान/क्लाउड)।',
        en: '3-2-1 means 3 total copies, 2 distinct media types, and 1 copy stored off-site.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q13',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'केवल पिछले बैकअप के बाद बदली गई फ़ाइलों को सहेजने वाला बैकअप क्या कहलाता है?',
        en: 'Which backup saves only files modified since the immediately preceding backup?',
      ),
      options: [
        BilingualText(hi: 'Full Backup', en: 'Full Backup'),
        BilingualText(hi: 'Incremental Backup', en: 'Incremental Backup'),
        BilingualText(hi: 'Factory Reset', en: 'Factory Reset'),
        BilingualText(hi: 'Format Backup', en: 'Format Backup'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Incremental बैकअप कम समय और कम स्टोरेज में अद्यतन बदलाव सुरक्षित करता है।',
        en: 'Incremental backups capture only new changes since the previous backup run.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q14',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सीट से उठते समय Windows कंप्यूटर को तुरंत लॉक करने की शॉर्टकट कुंजी क्या है?',
        en: 'Which shortcut immediately locks a Windows desktop session?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
        BilingualText(hi: 'Alt + L', en: 'Alt + L'),
        BilingualText(hi: 'Windows + D', en: 'Windows + D'),
        BilingualText(hi: 'Windows + L', en: 'Windows + L'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Windows + L दबाते ही स्क्रीन लॉक हो जाती है और दोबारा खुलने के लिए पासवर्ड/पिन चाहिए।',
        en: 'Windows + L instantly locks the screen until valid credentials are re-entered.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q15',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सार्वजनिक कंप्यूटर पर ब्राउज़िंग हिस्ट्री व लॉगिन सेव न हो इसके लिए कौन-सा मोड उपयोग करें?',
        en: 'Which browser mode prevents saving history, cookies, and form data locally on shared PCs?',
      ),
      options: [
        BilingualText(hi: 'Incognito / InPrivate मोड', en: 'Incognito / InPrivate mode'),
        BilingualText(hi: 'Full Screen मोड', en: 'Full Screen mode'),
        BilingualText(hi: 'Reading मोड', en: 'Reading mode'),
        BilingualText(hi: 'Print Preview मोड', en: 'Print Preview mode'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Incognito/InPrivate विंडो बंद करते ही लोकल सत्र कुकीज़ और हिस्ट्री मिट जाती है।',
        en: 'Private browsing deletes local cookies and history as soon as the window closes.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q16',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सिस्टम में गहराई से छुपकर एंटीवायरस की नज़र से बचने वाला मैलवेयर क्या कहलाता है?',
        en: 'Which malware hides deep within the OS to conceal itself from antivirus tools?',
      ),
      options: [
        BilingualText(hi: 'Adware', en: 'Adware'),
        BilingualText(hi: 'Rootkit', en: 'Rootkit'),
        BilingualText(hi: 'Cookie', en: 'Cookie'),
        BilingualText(hi: 'Clipart', en: 'Clipart'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Rootkit कर्नेल या सिस्टम स्तर पर छुपता है; इसे हटाने के लिए Offline Scan उपयुक्त होता है।',
        en: 'Rootkits operate stealthily at OS level and often require offline scans or clean reinstalls.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q17',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'फ़ोन कॉल द्वारा बैंक अधिकारी बनकर OTP पूछने की ठगी क्या कहलाती है?',
        en: 'Fraudulent voice phone calls tricking victims into sharing OTPs are known as:',
      ),
      options: [
        BilingualText(hi: 'Formatting', en: 'Formatting'),
        BilingualText(hi: 'Backup', en: 'Backup'),
        BilingualText(hi: 'Vishing', en: 'Vishing'),
        BilingualText(hi: 'Syncing', en: 'Syncing'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Voice Phishing को संक्षेप में Vishing और SMS Phishing को Smishing कहते हैं।',
        en: 'Vishing stands for voice phishing over phone calls; SMS scams are called smishing.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q18',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सुरक्षित वेब ब्राउज़िंग के लिए एड्रेस बार में कौन-सा चिह्न और प्रोटोकॉल दिखना चाहिए?',
        en: 'Which indicator should appear in the address bar before entering passwords on a website?',
      ),
      options: [
        BilingualText(hi: 'ftp:// और लाल क्रॉस', en: 'ftp:// and red cross'),
        BilingualText(hi: 'https:// और पैडलॉक चिह्न', en: 'https:// and padlock icon'),
        BilingualText(hi: 'http:// केवल', en: 'http:// only'),
        BilingualText(hi: 'file:// पाथ', en: 'file:// path'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`https://` व पैडलॉक एन्क्रिप्टेड कनेक्शन की पुष्टि करते हैं।',
        en: '`https://` with the padlock verifies TLS-encrypted communication with the server.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q19',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कंप्यूटर में रैंसमवेयर के लक्षण दिखने पर सबसे पहला कदम क्या होना चाहिए?',
        en: 'What is the very first action to take if ransomware symptoms appear on an office PC?',
      ),
      options: [
        BilingualText(hi: 'तुरंत इंटरनेट व LAN से अलग करें', en: 'Disconnect from Wi-Fi and LAN immediately'),
        BilingualText(hi: 'तुरंत फिरौती का भुगतान करें', en: 'Pay the ransom immediately'),
        BilingualText(hi: 'सभी सहकर्मियों को फ़ाइल ईमेल करें', en: 'Email the affected files to colleagues'),
        BilingualText(hi: 'एंटीवायरस को बंद कर दें', en: 'Disable antivirus protection'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'नेटवर्क से तुरंत काटने से रैंसमवेयर साझा नेटवर्क फ़ोल्डरों व अन्य PC पर नहीं फैल पाता।',
        en: 'Isolating the machine stops ransomware from encrypting shared network drives or other PCs.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_q20',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ब्राउज़र पर आने वाला "Your PC has 14 viruses! Click here to fix" पॉप-अप प्रायः क्या होता है?',
        en: 'A sudden browser pop-up claiming "Your PC has 14 viruses! Click here" is usually:',
      ),
      options: [
        BilingualText(hi: 'आधिकारिक Microsoft अपडेट', en: 'Official Microsoft update'),
        BilingualText(hi: 'BIOS चेतावनी', en: 'BIOS diagnostic alert'),
        BilingualText(hi: 'नकली डराने वाला विज्ञापन (Scareware)', en: 'Fake scareware scam'),
        BilingualText(hi: 'सिस्टम रिस्टोर पॉइंट', en: 'System Restore prompt'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'वेब पेज आपके कंप्यूटर की हार्ड डिस्क स्कैन नहीं कर सकता; ऐसे पॉप-अप बंद कर दें।',
        en: 'Random web pages cannot scan your hard drive; close scareware pop-ups without clicking.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_8_fb1',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सामान्य पठनीय टेक्स्ट को गुप्त अपठनीय कोड में बदलने की प्रक्रिया ______ कहलाती है।',
        en: 'The process of converting readable plaintext into unreadable secret code is ______.',
      ),
      acceptedAnswers: ['encryption'],
      explanation: BilingualText(
        hi: 'Encryption डेटा की गोपनीयता बचाता है और सही कुंजी से ही Decryption होता है।',
        en: 'Encryption protects confidentiality by scrambling data into ciphertext.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb2',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'SMS संदेशों द्वारा की जाने वाली फ़िशिंग ठगी को ______ कहते हैं।',
        en: 'Phishing fraud conducted via SMS text messages is called ______.',
      ),
      acceptedAnswers: ['smishing'],
      explanation: BilingualText(
        hi: 'SMS + Phishing से मिलकर Smishing शब्द बना है।',
        en: 'Smishing combines SMS and phishing to lure users into clicking fake links.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb3',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सुरक्षा के 3-2-1 नियम में डेटा की कम से कम ______ कुल प्रतियाँ रखी जाती हैं।',
        en: 'In the 3-2-1 backup strategy, you maintain at least ______ total copies of data.',
      ),
      acceptedAnswers: ['3', 'three'],
      explanation: BilingualText(
        hi: '1 मूल प्रति और कम से कम 2 बैकअप प्रतियाँ मिलाकर 3 प्रतियाँ रखी जाती हैं।',
        en: 'Keep 3 copies total: the primary working file plus 2 backups.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb4',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'CIA ट्रायड में \'I\' का पूर्ण रूप ______ है।',
        en: 'In the CIA Triad, the letter \'I\' stands for ______.',
      ),
      acceptedAnswers: ['integrity'],
      explanation: BilingualText(
        hi: 'Integrity सुनिश्चित करती है कि डेटा बिना अनुमति के बदला या नष्ट न हो।',
        en: 'Integrity ensures data remains accurate and untampered.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb5',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ब्राउज़र में अनचाहे पॉप-अप विज्ञापन दिखाने वाला मैलवेयर ______ कहलाता है।',
        en: 'Malicious software that bombards users with unwanted pop-up ads is called ______.',
      ),
      acceptedAnswers: ['adware'],
      explanation: BilingualText(
        hi: 'Adware विज्ञापन दिखाकर सिस्टम संसाधन घटाता है और ब्राउज़िंग ट्रैक करता है।',
        en: 'Adware injects aggressive ads and slows down browser performance.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb6',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'पासवर्ड के अतिरिक्त OTP या ऐप कोड से दूसरी बार सत्यापन करना ______ कहलाता है।',
        en: 'Adding a second verification layer like an OTP or app code after a password is called ______.',
      ),
      acceptedAnswers: ['2fa', 'mfa', 'two-factor authentication', 'multi-factor authentication'],
      explanation: BilingualText(
        hi: '2FA/MFA चोरी हुए पासवर्ड के बावजूद खाते की रक्षा करता है।',
        en: 'Two-Factor Authentication (2FA/MFA) blocks logins missing the second proof.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb7',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows में पिछली सुरक्षित सिस्टम सेटिंग स्थिति पर लौटने की सुविधा ______ कहलाती है।',
        en: 'The Windows feature that reverts system files and drivers to an earlier healthy state is ______.',
      ),
      acceptedAnswers: ['system restore'],
      explanation: BilingualText(
        hi: 'System Restore निजी दस्तावेज़ हटाए बिना OS को पिछले Restore Point पर लाता है।',
        en: 'System Restore rolls back Windows settings while keeping personal files intact.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb8',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows फ़ायरवॉल सेटिंग्स सीधे खोलने का Run कमांड ______ है।',
        en: 'The Windows Run command that directly opens Firewall settings is ______.',
      ),
      acceptedAnswers: ['firewall.cpl'],
      explanation: BilingualText(
        hi: 'Windows + R में `firewall.cpl` लिखने पर सीधे फ़ायरवॉल कंट्रोल पैनल खुलता है।',
        en: 'Typing `firewall.cpl` in Run launches Windows Defender Firewall directly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb9',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कम से कम 12 अक्षरों के सुरक्षित पासवर्ड के लिए केवल अंक के बजाय अक्षर, अंक व ______ मिलाने चाहिए।',
        en: 'Strong passwords mix uppercase, lowercase, numbers, and special ______.',
      ),
      acceptedAnswers: ['symbols', 'characters', 'special characters'],
      explanation: BilingualText(
        hi: 'विशेष चिह्न जैसे `@`, `#`, `!`, `%` पासवर्ड की जटिलता बहुत बढ़ा देते हैं।',
        en: 'Special symbols such as `@`, `#`, `!`, and `%` drastically increase entropy.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_fb10',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows में अचानक बिजली जाने पर डेटा बचाने के लिए ______ का प्रयोग आवश्यक है।',
        en: 'To prevent sudden power-cut data corruption on desktop PCs, connect a ______.',
      ),
      acceptedAnswers: ['ups'],
      explanation: BilingualText(
        hi: 'UPS (Uninterruptible Power Supply) बिजली जाने पर फ़ाइल सेव करने का बैकअप समय देता है।',
        en: 'A UPS gives temporary battery power so open files can be saved safely.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_8_tf1',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'System Restore चलाने से आपके Documents और Pictures फ़ोल्डर की निजी फ़ाइलें हट जाती हैं।',
        en: 'Running Windows System Restore deletes personal files inside Documents and Pictures.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। System Restore केवल OS सिस्टम फ़ाइलें, ड्राइवर और रजिस्ट्री लौटाता है; निजी दस्तावेज़ सुरक्षित रहते हैं।',
        en: 'False. System Restore affects only system files, drivers, and registry—not personal documents.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf2',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ही कंप्यूटर पर दो अलग-अलग रियल-टाइम एंटीवायरस चलाना सुरक्षा बढ़ाता है और सलाह दी जाती है।',
        en: 'Installing two separate real-time antivirus engines together is recommended for double protection.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। वे एक-दूसरे से टकरा सकते हैं और कंप्यूटर को अत्यधिक धीमा कर देते हैं।',
        en: 'False. Two active antivirus engines conflict with each other and severely slow down Windows.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf3',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एंटीवायरस का वायरस डेफ़िनिशन डेटाबेस नियमित रूप से अपडेट होना आवश्यक है।',
        en: 'Updating antivirus virus definitions regularly is essential to catch new threats.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। रोज़ नए मैलवेयर बनते हैं जिनकी पहचान के लिए अपडेटेड सिग्नेचर चाहिए।',
        en: 'True. Fresh signatures allow detection of newly emerging malware variants.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf4',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'रैंसमवेयर हमले में फ़ाइलें वापस पाने के लिए फिरौती देना सबसे सुरक्षित उपाय है।',
        en: 'Paying the ransom is the safest guaranteed way to recover files from ransomware.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। भुगतान के बाद भी डेटा वापस मिलने की कोई गारंटी नहीं होती; ऑफ़लाइन बैकअप ही सही हल है।',
        en: 'False. Paying encourages criminals and never guarantees decryption; restore from clean backups.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf5',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'सार्वजनिक Wi-Fi का उपयोग करते समय Windows नेटवर्क प्रोफ़ाइल को "Public" रखना सुरक्षित होता है।',
        en: 'When connecting to café or airport Wi-Fi, setting the network profile to "Public" is safer.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। Public मोड अन्य अजनबी उपकरणों को आपका कंप्यूटर देखने व शेयरिंग एक्सेस करने से रोकता है।',
        en: 'True. Public mode disables network discovery and hides your PC from strangers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf6',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'बैंक ग्राहक सेवा प्रतिनिधि सत्यापन के लिए आपका ATM PIN या OTP माँग सकते हैं।',
        en: 'Legitimate bank support staff may ask for your ATM PIN or OTP to verify identity.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। कोई भी असली बैंक कभी OTP या PIN नहीं माँगता।',
        en: 'False. Genuine banks never request OTPs, PINs, or account passwords.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf7',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'BitLocker एन्क्रिप्टेड लैपटॉप के चोरी होने पर भी बिना कुंजी के डेटा पढ़ना लगभग असंभव होता है।',
        en: 'Data on a BitLocker-encrypted laptop remains unreadable without the key even if stolen.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। हार्ड डिस्क निकालकर किसी दूसरे PC में लगाने पर भी एन्क्रिप्टेड डेटा नहीं खुलता।',
        en: 'True. Removing the drive and attaching it to another PC still cannot bypass encryption.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf8',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Incognito मोड में ब्राउज़िंग करने से आपका ISP और कंपनी का राउटर विज़िट की गई वेबसाइट नहीं देख सकते।',
        en: 'Using Incognito mode hides your browsing traffic completely from your ISP and office router.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Incognito केवल आपके लोकल कंप्यूटर पर हिस्ट्री व कुकीज़ सेव होने से रोकता है।',
        en: 'False. Incognito stops local history storage only; ISPs and network admins can still log domains.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf9',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अज्ञात USB पेन ड्राइव को खोलने से पहले एंटीवायरस से स्कैन करना एक सुरक्षित अभ्यास है।',
        en: 'Scanning an unfamiliar USB drive with antivirus before opening its files is good practice.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। इससे ऑटो-रन या शॉर्टकट वायरस के फैलने से बचाव होता है।',
        en: 'True. Pre-scanning catches infected executables and shortcut worms early.',
      ),
    ),
    ExamQuestion(
      id: 'dca_8_tf10',
      courseId: 'dca',
      chapterId: 'dca_8',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Incremental बैकअप की तुलना में Full बैकअप हर बार कम समय और कम स्टोरेज लेता है।',
        en: 'A Full Backup takes less time and storage space than an Incremental Backup.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Incremental बैकअप केवल बदली फ़ाइलें सहेजता है, इसलिए वह तेज़ और छोटा होता है।',
        en: 'False. Incremental backups copy only changed files, so they are faster and smaller.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर सुरक्षा में CIA ट्रायड का अर्थ स्पष्ट कीजिए।',
        en: 'Explain the CIA Triad in computer security.',
      ),
      answer: BilingualText(
        hi: 'Confidentiality (गोपनीयता: डेटा केवल अधिकृत लोग देखें), Integrity (अखंडता: डेटा बिना अनुमति न बदले) और Availability (उपलब्धता: ज़रूरत पर सिस्टम उपलब्ध रहे)।',
        en: 'Confidentiality (authorized access only), Integrity (accurate untampered data), and Availability (systems reachable when needed).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'वायरस और वॉर्म में क्या अंतर है?',
        en: 'What is the difference between a virus and a worm?',
      ),
      answer: BilingualText(
        hi: 'वायरस को फैलने के लिए किसी होस्ट फ़ाइल और उपयोगकर्ता की क्रिया चाहिए। वॉर्म बिना होस्ट फ़ाइल या मानव क्लिक के नेटवर्क पर स्वतः फैलता है।',
        en: 'A virus attaches to a host file and requires user execution to spread, whereas a worm self-replicates across networks independently.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'फ़िशिंग क्या होती है? इसका एक उदाहरण लिखिए।',
        en: 'What is phishing? Give one real-world example.',
      ),
      answer: BilingualText(
        hi: 'नकली ईमेल, SMS या वेबसाइट के माध्यम से लॉगिन व बैंक विवरण चुराना फ़िशिंग है। उदाहरण: "आपका KYC समाप्त हो रहा है, इस लिंक पर तुरंत पैन अपडेट करें।"',
        en: 'Phishing tricks users into revealing credentials via fake emails or portals, e.g., an urgent fake message reading "KYC expiring—update PAN at this link."',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'फ़ायरवॉल क्या कार्य करता है?',
        en: 'What is the main function of a firewall?',
      ),
      answer: BilingualText(
        hi: 'फ़ायरवॉल Inbound और Outbound नेटवर्क ट्रैफ़िक की निगरानी करके नियमों के आधार पर सुरक्षित कनेक्शन को आने देता है और अनधिकृत प्रवेश को रोकता है।',
        en: 'A firewall monitors inbound and outbound traffic, permitting legitimate connections while blocking unauthorized access attempts.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'एंटीवायरस में क्वारंटीन (Quarantine) का क्या अर्थ है?',
        en: 'What does Quarantine mean in antivirus software?',
      ),
      answer: BilingualText(
        hi: 'संक्रमित फ़ाइल को सीधे नष्ट करने से पहले सुरक्षित रूप से अलग-थलग कर देना ताकि वह न चल सके और न ही अन्य फ़ाइलों को नुकसान पहुँचा सके।',
        en: 'Safely isolating a suspicious or infected file in a restricted vault so it cannot execute or infect other files.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'एक मज़बूत पासवर्ड की तीन विशेषताएँ लिखिए।',
        en: 'List three characteristics of a strong password.',
      ),
      answer: BilingualText(
        hi: '(1) कम से कम 12 अक्षरों की लंबाई, (2) बड़े व छोटे अक्षर, अंक और विशेष चिह्नों का मिश्रण, (3) जन्मतिथि या नाम से अलग और प्रत्येक खाते के लिए अनूठा होना।',
        en: '(1) At least 12 characters long, (2) mixes uppercase, lowercase, numbers, and symbols, (3) avoids personal info and stays unique per account.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3-2-1 बैकअप नियम संक्षेप में लिखिए।',
        en: 'Briefly state the 3-2-1 backup rule.',
      ),
      answer: BilingualText(
        hi: 'महत्वपूर्ण डेटा की 3 प्रतियाँ रखें, 2 अलग स्टोरेज माध्यमों पर सहेजें और कम से कम 1 प्रति ऑफ़-साइट (जैसे क्लाउड ड्राइव) पर सुरक्षित रखें।',
        en: 'Keep 3 total copies of data, on 2 different types of storage media, with at least 1 copy stored off-site (e.g., cloud storage).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'System Restore और File History में मुख्य अंतर बताइए।',
        en: 'State the primary difference between System Restore and File History.',
      ),
      answer: BilingualText(
        hi: 'System Restore केवल Windows सेटिंग्स, ड्राइवर और रजिस्ट्री को पिछले बिंदु पर लौटाता है। File History व्यक्तिगत दस्तावेज़ों की पुरानी प्रतियों का बैकअप रखता है।',
        en: 'System Restore rolls back Windows system files and drivers, whereas File History backs up previous versions of personal folders.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'एन्क्रिप्शन क्यों आवश्यक है?',
        en: 'Why is data encryption necessary?',
      ),
      answer: BilingualText(
        hi: 'एन्क्रिप्शन डेटा को अपठनीय कोड में बदल देता है जिससे लैपटॉप चोरी होने या नेटवर्क डेटा इंटरसेप्ट होने पर भी कोई बिना कुंजी उसे पढ़ नहीं सकता।',
        en: 'Encryption scrambles readable data into ciphertext so stolen drives or intercepted traffic remain unreadable without the decryption key.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'सार्वजनिक साइबर कैफ़े के कंप्यूटर पर दो सुरक्षा सावधानियाँ लिखिए।',
        en: 'Write two safety precautions when using a public cyber-café computer.',
      ),
      answer: BilingualText(
        hi: '(1) Incognito/InPrivate मोड का उपयोग करें और पासवर्ड सेव न करें। (2) कार्य समाप्त होते ही सभी खातों से स्पष्ट रूप से Sign Out करें।',
        en: '(1) Browse in Incognito/InPrivate mode and decline saving passwords. (2) Explicitly sign out of all accounts before leaving.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'मैलवेयर क्या है? वायरस, वॉर्म, ट्रोजन हॉर्स, स्पाइवेयर और रैंसमवेयर का विस्तार से वर्णन कीजिए।',
        en: 'What is malware? Describe viruses, worms, trojans, spyware, and ransomware in detail.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिभाषा: हानि पहुँचाने या चोरी के उद्देश्य से बनाया गया सॉफ्टवेयर मैलवेयर है।\n2. Virus: होस्ट फ़ाइल से जुड़कर उपयोगकर्ता के चलाने पर फैलता है और डेटा/OS को नुकसान पहुँचाता है।\n3. Worm: बिना होस्ट फ़ाइल के नेटवर्क कमजोरियों का उपयोग कर स्वतः तेज़ी से फैलता है।\n4. Trojan Horse: उपयोगी ऐप बनकर सिस्टम में प्रवेश करता है और हैकर के लिए बैकडोर खोल देता है।\n5. Spyware/Keylogger: छुपकर उपयोगकर्ता की गतिविधियाँ और टाइप किए गए पासवर्ड रिकॉर्ड करता है।\n6. Ransomware: डेटा को एन्क्रिप्ट करके फिरौती माँगता है। बचाव: अपडेटेड एंटीवायरस, 3-2-1 बैकअप और सतर्कता।',
        en: '1. Definition: Malware is software engineered to damage systems, disrupt operations, or steal data.\n2. Virus: attaches to a host file and spreads upon execution, corrupting programs.\n3. Worm: autonomously self-replicates across networks without human clicks.\n4. Trojan Horse: poses as useful software while installing hidden backdoors.\n5. Spyware/Keylogger: covertly logs browsing habits and keystrokes to steal passwords.\n6. Ransomware: encrypts personal/office files and extorts ransom. Defense: updated antivirus, cautious downloads, and offline backups.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'फ़ायरवॉल और एंटीवायरस (विशेषकर Windows Defender) किस प्रकार मिलकर कंप्यूटर की रक्षा करते हैं?',
        en: 'Explain how a firewall and antivirus (specifically Windows Defender) work together to secure a PC.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. पूरक भूमिका: फ़ायरवॉल नेटवर्क सीमा पर सुरक्षा द्वारपाल है, जबकि एंटीवायरस कंप्यूटर के अंदर फ़ाइलों और मेमोरी की जाँच करता है।\n2. फ़ायरवॉल कार्य: Inbound/Outbound नियम लागू करता है, अनधिकृत पोर्ट बंद करता है और Public Wi-Fi पर कंप्यूटर को छुपाता है।\n3. Windows Defender सुविधाएँ: Real-time protection, Cloud-delivered updates, Quick/Full/Offline Scan और Controlled Folder Access।\n4. क्वारंटीन प्रणाली: संदिग्ध फ़ाइल को तुरंत अलग कर देती है।\n5. सर्वश्रेष्ठ अभ्यास: दोनों को हमेशा ON रखें, केवल एक ही रियल-टाइम एंटीवायरस उपयोग करें और नियमित डेफ़िनिशन अपडेट करें।',
        en: '1. Complementary Roles: Firewalls guard the network perimeter, while antivirus monitors internal files, downloads, and memory.\n2. Firewall Actions: enforces Inbound/Outbound rules, closes risky ports, and shields devices on Public Wi-Fi.\n3. Windows Defender Features: Real-time scanning, Cloud-delivered threat updates, Quick/Full/Offline scans, and Controlled Folder Access against ransomware.\n4. Quarantine: safely isolates detected threats pending removal.\n5. Best Practice: keep both active continuously, run only one real-time antivirus engine, and update signatures daily.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3-2-1 बैकअप नियम क्या है? Full, Incremental व Differential बैकअप की तुलना करते हुए System Restore समझाएँ।',
        en: 'Explain the 3-2-1 backup rule, compare Full, Incremental, and Differential backups, and describe System Restore.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. 3-2-1 नियम: कम से कम 3 प्रतियाँ, 2 अलग मीडिया प्रकार (SSD + एक्सटर्नल HDD) और 1 ऑफ़-साइट प्रति (क्लाउड ड्राइव)।\n2. Full Backup: पूरा डेटा हर बार सेव; समय अधिक पर रिस्टोर सबसे तेज़।\n3. Incremental Backup: पिछले किसी भी बैकअप के बाद के बदलाव; सबसे तेज़ और कम जगह।\n4. Differential Backup: पिछले Full बैकअप के बाद के सभी बदलाव; मध्यम समय और मध्यम स्टोरेज।\n5. System Restore: Windows सेटिंग्स, ड्राइवर और रजिस्ट्री का Restore Point स्नैपशॉट; निजी दस्तावेज़ों को छेड़े बिना OS की समस्या ठीक करता है।',
        en: '1. 3-2-1 Strategy: 3 total copies, 2 distinct media types (SSD + external HDD), 1 copy off-site (cloud).\n2. Full Backup: copies all data every cycle; slowest backup yet fastest restore.\n3. Incremental Backup: copies changes since the last backup of any kind; fastest and smallest.\n4. Differential Backup: copies cumulative changes since the last Full backup; balanced speed and space.\n5. System Restore: snapshots Windows drivers, system files, and registry to fix OS crashes without touching user documents.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'सुरक्षित पासवर्ड नीति, 2FA और डेटा एन्क्रिप्शन (BitLocker) के महत्व पर विस्तृत टिप्पणी लिखिए।',
        en: 'Write a detailed note on strong password policies, 2FA, and data encryption including BitLocker.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. पासवर्ड नीति: 12+ अक्षर, बड़े-छोटे अक्षर, अंक व विशेष चिह्न; हर खाते पर अलग पासवर्ड और पासवर्ड मैनेजर का प्रयोग।\n2. 2FA/MFA: पासवर्ड के बाद मोबाइल OTP या Authenticator ऐप कोड की अनिवार्य दूसरी जाँच; SMS के मुकाबले ऐप-आधारित OTP अधिक सुरक्षित।\n3. एन्क्रिप्शन: Plaintext को गुप्त कुंजी से Ciphertext में बदलना (Symmetric AES बनाम Asymmetric RSA/TLS)।\n4. BitLocker: Windows Pro में संपूर्ण ड्राइव/USB को एन्क्रिप्ट करता है ताकि चोरी हुए डिवाइस का डेटा न खुल सके; रिकवरी की अलग स्थान पर सुरक्षित रखनी चाहिए।\n5. निष्कर्ष: पासवर्ड + 2FA + एन्क्रिप्शन मिलकर गोपनीयता को मज़बूत बनाते हैं।',
        en: '1. Password Policy: minimum 12 characters blending cases, digits, and symbols; unique per account using a password manager.\n2. 2FA/MFA: demands a second factor (OTP/authenticator code) even if a password leaks; TOTP apps outrank SMS OTP.\n3. Encryption: turns plaintext into unreadable ciphertext via symmetric (AES) or asymmetric (RSA/TLS) keys.\n4. BitLocker: full-disk/USB encryption on Windows Pro protecting stolen hardware; store recovery keys off-device.\n5. Summary: combining strong passwords, 2FA, and encryption ensures end-to-end confidentiality.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'इंटरनेट पर सुरक्षित ब्राउज़िंग, सोशल इंजीनियरिंग से बचाव और वायरस संक्रमण की स्थिति में आपातकालीन कदम लिखिए।',
        en: 'Describe safe internet browsing rules, defense against social engineering, and emergency response steps after a malware infection.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. सुरक्षित ब्राउज़िंग: लॉगिन से पहले `https://` व पैडलॉक जाँचें, केवल आधिकारिक साइट से सॉफ्टवेयर डाउनलोड करें, OS/ब्राउज़र अपडेट रखें और पब्लिक PC पर Incognito व Logout अपनाएँ।\n2. सोशल इंजीनियरिंग बचाव: फ़िशिंग ईमेल, Smishing और Vishing कॉल पर कभी OTP/PIN न दें; प्रेषक का वास्तविक डोमेन सत्यापित करें।\n3. USB और कार्यालय नियम: `Windows + L` स्क्रीन लॉक, AutoPlay बंद और पेन ड्राइव पूर्व-स्कैन।\n4. आपातकालीन प्रतिक्रिया (रैंसमवेयर/वायरस): (क) Wi-Fi/LAN से तुरंत अलग करें, (ख) साक्ष्य फ़ोटो लें, (ग) दूसरे सुरक्षित फोन से पासवर्ड बदलें, (घ) Offline Scan/स्वच्छ OS इंस्टॉल करें और (ङ) ऑफ़लाइन बैकअप से डेटा रिस्टोर करें।',
        en: '1. Safe Browsing: verify `https://` and padlock icon, download solely from official sources, install OS/browser patches, and use Incognito plus explicit logout on public PCs.\n2. Social Engineering Defense: recognize phishing, smishing, and vishing; never reveal OTP/PIN and always double-check sender domains.\n3. Physical/USB Hygiene: lock screens (`Windows + L`), disable AutoPlay, and scan unknown USB drives.\n4. Emergency Response: (a) disconnect Wi-Fi/Ethernet immediately, (b) document errors/notes, (c) reset passwords from a clean device, (d) run Defender Offline Scan or clean reinstall, (e) restore verified offline backups.',
      ),
      marks: 5,
    ),
  ],
);
