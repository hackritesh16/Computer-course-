import '../../../models/course_models.dart';

const Chapter adcaCh10 = Chapter(
  id: 'adca_10',
  courseId: 'adca',
  number: 10,
  title: BilingualText(
    hi: 'कंप्यूटर नेटवर्किंग और नेटवर्क सुरक्षा',
    en: 'Computer Networking & Network Security',
  ),
  summary: BilingualText(
    hi: 'OSI 7 लेयर, TCP/IP मॉडल, TCP बनाम UDP, IPv4/IPv6, Subnetting, DHCP, DNS, प्रमुख पोर्ट्स, MAC एड्रेस, Cat6/फ़ाइबर केबल, राउटर/स्विच/AP और आधुनिक नेटवर्क सुरक्षा।',
    en: 'Comprehensive networking guide covering OSI 7 layers, TCP/IP model, TCP vs UDP, IPv4/IPv6, subnetting, DHCP, DNS, well-known ports, MAC addressing, Cat6/fiber cabling, routers/switches/APs, and security.',
  ),
  introduction: BilingualText(
    hi: 'आज कोई भी कंप्यूटर अकेला काम नहीं करता — हर ईमेल, क्लाउड फ़ाइल, UPI भुगतान, वीडियो कॉल और वेबसाइट नेटवर्किंग के अदृश्य ढाँचे पर चलती है। कंप्यूटर नेटवर्किंग यह तय करती है कि डेटा पैकेट्स कैसे पते (IP/MAC) पाते हैं, केबल या Wi-Fi से कैसे यात्रा करते हैं, और सुरक्षित रूप से गंतव्य तक कैसे पहुँचते हैं। इस अध्याय में आप OSI 7-लेयर मॉडल, TCP/IP, Subnetting गणना, DNS/DHCP सेवाएँ, प्रमुख पोर्ट नंबर, Cat6 व ऑप्टिकल फ़ाइबर केबल और फ़ायरवॉल/WPA3 जैसी आवश्यक सुरक्षा तकनीकों में दक्षता हासिल करेंगे।',
    en: 'Modern computing is inherently networked — every email, cloud sync, instant payment, video call, and webpage travels across interconnected packets. Networking governs how devices obtain logical (IP) and physical (MAC) addresses, move across copper/fiber/wireless links, and stay protected against interception. In this chapter, you will master the OSI 7-layer and TCP/IP models, TCP vs UDP, IPv4/IPv6 subnetting, DHCP, DNS, common service ports, Cat6/fiber cabling, switches/routers/APs, and core network security controls.',
    simpleHi: 'जब आप किसी दोस्त को WhatsApp फ़ोटो भेजते हैं या UPI पेमेंट करते हैं, तो पर्दे के पीछे सेकंड के सौवें हिस्से में डेटा कई रास्तों से होकर सही फ़ोन पर पहुँचता है — यही नेटवर्किंग का जादू है! इस अध्याय में OSI मॉडल, CIDR/Subnetting, DHCP, DNS, पोर्ट नंबर और नेटवर्क सुरक्षा जैसे भारी लगने वाले टॉपिक हम बिल्कुल आसान उदाहरणों के साथ समझेंगे, ताकि आप इंटरनेट का असली नक्शा अपनी आँखों से देख सकें।',
    simpleEn: 'Every time you send a WhatsApp photo or tap UPI Pay, tiny packets race across switches, routers, cables, and wireless signals to land on the exact right device in milliseconds. In this chapter, we strip the intimidation out of OSI layers, TCP/UDP, CIDR subnetting, DHCP, DNS, service ports, and Wi-Fi security so real-world networking finally clicks.',
  ),
  durationMinutes: 150,
  notes: [
    NoteSection(
      id: 'adca_10_n1',
      tag: BilingualText(hi: 'नेटवर्क प्रकार', en: 'Topologies'),
      heading: BilingualText(
        hi: '1. नेटवर्क के प्रकार: LAN, MAN, WAN और टोपोलॉजी',
        en: '1. Network Types (LAN/MAN/WAN) & Topologies',
      ),
      content: BilingualText(
        hi: 'भौगोलिक दायरे के अनुसार नेटवर्क LAN (एक ऑफिस/कंप्यूटर लैब), MAN (पूरा शहर, जैसे केबल टीवी या मेट्रो फ़ाइबर) और WAN (देश या दुनिया भर में, सबसे बड़ा उदाहरण इंटरनेट) में बँटे होते हैं। आधुनिक ऑफिसों में Star Topology सर्वाधिक प्रचलित है क्योंकि सभी सिस्टम एक केंद्रीय स्विच से जुड़ते हैं और एक केबल टूटने पर बाकी नेटवर्क चलता रहता है।',
        en: 'Networks scale geographically from LAN (single room, lab, or office), to MAN (city-wide campus or fiber ring), to WAN (inter-city or global, exemplified by the Internet). Star topology dominates modern Ethernet offices because every host connects to a central switch — isolating individual cable failures.',
        simpleHi: 'नेटवर्क को बस दायरे के हिसाब से नापिए: एक कमरे या ऑफिस तक LAN, पूरे शहर में फैला MAN, और पूरी दुनिया को जोड़ने वाला इंटरनेट सबसे बड़ा WAN! और आजकल ऑफिसों में Star Topology इसलिए पसंद की जाती है क्योंकि सब एक केंद्रीय स्विच से जुड़े होते हैं — किसी एक कर्मचारी की केबल कट जाए तो बाकी सारा ऑफिस आराम से काम करता रहता है।',
        simpleEn: 'Classify networks simply by reach: LAN covers one office or lab, MAN spans a city, and WAN connects countries — with the Internet being the giant WAN we use daily. Modern offices love Star Topology because every desk runs its own cable into a central switch; if one cable fails, nobody else gets knocked offline.',
      ),
      keyPoints: [
        BilingualText(hi: 'PAN (Personal Area Network): Bluetooth/Hotspot जैसे कुछ मीटर के निजी कनेक्शन।', en: 'PAN: Short-range personal links such as Bluetooth peripherals or phone hotspots.'),
        BilingualText(hi: 'Mesh Topology: अधिकतम विश्वसनीयता हेतु अनेक वैकल्पिक मार्ग (बैकबोन व Wi-Fi सिस्टम)।', en: 'Mesh topology delivers maximum redundancy via multiple alternate paths.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n2',
      tag: BilingualText(hi: 'OSI मॉडल', en: 'OSI 7 Layers'),
      heading: BilingualText(
        hi: '2. OSI 7-लेयर मॉडल और डेटा एनकैप्सुलेशन',
        en: '2. The OSI 7-Layer Reference Model & Encapsulation',
      ),
      content: BilingualText(
        hi: 'ISO द्वारा प्रस्तावित OSI (Open Systems Interconnection) मॉडल नेटवर्क संचार को सात तार्किक स्तरों में बाँटता है ताकि अलग-अलग कंपनियों के उपकरण आपस में संवाद कर सकें। भेजते समय ऊपर से नीचे हर लेयर अपना हेडर जोड़ती है (Encapsulation): Data → Segment → Packet → Frame → Bits।',
        en: 'Developed by ISO, the OSI 7-layer model standardizes network communication into modular layers so multi-vendor hardware interoperates cleanly. Outgoing data undergoes Encapsulation down the stack: Data -> Segment -> Packet -> Frame -> Bits.',
        simpleHi: 'OSI के 7 लेयर को ऑनलाइन पार्सल पैकिंग की तरह समझिए! आप चिट्ठी लिखते हैं (Application), फिर वह पोर्ट नंबर वाले लिफ़ाफ़े (Transport/Segment), IP पते वाले डिब्बे (Network/Packet), MAC एड्रेस वाले ट्रक (Data Link/Frame) और आखिर में सड़क (Physical/Bits) से जाती है। इससे ट्रबलशूटिंग भी आसान हो जाती है — "क्या तार (L1) निकला है या DNS (L7) अटका है?"',
        simpleEn: 'Picture the 7 OSI layers like packing and shipping a courier parcel. Your app creates the message (Application), wraps it with port numbers (Transport/Segment), stamps IP addresses (Network/Packet), labels local MAC addresses (Data Link/Frame), and shoots raw signals over the wire (Physical/Bits). Even better, it gives engineers a common language: "Is this a Layer 1 cable issue or a Layer 7 DNS issue?"',
      ),
      keyPoints: [
        BilingualText(hi: 'L7 Application (HTTP, DNS, SMTP) | L6 Presentation (TLS/SSL, JPEG) | L5 Session (सत्र नियंत्रण)।', en: 'L7 Application (HTTP, DNS) | L6 Presentation (TLS/Encryption, format) | L5 Session (session sync).'),
        BilingualText(hi: 'L4 Transport (TCP/UDP, Ports, Segments) | L3 Network (IP, Routers, Packets)।', en: 'L4 Transport (TCP/UDP, Ports) | L3 Network (IP routing, Packets).'),
        BilingualText(hi: 'L2 Data Link (MAC, Switches, Frames) | L1 Physical (केबल, फ़ाइबर, रेडियो, Bits)।', en: 'L2 Data Link (MAC, Switches, Frames) | L1 Physical (Cables, Fiber, RF, Bits).'),
      ],
      example: BilingualText(
        hi: 'याद रखने की सरल ट्रिक (नीचे से ऊपर 1→7): "Please Do Not Throw Sausage Pizza Away" (Physical, Data Link, Network, Transport, Session, Presentation, Application)।',
        en: 'Classic mnemonic (Layer 1 to 7): "Please Do Not Throw Sausage Pizza Away."',
      ),
    ),
    NoteSection(
      id: 'adca_10_n3',
      tag: BilingualText(hi: 'TCP/IP', en: 'TCP vs UDP'),
      heading: BilingualText(
        hi: '3. TCP/IP मॉडल तथा TCP बनाम UDP',
        en: '3. TCP/IP Model & Transport Layer: TCP vs UDP',
      ),
      content: BilingualText(
        hi: 'वास्तविक इंटरनेट 4-लेयर TCP/IP सूट (Link, Internet, Transport, Application) पर काम करता है। ट्रांसपोर्ट लेयर पर TCP विश्वसनीय, कनेक्शन-आधारित प्रोटोकॉल है जो 3-Way Handshake (SYN → SYN-ACK → ACK) से डेटा की गारंटी लेता है। वहीं UDP बिना हैंडशेक का अत्यंत तेज़ प्रोटोकॉल है जो लाइव वीडियो कॉल, गेमिंग और DNS में प्रयुक्त होता है।',
        en: 'The live Internet operates on the pragmatic 4-layer TCP/IP suite (Link, Internet, Transport, Application). TCP guarantees ordered, lossless delivery using a 3-Way Handshake (SYN -> SYN-ACK -> ACK) and retransmissions. UDP skips handshakes for ultra-low latency in voice/video calls, online gaming, and DNS lookups.',
        simpleHi: 'TCP बनाम UDP को दो तरीकों से डाक भेजने जैसा समझिए: TCP रजिस्टर्ड स्पीड पोस्ट है — पहले फ़ोन पर कन्फ़र्मेशन (3-Way Handshake: SYN → SYN-ACK → ACK), फिर हर पैकेट की रसीद; एक भी खोया तो दोबारा भेजेगा (बैंकिंग व वेबसाइट के लिए बेस्ट)। UDP तेज़ बुलेट की तरह है — बिना इंतज़ार किए लगातार भेजता जाता है; लाइव वीडियो कॉल या ऑनलाइन गेमिंग में एक फ़्रेम छूटे तो चलेगा, पर लैग नहीं चलेगा!',
        simpleEn: 'TCP vs UDP is easy once you compare them to shipping styles. TCP is certified mail: it shakes hands first (SYN -> SYN-ACK -> ACK), tracks every packet, and resends anything missing — perfect for web pages, files, and bank transfers. UDP skips the pleasantries for pure speed — on a live video call or shooter game, dropping one tiny frame beats freezing the whole stream!',
      ),
      keyPoints: [
        BilingualText(hi: 'TCP उदाहरण: वेबसाइट (HTTP/HTTPS), ईमेल (SMTP/IMAP), फ़ाइल ट्रांसफ़र (SSH/FTP)।', en: 'TCP examples: Web browsing (HTTPS), email (SMTP/IMAP), file transfers (SFTP/SSH).'),
        BilingualText(hi: 'UDP उदाहरण: VoIP कॉल, लाइव स्ट्रीमिंग, ऑनलाइन गेमिंग, DNS और DHCP।', en: 'UDP examples: VoIP, live video streaming, multiplayer gaming, DNS, and DHCP.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n4',
      tag: BilingualText(hi: 'IP एड्रेसिंग', en: 'IPv4 / IPv6'),
      heading: BilingualText(
        hi: '4. IPv4 बनाम IPv6 और प्राइवेट IP रेंज',
        en: '4. IPv4 vs IPv6 & RFC 1918 Private IP Ranges',
      ),
      content: BilingualText(
        hi: 'IPv4 32-bit पते (जैसे 192.168.1.10) प्रदान करता है जो कुल लगभग 4.3 अरब हैं। इस कमी से निपटने हेतु NAT और IPv6 (128-bit हेक्साडेसिमल पते, जैसे 2001:db8::1) लाए गए। किसी भी घर या ऑफिस LAN के भीतर RFC 1918 प्राइवेट IP रेंज निःशुल्क उपयोग की जाती हैं, जो इंटरनेट पर सीधे रूट नहीं होतीं।',
        en: 'IPv4 uses 32-bit dotted-decimal addresses (e.g., 192.168.1.10), yielding ~4.3 billion unique values. Exhaustion spurred NAT and 128-bit IPv6 (hexadecimal groups like 2001:db8::1). Internal LANs rely on non-routable RFC 1918 private address ranges behind a gateway router.',
        simpleHi: 'IPv4 के पास कुल 4.3 अरब ही पते थे — आजकल तो दुनिया में फ़ोन, स्मार्ट टीवी और फ्रिज ही उससे ज़्यादा हो गए! इसी कमी के दो समाधान निकले: ऑफिस/घर के अंदर प्राइवेट IP (192.168.x.x, 10.x.x.x) चलाकर राउटर पर NAT लगा देना, और भविष्य के लिए लगभग अनंत पतों वाला IPv6। और हाँ, अगर PC पर अचानक 169.254.x.x (APIPA) दिखे तो समझ जाइए राउटर/DHCP सर्वर से कनेक्शन नहीं मिल पा रहा!',
        simpleEn: 'With ~4.3 billion addresses, IPv4 ran out fast once phones, laptops, TVs, and smart bulbs exploded. The world solved it two ways: reusing free private LAN ranges (192.168.x.x, 10.x.x.x, 172.16.x.x) behind NAT, and rolling out practically limitless 128-bit IPv6. Quick debug clue: if your PC shows 169.254.x.x (APIPA), it simply failed to reach your DHCP router!',
      ),
      keyPoints: [
        BilingualText(hi: 'प्राइवेट रेंज: 10.0.0.0/8 | 172.16.0.0/12 | 192.168.0.0/16।', en: 'Private IPv4 ranges: 10.0.0.0/8 | 172.16.0.0/12 | 192.168.0.0/16.'),
        BilingualText(hi: 'Loopback पता: 127.0.0.1 (IPv6 में ::1) स्वयं के कंप्यूटर की TCP/IP जांच हेतु।', en: 'Loopback: 127.0.0.1 (IPv6 ::1) tests your own local network stack.'),
        BilingualText(hi: 'APIPA: DHCP न मिलने पर Windows स्वतः 169.254.x.x पता असाइन करता है।', en: 'APIPA (169.254.x.x) auto-assigns when a DHCP server cannot be reached.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n5',
      tag: BilingualText(hi: 'सबनेटिंग', en: 'Subnetting'),
      heading: BilingualText(
        hi: '5. Subnet Mask, CIDR और सबनेटिंग गणना',
        en: '5. Subnet Masks, CIDR Notation & Host Math',
      ),
      content: BilingualText(
        hi: 'सबनेट मास्क यह बताता है कि IP पते का कौन-सा भाग Network ID है और कौन-सा Host ID। आधुनिक नेटवर्किंग में स्लैश (CIDR) नोटेशन जैसे /24 (255.255.255.0) प्रयुक्त होता है। उपयोगी होस्ट निकालने का मानक सूत्र है: Usable Hosts = 2^(हॉस्ट बिट्स) − 2 (नेटवर्क पता और ब्रॉडकास्ट पता छोड़कर)।',
        en: 'A subnet mask splits an IP address into its Network prefix and Host portion. Modern networking expresses prefix length in CIDR slash notation, e.g., /24 = 255.255.255.0. Usable hosts per IPv4 subnet equal 2^(host bits) − 2 (reserving the all-zeros network ID and all-ones broadcast address).',
        simpleHi: 'Subnetting का नाम सुनकर बच्चे डरते हैं, पर यह बस एक बिल्डिंग का पता पढ़ने जैसा है: गली का नाम = Network ID, और मकान नंबर = Host ID! /24 का मतलब है पहले 24 बिट गली के नाम के लिए, और बाकी 8 बिट मकानों के लिए — यानी 2^8 − 2 = 254 डिवाइस। बस हमेशा 2 घटाना मत भूलिए (एक पूरा नेटवर्क बताने के लिए, एक सबको ब्रॉडकास्ट करने के लिए)।',
        simpleEn: 'Subnetting sounds scary only until you compare an IP to a street address: street name = Network ID, house number = Host ID. CIDR /24 reserves 24 bits for the street, leaving 8 bits for houses — that gives 2^8 − 2 = 254 usable devices (you always subtract 2 for the network ID itself and the broadcast address). Practice /24, /25, /26, and /30 once and you\'ve basically mastered job-level subnetting!',
      ),
      keyPoints: [
        BilingualText(hi: '/24 (255.255.255.0): 8 हॉस्ट बिट्स → 2^8 − 2 = 254 उपयोगी डिवाइस।', en: '/24 (255.255.255.0): 8 host bits -> 254 usable host addresses.'),
        BilingualText(hi: '/25 (255.255.255.128): 126 उपयोगी होस्ट | /26 (.192): 62 होस्ट।', en: '/25 (.128): 126 hosts | /26 (.192): 62 hosts.'),
        BilingualText(hi: '/30 (255.255.255.252): ठीक 2 उपयोगी होस्ट — पॉइंट-टू-पॉइंट राउटर लिंक हेतु।', en: '/30 (.252): Exactly 2 usable hosts — standard for point-to-point router links.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n6',
      tag: BilingualText(hi: 'कोर सेवाएँ', en: 'DHCP & DNS'),
      heading: BilingualText(
        hi: '6. DHCP (DORA) और DNS कार्यप्रणाली',
        en: '6. DHCP (DORA Process) & DNS Resolution',
      ),
      content: BilingualText(
        hi: 'DHCP प्रत्येक नए डिवाइस को स्वतः IP, Subnet Mask, Default Gateway और DNS सर्वर प्रदान करता है। यह चार चरणों वाली DORA प्रक्रिया (Discover → Offer → Request → Acknowledge) का उपयोग करता है। DNS इंटरनेट की फ़ोनबुक है जो मानव-पठनीय डोमेन नाम (जैसे google.com) को IP पते में अनुवादित करती है।',
        en: 'DHCP automates IP assignment (IP, mask, default gateway, DNS servers) via the four-step DORA handshake: Discover -> Offer -> Request -> Acknowledge. DNS acts as the Internet\'s directory, resolving human-readable domain names (like example.org) into routable IP addresses.',
        simpleHi: 'कैफ़े में Wi-Fi से जुड़ते ही बिना कुछ टाइप किए आपका फ़ोन ऑनलाइन कैसे हो जाता है? DHCP की बदौलत! वह 4 स्टेप DORA बातचीत में खुद IP, गेटवे और DNS दे देता है (Discover → Offer → Request → Acknowledge)। और DNS तो इंटरनेट की फ़ोनबुक है — आपको 142.250.193.78 याद नहीं रखना पड़ता, आप बस google.com लिखते हैं और DNS असली नंबर ढूँढ लाता है।',
        simpleEn: 'Ever wonder how your phone joins café Wi-Fi and just works without typing a single number? DHCP greets it with the 4-step DORA chat (Discover -> Offer -> Request -> Acknowledge) and hands over an IP, gateway, and DNS server automatically. DNS then plays the Internet\'s contact list, translating friendly names like google.com into raw IP addresses.',
      ),
      keyPoints: [
        BilingualText(hi: 'प्रमुख DNS रिकॉर्ड: A (IPv4), AAAA (IPv6), CNAME (उपनाम), MX (ईमेल सर्वर)।', en: 'Key DNS records: A (IPv4), AAAA (IPv6), CNAME (alias), MX (mail exchange).'),
        BilingualText(hi: 'सार्वजनिक DNS उदाहरण: 8.8.8.8 (Google) और 1.1.1.1 (Cloudflare)।', en: 'Popular public DNS resolvers: 1.1.1.1 (Cloudflare) and 8.8.8.8 (Google).'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n7',
      tag: BilingualText(hi: 'पोर्ट्स', en: 'Ports'),
      heading: BilingualText(
        hi: '7. प्रमुख पोर्ट नंबर और प्रोटोकॉल्स',
        en: '7. Well-Known TCP/UDP Service Ports',
      ),
      content: BilingualText(
        hi: 'IP पता सही कंप्यूटर तक पहुँचाता है, जबकि पोर्ट नंबर (0–65535) यह तय करता है कि उसी कंप्यूटर पर चल रहे किस सॉफ्टवेयर/सेवा को डेटा देना है। 0–1023 के पोर्ट "Well-Known Ports" कहलाते हैं। सिस्टम एडमिन और परीक्षाओं के लिए प्रमुख पोर्ट याद रखना अनिवार्य है।',
        en: 'An IP address identifies the target machine, while a 16-bit port number (0–65535) identifies the exact service or application listening on that machine. Ports 0–1023 are Well-Known Ports reserved for standard protocols.',
        simpleHi: 'अगर IP पता किसी अपार्टमेंट बिल्डिंग का एड्रेस है, तो Port Number उस बिल्डिंग का फ़्लैट नंबर है! एक ही सर्वर पर वेबसाइट, ईमेल और MySQL डेटाबेस तीनों साथ चल सकते हैं — पोर्ट नंबर बताता है कि कौन-सी चिट्ठी किस दरवाज़े पर देनी है। एग्जाम और इंटरव्यू के लिए टॉप पोर्ट्स रट लीजिए: 22 (SSH), 53 (DNS), 80 (HTTP), 443 (HTTPS), 3306 (MySQL), 3389 (RDP)।',
        simpleEn: 'Think of an IP address as an office building\'s street address, and the Port number as the exact room inside! One server can run a website, email, and database at the same time — ports route every packet to the right app. Lock in the interview MVPs: 22 (SSH), 53 (DNS), 80 (HTTP), 443 (HTTPS), 3306 (MySQL), and 3389 (RDP).',
      ),
      keyPoints: [
        BilingualText(hi: '22: SSH (सुरक्षित रिमोट लॉगिन) | 21: FTP | 23: Telnet (असुरक्षित)।', en: '22: SSH (encrypted remote shell) | 21: FTP | 23: Telnet (cleartext — avoid!).'),
        BilingualText(hi: '53: DNS (UDP/TCP) | 67/68: DHCP | 80: HTTP | 443: HTTPS (TLS एन्क्रिप्टेड)।', en: '53: DNS | 67/68: DHCP | 80: HTTP | 443: HTTPS (encrypted TLS web).'),
        BilingualText(hi: '25: SMTP (ईमेल भेजना) | 110: POP3 | 143: IMAP | 3306: MySQL | 3389: RDP।', en: '25: SMTP | 143: IMAP | 3306: MySQL | 3389: Windows RDP.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n8',
      tag: BilingualText(hi: 'भौतिक पता', en: 'MAC & ARP'),
      heading: BilingualText(
        hi: '8. MAC एड्रेस और ARP (Address Resolution Protocol)',
        en: '8. MAC Addressing, Ethernet Frames & ARP',
      ),
      content: BilingualText(
        hi: 'MAC एड्रेस (48-bit हेक्साडेसिमल, जैसे A4:5E:60:C2:11:09) प्रत्येक नेटवर्क कार्ड (NIC) पर निर्माता द्वारा स्थायी रूप से अंकित भौतिक पता है। एक ही LAN के भीतर स्विच MAC एड्रेस देखकर फ़्रेम भेजता है। किसी ज्ञात IP पते का संगत MAC पता खोजने के लिए ARP प्रोटोकॉल ब्रॉडकास्ट करता है।',
        en: 'A MAC address is a 48-bit hexadecimal hardware identifier (e.g., A4:5E:60:C2:11:09) burned into every Network Interface Card (NIC). Within a LAN segment, switches forward frames purely by MAC address. ARP (Address Resolution Protocol) maps a known local IPv4 address to its destination MAC address.',
        simpleHi: 'IP एड्रेस आपके किराए के पते जैसा है (घर बदलो तो बदल जाता है), जबकि MAC Address आपके लैपटॉप के नेटवर्क कार्ड का स्थायी आधार नंबर जैसा है! ऑफिस के लोकल नेटवर्क में स्विच इसी MAC से डिवाइस को पहचानता है। और जब उसे IP तो पता हो पर MAC न पता हो, तो वह ARP से कमरे में आवाज़ लगाकर पूछता है: "भाई, यह IP किसके पास है?"',
        simpleEn: 'An IP is like your current mailing address (changes whenever you join a new Wi-Fi), whereas a MAC address is like your network card\'s permanent fingerprint. Inside a local LAN, switches deliver frames strictly by MAC. When a device knows a neighbor\'s IP but not its MAC yet, ARP simply shouts out locally: "Who owns this IP?"',
      ),
      keyPoints: [
        BilingualText(hi: 'प्रथम 24 बिट्स निर्माता (OUI) की पहचान करते हैं; अंतिम 24 बिट्स डिवाइस सीरियल होते हैं।', en: 'The first 24 bits (OUI) identify the vendor; the remaining 24 bits identify the NIC.'),
        BilingualText(hi: 'Windows में स्थानीय ARP तालिका देखने के लिए arp -a कमांड चलाएँ।', en: 'Inspect your cached IP-to-MAC mappings anytime with arp -a.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n9',
      tag: BilingualText(hi: 'केबलिंग', en: 'Cables & Fiber'),
      heading: BilingualText(
        hi: '9. ट्रांसमिशन माध्यम: Cat5e/Cat6 और ऑप्टिकल फ़ाइबर',
        en: '9. Cabling Media: Twisted Pair (Cat6/6a) & Fiber Optics',
      ),
      content: BilingualText(
        hi: 'स्थानीय नेटवर्क के लिए RJ-45 कनेक्टर वाली ट्विस्टेड-पेयर कॉपर केबल प्रयुक्त होती है (अधिकतम मानक लंबाई 100 मीटर)। Cat6 केबल 1 Gbps (कम दूरी पर 10 Gbps तक) देती है। लंबी दूरी, इमारतों के बीच और विद्युत व्यवधान (EMI) से मुक्त उच्च गति लिंक हेतु कांच/प्लास्टिक के पतले तंतुओं वाली ऑप्टिकल फ़ाइबर केबल (प्रकाश संकेतों पर आधारित) सर्वश्रेष्ठ है।',
        en: 'Office LAN drops use twisted-pair copper cables terminated with RJ-45 plugs (max 100-meter horizontal run). Cat6 reliably delivers 1 Gbps (10 Gbps up to 55m). For campus backbones, multi-kilometer ISP trunks, and electromagnetic immunity, fiber-optic cable carries modulated laser/LED light pulses at multi-gigabit speeds.',
        simpleHi: 'कमरे से कमरे तक ऑफिस के लिए Cat6 कॉपर केबल (RJ-45 प्लग) बढ़िया है — 100 मीटर तक 1 Gbps की मस्त स्पीड देती है (क्रिंपिंग करते वक्त T568B क्रम ध्यान रखें)। लेकिन जब बात कई किलोमीटर दूर डेटा भेजने या हाई-वोल्टेज बिजली की लाइनों से बेअसर रहने की हो, तो कांच के बाल जितने पतले तंतुओं में लाइट की रफ़्तार से डेटा भेजने वाला Optical Fiber बेजोड़ है!',
        simpleEn: 'For running cables across an office floor, Cat6 copper with RJ-45 plugs is the everyday champ (reliable up to 100 meters, crimped in the T568B order). Once you need multi-kilometer campus links or total immunity to electrical interference, Optical Fiber wins easily by shooting laser light pulses straight down hair-thin glass strands.',
      ),
      keyPoints: [
        BilingualText(hi: 'T568B क्रिंपिंग मानक सबसे प्रचलित है (सफ़ेद-नारंगी, नारंगी, सफ़ेद-हरा, नीला...)।', en: 'T568B pinout is the dominant Ethernet crimping standard for straight-through patch cords.'),
        BilingualText(hi: 'Single-Mode फ़ाइबर लंबी दूरी (किमी+) और Multi-Mode छोटी इमारत बैकबोन हेतु प्रयुक्त होता है।', en: 'Single-mode fiber serves long-haul kilometers; multi-mode handles shorter building backbones.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n10',
      tag: BilingualText(hi: 'हार्डवेयर डिवाइस', en: 'Devices'),
      heading: BilingualText(
        hi: '10. स्विच, राउटर, एक्सेस पॉइंट और VLAN',
        en: '10. Network Hardware: Switches, Routers, APs & VLANs',
      ),
      content: BilingualText(
        hi: 'Switch (Layer 2) MAC एड्रेस के आधार पर एक ही LAN में डेटा अग्रेषित करता है। Router (Layer 3) IP एड्रेस देखकर अलग-अलग नेटवर्कों (जैसे ऑफिस LAN को इंटरनेट से) को जोड़ता है। Wireless Access Point (AP) वायर्ड नेटवर्क को Wi-Fi सिग्नल देता है। VLAN एक ही फिजिकल स्विच पर विभागों (HR, Accounts, Guest) को सुरक्षात्मक रूप से अलग लॉजिकल नेटवर्क में बाँटता है।',
        en: 'A Switch (Layer 2) forwards frames inside a LAN via MAC tables. A Router (Layer 3) interconnects separate subnets and handles NAT/WAN routing. Wireless Access Points (APs) bridge Wi-Fi clients onto the wired switch fabric. Managed switches support VLANs to segment departments (Accounts, Staff, Guest) cleanly without extra physical cabling.',
        simpleHi: 'इन तीनों का फ़र्क़ सेकंडों में समझें: Switch एक ही ऑफिस के कंप्यूटरों को MAC देखकर आपस में जोड़ता है (Layer 2); Router दो अलग नेटवर्कों — जैसे आपके ऑफिस LAN और इंटरनेट — के बीच चौराहे के ट्रैफ़िक पुलिस जैसा है (Layer 3); और Access Point उसी तार वाले नेटवर्क को Wi-Fi में फैला देता है। और हाँ, VLAN से एक ही स्विच पर ऑफिस और Guest Wi-Fi को सुरक्षित दीवार के पीछे अलग रखा जा सकता है!',
        simpleEn: 'Here is the cleanest split: a Switch connects devices inside one LAN using MAC addresses (Layer 2); a Router bridges separate networks like your office LAN and the Internet using IPs (Layer 3); and an Access Point simply broadcasts that wired network over Wi-Fi. Bonus: VLANs let one physical switch split Accounts, Staff, and Guest Wi-Fi into separate secure lanes.',
      ),
      keyPoints: [
        BilingualText(hi: 'पुराने Hub सभी पोर्ट्स पर डेटा प्रसारित करते थे; आधुनिक Switch केवल लक्षित पोर्ट पर भेजते हैं।', en: 'Unlike legacy Hubs that broadcast everywhere, Switches send traffic only to the target port.'),
        BilingualText(hi: 'PoE (Power over Ethernet) स्विच एक ही Cat6 केबल से IP कैमरा व AP को बिजली भी देता है।', en: 'PoE switches supply both Ethernet data and DC power to APs and IP cameras over one cable.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n11',
      tag: BilingualText(hi: 'नेटवर्क सुरक्षा', en: 'Security'),
      heading: BilingualText(
        hi: '11. नेटवर्क सुरक्षा: फ़ायरवॉल, WPA3, VPN और फ़िशिंग बचाव',
        en: '11. Network Security: Firewalls, WPA3, VPN & Zero Trust',
      ),
      content: BilingualText(
        hi: 'फ़ायरवॉल अनधिकृत इनबाउंड/आउटबाउंड ट्रैफ़िक को नियमों के आधार पर रोकता है। Wi-Fi पर पुराने WEP/WPA असुरक्षित हैं — हमेशा WPA2-AES या आधुनिक WPA3 का प्रयोग करें। सार्वजनिक Wi-Fi पर गोपनीयता हेतु VPN (Virtual Private Network) एन्क्रिप्टेड टनल बनाता है। सबसे कमज़ोर कड़ी मानवीय त्रुटि (Phishing) होती है, अतः MFA अनिवार्य करें।',
        en: 'Firewalls filter inbound and outbound packets against strict allow/deny rules. Never deploy obsolete WEP on Wi-Fi; enforce WPA2-AES or WPA3 with strong passphrases. Over untrusted public networks, a VPN wraps traffic inside an encrypted tunnel. Always pair technical controls with MFA and staff phishing awareness.',
        simpleHi: 'नेटवर्क सुरक्षा की तीन बुनियादी ढालें हैं: Firewall (गेट का गार्ड जो अनचाहे ट्रैफ़िक को रोकता है), WPA2/WPA3 (मज़बूत Wi-Fi ताला — पुराना WEP तो मिनटों में टूट जाता है!), और VPN (पब्लिक Wi-Fi पर आपके डेटा के चारों तरफ़ सुरक्षित एन्क्रिप्टेड सुरंग)। फिर भी याद रखिए — ज़्यादातर हैकिंग तकनीकी कमज़ोरी से नहीं, बल्कि नकली Phishing लिंक पर क्लिक करने से होती है, इसलिए MFA हमेशा चालू रखें!',
        simpleEn: 'Think of network defense as three essential shields: a Firewall (the bouncer enforcing allow/deny rules), WPA2/WPA3 (real Wi-Fi encryption — ditch legacy WEP immediately), and a VPN (a private encrypted tunnel when stuck on public café Wi-Fi). Still, humans remain the easiest target via Phishing links — turning on MFA everywhere stops most break-ins cold.',
      ),
      keyPoints: [
        BilingualText(hi: 'HTTPS (TLS) ब्राउज़र और वेबसाइट के बीच लॉगिन व बैंक डेटा को एन्क्रिप्ट करता है।', en: 'HTTPS/TLS encrypts web traffic end-to-end against eavesdropping and tampering.'),
        BilingualText(hi: 'Guest Wi-Fi को हमेशा मुख्य ऑफिस VLAN से अलग (Client Isolation सहित) रखें।', en: 'Isolate Guest Wi-Fi on a separate VLAN with client isolation enabled.'),
      ],
    ),
    NoteSection(
      id: 'adca_10_n12',
      tag: BilingualText(hi: 'CLI निदान', en: 'Diagnostics'),
      heading: BilingualText(
        hi: '12. आवश्यक नेटवर्क कमांड-लाइन टूल्स',
        en: '12. Essential Network CLI Troubleshooting Tools',
      ),
      content: BilingualText(
        hi: 'नेटवर्क खराब होने पर अंदाज़ा लगाने की बजाय व्यवस्थित कमांड चलाएँ: पहले ipconfig से अपना IP व गेटवे देखें, फिर ping 127.0.0.1 (स्टैक जाँच), ping Gateway (LAN जाँच), ping 8.8.8.8 (इंटरनेट IP जाँच) और अंत में nslookup google.com (DNS जाँच) करें।',
        en: 'Diagnose outages systematically from local layer outward: verify IP/gateway with ipconfig, test local stack with ping 127.0.0.1, test LAN reachability via ping <gateway>, verify external routing via ping 8.8.8.8, and confirm DNS resolution via nslookup.',
        simpleHi: '"नेट नहीं चल रहा!" सुनकर घबराकर राउटर रिस्टार्ट करने से पहले बस ये 4 सीढ़ियाँ चलो: ipconfig से देखो IP मिला या नहीं → ping 127.0.0.1 से खुद का PC चेक → ping Gateway से राउटर चेक → ping 8.8.8.8 से इंटरनेट चेक → nslookup google.com से DNS चेक! ठीक जिस सीढ़ी पर जवाब रुके, असली दिक्कत वहीं पकड़ी गई।',
        simpleEn: 'Next time someone yells "The internet is down!", walk up this crisp 5-step ladder instead of guessing: ipconfig (did I get an IP?) -> ping 127.0.0.1 (is my OS healthy?) -> ping <gateway> (is my router reachable?) -> ping 8.8.8.8 (is raw internet up?) -> nslookup google.com (is DNS working?). Wherever it fails, you just pinpointed the exact culprit.',
      ),
      codeSnippet: '''ipconfig /all
ipconfig /flushdns
ping 127.0.0.1
ping 192.168.1.1
ping 8.8.8.8
tracert google.com
nslookup google.com
netstat -ano''',
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'NAT (Network Address Translation)', en: 'NAT'),
      definition: BilingualText(hi: 'वह तकनीक जिससे राउटर एक ही पब्लिक IP पते से पूरे ऑफिस के सैकड़ों प्राइवेट IP डिवाइस को इंटरनेट देता है।', en: 'Router mechanism mapping many internal private LAN IP addresses onto a shared public WAN IP.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डिफ़ॉल्ट गेटवे (Default Gateway)', en: 'Default Gateway'),
      definition: BilingualText(hi: 'लोकल राउटर का वह IP पता जिस पर बाहरी नेटवर्क (इंटरनेट) के सभी पैकेट भेजे जाते हैं।', en: 'Local router interface IP where hosts forward packets destined outside their own subnet.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'VLAN (वर्चुअल LAN)', en: 'VLAN'),
      definition: BilingualText(hi: 'एक ही फिजिकल स्विच को कई सुरक्षित तार्किक नेटवर्कों में विभाजित करने की तकनीक।', en: 'Logical segmentation of a physical switch into isolated broadcast and security domains.'),
    ),
    TermDefinition(
      term: BilingualText(hi: '3-Way Handshake', en: 'TCP 3-Way Handshake'),
      definition: BilingualText(hi: 'TCP कनेक्शन शुरू करने की SYN → SYN-ACK → ACK संवाद प्रक्रिया।', en: 'Connection establishment sequence (SYN, SYN-ACK, ACK) ensuring synchronized reliable TCP transfer.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'DNS (Domain Name System)', en: 'DNS'),
      definition: BilingualText(hi: 'डोमेन नामों को उनके संगत IP पतों में बदलने वाली वितरित डायरेक्टरी सेवा।', en: 'Distributed naming directory translating domain names into numeric IP addresses.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'APIPA (169.254.x.x)', en: 'APIPA'),
      definition: BilingualText(hi: 'DHCP सर्वर अनुपलब्ध होने पर ऑपरेटिंग सिस्टम द्वारा स्वयं दिया जाने वाला अस्थायी लिंक-लोकल पता।', en: 'Automatic 169.254.x.x fallback address assigned locally when DHCP fails to respond.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'VPN (वर्चुअल प्राइवेट नेटवर्क)', en: 'VPN'),
      definition: BilingualText(hi: 'सार्वजनिक इंटरनेट के ऊपर सुरक्षित एन्क्रिप्टेड निजी संचार सुरंग (Tunnel)।', en: 'Encrypted tunneling protocol protecting remote corporate or public Wi-Fi communications.'),
    ),
    TermDefinition(
      term: BilingualText(hi: 'बैंडविड्थ बनाम लेटेंसी', en: 'Bandwidth vs Latency'),
      definition: BilingualText(hi: 'बैंडविड्थ अधिकतम डेटा क्षमता (Mbps/Gbps) है, जबकि लेटेंसी पैकेट पहुँचने में लगा विलंब (ms) है।', en: 'Bandwidth measures maximum data throughput (Mbps/Gbps); latency measures round-trip delay (ms).'),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(hi: 'TCP बनाम UDP प्रोटोकॉल तुलना', en: 'TCP vs UDP Protocol Comparison'),
      headers: [
        BilingualText(hi: 'आधार', en: 'Criteria'),
        BilingualText(hi: 'TCP', en: 'TCP'),
        BilingualText(hi: 'UDP', en: 'UDP'),
      ],
      rows: [
        [
          BilingualText(hi: 'कनेक्शन प्रकार', en: 'Connection Type'),
          BilingualText(hi: 'कनेक्शन-आधारित (3-Way Handshake)', en: 'Connection-oriented (handshake)'),
          BilingualText(hi: 'कनेक्शन-रहित', en: 'Connectionless'),
        ],
        [
          BilingualText(hi: 'विश्वसनीयता', en: 'Reliability'),
          BilingualText(hi: 'गारंटीशुदा व क्रमित डिलीवरी', en: 'Guaranteed ordered delivery'),
          BilingualText(hi: 'Best-effort (पुनः प्रेषण नहीं)', en: 'Best-effort (no retries)'),
        ],
        [
          BilingualText(hi: 'गति/ओवरहेड', en: 'Latency / Overhead'),
          BilingualText(hi: 'थोड़ा अधिक ओवरहेड', en: 'Higher header/handshake overhead'),
          BilingualText(hi: 'बहुत कम लेटेंसी व तेज़', en: 'Minimal overhead, very fast'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Common Uses'),
          BilingualText(hi: 'HTTPS, SMTP, SSH, SQL', en: 'HTTPS, Email, SSH, SQL'),
          BilingualText(hi: 'VoIP, DNS, Gaming, Live Video', en: 'VoIP, DNS, Gaming, Streaming'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(hi: 'IPv4 बनाम IPv6 तुलना', en: 'IPv4 vs IPv6 Comparison'),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Attribute'),
        BilingualText(hi: 'IPv4', en: 'IPv4'),
        BilingualText(hi: 'IPv6', en: 'IPv6'),
      ],
      rows: [
        [
          BilingualText(hi: 'पता आकार', en: 'Address Length'),
          BilingualText(hi: '32-bit (~4.3 बिलियन)', en: '32-bit (~4.3 billion)'),
          BilingualText(hi: '128-bit (असीमित जैसा)', en: '128-bit (3.4×10^38)'),
        ],
        [
          BilingualText(hi: 'प्रारूप', en: 'Format'),
          BilingualText(hi: 'Dotted Decimal (192.168.1.1)', en: 'Dotted Decimal (192.168.1.1)'),
          BilingualText(hi: 'Hexadecimal (2001:db8::1)', en: 'Colon Hex (2001:db8::1)'),
        ],
        [
          BilingualText(hi: 'NAT आवश्यकता', en: 'NAT Dependency'),
          BilingualText(hi: 'पता कमी के कारण अनिवार्य', en: 'Heavy reliance on NAT'),
          BilingualText(hi: 'सामान्यतः आवश्यक नहीं', en: 'Not needed for address scarcity'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(hi: 'OSI 7 लेयर एनकैप्सुलेशन (Sender → Receiver)', en: 'OSI 7-Layer Stack & PDU Units'),
      ascii: '''[7] Application  (HTTP/DNS/SMTP)      --> Data
[6] Presentation (TLS/Format)         --> Data
[5] Session      (Dialogs/Sync)       --> Data
[4] Transport    (TCP/UDP + Ports)    --> Segment / Datagram
[3] Network      (IP + Routers)       --> Packet
[2] Data Link    (MAC + Switches)     --> Frame
[1] Physical     (Cat6/Fiber/Wi-Fi)   --> Bits (010101)''',
      caption: BilingualText(
        hi: 'प्रत्येक लेयर अपनी विशिष्ट इकाई (PDU) और पते का उपयोग करके निचली लेयर को डेटा सौंपती है।',
        en: 'Each OSI layer wraps upper payload data with its own addressing and control metadata (PDU).',
      ),
    ),
    NoteDiagram(
      title: BilingualText(hi: 'DHCP DORA प्रक्रिया (स्वचालित IP आवंटन)', en: 'DHCP DORA 4-Step IP Lease Flow'),
      ascii: '''Client Host                                     DHCP Server
     |  ---- (1) Discover  [Broadcast] ---->         |
     |  <--- (2) Offer     [IP Proposal] ---         |
     |  ---- (3) Request   [Accept IP] ---->         |
     |  <--- (4) Acknowledge [Lease OK] ----         |''',
      caption: BilingualText(
        hi: 'नया डिवाइस जुड़ते ही सेकंड भर में DORA संवाद द्वारा IP, Subnet Mask, Gateway और DNS पा लेता है।',
        en: 'Clients automatically acquire IP, mask, default gateway, and DNS settings via Discover-Offer-Request-Acknowledge.',
      ),
    ),
  ],
  summaryPoints: [
    BilingualText(hi: 'OSI 7 लेयर मानक नेटवर्क डिज़ाइन और ट्रबलशूटिंग की सर्वमान्य भाषा है।', en: 'The OSI 7-layer model provides a universal vocabulary for networking design and fault isolation.'),
    BilingualText(hi: 'TCP 3-Way Handshake से विश्वसनीयता देता है; UDP लाइव स्ट्रीमिंग व DNS में न्यूनतम लेटेंसी देता है।', en: 'TCP guarantees reliable ordered delivery; UDP prioritizes ultra-low latency for real-time apps.'),
    BilingualText(hi: 'CIDR /24 नेटवर्क में 254 उपयोगी होस्ट होते हैं (2^h − 2 नियम)।', en: 'Usable IPv4 hosts equal 2^(host bits) − 2, giving 254 hosts inside a /24 subnet.'),
    BilingualText(hi: 'DHCP (DORA) स्वतः IP देता है और DNS डोमेन को IP में अनुवादित करता है।', en: 'DHCP automates IP leasing via DORA while DNS maps domain names to routable IP addresses.'),
    BilingualText(hi: 'प्रमुख पोर्ट: SSH 22, DNS 53, HTTP 80, HTTPS 443, MySQL 3306, RDP 3389।', en: 'Know core ports: SSH 22, DNS 53, HTTP 80, HTTPS 443, MySQL 3306, RDP 3389.'),
    BilingualText(hi: 'Switch Layer 2 (MAC) और Router Layer 3 (IP) पर कार्य करता है।', en: 'Switches forward frames by MAC (Layer 2); routers route packets across subnets by IP (Layer 3).'),
    BilingualText(hi: 'Cat6 (100m तक कॉपर) ऑफिस LAN के लिए और ऑप्टिकल फ़ाइबर लंबी हाई-स्पीड बैकबोन हेतु श्रेष्ठ है।', en: 'Cat6 handles LAN runs up to 100m; fiber optics power long-distance EMI-free backbones.'),
    BilingualText(hi: 'सुरक्षा हेतु WPA3/WPA2-AES, फ़ायरवॉल, HTTPS और VPN का उपयोग अनिवार्य है।', en: 'Protect networks with WPA3/WPA2-AES, firewalls, VLAN isolation, HTTPS, and MFA.'),
  ],
  shortcuts: [
    'Ports: 21 FTP | 22 SSH | 23 Telnet | 25 SMTP | 53 DNS | 67/68 DHCP',
    'Ports: 80 HTTP | 110 POP3 | 143 IMAP | 443 HTTPS | 3306 MySQL | 3389 RDP',
    'Windows IP Info: ipconfig /all | Renew Lease: ipconfig /release && ipconfig /renew',
    'Clear DNS Cache: ipconfig /flushdns | View ARP Table: arp -a',
    'Active Connections & PIDs: netstat -ano',
    'Linux Equivalents: ip a | ip r | ss -tulnp | dig domain.com | traceroute',
    'RFC 1918 Private Ranges: 10.0.0.0/8 | 172.16.0.0/12 | 192.168.0.0/16',
    'Host Formula: Usable Hosts = 2^(host bits) - 2',
  ],
  practicals: [
    PracticalTask(
      id: 'adca_10_p1',
      title: BilingualText(hi: 'CLI नेटवर्क डायग्नोस्टिक्स और रूट ट्रेसिंग लैब', en: 'Systematic CLI Network Diagnostics Lab'),
      objective: BilingualText(hi: 'ping, ipconfig, nslookup, tracert और arp कमांड से वास्तविक नेटवर्क कनेक्टिविटी का विश्लेषण करना।', en: 'Verify IP leasing, ARP gateway resolution, packet latency, DNS lookup, and hop routing.'),
      toolName: 'Command Prompt / PowerShell / Terminal',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'ipconfig /all चलाकर IPv4, Subnet Mask, Gateway, DNS और MAC पता नोट करें।', en: 'Record IPv4 address, subnet mask, default gateway, DNS servers, and NIC MAC via ipconfig /all.'),
        BilingualText(hi: 'क्रमशः 127.0.0.1, Default Gateway और 8.8.8.8 को ping कर औसत विलंब (ms) दर्ज करें।', en: 'Ping loopback, gateway, and 8.8.8.8 in order, logging round-trip latency and packet loss.'),
        BilingualText(hi: 'nslookup और tracert चलाकर ISP के रास्ते में आने वाले हॉप्स (hops) की संख्या देखें।', en: 'Run nslookup and tracert to inspect DNS resolution and routing hop counts.'),
      ],
      expectedOutput: BilingualText(
        hi: 'पूर्ण कनेक्टिविटी रिपोर्ट जिसमें IP, गेटवे लेटेंसी, DNS उत्तर और रूट हॉप्स शामिल हों।',
        en: 'Documented lab sheet summarizing local IP settings, DNS results, RTT latency, and hop path.',
      ),
    ),
    PracticalTask(
      id: 'adca_10_p2',
      title: BilingualText(hi: 'ऑफिस LAN IPv4 सबनेटिंग वर्कशीट', en: 'Office LAN IPv4 Subnetting Design Worksheet'),
      objective: BilingualText(hi: 'एक 192.168.10.0/24 नेटवर्क को 4 विभागों के लिए /26 सबनेट्स में विभाजित करना।', en: 'Divide 192.168.10.0/24 cleanly into four /26 subnets for Accounts, Lab, Staff, and Guest Wi-Fi.'),
      toolName: 'Pen & Paper / Excel / Packet Tracer',
      duration: '35 min',
      steps: [
        BilingualText(hi: '/26 का Subnet Mask (255.255.255.192) और ब्लॉक साइज़ (64) निकालें।', en: 'Compute /26 subnet mask (255.255.255.192) and block increment (64).'),
        BilingualText(hi: 'चारों सबनेट की Network ID, पहली/अंतिम उपयोगी IP रेंज और Broadcast ID तालिका में लिखें।', en: 'Tabulate Network ID, first/last usable host IP, and Broadcast address for all 4 subnets.'),
        BilingualText(hi: 'हर सबनेट का पहला उपयोगी पता (जैसे .1, .65, .129, .193) डिफ़ॉल्ट गेटवे के लिए आरक्षित करें।', en: 'Reserve the first usable IP (.1, .65, .129, .193) as each VLAN\'s default gateway.'),
      ],
      expectedOutput: BilingualText(
        hi: 'शून्य ओवरलैप वाली चार /26 सबनेट तालिका जिसमें प्रत्येक में 62 उपयोगी होस्ट हों।',
        en: 'Zero-overlap IP addressing plan delivering 62 usable hosts per department subnet.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr10',
      title: BilingualText(hi: '50-कंप्यूटर संस्थान LAN और सुरक्षित Wi-Fi डिज़ाइन ब्लूप्रिंट', en: '50-PC Campus LAN, VLAN & Secure Wi-Fi Architecture'),
      summary: BilingualText(
        hi: 'दो लैब, प्रशासन कार्यालय और छात्र Guest Wi-Fi हेतु पूर्ण टोपोलॉजी, VLAN IP प्लान, केबलिंग BOM और सुरक्षा नीति तैयार करें।',
        en: 'Architect a segmented campus network covering two labs, admin office, and guest Wi-Fi with IP plan, Cat6/AP BOM, and firewall policy.',
      ),
      difficulty: 'Advanced',
      estimatedHours: '5 Hours',
      technologies: ['OSI / VLAN', 'IPv4 Subnetting', 'Cat6 / PoE', 'WPA3 Security'],
      deliverables: [
        BilingualText(hi: 'नेटवर्क टोपोलॉजी डायग्राम (Router, Managed Switches, PoE APs, Server)।', en: 'Logical & physical topology diagram showing WAN router, managed switches, and PoE APs.'),
        BilingualText(hi: 'VLAN व DHCP IP स्कीम तालिका (VLAN 10 Admin, 20 Lab, 30 Staff, 40 Guest)।', en: 'Complete VLAN + DHCP subnet table with gateway and isolation rules.'),
        BilingualText(hi: 'केबल लंबाई, स्विच पोर्ट गिनती और फ़ायरवॉल नियम चेकलिस्ट।', en: 'Firewall rule matrix and security hardening checklist (WPA3, SSH only, DNS filtering).'),
      ],
      steps: [
        BilingualText(hi: 'पोर्ट गणना कर आवश्यक 24/48-पोर्ट स्विच व PoE बजट तय करें।', en: 'Count wired drops and APs to size managed Gigabit switches and PoE budget.'),
        BilingualText(hi: 'Guest VLAN से Admin और SQL सर्वर तक एक्सेस ब्लॉक करने के नियम लिखें।', en: 'Write explicit inter-VLAN ACLs blocking Guest Wi-Fi from Admin and SQL servers.'),
        BilingualText(hi: 'स्वचालित DHCP, सुरक्षित DNS और नियमित राउटर कॉन्फ़िगरेशन बैकअप शामिल करें।', en: 'Include DHCP scopes, DNS filtering, strong WPA3 passphrases, and config backup plan.'),
      ],
    ),
    ProjectTask(
      id: 'adca_pr10_2',
      title: BilingualText(hi: 'छोटे व्यवसाय की नेटवर्क सुरक्षा और Wi-Fi हार्डनिंग गाइड', en: 'Small Office Network Security Hardening Audit'),
      summary: BilingualText(
        hi: 'एक कार्यालय के राउटर, Wi-Fi, फ़ायरवॉल और रिमोट एक्सेस की 12-पॉइंट सुरक्षा जाँच और सुधार योजना।',
        en: 'Build a 12-point practical audit hardening routers, Wi-Fi encryption, default passwords, firmware, and remote access.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '3 Hours',
      technologies: ['WPA3', 'Firewall', 'VPN', 'TLS/HTTPS'],
      deliverables: [
        BilingualText(hi: 'सुरक्षा ऑडिट स्कोरकार्ड (जोखिम स्तर और समाधान सहित)।', en: 'Prioritized 12-point audit checklist rating risk severity and remediation actions.'),
      ],
      steps: [
        BilingualText(hi: 'डिफ़ॉल्ट एडमिन पासवर्ड, WPS और Telnet जैसी पुरानी असुरक्षित सेवाएँ बंद करने का नियम जोड़ें।', en: 'Flag default router logins, WPS, UPnP, and unencrypted Telnet/HTTP admin panels.'),
        BilingualText(hi: 'रिमोट कर्मचारियों के लिए सीधे पोर्ट 3389 खोलने के बजाय VPN अनुशंसा लिखें।', en: 'Replace open port 3389 RDP exposure with encrypted VPN + MFA access.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'कोई कंप्यूटर 8.8.8.8 को ping कर पा रहा है लेकिन ब्राउज़र में वेबसाइट नहीं खुल रही — कारण और समाधान क्या है?', en: 'A workstation pings 8.8.8.8 successfully, yet websites fail to open by name. What is the likely cause and fix?'),
      answer: BilingualText(hi: 'IP रूटिंग और इंटरनेट कनेक्टिविटी ठीक है, लेकिन DNS (Domain Name System) काम नहीं कर रहा। nslookup से पुष्टि करें, राउटर/PC में DNS सर्वर को 8.8.8.8 या 1.1.1.1 पर सेट करें और ipconfig /flushdns चलाएँ।', en: 'Layer 3 routing works, so the outage is DNS failure. Confirm with nslookup, set reliable DNS servers (e.g., 1.1.1.1 or 8.8.8.8) in network adapter/DHCP settings, and run ipconfig /flushdns.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'किसी कंप्यूटर का IP पता 169.254.45.12 दिख रहा है — इसका क्या अर्थ है?', en: 'A Windows PC displays the IPv4 address 169.254.45.12. What does this indicate?'),
      answer: BilingualText(hi: 'यह APIPA पता है जो बताता है कि PC को DHCP सर्वर से कोई वैध IP लीज़ नहीं मिली। नेटवर्क केबल/स्विच पोर्ट, Wi-Fi कनेक्शन और राउटर की DHCP सेवा जाँचकर ipconfig /renew चलाएँ।', en: 'That is an APIPA self-assigned address indicating the client could not reach a DHCP server. Inspect cabling/VLAN/AP association and verify DHCP scope exhaustion on the router before running ipconfig /renew.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: '192.168.5.0/26 सबनेट में कितने कुल IP और कितने उपयोगी होस्ट होंगे?', en: 'How many total addresses and usable host IPs exist in the subnet 192.168.5.0/26?'),
      answer: BilingualText(hi: '/26 का अर्थ है 32 − 26 = 6 हॉस्ट बिट्स। कुल IP = 2^6 = 64 पते। उपयोगी होस्ट = 64 − 2 = 62 (नेटवर्क पता .0 और ब्रॉडकास्ट .63 छोड़कर, उपयोगी रेंज .1 से .62 तक)।', en: '/26 leaves 32 − 26 = 6 host bits, yielding 2^6 = 64 total addresses. Subtracting network ID (.0) and broadcast (.63) leaves 62 usable host IPs (.1 to .62).'),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'adca_10_q1',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'OSI मॉडल की कौन-सी लेयर IP एड्रेसिंग और राउटिंग के लिए उत्तरदायी है?', en: 'Which OSI layer handles logical IP addressing and packet routing?'),
      options: [
        BilingualText(hi: 'Data Link (Layer 2)', en: 'Data Link (Layer 2)'),
        BilingualText(hi: 'Network (Layer 3)', en: 'Network (Layer 3)'),
        BilingualText(hi: 'Transport (Layer 4)', en: 'Transport (Layer 4)'),
        BilingualText(hi: 'Physical (Layer 1)', en: 'Physical (Layer 1)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Layer 3 (Network) पर Router IP पतों के आधार पर पैकेट्स को मार्ग दिखाते हैं।', en: 'Routers operate at Layer 3 (Network) forwarding packets using IP addresses.'),
    ),
    ExamQuestion(
      id: 'adca_10_q2',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'HTTPS (एन्क्रिप्टेड वेब ट्रैफ़िक) किस मानक पोर्ट नंबर पर चलता है?', en: 'Which well-known port number is used by HTTPS (encrypted web traffic)?'),
      options: [
        BilingualText(hi: '80', en: '80'),
        BilingualText(hi: '443', en: '443'),
        BilingualText(hi: '22', en: '22'),
        BilingualText(hi: '53', en: '53'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'HTTP पोर्ट 80 पर और सुरक्षित TLS-आधारित HTTPS पोर्ट 443 पर कार्य करता है।', en: 'Plain HTTP uses port 80; TLS-encrypted HTTPS uses port 443.'),
    ),
    ExamQuestion(
      id: 'adca_10_q3',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'DHCP द्वारा नए क्लाइंट को IP पता देने की चार-चरणीय प्रक्रिया का सही क्रम क्या है?', en: 'What is the correct order of the 4-step DHCP IP lease process?'),
      options: [
        BilingualText(hi: 'Offer -> Discover -> Ack -> Request', en: 'Offer -> Discover -> Ack -> Request'),
        BilingualText(hi: 'Discover -> Offer -> Request -> Acknowledge', en: 'Discover -> Offer -> Request -> Acknowledge'),
        BilingualText(hi: 'SYN -> ACK -> FIN -> RST', en: 'SYN -> ACK -> FIN -> RST'),
        BilingualText(hi: 'Request -> Ping -> Offer -> Save', en: 'Request -> Ping -> Offer -> Save'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'इसे DORA प्रक्रिया कहते हैं: Discover, Offer, Request, Acknowledge।', en: 'Remember DORA: Discover, Offer, Request, Acknowledge.'),
    ),
    ExamQuestion(
      id: 'adca_10_q4',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक /24 (255.255.255.0) IPv4 सबनेट में कितने उपयोगी होस्ट पते उपलब्ध होते हैं?', en: 'How many usable host addresses are available in a /24 (255.255.255.0) subnet?'),
      options: [
        BilingualText(hi: '256', en: '256'),
        BilingualText(hi: '254', en: '254'),
        BilingualText(hi: '126', en: '126'),
        BilingualText(hi: '62', en: '62'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '2^8 − 2 = 254 (नेटवर्क पता और ब्रॉडकास्ट पता छोड़कर)।', en: 'Subtracting network and broadcast IDs from 256 leaves 254 usable hosts.'),
    ),
    ExamQuestion(
      id: 'adca_10_q5',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'TCP 3-Way Handshake में कौन-से तीन फ़्लैग क्रम से आदान-प्रदान होते हैं?', en: 'Which three flags execute in order during a TCP 3-Way Handshake?'),
      options: [
        BilingualText(hi: 'ACK, FIN, SYN', en: 'ACK, FIN, SYN'),
        BilingualText(hi: 'SYN, SYN-ACK, ACK', en: 'SYN, SYN-ACK, ACK'),
        BilingualText(hi: 'GET, POST, PUT', en: 'GET, POST, PUT'),
        BilingualText(hi: 'RST, SYN, FIN', en: 'RST, SYN, FIN'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'TCP सत्र खोलने से पहले SYN → SYN-ACK → ACK से दोनों पक्षों की पुष्टि करता है।', en: 'SYN -> SYN-ACK -> ACK synchronizes sequence numbers before data exchange.'),
    ),
    ExamQuestion(
      id: 'adca_10_q6',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'स्थानीय IPv4 पते से संगत MAC एड्रेस खोजने वाला प्रोटोकॉल कौन-सा है?', en: 'Which protocol resolves a known local IPv4 address to its hardware MAC address?'),
      options: [
        BilingualText(hi: 'DNS', en: 'DNS'),
        BilingualText(hi: 'ARP', en: 'ARP'),
        BilingualText(hi: 'SMTP', en: 'SMTP'),
        BilingualText(hi: 'FTP', en: 'FTP'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'ARP (Address Resolution Protocol) IP → MAC मैपिंग करता है।', en: 'ARP discovers Ethernet MAC addresses corresponding to local IPv4 hosts.'),
    ),
    ExamQuestion(
      id: 'adca_10_q7',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा मानक नेटवर्क स्विच मुख्य रूप से कार्य करता है?', en: 'At which OSI layer does a standard unmanaged Ethernet switch operate?'),
      options: [
        BilingualText(hi: 'Layer 2 (Data Link)', en: 'Layer 2 (Data Link)'),
        BilingualText(hi: 'Layer 5 (Session)', en: 'Layer 5 (Session)'),
        BilingualText(hi: 'Layer 6 (Presentation)', en: 'Layer 6 (Presentation)'),
        BilingualText(hi: 'Layer 7 (Application)', en: 'Layer 7 (Application)'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'स्विच MAC पतों की तालिका बनाकर Layer 2 पर फ़्रेम अग्रेषित करते हैं।', en: 'Standard switches learn MAC addresses and forward frames at Layer 2.'),
    ),
    ExamQuestion(
      id: 'adca_10_q8',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'IPv6 एड्रेस कितने बिट लंबा होता है?', en: 'How many bits long is an IPv6 address?'),
      options: [
        BilingualText(hi: '32-bit', en: '32-bit'),
        BilingualText(hi: '48-bit', en: '48-bit'),
        BilingualText(hi: '64-bit', en: '64-bit'),
        BilingualText(hi: '128-bit', en: '128-bit'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(hi: 'IPv4 32-bit, MAC 48-bit और IPv6 128-bit लंबा होता है।', en: 'IPv4 = 32 bits, MAC = 48 bits, IPv6 = 128 bits.'),
    ),
    ExamQuestion(
      id: 'adca_10_q9',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा RFC 1918 प्राइवेट IPv4 पता नहीं है?', en: 'Which of the following is NOT a private RFC 1918 IPv4 address?'),
      options: [
        BilingualText(hi: '192.168.10.5', en: '192.168.10.5'),
        BilingualText(hi: '10.20.30.40', en: '10.20.30.40'),
        BilingualText(hi: '172.20.0.15', en: '172.20.0.15'),
        BilingualText(hi: '8.8.8.8', en: '8.8.8.8'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(hi: '8.8.8.8 Google का पब्लिक DNS पता है, प्राइवेट नहीं।', en: '8.8.8.8 is a globally routable public IP address operated by Google DNS.'),
    ),
    ExamQuestion(
      id: 'adca_10_q10',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'असुरक्षित Telnet के स्थान पर एन्क्रिप्टेड रिमोट सर्वर प्रबंधन हेतु कौन-सा पोर्ट व प्रोटोकॉल उपयोग करें?', en: 'Which encrypted protocol and port replace insecure cleartext Telnet?'),
      options: [
        BilingualText(hi: 'FTP (पोर्ट 21)', en: 'FTP (Port 21)'),
        BilingualText(hi: 'SSH (पोर्ट 22)', en: 'SSH (Port 22)'),
        BilingualText(hi: 'HTTP (पोर्ट 80)', en: 'HTTP (Port 80)'),
        BilingualText(hi: 'POP3 (पोर्ट 110)', en: 'POP3 (Port 110)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'SSH (Secure Shell) पोर्ट 22 पर पूर्ण एन्क्रिप्टेड टर्मिनल एक्सेस देता है।', en: 'SSH encrypts credentials and remote sessions securely over TCP port 22.'),
    ),
    ExamQuestion(
      id: 'adca_10_q11',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मानक Cat6 ट्विस्टेड-पेयर कॉपर ईथरनेट केबल की अधिकतम अनुशंसित लंबाई कितनी है?', en: 'What is the maximum standard horizontal run length for Cat6 copper Ethernet cable?'),
      options: [
        BilingualText(hi: '10 मीटर', en: '10 meters'),
        BilingualText(hi: '100 मीटर', en: '100 meters'),
        BilingualText(hi: '1 किलोमीटर', en: '1 kilometer'),
        BilingualText(hi: '10 किलोमीटर', en: '10 kilometers'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '100 मीटर से अधिक दूरी पर सिग्नल कमजोर पड़ता है; वहाँ स्विच या फ़ाइबर उपयोग करें।', en: 'Twisted-pair Ethernet specs guarantee signal integrity up to 100 meters (328 ft).'),
    ),
    ExamQuestion(
      id: 'adca_10_q12',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'लाइव वीडियो कॉल व ऑनलाइन गेमिंग में TCP के बजाय UDP क्यों पसंद किया जाता है?', en: 'Why is UDP favored over TCP for live VoIP calls and fast online gaming?'),
      options: [
        BilingualText(hi: 'UDP डेटा एन्क्रिप्ट करता है', en: 'UDP encrypts every frame'),
        BilingualText(hi: 'UDP कम लेटेंसी और तेज़ डिलीवरी देता है', en: 'UDP avoids handshake/retransmit delay for lower latency'),
        BilingualText(hi: 'UDP में पोर्ट नंबर नहीं होता', en: 'UDP does not use port numbers'),
        BilingualText(hi: 'UDP हमेशा 100% पैकेट गारंटी देता है', en: 'UDP guarantees zero packet loss'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'लाइव बातचीत में पुराने खोए पैकेट को दोबारा मँगवाने से बेहतर तुरंत आगे बढ़ना होता है।', en: 'Real-time streams prefer minimal delay over waiting for retransmitted lost packets.'),
    ),
    ExamQuestion(
      id: 'adca_10_q13',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'DNS मुख्यतः किस पोर्ट नंबर पर कार्य करता है?', en: 'Which default port number serves DNS lookup requests?'),
      options: [
        BilingualText(hi: '25', en: '25'),
        BilingualText(hi: '53', en: '53'),
        BilingualText(hi: '143', en: '143'),
        BilingualText(hi: '3389', en: '3389'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'DNS सामान्य खोज हेतु UDP 53 और ज़ोन ट्रांसफ़र/बड़े उत्तरों हेतु TCP 53 उपयोग करता है।', en: 'DNS operates on port 53 (UDP for standard queries, TCP for large replies/zone transfers).'),
    ),
    ExamQuestion(
      id: 'adca_10_q14',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'आधुनिक ऑफिस Wi-Fi नेटवर्क के लिए कौन-सा सुरक्षा मानक सर्वश्रेष्ठ है?', en: 'Which Wi-Fi security standard offers the strongest protection for modern offices and homes?'),
      options: [
        BilingualText(hi: 'WEP', en: 'WEP'),
        BilingualText(hi: 'Open (No Password)', en: 'Open (No Password)'),
        BilingualText(hi: 'WPA3 (या WPA2-AES)', en: 'WPA3 (or WPA2-AES)'),
        BilingualText(hi: 'TKIP Only', en: 'TKIP Only'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'WEP मिनटों में टूट सकता है; हमेशा WPA3 या WPA2-AES चुनें।', en: 'WPA3 provides modern SAE encryption; WPA2-AES remains the solid fallback.'),
    ),
    ExamQuestion(
      id: 'adca_10_q15',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'विद्युत व्यवधान (EMI) से पूर्णतः मुक्त और कई किलोमीटर दूरी के लिए कौन-सा माध्यम श्रेष्ठ है?', en: 'Which cable medium is immune to electromagnetic interference (EMI) and spans kilometers?'),
      options: [
        BilingualText(hi: 'Cat5e कॉपर', en: 'Cat5e copper'),
        BilingualText(hi: 'ऑप्टिकल फ़ाइबर (Fiber Optic)', en: 'Fiber optic cable'),
        BilingualText(hi: 'टेलीफ़ोन तार', en: 'Legacy phone cord'),
        BilingualText(hi: 'USB केबल', en: 'USB cable'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'फ़ाइबर केबल बिजली की बजाय प्रकाश तरंगें भेजती है, अतः EMI से प्रभावित नहीं होती।', en: 'Fiber transmits light pulses through glass/plastic, ignoring electrical interference.'),
    ),
    ExamQuestion(
      id: 'adca_10_q16',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी होस्ट के अपने ही TCP/IP स्टैक की जाँच करने हेतु कौन-सा Loopback पता पिंग करते हैं?', en: 'Which IPv4 loopback address verifies your own local TCP/IP stack?'),
      options: [
        BilingualText(hi: '192.168.0.0', en: '192.168.0.0'),
        BilingualText(hi: '127.0.0.1', en: '127.0.0.1'),
        BilingualText(hi: '255.255.255.255', en: '255.255.255.255'),
        BilingualText(hi: '0.0.0.0', en: '0.0.0.0'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '127.0.0.1 स्थानीय होस्ट (localhost) लूपबैक परीक्षण पता है।', en: '127.0.0.1 routes traffic internally back to the local OS network stack.'),
    ),
    ExamQuestion(
      id: 'adca_10_q17',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सैकड़ों प्राइवेट LAN डिवाइसों को एक ही पब्लिक IP से इंटरनेट देने वाली राउटर तकनीक कौन-सी है?', en: 'Which router feature lets many private LAN hosts share a single public WAN IP?'),
      options: [
        BilingualText(hi: 'NAT', en: 'NAT'),
        BilingualText(hi: 'MAC Cloning', en: 'MAC Cloning'),
        BilingualText(hi: 'IMAP', en: 'IMAP'),
        BilingualText(hi: 'CRC', en: 'CRC'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'NAT (Network Address Translation) प्राइवेट IP व पोर्ट को पब्लिक IP में मैप करता है।', en: 'NAT translates internal private addresses into the router\'s public IP.'),
    ),
    ExamQuestion(
      id: 'adca_10_q18',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'दो राउटरों के बीच पॉइंट-टू-पॉइंट लिंक हेतु ठीक 2 उपयोगी होस्ट देने वाला सबनेट कौन-सा है?', en: 'Which CIDR prefix gives exactly 2 usable host IPs for a point-to-point router link?'),
      options: [
        BilingualText(hi: '/24', en: '/24'),
        BilingualText(hi: '/26', en: '/26'),
        BilingualText(hi: '/28', en: '/28'),
        BilingualText(hi: '/30', en: '/30'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(hi: '/30 में 2 हॉस्ट बिट्स होते हैं: 2^2 − 2 = 2 उपयोगी IP।', en: '/30 leaves 2 host bits -> 4 total addresses -> 2 usable endpoint IPs.'),
    ),
    ExamQuestion(
      id: 'adca_10_q19',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'नेटवर्क में कैश्ड IP-to-MAC मैपिंग देखने की Windows/Linux कमांड कौन-सी है?', en: 'Which command displays the local system\'s cached IP-to-MAC table?'),
      options: [
        BilingualText(hi: 'arp -a', en: 'arp -a'),
        BilingualText(hi: 'dir /w', en: 'dir /w'),
        BilingualText(hi: 'chkdsk', en: 'chkdsk'),
        BilingualText(hi: 'cls', en: 'cls'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'arp -a स्थानीय नेटवर्क पड़ोसियों के IP व भौतिक MAC पते दिखाता है।', en: 'arp -a lists resolved LAN IP-to-MAC entries in the ARP cache.'),
    ),
    ExamQuestion(
      id: 'adca_10_q20',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'MySQL डेटाबेस सर्वर का डिफ़ॉल्ट TCP पोर्ट नंबर क्या है?', en: 'What is the default TCP listening port for MySQL database servers?'),
      options: [
        BilingualText(hi: '143', en: '143'),
        BilingualText(hi: '3306', en: '3306'),
        BilingualText(hi: '5432', en: '5432'),
        BilingualText(hi: '8080', en: '8080'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'MySQL 3306 पर और PostgreSQL 5432 पर सुनता है।', en: 'MySQL defaults to TCP 3306 (PostgreSQL uses 5432).'),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'adca_10_fb1',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एक मानक ईथरनेट MAC एड्रेस ______ बिट्स लंबा होता है।', en: 'A standard IEEE Ethernet MAC address is ______ bits long.'),
      acceptedAnswers: ['48'],
      explanation: BilingualText(hi: 'MAC एड्रेस 48-bit (6 बाइट) हेक्साडेसिमल पता होता है।', en: 'MAC addresses consist of 48 bits written as six hex pairs.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb2',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'डोमेन नाम को IP पते में बदलने वाली सेवा ______ कहलाती है।', en: 'The directory system that translates domain names into IP addresses is ______.'),
      acceptedAnswers: ['dns'],
      explanation: BilingualText(hi: 'DNS (Domain Name System) इंटरनेट की फ़ोनबुक है।', en: 'DNS resolves human-friendly hostnames to numeric IPs.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb3',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows में DNS कैश साफ़ करने के लिए ipconfig /______ चलाया जाता है।', en: 'To clear the cached DNS resolver entries on Windows, run ipconfig /______.'),
      acceptedAnswers: ['flushdns'],
      explanation: BilingualText(hi: 'ipconfig /flushdns पुरानी गलत DNS प्रविष्टियाँ तुरंत हटा देता है।', en: 'ipconfig /flushdns forces fresh DNS queries.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb4',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'ईथरनेट कॉपर केबल के अंत में लगने वाला 8-पिन पारदर्शी कनेक्टर ______ कहलाता है।', en: 'The standard 8-pin modular connector crimped on Cat6 Ethernet cables is ______.'),
      acceptedAnswers: ['rj-45', 'rj45', 'rj 45'],
      explanation: BilingualText(hi: 'RJ-45 ईथरनेट LAN के लिए मानक कनेक्टर है।', en: 'RJ-45 terminates twisted-pair Ethernet patch cables.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb5',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'OSI मॉडल में Data Link लेयर के डेटा पैकेज को ______ कहते हैं।', en: 'At the Data Link layer (Layer 2) of the OSI model, the PDU is called a ______.'),
      acceptedAnswers: ['frame'],
      explanation: BilingualText(hi: 'Transport = Segment, Network = Packet, Data Link = Frame।', en: 'Layer 2 encapsulates packets into Ethernet Frames.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb6',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एक ही Cat6 केबल से डेटा व बिजली दोनों भेजने वाली तकनीक ______ कहलाती है।', en: 'Technology supplying both Ethernet data and DC power over one Cat6 cable is ______.'),
      acceptedAnswers: ['poe'],
      explanation: BilingualText(hi: 'PoE (Power over Ethernet) Wi-Fi AP और CCTV कैमरा लगाने में बेहद उपयोगी है।', en: 'PoE stands for Power over Ethernet.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb7',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'सार्वजनिक Wi-Fi पर डेटा को एन्क्रिप्टेड सुरंग से सुरक्षित रखने वाला टूल ______ है।', en: 'A ______ creates an encrypted tunnel across untrusted public networks.'),
      acceptedAnswers: ['vpn'],
      explanation: BilingualText(hi: 'VPN (Virtual Private Network) डेटा को जासूसी से बचाता है।', en: 'VPN stands for Virtual Private Network.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb8',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'SMTP का उपयोग मुख्यतः ईमेल ______ के लिए किया जाता है।', en: 'SMTP (Simple Mail Transfer Protocol) is used primarily for ______ emails.'),
      acceptedAnswers: ['sending', 'send'],
      explanation: BilingualText(hi: 'SMTP भेजने हेतु और IMAP/POP3 ईमेल प्राप्त करने हेतु उपयोग होते हैं।', en: 'SMTP handles outgoing mail delivery; IMAP/POP3 retrieve mail.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb9',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'IPv4 पता 169.254.x.x ______ समस्या दर्शाता है जब DHCP उत्तर न दे।', en: 'An IPv4 address in 169.254.x.x indicates ______ auto-configuration after DHCP failure.'),
      acceptedAnswers: ['apipa'],
      explanation: BilingualText(hi: 'APIPA (Automatic Private IP Addressing) तब लागू होता है जब DHCP सर्वर नहीं मिलता।', en: 'APIPA assigns link-local addresses when no DHCP lease succeeds.'),
    ),
    ExamQuestion(
      id: 'adca_10_fb10',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows Remote Desktop Protocol (RDP) डिफ़ॉल्ट रूप से पोर्ट ______ उपयोग करता है।', en: 'Windows Remote Desktop Protocol (RDP) listens on default TCP port ______.'),
      acceptedAnswers: ['3389'],
      explanation: BilingualText(hi: 'पोर्ट 3389 को सीधे सार्वजनिक इंटरनेट पर खुला नहीं रखना चाहिए; हमेशा VPN का प्रयोग करें।', en: 'Always place port 3389 behind a VPN rather than exposing it directly online.'),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'adca_10_tf1',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'ऑप्टिकल फ़ाइबर केबल में डेटा विद्युत धारा के रूप में भेजा जाता है।', en: 'Fiber-optic cables transmit network data as electrical voltages along copper wires.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'फ़ाइबर में डेटा प्रकाश (laser/LED light pulses) के रूप में यात्रा करता है।', en: 'Fiber optics carry pulses of light through glass or plastic cores.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf2',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक मानक Hub केवल लक्षित पोर्ट को डेटा भेजता है, जबकि Switch सभी को प्रसारित करता है।', en: 'A Hub sends frames only to the intended recipient port while a Switch broadcasts to all ports.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'यह उल्टा है: Hub सभी पोर्ट्स पर ब्रॉडकास्ट करता है और Switch MAC तालिका देखकर सही पोर्ट पर भेजता है।', en: 'Reversed: Hubs broadcast blindly; Switches forward selectively using MAC tables.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf3',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'VLAN द्वारा एक ही फिजिकल स्विच पर Guest Wi-Fi और Accounts विभाग को सुरक्षित रूप से अलग रखा जा सकता है।', en: 'VLANs allow one physical managed switch to isolate Guest Wi-Fi from sensitive Accounts systems.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'VLAN तार्किक पृथक्करण कर प्रसारण डोमेन और सुरक्षा सीमा अलग बनाते हैं।', en: 'VLAN tagging segments Layer 2 traffic logically across shared switch hardware.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf4',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'WEP आधुनिक कार्यालय Wi-Fi के लिए सबसे सुरक्षित एन्क्रिप्शन मानक है।', en: 'WEP is the strongest recommended wireless security protocol for modern offices.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'WEP अत्यंत असुरक्षित और पुराना है; WPA3 या WPA2-AES उपयोग करें।', en: 'WEP is trivially crackable; always deploy WPA3 or WPA2-AES.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf5',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'HTTP (पोर्ट 80) पासवर्ड और फ़ॉर्म डेटा को बिना एन्क्रिप्शन सादे टेक्स्ट में भेजता है।', en: 'Unencrypted HTTP (port 80) transmits passwords and form data in readable cleartext.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'संवेदनशील डेटा हेतु हमेशा TLS एन्क्रिप्टेड HTTPS (पोर्ट 443) उपयोग करें।', en: 'Anyone on the path can sniff HTTP; always enforce HTTPS (TLS).'),
    ),
    ExamQuestion(
      id: 'adca_10_tf6',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक ही नेटवर्क में दो अलग डिवाइसों को एक ही स्थिर IPv4 पता देने पर IP Conflict हो जाएगा।', en: 'Assigning the same static IPv4 address to two devices on the same LAN causes an IP conflict.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'प्रत्येक होस्ट का IP अपने सबनेट में अद्वितीय होना अनिवार्य है।', en: 'Every active host on a subnet must hold a unique IPv4 address.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf7',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'बैंडविड्थ (Mbps) और लेटेंसी (ms) एक ही चीज़ के दो नाम हैं।', en: 'Bandwidth (Mbps) and latency (ms) measure the exact same network characteristic.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'बैंडविड्थ डेटा क्षमता है (पाइप की चौड़ाई) और लेटेंसी पहुँचने में लगा समय (देरी) है।', en: 'Bandwidth is capacity/rate; latency is round-trip travel delay.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf8',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'DNS के MX रिकॉर्ड का उपयोग डोमेन के ईमेल सर्वर की पहचान के लिए होता है।', en: 'DNS MX records direct incoming email to a domain\'s mail servers.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'MX का पूरा नाम Mail Exchange रिकॉर्ड है।', en: 'MX stands for Mail Exchange.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf9',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'RDP पोर्ट 3389 को बिना VPN सीधे सार्वजनिक इंटरनेट पर खोलना सुरक्षित अभ्यास है।', en: 'Exposing Windows RDP (port 3389) directly to the public Internet without a VPN is safe practice.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'सीधे खुला RDP रैंसमवेयर और ब्रूट-फोर्स हमलों का प्रमुख निशाना होता है।', en: 'Publicly exposed RDP ports are prime targets for brute-force and ransomware intrusions.'),
    ),
    ExamQuestion(
      id: 'adca_10_tf10',
      courseId: 'adca',
      chapterId: 'adca_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'इंटरनेट सबसे बड़ा उदाहरण है एक WAN (Wide Area Network) का।', en: 'The global Internet is the largest example of a Wide Area Network (WAN).'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'WAN शहरों, देशों और महाद्वीपों में फैले नेटवर्कों को आपस में जोड़ता है।', en: 'WANs interconnect networks across vast geographic distances.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'Switch और Router में दो मुख्य अंतर लिखिए।', en: 'State two key differences between a Switch and a Router.'),
      answer: BilingualText(hi: '1. Switch Layer 2 पर MAC एड्रेस से एक ही LAN में डेटा भेजता है। 2. Router Layer 3 पर IP एड्रेस द्वारा अलग-अलग नेटवर्कों (जैसे LAN को इंटरनेट से) को जोड़ता है।', en: '1. A Switch operates at Layer 2 forwarding frames inside a LAN using MAC addresses. 2. A Router operates at Layer 3 routing packets between different networks using IP addresses.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'TCP और UDP में अंतर संक्षेप में बताइए।', en: 'Briefly explain the difference between TCP and UDP.'),
      answer: BilingualText(hi: 'TCP कनेक्शन-आधारित व विश्वसनीय है (3-Way Handshake, पुनः प्रेषण), जैसे HTTPS व ईमेल। UDP कनेक्शन-रहित व अत्यंत तेज़ है, जैसे लाइव वीडियो, VoIP और गेमिंग।', en: 'TCP guarantees reliable ordered delivery via handshake and retransmissions (HTTPS, email). UDP skips handshakes for ultra-low latency (VoIP, gaming, live video, DNS).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'DHCP की DORA प्रक्रिया के चारों चरण लिखिए।', en: 'Name the four steps of DHCP\'s DORA process.'),
      answer: BilingualText(hi: '1. Discover (क्लाइंट सर्वर खोजता है), 2. Offer (सर्वर IP प्रस्तावित करता है), 3. Request (क्लाइंट प्रस्ताव स्वीकारता है), 4. Acknowledge (सर्वर लीज़ पक्की करता है)।', en: '1. Discover (client broadcasts), 2. Offer (server proposes IP), 3. Request (client accepts), 4. Acknowledge (server finalizes lease).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'IP एड्रेस और MAC एड्रेस में क्या अंतर है?', en: 'Differentiate between an IP address and a MAC address.'),
      answer: BilingualText(hi: 'IP पता तार्किक (Logical) व परिवर्तनशील होता है (32/128-bit) जो इंटरनेट रूटिंग कराता है। MAC पता भौतिक (Physical, 48-bit) व NIC में स्थायी रूप से अंकित होता है जो LAN में पहचान देता है।', en: 'IP is a changeable logical address (32/128-bit) used for end-to-end routing. MAC is a 48-bit hardware address burned into the NIC for local LAN delivery.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'RFC 1918 की तीनों प्राइवेट IPv4 रेंज लिखिए।', en: 'List the three RFC 1918 private IPv4 address ranges.'),
      answer: BilingualText(hi: '10.0.0.0/8 (10.0.0.0 – 10.255.255.255), 172.16.0.0/12 (172.16.0.0 – 172.31.255.255), और 192.168.0.0/16 (192.168.0.0 – 192.168.255.255)।', en: '10.0.0.0/8, 172.16.0.0/12 (172.16.0.0 – 172.31.255.255), and 192.168.0.0/16.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'NAT (Network Address Translation) क्यों आवश्यक है?', en: 'Why is NAT essential for IPv4 networks?'),
      answer: BilingualText(hi: 'IPv4 पतों की कमी के कारण NAT एक पूरे घर या ऑफिस के सभी प्राइवेट डिवाइसों को केवल एक ही पब्लिक IP पते के पीछे इंटरनेट चलाने की सुविधा देता है।', en: 'Due to IPv4 exhaustion, NAT lets hundreds of internal private LAN devices share a single public WAN IP address while also hiding internal topology.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'ऑप्टिकल फ़ाइबर केबल के दो लाभ बताइए।', en: 'List two key advantages of fiber-optic cabling over copper.'),
      answer: BilingualText(hi: '1. कई किलोमीटर तक बिना सिग्नल हानि उच्च-गति (Gbps/Tbps) ट्रांसमिशन। 2. विद्युत चुंबकीय हस्तक्षेप (EMI) से पूर्णतः मुक्त।', en: '1. Carries multi-gigabit traffic over kilometers with minimal attenuation. 2. Completely immune to electromagnetic interference (EMI).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'बैंडविड्थ और लेटेंसी में अंतर उदाहरण सहित बताएं।', en: 'Differentiate between bandwidth and latency with an analogy.'),
      answer: BilingualText(hi: 'बैंडविड्थ पानी के पाइप की चौड़ाई है (एक साथ कितना डेटा जा सकता है — Mbps), जबकि लेटेंसी एक बूँद को एक छोर से दूसरे छोर तक पहुँचने में लगा समय है (ms)।', en: 'Bandwidth is the width of a pipe (maximum data volume per second in Mbps/Gbps); latency is travel time for a packet to arrive and respond (ms).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Guest Wi-Fi को मुख्य ऑफिस नेटवर्क से अलग क्यों रखना चाहिए?', en: 'Why should Guest Wi-Fi be isolated from the main office LAN?'),
      answer: BilingualText(hi: 'यदि किसी आगंतुक के फ़ोन में मैलवेयर हो, तो VLAN पृथक्करण के कारण वह कंपनी के सर्वर, प्रिंटर या अकाउंटिंग कंप्यूटर तक नहीं पहुँच पाएगा।', en: 'VLAN and client isolation prevent infected visitor devices from snooping on office printers, file shares, or internal SQL databases.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'tracert (traceroute) कमांड क्या काम करती है?', en: 'What does the tracert / traceroute command reveal?'),
      answer: BilingualText(hi: 'यह किसी गंतव्य सर्वर तक पहुँचने के रास्ते में आने वाले प्रत्येक राउटर (Hop) की पहचान और उस तक पहुँचने में लगे समय (ms) की सूची दिखाती है।', en: 'It lists every router hop along the path to a destination along with round-trip latency, helping pinpoint where traffic slows down or drops.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'OSI 7-लेयर मॉडल की प्रत्येक परत के मुख्य कार्य, प्रोटोकॉल और डेटा इकाई (PDU) का विस्तृत वर्णन कीजिए।',
        en: 'Explain all 7 layers of the OSI reference model including their primary function, protocols, and PDU units.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Physical (Bits): केबल, फ़ाइबर, वोल्टेज व Wi-Fi रेडियो तरंगें।\n2. Data Link (Frames): MAC एड्रेसिंग, एरर डिटेक्शन, Switch।\n3. Network (Packets): लॉजिकल IP एड्रेसिंग व रूटिंग (IP, ICMP, Router)।\n4. Transport (Segments/Datagrams): पोर्ट नंबर, विश्वसनीयता व फ़्लो कंट्रोल (TCP/UDP)।\n5. Session: संवाद सत्र बनाना, सिंक्रनाइज़ व समाप्त करना।\n6. Presentation: डेटा एन्क्रिप्शन (TLS/SSL), कम्प्रेशन व फ़ॉर्मैट रूपांतरण।\n7. Application: यूज़र-स्तरीय सेवाएँ (HTTP, HTTPS, DNS, SMTP, SSH)।',
        en: '1. Physical (Bits): Copper, fiber, RF signals, electrical encoding.\n2. Data Link (Frames): MAC addressing, error framing, Layer 2 switching.\n3. Network (Packets): IP logical addressing, subnetting, routing (IP, ICMP).\n4. Transport (Segments/Datagrams): Ports, multiplexing, TCP reliability vs UDP speed.\n5. Session: Establishes, manages, and terminates application dialogs.\n6. Presentation: Formatting, compression, and TLS/SSL encryption.\n7. Application: End-user network interfaces (HTTP, HTTPS, DNS, SMTP, SSH).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'IPv4 सबनेटिंग क्या है? 192.168.100.0/24 को चार बराबर विभागों के लिए विभाजित करके पूर्ण तालिका बनाइए।',
        en: 'What is IPv4 subnetting? Split 192.168.100.0/24 into four equal subnets and document every range.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. उद्देश्य: IP की बर्बादी रोकना, ब्रॉडकास्ट ट्रैफ़िक कम करना और सुरक्षा पृथक्करण।\n2. गणना: 4 सबनेट हेतु 2 बिट्स उधार → /24 + 2 = /26 (Mask: 255.255.255.192), प्रत्येक में 64 कुल व 62 उपयोगी होस्ट।\n3. सबनेट 1: Net .0 | Usable .1–.62 | Broadcast .63\n4. सबनेट 2: Net .64 | Usable .65–.126 | Broadcast .127\n5. सबनेट 3: Net .128 | Usable .129–.190 | Broadcast .191\n6. सबनेट 4: Net .192 | Usable .193–.254 | Broadcast .255',
        en: '1. Purpose: Reduces broadcast noise, saves address space, and enforces departmental security.\n2. Calculation: Borrow 2 host bits for 4 subnets -> /26 (255.255.255.192), block size 64, 62 usable hosts each.\n3. Subnet 1: 192.168.100.0 | Usable .1–.62 | Broadcast .63\n4. Subnet 2: 192.168.100.64 | Usable .65–.126 | Broadcast .127\n5. Subnet 3: 192.168.100.128 | Usable .129–.190 | Broadcast .191\n6. Subnet 4: 192.168.100.192 | Usable .193–.254 | Broadcast .255',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'TCP और UDP में विस्तृत अंतर समझाते हुए TCP 3-Way Handshake की व्याख्या कीजिए।',
        en: 'Compare TCP and UDP in detail and walk through the TCP 3-Way Handshake.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. TCP गुण: कनेक्शन-आधारित, सीक्वेंस नंबर, ACK पावती, री-ट्रांसमिशन और कंजेशन कंट्रोल (HTTPS, SSH, SMTP, SQL)।\n2. 3-Way Handshake:\n   - SYN: क्लाइंट शुरुआती सीक्वेंस नंबर भेजकर अनुरोध करता है।\n   - SYN-ACK: सर्वर स्वीकार कर अपना सीक्वेंस नंबर भेजता है।\n   - ACK: क्लाइंट पुष्टि भेजता है और विश्वसनीय डेटा प्रवाह शुरू होता है।\n3. UDP गुण: कनेक्शन-रहित, हल्का हेडर, कोई हैंडशेक या पुनः प्रयास नहीं, अतः न्यूनतम लेटेंसी (VoIP, गेमिंग, DNS, लाइव स्ट्रीमिंग)।',
        en: '1. TCP Features: Connection-oriented, sequence tracking, ACKs, retransmission, and flow/congestion control (HTTPS, SSH, SMTP, SQL).\n2. 3-Way Handshake:\n   - SYN: Client sends initial sequence number requesting connection.\n   - SYN-ACK: Server acknowledges and responds with its own sequence number.\n   - ACK: Client confirms receipt; bidirectional transfer begins.\n3. UDP Features: Stateless, lightweight 8-byte header, zero handshake delay — ideal for VoIP, gaming, DNS, and live broadcasts.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'एक ऑफिस में "इंटरनेट काम नहीं कर रहा" समस्या का आप CLI टूल्स द्वारा क्रमबद्ध निदान कैसे करेंगे?',
        en: 'Walk through a systematic CLI troubleshooting workflow when an office workstation reports "No Internet".',
      ),
      outlineAnswer: BilingualText(
        hi: '1. भौतिक जांच: NIC लिंक LED, Cat6 केबल और Wi-Fi सिग्नल देखें।\n2. ipconfig /all: जाँचें कि IP 169.254.x.x (APIPA) तो नहीं है और Gateway/DNS वैध हैं।\n3. ping 127.0.0.1: स्थानीय TCP/IP ड्राइवर की सेहत सत्यापित करें।\n4. ping <Default Gateway>: LAN स्विच और राउटर तक पहुँच सत्यापित करें।\n5. ping 8.8.8.8: बाहरी WAN रूटिंग जाँचें; यहाँ विफल होने पर ISP/राउटर जांचें।\n6. nslookup google.com व ipconfig /flushdns: यदि 8.8.8.8 सफल हो और यह विफल हो, तो DNS समस्या ठीक करें।\n7. tracert google.com: ठीक किस हॉप पर पैकेट ड्रॉप हो रहे हैं यह पता लगाएँ।',
        en: '1. Physical Check: Verify NIC link LEDs, patch cord seating, or Wi-Fi association.\n2. ipconfig /all: Confirm valid DHCP lease (not 169.254.x.x APIPA) plus proper Gateway and DNS.\n3. ping 127.0.0.1: Verify local OS TCP/IP stack integrity.\n4. ping <Default Gateway>: Confirm Layer 2/LAN path to the local router.\n5. ping 8.8.8.8: Test external WAN routing without DNS dependency.\n6. nslookup google.com & ipconfig /flushdns: Isolate and repair DNS failures if raw IP ping succeeded.\n7. tracert google.com: Identify the exact router hop introducing packet loss or latency.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'आधुनिक व्यावसायिक नेटवर्क को सुरक्षित रखने के 6 प्रमुख उपाय (Firewall, VLAN, WPA3, VPN, MFA, HTTPS) समझाइए।',
        en: 'Explain six essential controls to secure a modern business network against cyber threats.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. Firewall & Least Privilege: केवल आवश्यक पोर्ट (जैसे 443) खोलें और अनधिकृत इनबाउंड ट्रैफ़िक ब्लॉक करें।\n2. VLAN Segmentation: Admin, Staff, CCTV और Guest Wi-Fi को अलग-अलग तार्किक नेटवर्क में बाँटें।\n3. WPA3 / WPA2-AES: मज़बूत Wi-Fi पासफ़्रेज़, WPS बंद और नियमित फ़र्मवेयर अपडेट।\n4. VPN: रिमोट कार्य और RDP (3389) हेतु सीधे पोर्ट फॉरवर्ड करने की बजाय एन्क्रिप्टेड VPN टनल उपयोग करें।\n5. HTTPS (TLS): सभी वेब पोर्टल पर एन्क्रिप्शन अनिवार्य रखें।\n6. MFA & Phishing Awareness: सभी ईमेल, राउटर और क्लाउड खातों पर मल्टी-फ़ैक्टर ऑथेंटिकेशन लागू करें।',
        en: '1. Firewall Policies: Enforce default-deny inbound rules exposing only strictly required services.\n2. VLAN Segmentation: Separate Admin, Staff, IoT/CCTV, and Guest Wi-Fi broadcast domains.\n3. Wi-Fi Hardening: Mandate WPA3 or WPA2-AES, disable WPS, change default router credentials, and update firmware.\n4. VPN for Remote Access: Eliminate raw exposed RDP/SSH ports by tunneling staff over an encrypted VPN.\n5. TLS/HTTPS Everywhere: Protect credentials and APIs against eavesdropping.\n6. MFA & Awareness: Roll out multi-factor authentication and regular phishing training to defend the human layer.',
      ),
    ),
  ],
);
