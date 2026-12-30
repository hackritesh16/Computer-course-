import '../../../models/course_models.dart';

const Chapter basicCh10 = Chapter(
  id: 'basic_10',
  courseId: 'basic',
  number: 10,
  title: BilingualText(
    hi: 'कंप्यूटर सुरक्षा और साइबर सेफ्टी',
    en: 'Computer Security & Cyber Safety',
  ),
  summary: BilingualText(
    hi: 'मैलवेयर के प्रकार (Virus, Worm, Trojan, Ransomware, Spyware), फ़िशिंग, OTP/UPI ठगी से बचाव, मज़बूत पासवर्ड, 2FA, एंटीवायरस, फ़ायरवॉल, डेटा बैकअप (3-2-1), सुरक्षित Wi-Fi और भारत में साइबर शिकायत (1930)।',
    en: 'Essential cybersecurity guide for beginners covering malware types, phishing and OTP/UPI scams, strong passwords, 2FA, antivirus, firewalls, software updates, 3-2-1 backups, safe public Wi-Fi, privacy, and India\'s 1930 cybercrime helpline.',
  ),
  introduction: BilingualText(
    hi: 'जिस प्रकार हम अपने घर और बैंक के लॉकर को ताले से सुरक्षित रखते हैं, उसी प्रकार कंप्यूटर, मोबाइल और ऑनलाइन खातों की सुरक्षा भी उतनी ही आवश्यक है। आज इंटरनेट के बढ़ते उपयोग के साथ वायरस, फ़िशिंग, नकली लिंक और OTP/UPI ठगी जैसी साइबर चुनौतियाँ भी बढ़ गई हैं। अच्छी बात यह है कि कुछ सरल आदतों — मज़बूत पासवर्ड, 2FA, अपडेटेड एंटीवायरस और सतर्कता — से 95% से अधिक खतरों से आसानी से बचा जा सकता है। इस अध्याय में आप सभी प्रमुख साइबर खतरों को पहचानना और खुद व अपने परिवार को डिजिटल रूप से सुरक्षित रखना सीखेंगे।',
    en: 'Just as we lock our homes and bank vaults, protecting our computers, smartphones, and online accounts is equally vital. Alongside the convenience of the Internet come threats such as viruses, phishing links, ransomware, and OTP or UPI scams. Fortunately, simple habits — strong unique passwords, two-factor authentication, regular updates, and healthy skepticism — prevent the vast majority of everyday attacks. This chapter teaches you how to recognize threats, safeguard your data, and respond promptly to cyber fraud.',
    simpleHi: 'जैसे हम बाहर निकलते समय घर में ताला लगाते हैं और बैंक का पिन किसी को नहीं बताते, बिल्कुल वैसे ही आज अपने फ़ोन, कंप्यूटर और UPI को सुरक्षित रखना भी बेहद ज़रूरी है। ठग लोग अब कंप्यूटर तोड़ने से ज़्यादा इंसानों को जल्दीबाज़ी और डर में फँसाते हैं — कभी नकली लिंक भेजकर, कभी फ़ोन पर OTP माँगकर। अच्छी बात ये है कि थोड़ी सी समझदारी और कुछ आसान आदतों से आप खुद को और अपने परिवार को 95% से ज़्यादा ऑनलाइन ठगी से आराम से बचा सकते हैं।',
    simpleEn: 'We lock our front doors without even thinking — locking down our phones, computers, and online accounts deserves the exact same habit. These days scammers rarely hack fancy code; instead they trick busy people with fake links, scary calls, and rushed OTP requests. The good news is that a handful of simple habits stop over 95% of everyday threats cold.',
  ),
  durationMinutes: 75,
  notes: [
    NoteSection(
      id: 'basic_10_n1',
      tag: BilingualText(hi: 'मैलवेयर परिचय', en: 'Malware Intro'),
      heading: BilingualText(
        hi: '1. कंप्यूटर सुरक्षा और Malware क्या है?',
        en: '1. What is Computer Security and Malware?',
      ),
      content: BilingualText(
        hi: 'Malware शब्द "Malicious Software" से मिलकर बना है। यह कोई भी नुकसानदेह प्रोग्राम होता है जिसे बिना यूज़र की अनुमति के डेटा चुराने, फ़ाइलें खराब करने, पैसे ऐंठने या सिस्टम को धीमा करने के लिए बनाया जाता है। साइबर सुरक्षा के तीन मूल स्तंभ CIA Triad कहलाते हैं: Confidentiality (गोपनीयता), Integrity (डेटा की शुद्धता), और Availability (समय पर उपलब्धता)।',
        en: 'Malware is short for "Malicious Software" — any harmful program written to steal data, damage files, hijack devices, or spy on users without consent. Computer security rests on three classic pillars known as the CIA Triad: Confidentiality (keeping secrets private), Integrity (keeping data unaltered), and Availability (keeping systems accessible).',
        simpleHi: 'Malware यानी बस "गंदा या नुकसान पहुँचाने वाला सॉफ़्टवेयर" — कोई भी ऐसा प्रोग्राम जो आपकी मर्ज़ी के बिना डेटा चुराए, फ़ाइलें बिगाड़े या सिस्टम धीमा करे। सुरक्षा के तीन सरल उसूल (CIA Triad) ऐसे समझिए: आपका निजी डेटा किसी और को न दिखे (Confidentiality), कोई उसमें छेड़छाड़ न कर पाए (Integrity), और जब आपको ज़रूरत हो तब आपका कंप्यूटर व डेटा सही सलामत मिले (Availability)।',
        simpleEn: 'Malware is simply short for "malicious software" — any program built to steal, spy, break files, or annoy you without permission. Security experts sum up its goals with the CIA Triad: keeping secrets private (Confidentiality), making sure data is not secretly altered (Integrity), and keeping your files working whenever you need them (Availability).',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Confidentiality: केवल अधिकृत व्यक्ति ही संवेदनशील डेटा देख सकें।',
          en: 'Confidentiality: Only authorized people can view sensitive data.',
        ),
        BilingualText(
          hi: 'Integrity: डेटा रास्ते में या सिस्टम में बिना अनुमति न बदला जा सके।',
          en: 'Integrity: Data remains accurate and untampered.',
        ),
        BilingualText(
          hi: 'Availability: ज़रूरत पड़ने पर कंप्यूटर व फ़ाइलें सही सलामत उपलब्ध हों।',
          en: 'Availability: Systems and files stay accessible when needed.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n2',
      tag: BilingualText(hi: 'वायरस व वर्म', en: 'Virus & Worm'),
      heading: BilingualText(
        hi: '2. Virus और Worm में अंतर',
        en: '2. Difference Between a Virus and a Worm',
      ),
      content: BilingualText(
        hi: 'Computer Virus एक ऐसा मैलवेयर है जो किसी वैध फ़ाइल या प्रोग्राम से चिपक जाता है और तब तक नहीं फैलता जब तक यूज़र उस फ़ाइल को चलाता नहीं। इसके विपरीत Worm एक स्वतंत्र प्रोग्राम है जिसे फैलने के लिए किसी होस्ट फ़ाइल या मानव क्लिक की ज़रूरत नहीं होती; यह नेटवर्क के ज़रिए अपने आप एक कंप्यूटर से दूसरे कंप्यूटर में फैलता जाता है।',
        en: 'A Computer Virus attaches itself to a legitimate host file or document and spreads only when a user executes or opens that infected file. By contrast, a Worm is a standalone program that spreads automatically across networks without needing a host file or human click.',
        simpleHi: 'Virus और Worm में एक छोटा पर मज़ेदार फ़र्क़ समझिए। Virus बिल्कुल आलसी होता है — वो किसी फ़ाइल या पेन ड्राइव से चिपककर बैठा रहता है और तब तक कुछ नहीं कर पाता जब तक आप उस फ़ाइल को खुद क्लिक करके न खोलें। पर Worm स्मार्ट होता है — उसे किसी इंसान के क्लिक की ज़रूरत नहीं, वो नेटवर्क के ज़रिए अपने आप एक कंप्यूटर से दूसरे कंप्यूटर में फैलता चला जाता है।',
        simpleEn: 'Here is the easiest way to tell a Virus from a Worm: a Virus piggybacks on a host file and waits patiently until you double-click and run it. A Worm does not need you to click anything — it is a standalone troublemaker that crawls automatically from one computer to another across a network.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Virus: होस्ट फ़ाइल आवश्यक; प्रायः पेन ड्राइव या डाउनलोड की गई फ़ाइल से आता है।',
          en: 'Virus: Needs a host file; spreads via infected USB drives or downloaded attachments.',
        ),
        BilingualText(
          hi: 'Worm: स्वतः नेटवर्क पर फैलता है और इंटरनेट बैंडविड्थ व सिस्टम गति को बहुत धीमा करता है।',
          en: 'Worm: Self-replicates across networks, slowing systems and consuming bandwidth.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n3',
      tag: BilingualText(hi: 'ट्रोजन व रैनसमवेयर', en: 'Trojan & Ransomware'),
      heading: BilingualText(
        hi: '3. Trojan Horse, Ransomware, Spyware और Adware',
        en: '3. Trojan Horse, Ransomware, Spyware, and Adware',
      ),
      content: BilingualText(
        hi: 'आजकल साधारण वायरस से भी ज़्यादा खतरनाक अन्य प्रकार के मैलवेयर हैं। Trojan Horse उपयोगी या मुफ़्त ऐप/गेम का भेष बनाकर भीतर आता है। Ransomware कंप्यूटर की सभी फ़ाइलों को लॉक (encrypt) कर देता है और खोलने के लिए फिरौती (ransom) माँगता है। Spyware चुपके से आपकी टाइपिंग या पासवर्ड रिकॉर्ड करता है।',
        en: 'Modern attacks frequently rely on stealthier threats beyond classic viruses. A Trojan Horse disguises itself as a harmless game or free utility to sneak inside. Ransomware locks (encrypts) all your personal files and demands payment to unlock them. Spyware secretly records passwords or browsing habits, while Adware floods screens with intrusive pop-up ads.',
        simpleHi: 'आजकल पुराने वायरस से ज़्यादा ये चार चीज़ें लोगों को परेशान करती हैं। Trojan Horse किसी बढ़िया फ्री ऐप या गेम के भेष में अंदर घुस जाता है। Ransomware आपकी सारी ज़रूरी फ़ोटो और फ़ाइलों पर डिजिटल ताला लगा देता है और खोलने के लिए पैसे (फिरौती) माँगता है। Spyware चुपके से आपके पासवर्ड देखता रहता है, और Adware स्क्रीन पर बार-बार फालतू पॉप-अप विज्ञापन ठूँसता है।',
        simpleEn: 'Beyond classic viruses, watch out for these four troublemakers: a Trojan Horse sneaks in disguised as a free game or helpful app. Ransomware locks all your personal files and demands ransom money to unlock them. Spyware quietly records what you type, and Adware floods your screen with annoying pop-up ads.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Trojan Horse: भरोसेमंद दिखने वाला नकली प्रोग्राम (पायरेटेड/क्रैक सॉफ़्टवेयर इसका बड़ा कारण हैं)।',
          en: 'Trojan Horse: Fake useful software (common in pirated or cracked downloads).',
        ),
        BilingualText(
          hi: 'Ransomware: डेटा एन्क्रिप्ट करके पैसे माँगता है; नियमित ऑफ़लाइन बैकअप ही सबसे बड़ा बचाव है।',
          en: 'Ransomware: Locks files for ransom; regular offline backups are the strongest defense.',
        ),
        BilingualText(
          hi: 'Spyware व Keylogger: गुप्त रूप से स्क्रीन या कीबोर्ड स्ट्रोक चुराता है।',
          en: 'Spyware & Keylogger: Secretly track activity or keystrokes to steal logins.',
        ),
        BilingualText(
          hi: 'Adware: लगातार परेशान करने वाले पॉप-अप विज्ञापन दिखाता है।',
          en: 'Adware: Bombards devices with unwanted advertisements.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n4',
      tag: BilingualText(hi: 'फ़िशिंग व ठगी', en: 'Phishing & Scams'),
      heading: BilingualText(
        hi: '4. Phishing, Smishing, Vishing और UPI/OTP ठगी',
        en: '4. Phishing, Smishing, Vishing, and OTP/UPI Scams',
      ),
      content: BilingualText(
        hi: 'तकनीकी हमले से ज़्यादा आसान है इंसान को धोखा देना — इसे Social Engineering कहते हैं। Phishing में ठग बैंक, बिजली विभाग या सरकारी संस्था बनकर नकली ईमेल या लिंक भेजते हैं। जब यही धोखाधड़ी SMS से हो तो Smishing और फ़ोन कॉल से हो तो Vishing कहलाती है।',
        en: 'Manipulating people is often easier than hacking machines — this is called Social Engineering. Phishing sends fake emails or web links posing as banks or agencies to trick you into revealing passwords. SMS-based scams are called Smishing, and voice-call scams are called Vishing.',
        simpleHi: 'एक पक्की बात गाँठ बाँध लीजिए: असली बैंक, बिजली विभाग या पुलिस कभी आपसे फ़ोन पर OTP या UPI PIN नहीं माँगती — और न ही ये कहती है कि "अकाउंट आज बंद हो जाएगा, तुरंत इस लिंक पर क्लिक करो!"। नकली लिंक वाला ईमेल Phishing है, वही धोखा SMS से आए तो Smishing, और फ़ोन कॉल से डराकर किया जाए तो Vishing। और हाँ, पैसे लेने के लिए कभी UPI PIN नहीं डालना पड़ता — PIN डालने का मतलब हमेशा पैसे कटना होता है!',
        simpleEn: 'Remember this golden rule: no real bank, electricity office, or government agency will ever ask for your OTP or UPI PIN, or threaten to shut your account in 10 minutes unless you click a link. Fake emails are Phishing, fake texts are Smishing, and scary scam calls are Vishing. Also never forget: you NEVER enter your UPI PIN to receive money — typing your PIN only sends money out.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'कोई भी असली बैंक कभी कॉल, SMS या ईमेल पर आपका OTP, PIN, CVV या पासवर्ड नहीं माँगता।',
          en: 'No legitimate bank ever asks for your OTP, PIN, CVV, or password by call, SMS, or email.',
        ),
        BilingualText(
          hi: 'UPI का सुनहरा नियम: पैसे प्राप्त करने (receive) के लिए कभी भी UPI PIN नहीं डालना होता।',
          en: 'Golden UPI Rule: You NEVER enter your UPI PIN to receive money.',
        ),
        BilingualText(
          hi: 'जल्दबाज़ी और डर दिखाने वाले संदेश (जैसे "खाता 2 घंटे में बंद होगा") अधिकतर ठगी होते हैं।',
          en: 'Urgent fear-based threats ("Account closes in 2 hours!") are classic scam red flags.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n5',
      tag: BilingualText(hi: 'पासवर्ड सुरक्षा', en: 'Strong Passwords'),
      heading: BilingualText(
        hi: '5. मज़बूत पासवर्ड बनाने के नियम',
        en: '5. Rules for Creating Strong Passwords',
      ),
      content: BilingualText(
        hi: '"123456", "password", अपना नाम या जन्मतिथि जैसे कमज़ोर पासवर्ड हैकर कुछ ही सेकंड में तोड़ सकते हैं। एक मज़बूत पासवर्ड कम से कम 12 अक्षरों का हो और उसमें बड़े अक्षर, छोटे अक्षर, अंक और विशेष चिह्न शामिल हों। हर महत्वपूर्ण खाते (खासकर ईमेल और बैंक) के लिए अलग पासवर्ड रखना चाहिए।',
        en: 'Weak passwords like "123456", "password", your name, or birth year can be cracked within seconds. A strong password is at least 12 characters long mixing uppercase letters, lowercase letters, numbers, and symbols. Always use unique passwords for critical accounts like email and banking.',
        simpleHi: '"123456", "password", अपना नाम या जन्मतिथि रखना मानो घर के बाहर दरवाज़े पर चाबी लटकाकर जाना है! अच्छा पासवर्ड कम से कम 12 अक्षरों का हो जिसमें बड़े-छोटे अक्षर, नंबर और चिह्न (@, #, !) मिले हों। आसान तरीका है कोई निजी वाक्य सोचिए, जैसे Chai@Subah7Baje! — याद रखना आसान, तोड़ना मुश्किल। और हाँ, Gmail और बैंक के पासवर्ड बिल्कुल अलग रखिए।',
        simpleEn: 'Using "123456", "password", your name, or your birth year is basically leaving your house key taped to the front door. Aim for at least 12 characters mixing uppercase, lowercase, numbers, and symbols — a memorable mini-phrase works wonders! And always give your main email and banking apps their own unique passwords.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'कमज़ोर उदाहरण: rahul1998, India123, qwerty (बिल्कुल उपयोग न करें)।',
          en: 'Weak examples: rahul1998, India123, qwerty (never use).',
        ),
        BilingualText(
          hi: 'मज़बूत पासफ़्रेज़ उदाहरण: Mango!River#48Sky',
          en: 'Strong passphrase example: Mango!River#48Sky',
        ),
        BilingualText(
          hi: 'कई पासवर्ड याद रखने के लिए भरोसेमंद Password Manager का उपयोग करें।',
          en: 'Use a reputable Password Manager rather than reusing one password everywhere.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n6',
      tag: BilingualText(hi: '2FA / MFA', en: 'Two-Factor Auth'),
      heading: BilingualText(
        hi: '6. Two-Factor Authentication (2FA / MFA)',
        en: '6. Two-Factor Authentication (2FA / MFA)',
      ),
      content: BilingualText(
        hi: 'यदि किसी तरह आपका पासवर्ड चोरी भी हो जाए, तो 2FA (Two-Factor Authentication) आपके खाते पर दूसरा ताला लगा देता है। लॉगिन करने के लिए पासवर्ड (कुछ जो आप जानते हैं) के साथ-साथ दूसरा प्रमाण — जैसे फ़ोन पर OTP, Authenticator ऐप कोड या फ़िंगरप्रिंट — भी चाहिए होता है।',
        en: 'Even if a hacker steals your password, 2FA (Two-Factor Authentication) adds a second lock on your account. Signing in requires both your password (something you know) and a second proof such as a one-time code, Authenticator app prompt, or biometric fingerprint.',
        simpleHi: 'मान लीजिए किसी वजह से आपका पासवर्ड किसी को पता चल भी गया — तब आपको बचाने वाला दूसरा ताला है 2FA (Two-Factor Authentication)। इसे ऑन करने के बाद लॉगिन करने के लिए पासवर्ड के साथ-साथ आपके फ़ोन पर आया OTP, Authenticator कोड या फ़िंगरप्रिंट भी देना होगा। अपने Google, WhatsApp और बैंक अकाउंट में इसे आज ही ऑन कर लीजिए!',
        simpleEn: 'Even if a scammer somehow guesses or steals your password, 2FA (Two-Factor Authentication) slams a second lock right in their face. Logging in then needs both your password and something only you hold — like a phone code, Authenticator app prompt, or fingerprint. Turn it on today for Gmail, WhatsApp, and banking.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'अपने Email, WhatsApp, Social Media और Banking ऐप पर 2FA अनिवार्य रूप से चालू रखें।',
          en: 'Enable 2FA on your email, WhatsApp, social media, and banking accounts.',
        ),
        BilingualText(
          hi: 'SMS OTP से भी अधिक सुरक्षित विकल्प Authenticator App (जैसे Google/Microsoft Authenticator) है।',
          en: 'Authenticator apps offer stronger security than plain SMS OTP codes.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n7',
      tag: BilingualText(hi: 'एंटीवायरस व फ़ायरवॉल', en: 'Antivirus & Firewall'),
      heading: BilingualText(
        hi: '7. Antivirus (Windows Defender) और Firewall',
        en: '7. Antivirus (Windows Defender) and Firewall',
      ),
      content: BilingualText(
        hi: 'Antivirus वह सुरक्षा सॉफ़्टवेयर है जो आपके कंप्यूटर की फ़ाइलों और डाउनलोड्स की लगातार जाँच करके मैलवेयर को पकड़ता और हटाता है। Windows 10 और 11 में पहले से बिल्ट-इन Microsoft Defender Antivirus उपलब्ध है जो अधिकांश घर व विद्यार्थी उपयोगकर्ताओं के लिए बहुत अच्छा है। Firewall एक डिजिटल सुरक्षा गार्ड है जो नेटवर्क से आने-जाने वाले अनधिकृत ट्रैफ़िक को रोकता है।',
        en: 'Antivirus software scans files, USB drives, and downloads continuously to detect, quarantine, and remove malware. Windows 10 and 11 include Microsoft Defender Antivirus built in, providing reliable real-time protection. A Firewall acts like a digital security gatekeeper, blocking unauthorized network traffic from entering or leaving your device.',
        simpleHi: 'अच्छी खबर ये है कि Windows 10 और 11 में पहले से बढ़िया Microsoft Defender Antivirus फ्री मिलता है — रोज़मर्रा के इस्तेमाल के लिए अलग से महँगा एंटीवायरस खरीदना ज़रूरी नहीं। बस इसे हमेशा चालू और अपडेट रखिए, और किसी भी अजनबी पेन ड्राइव को खोलने से पहले स्कैन ज़रूर कीजिए। साथ ही Firewall एक डिजिटल चौकीदार की तरह बाहर के अनजाने ट्रैफ़िक को अंदर आने से रोकता है।',
        simpleEn: 'Good news: Windows 10 and 11 already include Microsoft Defender Antivirus for free, and it is genuinely strong enough for everyday home and student use. Keep it turned on and updated, and scan unfamiliar USB drives before opening files. Alongside it, the Firewall stands guard like a watchman, blocking unauthorized network traffic.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'एक ही कंप्यूटर पर दो भारी Antivirus एक साथ इंस्टॉल न करें — इससे गति धीमी व टकराव हो सकता है।',
          en: 'Avoid running two heavy antivirus programs simultaneously as they conflict and slow down Windows.',
        ),
        BilingualText(
          hi: 'अनजान USB पेन ड्राइव खोलने से पहले उसे राइट-क्लिक करके Antivirus से Scan करें।',
          en: 'Always scan unfamiliar USB flash drives before opening files inside them.',
        ),
        BilingualText(
          hi: 'Windows Firewall को कभी भी अनावश्यक रूप से बंद न करें।',
          en: 'Never disable Windows Firewall unnecessarily.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n8',
      tag: BilingualText(hi: 'सॉफ़्टवेयर अपडेट', en: 'Updates & Patches'),
      heading: BilingualText(
        hi: '8. Software Updates और पायरेटेड ऐप्स से बचाव',
        en: '8. Software Updates and Risks of Pirated Software',
      ),
      content: BilingualText(
        hi: 'सॉफ़्टवेयर कंपनियाँ समय-समय पर सुरक्षा खामियों (vulnerabilities) को बंद करने के लिए Security Patches और Updates जारी करती हैं। Windows, ब्राउज़र और मोबाइल ऐप्स को अपडेट न रखना मानो घर के टूटे ताले को ठीक न कराने जैसा है। साथ ही इंटरनेट से क्रैक या पायरेटेड सॉफ़्टवेयर डाउनलोड करने में अक्सर Trojan या Ransomware छिपा होता है।',
        en: 'Software vendors release regular Security Patches and Updates to seal newly discovered weaknesses. Ignoring OS, browser, or app updates leaves doors open for attackers. Likewise, downloading pirated or cracked software is one of the fastest ways to infect a PC with Trojans or ransomware.',
        simpleHi: 'कंप्यूटर या फ़ोन में जब Update का नोटिफ़िकेशन आए तो हर बार "Later" मत दबाइए — ये अपडेट सिर्फ़ नए फ़ीचर नहीं लाते, बल्कि उन दरवाज़ों की मरम्मत करते हैं जिनका फायदा हैकर उठा सकते हैं। और एक बड़ी सावधानी: पैसे बचाने के चक्कर में "Free Crack" या पायरेटेड सॉफ़्टवेयर डाउनलोड मत कीजिए; अक्सर उन्हीं के अंदर Trojan या Ransomware छुपा रहता है।',
        simpleEn: 'Stop clicking "Remind me later" forever on software updates! Updates patch real security holes that attackers actively hunt for. And skip pirated or "cracked" software to save a few rupees — hidden Trojans and ransomware love hitching a ride inside free cracks.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'हमेशा आधिकारिक वेबसाइट या Google Play / Microsoft Store से ही ऐप डाउनलोड करें।',
          en: 'Download apps strictly from official websites, Microsoft Store, or Google Play Store.',
        ),
        BilingualText(
          hi: 'Windows Update को ऑटोमैटिक मोड पर रखें।',
          en: 'Keep automatic Windows Updates enabled.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n9',
      tag: BilingualText(hi: 'डेटा बैकअप', en: 'Data Backup'),
      heading: BilingualText(
        hi: '9. डेटा बैकअप का 3-2-1 स्वर्णिम नियम',
        en: '9. The 3-2-1 Golden Rule of Data Backup',
      ),
      content: BilingualText(
        hi: 'हार्ड डिस्क खराब हो जाए, लैपटॉप चोरी हो जाए या Ransomware हमला हो जाए — यदि आपके पास बैकअप है तो आपकी कीमती फ़ोटो, पढ़ाई के नोट्स और कार्यालय के रिकॉर्ड पूरी तरह सुरक्षित रहेंगे। विशेषज्ञ 3-2-1 Backup Rule की सलाह देते हैं।',
        en: 'Whether a hard drive fails suddenly, a laptop gets stolen, or ransomware hits, having a recent backup saves your precious photos, projects, and office records. Cybersecurity experts recommend the simple 3-2-1 Backup Rule.',
        simpleHi: 'अगर कल आपका फ़ोन या लैपटॉप खराब हो जाए, चोरी हो जाए या Ransomware लग जाए — तो आपकी यादगार फ़ोटो और ज़रूरी दस्तावेज़ बचेंगे या नहीं, ये इस बात पर निर्भर करता है कि आपने Backup लिया है या नहीं। बस सरल 3-2-1 नियम याद रखिए: काम की फ़ाइल की 3 कॉपियाँ, 2 अलग जगहों पर (जैसे लैपटॉप और पेन ड्राइव/हार्ड डिस्क), और 1 कॉपी दूर/क्लाउड पर (जैसे Google Drive)।',
        simpleEn: 'Hard drives die, phones get lost, and ransomware strikes without warning — a backup is your safety net. Keep the simple 3-2-1 Rule in mind: 3 copies of important files, on 2 different types of storage (like your PC plus an external drive), with 1 copy safely off-site or in the cloud (like Google Drive).',
      ),
      keyPoints: [
        BilingualText(
          hi: '3 Copies: महत्वपूर्ण डेटा की कुल 3 प्रतियाँ रखें (1 मूल + 2 बैकअप)।',
          en: '3 Copies: Maintain 3 total copies of important files (1 original + 2 backups).',
        ),
        BilingualText(
          hi: '2 Media Types: 2 अलग माध्यमों पर रखें (जैसे लैपटॉप + External Hard Disk/SSD)।',
          en: '2 Media Types: Store them on 2 distinct storage types (e.g., PC drive + external drive).',
        ),
        BilingualText(
          hi: '1 Offsite Copy: कम से कम 1 प्रति अलग जगह या Cloud Storage (Google Drive / OneDrive) पर हो।',
          en: '1 Offsite Copy: Keep at least 1 copy offsite or encrypted in Cloud Storage.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n10',
      tag: BilingualText(hi: 'पब्लिक Wi-Fi सुरक्षा', en: 'Safe Wi-Fi'),
      heading: BilingualText(
        hi: '10. सार्वजनिक Wi-Fi और USB पोर्ट पर सावधानी',
        en: '10. Public Wi-Fi Safety and Juice Jacking Awareness',
      ),
      content: BilingualText(
        hi: 'रेलवे स्टेशन, कैफ़े या मॉल के मुफ़्त खुले Wi-Fi नेटवर्क असुरक्षित हो सकते हैं क्योंकि उसी नेटवर्क पर बैठा हमलावर असुरक्षित डेटा देखने की कोशिश कर सकता है। इसलिए सार्वजनिक Wi-Fi पर नेट बैंकिंग या UPI पेमेंट से बचें और ज़रूरी काम के लिए अपना मोबाइल डेटा (4G/5G) उपयोग करें।',
        en: 'Open public Wi-Fi hotspots at cafes, stations, or malls often lack encryption, exposing traffic to snooping or fake hotspot traps. Avoid banking, shopping, or entering sensitive passwords over open Wi-Fi — switch to your mobile data instead.',
        simpleHi: 'रेलवे स्टेशन, कैफ़े या मॉल के फ्री Wi-Fi पर रील देखना ठीक है, पर वहाँ नेट बैंकिंग, शॉपिंग या UPI पेमेंट बिल्कुल मत कीजिए — खुले नेटवर्क पर कोई दूसरा व्यक्ति आपका डेटा ताक-झाँक सकता है। ऐसे काम के लिए हमेशा अपना खुद का मोबाइल डेटा (4G/5G) यूज़ कीजिए। इसी तरह किसी अनजान पब्लिक USB चार्जिंग पोर्ट से सीधे फ़ोन लगाने के बजाय अपना चार्जर और प्लग इस्तेमाल करना बेहतर है।',
        simpleEn: 'Free Wi-Fi at a station, cafe, or mall is fine for casual reading, but avoid banking, shopping, or UPI payments over open hotspots where snoops could lurk. Switch to your own mobile data (4G/5G) whenever money or passwords are involved. And when charging in public, plug in your own power adapter rather than trusting random bare USB ports.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'पब्लिक Wi-Fi पर केवल सामान्य ब्राउज़िंग करें, बैंकिंग नहीं।',
          en: 'Stick to casual browsing on public Wi-Fi; avoid online banking.',
        ),
        BilingualText(
          hi: 'अज्ञात सार्वजनिक USB चार्जिंग केबल की बजाय अपना स्वयं का चार्जर एडॉप्टर उपयोग करें।',
          en: 'Prefer your own wall charger adapter instead of unknown public USB ports (avoid juice jacking).',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n11',
      tag: BilingualText(hi: 'गोपनीयता व भौतिक सुरक्षा', en: 'Privacy & Physical'),
      heading: BilingualText(
        hi: '11. सोशल मीडिया प्राइवेसी और भौतिक कंप्यूटर सुरक्षा',
        en: '11. Social Media Privacy and Physical PC Safety',
      ),
      content: BilingualText(
        hi: 'आप इंटरनेट पर जो कुछ भी साझा करते हैं वह एक स्थायी निशान छोड़ता है जिसे Digital Footprint कहते हैं। आधार संख्या, पैन कार्ड, घर का पूरा पता, टिकट का बारकोड या बैंक जानकारी सोशल मीडिया पर कभी पोस्ट न करें। ऑफिस या लैब में अपनी सीट से उठने से पहले Windows + L दबाकर स्क्रीन लॉक करने की आदत डालें।',
        en: 'Everything you post, share, or comment online leaves a lasting trail known as your Digital Footprint. Never publish Aadhaar numbers, PAN cards, home addresses, or boarding pass barcodes on social media. Physically lock your computer with Windows + L whenever stepping away from your desk.',
        simpleHi: 'जो कुछ भी आप सोशल मीडिया पर डालते हैं वो लंबे समय तक इंटरनेट पर रह जाता है — इसे Digital Footprint कहते हैं। कभी भी आधार कार्ड, पैन कार्ड, घर का पूरा पता, एटीएम कार्ड या टिकट का बारकोड फ़ोटो खींचकर ऑनलाइन पोस्ट मत कीजिए। और हाँ, कॉलेज लैब या ऑफिस में पानी पीने भी उठें तो सिर्फ़ एक सेकंड में Windows + L दबाकर स्क्रीन लॉक करने की आदत डाल लीजिए।',
        simpleEn: 'Everything you post or share online sticks around as your Digital Footprint. Never upload photos of your Aadhaar card, PAN, home address, bank card, or flight/train ticket barcode on social media. And whenever you step away from a lab or office PC — even for a minute — tap Windows + L to lock it instantly.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Win + L: कंप्यूटर स्क्रीन को तुरंत लॉक करने का सबसे तेज़ शॉर्टकट।',
          en: 'Win + L: Instant keyboard shortcut to lock your Windows screen.',
        ),
        BilingualText(
          hi: 'सोशल मीडिया प्रोफ़ाइल की Privacy Settings समय-समय पर जाँचें।',
          en: 'Review your social media privacy settings regularly.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_10_n12',
      tag: BilingualText(hi: 'साइबर अपराध शिकायत', en: 'Cyber Reporting'),
      heading: BilingualText(
        hi: '12. ठगी हो जाने पर क्या करें? (भारत — 1930 हेल्पलाइन)',
        en: '12. What to Do After Cyber Fraud (India — Helpline 1930)',
      ),
      content: BilingualText(
        hi: 'यदि सावधानी के बावजूद ऑनलाइन वित्तीय ठगी हो जाए, तो घबराएँ नहीं और बिना समय गँवाए तुरंत कार्रवाई करें। पहले कुछ घंटों को "Golden Hours" माना जाता है जिनमें ठगे गए पैसे को फ्रीज़ करने की संभावना सबसे अधिक होती है। भारत सरकार ने इसके लिए राष्ट्रीय साइबर अपराध हेल्पलाइन 1930 और ऑनलाइन पोर्टल शुरू किया है।',
        en: 'If online financial fraud occurs despite precautions, stay calm and act immediately. The first few hours are critical ("Golden Hours") for freezing stolen funds before scammers withdraw them. India provides the dedicated national cybercrime helpline 1930 and an online reporting portal.',
        simpleHi: 'अगर इतनी सावधानी के बाद भी किसी के साथ ऑनलाइन ठगी हो जाए, तो घबराइए मत और किसी शर्म के चक्कर में चुप मत बैठिए। शुरुआती कुछ घंटे (Golden Hours) सबसे कीमती होते हैं — तुरंत भारत सरकार के राष्ट्रीय साइबर हेल्पलाइन नंबर 1930 पर कॉल कीजिए और cybercrime.gov.in पर शिकायत दर्ज करिए। जितनी जल्दी बताएंगे, ठगे गए पैसे को बैंक में फ्रीज़ कराने का मौका उतना ज़्यादा रहेगा!',
        simpleEn: 'If a scam happens despite being careful, do not panic or stay silent out of embarrassment. The first few hours are the "Golden Hours" when banks can still freeze stolen funds. Immediately call India\'s national cybercrime helpline 1930 and file a complaint at cybercrime.gov.in — fast action makes a huge difference.',
      ),
      steps: [
        BilingualText(
          hi: 'वित्तीय ठगी होने पर तुरंत 1930 पर कॉल करें।',
          en: 'Call the national cybercrime helpline 1930 immediately.',
        ),
        BilingualText(
          hi: 'आधिकारिक पोर्टल https://cybercrime.gov.in पर स्क्रीनशॉट व ट्रांज़ैक्शन आईडी के साथ शिकायत दर्ज करें।',
          en: 'File a formal complaint at https://cybercrime.gov.in with screenshots and transaction IDs.',
        ),
        BilingualText(
          hi: 'अपने बैंक से संपर्क करके कार्ड/खाता/UPI अस्थायी रूप से ब्लॉक कराएँ।',
          en: 'Alert your bank immediately to block compromised cards, accounts, or UPI.',
        ),
        BilingualText(
          hi: 'संबंधित खातों के पासवर्ड बदलें और 2FA सक्रिय करें।',
          en: 'Change passwords on affected accounts and enable 2FA right away.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Malware (मैलवेयर)', en: 'Malware'),
      definition: BilingualText(
        hi: 'Malicious Software — डेटा चुराने, नुकसान पहुँचाने या जासूसी करने वाला कोई भी दुर्भावनापूर्ण प्रोग्राम।',
        en: 'Short for Malicious Software — any harmful program designed to damage, steal, or hijack devices.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Phishing (फ़िशिंग)', en: 'Phishing'),
      definition: BilingualText(
        hi: 'बैंक या भरोसेमंद संस्था बनकर नकली ईमेल/लिंक द्वारा पासवर्ड या कार्ड विवरण चुराने की ठगी।',
        en: 'Deceptive emails, messages, or fake sites mimicking trusted brands to steal credentials or money.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Ransomware (रैनसमवेयर)', en: 'Ransomware'),
      definition: BilingualText(
        hi: 'ऐसा मैलवेयर जो आपकी फ़ाइलों को एन्क्रिप्ट करके लॉक कर देता है और खोलने के लिए फिरौती माँगता है।',
        en: 'Malware that encrypts files and demands ransom payment to restore access.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Firewall (फ़ायरवॉल)', en: 'Firewall'),
      definition: BilingualText(
        hi: 'सुरक्षा प्रणाली जो नेटवर्क ट्रैफ़िक की निगरानी करके अनधिकृत कनेक्शनों को रोकती है।',
        en: 'A security barrier monitoring network traffic and blocking unauthorized access.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: '2FA / MFA', en: 'Two-Factor Authentication (2FA)'),
      definition: BilingualText(
        hi: 'पासवर्ड के अतिरिक्त OTP, ऐप कोड या बायोमेट्रिक से दूसरी परत की सुरक्षा जाँच।',
        en: 'An extra login verification layer combining a password with an OTP, app code, or biometric.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Encryption (एन्क्रिप्शन)', en: 'Encryption'),
      definition: BilingualText(
        hi: 'पठनीय डेटा को गुप्त कोड में बदलने की तकनीक ताकि अनधिकृत व्यक्ति उसे पढ़ न सकें।',
        en: 'Converting readable data into scrambled ciphertext readable only with the proper key.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Social Engineering', en: 'Social Engineering'),
      definition: BilingualText(
        hi: 'तकनीकी हैकिंग के बजाय इंसान के डर, लालच या भरोसे का फ़ायदा उठाकर जानकारी निकलवाना।',
        en: 'Tricking people psychologically via urgency, fear, or trust to reveal secrets or send money.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Digital Footprint', en: 'Digital Footprint'),
      definition: BilingualText(
        hi: 'इंटरनेट पर आपकी पोस्ट, टिप्पणियों व गतिविधियों से बना हुआ स्थायी ऑनलाइन निशान।',
        en: 'The lasting trail of data left behind by your posts, searches, and online actions.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'प्रमुख Malware प्रकारों की तुलना',
        en: 'Comparison of Common Malware Types',
      ),
      headers: [
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'कैसे फैलता/आता है', en: 'How It Spreads'),
        BilingualText(hi: 'मुख्य नुकसान', en: 'Primary Harm'),
      ],
      rows: [
        [
          BilingualText(hi: 'Virus', en: 'Virus'),
          BilingualText(hi: 'संक्रमित फ़ाइल खोलने पर', en: 'Opening an infected host file'),
          BilingualText(hi: 'फ़ाइलें खराब या डिलीट करना', en: 'Corrupts or deletes files'),
        ],
        [
          BilingualText(hi: 'Worm', en: 'Worm'),
          BilingualText(hi: 'नेटवर्क पर स्वतः बिना क्लिक', en: 'Self-replicates over networks'),
          BilingualText(hi: 'सिस्टम व इंटरनेट धीमा करना', en: 'Consumes bandwidth & slows PCs'),
        ],
        [
          BilingualText(hi: 'Trojan Horse', en: 'Trojan Horse'),
          BilingualText(hi: 'नकली/पायरेटेड ऐप के भेष में', en: 'Disguised as useful/free apps'),
          BilingualText(hi: 'हैकर को पिछला दरवाज़ा देना', en: 'Opens backdoors & steals data'),
        ],
        [
          BilingualText(hi: 'Ransomware', en: 'Ransomware'),
          BilingualText(hi: 'फ़िशिंग अटैचमेंट/कमज़ोर अपडेट', en: 'Phishing links or exploits'),
          BilingualText(hi: 'फ़ाइलें लॉक कर फिरौती माँगना', en: 'Locks files & demands money'),
        ],
        [
          BilingualText(hi: 'Spyware', en: 'Spyware'),
          BilingualText(hi: 'संदिग्ध डाउनलोड/बंडल ऐप', en: 'Bundled or deceptive installs'),
          BilingualText(hi: 'पासवर्ड व गतिविधि की जासूसी', en: 'Steals keystrokes & privacy'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Social Engineering हमलों के तीन रूप',
        en: 'Three Forms of Social Engineering Attacks',
      ),
      headers: [
        BilingualText(hi: 'हमला', en: 'Attack'),
        BilingualText(hi: 'माध्यम', en: 'Medium'),
        BilingualText(hi: 'उदाहरण', en: 'Typical Example'),
      ],
      rows: [
        [
          BilingualText(hi: 'Phishing', en: 'Phishing'),
          BilingualText(hi: 'Email / नकली वेबसाइट', en: 'Email / Fake Website'),
          BilingualText(hi: 'लॉटरी या नकली बैंक लॉगिन लिंक', en: 'Fake bank KYC renewal link'),
        ],
        [
          BilingualText(hi: 'Smishing', en: 'Smishing'),
          BilingualText(hi: 'SMS / टेक्स्ट संदेश', en: 'SMS / Text Message'),
          BilingualText(hi: '"बिजली कट जाएगी, तुरंत क्लिक करें"', en: '"Power cuts tonight, pay via link"'),
        ],
        [
          BilingualText(hi: 'Vishing', en: 'Vishing'),
          BilingualText(hi: 'फ़ोन कॉल (Voice)', en: 'Phone Call (Voice)'),
          BilingualText(hi: 'नकली बैंक अधिकारी बनकर OTP माँगना', en: 'Fake banker asking for OTP'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'कंप्यूटर सुरक्षा की बहु-स्तरीय रक्षा (Defense in Depth)',
        en: 'Layered Defense Model for Beginners',
      ),
      ascii: r'''  +-------------------------------------------------------+
  |  Layer 1: User Awareness (Think before clicking!)     |
  |  +-------------------------------------------------+  |
  |  |  Layer 2: Strong Password + 2FA / MFA           |  |
  |  |  +-------------------------------------------+  |  |
  |  |  |  Layer 3: Updated OS + Antivirus/Firewall |  |  |
  |  |  |  +-------------------------------------+  |  |  |
  |  |  |  |  Layer 4: 3-2-1 Regular Data Backup |  |  |  |
  |  |  |  +-------------------------------------+  |  |  |
  |  |  +-------------------------------------------+  |  |
  |  +-------------------------------------------------+  |
  +-------------------------------------------------------+''',
      caption: BilingualText(
        hi: 'यदि एक सुरक्षा परत चूक भी जाए, तो अगली परतें आपके डेटा और खातों को सुरक्षित रखती हैं।',
        en: 'Multiple independent layers ensure one mistake does not compromise all your data.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: '3-2-1 डेटा बैकअप नियम आरेख',
        en: '3-2-1 Backup Strategy Diagram',
      ),
      ascii: r'''                [Original Important Files (PC)]   <-- Copy 1 (Device A)
                       /                 \
                      v                   v
      [External Hard Disk / SSD]    [Cloud Storage: Drive]
       <-- Copy 2 (Device B)         <-- Copy 3 (Offsite)

   Result: 3 Copies  |  2 Different Media  |  1 Offsite Copy''',
      caption: BilingualText(
        hi: 'Ransomware या हार्ड डिस्क खराबी से पूरी तरह उबरने के लिए 3-2-1 बैकअप रणनीति।',
        en: 'The 3-2-1 backup layout protects files against ransomware, theft, and hardware failure.',
      ),
    ),
  ],
  shortcuts: [
    'Win + L — Lock Computer Immediately (स्क्रीन लॉक करें)',
    'Ctrl + Shift + Esc — Open Task Manager (असामान्य प्रोसेस देखें)',
    'Win + I → Privacy & Security — Windows Security खोलें',
    '1930 — National Cyber Crime Helpline (India)',
    'https://cybercrime.gov.in — Official Reporting Portal (India)',
    '3-2-1 Rule — 3 Copies, 2 Media Types, 1 Offsite Backup',
    'CIA Triad — Confidentiality, Integrity, Availability',
    'Golden UPI Rule — Never enter PIN to receive money',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'साइबर सुरक्षा के तीन मुख्य स्तंभ हैं: Confidentiality, Integrity और Availability (CIA Triad)।',
      en: 'Security relies on the CIA Triad: Confidentiality, Integrity, and Availability.',
    ),
    BilingualText(
      hi: 'Virus को फैलने के लिए होस्ट फ़ाइल चाहिए, जबकि Worm नेटवर्क पर स्वतः फैलता है।',
      en: 'Viruses need a host file to spread, whereas Worms self-replicate across networks.',
    ),
    BilingualText(
      hi: 'Ransomware फ़ाइलों को लॉक कर फिरौती माँगता है; नियमित ऑफ़लाइन बैकअप इससे सबसे बड़ा बचाव है।',
      en: 'Ransomware locks files for ransom; offline backups are the best defense.',
    ),
    BilingualText(
      hi: 'कोई भी असली बैंक या सरकारी विभाग कभी OTP, PIN, CVV या पासवर्ड नहीं माँगता।',
      en: 'Legitimate banks never ask for OTP, PIN, CVV, or passwords.',
    ),
    BilingualText(
      hi: 'मज़बूत पासवर्ड कम से कम 12 अक्षरों का होना चाहिए और 2FA अनिवार्य रूप से चालू रहना चाहिए।',
      en: 'Use strong 12+ character unique passwords combined with Two-Factor Authentication (2FA).',
    ),
    BilingualText(
      hi: 'Windows Defender व Firewall चालू रखें और OS व ऐप्स को नियमित अपडेट करते रहें।',
      en: 'Keep Microsoft Defender, Firewall, and software updates switched ON.',
    ),
    BilingualText(
      hi: '3-2-1 बैकअप नियम से डेटा चोरी, खराबी या हमले की स्थिति में भी सुरक्षित रहता है।',
      en: 'Follow the 3-2-1 backup rule to recover reliably from failures or attacks.',
    ),
    BilingualText(
      hi: 'वित्तीय साइबर ठगी होने पर तुरंत 1930 पर कॉल करें और cybercrime.gov.in पर शिकायत दर्ज करें।',
      en: 'In case of online fraud in India, call 1930 immediately and report on cybercrime.gov.in.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_10_p1',
      title: BilingualText(
        hi: 'Windows Security (Defender) और Quick Scan अभ्यास',
        en: 'Run a Windows Defender Security Health Check & Quick Scan',
      ),
      objective: BilingualText(
        hi: 'कंप्यूटर में एंटीवायरस, फ़ायरवॉल और अपडेट स्थिति जाँचकर Quick Scan चलाना सीखना।',
        en: 'Verify antivirus, firewall, and update status inside Windows Security and execute a Quick Scan.',
      ),
      toolName: 'Windows Security (Microsoft Defender)',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'Start Menu में "Windows Security" लिखें और ऐप खोलें।',
          en: 'Search for "Windows Security" in the Start Menu and launch it.',
        ),
        BilingualText(
          hi: 'जाँचें कि Virus & threat protection और Firewall & network protection दोनों पर हरा टिक है।',
          en: 'Confirm both Virus & threat protection and Firewall & network protection show green checkmarks.',
        ),
        BilingualText(
          hi: 'Virus & threat protection खोलकर "Check for updates" से वायरस डेफ़िनिशन अपडेट करें।',
          en: 'Open Virus & threat protection and click "Check for updates" for virus definitions.',
        ),
        BilingualText(
          hi: '"Quick scan" बटन पर क्लिक करें और स्कैन पूरा होने पर परिणाम देखें।',
          en: 'Click "Quick scan" and review the summary when scanning completes.',
        ),
        BilingualText(
          hi: 'Settings → Windows Update में जाकर सुनिश्चित करें कि कोई लंबित सुरक्षा अपडेट नहीं है।',
          en: 'Visit Settings → Windows Update to confirm no critical security patches are pending.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सिस्टम पूरी तरह अपडेटेड, फ़ायरवॉल सक्रिय और शून्य खतरों के साथ सुरक्षित सत्यापित होता है।',
        en: 'Verified green security status with active firewall, up-to-date definitions, and zero threats found.',
      ),
    ),
    PracticalTask(
      id: 'basic_10_p2',
      title: BilingualText(
        hi: 'फ़िशिंग ईमेल पहचानना और पासवर्ड मज़बूती ऑडिट',
        en: 'Spot Phishing Red Flags & Audit Password Strength',
      ),
      objective: BilingualText(
        hi: 'असली और नकली संदेशों के बीच अंतर करना तथा Google/Email खाते पर 2-Step Verification जाँचना।',
        en: 'Identify scam indicators in sample messages and verify 2-Step Verification status on your email account.',
      ),
      toolName: 'Web Browser & Account Security Settings',
      duration: '15 mins',
      steps: [
        BilingualText(
          hi: 'नीचे दिए संकेतों की जाँच सीखें: नकली प्रेषक पता (e.g., support@sbi-free-gift.xyz), जल्दबाज़ी की धमकी, स्पेलिंग गलतियाँ और संक्षिप्त संदिग्ध लिंक।',
          en: 'Inspect red flags: spoofed sender domains (e.g., support@sbi-free-gift.xyz), urgent threats, typos, and shortened suspicious links.',
        ),
        BilingualText(
          hi: 'अपने ईमेल खाते की Security सेटिंग्स (आधिकारिक https:// साइट) खोलें।',
          en: 'Open your email provider\'s Security settings via the official https:// portal.',
        ),
        BilingualText(
          hi: 'सुनिश्चित करें कि 2-Step Verification (2FA) ON है और Recovery Phone/Email सही हैं।',
          en: 'Verify that 2-Step Verification (2FA) is turned ON and recovery options are up to date.',
        ),
        BilingualText(
          hi: 'Notepad/कागज़ पर 3 कमज़ोर और 3 मज़बूत पासवर्ड के उदाहरण लिखकर अंतर समझें (अपना असली पासवर्ड कभी न लिखें)।',
          en: 'Compare 3 weak vs 3 strong example passphrases on paper (never write down your real passwords in plain files).',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'खाते पर 2FA सक्रिय हो जाता है और आप फ़िशिंग प्रयासों को तुरंत पहचान सकते हैं।',
        en: '2FA is verified active and you can reliably spot phishing cues before clicking.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'एक SMS आता है: "बधाई! आप ₹50,000 जीते हैं। पैसा पाने के लिए लिंक खोलकर अपना UPI PIN डालें।" — आप क्या करेंगे?',
        en: 'You receive an SMS claiming you won ₹50,000 and asking you to click a link and enter your UPI PIN — what should you do?',
      ),
      answer: BilingualText(
        hi: 'यह स्पष्ट Smishing/UPI ठगी है। पैसे प्राप्त करने के लिए कभी UPI PIN नहीं लगता। लिंक पर बिल्कुल क्लिक न करें, नंबर ब्लॉक करें और संदेश डिलीट करें (आवश्यक हो तो chakshu/cybercrime.gov.in पर रिपोर्ट करें)।',
        en: 'This is a clear Smishing/UPI scam. You never enter a UPI PIN to receive money. Do not click the link; block the sender, delete the message, and report it if needed.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'किसी दोस्त की पेन ड्राइव अपने लैपटॉप में लगाने से पहले सुरक्षित प्रक्रिया क्या होनी चाहिए?',
        en: 'What is the safe procedure before opening files from a friend\'s USB flash drive?',
      ),
      answer: BilingualText(
        hi: 'पेन ड्राइव लगाते ही उसकी कोई फ़ाइल सीधे डबल-क्लिक न करें। File Explorer में ड्राइव आइकन पर Right-click → "Scan with Microsoft Defender" चुनें। केवल "0 threats" दिखने पर ही फ़ाइलें खोलें।',
        en: 'Do not double-click any file immediately. Open File Explorer, Right-click the USB drive → "Scan with Microsoft Defender", and open files only after zero threats are reported.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'आपके खाते से अचानक ₹10,000 की अनधिकृत ऑनलाइन कटौती हो गई — पहले 30 मिनट में क्या कदम उठाएँगे?',
        en: 'An unauthorized online debit of ₹10,000 just occurred from your bank account — what steps will you take in the first 30 minutes?',
      ),
      answer: BilingualText(
        hi: '(1) तुरंत भारत की राष्ट्रीय साइबर हेल्पलाइन 1930 पर कॉल करें। (2) बैंक को सूचित कर कार्ड/UPI/नेटबैंकिंग ब्लॉक कराएँ। (3) ट्रांज़ैक्शन आईडी व स्क्रीनशॉट लेकर https://cybercrime.gov.in पर शिकायत दर्ज करें।',
        en: '(1) Call India\'s national cybercrime helpline 1930 immediately. (2) Contact your bank to block the card/UPI/net banking. (3) Save screenshots and transaction IDs and file a complaint at https://cybercrime.gov.in.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    // 20 MCQs
    ExamQuestion(
      id: 'basic_10_q1',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Malware शब्द किन दो शब्दों से मिलकर बना है?',
        en: 'The term "Malware" is derived from which two words?',
      ),
      options: [
        BilingualText(hi: 'Mail + Software', en: 'Mail + Software'),
        BilingualText(hi: 'Malicious + Software', en: 'Malicious + Software'),
        BilingualText(hi: 'Machine + Hardware', en: 'Machine + Hardware'),
        BilingualText(hi: 'Manual + Software', en: 'Manual + Software'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Malware का अर्थ Malicious Software (हानिकारक सॉफ़्टवेयर) है।',
        en: 'Malware stands for Malicious Software.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q2',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन सा मैलवेयर फ़ाइलों को लॉक (एन्क्रिप्ट) करके पैसे या फिरौती माँगता है?',
        en: 'Which type of malware locks (encrypts) files and demands payment to unlock them?',
      ),
      options: [
        BilingualText(hi: 'Adware', en: 'Adware'),
        BilingualText(hi: 'Ransomware', en: 'Ransomware'),
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Browser', en: 'Browser'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Ransomware फ़ाइलों को एन्क्रिप्ट कर फिरौती (ransom) माँगता है।',
        en: 'Ransomware encrypts user files and demands ransom money.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q3',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन सा मैलवेयर बिना किसी होस्ट फ़ाइल के नेटवर्क पर स्वतः फैलता है?',
        en: 'Which malware self-replicates across networks without needing a host file?',
      ),
      options: [
        BilingualText(hi: 'Worm', en: 'Worm'),
        BilingualText(hi: 'Trojan', en: 'Trojan'),
        BilingualText(hi: 'Spyware', en: 'Spyware'),
        BilingualText(hi: 'Cookie', en: 'Cookie'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Worm को फैलने के लिए होस्ट फ़ाइल या क्लिक की ज़रूरत नहीं होती।',
        en: 'Worms spread independently across networks without host files.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q4',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भरोसेमंद या उपयोगी ऐप का भेष बनाकर आने वाला खतरनाक प्रोग्राम क्या कहलाता है?',
        en: 'A harmful program disguised as legitimate useful software is called a:',
      ),
      options: [
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Trojan Horse', en: 'Trojan Horse'),
        BilingualText(hi: 'Antivirus', en: 'Antivirus'),
        BilingualText(hi: 'Patch', en: 'Patch'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Trojan Horse नकली उपयोगी ऐप/गेम के रूप में यूज़र को धोखा देता है।',
        en: 'Trojan Horses trick users by pretending to be safe, useful software.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q5',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'भारत में वित्तीय साइबर अपराध की तुरंत शिकायत के लिए राष्ट्रीय हेल्पलाइन नंबर क्या है?',
        en: 'What is India\'s national helpline number to report financial cyber fraud?',
      ),
      options: [
        BilingualText(hi: '100', en: '100'),
        BilingualText(hi: '108', en: '108'),
        BilingualText(hi: '1930', en: '1930'),
        BilingualText(hi: '1098', en: '1098'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'वित्तीय ठगी पर तुरंत 1930 पर कॉल करके cybercrime.gov.in पर रिपोर्ट करें।',
        en: 'Dial 1930 immediately and report on cybercrime.gov.in.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q6',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'इनमें से कौन सा पासवर्ड सबसे अधिक मज़बूत (Secure) है?',
        en: 'Which of the following passwords is the strongest?',
      ),
      options: [
        BilingualText(hi: '12345678', en: '12345678'),
        BilingualText(hi: 'password123', en: 'password123'),
        BilingualText(hi: 'Amit1999', en: 'Amit1999'),
        BilingualText(hi: 'Kite!River#74Lamp', en: 'Kite!River#74Lamp'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'लंबा पासफ़्रेज़ जिसमें बड़े/छोटे अक्षर, अंक व विशेष चिह्न हों, सबसे मज़बूत होता है।',
        en: 'A long passphrase mixing upper/lowercase letters, digits, and symbols is strongest.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q7',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'SMS के माध्यम से की जाने वाली फ़िशिंग ठगी को क्या कहते हैं?',
        en: 'Phishing attacks carried out through SMS text messages are called:',
      ),
      options: [
        BilingualText(hi: 'Vishing', en: 'Vishing'),
        BilingualText(hi: 'Smishing', en: 'Smishing'),
        BilingualText(hi: 'Backup', en: 'Backup'),
        BilingualText(hi: 'Caching', en: 'Caching'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'SMS + Phishing = Smishing, और Voice Call + Phishing = Vishing।',
        en: 'Smishing combines SMS + Phishing; Vishing uses voice calls.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q8',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'CIA Triad में अक्षर "I" का क्या अर्थ है?',
        en: 'In the cybersecurity CIA Triad, what does "I" stand for?',
      ),
      options: [
        BilingualText(hi: 'Internet', en: 'Internet'),
        BilingualText(hi: 'Integrity', en: 'Integrity'),
        BilingualText(hi: 'Input', en: 'Input'),
        BilingualText(hi: 'Interface', en: 'Interface'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'CIA = Confidentiality, Integrity (अखंडता/शुद्धता), Availability।',
        en: 'CIA stands for Confidentiality, Integrity, and Availability.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q9',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'नेटवर्क से आने-जाने वाले अनधिकृत ट्रैफ़िक को रोकने वाला सुरक्षा गार्ड कौन है?',
        en: 'Which security component monitors and blocks unauthorized network traffic?',
      ),
      options: [
        BilingualText(hi: 'Firewall', en: 'Firewall'),
        BilingualText(hi: 'Clipboard', en: 'Clipboard'),
        BilingualText(hi: 'WordPad', en: 'WordPad'),
        BilingualText(hi: 'Scanner', en: 'Scanner'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Firewall अनधिकृत इनकमिंग व आउटगोइंग नेटवर्क कनेक्शनों को फ़िल्टर करता है।',
        en: 'A Firewall filters and blocks unauthorized network connections.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q10',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Windows 10 और 11 में पहले से शामिल बिल्ट-इन एंटीवायरस का नाम क्या है?',
        en: 'What is the built-in antivirus included with Windows 10 and 11?',
      ),
      options: [
        BilingualText(hi: 'Microsoft Defender', en: 'Microsoft Defender'),
        BilingualText(hi: 'Notepad Guard', en: 'Notepad Guard'),
        BilingualText(hi: 'MS Paint Shield', en: 'MS Paint Shield'),
        BilingualText(hi: 'Disk Cleaner', en: 'Disk Cleaner'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Microsoft Defender Antivirus Windows में पहले से सक्रिय रहता है।',
        en: 'Microsoft Defender Antivirus is built directly into Windows.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q11',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'अपनी सीट से उठने से पहले Windows कंप्यूटर को तुरंत लॉक करने का शॉर्टकट क्या है?',
        en: 'Which shortcut immediately locks your Windows computer screen?',
      ),
      options: [
        BilingualText(hi: 'Win + D', en: 'Win + D'),
        BilingualText(hi: 'Win + L', en: 'Win + L'),
        BilingualText(hi: 'Win + E', en: 'Win + E'),
        BilingualText(hi: 'Win + R', en: 'Win + R'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Win + L से स्क्रीन तुरंत लॉक हो जाती है और पासवर्ड माँगा जाता है।',
        en: 'Win + L locks the screen immediately to prevent unauthorized access.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q12',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: '3-2-1 बैकअप नियम में "1" का क्या अर्थ होता है?',
        en: 'In the 3-2-1 backup rule, what does the "1" stand for?',
      ),
      options: [
        BilingualText(hi: '1 पेन ड्राइव', en: '1 USB stick'),
        BilingualText(hi: '1 प्रति अलग स्थान (Offsite/Cloud) पर', en: '1 copy stored offsite or in the cloud'),
        BilingualText(hi: '1 सप्ताह में स्कैन', en: '1 scan per week'),
        BilingualText(hi: '1 पासवर्ड सबके लिए', en: '1 password for all sites'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '3 प्रतियाँ, 2 अलग मीडिया प्रकार, और 1 ऑफ़साइट/क्लाउड कॉपी।',
        en: '3 copies, 2 different media types, and 1 offsite/cloud copy.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q13',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'चुपके से आपके कीबोर्ड पर टाइप किए गए पासवर्ड रिकॉर्ड करने वाले मैलवेयर को क्या कहते हैं?',
        en: 'Malware that secretly records every key you type to steal passwords is called a:',
      ),
      options: [
        BilingualText(hi: 'Keylogger', en: 'Keylogger'),
        BilingualText(hi: 'Adblocker', en: 'Adblocker'),
        BilingualText(hi: 'Compiler', en: 'Compiler'),
        BilingualText(hi: 'Driver', en: 'Driver'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Keylogger एक प्रकार का Spyware है जो कीस्ट्रोक लॉग करता है।',
        en: 'A Keylogger is a form of Spyware that logs keyboard strokes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q14',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑनलाइन खातों की अतिरिक्त सुरक्षा के लिए 2FA का पूरा नाम क्या है?',
        en: 'What is the full form of 2FA in account security?',
      ),
      options: [
        BilingualText(hi: 'Two-File Access', en: 'Two-File Access'),
        BilingualText(hi: 'Two-Factor Authentication', en: 'Two-Factor Authentication'),
        BilingualText(hi: 'Total Firewall App', en: 'Total Firewall App'),
        BilingualText(hi: 'Time Format Alert', en: 'Time Format Alert'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '2FA पासवर्ड के साथ OTP या Authenticator कोड जैसी दूसरी परत जोड़ता है।',
        en: 'Two-Factor Authentication adds a second verification proof beyond a password.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q15',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पठनीय डेटा को सुरक्षित गुप्त कोड में बदलने की प्रक्रिया क्या कहलाती है?',
        en: 'Converting readable data into secret coded text for protection is called:',
      ),
      options: [
        BilingualText(hi: 'Formatting', en: 'Formatting'),
        BilingualText(hi: 'Encryption', en: 'Encryption'),
        BilingualText(hi: 'Deleting', en: 'Deleting'),
        BilingualText(hi: 'Zipping', en: 'Zipping'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Encryption से केवल सही कुंजी रखने वाले ही डेटा पढ़ सकते हैं।',
        en: 'Encryption keeps sensitive data unreadable without the authorized key.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q16',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'नकली बैंक अधिकारी बनकर फ़ोन कॉल द्वारा OTP पूछना किस प्रकार की ठगी है?',
        en: 'Posing as a bank officer on a phone call to trick you into sharing an OTP is:',
      ),
      options: [
        BilingualText(hi: 'Vishing', en: 'Vishing'),
        BilingualText(hi: 'Printing', en: 'Printing'),
        BilingualText(hi: 'Defragmenting', en: 'Defragmenting'),
        BilingualText(hi: 'Indexing', en: 'Indexing'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Voice Phishing को संक्षेप में Vishing कहा जाता है।',
        en: 'Voice-call phishing is known as Vishing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q17',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'ऑनलाइन गतिविधियों और पोस्ट से बनने वाले स्थायी रिकॉर्ड को क्या कहते हैं?',
        en: 'The lasting trail left behind by your posts and activity online is called:',
      ),
      options: [
        BilingualText(hi: 'RAM Cache', en: 'RAM Cache'),
        BilingualText(hi: 'Digital Footprint', en: 'Digital Footprint'),
        BilingualText(hi: 'BIOS Log', en: 'BIOS Log'),
        BilingualText(hi: 'System Registry', en: 'System Registry'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Digital Footprint आपकी ऑनलाइन छवि और गोपनीयता को प्रभावित करता है।',
        en: 'Your Digital Footprint reflects everything you share or leave online.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q18',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'मैलवेयर से संक्रमित होने का सबसे सामान्य खतरा कहाँ होता है?',
        en: 'Which source carries the highest risk of hidden malware infection?',
      ),
      options: [
        BilingualText(hi: 'Microsoft Store ऐप्स', en: 'Official Microsoft Store apps'),
        BilingualText(hi: 'पायरेटेड / क्रैक सॉफ़्टवेयर वेबसाइटें', en: 'Pirated / cracked software websites'),
        BilingualText(hi: 'Windows Update', en: 'Windows Update'),
        BilingualText(hi: 'सरकारी .gov.in पोर्टल', en: 'Official .gov.in portals'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'क्रैक या पायरेटेड फ़ाइलों में अक्सर Trojan और Ransomware छिपे रहते हैं।',
        en: 'Cracked or pirated installers commonly bundle Trojans and ransomware.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q19',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'सॉफ़्टवेयर कंपनी द्वारा सुरक्षा खामियों को बंद करने के लिए जारी किया गया अपडेट क्या कहलाता है?',
        en: 'An update released by a vendor specifically to fix a security flaw is called a:',
      ),
      options: [
        BilingualText(hi: 'Virus', en: 'Virus'),
        BilingualText(hi: 'Security Patch', en: 'Security Patch'),
        BilingualText(hi: 'Spam', en: 'Spam'),
        BilingualText(hi: 'Shortcut', en: 'Shortcut'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Security Patch ज्ञात कमजोरियों को बंद करके सिस्टम सुरक्षित करता है।',
        en: 'Security patches seal known vulnerabilities before hackers exploit them.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_q20',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'रेलवे स्टेशन के मुफ़्त खुले Wi-Fi पर कौन सा काम बिल्कुल नहीं करना चाहिए?',
        en: 'Which activity should you strictly avoid on open public Wi-Fi networks?',
      ),
      options: [
        BilingualText(hi: 'मौसम की जानकारी पढ़ना', en: 'Checking weather news'),
        BilingualText(hi: 'ऑनलाइन बैंकिंग और UPI लेन-देन', en: 'Online banking and sensitive logins'),
        BilingualText(hi: 'रेलवे समय-सारिणी देखना', en: 'Viewing public train timetables'),
        BilingualText(hi: 'सामान्य शब्दकोश खोजना', en: 'Looking up dictionary meanings'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'असुरक्षित सार्वजनिक Wi-Fi पर बैंकिंग डेटा चोरी होने का खतरा रहता है।',
        en: 'Public Wi-Fi lacks guaranteed encryption and risks exposing banking sessions.',
      ),
    ),
    // 10 Fill in the Blanks
    ExamQuestion(
      id: 'basic_10_fb1',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'नुकसानदेह सॉफ़्टवेयर को सामूहिक रूप से ________ कहते हैं।',
        en: 'Harmful or malicious software is collectively called ________.',
      ),
      acceptedAnswers: ['malware'],
      explanation: BilingualText(
        hi: 'Malware = Malicious Software।',
        en: 'Malware is short for Malicious Software.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb2',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डेटा को लॉक करके फिरौती माँगने वाला मैलवेयर ________ कहलाता है।',
        en: 'Malware that locks files and demands ransom money is called ________.',
      ),
      acceptedAnswers: ['ransomware'],
      explanation: BilingualText(
        hi: 'Ransomware फ़ाइलों को एन्क्रिप्ट कर देता है।',
        en: 'Ransomware encrypts data until ransom is demanded.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb3',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'भारत में साइबर वित्तीय ठगी की रिपोर्ट करने का हेल्पलाइन नंबर ________ है।',
        en: 'The national helpline number in India to report cyber financial fraud is ________.',
      ),
      acceptedAnswers: ['1930'],
      explanation: BilingualText(
        hi: 'तुरंत 1930 डायल करें और cybercrime.gov.in पर शिकायत दर्ज करें।',
        en: 'Dial 1930 promptly during the golden hours.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb4',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'OTP का पूरा नाम ________ है।',
        en: 'The full form of OTP is ________.',
      ),
      acceptedAnswers: ['one time password', 'one-time password'],
      explanation: BilingualText(
        hi: 'OTP केवल एक बार और सीमित समय के लिए वैध होता है।',
        en: 'One-Time Password expires after a single use or short duration.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb5',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बिना होस्ट फ़ाइल के नेटवर्क पर स्वतः फैलने वाला मैलवेयर ________ है।',
        en: 'A self-replicating malware requiring no host file is a ________.',
      ),
      acceptedAnswers: ['worm'],
      explanation: BilingualText(
        hi: 'Worm नेटवर्क कनेक्शन से अपने आप फैलता है।',
        en: 'Worms propagate autonomously across networks.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb6',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अनधिकृत नेटवर्क ट्रैफ़िक रोकने वाला सिस्टम ________ कहलाता है।',
        en: 'The gatekeeper blocking unauthorized network traffic is a ________.',
      ),
      acceptedAnswers: ['firewall'],
      explanation: BilingualText(
        hi: 'Firewall हमेशा चालू रहना चाहिए।',
        en: 'Keep your Firewall enabled continuously.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb7',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बैंक बनकर नकली ईमेल से पासवर्ड चुराने की तकनीक ________ कहलाती है।',
        en: 'Tricking users via fake emails to steal passwords is called ________.',
      ),
      acceptedAnswers: ['phishing'],
      explanation: BilingualText(
        hi: 'Phishing सबसे आम ऑनलाइन ठगी तकनीक है।',
        en: 'Phishing impersonates trusted organizations online.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb8',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'डेटा को सुरक्षित रखने हेतु ________ बैकअप नियम सबसे विश्वसनीय माना जाता है।',
        en: 'The ________ backup rule keeps 3 copies across 2 media types with 1 offsite.',
      ),
      acceptedAnswers: ['3-2-1', '321'],
      explanation: BilingualText(
        hi: '3 प्रतियाँ, 2 अलग माध्यम और 1 ऑफ़साइट/क्लाउड कॉपी।',
        en: 'The 3-2-1 rule ensures resilience against loss and ransomware.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb9',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Windows स्क्रीन को तुरंत लॉक करने के लिए ________ दबाया जाता है।',
        en: 'Press ________ to instantly lock a Windows computer.',
      ),
      acceptedAnswers: ['win+l', 'win + l', 'windows+l', 'windows + l'],
      explanation: BilingualText(
        hi: 'Windows + L सुरक्षा के लिए बेहतरीन आदत है।',
        en: 'Windows + L immediately secures an unattended PC.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_fb10',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'पठनीय डेटा को गुप्त कोड में बदलना ________ कहलाता है।',
        en: 'Transforming plain data into unreadable coded form is called ________.',
      ),
      acceptedAnswers: ['encryption'],
      explanation: BilingualText(
        hi: 'Encryption गोपनीयता बनाए रखता है।',
        en: 'Encryption protects confidentiality in storage and transit.',
      ),
    ),
    // 10 True / False
    ExamQuestion(
      id: 'basic_10_tf1',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'बैंक से पैसे प्राप्त करने के लिए UPI PIN दर्ज करना अनिवार्य होता है।',
        en: 'You must enter your UPI PIN to receive money into your bank account.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — UPI PIN केवल पैसे भेजने या बैलेंस जाँचने में लगता है, पैसे पाने में कभी नहीं।',
        en: 'False — UPI PIN is strictly for sending money or checking balance, never receiving.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf2',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'किसी अनजान कॉलर को अपना OTP बताना अत्यंत असुरक्षित है।',
        en: 'Sharing an OTP with an unknown caller is extremely unsafe.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — OTP बताते ही ठग आपके खाते से पैसे निकाल सकते हैं।',
        en: 'True — sharing OTP hands direct access to scammers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf3',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ही पासवर्ड को ईमेल, बैंक और सोशल मीडिया — सभी खातों में रखना सबसे सुरक्षित तरीका है।',
        en: 'Reusing one exact password across email, banking, and social accounts is safest.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — एक वेबसाइट लीक होने पर सभी खाते खतरे में पड़ जाते हैं।',
        en: 'False — one leaked site compromises every account sharing that password.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf4',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: '2FA चालू करने से पासवर्ड चोरी होने पर भी खाता अतिरिक्त रूप से सुरक्षित रहता है।',
        en: 'Enabling 2FA adds extra protection even if your password is leaked.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — हमलावर बिना दूसरे कोड या बायोमेट्रिक के लॉगिन नहीं कर सकता।',
        en: 'True — attackers still cannot enter without the second verification factor.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf5',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक ही कंप्यूटर पर दो अलग-अलग भारी एंटीवायरस एक साथ चलाने से सुरक्षा दोगुनी हो जाती है।',
        en: 'Running two heavy antivirus suites simultaneously always doubles PC security.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — वे आपस में टकराकर सिस्टम को धीमा और अस्थिर कर सकते हैं।',
        en: 'False — conflicting antivirus engines degrade performance and reliability.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf6',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'नियमित ऑफ़लाइन बैकअप Ransomware हमले से उबरने का सबसे मजबूत तरीका है।',
        en: 'Keeping regular offline backups is the strongest defense against ransomware loss.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — बैकअप रहने पर फिरौती देने की ज़रूरत नहीं पड़ती।',
        en: 'True — clean offline backups let you restore files without paying criminals.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf7',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'अपना आधार या बैंक कार्ड फ़ोटो सोशल मीडिया पर पोस्ट करना पूरी तरह सुरक्षित है।',
        en: 'Posting photos of your Aadhaar or bank card on social media is completely safe.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — इससे पहचान की चोरी (identity theft) और आर्थिक ठगी हो सकती है।',
        en: 'False — it exposes you to identity theft and financial fraud.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf8',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Adware यूज़र की स्क्रीन पर अनचाहे पॉप-अप विज्ञापन दिखाता है।',
        en: 'Adware floods a user\'s device with intrusive pop-up advertisements.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — Adware अवांछित विज्ञापन दिखाता व कभी-कभी डेटा ट्रैक करता है।',
        en: 'True — Adware serves unwanted ads and can slow down browsing.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf9',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Software Updates को लगातार टालते रहने से सुरक्षा खामियाँ खुली रह जाती हैं।',
        en: 'Continuously ignoring software updates leaves known security flaws open.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — अपडेट सुरक्षा पैच लाकर पुराने बग्स बंद करते हैं।',
        en: 'True — updates deliver patches closing known attack paths.',
      ),
    ),
    ExamQuestion(
      id: 'basic_10_tf10',
      courseId: 'basic',
      chapterId: 'basic_10',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Virus को फैलने के लिए किसी होस्ट फ़ाइल की कभी आवश्यकता नहीं होती।',
        en: 'A computer virus never requires a host file or program to spread.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — Virus होस्ट फ़ाइल से चिपकता है; Worm बिना होस्ट के स्वतः फैलता है।',
        en: 'False — viruses attach to host files; worms replicate without one.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: '1. Malware क्या है? इसके चार उदाहरण लिखिए।',
        en: '1. What is Malware? Name any four examples.',
      ),
      answer: BilingualText(
        hi: 'Malware (Malicious Software) डेटा चुराने या सिस्टम को नुकसान पहुँचाने वाला हानिकारक प्रोग्राम है। चार उदाहरण: Virus, Worm, Trojan Horse, और Ransomware (तथा Spyware/Adware)।',
        en: 'Malware (Malicious Software) is any harmful program designed to damage or steal data. Four examples: Virus, Worm, Trojan Horse, and Ransomware (also Spyware/Adware).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '2. Virus और Worm में मुख्य अंतर स्पष्ट कीजिए।',
        en: '2. State the key difference between a Virus and a Worm.',
      ),
      answer: BilingualText(
        hi: 'Virus किसी होस्ट फ़ाइल से जुड़ता है और यूज़र द्वारा खोलने पर ही फैलता है। Worm एक स्वतंत्र प्रोग्राम है जो बिना किसी क्लिक या होस्ट के नेटवर्क पर स्वतः फैलता है।',
        en: 'A Virus attaches to a host file and spreads when opened. A Worm is standalone and self-replicates automatically across networks without human interaction.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '3. Ransomware से बचाव का सबसे कारगर उपाय क्या है?',
        en: '3. What is the most effective defense against Ransomware?',
      ),
      answer: BilingualText(
        hi: 'Ransomware फ़ाइलों को लॉक कर देता है। नियमित ऑफ़लाइन डेटा बैकअप (3-2-1 नियम), अपडेटेड OS/एंटीवायरस और संदिग्ध ईमेल अटैचमेंट न खोलना इससे सर्वोत्तम बचाव है।',
        en: 'Ransomware encrypts files for ransom. Regular offline backups (3-2-1 rule), updated software/antivirus, and avoiding suspicious attachments offer the best defense.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '4. Phishing, Smishing और Vishing क्या होते हैं?',
        en: '4. Define Phishing, Smishing, and Vishing.',
      ),
      answer: BilingualText(
        hi: 'Phishing नकली ईमेल/लिंक द्वारा ठगी है। Smishing SMS संदेश द्वारा की जाती है। Vishing फ़ोन कॉल (voice) द्वारा OTP या कार्ड जानकारी निकलवाने की ठगी है।',
        en: 'Phishing uses fake emails/websites; Smishing uses deceptive SMS texts; Vishing uses fraudulent phone calls to extract OTPs or banking details.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '5. मज़बूत पासवर्ड की चार विशेषताएँ लिखिए।',
        en: '5. List four characteristics of a strong password.',
      ),
      answer: BilingualText(
        hi: '(1) कम से कम 12 अक्षरों लंबा हो। (2) बड़े (A–Z), छोटे (a–z), अंक (0–9) व विशेष चिह्न (@#!) शामिल हों। (3) नाम या जन्मतिथि न हो। (4) प्रत्येक महत्वपूर्ण खाते के लिए अलग हो।',
        en: '(1) At least 12 characters long. (2) Mixes uppercase, lowercase, numbers, and symbols. (3) Avoids names or birthdates. (4) Unique for each important account.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '6. Two-Factor Authentication (2FA) कैसे काम करता है?',
        en: '6. How does Two-Factor Authentication (2FA) work?',
      ),
      answer: BilingualText(
        hi: '2FA लॉगिन के समय पासवर्ड के साथ एक दूसरी स्वतंत्र पहचान माँगता है — जैसे फ़ोन पर OTP, Authenticator ऐप कोड या फ़िंगरप्रिंट — जिससे पासवर्ड लीक होने पर भी खाता सुरक्षित रहता है।',
        en: '2FA requires a second verification factor alongside your password — such as an OTP, Authenticator app code, or fingerprint — protecting accounts even if passwords leak.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '7. Antivirus और Firewall के कार्यों में क्या अंतर है?',
        en: '7. Differentiate between Antivirus and Firewall.',
      ),
      answer: BilingualText(
        hi: 'Antivirus कंप्यूटर के अंदर मौजूद फ़ाइलों, डाउनलोड और USB ड्राइव को स्कैन करके मैलवेयर पकड़ता व हटाता है। Firewall नेटवर्क पर आने-जाने वाले अनधिकृत ट्रैफ़िक को गेट पर ही रोकता है।',
        en: 'Antivirus scans files, downloads, and USB drives inside the PC to detect/remove malware. A Firewall monitors and blocks unauthorized incoming/outgoing network traffic.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '8. डेटा बैकअप का 3-2-1 नियम संक्षेप में लिखिए।',
        en: '8. Briefly explain the 3-2-1 backup rule.',
      ),
      answer: BilingualText(
        hi: 'महत्वपूर्ण डेटा की कुल 3 प्रतियाँ रखें, उन्हें 2 अलग-अलग स्टोरेज माध्यमों (जैसे PC और External Disk) पर सहेजें, और कम से कम 1 प्रति अलग जगह/Cloud Storage पर रखें।',
        en: 'Keep 3 total copies of important data on 2 distinct storage media types (e.g., PC + external drive), with at least 1 copy stored offsite or in the cloud.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '9. सार्वजनिक Wi-Fi का उपयोग करते समय कौन सी सावधानियाँ रखनी चाहिए?',
        en: '9. What precautions should be taken on public Wi-Fi?',
      ),
      answer: BilingualText(
        hi: 'सार्वजनिक Wi-Fi पर नेट बैंकिंग, शॉपिंग या UPI लेन-देन न करें; संवेदनशील खातों में लॉगिन के लिए मोबाइल डेटा (4G/5G) चुनें और केवल HTTPS साइटें खोलें।',
        en: 'Avoid online banking, shopping, and sensitive logins over open public Wi-Fi; switch to mobile data for payments and visit only HTTPS sites.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '10. भारत में ऑनलाइन वित्तीय ठगी होने पर तुरंत कहाँ शिकायत करनी चाहिए?',
        en: '10. Where should financial cyber fraud be reported immediately in India?',
      ),
      answer: BilingualText(
        hi: 'तुरंत राष्ट्रीय साइबर अपराध हेल्पलाइन नंबर 1930 पर कॉल करें, आधिकारिक पोर्टल https://cybercrime.gov.in पर साक्ष्यों सहित शिकायत दर्ज करें और अपने बैंक से खाता/कार्ड ब्लॉक कराएँ।',
        en: 'Immediately call India\'s national helpline 1930, submit evidence on https://cybercrime.gov.in, and alert your bank to block the card or UPI.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: '1. कंप्यूटर मैलवेयर के प्रमुख प्रकार (Virus, Worm, Trojan, Ransomware, Spyware, Adware) को उदाहरण व प्रभाव सहित समझाइए।',
        en: '1. Explain major types of malware (Virus, Worm, Trojan, Ransomware, Spyware, Adware) with their impact.',
      ),
      outlineAnswer: BilingualText(
        hi: '(1) Virus: होस्ट फ़ाइल से चिपककर खोलने पर फैलता है और फ़ाइलों को खराब करता है।\n(2) Worm: स्वतः नेटवर्क पर बिना क्लिक के फैलता है और बैंडविड्थ/गति धीमी करता है।\n(3) Trojan Horse: मुफ़्त गेम या पायरेटेड ऐप का रूप धरकर हैकर को गुप्त प्रवेश देता है।\n(4) Ransomware: पूरे डेटा को एन्क्रिप्ट (लॉक) कर खोलने के लिए फिरौती माँगता है।\n(5) Spyware / Keylogger: गुप्त रूप से कीस्ट्रोक, पासवर्ड व गतिविधि रिकॉर्ड करता है।\n(6) Adware: अनचाहे पॉप-अप विज्ञापन दिखाता है। बचाव: अपडेटेड Antivirus, आधिकारिक डाउनलोड और नियमित बैकअप।',
        en: '(1) Virus: Attaches to host files and corrupts data when executed.\n(2) Worm: Self-replicates across networks without clicks, choking bandwidth.\n(3) Trojan Horse: Masquerades as helpful or pirated software to grant hidden access.\n(4) Ransomware: Encrypts personal files and demands payment for decryption.\n(5) Spyware / Keylogger: Secretly captures passwords, keystrokes, or browsing habits.\n(6) Adware: Floods screens with intrusive advertisements. Defense: Updated antivirus, official stores, and backups.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '2. Phishing और Social Engineering ठगी कैसे होती है? आम भारतीय नागरिक OTP/UPI स्कैम से कैसे बच सकते हैं?',
        en: '2. How do Phishing and Social Engineering scams work? How can everyday users stay safe from OTP/UPI fraud?',
      ),
      outlineAnswer: BilingualText(
        hi: 'तरीके: Phishing (नकली ईमेल/लॉगिन लिंक), Smishing (नकली SMS — जैसे बिजली बिल कटने की धमकी), और Vishing (बैंक अधिकारी बनकर फ़ोन कॉल)।\nआम लाल झंडे (Red Flags): डर या जल्दबाज़ी पैदा करना, अनजान/गलत स्पेलिंग वाला URL, और लॉटरी/कैशबैक का लालच।\nबचाव के स्वर्णिम नियम:\n1. पैसे प्राप्त करने के लिए कभी UPI PIN नहीं डालना होता।\n2. OTP, PIN, CVV या पासवर्ड किसी से साझा न करें।\n3. SMS/WhatsApp के संदिग्ध लिंक के बजाय आधिकारिक ऐप स्वयं खोलें।\n4. ठगी होने पर पहले गोल्डन ऑवर्स में तुरंत 1930 पर कॉल करें।',
        en: 'Attack Forms: Phishing (fake emails/login pages), Smishing (urgent scam SMS alerts), and Vishing (impersonation phone calls).\nRed Flags: Artificial urgency or fear, misspelled sender domains, lottery promises, and suspicious links.\nGolden Safety Rules:\n1. Never enter your UPI PIN just to receive money.\n2. Never share OTPs, PINs, CVVs, or passwords.\n3. Open official banking apps directly rather than clicking message links.\n4. Report fraud immediately on 1930 during the golden hours.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '3. व्यक्तिगत डिजिटल सुरक्षा के लिए मज़बूत पासवर्ड, 2FA, Antivirus और Firewall की संयुक्त भूमिका समझाइए।',
        en: '3. Explain the combined role of strong passwords, 2FA, antivirus, and firewalls in personal cybersecurity.',
      ),
      outlineAnswer: BilingualText(
        hi: 'रक्षा की परतें (Defense in Depth):\n(1) Strong Password: 12+ अक्षरों का लंबा व अद्वितीय पासफ़्रेज़ (बड़े, छोटे, अंक, चिह्न)। इससे brute-force अनुमान विफल होते हैं।\n(2) Two-Factor Authentication (2FA): पासवर्ड के साथ OTP या Authenticator ऐप कोड की दूसरी परत — लीक हुए पासवर्ड से भी खाता सुरक्षित रहता है।\n(3) Antivirus (Microsoft Defender): स्थानीय फ़ाइलों, डाउनलोड और USB ड्राइव की रीयल-टाइम स्कैनिंग कर मैलवेयर को रोकता/हटाता है।\n(4) Firewall: इंटरनेट व लोकल नेटवर्क के बीच ट्रैफ़िक की निगरानी करके अनधिकृत कनेक्शन बंद करता है।\nचारों मिलकर CIA Triad (Confidentiality, Integrity, Availability) की रक्षा करते हैं।',
        en: 'Defense in Depth Layers:\n(1) Strong Passwords: 12+ character unique passphrases mixing character types defeat guessing attacks.\n(2) 2FA: Adds an independent second proof (OTP/Authenticator app) blocking logins even if passwords leak.\n(3) Antivirus (Microsoft Defender): Scans files, downloads, and USB drives continuously to neutralize malware.\n(4) Firewall: Monitors incoming/outgoing network traffic to stop unauthorized connections.\nTogether these layers uphold Confidentiality, Integrity, and Availability.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '4. Software Updates, 3-2-1 Data Backup नियम और सुरक्षित ब्राउज़िंग/Wi-Fi आदतों का महत्व विस्तार से लिखिए।',
        en: '4. Describe the importance of software updates, the 3-2-1 backup rule, and safe Wi-Fi habits.',
      ),
      outlineAnswer: BilingualText(
        hi: 'Software Updates: नए सुरक्षा पैच पुरानी कमजोरियों को बंद करते हैं। हमेशा आधिकारिक स्टोर/पोर्टल से ही ऐप लें और पायरेटेड क्रैक सॉफ़्टवेयर से बचें।\n3-2-1 बैकअप नियम:\n- महत्वपूर्ण फ़ाइलों की 3 प्रतियाँ रखें।\n- 2 अलग माध्यमों (जैसे कंप्यूटर + External Hard Drive) पर सहेजें।\n- 1 प्रति अलग जगह/Cloud Storage (Google Drive/OneDrive) पर रखें।\nसुरक्षित Wi-Fi व भौतिक सुरक्षा: सार्वजनिक Wi-Fi पर बैंकिंग न करें, अपना चार्जर इस्तेमाल करें, कंप्यूटर छोड़ते समय Win + L दबाकर लॉक करें और साइबर कैफ़े में हमेशा Sign Out करें।',
        en: 'Software Updates: Security patches close known flaws before attackers exploit them. Stick to official app stores and avoid pirated downloads.\n3-2-1 Backup Strategy:\n- Maintain 3 copies of important files.\n- Store across 2 different media types (e.g., PC + external drive).\n- Keep 1 copy offsite or in Cloud Storage.\nSafe Wi-Fi & Physical Habits: Avoid banking on open public Wi-Fi, use personal wall chargers, lock unattended PCs with Win + L, and Sign Out on shared systems.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: '5. ऑनलाइन वित्तीय धोखाधड़ी हो जाने पर भारत में अपनाई जाने वाली चरणबद्ध कार्रवाई (1930 व पोर्टल) का वर्णन कीजिए।',
        en: '5. Outline the step-by-step response procedure in India if someone falls victim to online financial fraud.',
      ),
      outlineAnswer: BilingualText(
        hi: 'चरण 1 — Golden Hours में त्वरित सूचना: बिना देरी किए भारत सरकार की राष्ट्रीय साइबर अपराध हेल्पलाइन 1930 पर कॉल करें। त्वरित कॉल से पैसा ट्रांसफ़र होने से पहले ही फ्रीज़ किया जा सकता है।\nचरण 2 — साक्ष्य सुरक्षित रखें: SMS अलर्ट, ट्रांज़ैक्शन ID/UTR, कॉलर नंबर, नकली वेबसाइट लिंक और चैट/ईमेल स्क्रीनशॉट सुरक्षित रखें।\nचरण 3 — ऑनलाइन शिकायत: https://cybercrime.gov.in पोर्टल पर जाकर पूरी जानकारी और साक्ष्यों सहित आधिकारिक शिकायत दर्ज करें और पावती संख्या (Acknowledgement Number) संभालकर रखें।\nचरण 4 — बैंक सुरक्षा: संबंधित बैंक कस्टमर केयर को सूचना देकर डेबिट/क्रेडिट कार्ड, नेट बैंकिंग और UPI ब्लॉक कराएँ।\nचरण 5 — खाता रीसेट: ईमेल व बैंकिंग पासवर्ड बदलें, 2FA चालू करें और डिवाइस को Antivirus से पूरा स्कैन करें।',
        en: 'Step 1 — Act in the Golden Hours: Call India\'s national cybercrime helpline 1930 immediately to help freeze stolen funds before withdrawal.\nStep 2 — Preserve Evidence: Save SMS alerts, UTR/transaction IDs, caller phone numbers, scam URLs, and chat screenshots.\nStep 3 — File Official Complaint: Submit a detailed report with evidence at https://cybercrime.gov.in and note the acknowledgement number.\nStep 4 — Contact Bank: Alert your bank promptly to block affected cards, UPI handles, or net banking.\nStep 5 — Harden Accounts: Change passwords, confirm 2FA is active, and run a full antivirus scan on your device.',
      ),
    ),
  ],
);
