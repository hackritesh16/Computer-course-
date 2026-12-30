import '../../../models/course_models.dart';

const Chapter dcaCh07 = Chapter(
  id: 'dca_7',
  courseId: 'dca',
  number: 7,
  title: BilingualText(
    hi: 'इंटरनेट, क्लाउड और नेटवर्किंग की मूल बातें',
    en: 'Internet, Cloud & Networking Essentials',
  ),
  summary: BilingualText(
    hi: 'LAN/MAN/WAN, नेटवर्क टोपोलॉजी, राउटर/स्विच/मॉडेम, IP एड्रेसिंग, DNS, क्लाउड ड्राइव, शेयरिंग परमिशन और ऑनलाइन सहयोग की संपूर्ण जानकारी।',
    en: 'Complete coverage of LAN/MAN/WAN, network topologies, router/switch/modem hardware, IP addressing, DNS, cloud drives, sharing permissions, and online collaboration.',
  ),
  introduction: BilingualText(
    hi: 'आधुनिक कार्यालयों, बैंकों, स्कूलों और डिजिटल उद्यमों में कंप्यूटर अब अकेले कार्य नहीं करते, बल्कि एक-दूसरे से नेटवर्क के माध्यम से जुड़कर डेटा, प्रिंटर और इंटरनेट संसाधनों को साझा करते हैं। यह अध्याय आपको स्थानीय नेटवर्क (LAN) से लेकर वैश्विक इंटरनेट (WAN) तक की संरचना, विभिन्न टोपोलॉजी और मुख्य नेटवर्किंग उपकरणों की कार्यप्रणाली को गहराई से समझाएगा। इसके साथ ही आप IP एड्रेस, DNS, HTTP/HTTPS प्रोटोकॉल और व्यावहारिक ट्रबलशूटिंग कमांड के बारे में सीखेंगे। अंत में, हम क्लाउड स्टोरेज (Google Drive और OneDrive), एक्सेस परमिशन और रियल-टाइम ऑनलाइन सहयोग के पेशेवर उपयोग का अभ्यास करेंगे।',
    en: 'In modern offices, banks, schools, and digital enterprises, computers no longer operate in isolation; instead, they connect over networks to share data, printers, and internet resources. This chapter explains network structures from local area networks (LAN) to the global internet (WAN), along with topologies and the exact roles of core networking hardware. You will also learn how IP addressing, DNS resolution, HTTP/HTTPS protocols, and essential diagnostic commands work behind the scenes. Finally, the chapter covers cloud storage drives such as Google Drive and OneDrive, granular sharing permissions, and real-time collaborative office workflows.',
  ),
  durationMinutes: 105,
  notes: [
    NoteSection(
      id: 'dca_7_n1',
      tag: BilingualText(hi: 'मूल सिद्धांत', en: 'Fundamentals'),
      heading: BilingualText(
        hi: '1. कंप्यूटर नेटवर्क का अर्थ और महत्व',
        en: '1. Meaning and Importance of Computer Networks',
      ),
      content: BilingualText(
        hi: 'दो या दो से अधिक कंप्यूटर और परिधीय उपकरण (जैसे प्रिंटर या स्कैनर) जब केबल या वायरलेस माध्यम से आपस में जुड़कर डेटा व संसाधन साझा करते हैं, तो उसे कंप्यूटर नेटवर्क कहते हैं। नेटवर्क से हार्डवेयर की लागत कम होती है क्योंकि एक ही प्रिंटर या इंटरनेट कनेक्शन पूरा ऑफिस उपयोग कर सकता है। इसके अलावा केंद्रीकृत फ़ाइल बैकअप, त्वरित संदेश आदान-प्रदान और कर्मचारियों के बीच बेहतर समन्वय संभव होता है।',
        en: 'A computer network is formed when two or more computers and peripheral devices (such as printers or scanners) connect through wired or wireless media to share data and resources. Networking lowers hardware costs because an entire office can share a single network printer or broadband connection. It also enables centralized file backups, faster internal communication, and smoother team coordination across departments.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'संसाधन साझाकरण: फ़ाइलें, प्रिंटर, स्कैनर और इंटरनेट कनेक्शन।',
          en: 'Resource sharing: files, printers, scanners, and broadband access.',
        ),
        BilingualText(
          hi: 'केंद्रीकृत डेटा प्रबंधन से बैकअप और सुरक्षा आसान होती है।',
          en: 'Centralized data management simplifies backups and access control.',
        ),
        BilingualText(
          hi: 'विश्वसनीयता: एक सिस्टम खराब होने पर डेटा सर्वर पर सुरक्षित रहता है।',
          en: 'Reliability: server-stored data remains safe even if one workstation fails.',
        ),
      ],
      advantages: [
        BilingualText(
          hi: 'समय और खर्च की बचत होती है।',
          en: 'Saves both operational time and hardware cost.',
        ),
        BilingualText(
          hi: 'ईमेल और चैट द्वारा तेज़ संचार संभव होता है।',
          en: 'Enables fast communication via email, messaging, and video calls.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'सही सुरक्षा न होने पर वायरस या अनधिकृत पहुँच का जोखिम रहता है।',
          en: 'Poor security exposes connected systems to malware and unauthorized access.',
        ),
        BilingualText(
          hi: 'मुख्य सर्वर या राउटर बंद होने पर पूरा कार्य प्रभावित हो सकता है।',
          en: 'Failure of the central server or router can disrupt office workflow.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n2',
      tag: BilingualText(hi: 'प्रकार', en: 'Network Types'),
      heading: BilingualText(
        hi: '2. नेटवर्क के प्रकार: PAN, LAN, MAN और WAN',
        en: '2. Types of Networks: PAN, LAN, MAN, and WAN',
      ),
      content: BilingualText(
        hi: 'भौगोलिक क्षेत्र के आधार पर कंप्यूटर नेटवर्क को मुख्यतः चार श्रेणियों में बाँटा जाता है: PAN (Personal Area Network), LAN (Local Area Network), MAN (Metropolitan Area Network) और WAN (Wide Area Network)। PAN कुछ मीटर की दूरी जैसे ब्लूटूथ हेडसेट या हॉटस्पॉट के लिए होता है। LAN एक कमरे, लैब या इमारत के भीतर उच्च गति पर काम करता है, जबकि MAN पूरे शहर या कैंपस को जोड़ता है। WAN देशों और महाद्वीपों तक फैला होता है, जिसका सबसे बड़ा उदाहरण इंटरनेट है।',
        en: 'Based on geographic coverage, computer networks are grouped into four main categories: PAN (Personal Area Network), LAN (Local Area Network), MAN (Metropolitan Area Network), and WAN (Wide Area Network). A PAN covers only a few meters, such as Bluetooth earphones or a mobile hotspot. A LAN links devices inside a single room, lab, or office building at very high speeds, whereas a MAN spans a city or large university campus. A WAN connects regions, countries, and continents, with the global internet being its largest example.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'PAN: 1–10 मीटर, निजी उपकरण (Bluetooth, NFC)।',
          en: 'PAN: 1–10 meters, personal devices (Bluetooth, NFC).',
        ),
        BilingualText(
          hi: 'LAN: एक इमारत या कंप्यूटर लैब, Ethernet या Wi-Fi से जुड़ा।',
          en: 'LAN: single building or lab, linked via Ethernet or Wi-Fi.',
        ),
        BilingualText(
          hi: 'MAN: पूरा शहर, जैसे केबल टीवी या नगर निगम का नेटवर्क।',
          en: 'MAN: entire city, such as cable TV or municipal fiber networks.',
        ),
        BilingualText(
          hi: 'WAN: सबसे बड़ा नेटवर्क, लीज्ड लाइन और सैटेलाइट का उपयोग करता है।',
          en: 'WAN: largest scale, using leased lines, submarine fiber, and satellites.',
        ),
      ],
      example: BilingualText(
        hi: 'एक बैंक की शाखा के कंप्यूटर LAN से जुड़े होते हैं, शहर की सभी शाखाएँ MAN से और देश भर की शाखाएँ बैंक के WAN से जुड़ी होती हैं।',
        en: 'Computers inside one bank branch form a LAN, all branches within a city link over a MAN, and nationwide branches connect via the bank\'s private WAN.',
      ),
    ),
    NoteSection(
      id: 'dca_7_n3',
      tag: BilingualText(hi: 'संरचना', en: 'Topology'),
      heading: BilingualText(
        hi: '3. नेटवर्क टोपोलॉजी (Bus, Star, Ring, Mesh, Hybrid)',
        en: '3. Network Topologies (Bus, Star, Ring, Mesh, Hybrid)',
      ),
      content: BilingualText(
        hi: 'किसी नेटवर्क में कंप्यूटर और केबल किस ज्यामितीय या तार्किक क्रम में व्यवस्थित हैं, उसे नेटवर्क टोपोलॉजी कहते हैं। सही टोपोलॉजी चुनने से नेटवर्क की गति, लागत और दोष-सहिष्णुता (Fault Tolerance) तय होती है। आज के लगभग सभी कार्यालयों और स्कूल लैब में Star टोपोलॉजी सबसे लोकप्रिय है क्योंकि इसमें एक केबल खराब होने पर बाकी कंप्यूटर चलते रहते हैं। बड़े डेटा सेंटर और महत्वपूर्ण बैंक नेटवर्क उच्च विश्वसनीयता के लिए Mesh या Hybrid टोपोलॉजी अपनाते हैं।',
        en: 'Network topology describes the physical or logical layout in which computers, switches, and cables are arranged. Choosing the right topology determines network speed, cabling cost, scalability, and fault tolerance. Star topology is the standard in modern offices and computer labs because a single damaged cable disconnects only one workstation rather than the entire network. Enterprise data centers and banking backbones adopt Mesh or Hybrid topologies for maximum redundancy and uptime.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Bus: एक मुख्य बैकबोन केबल; सस्ती लेकिन बैकबोन टूटने पर पूरा नेटवर्क बंद।',
          en: 'Bus: single backbone cable; low cost, yet a backbone break halts all nodes.',
        ),
        BilingualText(
          hi: 'Star: सभी सिस्टम केंद्रीय स्विच/हब से जुड़े; रखरखाव और दोष पहचानना आसान।',
          en: 'Star: every device connects to a central switch/hub; easy to maintain and troubleshoot.',
        ),
        BilingualText(
          hi: 'Ring: डेटा एक गोल लूप में चलता है; टोकन आधारित संचार होता है।',
          en: 'Ring: data travels around a closed loop, often using token passing.',
        ),
        BilingualText(
          hi: 'Mesh: हर नोड अन्य नोड्स से सीधे जुड़ा; सबसे अधिक विश्वसनीय पर महँगी।',
          en: 'Mesh: nodes interconnect directly; highest reliability but highest cabling cost.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n4',
      tag: BilingualText(hi: 'हार्डवेयर', en: 'Hardware'),
      heading: BilingualText(
        hi: '4. मुख्य नेटवर्किंग उपकरण: मॉडेम, राउटर, स्विच और हब',
        en: '4. Core Networking Devices: Modem, Router, Switch, and Hub',
      ),
      content: BilingualText(
        hi: 'नेटवर्क को सुचारु रूप से चलाने के लिए विभिन्न हार्डवेयर उपकरण विशेष भूमिका निभाते हैं। मॉडेम (Modulator-Demodulator) ISP से आने वाले एनालॉग या ऑप्टिकल सिग्नल को डिजिटल डेटा में बदलता है ताकि कंप्यूटर उसे समझ सके। राउटर दो अलग-अलग नेटवर्क (जैसे घर का LAN और इंटरनेट) के बीच डेटा पैकेट का सही मार्ग तय करता है। स्विच एक स्मार्ट उपकरण है जो MAC एड्रेस देखकर डेटा केवल उसी कंप्यूटर को भेजता है जिसे उसकी आवश्यकता है, जबकि हब डेटा को सभी पोर्ट पर ब्रॉडकास्ट कर देता है।',
        en: 'Dedicated hardware devices keep local and wide-area networks operating reliably. A modem (Modulator-Demodulator) converts incoming ISP signals into digital data that computers can process and vice versa. A router directs data packets between distinct networks, such as connecting an office LAN to the public internet. A switch intelligently forwards frames only to the target port using MAC addresses, whereas an older hub blindly broadcasts every packet to all connected ports.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'NIC (Network Interface Card): कंप्यूटर को केबल (RJ-45) या Wi-Fi से जोड़ता है।',
          en: 'NIC (Network Interface Card): connects a computer via RJ-45 Ethernet or Wi-Fi.',
        ),
        BilingualText(
          hi: 'Access Point (AP): वायर्ड नेटवर्क को वायरलेस Wi-Fi सिग्नल में विस्तारित करता है।',
          en: 'Access Point (AP): extends a wired LAN into wireless Wi-Fi coverage.',
        ),
        BilingualText(
          hi: 'Repeater: लंबी दूरी में कमज़ोर होते सिग्नल को पुनः मज़बूत (Amplify) करता है।',
          en: 'Repeater: regenerates and boosts weakened signals over longer cable runs.',
        ),
        BilingualText(
          hi: 'होम Wi-Fi राउटर प्रायः मॉडेम, राउटर, स्विच और AP चारों का मिश्रण होता है।',
          en: 'Most home Wi-Fi routers combine modem, router, switch, and AP functions in one box.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n5',
      tag: BilingualText(hi: 'माध्यम', en: 'Transmission Media'),
      heading: BilingualText(
        hi: '5. ट्रांसमिशन मीडिया: वायर्ड और वायरलेस कनेक्शन',
        en: '5. Transmission Media: Wired and Wireless Connections',
      ),
      content: BilingualText(
        hi: 'डेटा एक उपकरण से दूसरे उपकरण तक या तो भौतिक केबल (Guided Media) से जाता है या रेडियो/माइक्रोवेव तरंगों (Unguided Media) से। वायर्ड मीडिया में Twisted Pair (Cat5e/Cat6 Ethernet), Coaxial केबल और Fiber Optic केबल प्रमुख हैं। फाइबर ऑप्टिक कांच के बारीक रेशों से प्रकाश के रूप में डेटा भेजता है, इसलिए इसमें गति सबसे अधिक और इलेक्ट्रोमैग्नेटिक व्यवधान नगण्य होता है। वायरलेस मीडिया में Wi-Fi, Bluetooth, मोबाइल डेटा (4G/5G) और सैटेलाइट लिंक आते हैं जो गतिशीलता प्रदान करते हैं।',
        en: 'Data travels between networked devices through either physical cables (guided media) or electromagnetic waves (unguided media). Guided options include Twisted Pair Ethernet cables (Cat5e/Cat6), Coaxial cables, and Fiber Optic cables. Fiber optic cables transmit pulses of light through ultra-thin glass strands, offering the highest speeds and near-total immunity to electrical interference. Unguided media include Wi-Fi, Bluetooth, cellular 4G/5G, and satellite links, providing convenient mobility where cabling is impractical.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Cat6 Twisted Pair: सामान्य ऑफिस LAN में 1 Gbps से 10 Gbps तक सपोर्ट।',
          en: 'Cat6 Twisted Pair: supports 1 Gbps to 10 Gbps in standard office LANs.',
        ),
        BilingualText(
          hi: 'Fiber Optic: लंबी दूरी, उच्च बैंडविड्थ और सुरक्षित डेटा ट्रांसमिशन।',
          en: 'Fiber Optic: ideal for long distances, high bandwidth, and low signal loss.',
        ),
        BilingualText(
          hi: 'Wi-Fi (IEEE 802.11): 2.4 GHz (लंबी रेंज) और 5 GHz (तेज़ गति) बैंड।',
          en: 'Wi-Fi (IEEE 802.11): operates on 2.4 GHz (wider range) and 5 GHz (higher speed) bands.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n6',
      tag: BilingualText(hi: 'एड्रेसिंग', en: 'IP Addressing'),
      heading: BilingualText(
        hi: '6. IP एड्रेस (IPv4 बनाम IPv6) और MAC एड्रेस',
        en: '6. IP Addresses (IPv4 vs IPv6) and MAC Addresses',
      ),
      content: BilingualText(
        hi: 'नेटवर्क पर प्रत्येक उपकरण की पहचान के लिए दो प्रकार के पते उपयोग होते हैं: लॉजिकल (IP एड्रेस) और फिजिकल (MAC एड्रेस)। IP एड्रेस ISP या राउटर (DHCP) द्वारा दिया जाता है और नेटवर्क बदलने पर बदल सकता है। IPv4 एक 32-बिट पता है जिसे चार दशमलव भागों में लिखा जाता है (जैसे 192.168.1.10), जबकि IPv6 एक 128-बिट हेक्साडेसिमल पता है जो अरबों उपकरणों को सपोर्ट करता है। MAC एड्रेस 48-बिट स्थायी हार्डवेयर पता है जिसे निर्माता NIC कार्ड में पहले से अंकित कर देता है।',
        en: 'Every networked device is identified using two distinct addresses: a logical IP address and a physical MAC address. An IP address is assigned dynamically by a DHCP server (or manually as a static IP) and changes when the device joins a different network. IPv4 uses 32 bits written as four decimal octets (e.g., 192.168.1.10), while IPv6 uses 128 bits written in hexadecimal to accommodate billions of internet-connected devices. A MAC address is a permanent 48-bit hardware identifier burned into the network card by the manufacturer.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'प्राइवेट IP रेंज: 192.168.x.x, 10.x.x.x, 172.16.x.x–172.31.x.x (केवल LAN के भीतर)।',
          en: 'Private IP ranges: 192.168.x.x, 10.x.x.x, and 172.16.x.x–172.31.x.x (internal LAN only).',
        ),
        BilingualText(
          hi: 'पब्लिक IP: ISP द्वारा दिया गया अनूठा इंटरनेट पता।',
          en: 'Public IP: globally unique address assigned by the ISP to your router.',
        ),
        BilingualText(
          hi: 'Loopback पता 127.0.0.1 (localhost) स्वयं के कंप्यूटर की जाँच में काम आता है।',
          en: 'Loopback address 127.0.0.1 (localhost) tests networking on the same machine.',
        ),
        BilingualText(
          hi: 'DHCP (Dynamic Host Configuration Protocol) स्वचालित रूप से IP एड्रेस बाँटता है।',
          en: 'DHCP (Dynamic Host Configuration Protocol) automatically assigns IP settings.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n7',
      tag: BilingualText(hi: 'प्रोटोकॉल', en: 'DNS & URL'),
      heading: BilingualText(
        hi: '7. DNS, डोमेन नेम और URL की कार्यप्रणाली',
        en: '7. How DNS, Domain Names, and URLs Work',
      ),
      content: BilingualText(
        hi: 'मनुष्य के लिए संख्यात्मक IP एड्रेस (जैसे 142.250.193.78) याद रखना कठिन है, इसलिए हम www.google.com जैसे डोमेन नाम का उपयोग करते हैं। DNS (Domain Name System) इंटरनेट की फोनबुक की तरह काम करता है जो डोमेन नाम को उसके वास्तविक IP एड्रेस में बदल देता है। URL (Uniform Resource Locator) किसी वेब पेज का पूरा पता होता है जिसमें प्रोटोकॉल (https://), डोमेन नाम, और कभी-कभी फ़ाइल पाथ शामिल होता है। सामान्य टॉप-लेवल डोमेन (TLD) में .com, .org, .edu, .gov और भारत के लिए .in शामिल हैं।',
        en: 'Because humans struggle to memorize numeric IP addresses like 142.250.193.78, websites are accessed through readable domain names such as www.google.com. DNS (Domain Name System) acts as the phonebook of the internet, translating domain names into the numeric IP addresses servers use. A URL (Uniform Resource Locator) is the complete web address containing the protocol (https://), domain name, optional port, and resource path. Common top-level domains (TLDs) include .com, .org, .edu, .gov, and India\'s country-code domain .in.',
      ),
      steps: [
        BilingualText(
          hi: 'उपयोगकर्ता ब्राउज़र में वेबसाइट का नाम (जैसे example.in) टाइप करता है।',
          en: 'User types a domain name (such as example.in) in the browser address bar.',
        ),
        BilingualText(
          hi: 'ब्राउज़र पहले लोकल DNS कैश की जाँच करता है।',
          en: 'Browser checks its local cache and operating system DNS cache first.',
        ),
        BilingualText(
          hi: 'यदि कैश में नहीं मिलता, तो ISP का DNS सर्वर IP एड्रेस ढूँढकर लौटाता है।',
          en: 'If uncached, the ISP\'s recursive DNS resolver looks up and returns the IP address.',
        ),
        BilingualText(
          hi: 'ब्राउज़र उस IP पर HTTPS कनेक्शन बनाकर वेब पेज डाउनलोड व प्रदर्शित करता है।',
          en: 'Browser establishes an HTTPS connection to that IP and renders the webpage.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n8',
      tag: BilingualText(hi: 'प्रोटोकॉल', en: 'Protocols'),
      heading: BilingualText(
        hi: '8. आवश्यक इंटरनेट प्रोटोकॉल और पोर्ट नंबर',
        en: '8. Essential Internet Protocols and Port Numbers',
      ),
      content: BilingualText(
        hi: 'प्रोटोकॉल वे मानक नियम हैं जिनके अनुसार दो कंप्यूटर आपस में डेटा का आदान-प्रदान करते हैं। TCP/IP इंटरनेट की बुनियादी रीढ़ है जिसमें TCP विश्वसनीय पैकेट डिलीवरी सुनिश्चित करता है और IP सही गंतव्य तय करता है। वेब ब्राउज़िंग के लिए HTTP (पोर्ट 80) और एन्क्रिप्टेड सुरक्षित ब्राउज़िंग के लिए HTTPS (पोर्ट 443) उपयोग होता है। ईमेल भेजने के लिए SMTP, प्राप्त करने के लिए POP3 या IMAP और फ़ाइल ट्रांसफ़र के लिए FTP/SFTP प्रोटोकॉल प्रयोग में आते हैं।',
        en: 'Protocols are standardized rules governing how computers format, transmit, and receive data. TCP/IP forms the backbone of the internet: TCP guarantees reliable, ordered delivery of packets, while IP handles logical addressing and routing. Web browsing relies on HTTP (port 80) and its encrypted secure version HTTPS (port 443). Email sending uses SMTP, email retrieval uses POP3 or IMAP, and bulk file transfer between servers relies on FTP or encrypted SFTP.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'HTTP (80) / HTTPS (443): वेबसाइट खोलने और सुरक्षित ऑनलाइन लेनदेन के लिए।',
          en: 'HTTP (80) / HTTPS (443): loading websites and securing banking/login traffic.',
        ),
        BilingualText(
          hi: 'SMTP (25/587): ईमेल भेजने (Outgoing Mail) के लिए।',
          en: 'SMTP (25/587): sending outgoing email messages.',
        ),
        BilingualText(
          hi: 'IMAP (143/993): सर्वर से सभी डिवाइस पर ईमेल सिंक करने के लिए; POP3 डाउनलोड करता है।',
          en: 'IMAP (143/993): syncs mail across multiple devices; POP3 downloads locally.',
        ),
        BilingualText(
          hi: 'FTP (21) / SFTP (22): वेबसाइट या सर्वर पर फ़ाइल अपलोड/डाउनलोड करने के लिए।',
          en: 'FTP (21) / SFTP (22): uploading and downloading files to/from remote servers.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n9',
      tag: BilingualText(hi: 'डायग्नोस्टिक्स', en: 'Diagnostics'),
      heading: BilingualText(
        hi: '9. Windows नेटवर्किंग कमांड (CMD द्वारा जाँच)',
        en: '9. Windows Networking Diagnostic Commands',
      ),
      content: BilingualText(
        hi: 'जब इंटरनेट बंद हो जाए या LAN प्रिंटर न मिले, तो Command Prompt (CMD) के कुछ सरल कमांड तुरंत समस्या पकड़ने में मदद करते हैं। `ipconfig` आपका लोकल IP, सबनेट मास्क और डिफ़ॉल्ट गेटवे दिखाता है। `ping` जाँचता है कि दूसरा कंप्यूटर या वेबसाइट उपलब्ध है या नहीं और प्रतिक्रिया समय (ms) मापता है। `nslookup` DNS समस्या पकड़ता है, जबकि `tracert` यह दिखाता है कि डेटा पैकेट रास्ते में किन-किन राउटरों से होकर गुज़र रहा है।',
        en: 'Whenever internet access drops or a shared LAN printer becomes unreachable, built-in Command Prompt commands pinpoint the fault within seconds. `ipconfig` displays your IPv4/IPv6 address, subnet mask, and default gateway. `ping` tests reachability and measures round-trip latency in milliseconds. `nslookup` verifies DNS name resolution, and `tracert` maps each router hop along the path to a destination server.',
      ),
      codeSnippet: '''ipconfig /all
ping 8.8.8.8
ping google.com
tracert google.com
nslookup www.india.gov.in
ipconfig /flushdns''',
      keyPoints: [
        BilingualText(
          hi: 'यदि `ping 8.8.8.8` सफल हो लेकिन वेबसाइट न खुले, तो अक्सर DNS में समस्या होती है।',
          en: 'If `ping 8.8.8.8` succeeds but domain names fail, suspect a DNS issue.',
        ),
        BilingualText(
          hi: '`ipconfig /flushdns` पुराना या खराब DNS कैश साफ़ करता है।',
          en: '`ipconfig /flushdns` clears stale or corrupted cached DNS entries.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n10',
      tag: BilingualText(hi: 'क्लाउड', en: 'Cloud Basics'),
      heading: BilingualText(
        hi: '10. क्लाउड कंप्यूटिंग और क्लाउड ड्राइव की अवधारणा',
        en: '10. Cloud Computing and Cloud Storage Drives',
      ),
      content: BilingualText(
        hi: 'क्लाउड कंप्यूटिंग का अर्थ है इंटरनेट के माध्यम से रिमोट सर्वर पर डेटा स्टोर करना, सॉफ्टवेयर चलाना और कंप्यूटर संसाधन उपयोग करना, बजाय सब कुछ अपनी लोकल हार्ड डिस्क में रखने के। इसके तीन प्रमुख सर्विस मॉडल हैं: IaaS (Infrastructure), PaaS (Platform) और SaaS (Software as a Service, जैसे Gmail या Office 365)। Google Drive, Microsoft OneDrive और Dropbox लोकप्रिय क्लाउड स्टोरेज ड्राइव हैं जो फ़ाइलों को मोबाइल, लैपटॉप और ऑफिस पीसी पर स्वचालित रूप से सिंक (Sync) रखते हैं।',
        en: 'Cloud computing delivers data storage, software applications, and computing power over the internet from remote data centers instead of storing everything on a single local hard drive. It operates through three primary service models: IaaS (Infrastructure as a Service), PaaS (Platform as a Service), and SaaS (Software as a Service, such as Gmail or Microsoft 365). Google Drive, OneDrive, and Dropbox are widely used cloud drives that automatically synchronize folders across phones, laptops, and office desktops.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Google Drive: मुफ्त 15 GB स्टोरेज (Gmail व Photos के साथ साझा)।',
          en: 'Google Drive: 15 GB free storage shared across Gmail, Drive, and Photos.',
        ),
        BilingualText(
          hi: 'Microsoft OneDrive: Windows 10/11 में इनबिल्ट, 5 GB मुफ्त स्टोरेज।',
          en: 'Microsoft OneDrive: built directly into Windows 10/11 with 5 GB free tier.',
        ),
        BilingualText(
          hi: 'वर्ज़न हिस्ट्री (Version History): गलती से बदली गई फ़ाइल का पुराना रूप वापस पा सकते हैं।',
          en: 'Version History allows rolling back accidentally overwritten documents.',
        ),
      ],
      advantages: [
        BilingualText(
          hi: 'कहीं से भी, किसी भी डिवाइस पर डेटा एक्सेस संभव।',
          en: 'Access files securely from any authorized device worldwide.',
        ),
        BilingualText(
          hi: 'लैपटॉप चोरी या हार्ड डिस्क खराब होने पर भी डेटा सुरक्षित रहता है।',
          en: 'Data remains protected even if a laptop is lost or its drive fails.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'तेज़ और स्थिर इंटरनेट कनेक्शन की आवश्यकता होती है।',
          en: 'Depends on a reliable internet connection for syncing and downloads.',
        ),
        BilingualText(
          hi: 'मुफ्त स्टोरेज सीमित होता है; अतिरिक्त जगह के लिए सदस्यता लेनी पड़ती है।',
          en: 'Free tiers have storage caps; larger teams need paid subscriptions.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n11',
      tag: BilingualText(hi: 'सुरक्षा नियंत्रण', en: 'Permissions'),
      heading: BilingualText(
        hi: '11. शेयरिंग परमिशन और एक्सेस कंट्रोल (RBAC)',
        en: '11. Sharing Permissions and Access Control',
      ),
      content: BilingualText(
        hi: 'क्लाउड ड्राइव या ऑफिस नेटवर्क फ़ोल्डर में डेटा साझा करते समय सही परमिशन तय करना अत्यंत आवश्यक है ताकि संवेदनशील जानकारी गलती से न बदले या लीक न हो। सामान्यतः तीन मुख्य भूमिकाएँ होती हैं: Viewer (केवल देख व पढ़ सकते हैं), Commenter (टिप्पणी या सुझाव दे सकते हैं) और Editor (सीधे संशोधन व हटाने की अनुमति)। इसके अलावा आप लिंक की पहुँच को "Restricted" (केवल नामित ईमेल) या "Anyone with the link" के रूप में नियंत्रित कर सकते हैं।',
        en: 'Assigning correct sharing permissions on cloud drives or office network folders prevents accidental edits and unauthorized data leaks. Most platforms offer three core permission levels: Viewer (read-only access), Commenter (can add remarks or suggestions without altering text), and Editor (full permission to modify content). Administrators also choose link visibility between Restricted (named email accounts only) and Anyone with the link for broader distribution.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'न्यूनतम विशेषाधिकार सिद्धांत (Least Privilege): केवल आवश्यक अनुमति ही दें।',
          en: 'Principle of Least Privilege: grant only the minimum access required for the task.',
        ),
        BilingualText(
          hi: 'अस्थायी साझेदारी के लिए समाप्ति तिथि (Expiry Date) अवश्य सेट करें।',
          en: 'Set an expiration date when sharing confidential files temporarily.',
        ),
        BilingualText(
          hi: 'प्रोजेक्ट पूरा होने पर बाहरी सहयोगियों की पहुँच तुरंत हटाएँ (Revoke)।',
          en: 'Revoke external collaborators\' access promptly once a project concludes.',
        ),
      ],
    ),
    NoteSection(
      id: 'dca_7_n12',
      tag: BilingualText(hi: 'टीमवर्क', en: 'Collaboration'),
      heading: BilingualText(
        hi: '12. रियल-टाइम ऑनलाइन सहयोग और कार्यप्रवाह',
        en: '12. Real-Time Online Collaboration Workflows',
      ),
      content: BilingualText(
        hi: 'पहले एक रिपोर्ट बनाने के लिए ईमेल पर बार-बार Final_v1, Final_v2 फ़ाइलें भेजनी पड़ती थीं। आज Google Docs, Google Sheets, Microsoft 365 Online और शेयर किए गए Workspace की मदद से कई कर्मचारी एक ही समय में एक ही दस्तावेज़ पर काम कर सकते हैं। हर व्यक्ति का लाइव कर्सर नाम सहित दिखाई देता है, कमेंट में `@email` लिखकर टास्क सौंपे जा सकते हैं और "Suggesting Mode" से बदलावों को स्वीकार या अस्वीकार किया जा सकता है।',
        en: 'Older office workflows relied on emailing endless attachments named Final_v1 and Final_v2 back and forth. Modern cloud suites like Google Workspace and Microsoft 365 Online allow multiple team members to edit the exact same document simultaneously. Each collaborator\'s live cursor is tagged by name, comments support `@mentions` to assign action items, and Suggesting Mode (or Track Changes) lets managers approve or reject edits cleanly.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'ऑटो-सेव: हर अक्षर टाइप होते ही क्लाउड पर तुरंत सहेजा जाता है।',
          en: 'Auto-save preserves every keystroke immediately in the cloud.',
        ),
        BilingualText(
          hi: 'कमेंट थ्रेड और "Resolve" बटन से फ़ीडबैक ट्रैक करना सरल होता है।',
          en: 'Comment threads with Resolve status keep review feedback organized.',
        ),
        BilingualText(
          hi: 'ऑफ़लाइन मोड सक्षम करके बिना इंटरनेट के भी Google Docs/Drive पर काम संभव है।',
          en: 'Enabling Offline Mode permits editing even during brief internet outages.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'IP एड्रेस (IP Address)', en: 'IP Address'),
      definition: BilingualText(
        hi: 'नेटवर्क पर प्रत्येक डिवाइस को दिया जाने वाला विशिष्ट संख्यात्मक लॉजिकल पता।',
        en: 'A unique numerical logical address assigned to every device on a network.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'DNS', en: 'DNS (Domain Name System)'),
      definition: BilingualText(
        hi: 'वह प्रणाली जो मनुष्य-पठनीय डोमेन नामों को कंप्यूटर-पठनीय IP एड्रेस में अनुवादित करती है।',
        en: 'The system that translates human-readable domain names into IP addresses.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'MAC एड्रेस', en: 'MAC Address'),
      definition: BilingualText(
        hi: 'नेटवर्क कार्ड (NIC) में निर्माता द्वारा अंकित 48-बिट स्थायी भौतिक पता।',
        en: 'A permanent 48-bit physical hardware address burned into a network card.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'बैंडविड्थ (Bandwidth)', en: 'Bandwidth'),
      definition: BilingualText(
        hi: 'किसी नेटवर्क कनेक्शन की प्रति सेकंड अधिकतम डेटा ट्रांसफर क्षमता (Mbps या Gbps में)।',
        en: 'The maximum data transfer capacity of a connection per second (Mbps/Gbps).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'DHCP', en: 'DHCP'),
      definition: BilingualText(
        hi: 'एक नेटवर्क सेवा जो नए जुड़ने वाले डिवाइस को स्वतः IP एड्रेस प्रदान करती है।',
        en: 'Dynamic Host Configuration Protocol; automatically assigns IP settings to devices.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ISP', en: 'ISP (Internet Service Provider)'),
      definition: BilingualText(
        hi: 'इंटरनेट सेवा प्रदान करने वाली कंपनी, जैसे Jio, Airtel, BSNL आदि।',
        en: 'A company that provides internet connectivity, such as Jio, Airtel, or BSNL.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सिंक्रनाइज़ेशन (Sync)', en: 'Cloud Synchronization'),
      definition: BilingualText(
        hi: 'क्लाउड सर्वर और आपके विभिन्न डिवाइसों की फ़ाइलों को स्वतः एक जैसा अद्यतन रखना।',
        en: 'Automatically keeping files identical across cloud servers and linked devices.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'लेटेंसी (Latency / Ping)', en: 'Latency (Ping)'),
      definition: BilingualText(
        hi: 'डेटा पैकेट को सर्वर तक जाने और उत्तर वापस आने में लगा समय (मिलीसेकंड में)।',
        en: 'Round-trip delay for a data packet to reach a destination and return (in ms).',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'LAN, MAN और WAN की तुलना',
        en: 'Comparison of LAN, MAN, and WAN',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'LAN', en: 'LAN'),
        BilingualText(hi: 'MAN', en: 'MAN'),
        BilingualText(hi: 'WAN', en: 'WAN'),
      ],
      rows: [
        [
          BilingualText(hi: 'भौगोलिक क्षेत्र', en: 'Coverage Area'),
          BilingualText(hi: 'एक कमरा / इमारत', en: 'Room / Building'),
          BilingualText(hi: 'एक शहर / बड़ा कैंपस', en: 'City / Large Campus'),
          BilingualText(hi: 'देश / महाद्वीप / विश्व', en: 'Country / Global'),
        ],
        [
          BilingualText(hi: 'डेटा गति', en: 'Typical Speed'),
          BilingualText(hi: 'बहुत तेज़ (1–10 Gbps)', en: 'Very High (1–10 Gbps)'),
          BilingualText(hi: 'मध्यम–उच्च', en: 'Moderate–High'),
          BilingualText(hi: 'सापेक्षिक रूप से धीमी', en: 'Relatively Lower'),
        ],
        [
          BilingualText(hi: 'स्वामित्व', en: 'Ownership'),
          BilingualText(hi: 'निजी संगठन', en: 'Single Organization'),
          BilingualText(hi: 'निजी या सरकारी निकाय', en: 'Private or Municipal'),
          BilingualText(hi: 'ISP / बहुराष्ट्रीय संघ', en: 'ISPs / Consortiums'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Example'),
          BilingualText(hi: 'कंप्यूटर लैब', en: 'Office Computer Lab'),
          BilingualText(hi: 'शहर का केबल नेटवर्क', en: 'City Cable/Fiber Grid'),
          BilingualText(hi: 'इंटरनेट', en: 'The Internet'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Hub, Switch और Router में अंतर',
        en: 'Difference Between Hub, Switch, and Router',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Hub', en: 'Hub'),
        BilingualText(hi: 'Switch', en: 'Switch'),
        BilingualText(hi: 'Router', en: 'Router'),
      ],
      rows: [
        [
          BilingualText(hi: 'मुख्य कार्य', en: 'Primary Role'),
          BilingualText(hi: 'सभी पोर्ट पर ब्रॉडकास्ट', en: 'Broadcasts to all ports'),
          BilingualText(hi: 'MAC द्वारा लक्षित डेटा भेजना', en: 'Unicast using MAC table'),
          BilingualText(hi: 'अलग नेटवर्क के बीच रूटिंग', en: 'Routes between networks'),
        ],
        [
          BilingualText(hi: 'उपयोगी एड्रेस', en: 'Address Used'),
          BilingualText(hi: 'कोई नहीं (सिग्नल)', en: 'None (raw signal)'),
          BilingualText(hi: 'MAC एड्रेस', en: 'MAC Address'),
          BilingualText(hi: 'IP एड्रेस', en: 'IP Address'),
        ],
        [
          BilingualText(hi: 'दक्षता व सुरक्षा', en: 'Efficiency'),
          BilingualText(hi: 'कम (अधिक टकराव)', en: 'Low (high collision)'),
          BilingualText(hi: 'उच्च (LAN में मानक)', en: 'High (LAN standard)'),
          BilingualText(hi: 'उच्च (नेटवर्क विभाजन)', en: 'High (subnet isolation)'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'एक आधुनिक ऑफिस नेटवर्क और इंटरनेट संरचना',
        en: 'Modern Office Network & Internet Architecture',
      ),
      ascii: '''[ Internet / Cloud ]
        |
   ( Fiber Line )
        |
   [  Modem  ]
        |
   [  Router ]  (IP: 192.168.1.1, DHCP + Wi-Fi AP)
    /      \\
[Switch]  ((Wi-Fi)) ---> [ Laptop ] [ Phone ]
 /  |  \\
PC1 PC2 [Network Printer]''',
      caption: BilingualText(
        hi: 'मॉडेम ISP लाइन को जोड़ता है, राउटर IP बाँटता है और स्विच सभी वायर्ड ऑफिस सिस्टम व प्रिंटर को आपस में जोड़ता है।',
        en: 'The modem terminates the ISP line, the router handles IP/DHCP and routing, and the switch links wired PCs and printers.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'प्रमुख नेटवर्क टोपोलॉजी का आरेख',
        en: 'Visual Comparison of Common Topologies',
      ),
      ascii: '''   STAR Topology             BUS Topology            MESH Topology
      [PC1]                [PC1]   [PC3]            [PC1]---[PC2]
        |                    |       |                | \\   / |
[PC4]-[SW]-[PC2]      =======+===+===+===             |   X   |
        |                        |                    | /   \\ |
      [PC3]                    [PC2]                [PC4]---[PC3]''',
      caption: BilingualText(
        hi: 'Star में केंद्रीय स्विच, Bus में मुख्य बैकबोन केबल और Mesh में प्रत्येक नोड के बीच सीधे लिंक होते हैं।',
        en: 'Star centers on a switch, Bus uses one shared backbone cable, and Mesh provides redundant direct links.',
      ),
    ),
  ],
  shortcuts: [
    'Windows + R → ncpa.cpl : नेटवर्क कनेक्शन एडॉप्टर सेटिंग्स सीधे खोलें (Open Network Connections)',
    'Ctrl + Shift + T : ब्राउज़र में गलती से बंद हुआ अंतिम टैब पुनः खोलें (Reopen closed tab)',
    'Ctrl + L / Alt + D : ब्राउज़र के एड्रेस बार में सीधे कर्सर ले जाएँ (Focus URL bar)',
    'Ctrl + K (Google Docs/Word) : चयनित टेक्स्ट पर हाइपरलिंक जोड़ें (Insert hyperlink)',
    'Ctrl + Alt + M (Google Docs) : चयनित भाग पर नई टिप्पणी जोड़ें (Insert comment)',
    'ipconfig /all : IP, MAC एड्रेस, DHCP और DNS सर्वर की पूरी जानकारी देखें',
    'ping 127.0.0.1 : लोकल TCP/IP स्टैक की जाँच (Loopback self-test)',
    'Shift + F5 (ब्राउज़र) / Ctrl + F5 : कैश छोड़कर वेब पेज को हार्ड-रीलोड करें (Hard refresh)',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कंप्यूटर नेटवर्क संसाधन साझा करने, लागत घटाने और केंद्रीकृत बैकअप के लिए आवश्यक है।',
      en: 'Networks enable resource sharing, lower costs, and centralized data backups.',
    ),
    BilingualText(
      hi: 'भौगोलिक दायरे के अनुसार नेटवर्क PAN, LAN, MAN और WAN में वर्गीकृत होते हैं।',
      en: 'Networks scale from PAN and LAN up to city-wide MAN and global WAN.',
    ),
    BilingualText(
      hi: 'Star टोपोलॉजी आधुनिक ऑफिस LAN में सबसे अधिक विश्वसनीय और सरल रखरखाव वाली होती है।',
      en: 'Star topology is the preferred LAN design for easy fault isolation and maintenance.',
    ),
    BilingualText(
      hi: 'मॉडेम सिग्नल बदलता है, स्विच MAC पर डेटा भेजता है और राउटर IP से नेटवर्क जोड़ता है।',
      en: 'Modems convert ISP signals, switches forward via MAC, and routers route via IP.',
    ),
    BilingualText(
      hi: 'DNS डोमेन नाम को IP एड्रेस में बदलता है; HTTPS (पोर्ट 443) सुरक्षित एन्क्रिप्टेड वेब ट्रैफ़िक प्रदान करता है।',
      en: 'DNS maps domains to IP addresses; HTTPS (port 443) secures web communication.',
    ),
    BilingualText(
      hi: 'CMD में `ipconfig`, `ping`, `tracert` और `nslookup` नेटवर्क समस्या खोजने के प्राथमिक उपकरण हैं।',
      en: 'CMD tools like `ipconfig`, `ping`, `tracert`, and `nslookup` speed up fault diagnosis.',
    ),
    BilingualText(
      hi: 'क्लाउड ड्राइव (Google Drive, OneDrive) स्वचालित सिंक और वर्ज़न हिस्ट्री प्रदान करती हैं।',
      en: 'Cloud drives offer cross-device synchronization, backup resilience, and version history.',
    ),
    BilingualText(
      hi: 'फ़ाइल साझा करते समय Viewer, Commenter और Editor परमिशन का विवेकपूर्ण उपयोग करना चाहिए।',
      en: 'Always apply least-privilege sharing permissions: Viewer, Commenter, or Editor.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_7_p1',
      title: BilingualText(
        hi: 'CMD द्वारा नेटवर्क निदान और IP/DNS रिपोर्ट तैयार करना',
        en: 'Network Diagnostics & IP/DNS Report Using CMD',
      ),
      objective: BilingualText(
        hi: 'कंप्यूटर के IPv4/MAC एड्रेस, डिफ़ॉल्ट गेटवे, DNS सर्वर और इंटरनेट कनेक्टिविटी की जाँच करना।',
        en: 'Inspect the workstation\'s IPv4/MAC address, gateway, DNS server, and test internet reachability.',
      ),
      toolName: 'Windows Command Prompt (CMD)',
      duration: '25 Minutes',
      steps: [
        BilingualText(
          hi: 'Windows + R दबाएँ, `cmd` टाइप करें और Enter दबाकर Command Prompt खोलें।',
          en: 'Press Windows + R, type `cmd`, and press Enter to open Command Prompt.',
        ),
        BilingualText(
          hi: '`ipconfig /all` चलाएँ और अपना IPv4 Address, Subnet Mask, Default Gateway, DNS Server व Physical (MAC) Address नोट करें।',
          en: 'Run `ipconfig /all` and record your IPv4 Address, Subnet Mask, Default Gateway, DNS Server, and Physical (MAC) Address.',
        ),
        BilingualText(
          hi: '`ping 127.0.0.1` चलाकर लोकल TCP/IP स्टैक की पुष्टि करें।',
          en: 'Run `ping 127.0.0.1` to confirm the local TCP/IP stack functions properly.',
        ),
        BilingualText(
          hi: '`ping -n 4 8.8.8.8` चलाकर सीधे IP आधारित इंटरनेट कनेक्टिविटी और औसत लेटेंसी (ms) दर्ज करें।',
          en: 'Run `ping -n 4 8.8.8.8` to verify IP-level internet connectivity and note average latency in ms.',
        ),
        BilingualText(
          hi: '`nslookup www.india.gov.in` चलाकर देखें कि कौन-सा DNS सर्वर इस डोमेन का IP लौटाता है।',
          en: 'Execute `nslookup www.india.gov.in` and observe which DNS server resolves the domain.',
        ),
        BilingualText(
          hi: 'आउटपुट को `ipconfig /all > network_report.txt` द्वारा डेस्कटॉप/दस्तावेज़ में सेव करके सत्यापित करें।',
          en: 'Save the configuration snapshot using `ipconfig /all > network_report.txt` and open it in Notepad.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सभी नेटवर्क पैरामीटर और सफल ping (0% packet loss) के साथ `network_report.txt` फ़ाइल तैयार मिलेगी।',
        en: 'A saved `network_report.txt` file containing accurate IP/MAC/DNS details and verified 0% packet loss pings.',
      ),
    ),
    PracticalTask(
      id: 'dca_7_p2',
      title: BilingualText(
        hi: 'क्लाउड ड्राइव फ़ोल्डर बनाना, शेयरिंग परमिशन और रियल-टाइम सहयोग',
        en: 'Cloud Drive Folder Setup, Permissions & Live Collaboration',
      ),
      objective: BilingualText(
        hi: 'Google Drive या OneDrive पर प्रोजेक्ट फ़ोल्डर बनाकर अलग-अलग भूमिकाओं (Viewer/Commenter/Editor) के साथ साझा करना।',
        en: 'Create a shared project folder on Google Drive or OneDrive and configure Viewer, Commenter, and Editor permissions.',
      ),
      toolName: 'Google Drive / OneDrive & Google Docs',
      duration: '30 Minutes',
      steps: [
        BilingualText(
          hi: 'ब्राउज़र में Google Drive खोलें और `DCA_Team_Project` नाम से एक नया फ़ोल्डर बनाएँ।',
          en: 'Open Google Drive in a browser and create a new folder named `DCA_Team_Project`.',
        ),
        BilingualText(
          hi: 'फ़ोल्डर के भीतर एक नया Google Doc (`Monthly_Report`) बनाएँ और तीन अनुभागों का मसौदा लिखें।',
          en: 'Inside the folder, create a Google Doc named `Monthly_Report` with three structured section headings.',
        ),
        BilingualText(
          hi: 'Share बटन पर क्लिक करें; पहले सहपाठी को `Editor` और दूसरे सहपाठी को `Viewer` परमिशन दें।',
          en: 'Click Share; assign `Editor` role to partner A and `Viewer` role to partner B using their email IDs.',
        ),
        BilingualText(
          hi: 'General Access को "Restricted" से बदलकर जाँचें और फिर केवल सुरक्षा के लिए पुनः "Restricted" सेट करें।',
          en: 'Verify General Access settings and enforce "Restricted" mode so only invited accounts can open the file.',
        ),
        BilingualText(
          hi: 'Editing से "Suggesting" मोड चुनकर एक वाक्य संशोधित करें और `@email` के साथ एक टिप्पणी (Comment) जोड़ें।',
          en: 'Switch from Editing to "Suggesting" mode, propose one text edit, and leave a comment using `@email`.',
        ),
        BilingualText(
          hi: 'File → Version History → See version history में जाकर दस्तावेज़ के पिछले संस्करण को देखें।',
          en: 'Open File → Version History → See version history to inspect earlier timestamped revisions.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'एक सुव्यवस्थित क्लाउड फ़ोल्डर, सही रोल-आधारित परमिशन, कमेंट थ्रेड और ट्रैक किया हुआ वर्ज़न इतिहास।',
        en: 'An organized cloud folder with role-based permissions, active comment review thread, and tracked version history.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि किसी लैब के कंप्यूटर में Wi-Fi जुड़ा दिख रहा है लेकिन ब्राउज़र में कोई वेबसाइट नहीं खुल रही, तो आप CMD से क्या जाँच करेंगे?',
        en: 'If a lab PC shows Wi-Fi connected but no website opens in the browser, how will you diagnose it using CMD?',
      ),
      answer: BilingualText(
        hi: 'पहले `ipconfig` से जाँचेंगे कि वैध IP (192.168.x.x) मिला है या नहीं (APIPA 169.254.x.x नहीं होना चाहिए)। फिर `ping 8.8.8.8` चलाकर देखेंगे कि इंटरनेट पहुँच है या नहीं। यदि IP पर ping सफल है पर डोमेन पर असफल, तो यह DNS समस्या है; ऐसे में `ipconfig /flushdns` चलाकर DNS सेटिंग (जैसे 8.8.8.8) की जाँच करेंगे।',
        en: 'First run `ipconfig` to ensure the PC received a valid LAN IP (not a self-assigned 169.254.x.x APIPA address). Next run `ping 8.8.8.8` to verify IP connectivity. If numeric ping succeeds while domain names fail, the fault is DNS—run `ipconfig /flushdns` and verify DNS server settings such as 8.8.8.8.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Google Drive पर किसी संवेदनशील वेतन शीट (Salary Sheet) को टीम के लिए साझा करते समय कौन-सी सेटिंग्स अपनाएँगे?',
        en: 'Which sharing settings should be configured when sharing a confidential Salary Sheet on Google Drive?',
      ),
      answer: BilingualText(
        hi: 'General Access को हमेशा "Restricted" रखें ताकि लिंक फ़ॉरवर्ड होने पर कोई अनधिकृत व्यक्ति न खोल सके। केवल HR अधिकारी को Editor, प्रबंधन को Viewer/Commenter परमिशन दें और गैर-ज़रूरी डाउनलोड/प्रिंट रोकने के लिए "Disable options to download, print, and copy" विकल्प सक्रिय करें।',
        en: 'Keep General Access set to "Restricted" so forwarded links cannot be opened by outsiders. Grant Editor access only to HR staff, Viewer/Commenter to reviewers, and enable the setting to prevent viewers from downloading, printing, or copying sensitive data.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'ऑफिस के 10 कंप्यूटरों को जोड़ने के लिए आप Hub और Switch में से किसे चुनेंगे और क्यों?',
        en: 'Between a Hub and a Switch, which device would you select to connect 10 office PCs and why?',
      ),
      answer: BilingualText(
        hi: 'मैं Switch चुनूँगा क्योंकि यह प्रत्येक डिवाइस का MAC एड्रेस सीखकर डेटा केवल लक्षित कंप्यूटर को भेजता है। इससे अनावश्यक ट्रैफ़िक व पैकेट टकराव (Collision) समाप्त होते हैं, नेटवर्क की गति तेज़ रहती है और डेटा सुरक्षा Hub की तुलना में कहीं बेहतर होती है।',
        en: 'I would choose a Switch because it learns each device\'s MAC address and forwards frames solely to the destination port. This eliminates unnecessary broadcast traffic and collisions, boosts throughput, and offers stronger security than a Hub.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'dca_7_q1',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक ही इमारत या कंप्यूटर लैब के कंप्यूटरों को जोड़ने वाला नेटवर्क क्या कहलाता है?',
        en: 'Which type of network connects computers inside a single building or lab?',
      ),
      options: [
        BilingualText(hi: 'WAN', en: 'WAN'),
        BilingualText(hi: 'LAN', en: 'LAN'),
        BilingualText(hi: 'MAN', en: 'MAN'),
        BilingualText(hi: 'PAN', en: 'PAN'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'LAN (Local Area Network) एक कमरे, लैब या इमारत के सीमित क्षेत्र में उच्च गति पर काम करता है।',
        en: 'A LAN (Local Area Network) connects devices within a limited area such as a single room, lab, or building.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q2',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इंटरनेट किस प्रकार के नेटवर्क का सबसे बड़ा उदाहरण है?',
        en: 'The Internet is the largest example of which network type?',
      ),
      options: [
        BilingualText(hi: 'LAN', en: 'LAN'),
        BilingualText(hi: 'PAN', en: 'PAN'),
        BilingualText(hi: 'WAN', en: 'WAN'),
        BilingualText(hi: 'CAN', en: 'CAN'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'WAN (Wide Area Network) देशों और महाद्वीपों तक फैला होता है, जैसे वैश्विक इंटरनेट।',
        en: 'A WAN (Wide Area Network) spans countries and continents; the global internet is its prime example.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q3',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किस टोपोलॉजी में सभी कंप्यूटर एक केंद्रीय स्विच या हब से जुड़े होते हैं?',
        en: 'In which topology do all computers connect to a central switch or hub?',
      ),
      options: [
        BilingualText(hi: 'Star टोपोलॉजी', en: 'Star topology'),
        BilingualText(hi: 'Bus टोपोलॉजी', en: 'Bus topology'),
        BilingualText(hi: 'Ring टोपोलॉजी', en: 'Ring topology'),
        BilingualText(hi: 'Mesh टोपोलॉजी', en: 'Mesh topology'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Star टोपोलॉजी में प्रत्येक नोड केंद्रीय स्विच/हब से अलग केबल द्वारा जुड़ा होता है।',
        en: 'In a Star topology, every node connects individually to a central switch or hub.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q4',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'किस टोपोलॉजी की एक मुख्य बैकबोन केबल टूटने पर पूरा नेटवर्क बंद हो जाता है?',
        en: 'In which topology does a single backbone cable break bring down the entire network?',
      ),
      options: [
        BilingualText(hi: 'Star', en: 'Star'),
        BilingualText(hi: 'Mesh', en: 'Mesh'),
        BilingualText(hi: 'Hybrid', en: 'Hybrid'),
        BilingualText(hi: 'Bus', en: 'Bus'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'Bus टोपोलॉजी में सभी डिवाइस एक ही साझा मुख्य केबल से जुड़े होते हैं।',
        en: 'Bus topology relies on one shared backbone cable; any break disrupts communication for all nodes.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q5',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा उपकरण MAC एड्रेस के आधार पर डेटा केवल लक्षित कंप्यूटर को भेजता है?',
        en: 'Which networking device forwards frames solely to the destination port using MAC addresses?',
      ),
      options: [
        BilingualText(hi: 'Hub', en: 'Hub'),
        BilingualText(hi: 'Repeater', en: 'Repeater'),
        BilingualText(hi: 'Switch', en: 'Switch'),
        BilingualText(hi: 'Modem', en: 'Modem'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Switch एक स्मार्ट डिवाइस है जो MAC एड्रेस टेबल देखकर यूनिकास्ट डिलीवरी करता है।',
        en: 'A Switch maintains a MAC address table to send frames directly to the target workstation.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q6',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'MODEM का पूर्ण रूप क्या है?',
        en: 'What is the full form of MODEM?',
      ),
      options: [
        BilingualText(hi: 'Modulator-Demodulator', en: 'Modulator-Demodulator'),
        BilingualText(hi: 'Modular Device Manager', en: 'Modular Device Manager'),
        BilingualText(hi: 'Modern Digital Email Mailer', en: 'Modern Digital Email Mailer'),
        BilingualText(hi: 'Media Output Data Exchange', en: 'Media Output Data Exchange'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'मॉडेम डिजिटल सिग्नल को एनालॉग (मॉड्यूलेट) और एनालॉग को डिजिटल (डीमॉड्यूलेट) करता है।',
        en: 'A modem modulates digital data for line transmission and demodulates incoming signals back to digital.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q7',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'दो अलग-अलग नेटवर्क (जैसे LAN और इंटरनेट) के बीच पैकेट रूट करने वाला उपकरण कौन-सा है?',
        en: 'Which device routes data packets between two different networks such as a LAN and the internet?',
      ),
      options: [
        BilingualText(hi: 'Repeater', en: 'Repeater'),
        BilingualText(hi: 'Router', en: 'Router'),
        BilingualText(hi: 'Hub', en: 'Hub'),
        BilingualText(hi: 'NIC', en: 'NIC'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'राउटर IP एड्रेस के आधार पर नेटवर्क सीमाओं के पार पैकेट का सर्वश्रेष्ठ मार्ग तय करता है।',
        en: 'A Router inspects IP addresses to forward packets across distinct network boundaries.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q8',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सबसे तेज़ और इलेक्ट्रोमैग्नेटिक व्यवधान से मुक्त केबल माध्यम कौन-सा है?',
        en: 'Which wired medium offers the highest speed and immunity to electromagnetic interference?',
      ),
      options: [
        BilingualText(hi: 'Coaxial केबल', en: 'Coaxial cable'),
        BilingualText(hi: 'UTP Cat5 केबल', en: 'UTP Cat5 cable'),
        BilingualText(hi: 'Fiber Optic केबल', en: 'Fiber Optic cable'),
        BilingualText(hi: 'Telephone केबल', en: 'Telephone cable'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'फाइबर ऑप्टिक प्रकाश तरंगों के माध्यम से डेटा भेजता है इसलिए इसमें सिग्नल लॉस व व्यवधान नगण्य होता है।',
        en: 'Fiber optic cables transmit light pulses through glass strands, avoiding electrical interference.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q9',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'IPv4 एड्रेस कितने बिट का होता है?',
        en: 'How many bits long is an IPv4 address?',
      ),
      options: [
        BilingualText(hi: '16 बिट', en: '16 bits'),
        BilingualText(hi: '32 बिट', en: '32 bits'),
        BilingualText(hi: '48 बिट', en: '48 bits'),
        BilingualText(hi: '128 बिट', en: '128 bits'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'IPv4 पता 32 बिट (4 ऑक्टेट) का होता है, जबकि IPv6 पता 128 बिट का होता है।',
        en: 'An IPv4 address is 32 bits (four 8-bit octets), whereas IPv6 is 128 bits.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q10',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा एक वैध प्राइवेट IPv4 एड्रेस है?',
        en: 'Which of the following is a valid private IPv4 address?',
      ),
      options: [
        BilingualText(hi: '192.168.10.25', en: '192.168.10.25'),
        BilingualText(hi: '8.8.8.8', en: '8.8.8.8'),
        BilingualText(hi: '300.12.4.1', en: '300.12.4.1'),
        BilingualText(hi: '142.250.193.78', en: '142.250.193.78'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: '192.168.0.0 से 192.168.255.255 की रेंज LAN के लिए आरक्षित प्राइवेट IP रेंज है।',
        en: 'The 192.168.0.0–192.168.255.255 block is reserved for private internal LANs.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q11',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सी सेवा डोमेन नाम (जैसे google.com) को IP एड्रेस में बदलती है?',
        en: 'Which service translates domain names such as google.com into IP addresses?',
      ),
      options: [
        BilingualText(hi: 'DHCP', en: 'DHCP'),
        BilingualText(hi: 'FTP', en: 'FTP'),
        BilingualText(hi: 'SMTP', en: 'SMTP'),
        BilingualText(hi: 'DNS', en: 'DNS'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'DNS (Domain Name System) इंटरनेट की डायरेक्टरी की तरह डोमेन को IP में हल करता है।',
        en: 'DNS (Domain Name System) resolves human-friendly domain names into numeric IP addresses.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q12',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'HTTPS प्रोटोकॉल सामान्यतः किस डिफ़ॉल्ट पोर्ट नंबर का उपयोग करता है?',
        en: 'Which default port number does the HTTPS protocol use?',
      ),
      options: [
        BilingualText(hi: '21', en: '21'),
        BilingualText(hi: '80', en: '80'),
        BilingualText(hi: '443', en: '443'),
        BilingualText(hi: '25', en: '25'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'HTTP पोर्ट 80 पर और एन्क्रिप्टेड HTTPS पोर्ट 443 पर कार्य करता है।',
        en: 'HTTP uses port 80, while secure encrypted HTTPS uses port 443.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q13',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ईमेल भेजने (Outgoing Mail) के लिए कौन-सा प्रोटोकॉल प्रयोग होता है?',
        en: 'Which protocol is used for sending outgoing email?',
      ),
      options: [
        BilingualText(hi: 'SMTP', en: 'SMTP'),
        BilingualText(hi: 'POP3', en: 'POP3'),
        BilingualText(hi: 'HTTP', en: 'HTTP'),
        BilingualText(hi: 'FTP', en: 'FTP'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'SMTP (Simple Mail Transfer Protocol) संदेश भेजने के लिए उपयोग होता है।',
        en: 'SMTP (Simple Mail Transfer Protocol) handles outgoing email transmission.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q14',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows CMD में स्वयं के IP और डिफ़ॉल्ट गेटवे देखने के लिए कौन-सा कमांड चलता है?',
        en: 'Which Windows CMD command displays your IP address and default gateway?',
      ),
      options: [
        BilingualText(hi: 'dir /w', en: 'dir /w'),
        BilingualText(hi: 'ipconfig', en: 'ipconfig'),
        BilingualText(hi: 'chkdsk', en: 'chkdsk'),
        BilingualText(hi: 'format', en: 'format'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`ipconfig` वर्तमान नेटवर्क इंटरफ़ेस के IP, सबनेट मास्क और गेटवे को दर्शाता है।',
        en: '`ipconfig` lists active adapter IPv4/IPv6 addresses, subnet mask, and default gateway.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q15',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा कमांड जाँचता है कि डेटा पैकेट किसी वेबसाइट या IP तक पहुँच रहे हैं या नहीं?',
        en: 'Which command tests whether packets can reach a remote host or IP address?',
      ),
      options: [
        BilingualText(hi: 'cls', en: 'cls'),
        BilingualText(hi: 'rename', en: 'rename'),
        BilingualText(hi: 'ping', en: 'ping'),
        BilingualText(hi: 'copy', en: 'copy'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '`ping` ICMP पैकेट भेजकर कनेक्टिविटी और लेटेंसी (ms) की जाँच करता है।',
        en: '`ping` sends ICMP echo requests to test host reachability and latency.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q16',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Loopback परीक्षण (Self-test) के लिए कौन-सा IPv4 पता आरक्षित होता है?',
        en: 'Which IPv4 address is reserved for loopback self-testing?',
      ),
      options: [
        BilingualText(hi: '192.168.0.1', en: '192.168.0.1'),
        BilingualText(hi: '10.0.0.1', en: '10.0.0.1'),
        BilingualText(hi: '255.255.255.0', en: '255.255.255.0'),
        BilingualText(hi: '127.0.0.1', en: '127.0.0.1'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: '127.0.0.1 को localhost या loopback एड्रेस कहा जाता है।',
        en: '127.0.0.1 refers to localhost and tests the machine\'s own TCP/IP stack.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q17',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Gmail और Google Docs क्लाउड कंप्यूटिंग के किस मॉडल के उदाहरण हैं?',
        en: 'Gmail and Google Docs are examples of which cloud service model?',
      ),
      options: [
        BilingualText(hi: 'SaaS', en: 'SaaS'),
        BilingualText(hi: 'BIOS', en: 'BIOS'),
        BilingualText(hi: 'LAN', en: 'LAN'),
        BilingualText(hi: 'NIC', en: 'NIC'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'SaaS (Software as a Service) में उपयोगकर्ता सीधे ब्राउज़र से तैयार सॉफ्टवेयर का उपयोग करते हैं।',
        en: 'SaaS (Software as a Service) delivers ready-to-use applications directly through a web browser.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q18',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सामान्यतः एक नए Google खाते के साथ Google Drive में कितना मुफ्त क्लाउड स्टोरेज मिलता है?',
        en: 'How much free shared cloud storage does a standard Google account include?',
      ),
      options: [
        BilingualText(hi: '2 GB', en: '2 GB'),
        BilingualText(hi: '15 GB', en: '15 GB'),
        BilingualText(hi: '50 GB', en: '50 GB'),
        BilingualText(hi: '100 GB', en: '100 GB'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'प्रत्येक Google खाते को 15 GB मुफ्त स्टोरेज मिलता है जो Drive, Gmail और Photos में साझा होता है।',
        en: 'Google provides 15 GB of free storage shared across Google Drive, Gmail, and Photos.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q19',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'क्लाउड फ़ाइल पर किस परमिशन वाला उपयोगकर्ता बदलाव तो नहीं कर सकता पर टिप्पणी जोड़ सकता है?',
        en: 'Which sharing permission allows adding feedback without directly altering document text?',
      ),
      options: [
        BilingualText(hi: 'Viewer', en: 'Viewer'),
        BilingualText(hi: 'Owner', en: 'Owner'),
        BilingualText(hi: 'Commenter', en: 'Commenter'),
        BilingualText(hi: 'Administrator', en: 'Administrator'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Commenter केवल टिप्पणियाँ व सुझाव दे सकता है; मूल टेक्स्ट बदलने का अधिकार Editor के पास होता है।',
        en: 'A Commenter can leave comments and suggestions, while only Editors can modify content directly.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_q20',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows 10/11 के साथ पहले से एकीकृत Microsoft की क्लाउड ड्राइव सेवा कौन-सी है?',
        en: 'Which Microsoft cloud storage service comes pre-integrated with Windows 10/11?',
      ),
      options: [
        BilingualText(hi: 'iCloud', en: 'iCloud'),
        BilingualText(hi: 'OneDrive', en: 'OneDrive'),
        BilingualText(hi: 'MegaBox', en: 'MegaBox'),
        BilingualText(hi: 'Paint Cloud', en: 'Paint Cloud'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'OneDrive Microsoft की क्लाउड ड्राइव है जो Windows File Explorer में सीधे सिंक होती है।',
        en: 'OneDrive is Microsoft\'s cloud drive, built straight into Windows File Explorer.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'dca_7_fb1',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ब्लूटूथ और मोबाइल हॉटस्पॉट ______ नेटवर्क के उदाहरण हैं।',
        en: 'Bluetooth and mobile hotspots are examples of a ______ network.',
      ),
      acceptedAnswers: ['pan', 'personal area network'],
      explanation: BilingualText(
        hi: 'PAN (Personal Area Network) कुछ मीटर की व्यक्तिगत दूरी में उपकरणों को जोड़ता है।',
        en: 'A PAN (Personal Area Network) connects personal gadgets within a few meters.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb2',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ईथरनेट केबल को कंप्यूटर से जोड़ने के लिए ______ कनेक्टर का उपयोग होता है।',
        en: 'An Ethernet cable connects to a computer NIC using an ______ connector.',
      ),
      acceptedAnswers: ['rj-45', 'rj45'],
      explanation: BilingualText(
        hi: 'RJ-45 (Registered Jack 45) 8-पिन कनेक्टर है जो Twisted Pair LAN केबल में लगता है।',
        en: 'RJ-45 is the standard 8-pin modular connector for twisted-pair Ethernet LAN cables.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb3',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'IPv6 एड्रेस की लंबाई ______ बिट होती है।',
        en: 'The length of an IPv6 address is ______ bits.',
      ),
      acceptedAnswers: ['128', '128 bits', '128 bit'],
      explanation: BilingualText(
        hi: 'IPv6 पते 128-बिट के होते हैं और हेक्साडेसिमल रूप में लिखे जाते हैं।',
        en: 'IPv6 addresses are 128 bits long and written in hexadecimal notation.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb4',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'नेटवर्क से जुड़ने वाले कंप्यूटरों को स्वतः IP एड्रेस प्रदान करने वाला प्रोटोकॉल ______ है।',
        en: 'The protocol that automatically assigns IP addresses to joining devices is ______.',
      ),
      acceptedAnswers: ['dhcp'],
      explanation: BilingualText(
        hi: 'DHCP (Dynamic Host Configuration Protocol) IP एड्रेस का स्वचालित वितरण करता है।',
        en: 'DHCP (Dynamic Host Configuration Protocol) handles dynamic IP allocation.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb5',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'URL का पूर्ण रूप Uniform Resource ______ है।',
        en: 'URL stands for Uniform Resource ______.',
      ),
      acceptedAnswers: ['locator'],
      explanation: BilingualText(
        hi: 'URL किसी वेब पेज या संसाधन के सटीक पते को दर्शाता है।',
        en: 'URL stands for Uniform Resource Locator, identifying web resources.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb6',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सर्वर पर फ़ाइल अपलोड और डाउनलोड करने का मानक प्रोटोकॉल ______ है।',
        en: 'The standard protocol for uploading and downloading files on a server is ______.',
      ),
      acceptedAnswers: ['ftp', 'sftp'],
      explanation: BilingualText(
        hi: 'FTP (File Transfer Protocol) और उसका सुरक्षित रूप SFTP फ़ाइल ट्रांसफ़र के लिए प्रयुक्त होते हैं।',
        en: 'FTP (or encrypted SFTP) transfers files between local computers and remote servers.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb7',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'पुराने या गलत DNS कैश को साफ़ करने के लिए `ipconfig /______` कमांड चलाया जाता है।',
        en: 'To clear stale DNS cache entries in Windows CMD, run `ipconfig /______`.',
      ),
      acceptedAnswers: ['flushdns'],
      explanation: BilingualText(
        hi: '`ipconfig /flushdns` DNS रिज़ॉल्वर कैश को खाली करके नई लुकअप करवाता है।',
        en: '`ipconfig /flushdns` purges the local DNS resolver cache.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb8',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'लैपटॉप या सर्वर के मध्य पैकेट के प्रत्येक राउटर हॉप को देखने के लिए ______ कमांड का उपयोग होता है।',
        en: 'The CMD utility that lists each router hop a packet traverses to a destination is ______.',
      ),
      acceptedAnswers: ['tracert', 'traceroute'],
      explanation: BilingualText(
        hi: 'Windows में `tracert` और Linux/macOS में `traceroute` मार्ग का हर हॉप दिखाता है।',
        en: '`tracert` (Windows) maps the exact route and delay of every hop to a target host.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb9',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'नेटवर्क कार्ड (NIC) में अंकित स्थायी 48-बिट हार्डवेयर पते को ______ एड्रेस कहते हैं।',
        en: 'The permanent 48-bit hardware address burned into a NIC is called a ______ address.',
      ),
      acceptedAnswers: ['mac', 'physical'],
      explanation: BilingualText(
        hi: 'MAC (Media Access Control) एड्रेस निर्माता द्वारा स्थायी रूप से दिया जाता है।',
        en: 'A MAC (Media Access Control) address uniquely identifies the physical network card.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_fb10',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कमज़ोर होते नेटवर्क सिग्नल को लंबी दूरी के लिए पुनः मज़बूत करने वाला उपकरण ______ कहलाता है।',
        en: 'The device that regenerates and strengthens weak network signals over long distances is a ______.',
      ),
      acceptedAnswers: ['repeater'],
      explanation: BilingualText(
        hi: 'Repeater सिग्नल की शक्ति बढ़ाकर केबल या वायरलेस की प्रभावी दूरी बढ़ाता है।',
        en: 'A repeater amplifies/regenerates attenuating signals to extend network reach.',
      ),
    ),
    // 10 True/False
    ExamQuestion(
      id: 'dca_7_tf1',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Hub एक स्मार्ट डिवाइस है जो डेटा केवल सही लक्षित पोर्ट पर भेजता है।',
        en: 'A Hub is an intelligent device that sends data solely to the intended port.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Hub सभी पोर्ट पर ब्रॉडकास्ट करता है; लक्षित यूनिकास्ट कार्य Switch करता है।',
        en: 'False. A hub broadcasts to every port; targeted forwarding is performed by a switch.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf2',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Star टोपोलॉजी में यदि एक PC की केबल कट जाए तो बाकी सभी PC सामान्य रूप से चलते रहते हैं।',
        en: 'In a Star topology, if one workstation\'s cable breaks, all other PCs continue working.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। हर PC की अपनी स्वतंत्र केबल केंद्रीय स्विच से जुड़ी होती है।',
        en: 'True. Each node has a dedicated cable to the central switch, isolating single-cable faults.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf3',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'IPv4 एड्रेस 128 बिट का होता है और IPv6 एड्रेस 32 बिट का होता है।',
        en: 'IPv4 addresses are 128 bits long while IPv6 addresses are 32 bits long.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। इसका उल्टा सही है: IPv4 = 32 बिट और IPv6 = 128 बिट।',
        en: 'False. It is the reverse: IPv4 is 32 bits and IPv6 is 128 bits.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf4',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'HTTPS वेबसाइटों पर भेजा गया डेटा SSL/TLS द्वारा एन्क्रिप्ट किया जाता है।',
        en: 'Data transmitted over HTTPS websites is encrypted using SSL/TLS.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। HTTPS सुरक्षित एन्क्रिप्टेड कनेक्शन प्रदान करता है।',
        en: 'True. HTTPS protects traffic using TLS/SSL encryption.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf5',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'MAC एड्रेस हर बार Wi-Fi नेटवर्क बदलने पर बदल जाता है।',
        en: 'A device\'s MAC address changes every time it connects to a new Wi-Fi network.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। लॉजिकल IP एड्रेस बदलता है, जबकि हार्डवेयर MAC एड्रेस स्थायी होता है।',
        en: 'False. The logical IP address changes per network, while the hardware MAC address is permanent (unless randomized for privacy).',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf6',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Google Drive पर "Viewer" अनुमति वाला व्यक्ति फ़ाइल की मूल सामग्री को बदल या हटा सकता है।',
        en: 'A user with "Viewer" permission on Google Drive can edit or delete the original file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Viewer केवल फ़ाइल देख सकता है; बदलाव करने के लिए Editor परमिशन आवश्यक है।',
        en: 'False. Viewers have read-only access; modifying requires Editor permission.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf7',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'क्लाउड ड्राइव में वर्ज़न हिस्ट्री की मदद से किसी दस्तावेज़ के पुराने रूप को पुनर्प्राप्त किया जा सकता है।',
        en: 'Version History in cloud drives allows restoring an earlier saved state of a document.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। Google Drive और OneDrive दोनों स्वचालित वर्ज़न इतिहास सहेजते हैं।',
        en: 'True. Both Google Drive and OneDrive maintain timestamped version histories.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf8',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'IMAP प्रोटोकॉल एक ही ईमेल खाते को फोन, टैबलेट और कंप्यूटर पर सिंक रखने के लिए बेहतर है।',
        en: 'IMAP is better than POP3 for keeping the same email account synced across phone and PC.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। IMAP ईमेल को सर्वर पर रखता है जिससे सभी डिवाइस पर स्थिति समान रहती है।',
        en: 'True. IMAP keeps messages on the server so read/folder states mirror across devices.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf9',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '2.4 GHz Wi-Fi बैंड की तुलना में 5 GHz बैंड की रेंज दीवारों के पार अधिक लंबी होती है।',
        en: 'The 5 GHz Wi-Fi band penetrates walls and covers longer range than 2.4 GHz.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। 5 GHz अधिक गति देता है जबकि 2.4 GHz दीवारों के पार लंबी रेंज देता है।',
        en: 'False. 5 GHz delivers higher speed over shorter distance; 2.4 GHz gives longer range.',
      ),
    ),
    ExamQuestion(
      id: 'dca_7_tf10',
      courseId: 'dca',
      chapterId: 'dca_7',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '`.gov.in` डोमेन मुख्य रूप से भारत सरकार की आधिकारिक वेबसाइटों के लिए उपयोग होता है।',
        en: 'The `.gov.in` domain is used primarily for official Indian government websites.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। `.gov.in` और `.nic.in` भारत के सरकारी पोर्टलों की पहचान हैं।',
        en: 'True. `.gov.in` and `.nic.in` denote official Government of India web portals.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर नेटवर्क के कोई दो मुख्य लाभ लिखिए।',
        en: 'Write any two main advantages of a computer network.',
      ),
      answer: BilingualText(
        hi: '(1) संसाधन साझाकरण: एक ही प्रिंटर, स्कैनर और इंटरनेट कनेक्शन पूरा ऑफिस साझा कर सकता है जिससे खर्च घटता है। (2) केंद्रीकृत बैकअप और तेज़ संचार: सभी महत्वपूर्ण फ़ाइलें एक सर्वर पर सुरक्षित रहती हैं और ईमेल/चैट द्वारा संदेश तुरंत भेजे जाते हैं।',
        en: '(1) Resource sharing: multiple users share printers, scanners, and broadband, lowering costs. (2) Centralized backup and rapid communication: important files reside securely on a server while teams exchange data instantly.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'LAN और WAN के बीच मुख्य अंतर बताइए।',
        en: 'State the key difference between LAN and WAN.',
      ),
      answer: BilingualText(
        hi: 'LAN एक इमारत, स्कूल या ऑफिस तक सीमित निजी उच्च-गति नेटवर्क है, जबकि WAN देशों व महाद्वीपों तक फैला विशाल नेटवर्क (जैसे इंटरनेट) है।',
        en: 'A LAN is a high-speed private network restricted to one building or office, whereas a WAN covers cities, countries, or the globe (e.g., the internet).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Switch को Hub से बेहतर क्यों माना जाता है?',
        en: 'Why is a Switch considered superior to a Hub?',
      ),
      answer: BilingualText(
        hi: 'Hub हर डेटा पैकेट को सभी पोर्ट पर ब्रॉडकास्ट करता है जिससे ट्रैफ़िक व टकराव बढ़ता है। Switch MAC एड्रेस देखकर डेटा केवल लक्षित पोर्ट को भेजता है, इसलिए यह तेज़ और सुरक्षित होता है।',
        en: 'A Hub broadcasts incoming packets to every port, causing collisions and wasted bandwidth. A Switch uses MAC addresses to deliver frames only to the intended port, boosting speed and security.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'IP एड्रेस और MAC एड्रेस में क्या अंतर है?',
        en: 'Differentiate between an IP address and a MAC address.',
      ),
      answer: BilingualText(
        hi: 'IP एड्रेस लॉजिकल पता है जो नेटवर्क बदलने पर बदल सकता है (DHCP द्वारा दिया जाता है)। MAC एड्रेस 48-बिट स्थायी फिजिकल पता है जो NIC कार्ड में निर्माता द्वारा दर्ज होता है।',
        en: 'An IP address is a logical address assigned by a network/DHCP that can change. A MAC address is a permanent 48-bit physical address burned into the network card by its manufacturer.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'DNS क्या है और यह क्यों आवश्यक है?',
        en: 'What is DNS and why is it essential?',
      ),
      answer: BilingualText(
        hi: 'DNS (Domain Name System) इंटरनेट की फोनबुक है जो वेबसाइट के नाम (जैसे google.com) को उसके IP एड्रेस में बदलता है। इसके बिना हमें हर वेबसाइट के संख्यात्मक IP याद रखने पड़ते।',
        en: 'DNS (Domain Name System) acts as the internet\'s phonebook, mapping domain names to numeric IP addresses so users do not have to memorize IP numbers for every website.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'HTTP और HTTPS में क्या अंतर है?',
        en: 'What is the difference between HTTP and HTTPS?',
      ),
      answer: BilingualText(
        hi: 'HTTP (पोर्ट 80) असुरक्षित सादे टेक्स्ट में डेटा भेजता है, जबकि HTTPS (पोर्ट 443) SSL/TLS एन्क्रिप्शन के साथ सुरक्षित संचार करता है ताकि पासवर्ड व बैंकिंग डेटा सुरक्षित रहे।',
        en: 'HTTP (port 80) transmits data as plain unencrypted text, whereas HTTPS (port 443) encrypts traffic with SSL/TLS to protect passwords and payment details.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '`ping` कमांड का उपयोग किस कार्य के लिए होता है?',
        en: 'What is the purpose of the `ping` command?',
      ),
      answer: BilingualText(
        hi: '`ping` कमांड किसी कंप्यूटर या सर्वर की उपलब्धता (Reachability), पैकेट लॉस प्रतिशत और प्रतिक्रिया समय (Latency in ms) की जाँच करने के लिए प्रयुक्त होता है।',
        en: '`ping` verifies whether a target IP or domain is reachable over the network and reports packet loss and round-trip latency in milliseconds.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'क्लाउड कंप्यूटिंग के तीन मुख्य सर्विस मॉडल कौन-से हैं?',
        en: 'Name the three primary cloud computing service models.',
      ),
      answer: BilingualText(
        hi: 'तीन मॉडल हैं: IaaS (Infrastructure as a Service), PaaS (Platform as a Service) और SaaS (Software as a Service, जैसे Gmail या Office 365)।',
        en: 'The three models are IaaS (Infrastructure as a Service), PaaS (Platform as a Service), and SaaS (Software as a Service, e.g., Gmail and Microsoft 365).',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'Google Drive में Viewer, Commenter और Editor में क्या अंतर है?',
        en: 'Explain Viewer, Commenter, and Editor roles in Google Drive.',
      ),
      answer: BilingualText(
        hi: 'Viewer केवल फ़ाइल देख सकता है, Commenter टिप्पणी/सुझाव जोड़ सकता है और Editor दस्तावेज़ में सीधा संशोधन कर सकता है।',
        en: 'Viewer has read-only access, Commenter can add feedback/suggestions without altering text, and Editor can directly edit the document.',
      ),
      marks: 2,
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'फाइबर ऑप्टिक केबल के दो लाभ बताइए।',
        en: 'List two advantages of fiber optic cable.',
      ),
      answer: BilingualText(
        hi: '(1) इसमें प्रकाश से डेटा जाता है इसलिए बहुत उच्च गति और लंबी दूरी संभव होती है। (2) यह इलेक्ट्रोमैग्नेटिक व्यवधान (EMI) से पूरी तरह प्रभावित नहीं होती।',
        en: '(1) Transmits data via light pulses for ultra-high speed and long distances. (2) Immune to electromagnetic interference (EMI) and harder to tap.',
      ),
      marks: 2,
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'भौगोलिक आधार पर कंप्यूटर नेटवर्क (PAN, LAN, MAN, WAN) का उदाहरण सहित विस्तार से वर्णन कीजिए।',
        en: 'Explain the types of computer networks (PAN, LAN, MAN, WAN) based on geographical area with examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: नेटवर्क दो या अधिक उपकरणों का आपसी संयोजन है जो क्षेत्रफल के अनुसार 4 वर्गों में बँटता है।\n2. PAN (Personal Area Network): 1–10 मीटर की दूरी; ब्लूटूथ इयरफ़ोन, स्मार्टवॉच और मोबाइल हॉटस्पॉट।\n3. LAN (Local Area Network): एक कमरा, कंप्यूटर लैब या इमारत; Ethernet केबल व Wi-Fi से 1–10 Gbps गति, निजी स्वामित्व और कम रखरखाव खर्च।\n4. MAN (Metropolitan Area Network): पूरा शहर या विश्वविद्यालय कैंपस (5–50 किमी); केबल टीवी और नगर निगम फाइबर नेटवर्क।\n5. WAN (Wide Area Network): राज्यों, देशों व महाद्वीपों तक विस्तृत; लीज्ड लाइन, सबमरीन फाइबर और सैटेलाइट का प्रयोग। इंटरनेट सबसे बड़ा WAN है।',
        en: '1. Introduction: Networks link two or more devices and are classified into four geographical scales.\n2. PAN (Personal Area Network): 1–10 meters range; connects Bluetooth headsets, smartwatches, and phone hotspots.\n3. LAN (Local Area Network): covers a single room, lab, or building using Ethernet/Wi-Fi at 1–10 Gbps; privately owned and cost-effective.\n4. MAN (Metropolitan Area Network): spans a city or large campus (5–50 km), such as municipal fiber or cable TV networks.\n5. WAN (Wide Area Network): connects regions and continents via leased lines, undersea fiber, and satellites. The Internet is the largest WAN.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'नेटवर्क टोपोलॉजी क्या है? Bus, Star, Ring और Mesh टोपोलॉजी के गुण व दोष समझाइए।',
        en: 'What is network topology? Describe Bus, Star, Ring, and Mesh topologies with their pros and cons.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिभाषा: किसी नेटवर्क में कंप्यूटरों और केबल की व्यवस्था को टोपोलॉजी कहते हैं।\n2. Bus टोपोलॉजी: एक मुख्य बैकबोन केबल। लाभ: कम केबल व सस्ती। दोष: बैकबोन टूटने पर पूरा नेटवर्क बंद।\n3. Star टोपोलॉजी: सभी डिवाइस केंद्रीय Switch/Hub से जुड़े। लाभ: एक केबल खराब होने पर बाकी नेटवर्क चालू; दोष खोजना आसान। दोष: केंद्रीय Switch खराब होने पर पूरा LAN बंद।\n4. Ring टोपोलॉजी: गोल लूप संरचना जहाँ डेटा एक दिशा में चलता है। लाभ: भारी ट्रैफ़िक में समान प्रदर्शन। दोष: एक नोड या केबल खराब होने पर पूरा लूप बाधित।\n5. Mesh टोपोलॉजी: हर नोड अन्य नोड्स से सीधे जुड़ा। लाभ: अधिकतम विश्वसनीयता व वैकल्पिक मार्ग। दोष: अत्यधिक केबल व उच्च लागत।',
        en: '1. Definition: Topology defines the physical/logical layout of computers and cables in a network.\n2. Bus Topology: shared backbone cable. Pros: cheap and simple. Cons: a single backbone fault disables the entire LAN.\n3. Star Topology: every PC links to a central switch. Pros: easy troubleshooting and single-cable fault isolation. Cons: central switch failure halts connectivity.\n4. Ring Topology: closed loop using sequential/token transfer. Pros: predictable performance. Cons: one broken link can disrupt the ring.\n5. Mesh Topology: direct redundant links between nodes. Pros: highest fault tolerance and no single point of failure. Cons: expensive cabling and complex setup.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'मॉडेम, राउटर, स्विच और हब की कार्यप्रणाली व परस्पर अंतर स्पष्ट कीजिए।',
        en: 'Explain the working and differences among Modem, Router, Switch, and Hub.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. मॉडेम (Modem): ISP की टेलीफोन/कोएक्सियल/फाइबर लाइन से आने वाले सिग्नल को कंप्यूटर के समझने योग्य डिजिटल डेटा में बदलता है।\n2. राउटर (Router): IP एड्रेस के आधार पर दो अलग-अलग नेटवर्क (जैसे घर का LAN और इंटरनेट) को जोड़ता है और DHCP द्वारा IP बाँटता है।\n3. स्विच (Switch): LAN के भीतर कई कंप्यूटरों व प्रिंटरों को जोड़ता है और MAC एड्रेस टेबल द्वारा डेटा केवल सही लक्षित पोर्ट को भेजता है।\n4. हब (Hub): पुराना नॉन-इंटेलिजेंट उपकरण जो डेटा को सभी पोर्ट पर ब्रॉडकास्ट करता है, जिससे गति घटती है व टकराव बढ़ता है।\n5. निष्कर्ष: आधुनिक ऑफिस में ISP → मॉडेम → राउटर → स्विच → कंप्यूटर का क्रम मानक है।',
        en: '1. Modem: terminates the ISP line and converts incoming analog/optical signals into digital data for computers.\n2. Router: connects distinct networks (e.g., LAN to Internet) using IP addresses, routing packets, and running DHCP.\n3. Switch: interconnects wired devices inside a LAN and forwards frames selectively using a MAC address table.\n4. Hub: legacy non-intelligent repeater that broadcasts incoming signals to all ports, lowering throughput and security.\n5. Typical Flow: ISP Line → Modem → Router → Switch → Workstations/Printers.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'DNS, IP एड्रेस और प्रमुख इंटरनेट प्रोटोकॉल (HTTP/HTTPS, SMTP, IMAP, FTP) की भूमिका का वर्णन कीजिए।',
        en: 'Describe the roles of DNS, IP addressing, and core protocols (HTTP/HTTPS, SMTP, IMAP, FTP).',
      ),
      outlineAnswer: BilingualText(
        hi: '1. IP एड्रेस: प्रत्येक डिवाइस का लॉजिकल पता। IPv4 (32-बिट, जैसे 192.168.1.5) और IPv6 (128-बिट) इसके दो रूप हैं। प्राइवेट IP LAN में और पब्लिक IP इंटरनेट पर उपयोग होते हैं।\n2. DNS: डोमेन नाम को IP एड्रेस में बदलने वाली प्रणाली; ब्राउज़र पहले कैश देखता है और फिर DNS सर्वर से IP प्राप्त करता है।\n3. वेब प्रोटोकॉल: HTTP (80) सामान्य वेब पेज खोलता है, जबकि HTTPS (443) SSL/TLS एन्क्रिप्शन से सुरक्षित लेनदेन करता है।\n4. ईमेल प्रोटोकॉल: SMTP (25/587) ईमेल भेजने के लिए, IMAP (143/993) सभी डिवाइस पर सिंक करने के लिए और POP3 लोकल डाउनलोड के लिए।\n5. फ़ाइल ट्रांसफ़र: FTP (21) व सुरक्षित SFTP (22) वेबसाइट व सर्वर फ़ाइलें स्थानांतरित करते हैं।',
        en: '1. IP Address: logical identifier per device. IPv4 uses 32 bits (e.g., 192.168.1.5) and IPv6 uses 128 bits. Private IPs operate inside LANs; public IPs identify routers on the internet.\n2. DNS: phonebook service resolving domain names to IP addresses via local cache and recursive resolvers.\n3. Web Protocols: HTTP (port 80) fetches plain pages, while HTTPS (port 443) encrypts traffic using SSL/TLS.\n4. Email Protocols: SMTP sends outgoing mail, IMAP syncs folders across multiple devices, and POP3 downloads messages locally.\n5. File Transfer: FTP (21) and encrypted SFTP (22) move bulk files between clients and remote servers.',
      ),
      marks: 5,
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'क्लाउड स्टोरेज क्या है? Google Drive/OneDrive में शेयरिंग परमिशन और ऑनलाइन सहयोग के सुरक्षित नियम समझाइए।',
        en: 'What is cloud storage? Explain sharing permissions and safe real-time collaboration best practices on Google Drive/OneDrive.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. क्लाउड स्टोरेज: रिमोट डेटा सेंटर के सर्वर पर इंटरनेट द्वारा फ़ाइल सहेजना, जो डिवाइस खराब होने पर भी सुरक्षित रहती है और सभी उपकरणों पर सिंक होती है।\n2. मुख्य लाभ: कहीं से भी पहुँच, स्वचालित ऑटो-सेव, वर्ज़न हिस्ट्री और सस्ता रखरखाव।\n3. शेयरिंग परमिशन: Viewer (केवल पठन), Commenter (केवल सुझाव व टिप्पणी) और Editor (सीधा संशोधन व हटाना)।\n4. लिंक नियंत्रण: गोपनीय फ़ाइलों को हमेशा "Restricted" रखें और अस्थायी लिंक पर Expiry Date सेट करें।\n5. सुरक्षित सहयोग: "Suggesting Mode" में बदलाव ट्रैक करें, `@email` द्वारा टास्क सौंपें और कार्य पूर्ण होने पर पुराने सहयोगियों की पहुँच तुरंत हटाएँ।',
        en: '1. Cloud Storage: storing files on remote internet-connected servers, providing cross-device sync and protection against local hardware loss.\n2. Key Benefits: anywhere access, instant auto-save, timestamped Version History, and simplified backup.\n3. Sharing Roles: Viewer (read-only), Commenter (comments/suggestions without overwriting), and Editor (full modification rights).\n4. Link Controls: enforce "Restricted" access for confidential documents and attach expiry dates to temporary external shares.\n5. Safe Collaboration: use Suggesting Mode/Track Changes, assign items with `@mentions`, and revoke outdated collaborator access once projects finish.',
      ),
      marks: 5,
    ),
  ],
);
