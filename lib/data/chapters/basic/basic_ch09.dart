import '../../../models/course_models.dart';

const Chapter basicCh09 = Chapter(
  id: 'basic_9',
  courseId: 'basic',
  number: 9,
  title: BilingualText(
    hi: 'इंटरनेट और ईमेल (Internet & Email)',
    en: 'Internet and Email',
  ),
  summary: BilingualText(
    hi: 'इंटरनेट बनाम WWW, कनेक्शन प्रकार, वेब ब्राउज़र, सर्च इंजन, URL की संरचना, HTTP बनाम HTTPS, ईमेल की कार्यप्रणाली (To/Cc/Bcc), प्रोटोकॉल, ऑनलाइन सेवाएँ और नेटिकेट।',
    en: 'Foundational guide to the Internet and Email covering Internet vs WWW, connection types, browsers, search engines, URL anatomy, HTTP vs HTTPS, email composition (To/Cc/Bcc), protocols, digital services, and netiquette.',
  ),
  introduction: BilingualText(
    hi: 'इंटरनेट आज आधुनिक जीवन, शिक्षा, व्यापार, बैंकिंग और संचार की रीढ़ बन चुका है। यह दुनिया भर के करोड़ों कंप्यूटरों, मोबाइल फ़ोन और सर्वरों को आपस में जोड़ने वाला विशाल नेटवर्क है, जिससे हम सेकंडों में जानकारी खोज सकते हैं और संदेश भेज सकते हैं। ईमेल (Electronic Mail) औपचारिक संवाद, आवेदन, नौकरी और दस्तावेज़ आदान-प्रदान का सबसे विश्वसनीय माध्यम है। इस अध्याय में आप सरल हिंदी और अंग्रेज़ी में इंटरनेट, वेबसाइट, ब्राउज़र, सुरक्षित HTTPS कनेक्शन, ईमेल के सभी भाग और डिजिटल सेवाओं का सही उपयोग सीखेंगे।',
    en: 'The Internet forms the backbone of modern education, business, banking, and communication. It is a vast global network connecting billions of computers, smartphones, and servers so information can travel anywhere within seconds. Email (Electronic Mail) remains the most reliable formal medium for sending applications, official notices, and file attachments. In this chapter, you will clearly understand how the Internet works, how browsers and search engines differ, URL structure, HTTPS safety, email fields, protocols, and everyday digital services.',
    simpleHi: 'आज सुबह उठने से लेकर रात सोने तक हम किसी न किसी रूप में इंटरनेट इस्तेमाल करते हैं — कभी Google पर पढ़ाई खोजनी हो, कभी फ़ॉर्म भरना हो, कभी Gmail से रिज़्यूमे भेजना हो या UPI से पेमेंट करना हो। इंटरनेट सच में आज की ज़रूरत बन चुका है। इस अध्याय में हम बिल्कुल आसान भाषा में समझेंगे कि इंटरनेट और WWW में क्या फ़र्क़ है, Chrome जैसे ब्राउज़र सुरक्षित तरीके से कैसे चलाएँ, प्रोफ़ेशनल ईमेल कैसे लिखें और ऑनलाइन धोखे से बचते हुए डिजिटल सेवाओं का फायदा कैसे उठाएँ।',
    simpleEn: 'From searching study topics and filling out online forms to emailing a resume or paying via UPI, the Internet quietly powers everyday life. In this chapter, we will demystify how the Internet and WWW differ, how to browse safely in Chrome, how to send clean professional emails, and how to use everyday digital services smartly without falling into traps.',
  ),
  durationMinutes: 80,
  notes: [
    NoteSection(
      id: 'basic_9_n1',
      tag: BilingualText(hi: 'परिचय', en: 'Introduction'),
      heading: BilingualText(
        hi: '1. इंटरनेट क्या है और WWW से क्या अंतर है?',
        en: '1. What is the Internet vs WWW?',
      ),
      content: BilingualText(
        hi: 'इंटरनेट (International Network) दुनिया भर के कंप्यूटर नेटवर्क का एक विशाल भौतिक और डिजिटल जाल है जो केबल, ऑप्टिकल फाइबर, सैटेलाइट और वायरलेस तरंगों से जुड़ा होता है। WWW (World Wide Web), जिसका आविष्कार Tim Berners-Lee ने 1989 में किया था, इंटरनेट के ऊपर चलने वाली वेबसाइटों और वेबपेजों की एक सेवा है। इंटरनेट सड़क की तरह है और WWW उस सड़क पर चलने वाली सेवाओं में से एक प्रमुख सेवा है।',
        en: 'The Internet (International Network) is a massive global network of interconnected computers linked via optical fibers, cables, satellites, and wireless signals. The World Wide Web (WWW), invented by Tim Berners-Lee in 1989, is a collection of interconnected web pages running on top of the Internet. Think of the Internet as the highway system, and WWW as one of the major services traveling along it.',
        simpleHi: 'लोग अक्सर इंटरनेट और WWW को एक ही समझ लेते हैं, पर एक मज़ेदार तुलना देखिए: इंटरनेट एक बड़ी हाईवे सड़क है जो पूरी दुनिया के कंप्यूटरों और मोबाइल को केबल व सिग्नल से जोड़ती है। और WWW (World Wide Web) उस सड़क पर चलने वाली एक मशहूर सेवा है — यानी वेबसाइटें और वेबपेज, जिन्हें Tim Berners-Lee ने 1989 में बनाया था। ईमेल और वीडियो कॉल भी इसी सड़क पर चलते हैं।',
        simpleEn: 'Many people treat the Internet and WWW as synonyms, so picture a simple analogy: the Internet is the massive global highway linking phones, laptops, and servers via cables and wireless signals. The World Wide Web (WWW), invented by Tim Berners-Lee in 1989, is one major service traveling along that highway — the websites you open in a browser.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'इंटरनेट का मुख्य काम डेटा पहुँचाना है (Email, Chat, Gaming, Cloud, WWW)।',
          en: 'The Internet carries multiple services: Email, Chat, Gaming, Cloud, and WWW.',
        ),
        BilingualText(
          hi: 'WWW वेबपेजों (HTML) का संग्रह है जिसे ब्राउज़र से देखा जाता है।',
          en: 'WWW is the collection of HTML web pages viewed through a web browser.',
        ),
        BilingualText(
          hi: 'IP Address प्रत्येक डिवाइस की नेटवर्क पहचान संख्या है।',
          en: 'Every connected device receives a unique identifying IP Address.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n2',
      tag: BilingualText(hi: 'कनेक्शन', en: 'Connectivity'),
      heading: BilingualText(
        hi: '2. इंटरनेट कनेक्शन के प्रकार और ISP',
        en: '2. Internet Connection Types and ISP',
      ),
      content: BilingualText(
        hi: 'घर या ऑफिस में इंटरनेट चलाने के लिए हमें एक ISP (Internet Service Provider) की सेवा लेनी होती है — जैसे Jio, Airtel, BSNL या ACT। डेटा गति को Bandwidth कहा जाता है और इसे Mbps (Megabits per second) या Gbps में मापा जाता है।',
        en: 'To connect a home or office to the Internet, you subscribe to an ISP (Internet Service Provider) such as Jio, Airtel, BSNL, or ACT. Data transfer capacity is called Bandwidth, usually measured in Mbps (Megabits per second) or Gbps.',
        simpleHi: 'इंटरनेट चलाने के लिए हमें किसी कंपनी का कनेक्शन लेना पड़ता है, जैसे Jio, Airtel, BSNL या ACT — इन्हें ISP (Internet Service Provider) कहते हैं। और आप अक्सर सुनते होंगे "मेरा नेट 100 Mbps का है" — ये वही Bandwidth है, यानी एक सेकंड में आपका कनेक्शन कितना डेटा ला-ले जा सकता है।',
        simpleEn: 'To get online at home or work, you subscribe to an ISP (Internet Service Provider) like Jio, Airtel, BSNL, or ACT. When plans advertise "100 Mbps", that number is Bandwidth — basically how wide the water pipe is, telling you how fast data flows per second.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Fiber Broadband (FTTH): ऑप्टिकल फाइबर से मिलने वाली सबसे तेज़ और स्थिर गति।',
          en: 'Fiber Broadband (FTTH): Fastest and most stable connectivity using optical glass fibers.',
        ),
        BilingualText(
          hi: 'Mobile Data (4G/5G): स्मार्टफोन से कहीं भी इंटरनेट उपयोग व Hotspot शेयरिंग।',
          en: 'Mobile Data (4G/5G): Wireless Internet anywhere with Hotspot sharing.',
        ),
        BilingualText(
          hi: 'Wi-Fi और Ethernet: Wi-Fi वायरलेस सुविधा देता है, जबकि Ethernet केबल अधिक स्थिर गति देता है।',
          en: 'Wi-Fi provides wireless convenience; Ethernet cables offer lower latency and stability.',
        ),
        BilingualText(
          hi: 'Modem और Router: Modem ISP सिग्नल को बदलता है, Router उसे घर के कई डिवाइस में बाँटता है।',
          en: 'Modem converts ISP signals into digital data; Router shares that connection across multiple devices.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n3',
      tag: BilingualText(hi: 'ब्राउज़र बनाम सर्च', en: 'Browser vs Search'),
      heading: BilingualText(
        hi: '3. Web Browser और Search Engine में अंतर',
        en: '3. Difference Between Web Browser and Search Engine',
      ),
      content: BilingualText(
        hi: 'नए विद्यार्थी अक्सर Google Chrome (ब्राउज़र) और Google (सर्च इंजन) को एक ही समझ लेते हैं। Web Browser वह सॉफ़्टवेयर एप्लिकेशन है जो कंप्यूटर पर इंस्टॉल होता है और वेबसाइटों को खोलता है (जैसे Chrome, Edge, Firefox, Safari)। Search Engine एक वेबसाइट है जो ब्राउज़र के भीतर खुलकर आपकी खोज के अनुसार सही लिंक ढूँढकर दिखाती है (जैसे Google, Bing, DuckDuckGo)।',
        en: 'Beginners often confuse Google Chrome (a browser) with Google (a search engine). A Web Browser is an installed application that fetches and displays websites (e.g., Chrome, Edge, Firefox, Safari). A Search Engine is a website you open inside a browser to discover relevant web pages based on keywords (e.g., Google, Bing, DuckDuckGo).',
        simpleHi: 'ये कन्फ़्यूज़न तो लगभग हर नए स्टूडेंट को होता है! सीधी बात समझिए: Google Chrome एक Web Browser है — ये आपके फ़ोन या कंप्यूटर का ऐप है जो वेबसाइट खोलता है (जैसे Chrome, Edge, Firefox)। और Google एक Search Engine है — ये ब्राउज़र के अंदर खुलने वाली एक वेबसाइट है जो आपकी बात सुनकर सही लिंक ढूँढती है (जैसे Google, Bing, DuckDuckGo)।',
        simpleEn: 'Almost every beginner mixes these two up! Think of a Web Browser (like Chrome, Edge, Firefox, or Safari) as the car installed on your computer that takes you to websites. A Search Engine (like Google, Bing, or DuckDuckGo) is a helpful guide website you visit inside that browser to search for information.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'उदाहरण ब्राउज़र: Google Chrome, Microsoft Edge, Mozilla Firefox, Apple Safari, Brave।',
          en: 'Browser examples: Google Chrome, Microsoft Edge, Mozilla Firefox, Apple Safari, Brave.',
        ),
        BilingualText(
          hi: 'उदाहरण सर्च इंजन: Google Search, Microsoft Bing, Yahoo, DuckDuckGo।',
          en: 'Search Engine examples: Google Search, Microsoft Bing, Yahoo, DuckDuckGo.',
        ),
        BilingualText(
          hi: 'ब्राउज़र के बिना सर्च इंजन खोलना संभव नहीं है।',
          en: 'You cannot visit a search engine without a web browser app.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n4',
      tag: BilingualText(hi: 'URL संरचना', en: 'URL Anatomy'),
      heading: BilingualText(
        hi: '4. URL क्या है और इसके भाग कौन से हैं?',
        en: '4. What is a URL and What Are Its Parts?',
      ),
      content: BilingualText(
        hi: 'URL (Uniform Resource Locator) किसी भी वेबसाइट या वेबपेज का इंटरनेट पर अद्वितीय पता (web address) होता है। जैसे घर के पते से डाकिया सही घर पहुँचता है, वैसे ही URL से ब्राउज़र सही सर्वर और पेज खोलता है। Domain Name के अंत में लगा हिस्सा Top-Level Domain (TLD) कहलाता है जो संस्था के प्रकार का संकेत देता है।',
        en: 'A URL (Uniform Resource Locator) is the unique web address of a specific page or resource on the Internet. Just like a postal address guides a courier to your home, a URL guides your browser to the exact server and file. The ending suffix is called the Top-Level Domain (TLD).',
        simpleHi: 'URL का मतलब है किसी वेबसाइट का इंटरनेट वाला पूरा पता — ठीक वैसे ही जैसे आपके घर का डाक पता होता है ताकि कूरियर वाला सही दरवाज़े पर पहुँचे। आखिरी में लगा छोटा टुकड़ा (जैसे .com, .org, .gov.in या .edu) इसे TLD कहते हैं — इससे तुरंत अंदाज़ा लग जाता है कि वेबसाइट किसी कंपनी की है, स्कूल की है, या असली सरकारी विभाग की।',
        simpleEn: 'A URL is simply a website\'s exact street address on the Internet — guiding your browser straight to the right page just like a postal address guides a courier to your door. Keep an eye on the ending (the TLD, like .com, .org, .edu, or .gov.in): it quickly hints whether a site is commercial, educational, or an official government portal.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Protocol: https:// (सुरक्षित डेटा ट्रांसफ़र नियम)।',
          en: 'Protocol: https:// (defines secure data transfer rules).',
        ),
        BilingualText(
          hi: 'Domain Name: www.example.com (वेबसाइट की मुख्य पहचान)।',
          en: 'Domain Name: www.example.com (the website\'s main human-readable name).',
        ),
        BilingualText(
          hi: 'Path: /notes/basic.html (वेबसाइट के अंदर उस खास पेज का रास्ता)।',
          en: 'Path: /notes/basic.html (specific folder/page location on the server).',
        ),
        BilingualText(
          hi: 'सामान्य TLD: .com (व्यावसायिक), .org (संस्था), .edu (शिक्षा), .gov (सरकारी), .in (भारत)।',
          en: 'Common TLDs: .com (commercial), .org (organization), .edu (education), .gov (government), .in (India).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n5',
      tag: BilingualText(hi: 'सुरक्षित ब्राउज़िंग', en: 'HTTP vs HTTPS'),
      heading: BilingualText(
        hi: '5. HTTP बनाम HTTPS — ताले (Padlock) का महत्व',
        en: '5. HTTP vs HTTPS — Why the Padlock Matters',
      ),
      content: BilingualText(
        hi: 'HTTP (HyperText Transfer Protocol) डेटा को साधारण पढ़ने योग्य रूप में भेजता है, जिसे रास्ते में कोई हमलावर देख सकता है। इसके विपरीत HTTPS (HTTP Secure) डेटा को SSL/TLS तकनीक से एन्क्रिप्ट (तालाबंद) करके भेजता है। बैंकिंग, शॉपिंग या किसी भी वेबसाइट पर पासवर्ड डालने से पहले हमेशा https:// अवश्य जाँचें।',
        en: 'HTTP (HyperText Transfer Protocol) transmits data in readable plain text, leaving it vulnerable to eavesdropping. In contrast, HTTPS (HTTP Secure) encrypts data using SSL/TLS before sending it across the network. Always verify https:// before entering passwords, card numbers, or personal details.',
        simpleHi: 'बैंक की साइट, ऑनलाइन शॉपिंग या कहीं भी पासवर्ड डालने से पहले ऊपर एड्रेस बार में एक सेकंड रुककर देखिए। अगर शुरुआत http:// से है, तो डेटा खुले में जा रहा है — कोई बीच में झाँक सकता है! वहीं https:// (और ताले का आइकन) का मतलब है कि आपकी जानकारी तालाबंद (encrypted) होकर सुरक्षित जा रही है। इसलिए पैसे या पासवर्ड का काम हमेशा https:// पर ही करें।',
        simpleEn: 'Before typing a password, card number, or OTP on any site, glance at the address bar for one second. Plain http:// sends your data out in the open where snoops could read it. Always look for https:// (the "S" stands for Secure), which locks up your information using encryption while it travels.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'HTTP: असुरक्षित, एन्क्रिप्शन नहीं (डिफ़ॉल्ट पोर्ट 80)।',
          en: 'HTTP: Unencrypted and insecure (default port 80).',
        ),
        BilingualText(
          hi: 'HTTPS: SSL/TLS एन्क्रिप्शन के साथ सुरक्षित (डिफ़ॉल्ट पोर्ट 443)।',
          en: 'HTTPS: Encrypted with SSL/TLS security (default port 443).',
        ),
        BilingualText(
          hi: 'सरकारी व बैंकिंग वेबसाइटों पर URL की शुरुआत हमेशा https:// से होती है।',
          en: 'Banking and official government portals always begin with https://.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n6',
      tag: BilingualText(hi: 'ब्राउज़र फ़ीचर्स', en: 'Browser Features'),
      heading: BilingualText(
        hi: '6. Tabs, Bookmarks, History और Incognito Mode',
        en: '6. Tabs, Bookmarks, History, and Incognito Mode',
      ),
      content: BilingualText(
        hi: 'आधुनिक वेब ब्राउज़र आपकी खोज को तेज़ और व्यवस्थित बनाने के लिए कई उपयोगी सुविधाएँ देते हैं। एक ही विंडो में कई वेबसाइटें खोलने के लिए Tabs (Ctrl + T) और पसंदीदा साइट को दोबारा तुरंत खोलने के लिए Bookmarks (Ctrl + D) का उपयोग होता है।',
        en: 'Modern browsers provide practical tools to keep browsing fast and organized. Tabs (Ctrl + T) hold multiple open websites inside one window, while Bookmarks (Ctrl + D) save favorite sites for instant one-click access later.',
        simpleHi: 'Chrome या किसी भी ब्राउज़र में काम तेज़ बनाने के तीन आसान दोस्त हैं। Ctrl + T से नया Tab खोलिए ताकि एक ही विंडो में कई साइटें खुली रहें। कोई काम की वेबसाइट रोज़ चाहिए तो Ctrl + D दबाकर Bookmark बना लीजिए। और हाँ, Incognito Mode आपकी ब्राउज़िंग हिस्ट्री इस कंप्यूटर पर सेव नहीं करता — लेकिन ये याद रखिए कि ये आपको साइबर ठगी या इंटरनेट प्रोवाइडर से पूरी तरह छुपाता नहीं है!',
        simpleEn: 'Three simple browser habits make daily life smoother: hit Ctrl + T to open extra Tabs in one window, press Ctrl + D to Bookmark favorite sites for one-click access later, and use Incognito Mode when borrowing someone else\'s PC so your history is not saved locally. Just remember: Incognito does NOT make you invisible online or protect you from scams.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'History (Ctrl + H): पहले देखी गई वेबसाइटों की सूची दिखाता है।',
          en: 'History (Ctrl + H): Lists previously visited web pages.',
        ),
        BilingualText(
          hi: 'Downloads (Ctrl + J): डाउनलोड की गई फ़ाइलों की प्रगति और स्थान दिखाता है।',
          en: 'Downloads (Ctrl + J): Tracks downloaded files and opens their folder.',
        ),
        BilingualText(
          hi: 'Incognito / Private Mode (Ctrl + Shift + N): बंद करने पर लोकल History और Cookies सेव नहीं होतीं (परंतु ISP/ऑफिस नेटवर्क फिर भी ट्रैफ़िक देख सकते हैं)।',
          en: 'Incognito / Private Mode (Ctrl + Shift + N): Does not retain local history or cookies after closing (though ISPs/work networks can still monitor traffic).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n7',
      tag: BilingualText(hi: 'ईमेल परिचय', en: 'Email Basics'),
      heading: BilingualText(
        hi: '7. Email क्या है और ईमेल पते की संरचना',
        en: '7. What is Email and Anatomy of an Email Address?',
      ),
      content: BilingualText(
        hi: 'Email (Electronic Mail) इंटरनेट के माध्यम से डिजिटल पत्र, सूचनाएँ और फ़ाइलें भेजने व प्राप्त करने की प्रणाली है। साधारण डाक की तुलना में यह सेकंडों में दुनिया भर में पहुँचता है और बिल्कुल मुफ़्त होता है। हर ईमेल पते में बिल्कुल एक "@" (at the rate) चिह्न होता है और कभी कोई खाली स्पेस नहीं होता।',
        en: 'Email (Electronic Mail) is a system for exchanging digital messages and files over the Internet. Unlike physical postal mail, it arrives globally within seconds at zero per-message cost. Every valid email address contains exactly one "@" symbol and zero blank spaces.',
        simpleHi: 'Email यानी इंटरनेट वाली डिजिटल चिट्ठी — न टिकट खरीदना पड़ता है, न डाकिए का इंतज़ार, सेकंडों में दुनिया के किसी कोने में बिल्कुल फ्री पहुँच जाती है। बस एक नियम हमेशा याद रखिए: दुनिया के हर सही ईमेल पते में ठीक एक "@" निशान होता है और कहीं भी खाली स्पेस नहीं होता — जैसे student.name@gmail.com।',
        simpleEn: 'Email is basically a digital letter that zips anywhere in the world in seconds for free. One foolproof check for exams and forms: every valid email address has exactly one "@" symbol and zero blank spaces — for example, rahul.sharma@gmail.com.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'उदाहरण: rahul.sharma@gmail.com',
          en: 'Example: rahul.sharma@gmail.com',
        ),
        BilingualText(
          hi: 'Username (rahul.sharma): उपयोगकर्ता की विशिष्ट पहचान।',
          en: 'Username (rahul.sharma): The user\'s unique mailbox name.',
        ),
        BilingualText(
          hi: '@ चिह्न: यूज़रनेम और डोमेन को अलग करता है।',
          en: '@ symbol: Separates the username from the email provider domain.',
        ),
        BilingualText(
          hi: 'Domain Name (gmail.com): ईमेल सेवा प्रदाता (Gmail, Outlook, Yahoo आदि)।',
          en: 'Domain Name (gmail.com): The mail server domain (Gmail, Outlook, Yahoo, etc.).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n8',
      tag: BilingualText(hi: 'ईमेल फ़ोल्डर', en: 'Email Folders'),
      heading: BilingualText(
        hi: '8. ईमेल इनबॉक्स के मुख्य फ़ोल्डर',
        en: '8. Main Folders Inside an Email Account',
      ),
      content: BilingualText(
        hi: 'अव्यवस्थित मेल से बचने के लिए Gmail और Outlook जैसे सेवा प्रदाता संदेशों को स्वतः अलग-अलग फ़ोल्डरों में रखते हैं। किसी आवश्यक सरकारी या परीक्षा मेल को न खोने के लिए कभी-कभी Spam फ़ोल्डर भी जाँच लेना चाहिए।',
        en: 'To keep messages tidy, services like Gmail and Outlook automatically sort mail into dedicated folders. Occasionally checking the Spam folder ensures you never miss legitimate exam alerts or official notifications.',
        simpleHi: 'आपका Gmail या Outlook अकाउंट खुद-ब-खुद चिट्ठियों को अलग-अलग डिब्बों में बाँट देता है — नई चिट्ठियाँ Inbox में, भेजी हुई Sent में, अधूरी Drafts में, और संदिग्ध प्रचार Spam में। एक समझदारी वाली आदत डालिए: जब भी किसी सरकारी फ़ॉर्म, एडमिट कार्ड या इंटरव्यू मेल का इंतज़ार हो, तो एक बार Spam फ़ोल्डर भी ज़रूर झांक लिया कीजिए — कभी-कभी असली मेल गलती से वहाँ पहुँच जाता है।',
        simpleEn: 'Think of your email folders like labeled trays on a desk: Inbox for incoming mail, Sent for outgoing, Drafts for unfinished notes, and Spam for junk. One smart habit: whenever you are waiting on an admit card, OTP, or interview mail, check Spam occasionally — genuine messages sometimes land there by mistake.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Inbox: सभी प्राप्त (incoming) ईमेल यहाँ आते हैं।',
          en: 'Inbox: Holds all newly received messages.',
        ),
        BilingualText(
          hi: 'Sent: आपके द्वारा भेजे गए सभी संदेशों की प्रति।',
          en: 'Sent: Stores copies of messages you have delivered.',
        ),
        BilingualText(
          hi: 'Drafts: अधूरे लिखे गए संदेश जो अभी भेजे नहीं गए।',
          en: 'Drafts: Saves unfinished messages before you hit Send.',
        ),
        BilingualText(
          hi: 'Spam / Junk: अवांछित विज्ञापन या संदिग्ध धोखाधड़ी वाले ईमेल।',
          en: 'Spam / Junk: Filters unwanted promotions and suspicious phishing messages.',
        ),
        BilingualText(
          hi: 'Trash / Bin: डिलीट किए गए ईमेल (आमतौर पर 30 दिन बाद स्थायी रूप से मिट जाते हैं)।',
          en: 'Trash / Bin: Temporarily holds deleted mail (usually purged after 30 days).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n9',
      tag: BilingualText(hi: 'To, Cc और Bcc', en: 'To, Cc & Bcc'),
      heading: BilingualText(
        hi: '9. ईमेल लिखते समय To, Cc, Bcc और Attachment',
        en: '9. Understanding To, Cc, Bcc, Subject, and Attachments',
      ),
      content: BilingualText(
        hi: 'एक पेशेवर ईमेल लिखते समय सभी प्राप्तकर्ता फ़ील्ड्स का सही मतलब समझना बहुत ज़रूरी है। To मुख्य प्राप्तकर्ता के लिए, Cc सूचनात्मक प्रति के लिए और Bcc गोपनीय प्रति के लिए उपयोग होता है। Gmail में एक ईमेल में अधिकतम 25 MB तक फ़ाइल अटैच की जा सकती है; बड़ी फ़ाइलें Google Drive लिंक से भेजी जाती हैं।',
        en: 'Using recipient fields correctly is a hallmark of professional email communication. To addresses the primary recipient, Cc shares a visible copy for awareness, and Bcc sends a hidden copy to protect privacy. Gmail permits direct file attachments up to 25 MB; larger files automatically share via a Google Drive link.',
        simpleHi: 'ऑफिस या कॉलेज में ईमेल भेजते वक्त To, Cc और Bcc का सही मतलब पता होना बहुत काम आता है। To में उसे रखें जिससे सीधे काम है। Cc (Carbon Copy) में वो लोग जिन्हें बस जानकारी देनी है (सबको एक-दूसरे का ईमेल दिखता है)। और Bcc (Blind Carbon Copy) में ईमेल छुपकर जाता है — कोई देख नहीं पाता कि और किसे कॉपी मिली। और हाँ, Gmail में एक साथ 25 MB तक की फ़ाइल अटैच होती है; उससे बड़ी फ़ाइल Google Drive लिंक से भेजते हैं।',
        simpleEn: 'Getting To, Cc, and Bcc right makes you look instantly professional. Put the main person in To. Use Cc to keep others visibly in the loop. Use Bcc when sending to a group whose email addresses should stay private from each other. Also remember Gmail\'s direct attachment limit is 25 MB — anything bigger goes smoothly as a Google Drive link.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'To: मुख्य व्यक्ति जिससे उत्तर या कार्रवाई अपेक्षित है।',
          en: 'To: Primary recipient expected to act or reply.',
        ),
        BilingualText(
          hi: 'Cc (Carbon Copy): जिन लोगों को जानकारी रखनी है; सभी पते एक-दूसरे को दिखते हैं।',
          en: 'Cc (Carbon Copy): Keeps others informed; all addresses remain visible to everyone.',
        ),
        BilingualText(
          hi: 'Bcc (Blind Carbon Copy): गोपनीय प्रति; Bcc वालों के पते किसी अन्य प्राप्तकर्ता को नहीं दिखते।',
          en: 'Bcc (Blind Carbon Copy): Hides recipient addresses from everyone else (best for mass emails).',
        ),
        BilingualText(
          hi: 'Subject व Attachment: Subject छोटा स्पष्ट विषय बताता है; Paperclip आइकन से PDF, इमेज या Doc जोड़ा जाता है।',
          en: 'Subject & Attachment: Subject summarizes the email; the Paperclip icon attaches PDFs, photos, or documents.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n10',
      tag: BilingualText(hi: 'ईमेल प्रोटोकॉल', en: 'Email Protocols'),
      heading: BilingualText(
        hi: '10. SMTP, IMAP और POP3 प्रोटोकॉल',
        en: '10. SMTP, IMAP, and POP3 Protocols',
      ),
      content: BilingualText(
        hi: 'ईमेल को एक सर्वर से दूसरे सर्वर तक भेजने और आपके मोबाइल/कंप्यूटर में पढ़ने के लिए कुछ मानक नियम (Protocols) काम करते हैं। परीक्षाओं में इन तीनों प्रोटोकॉल के पूरे नाम और कार्य अक्सर पूछे जाते हैं।',
        en: 'Standard rules called protocols govern how emails travel across servers and appear on your phone or laptop. The full forms and roles of these three protocols are frequently tested in computer exams.',
        simpleHi: 'अंदर से ईमेल जिन नियमों से चलता है उन्हें Protocols कहते हैं — परीक्षा के लिए बस एक आसान ट्रिक से तीनों याद कर लीजिए: SMTP मतलब "Send" (चिट्ठी भेजने का काम), POP3 मतलब पुराने अंदाज़ में एक ही डिवाइस पर डाउनलोड करना, और IMAP मतलब स्मार्ट तरीका जिससे आपका वही मेल फ़ोन, लैपटॉप और टैबलेट तीनों पर बिल्कुल सिंक रहता है।',
        simpleEn: 'Three email protocols pop up constantly in exams, and a quick memory hook makes them easy to keep straight: SMTP is for Sending ("S" for Send). POP3 downloads mail onto a single device (old-school style). IMAP syncs your inbox nicely across your phone, laptop, and tablet at the same time.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'SMTP (Simple Mail Transfer Protocol): ईमेल भेजने (sending/outgoing) के लिए उपयोग होता है।',
          en: 'SMTP (Simple Mail Transfer Protocol): Used strictly for sending outgoing emails.',
        ),
        BilingualText(
          hi: 'IMAP (Internet Message Access Protocol): ईमेल सर्वर पर रखता है और कई डिवाइस (फ़ोन + लैपटॉप) पर सिंक करता है।',
          en: 'IMAP (Internet Message Access Protocol): Keeps emails on the server and syncs across multiple devices.',
        ),
        BilingualText(
          hi: 'POP3 (Post Office Protocol v3): ईमेल को एक कंप्यूटर पर डाउनलोड कर देता है।',
          en: 'POP3 (Post Office Protocol v3): Downloads emails onto a single device (typically removing server copies).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n11',
      tag: BilingualText(hi: 'डिजिटल सेवाएँ', en: 'Digital Services'),
      heading: BilingualText(
        hi: '11. ई-कॉमर्स, UPI, e-Governance और Cloud Storage',
        en: '11. E-Commerce, UPI, e-Governance, and Cloud Storage',
      ),
      content: BilingualText(
        hi: 'इंटरनेट केवल जानकारी पढ़ने तक सीमित नहीं है। आज भारत में सरकारी प्रमाण-पत्र, बैंक भुगतान, ऑनलाइन पढ़ाई और फ़ाइल बैकअप सब कुछ सुरक्षित डिजिटल पोर्टल्स से घर बैठे संभव है।',
        en: 'The Internet powers far more than web reading. In modern India, citizens access government certificates, instant bank payments, online classes, and secure file backups comfortably from home.',
        simpleHi: 'अब इंटरनेट सिर्फ़ जानकारी पढ़ने की जगह नहीं है — बिजली का बिल भरना हो, UPI से किराने वाले को पैसे देने हों, DigiLocker में मार्कशीट रखनी हो या सरकारी सर्टिफिकेट बनवाना हो, सब घर बैठे सुरक्षित होता है। बस भुगतान या सरकारी काम करते वक्त हमेशा असली ऐप और आधिकारिक पोर्टल (.gov.in) ही इस्तेमाल कीजिए और Google पर दिखने वाले अजनबी "कस्टमर केयर" नंबरों से बचकर रहिए।',
        simpleEn: 'Today the Internet is our everyday digital counter: instant UPI payments, online bills, DigiLocker certificates, e-Governance portals, and cloud backup. Just stick to official apps and real .gov.in websites, and never trust random "customer care" phone numbers pulled from top search ads.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'UPI व ऑनलाइन बैंकिंग: BHIM, PhonePe, Google Pay से तुरंत 24×7 भुगतान।',
          en: 'UPI & Online Banking: Instant 24×7 bank-to-bank transfers using UPI PIN.',
        ),
        BilingualText(
          hi: 'e-Governance: DigiLocker (डिजिटल मार्कशीट/आधार/DL), UMANG, IRCTC रेल टिकट बुकिंग।',
          en: 'e-Governance: DigiLocker (verified certificates/IDs), UMANG, and IRCTC railway booking.',
        ),
        BilingualText(
          hi: 'Cloud Storage: Google Drive, OneDrive आदि पर फ़ोटो व दस्तावेज़ सुरक्षित रखकर कहीं से भी खोलना।',
          en: 'Cloud Storage: Saving photos and files securely on Google Drive or OneDrive for anytime access.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_9_n12',
      tag: BilingualText(hi: 'नेटिकेट', en: 'Netiquette'),
      heading: BilingualText(
        hi: '12. नेटिकेट — ऑनलाइन और ईमेल शिष्टाचार',
        en: '12. Netiquette — Smart Email & Online Manners',
      ),
      content: BilingualText(
        hi: 'इंटरनेट पर सम्मानजनक और पेशेवर व्यवहार के नियमों को Netiquette (Network + Etiquette) कहते हैं। ईमेल में सब कुछ बड़े अक्षरों (ALL CAPS) में लिखना चिल्लाने जैसा माना जाता है। हमेशा स्पष्ट Subject लाइन, अभिवादन, संक्षिप्त संदेश और अंत में अपना नाम अवश्य जोड़ें।',
        en: 'Polite and responsible behavior online is called Netiquette (Network + Etiquette). Typing an entire email in ALL CAPS reads like shouting. Always include a clear Subject line, polite greeting, concise body, and closing signature.',
        simpleHi: 'जैसे आमने-सामने तमीज़ से बात करते हैं, वैसे ही ऑनलाइन शिष्टाचार को Netiquette कहते हैं। एक छोटी बात ध्यान रखिए — ईमेल में पूरा संदेश CAPITAL LETTERS में लिखना गुस्से में चिल्लाने जैसा लगता है। हमेशा छोटा व साफ़ Subject लिखें, प्यार से "Hello/Respected Sir" बोलें, मुद्दे की बात संक्षेप में रखें और नीचे अपना नाम व मोबाइल नंबर डालना न भूलें।',
        simpleEn: 'Netiquette is just good manners online. One classic rule: typing an entire email in all caps feels like shouting at the reader! Keep your Subject line clear and short, open politely, get straight to the point, and sign off with your name so the recipient immediately knows who wrote.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Subject लाइन कभी खाली न छोड़ें।',
          en: 'Never leave the Subject line blank.',
        ),
        BilingualText(
          hi: 'पूरे वाक्य ALL CAPS में न लिखें।',
          en: 'Avoid writing full sentences in ALL CAPS.',
        ),
        BilingualText(
          hi: 'अनजान प्रेषक के अटैचमेंट (.exe, .zip) या संदिग्ध लिंक पर कभी क्लिक न करें।',
          en: 'Never open suspicious attachments (.exe, .zip) or unknown links from strangers.',
        ),
        BilingualText(
          hi: 'सार्वजनिक कंप्यूटर (साइबर कैफ़े) पर कार्य समाप्त होते ही ईमेल से Sign Out ज़रूर करें।',
          en: 'Always Sign Out of your email account when using shared or cyber cafe computers.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'ISP', en: 'ISP (Internet Service Provider)'),
      definition: BilingualText(
        hi: 'इंटरनेट सेवा प्रदान करने वाली कंपनी, जैसे Jio, Airtel या BSNL।',
        en: 'A company that supplies Internet access to homes and businesses, such as Jio, Airtel, or BSNL.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Web Browser', en: 'Web Browser'),
      definition: BilingualText(
        hi: 'वेबसाइटों और वेबपेजों को खोलने व देखने वाला सॉफ्टवेयर (Chrome, Edge, Firefox)।',
        en: 'An application installed on your device to retrieve and view web pages (Chrome, Edge, Firefox).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Search Engine', en: 'Search Engine'),
      definition: BilingualText(
        hi: 'कीवर्ड डालकर इंटरनेट पर मौजूद सही वेबपेज खोजने वाली वेबसाइट (Google, Bing)।',
        en: 'A web service that finds relevant web pages based on your search keywords (Google, Bing).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'URL', en: 'URL (Uniform Resource Locator)'),
      definition: BilingualText(
        hi: 'इंटरनेट पर किसी वेबसाइट या वेबपेज का पूरा विशिष्ट पता।',
        en: 'The complete unique address pointing to a specific website or resource online.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'HTTPS', en: 'HTTPS'),
      definition: BilingualText(
        hi: 'HTTP का सुरक्षित एन्क्रिप्टेड रूप जो SSL/TLS से डेटा की गोपनीयता बचाता है।',
        en: 'The secure encrypted version of HTTP using SSL/TLS to protect sensitive data.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Cc व Bcc', en: 'Cc & Bcc'),
      definition: BilingualText(
        hi: 'Cc में अन्य प्राप्तकर्ताओं के पते सबको दिखते हैं; Bcc में सभी पते गोपनीय रखे जाते हैं।',
        en: 'Cc shares visible copies with others; Bcc sends hidden copies protecting privacy.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Attachment (अटैचमेंट)', en: 'Attachment'),
      definition: BilingualText(
        hi: 'ईमेल संदेश के साथ भेजी जाने वाली फ़ाइल जैसे PDF, फ़ोटो या Word डॉक्यूमेंट।',
        en: 'A digital file (PDF, photo, Word doc) sent along with an email message.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Spam / Junk', en: 'Spam / Junk'),
      definition: BilingualText(
        hi: 'अनचाहे प्रचार, बल्क संदेश या धोखाधड़ी (phishing) वाले संदिग्ध ईमेल।',
        en: 'Unwanted bulk promotions, advertisements, or suspicious phishing emails.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'To बनाम Cc बनाम Bcc तुलना',
        en: 'To vs Cc vs Bcc Comparison',
      ),
      headers: [
        BilingualText(hi: 'फ़ील्ड', en: 'Field'),
        BilingualText(hi: 'पूरा नाम', en: 'Full Form'),
        BilingualText(hi: 'पते दिखते हैं?', en: 'Addresses Visible?'),
        BilingualText(hi: 'कब उपयोग करें', en: 'When to Use'),
      ],
      rows: [
        [
          BilingualText(hi: 'To', en: 'To'),
          BilingualText(hi: 'Primary Recipient', en: 'Primary Recipient'),
          BilingualText(hi: 'हाँ (सभी को)', en: 'Yes (to all)'),
          BilingualText(hi: 'मुख्य प्राप्तकर्ता के लिए', en: 'Main person expected to reply'),
        ],
        [
          BilingualText(hi: 'Cc', en: 'Cc'),
          BilingualText(hi: 'Carbon Copy', en: 'Carbon Copy'),
          BilingualText(hi: 'हाँ (सभी को)', en: 'Yes (to all)'),
          BilingualText(hi: 'मैनेजर/टीम को सूचना देने हेतु', en: 'Keep team/manager informed'),
        ],
        [
          BilingualText(hi: 'Bcc', en: 'Bcc'),
          BilingualText(hi: 'Blind Carbon Copy', en: 'Blind Carbon Copy'),
          BilingualText(hi: 'नहीं (गोपनीय)', en: 'No (hidden)'),
          BilingualText(hi: 'बल्क मेल या गोपनीय कॉपी हेतु', en: 'Bulk emails protecting privacy'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'HTTP बनाम HTTPS तुलना',
        en: 'HTTP vs HTTPS Comparison',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'HTTP', en: 'HTTP'),
        BilingualText(hi: 'HTTPS', en: 'HTTPS'),
      ],
      rows: [
        [
          BilingualText(hi: 'सुरक्षा (SSL/TLS)', en: 'Security (SSL/TLS)'),
          BilingualText(hi: 'नहीं (असुरक्षित)', en: 'No (Unencrypted)'),
          BilingualText(hi: 'हाँ (एन्क्रिप्टेड)', en: 'Yes (Encrypted)'),
        ],
        [
          BilingualText(hi: 'डिफ़ॉल्ट पोर्ट', en: 'Default Port'),
          BilingualText(hi: '80', en: '80'),
          BilingualText(hi: '443', en: '443'),
        ],
        [
          BilingualText(hi: 'पैडलॉक चिह्न', en: 'Padlock Icon'),
          BilingualText(hi: 'नहीं दिखता', en: 'Not shown / Warning'),
          BilingualText(hi: 'दिखता है (सुरक्षित)', en: 'Shown (Secure)'),
        ],
        [
          BilingualText(hi: 'बैंकिंग/लॉगिन हेतु उपयुक्त', en: 'Safe for Banking/Login'),
          BilingualText(hi: 'बिल्कुल नहीं', en: 'Never safe'),
          BilingualText(hi: 'हाँ, अनिवार्य', en: 'Yes, mandatory'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'URL के मुख्य भाग (Anatomy)',
        en: 'URL Anatomy Diagram',
      ),
      ascii: r'''  https://     www.example.in     /courses/basic.html
  \______/     \____________/     \_________________/
  Protocol      Domain Name          Path / Web Page
                (TLD = .in)''',
      caption: BilingualText(
        hi: 'किसी सुरक्षित वेबसाइट के URL के तीन प्रमुख भाग: Protocol, Domain Name और Path।',
        en: 'Three key components of a secure web address: Protocol, Domain Name (with TLD), and Path.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Email भेजने और प्राप्त करने की प्रक्रिया',
        en: 'Email Delivery Flow (SMTP / IMAP / POP3)',
      ),
      ascii: r''' [Sender PC] --(SMTP)--> [Mail Server] --(Internet)--> [Receiver Server]
                                                               |
                                                      (IMAP / POP3)
                                                               v
                                                      [Receiver Inbox]''',
      caption: BilingualText(
        hi: 'SMTP द्वारा ईमेल भेजा जाता है और IMAP (सिंक) या POP3 (डाउनलोड) द्वारा पढ़ा जाता है।',
        en: 'Outgoing mail uses SMTP, while incoming mail reaches devices via IMAP (sync) or POP3 (download).',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + T — Open New Browser Tab (नया टैब)',
    'Ctrl + W — Close Current Tab (टैब बंद करें)',
    'Ctrl + Shift + T — Reopen Last Closed Tab (बंद टैब वापस लाएँ)',
    'Ctrl + D — Bookmark Current Page (बुकमार्क सेव करें)',
    'Ctrl + H — Browser History (ब्राउज़िंग इतिहास)',
    'Ctrl + J — Browser Downloads (डाउनलोड सूची)',
    'Ctrl + L — Focus Address Bar / URL Bar',
    'Ctrl + Shift + N — Incognito / Private Window (Chrome/Edge)',
    'Ctrl + R / F5 — Refresh / Reload Page',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'इंटरनेट विश्वव्यापी नेटवर्क है और WWW (Tim Berners-Lee) उस पर चलने वाली वेबसाइट सेवा है।',
      en: 'The Internet is the global network infrastructure, while WWW (Tim Berners-Lee) is the web service running on it.',
    ),
    BilingualText(
      hi: 'ISP इंटरनेट देता है; गति को Bandwidth (Mbps/Gbps) में मापा जाता है।',
      en: 'ISPs provide connectivity measured in Bandwidth (Mbps/Gbps).',
    ),
    BilingualText(
      hi: 'Web Browser (Chrome, Edge) वेबसाइट खोलने वाला ऐप है; Search Engine (Google, Bing) जानकारी खोजने वाली वेबसाइट है।',
      en: 'Web Browsers (Chrome, Edge) display websites; Search Engines (Google, Bing) help find pages.',
    ),
    BilingualText(
      hi: 'लॉगिन या बैंकिंग से पहले URL में हमेशा https:// (SSL/TLS सुरक्षा) की जाँच करें।',
      en: 'Always verify https:// (SSL/TLS encryption) before entering passwords or banking details.',
    ),
    BilingualText(
      hi: 'ईमेल पते में बिल्कुल एक @ चिह्न होता है और कोई स्पेस नहीं होता।',
      en: 'Every valid email address contains exactly one @ symbol and no spaces.',
    ),
    BilingualText(
      hi: 'Bcc सभी प्राप्तकर्ताओं के ईमेल पते एक-दूसरे से गोपनीय रखता है।',
      en: 'Bcc hides recipient email addresses from all other recipients.',
    ),
    BilingualText(
      hi: 'SMTP ईमेल भेजने के लिए तथा IMAP/POP3 ईमेल प्राप्त करने के लिए उपयोग होते हैं।',
      en: 'SMTP sends outgoing mail; IMAP syncs and POP3 downloads incoming mail.',
    ),
    BilingualText(
      hi: 'सार्वजनिक कंप्यूटर पर कार्य के बाद ईमेल से Sign Out करना और संदिग्ध अटैचमेंट न खोलना आवश्यक है।',
      en: 'Always Sign Out on shared PCs and avoid opening unknown email attachments.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_9_p1',
      title: BilingualText(
        hi: 'PDF अटैचमेंट सहित औपचारिक ईमेल भेजना (Bcc सहित)',
        en: 'Compose a Formal Email with PDF Attachment and Bcc',
      ),
      objective: BilingualText(
        hi: 'सही Subject, अभिवादन, Bcc और फ़ाइल अटैचमेंट के साथ पेशेवर ईमेल लिखना सीखना।',
        en: 'Practice professional email etiquette including Subject line, greeting, Bcc field, and attaching a PDF file.',
      ),
      toolName: 'Gmail / Outlook Webmail',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'ब्राउज़र खोलें, URL में https:// जाँचते हुए अपने ईमेल खाते में लॉगिन करें।',
          en: 'Open your browser, verify https:// in the address bar, and sign into your email account.',
        ),
        BilingualText(
          hi: 'Compose पर क्लिक करें। "To" में मुख्य प्राप्तकर्ता (जैसे शिक्षक) का ईमेल और "Bcc" में एक अन्य टेस्ट ईमेल डालें।',
          en: 'Click Compose. Put the primary recipient (e.g., instructor) in "To" and a second test address in "Bcc".',
        ),
        BilingualText(
          hi: 'Subject लाइन में स्पष्ट विषय लिखें: "Basic Course Chapter 8 PDF Submission"।',
          en: 'Write a crisp Subject line: "Basic Course Chapter 8 PDF Submission".',
        ),
        BilingualText(
          hi: 'छोटा शिष्टाचारपूर्ण संदेश लिखकर Paperclip आइकन पर क्लिक करें और अपनी LeaveApplication.pdf अटैच करें।',
          en: 'Write a polite short body, click the Paperclip icon, and attach your LeaveApplication.pdf file.',
        ),
        BilingualText(
          hi: 'Send दबाने से पहले पता व अटैचमेंट जाँचें, फिर Sent फ़ोल्डर में जाकर भेजा गया ईमेल सत्यापित करें।',
          en: 'Double-check recipient and attachment before clicking Send, then verify it inside the Sent folder.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'Sent फ़ोल्डर में PDF अटैचमेंट के साथ सही ईमेल दिखता है और प्राप्तकर्ता को Bcc पता नहीं दिखाई देता।',
        en: 'The Sent folder shows your delivered email with PDF attached, while the Bcc address stays completely hidden.',
      ),
    ),
    PracticalTask(
      id: 'basic_9_p2',
      title: BilingualText(
        hi: 'सर्च इंजन, बुकमार्क और HTTPS सुरक्षा जाँच अभ्यास',
        en: 'Search Engine, Bookmarks, and HTTPS Verification Exercise',
      ),
      objective: BilingualText(
        hi: 'ब्राउज़र शॉर्टकट्स (Ctrl + T, Ctrl + D, Ctrl + H) और सुरक्षित सरकारी पोर्टल पहचानने का अभ्यास।',
        en: 'Practice browser tabs, bookmarks, history shortcuts, and recognizing official https:// government portals.',
      ),
      toolName: 'Google Chrome / Microsoft Edge',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'ब्राउज़र खोलें और Ctrl + T से दो नए टैब खोलें।',
          en: 'Launch the browser and open two new tabs using Ctrl + T.',
        ),
        BilingualText(
          hi: 'पहले टैब में "DigiLocker official website" खोजें और जाँचें कि आधिकारिक लिंक में https:// और .gov.in शामिल है।',
          en: 'Search for "DigiLocker official website" in tab 1 and verify that the official link uses https:// and .gov.in.',
        ),
        BilingualText(
          hi: 'Ctrl + D दबाकर उस पेज को Bookmarks Bar में सेव करें।',
          en: 'Press Ctrl + D to save the verified page onto your Bookmarks Bar.',
        ),
        BilingualText(
          hi: 'Ctrl + H दबाकर Browser History देखें और फिर Ctrl + W से अतिरिक्त टैब बंद करें।',
          en: 'Press Ctrl + H to inspect Browser History, then close the extra tab with Ctrl + W.',
        ),
        BilingualText(
          hi: 'Ctrl + Shift + T दबाकर बंद किए गए टैब को तुरंत वापस खोलकर देखें।',
          en: 'Press Ctrl + Shift + T to reopen the tab you just closed.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सरकारी वेबसाइट सुरक्षित रूप से बुकमार्क हो जाती है और आप तेज़ी से ब्राउज़र टैब व इतिहास नियंत्रित कर लेते हैं।',
        en: 'Verified portal is bookmarked cleanly and you can navigate tabs and history smoothly via shortcuts.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'आपको 50 विद्यार्थियों को एक नोटिस ईमेल भेजना है लेकिन कोई छात्र दूसरे का ईमेल पता न देख सके — किस फ़ील्ड में पते डालेंगे?',
        en: 'You must email a notice to 50 students without letting them see each other\'s addresses — which field will you use?',
      ),
      answer: BilingualText(
        hi: 'सभी 50 विद्यार्थियों के ईमेल पते "Bcc" (Blind Carbon Copy) फ़ील्ड में डालें (और "To" में अपना पता रख सकते हैं)। Bcc सभी प्राप्तकर्ताओं की गोपनीयता सुरक्षित रखता है।',
        en: 'Place all 50 student addresses inside the "Bcc" (Blind Carbon Copy) field (keeping your own address in "To"). Bcc keeps every recipient\'s address completely private.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Gmail में एक 45 MB की वीडियो फ़ाइल सीधे अटैच क्यों नहीं हो रही है? सही समाधान क्या है?',
        en: 'Why can\'t a 45 MB video file be attached directly in Gmail, and what is the proper solution?',
      ),
      answer: BilingualText(
        hi: 'Gmail सीधे अटैचमेंट की अधिकतम सीमा 25 MB रखता है। 25 MB से बड़ी फ़ाइलों को Google Drive पर अपलोड करें और उसका शेयरिंग लिंक ईमेल में भेजें।',
        en: 'Gmail caps direct email attachments at 25 MB. Upload files larger than 25 MB to Google Drive and share the link inside your email.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक महत्वपूर्ण परीक्षा एडमिट कार्ड ईमेल Inbox में नहीं दिख रहा है — कहाँ जाँच करेंगे?',
        en: 'An important exam admit card email is missing from your Inbox — where else should you check?',
      ),
      answer: BilingualText(
        hi: 'सबसे पहले Spam / Junk फ़ोल्डर और Gmail के Promotions/Updates टैब जाँचें। यदि वहाँ भी न हो तो Search बार में संस्था का नाम लिखकर All Mail में खोजें और Trash भी देखें।',
        en: 'Check your Spam / Junk folder and Gmail\'s Promotions/Updates tabs first. If still missing, search the sender\'s name across All Mail and check Trash.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'basic_9_q1',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'WWW (World Wide Web) का आविष्कार किसने किया था?',
        en: 'Who invented the World Wide Web (WWW)?',
      ),
      options: [
        BilingualText(hi: 'Bill Gates', en: 'Bill Gates'),
        BilingualText(hi: 'Tim Berners-Lee', en: 'Tim Berners-Lee'),
        BilingualText(hi: 'Steve Jobs', en: 'Steve Jobs'),
        BilingualText(hi: 'Charles Babbage', en: 'Charles Babbage'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'ब्रिटिश वैज्ञानिक Tim Berners-Lee ने 1989 में WWW की खोज की थी।',
        en: 'British computer scientist Tim Berners-Lee invented WWW in 1989.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q2',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सा एक Web Browser है, Search Engine नहीं?',
        en: 'Which of the following is a Web Browser, NOT a search engine?',
      ),
      options: [
        BilingualText(hi: 'Google Search', en: 'Google Search'),
        BilingualText(hi: 'Bing', en: 'Bing'),
        BilingualText(hi: 'Mozilla Firefox', en: 'Mozilla Firefox'),
        BilingualText(hi: 'DuckDuckGo', en: 'DuckDuckGo'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Mozilla Firefox एक ब्राउज़र ऐप है, बाकी तीनों सर्च इंजन वेबसाइट हैं।',
        en: 'Mozilla Firefox is a browser application; the others are search engines.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q3',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ISP का पूरा नाम क्या है?',
        en: 'What is the full form of ISP?',
      ),
      options: [
        BilingualText(hi: 'Internal System Program', en: 'Internal System Program'),
        BilingualText(hi: 'Internet Service Provider', en: 'Internet Service Provider'),
        BilingualText(hi: 'Indian Software Portal', en: 'Indian Software Portal'),
        BilingualText(hi: 'International Server Protocol', en: 'International Server Protocol'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'ISP (Internet Service Provider) इंटरनेट कनेक्शन देने वाली कंपनी होती है।',
        en: 'ISP stands for Internet Service Provider (e.g., Jio, Airtel, BSNL).',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q4',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'URL का पूरा नाम क्या होता है?',
        en: 'What does URL stand for?',
      ),
      options: [
        BilingualText(hi: 'Uniform Resource Locator', en: 'Uniform Resource Locator'),
        BilingualText(hi: 'Universal Router Link', en: 'Universal Router Link'),
        BilingualText(hi: 'Unified Read Line', en: 'Unified Read Line'),
        BilingualText(hi: 'User Remote Login', en: 'User Remote Login'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'URL (Uniform Resource Locator) वेबसाइट का पूरा पता है।',
        en: 'URL stands for Uniform Resource Locator.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q5',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'HTTPS में अक्षर "S" का क्या अर्थ होता है?',
        en: 'What does the letter "S" stand for in HTTPS?',
      ),
      options: [
        BilingualText(hi: 'Simple', en: 'Simple'),
        BilingualText(hi: 'Secure', en: 'Secure'),
        BilingualText(hi: 'Server', en: 'Server'),
        BilingualText(hi: 'Speed', en: 'Speed'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'HTTPS का अर्थ HyperText Transfer Protocol Secure होता है।',
        en: 'HTTPS stands for HyperText Transfer Protocol Secure.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q6',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सरकारी भारतीय वेबसाइटों के अंत में प्रायः कौन सा डोमेन होता है?',
        en: 'Which domain ending typically identifies Indian government websites?',
      ),
      options: [
        BilingualText(hi: '.com', en: '.com'),
        BilingualText(hi: '.gov.in', en: '.gov.in'),
        BilingualText(hi: '.net', en: '.net'),
        BilingualText(hi: '.biz', en: '.biz'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '.gov सरकारी और .in भारत देश को दर्शाता है।',
        en: '.gov denotes government and .in is India\'s country code.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q7',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Bcc का पूरा नाम क्या होता है?',
        en: 'What is the full form of Bcc in Email?',
      ),
      options: [
        BilingualText(hi: 'Basic Carbon Copy', en: 'Basic Carbon Copy'),
        BilingualText(hi: 'Blind Carbon Copy', en: 'Blind Carbon Copy'),
        BilingualText(hi: 'Back Copy Center', en: 'Back Copy Center'),
        BilingualText(hi: 'Binary Copy Code', en: 'Binary Copy Code'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Bcc (Blind Carbon Copy) अन्य प्राप्तकर्ताओं से ईमेल पते छिपाकर रखता है।',
        en: 'Bcc stands for Blind Carbon Copy and hides recipient addresses.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q8',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ईमेल भेजने (outgoing) के लिए कौन सा प्रोटोकॉल उपयोग होता है?',
        en: 'Which protocol is used for sending outgoing emails?',
      ),
      options: [
        BilingualText(hi: 'POP3', en: 'POP3'),
        BilingualText(hi: 'IMAP', en: 'IMAP'),
        BilingualText(hi: 'SMTP', en: 'SMTP'),
        BilingualText(hi: 'HTTP', en: 'HTTP'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'SMTP (Simple Mail Transfer Protocol) ईमेल भेजता है।',
        en: 'SMTP (Simple Mail Transfer Protocol) sends outgoing mail.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q9',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'अधूरे लिखे गए ईमेल जिन्हें अभी भेजा नहीं गया, किस फ़ोल्डर में सहेजे जाते हैं?',
        en: 'Unfinished emails saved before sending are stored in which folder?',
      ),
      options: [
        BilingualText(hi: 'Inbox', en: 'Inbox'),
        BilingualText(hi: 'Sent', en: 'Sent'),
        BilingualText(hi: 'Drafts', en: 'Drafts'),
        BilingualText(hi: 'Trash', en: 'Trash'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'Drafts फ़ोल्डर अधूरे संदेशों को सुरक्षित रखता है।',
        en: 'The Drafts folder preserves unfinished emails.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q10',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Gmail में एक ईमेल के साथ सीधे अधिकतम कितने आकार की फ़ाइल अटैच हो सकती है?',
        en: 'What is the maximum direct attachment size allowed per email in Gmail?',
      ),
      options: [
        BilingualText(hi: '5 MB', en: '5 MB'),
        BilingualText(hi: '10 MB', en: '10 MB'),
        BilingualText(hi: '25 MB', en: '25 MB'),
        BilingualText(hi: '500 MB', en: '500 MB'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '25 MB से बड़ी फ़ाइलें Google Drive लिंक के माध्यम से भेजी जाती हैं।',
        en: 'Attachments larger than 25 MB are shared via a Google Drive link.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q11',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ब्राउज़र में वर्तमान वेबसाइट को Bookmark करने का शॉर्टकट क्या है?',
        en: 'Which shortcut bookmarks the active web page in a browser?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + B', en: 'Ctrl + B'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + K', en: 'Ctrl + K'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Chrome और Edge में Ctrl + D वर्तमान पेज को बुकमार्क करता है।',
        en: 'Ctrl + D adds the current page to bookmarks in Chrome and Edge.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q12',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'अनचाहे विज्ञापन या संदिग्ध ईमेल किस फ़ोल्डर में जाते हैं?',
        en: 'Where do unwanted ads or suspicious bulk emails automatically go?',
      ),
      options: [
        BilingualText(hi: 'Starred', en: 'Starred'),
        BilingualText(hi: 'Spam / Junk', en: 'Spam / Junk'),
        BilingualText(hi: 'Drafts', en: 'Drafts'),
        BilingualText(hi: 'Outbox', en: 'Outbox'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'ईमेल फ़िल्टर संदिग्ध मेल को Spam या Junk फ़ोल्डर में भेज देते हैं।',
        en: 'Mail filters route unwanted or phishing messages into Spam / Junk.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q13',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'गलती से बंद हुए अंतिम ब्राउज़र टैब को वापस खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut reopens the last closed browser tab?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
        BilingualText(hi: 'Ctrl + Shift + T', en: 'Ctrl + Shift + T'),
        BilingualText(hi: 'Ctrl + W', en: 'Ctrl + W'),
        BilingualText(hi: 'Ctrl + Z', en: 'Ctrl + Z'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + T बंद किए गए हालिया टैब को तुरंत वापस खोलता है।',
        en: 'Ctrl + Shift + T restores the most recently closed tab.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q14',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'एक सही ईमेल पते में इनमें से कौन सा चिह्न अनिवार्य रूप से ठीक एक बार आता है?',
        en: 'Which symbol must appear exactly once in every valid email address?',
      ),
      options: [
        BilingualText(hi: '#', en: '#'),
        BilingualText(hi: '&', en: '&'),
        BilingualText(hi: '@', en: '@'),
        BilingualText(hi: '%', en: '%'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: '@ चिह्न यूज़रनेम और डोमेन नाम को अलग करता है।',
        en: 'The @ symbol separates the username from the mail domain.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q15',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कई डिवाइस (मोबाइल व लैपटॉप) पर ईमेल को सिंक रखने वाला प्रोटोकॉल कौन सा है?',
        en: 'Which protocol keeps emails synchronized across multiple devices?',
      ),
      options: [
        BilingualText(hi: 'SMTP', en: 'SMTP'),
        BilingualText(hi: 'IMAP', en: 'IMAP'),
        BilingualText(hi: 'FTP', en: 'FTP'),
        BilingualText(hi: 'DNS', en: 'DNS'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'IMAP संदेशों को सर्वर पर रखकर सभी डिवाइस पर एक समान स्थिति दिखाता है।',
        en: 'IMAP stores messages on the server and mirrors read/unread state everywhere.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q16',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भारत में डिजिटल मार्कशीट और प्रमाण-पत्र रखने वाला सरकारी पोर्टल कौन सा है?',
        en: 'Which official Indian platform securely stores digital certificates and IDs?',
      ),
      options: [
        BilingualText(hi: 'DigiLocker', en: 'DigiLocker'),
        BilingualText(hi: 'WordPad', en: 'WordPad'),
        BilingualText(hi: 'MS Paint', en: 'MS Paint'),
        BilingualText(hi: 'Notepad', en: 'Notepad'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'DigiLocker भारत सरकार की e-Governance सेवा है।',
        en: 'DigiLocker is an official Indian e-Governance document wallet.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q17',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इंटरनेट स्पीड (Bandwidth) सामान्यतः किस इकाई में मापी जाती है?',
        en: 'In which unit is Internet Bandwidth commonly measured?',
      ),
      options: [
        BilingualText(hi: 'DPI', en: 'DPI'),
        BilingualText(hi: 'Mbps / Gbps', en: 'Mbps / Gbps'),
        BilingualText(hi: 'GHz', en: 'GHz'),
        BilingualText(hi: 'RPM', en: 'RPM'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Mbps का अर्थ Megabits per second होता है।',
        en: 'Mbps stands for Megabits per second.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q18',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'HTTPS वेबसाइट सामान्यतः किस डिफ़ॉल्ट पोर्ट का उपयोग करती है?',
        en: 'Which default port number does HTTPS use?',
      ),
      options: [
        BilingualText(hi: '21', en: '21'),
        BilingualText(hi: '25', en: '25'),
        BilingualText(hi: '80', en: '80'),
        BilingualText(hi: '443', en: '443'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'HTTP पोर्ट 80 और सुरक्षित HTTPS पोर्ट 443 का उपयोग करता है।',
        en: 'HTTP uses port 80; encrypted HTTPS uses port 443.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q19',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑनलाइन संवाद और ईमेल में अच्छे शिष्टाचार के नियमों को क्या कहते हैं?',
        en: 'What is the term for polite and respectful behavior online?',
      ),
      options: [
        BilingualText(hi: 'Phishing', en: 'Phishing'),
        BilingualText(hi: 'Netiquette', en: 'Netiquette'),
        BilingualText(hi: 'Spoofing', en: 'Spoofing'),
        BilingualText(hi: 'Spamming', en: 'Spamming'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Netiquette शब्द Network + Etiquette से बना है।',
        en: 'Netiquette combines Network and Etiquette.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_q20',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Chrome में नया Incognito (Private) विंडो खोलने का शॉर्टकट क्या है?',
        en: 'Which shortcut opens a new Incognito window in Google Chrome?',
      ),
      options: [
        BilingualText(hi: 'Ctrl + N', en: 'Ctrl + N'),
        BilingualText(hi: 'Ctrl + Shift + N', en: 'Ctrl + Shift + N'),
        BilingualText(hi: 'Ctrl + J', en: 'Ctrl + J'),
        BilingualText(hi: 'Ctrl + D', en: 'Ctrl + D'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ctrl + Shift + N Chrome और Edge में निजी विंडो खोलता है।',
        en: 'Ctrl + Shift + N launches an Incognito/InPrivate window in Chrome and Edge.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'basic_9_fb1',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'WWW का पूरा नाम ________ है।',
        en: 'The full form of WWW is ________.',
      ),
      acceptedAnswers: ['world wide web'],
      explanation: BilingualText(
        hi: 'WWW का अर्थ World Wide Web होता है।',
        en: 'WWW stands for World Wide Web.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb2',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Email का पूरा नाम ________ है।',
        en: 'The full form of Email is ________.',
      ),
      acceptedAnswers: ['electronic mail'],
      explanation: BilingualText(
        hi: 'Email डिजिटल रूप से पत्र भेजने की प्रणाली है।',
        en: 'Email stands for Electronic Mail.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb3',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'इंटरनेट सेवा देने वाली कंपनी को संक्षेप में ________ कहते हैं।',
        en: 'A company supplying Internet access is abbreviated as ________.',
      ),
      acceptedAnswers: ['isp'],
      explanation: BilingualText(
        hi: 'ISP का अर्थ Internet Service Provider है।',
        en: 'ISP means Internet Service Provider.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb4',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'वेबसाइट के पते को ________ कहा जाता है।',
        en: 'The web address of a website is called a ________.',
      ),
      acceptedAnswers: ['url'],
      explanation: BilingualText(
        hi: 'URL का अर्थ Uniform Resource Locator है।',
        en: 'URL stands for Uniform Resource Locator.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb5',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ईमेल भेजने के लिए प्रयुक्त प्रोटोकॉल ________ है।',
        en: 'The protocol used to send outgoing emails is ________.',
      ),
      acceptedAnswers: ['smtp'],
      explanation: BilingualText(
        hi: 'SMTP का पूरा नाम Simple Mail Transfer Protocol है।',
        en: 'SMTP stands for Simple Mail Transfer Protocol.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb6',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सभी प्राप्तकर्ताओं से ईमेल पते छिपाने के लिए ________ फ़ील्ड उपयोग होता है।',
        en: 'Use the ________ field to hide recipient email addresses from one another.',
      ),
      acceptedAnswers: ['bcc'],
      explanation: BilingualText(
        hi: 'Bcc का अर्थ Blind Carbon Copy होता है।',
        en: 'Bcc stands for Blind Carbon Copy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb7',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ईमेल के साथ भेजी जाने वाली फ़ाइल को ________ कहते हैं।',
        en: 'A file sent along with an email message is called an ________.',
      ),
      acceptedAnswers: ['attachment'],
      explanation: BilingualText(
        hi: 'Paperclip आइकन पर क्लिक करके Attachment जोड़ा जाता है।',
        en: 'Click the paperclip icon to add an attachment.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb8',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सुरक्षित एन्क्रिप्टेड वेबसाइट की शुरुआत ________ से होती है।',
        en: 'A secure encrypted website URL starts with ________.',
      ),
      acceptedAnswers: ['https', 'https://'],
      explanation: BilingualText(
        hi: 'HTTPS SSL/TLS से डेटा सुरक्षित रखता है।',
        en: 'HTTPS protects traffic using SSL/TLS encryption.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb9',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ब्राउज़र में पहले से देखी गई साइटों की सूची देखने का शॉर्टकट ________ है।',
        en: 'The shortcut to open Browser History is ________.',
      ),
      acceptedAnswers: ['ctrl+h', 'ctrl + h'],
      explanation: BilingualText(
        hi: 'Ctrl + H से History और Ctrl + J से Downloads खुलते हैं।',
        en: 'Ctrl + H opens History and Ctrl + J opens Downloads.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_fb10',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अनचाहे विज्ञापन वाले ईमेल ________ कहलाते हैं।',
        en: 'Unwanted bulk promotional emails are called ________.',
      ),
      acceptedAnswers: ['spam', 'junk'],
      explanation: BilingualText(
        hi: 'ईमेल सेवाएँ ऐसे मेल को Spam या Junk फ़ोल्डर में भेजती हैं।',
        en: 'Mail providers route unwanted promotions to Spam or Junk.',
      ),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'basic_9_tf1',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Internet और WWW बिल्कुल एक ही चीज़ हैं।',
        en: 'The Internet and the World Wide Web (WWW) are the exact same thing.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — इंटरनेट भौतिक/नेटवर्क आधार है जबकि WWW उस पर चलने वाली वेबसाइट सेवा है।',
        en: 'False — the Internet is the network infrastructure; WWW is one service running on it.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf2',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Google Chrome एक Web Browser है।',
        en: 'Google Chrome is a Web Browser.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Google Chrome एक वेब ब्राउज़र ऐप है, जबकि Google एक सर्च इंजन वेबसाइट है।',
        en: 'True — Google Chrome is a browser application; Google Search is a search engine.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf3',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ईमेल पते में खाली स्पेस (space) रखा जा सकता है।',
        en: 'Blank spaces are allowed inside a valid email address.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — किसी भी सही ईमेल पते में कभी स्पेस नहीं हो सकता।',
        en: 'False — valid email addresses never contain spaces.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf4',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Bcc में जोड़े गए पते अन्य प्राप्तकर्ताओं को दिखाई नहीं देते।',
        en: 'Email addresses placed in Bcc are hidden from all other recipients.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — यही कारण है कि Bcc गोपनीय व बल्क ईमेल के लिए सबसे बेहतर है।',
        en: 'True — Bcc protects privacy in group and bulk mailings.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf5',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'HTTP, HTTPS से अधिक सुरक्षित होता है।',
        en: 'HTTP is more secure than HTTPS.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — HTTPS एन्क्रिप्शन के कारण कहीं अधिक सुरक्षित है।',
        en: 'False — HTTPS is far more secure because it encrypts data via SSL/TLS.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf6',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Incognito मोड में ब्राउज़िंग करने से आपका ISP भी ट्रैफ़िक नहीं देख सकता।',
        en: 'Using Incognito mode hides your browsing traffic even from your ISP.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Incognito केवल आपके कंप्यूटर की लोकल हिस्ट्री व कुकीज़ सेव नहीं करता; ISP या ऑफिस नेटवर्क फिर भी देख सकते हैं।',
        en: 'False — Incognito skips only local history/cookies; ISPs and websites can still see your traffic.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf7',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ईमेल को पूरा ALL CAPS में लिखना अच्छा शिष्टाचार (Netiquette) नहीं माना जाता।',
        en: 'Writing an entire email in ALL CAPS is considered poor Netiquette.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — ऑनलाइन भाषा में सब कुछ बड़े अक्षरों में लिखना चिल्लाने जैसा लगता है।',
        en: 'True — typing all in uppercase feels like shouting in digital communication.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf8',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Trash / Bin में भेजे गए ईमेल आमतौर पर निश्चित अवधि (जैसे 30 दिन) के भीतर वापस पाए जा सकते हैं।',
        en: 'Deleted emails in Trash/Bin can usually be restored within a set window like 30 days.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — 30 दिन बीतने या Empty Trash करने के बाद ही वे स्थायी रूप से हटते हैं।',
        en: 'True — they stay recoverable until permanently purged or the retention window expires.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf9',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '.edu डोमेन सामान्यतः शिक्षण संस्थानों और विश्वविद्यालयों के लिए उपयोग होता है।',
        en: 'The .edu domain is typically used by educational institutions and universities.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — .edu शिक्षा, .gov सरकार और .org संस्थाओं के लिए होता है।',
        en: 'True — .edu denotes education, .gov government, and .org organizations.',
      ),
    ),
    ExamQuestion(
      id: 'basic_9_tf10',
      courseId: 'basic',
      chapterId: 'basic_9',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'साइबर कैफ़े के कंप्यूटर पर काम खत्म करके ब्राउज़र सिर्फ़ बंद करना Sign Out करने जैसा ही सुरक्षित है।',
        en: 'Simply closing the browser on a cyber cafe PC is just as safe as signing out of email.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — लॉगिन सत्र सक्रिय रह सकता है, इसलिए हमेशा स्पष्ट रूप से Sign Out करना चाहिए।',
        en: 'False — active login cookies may remain; always explicitly click Sign Out.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. इंटरनेट और WWW में मुख्य अंतर बताइए।',
        en: '1. State the main difference between the Internet and WWW.',
      ),
      answer: BilingualText(
        hi: 'इंटरनेट दुनिया भर के कंप्यूटरों को जोड़ने वाला विशाल नेटवर्क है। WWW (World Wide Web) उस इंटरनेट के ऊपर चलने वाली वेबसाइटों और वेबपेजों की एक प्रमुख सेवा है।',
        en: 'The Internet is the global physical and wireless network connecting devices. WWW (World Wide Web) is the service of interlinked web pages accessed over that network.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. Web Browser और Search Engine के दो-दो उदाहरण लिखिए।',
        en: '2. Give two examples each of a Web Browser and a Search Engine.',
      ),
      answer: BilingualText(
        hi: 'Web Browser: Google Chrome, Mozilla Firefox (तथा Microsoft Edge)। Search Engine: Google Search, Microsoft Bing (तथा DuckDuckGo)।',
        en: 'Web Browser: Google Chrome, Mozilla Firefox (also Microsoft Edge). Search Engine: Google Search, Microsoft Bing (also DuckDuckGo).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. URL क्या है? एक उदाहरण लिखकर उसके भाग बताइए।',
        en: '3. What is a URL? Write an example and label its parts.',
      ),
      answer: BilingualText(
        hi: 'URL वेबसाइट का विशिष्ट पता है। उदाहरण: https://www.example.in/notes.html — इसमें https:// Protocol, www.example.in Domain Name (TLD = .in) और /notes.html Path है।',
        en: 'A URL is a website\'s unique address. Example: https://www.example.in/notes.html — https:// is Protocol, www.example.in is Domain Name (TLD = .in), and /notes.html is Path.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. बैंकिंग वेबसाइट पर HTTPS क्यों आवश्यक है?',
        en: '4. Why is HTTPS mandatory on banking websites?',
      ),
      answer: BilingualText(
        hi: 'HTTPS (पोर्ट 443) SSL/TLS एन्क्रिप्शन का उपयोग करके पासवर्ड और कार्ड नंबर को सुरक्षित रूप से बदलकर भेजता है, ताकि बीच में कोई हैकर उसे पढ़ न सके।',
        en: 'HTTPS (port 443) encrypts passwords and payment details using SSL/TLS so attackers cannot intercept or read them in transit.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. Cc और Bcc में क्या अंतर है?',
        en: '5. Differentiate between Cc and Bcc in an email.',
      ),
      answer: BilingualText(
        hi: 'Cc (Carbon Copy) में रखे गए सभी ईमेल पते प्रत्येक प्राप्तकर्ता को दिखते हैं। Bcc (Blind Carbon Copy) में रखे गए पते पूरी तरह गोपनीय रहते हैं।',
        en: 'In Cc (Carbon Copy), all addresses are visible to every recipient. In Bcc (Blind Carbon Copy), recipient addresses remain hidden from everyone else.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. ईमेल पते के मुख्य भाग उदाहरण सहित समझाइए।',
        en: '6. Explain the parts of an email address with an example.',
      ),
      answer: BilingualText(
        hi: 'उदाहरण: anita.verma@gmail.com — anita.verma Username है, @ विभाजक चिह्न है और gmail.com डोमेन नाम (ईमेल प्रदाता) है। इसमें कभी स्पेस नहीं होता।',
        en: 'Example: anita.verma@gmail.com — anita.verma is the Username, @ is the separator, and gmail.com is the mail Domain Name. No spaces are permitted.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. SMTP, IMAP और POP3 के पूरे नाम लिखिए।',
        en: '7. Write the full forms of SMTP, IMAP, and POP3.',
      ),
      answer: BilingualText(
        hi: 'SMTP: Simple Mail Transfer Protocol (भेजने हेतु)। IMAP: Internet Message Access Protocol (सिंक हेतु)। POP3: Post Office Protocol version 3 (डाउनलोड हेतु)।',
        en: 'SMTP: Simple Mail Transfer Protocol (sending). IMAP: Internet Message Access Protocol (syncing). POP3: Post Office Protocol version 3 (downloading).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. Drafts और Spam फ़ोल्डर में क्या अंतर है?',
        en: '8. What is the difference between the Drafts and Spam folders?',
      ),
      answer: BilingualText(
        hi: 'Drafts में आपके खुद के अधूरे लिखे गए ईमेल सहेजे रहते हैं जिन्हें अभी भेजना बाकी है। Spam में बाहर से आए अनचाहे विज्ञापन या संदिग्ध फ़िशिंग मेल रखे जाते हैं।',
        en: 'Drafts stores your own unfinished outgoing emails before sending. Spam collects unwanted incoming promotions and suspicious phishing messages.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. Incognito Mode क्या करता है?',
        en: '9. What does Incognito Mode do in a browser?',
      ),
      answer: BilingualText(
        hi: 'Incognito विंडो बंद करते ही लोकल ब्राउज़िंग हिस्ट्री, कुकीज़ और फ़ॉर्म डेटा कंप्यूटर पर सेव नहीं रहती। हालाँकि यह ISP या वेबसाइट से आपकी गतिविधि नहीं छिपाता।',
        en: 'Incognito mode avoids storing local browsing history, cookies, and form data after closing the window. However, ISPs and visited sites can still monitor activity.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. Netiquette के कोई तीन नियम लिखिए।',
        en: '10. State any three rules of Netiquette.',
      ),
      answer: BilingualText(
        hi: '(1) ईमेल में हमेशा स्पष्ट Subject लाइन लिखें। (2) पूरा संदेश ALL CAPS में न लिखें। (3) सार्वजनिक कंप्यूटर पर कार्य समाप्त होने पर Sign Out ज़रूर करें।',
        en: '(1) Always write a clear Subject line. (2) Avoid typing whole messages in ALL CAPS. (3) Always Sign Out from accounts on shared computers.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. इंटरनेट कनेक्शन के विभिन्न प्रकार, Modem/Router की भूमिका और Web Browser बनाम Search Engine को विस्तार से समझाइए।',
        en: '1. Explain Internet connection types, the roles of Modem/Router, and Browser vs Search Engine in detail.',
      ),
      outlineAnswer: BilingualText(
        hi: 'इंटरनेट कनेक्शन: ISP (Jio, Airtel, BSNL) कनेक्शन देते हैं। प्रमुख प्रकार — Fiber Broadband (FTTH, सबसे तेज़/स्थिर), Mobile Data (4G/5G व Hotspot), Wi-Fi (वायरलेस) और Ethernet (केबल)। गति Bandwidth (Mbps/Gbps) में मापी जाती है।\nModem बनाम Router: Modem ISP के सिग्नल को डिजिटल डेटा में बदलता है; Router उसी इंटरनेट को घर/ऑफिस के कई फ़ोन व लैपटॉप में Wi-Fi या केबल से बाँटता है।\nBrowser बनाम Search Engine: Browser (Chrome, Edge, Firefox, Safari) कंप्यूटर में इंस्टॉल ऐप है जो वेबपेज रेंडर करता है। Search Engine (Google, Bing, DuckDuckGo) एक वेबसाइट है जो ब्राउज़र के भीतर खुलकर कीवर्ड के आधार पर सही लिंक ढूँढती है।',
        en: 'Connection Types: Provided by ISPs (Jio, Airtel, BSNL) — Fiber Broadband (FTTH, fastest/most stable), Mobile Data (4G/5G & Hotspot), Wi-Fi (wireless LAN), and Ethernet (wired LAN). Speed is measured as Bandwidth in Mbps/Gbps.\nModem vs Router: A Modem translates incoming ISP signals into digital data; a Router distributes that connection across multiple home/office devices.\nBrowser vs Search Engine: A Browser (Chrome, Edge, Firefox, Safari) is installed software that opens web pages. A Search Engine (Google, Bing, DuckDuckGo) is a website accessed inside a browser to find relevant web links.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. URL की संरचना, सामान्य डोमेन एक्सटेंशन (TLD) तथा HTTP बनाम HTTPS की तुलना स्पष्ट कीजिए।',
        en: '2. Explain URL structure, common Top-Level Domains (TLDs), and compare HTTP vs HTTPS.',
      ),
      outlineAnswer: BilingualText(
        hi: 'URL संरचना: उदाहरण — https://www.education.gov.in/exams/result.html\n(1) Protocol (https://): डेटा ट्रांसफ़र के नियम।\n(2) Domain Name (www.education.gov.in): सर्वर का मानव-पठनीय नाम।\n(3) Path (/exams/result.html): सर्वर पर विशेष पेज का पता।\nप्रमुख TLDs: .com (व्यावसायिक), .org (संगठन), .edu (शिक्षा), .gov (सरकार), .in (भारत), .net (नेटवर्क)।\nHTTP बनाम HTTPS:\n- HTTP साधारण टेक्स्ट में डेटा भेजता है (पोर्ट 80), इसमें सुरक्षा एन्क्रिप्शन नहीं होता।\n- HTTPS (पोर्ट 443) SSL/TLS एन्क्रिप्शन व डिजिटल सर्टिफिकेट से डेटा को गोपनीय रखता है और पैडलॉक चिह्न दिखाता है। लॉगिन व पेमेंट हेतु हमेशा HTTPS अनिवार्य है।',
        en: 'URL Anatomy: Example — https://www.education.gov.in/exams/result.html\n(1) Protocol (https://): Communication rules.\n(2) Domain Name (www.education.gov.in): Human-readable site identity.\n(3) Path (/exams/result.html): Exact page location.\nCommon TLDs: .com (commercial), .org (organization), .edu (education), .gov (government), .in (India), .net (network).\nHTTP vs HTTPS:\n- HTTP sends unencrypted plain text (port 80) vulnerable to interception.\n- HTTPS encrypts traffic with SSL/TLS certificates (port 443) and displays a security indicator. Always insist on HTTPS for logins and online payments.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. ईमेल क्या है? इसके सभी मुख्य फ़ोल्डरों तथा Compose विंडो के फ़ील्ड्स (To, Cc, Bcc, Subject, Attachment) का वर्णन कीजिए।',
        en: '3. What is Email? Describe its main folders and Compose window fields (To, Cc, Bcc, Subject, Attachment).',
      ),
      outlineAnswer: BilingualText(
        hi: 'परिचय: Email (Electronic Mail) डिजिटल संदेश और फ़ाइलें सेकंडों में भेजने की मुफ़्त व विश्वसनीय सेवा है। पते में हमेशा username@domain.com प्रारूप होता है।\nमुख्य फ़ोल्डर: Inbox (प्राप्त मेल), Sent (भेजे गए मेल), Drafts (अधूरे मेल), Spam/Junk (अनचाहे/धोखाधड़ी मेल), Trash/Bin (हटाए गए मेल, प्रायः 30 दिन तक सुरक्षित)।\nCompose विंडो फ़ील्ड्स:\n- To: मुख्य प्राप्तकर्ता।\n- Cc (Carbon Copy): सूचनात्मक कॉपी (सभी पते सबको दिखते हैं)।\n- Bcc (Blind Carbon Copy): गोपनीय कॉपी (पते छिपे रहते हैं)।\n- Subject: ईमेल का संक्षिप्त स्पष्ट शीर्षक।\n- Body: मुख्य अभिवादन व संदेश।\n- Attachment: Paperclip से फ़ाइल जोड़ना (Gmail सीमा 25 MB; बड़ी फ़ाइलें Google Drive लिंक से)।',
        en: 'Introduction: Email (Electronic Mail) exchanges digital messages and files worldwide in seconds using the format username@domain.com.\nMain Folders: Inbox (incoming mail), Sent (outgoing copies), Drafts (saved unfinished mail), Spam/Junk (unwanted/phishing mail), Trash/Bin (deleted items, typically kept 30 days).\nCompose Fields:\n- To: Primary recipient expected to reply.\n- Cc (Carbon Copy): Visible copy for awareness.\n- Bcc (Blind Carbon Copy): Hidden copy protecting recipient privacy.\n- Subject: Concise descriptive title.\n- Body: Greeting, clear message, and sign-off.\n- Attachment: Paperclip icon for PDFs/docs/images (25 MB direct limit in Gmail; larger files via Drive link).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. ईमेल भेजने और प्राप्त करने में प्रयुक्त प्रोटोकॉल (SMTP, IMAP, POP3) की कार्यप्रणाली उदाहरण सहित समझाइए।',
        en: '4. Explain how SMTP, IMAP, and POP3 email protocols work together.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. SMTP (Simple Mail Transfer Protocol): यह केवल ईमेल भेजने (outgoing) के लिए प्रयुक्त होता है। जब आप Send दबाते हैं, तो आपका ऐप SMTP के ज़रिए मेल को आपके मेल सर्वर और फिर प्राप्तकर्ता के सर्वर तक पहुँचाता है।\n2. IMAP (Internet Message Access Protocol): आधुनिक मल्टी-डिवाइस दुनिया में सर्वाधिक लोकप्रिय। यह ईमेल सर्वर पर रखता है। यदि आप मोबाइल पर कोई मेल पढ़ या डिलीट करते हैं, तो लैपटॉप पर भी वही बदलाव तुरंत सिंक दिखता है।\n3. POP3 (Post Office Protocol v3): यह पुराने ढंग का प्रोटोकॉल है जो सर्वर से ईमेल को एक कंप्यूटर पर डाउनलोड कर देता है और प्रायः सर्वर से कॉपी हटा देता है, इसलिए मल्टीपल डिवाइस पर सिंक नहीं रहता।',
        en: '1. SMTP (Simple Mail Transfer Protocol): Handles outgoing mail only. Clicking Send pushes the message via SMTP to your mail server and across to the recipient\'s mail server.\n2. IMAP (Internet Message Access Protocol): Standard choice for modern multi-device users. Messages stay stored on the server; reading, deleting, or sorting on your phone instantly syncs on your laptop.\n3. POP3 (Post Office Protocol v3): Older protocol that downloads mail to a single device and typically deletes server copies, limiting synchronization across multiple devices.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. दैनिक जीवन में इंटरनेट की प्रमुख डिजिटल सेवाओं (UPI, e-Governance, Cloud) और सुरक्षित नेटिकेट नियमों का वर्णन कीजिए।',
        en: '5. Describe essential digital Internet services (UPI, e-Governance, Cloud) and key Netiquette safety rules.',
      ),
      outlineAnswer: BilingualText(
        hi: 'प्रमुख डिजिटल सेवाएँ:\n- ऑनलाइन बैंकिंग व UPI: घर बैठे 24×7 त्वरित भुगतान (केवल PIN सुरक्षित रखें; पैसा पाने के लिए कभी PIN नहीं लगता)।\n- e-Governance: DigiLocker (डिजिटल मार्कशीट, आधार, ड्राइविंग लाइसेंस), UMANG और ऑनलाइन रेल/बिल भुगतान।\n- Cloud Storage: Google Drive व OneDrive पर फ़ाइलें सुरक्षित रखकर फोन/लैपटॉप कहीं से भी एक्सेस करना।\n- ई-लर्निंग व ई-कॉमर्स: ऑनलाइन पाठ्यक्रम और घर बैठे सामान खरीदना।\nसुरक्षित नेटिकेट नियम:\n1. स्पष्ट Subject व विनम्र भाषा रखें; ALL CAPS से बचें।\n2. अनजान अटैचमेंट (.exe, .zip) व लॉटरी लिंक न खोलें।\n3. साइबर कैफ़े/साझा PC पर काम के बाद हमेशा Sign Out करें।\n4. व्यक्तिगत जानकारी या पासवर्ड किसी को ईमेल द्वारा न भेजें।',
        en: 'Key Digital Services:\n- Online Banking & UPI: Instant 24×7 bank transfers (never enter UPI PIN just to receive money).\n- e-Governance: DigiLocker (verified certificates/IDs), UMANG app, and online utility/ticket bookings.\n- Cloud Storage: Google Drive and OneDrive back up files safely for access from any device.\n- E-Learning & E-Commerce: Online classes and digital shopping.\nSafety & Netiquette Rules:\n1. Use clear Subjects and polite tone; avoid ALL CAPS.\n2. Never click unknown links or open suspicious attachments (.exe, .zip).\n3. Always Sign Out explicitly on public or shared computers.\n4. Never share passwords, OTPs, or PINs over email.',
      ),
    ),
  ],
);
