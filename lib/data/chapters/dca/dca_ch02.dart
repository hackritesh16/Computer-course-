import '../../../models/course_models.dart';

const Chapter dcaCh02 = Chapter(
  id: 'dca_2',
  courseId: 'dca',
  number: 2,
  title: BilingualText(
    hi: 'OS एडमिनिस्ट्रेशन व Windows CLI',
    en: 'OS Administration & Windows CLI',
  ),
  summary: BilingualText(
    hi: 'ऑपरेटिंग सिस्टम के प्रशासनिक कार्य, Control Panel, Task Manager, User Accounts & Permissions, Disk Management तथा आवश्यक Windows CMD कमांड्स।',
    en: 'Operating system administration, Control Panel, Task Manager, user accounts and permissions, disk management, and essential Windows CMD commands.',
  ),
  introduction: BilingualText(
    hi: 'एक ऑपरेटिंग सिस्टम केवल कंप्यूटर चालू करने और फाइलें खोलने का माध्यम नहीं है, बल्कि यह संपूर्ण सिस्टम की सुरक्षा, प्रदर्शन, हार्डवेयर प्रबंधन और उपयोगकर्ता नियंत्रण की रीढ़ होता है। DCA स्तर पर एक कुशल ऑपरेटर को Windows के ग्राफिकल एडमिनिस्ट्रेशन टूल्स (Control Panel, Task Manager, Computer Management) के साथ-साथ Command Prompt (CMD) के तेज़ और शक्तिशाली कमांड्स का भी व्यावहारिक ज्ञान होना चाहिए। यह अध्याय आपको सिस्टम प्रशासन, ट्रबलशूटिंग और कमांड-लाइन वर्कफ़्लो में दक्ष बनाएगा।',
    en: 'An operating system does far more than boot a computer and open files—it is the backbone of system security, performance tuning, hardware management, and user access control. At the DCA level, a skilled operator must be comfortable with both Windows graphical administration tools (Control Panel, Task Manager, Computer Management) and the speed and precision of the Command Prompt (CMD). This chapter builds practical mastery over OS administration, troubleshooting, and command-line workflows.',
    simpleHi: 'कंप्यूटर सिर्फ चालू करके फोल्डर खोलना तो हर कोई जानता है, लेकिन असली प्रोफेशनल तब बनते हैं जब कंप्यूटर हैंग हो जाए, ड्राइवर गायब हो या एक साथ 500 फाइलें संभालनी पड़ें और आप घबराए बिना तुरंत ठीक कर दें! इस चैप्टर में हम Windows के असली कंट्रोल रूम से आपकी दोस्ती करवाएँगे—Control Panel, Task Manager, Disk Management, Device Manager और काली स्क्रीन वाला दमदार Command Prompt (CMD)। जहाँ माउस से 10 मिनट लगते हैं, वहाँ एक CMD कमांड से 2 सेकंड में काम हो जाता है।',
    simpleEn: 'Anyone can turn on a PC and double-click folders, but real competence shines when a system freezes, a driver breaks, or you need to organize 500 files fast. In this chapter, we tour the real control room of Windows: graphical tools like Control Panel, Task Manager, Disk Management, and Device Manager—plus the surprisingly fast Command Prompt (CMD). Once you get comfortable with both mouse-driven tools and quick text commands, troubleshooting becomes second nature.',
  ),
  durationMinutes: 95,
  notes: [
    NoteSection(
      id: 'dca_2_n1',
      tag: BilingualText(hi: 'OS कार्य', en: 'OS Functions'),
      heading: BilingualText(
        hi: '1. ऑपरेटिंग सिस्टम की मुख्य प्रशासनिक भूमिकाएँ',
        en: '1. Core Administrative Roles of an Operating System',
      ),
      content: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम (OS) हार्डवेयर और उपयोगकर्ता के बीच एक संसाधन प्रबंधक (Resource Manager) के रूप में काम करता है। यह तय करता है कि किस प्रोग्राम को कितना CPU समय, कितनी RAM और कौन-सा हार्डवेयर डिवाइस मिलेगा। साथ ही यह सुरक्षा नीतियों, फाइल सिस्टम और त्रुटि हैंडलिंग की देखरेख करता है।',
        en: 'An operating system acts as a resource manager bridging hardware and users. It allocates CPU cycles, RAM, and peripheral devices fairly among running programs while enforcing security policies, maintaining the file system, and handling runtime errors.',
        simpleHi: 'Operating System (OS) को एक बड़े दफ़्तर का समझदार मैनेजर मान लीजिए। आपके पास एक ही CPU, थोड़ी RAM और कुछ हार्डवेयर हैं, लेकिन एक साथ Chrome, Word, गाने और एंटीवायरस सब काम करना चाहते हैं। OS सबको बारी-बारी से सही समय और जगह बाँटता है ताकि कोई आपस में टकराए नहीं, फाइलें सही जगह सेव रहें और कोई बिना इजाज़त सिस्टम की सेटिंग न बिगाड़े।',
        simpleEn: 'Think of the Operating System as a calm office manager running the show behind the scenes. You have one CPU, limited RAM, and a handful of devices—yet browsers, Word, music, and updates all demand attention at once. The OS decides who gets how much CPU time and memory, keeps files neatly organized, enforces security rules, and steps in cleanly when an app hits an error.',
      ),
      keyPoints: [
        BilingualText(hi: 'Process Management: प्रोग्राम निष्पादन, मल्टीटास्किंग और शेड्यूलिंग।', en: 'Process Management: execution, multitasking, and CPU scheduling.'),
        BilingualText(hi: 'Memory Management: RAM आवंटन व वर्चुअल मेमोरी (Paging) नियंत्रण।', en: 'Memory Management: RAM allocation and virtual memory paging.'),
        BilingualText(hi: 'File & Disk Management: NTFS/FAT32 फाइल सिस्टम व एक्सेस कंट्रोल।', en: 'File & Disk Management: NTFS/FAT32 organization and permissions.'),
        BilingualText(hi: 'Security & User Management: लॉगिन प्रमाणीकरण और अधिकार सीमा।', en: 'Security & User Management: authentication and privilege enforcement.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n2',
      tag: BilingualText(hi: 'Control Panel', en: 'Control Panel'),
      heading: BilingualText(
        hi: '2. Control Panel और Windows Settings का प्रबंधन',
        en: '2. Control Panel & Windows Settings Management',
      ),
      content: BilingualText(
        hi: 'Control Panel Windows का पारंपरिक केंद्रीय प्रबंधन केंद्र है जहाँ हार्डवेयर, प्रोग्राम इंस्टॉलेशन, नेटवर्क सेटिंग्स, पावर विकल्प और क्षेत्रीय भाषा जैसी सेटिंग्स मिलती हैं। आधुनिक Windows 10/11 में नया Settings ऐप (Win + I) अधिकांश दैनिक नियंत्रण प्रदान करता है, जबकि गहन प्रशासनिक विकल्प अभी भी Control Panel व Administrative Tools में रहते हैं।',
        en: 'Control Panel is Windows\' classic configuration hub housing applets for hardware, software installation, networking, power plans, and regional settings. In Windows 10/11, the modern Settings app (Win + I) handles everyday options, while deeper legacy configuration remains in Control Panel and Administrative Tools.',
        simpleHi: 'Windows 10 और 11 में सेटिंग्स बदलने के दो रास्ते होते हैं। रोज़ के आसान काम—जैसे वाई-फाई जोड़ना, थीम बदलना या स्क्रीन की ब्राइटनेस—आप नए Settings ऐप (Win + I) से झटपट कर सकते हैं। लेकिन जब प्रोग्राम हटाना हो, पावर प्लान ठीक करना हो या पुरानी गहराई वाली नेटवर्क व हार्डवेयर सेटिंग देखनी हो, तब आज भी पुराना भरोसेमंद Control Panel सबसे काम आता है।',
        simpleEn: 'In Windows 10 and 11, you effectively have two toolboxes for tuning your PC. The modern Settings app (Win + I) is clean and great for everyday tweaks like Wi-Fi, Bluetooth, and display options. Whenever you need deeper classic controls—like detailed power plans, legacy network adapters, or uninstalling older desktop apps—the trusty Control Panel is still where pros go.',
      ),
      keyPoints: [
        BilingualText(hi: 'Programs and Features (`appwiz.cpl`): सॉफ्टवेयर अनइंस्टॉल या रिपेयर करने के लिए।', en: 'Programs and Features (`appwiz.cpl`): uninstall or repair installed software.'),
        BilingualText(hi: 'System (`sysdm.cpl`): कंप्यूटर नाम, वर्कग्रुप और एनवायरनमेंट वेरिएबल्स।', en: 'System (`sysdm.cpl`): computer name, workgroup, and environment variables.'),
        BilingualText(hi: 'Network Connections (`ncpa.cpl`): LAN, Wi-Fi व IPv4/DNS कॉन्फ़िगरेशन।', en: 'Network Connections (`ncpa.cpl`): manage adapters and IPv4/DNS settings.'),
        BilingualText(hi: 'Windows Firewall (`firewall.cpl`): आने-जाने वाले नेटवर्क ट्रैफिक की सुरक्षा।', en: 'Windows Firewall (`firewall.cpl`): filter inbound and outbound network traffic.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n3',
      tag: BilingualText(hi: 'Task Manager', en: 'Task Manager'),
      heading: BilingualText(
        hi: '3. Task Manager द्वारा प्रदर्शन व प्रोसेस नियंत्रण',
        en: '3. Performance & Process Monitoring with Task Manager',
      ),
      content: BilingualText(
        hi: 'Task Manager (Ctrl + Shift + Esc) किसी भी समय सिस्टम में चल रहे ऐप्स, बैकग्राउंड प्रोसेस और हार्डवेयर उपयोग (CPU, RAM, Disk, Network, GPU) का रीयल-टाइम दृश्य देता है। यदि कोई प्रोग्राम हैंग (Not Responding) हो जाए, तो Task Manager से सुरक्षित रूप से उसे बंद (End Task) किया जा सकता है।',
        en: 'Task Manager (Ctrl + Shift + Esc) provides a live view of active applications, background processes, and hardware utilization across CPU, RAM, Disk, Network, and GPU. When an application freezes ("Not Responding"), administrators use Task Manager to terminate it cleanly.',
        simpleHi: 'जब कंप्यूटर अचानक धीमा हो जाए या कोई सॉफ्टवेयर "Not Responding" कहकर अटक जाए, तो पावर बटन दबाने से पहले हमेशा Task Manager (Ctrl + Shift + Esc) खोलिए! यह कंप्यूटर के डैशबोर्ड जैसा है—तुरंत दिख जाता है कि कौन-सा ऐप आपकी पूरी CPU या RAM खा रहा है। बस उसे सेलेक्ट करके End Task कीजिए, बाकी काम सुरक्षित रहता है और पूरा PC रीस्टार्ट करने की नौबत नहीं आती।',
        simpleEn: 'Next time your PC slows to a crawl or an app freezes with "Not Responding," resist hitting the power button—press Ctrl + Shift + Esc to open Task Manager! It acts like a live health monitor showing exactly which app is hogging your CPU, RAM, Disk, or Network. Select the culprit, click End Task, and save yourself a full reboot.',
      ),
      keyPoints: [
        BilingualText(hi: 'Processes टैब: किस ऐप ने कितनी CPU/RAM ली है, देखें और End Task करें।', en: 'Processes tab: inspect resource usage per app and end unresponsive tasks.'),
        BilingualText(hi: 'Performance टैब: कोर उपयोग, अपटाइम और RAM स्लॉट्स की ग्राफिकल निगरानी।', en: 'Performance tab: real-time graphs, uptime, and memory hardware stats.'),
        BilingualText(hi: 'Startup टैब: बूट समय तेज करने हेतु अनावश्यक स्टार्टअप प्रोग्राम बंद करें।', en: 'Startup tab: disable unnecessary auto-start apps to speed up boot time.'),
        BilingualText(hi: 'Services टैब: बैकग्राउंड Windows सर्विसेज को Start/Stop/Restart करें।', en: 'Services tab: start, stop, or restart background Windows services.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n4',
      tag: BilingualText(hi: 'यूज़र अकाउंट्स', en: 'User Accounts'),
      heading: BilingualText(
        hi: '4. User Accounts, Groups और Least Privilege सिद्धांत',
        en: '4. User Accounts, Groups & Least Privilege',
      ),
      content: BilingualText(
        hi: 'एक कंप्यूटर पर कई उपयोगकर्ता सुरक्षित ढंग से काम कर सकें, इसके लिए Windows में अलग-अलग User Accounts बनाए जाते हैं। प्रत्येक अकाउंट का अपना Desktop, Documents, Downloads और निजी सेटिंग्स प्रोफाइल होता है। सुरक्षा का स्वर्णिम नियम है: दैनिक कार्य के लिए Standard यूज़र का उपयोग करें और सिस्टम बदलाव हेतु ही Administrator अधिकार अपनाएँ।',
        en: 'User accounts let multiple people share one PC securely, each with an isolated profile containing private Desktop, Documents, and settings. Under the Principle of Least Privilege, everyday work should use a Standard account while reserving Administrator privileges strictly for system configuration and software installation.',
        simpleHi: 'अगर घर या ऑफिस में एक ही कंप्यूटर कई लोग चलाते हैं, तो सबका अलग-अलग User Account बनाना समझदारी है—सबको अपना निजी Desktop और Documents मिलता है ताकि किसी की फाइल कोई गलती से न डिलीट करे। एक सुनहरा सुरक्षा नियम (Least Privilege) भी याद रखिए: रोज़ के काम के लिए Standard अकाउंट काफी है। Administrator वाला बड़ा अधिकार सिर्फ तभी इस्तेमाल करें जब कोई नया सॉफ्टवेयर डालना या बड़ी सेटिंग बदलनी हो—इससे वायरस भी आसानी से नुकसान नहीं पहुँचा पाता।',
        simpleEn: 'When multiple people share one computer, separate User Accounts give everyone their own private Desktop, Downloads, and settings—no accidental deletions! Follow the golden rule called Least Privilege: use a Standard account for everyday browsing and typing, and save the powerful Administrator account only for installing software or changing system settings. That way, even a sneaky virus cannot freely mess with your whole PC.',
      ),
      keyPoints: [
        BilingualText(hi: 'Administrator Account: पूर्ण नियंत्रण—सॉफ्टवेयर इंस्टॉल, यूज़र बनाना और सुरक्षा नीति बदलना।', en: 'Administrator Account: full control over software installs, users, and security settings.'),
        BilingualText(hi: 'Standard Account: सामान्य ऐप चलाना और निजी फाइलें प्रबंधित करना; सिस्टम फाइलें सुरक्षित।', en: 'Standard Account: runs installed apps and manages personal files; cannot alter system settings.'),
        BilingualText(hi: 'UAC (User Account Control): कोई ऐप प्रशासनिक बदलाव करने से पहले अनुमति पूछता है।', en: 'UAC (User Account Control): prompts for confirmation before elevated system changes.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n5',
      tag: BilingualText(hi: 'डिस्क व फाइल सिस्टम', en: 'Disk & FS'),
      heading: BilingualText(
        hi: '5. Disk Management, Partitions और NTFS बनाम FAT32',
        en: '5. Disk Management, Partitions & NTFS vs FAT32',
      ),
      content: BilingualText(
        hi: 'Disk Management (`diskmgmt.msc`) हार्ड डिस्क या SSD को अलग-अलग ड्राइव (C:, D:, E:) में विभाजित (Partition), फॉर्मेट और ड्राइव लेटर बदलने का काम करता है। Windows का मुख्य फाइल सिस्टम NTFS (New Technology File System) है जो फ़ाइल परमिशन, एन्क्रिप्शन, कम्प्रेशन और बड़ी फाइलों को सपोर्ट करता है।',
        en: 'Disk Management (`diskmgmt.msc`) enables administrators to create, shrink, extend, format partitions, and assign drive letters (C:, D:, E:). Windows primarily relies on NTFS (New Technology File System), which supports file-level permissions, journaling, encryption, compression, and very large files.',
        simpleHi: 'एक बड़ी हार्ड डिस्क या SSD को एक ही कमरे की तरह छोड़ने के बजाय हम उसे C:, D:, E: जैसे अलग कमरों (Partitions) में बाँट देते हैं—ताकि Windows की फाइलें C: में रहें और आपका निजी डेटा D: में सुरक्षित रहे! यह काम Disk Management (`diskmgmt.msc`) करता है। रही बात NTFS बनाम FAT32 की: Windows की ड्राइव्स NTFS पर चलती हैं क्योंकि इसमें सुरक्षा परमिशन, बड़ी फाइलें (4 GB से ऊपर!) और डेटा रिकवरी सब मिलता है, जबकि पुराना FAT32 सिर्फ छोटी पेन ड्राइव के लिए ठीक है जहाँ हर डिवाइस उसे पढ़ सके।',
        simpleEn: 'Instead of leaving your entire SSD as one giant room, Disk Management (`diskmgmt.msc`) lets you put up neat partitions—like C: for Windows and D: for your personal files—and even rename drive letters or format drives. Windows uses NTFS under the hood because it handles huge files, folder permissions, encryption, and crash recovery. Older FAT32 still pops up on small USB drives for compatibility, but it cannot even hold a single file larger than 4 GB.',
      ),
      keyPoints: [
        BilingualText(hi: 'FAT32 में अधिकतम एकल फाइल आकार 4 GB से कम होना आवश्यक है।', en: 'FAT32 limits individual file sizes to a maximum of just under 4 GB.'),
        BilingualText(hi: 'NTFS में फाइल सुरक्षा (ACL), जर्नलिंग रिकवरी और टेराबाइट-स्तरीय फाइल समर्थन मिलता है।', en: 'NTFS adds Access Control Lists (ACLs), journaling recovery, and multi-terabyte file support.'),
        BilingualText(hi: 'exFAT बड़े USB पेनड्राइव और क्रॉस-प्लेटफ़ॉर्म (Windows/macOS) उपयोग हेतु उत्तम है।', en: 'exFAT is ideal for large removable USB drives shared across Windows and macOS.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n6',
      tag: BilingualText(hi: 'डिवाइस व सर्विसेज', en: 'Drivers & Services'),
      heading: BilingualText(
        hi: '6. Device Manager, Drivers और Windows Services',
        en: '6. Device Manager, Drivers & Windows Services',
      ),
      content: BilingualText(
        hi: 'Device Manager (`devmgmt.msc`) कंप्यूटर से जुड़े सभी हार्डवेयर (डिस्प्ले, ऑडियो, नेटवर्क, USB, प्रिंटर) की स्थिति दिखाता है। किसी डिवाइस के सामने पीला त्रिकोण ड्राइवर त्रुटि या अनुपलब्धता दर्शाता है। Services (`services.msc`) बैकग्राउंड प्रोग्रामों को नियंत्रित करता है जैसे Print Spooler या Windows Update।',
        en: 'Device Manager (`devmgmt.msc`) displays all connected hardware components such as display adapters, audio, network cards, USB controllers, and printers. A yellow warning icon signals a missing or malfunctioning driver. Services (`services.msc`) manages persistent background processes like Print Spooler and Windows Update.',
        simpleHi: 'आवाज़ नहीं आ रही या वाई-फाई गायब हो गया? तुरंत Device Manager (`devmgmt.msc`) खोलकर देखिए। अगर किसी हार्डवेयर के आगे पीला त्रिकोण दिखे, तो समझ जाइए कि उसका Driver (जो Windows को हार्डवेयर से बात करना सिखाता है) गायब है या खराब हो गया है—यहीं से आप उसे Update या Reinstall कर सकते हैं। वहीं Services (`services.msc`) उन चुपचाप पीछे चलने वाले प्रोग्रामों की लिस्ट है, जैसे Print Spooler—प्रिंट अटक जाए तो बस इस सर्विस को Restart कर दीजिए!',
        simpleEn: 'No sound, blurry screen, or dead Wi-Fi? Open Device Manager (`devmgmt.msc`) first. Every piece of hardware is listed there, and a tiny yellow warning triangle instantly flags a missing or broken driver—the translator Windows needs to talk to that part. Next door is Services (`services.msc`), which manages quiet background helpers like Print Spooler. When print jobs get stuck, restarting that single service often fixes it in seconds.',
      ),
      keyPoints: [
        BilingualText(hi: 'Driver Rollback: अपडेट के बाद हार्डवेयर खराब होने पर पिछला स्थिर ड्राइवर लौटाता है।', en: 'Driver Rollback: reverts a faulty driver update back to the previous working version.'),
        BilingualText(hi: 'Print Spooler सर्विस बंद होने पर प्रिंटिंग कार्य रुक जाता है।', en: 'Stopping the Print Spooler service halts all local printing jobs.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n7',
      tag: BilingualText(hi: 'CMD परिचय', en: 'CMD Basics'),
      heading: BilingualText(
        hi: '7. Command Prompt (CLI) और GUI में अंतर',
        en: '7. Command Prompt (CLI) vs Graphical User Interface (GUI)',
      ),
      content: BilingualText(
        hi: 'CLI (Command Line Interface) में उपयोगकर्ता माउस क्लिक करने के बजाय टेक्स्ट कमांड टाइप करके OS को सीधे निर्देश देता है। Windows में `cmd.exe` (Command Prompt) और आधुनिक `PowerShell` दो प्रमुख शेल हैं। प्रशासनिक कार्यों को तेज़ करने और बैच फाइल (.bat) से ऑटोमेट करने के लिए CLI अनिवार्य है।',
        en: 'In a CLI (Command Line Interface), users issue text commands instead of clicking menus and icons. Windows provides `cmd.exe` (Command Prompt) and the newer `PowerShell`. CLI excels at bulk operations, remote administration, troubleshooting, and automation via batch scripts (.bat).',
        simpleHi: 'GUI (माउस से आइकन क्लिक करना) सीखने में आसान है, लेकिन CLI (Command Prompt में लिखकर आदेश देना) सुपर-फास्ट होता है! जैसे एक रेस्टोरेंट में फोटो वाला मेन्यू देखकर एक-एक चीज़ चुनने के बजाय सीधे वेटर को पूरा ऑर्डर बोल देना। Windows में इसके लिए पुराना लोकप्रिय `cmd.exe` और ज्यादा एडवांस `PowerShell` मिलते हैं। एक बार चार-पाँच कमांड याद हो गए, तो आप दोहराए जाने वाले काम `.bat` फाइल बनाकर अपने आप भी करवा सकेंगे।',
        simpleEn: 'Clicking buttons in a GUI feels friendly, but typing directly in a CLI (Command Line Interface) feels like having superpowers for bulky tasks. Think of GUI as tapping through pictures on a menu, while CLI is telling the kitchen exactly what you want in one crisp line. Windows gives you classic Command Prompt (`cmd.exe`) and the more advanced `PowerShell`. Even better, you can stack commands inside a `.bat` file to automate boring chores.',
      ),
      advantages: [
        BilingualText(hi: 'कम मेमोरी व CPU उपयोग, अत्यधिक तेज़ निष्पादन।', en: 'Minimal resource overhead and rapid command execution.'),
        BilingualText(hi: 'बैच स्क्रिप्ट (.bat) द्वारा दोहराए जाने वाले कार्यों का ऑटोमेशन संभव।', en: 'Enables automating repetitive workflows with batch scripts (.bat).'),
      ],
      disadvantages: [
        BilingualText(hi: 'कमांड नाम और सिंटैक्स/स्विच याद रखने की आवश्यकता होती है।', en: 'Requires memorizing command names, flags, and syntax.'),
        BilingualText(hi: 'गलत डिलीट/फॉर्मेट कमांड बिना रीसायकल बिन के स्थायी डेटा हानि कर सकता है।', en: 'Mistyped delete or format commands bypass the Recycle Bin and cause permanent loss.'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n8',
      tag: BilingualText(hi: 'नेविगेशन कमांड', en: 'CMD Navigation'),
      heading: BilingualText(
        hi: '8. डायरेक्टरी नेविगेशन और प्रबंधन कमांड्स',
        en: '8. Directory Navigation & Management Commands',
      ),
      content: BilingualText(
        hi: 'CMD खोलते समय आप जिस फोल्डर में होते हैं उसे Current Working Directory कहते हैं। इन मूलभूत कमांड्स से आप पूरे ड्राइव में घूम सकते हैं, नए फोल्डर बना सकते हैं और सामग्री देख सकते हैं। किसी कमांड की सहायता के लिए उसके आगे `/?` जोड़ें (जैसे `dir /?`)।',
        en: 'When CMD opens, you start inside the Current Working Directory. These core commands navigate drives, inspect contents, create folders, and remove directories. Append `/?` to any command (for example `dir /?`) to inspect its built-in syntax help.',
        simpleHi: 'CMD खुलते ही जो रास्ता स्क्रीन पर लिखा दिखता है (जैसे `C:\\Users\\Raj>`), वह बस यह बताता है कि आप अभी किस फोल्डर के अंदर खड़े हैं। यहाँ माउस की जगह चार-पाँच छोटे शब्द आपको पूरा घूमने देते हैं: `dir` से देखो अंदर क्या है, `cd` से दूसरे फोल्डर में जाओ, `md` से नया फोल्डर बनाओ, और `rd` से खाली फोल्डर हटाओ। और अगर किसी कमांड का स्विच या flag भूल जाओ, तो घबराना मत—बस उसके आगे `/?` लगाकर एंटर दबाओ (जैसे `dir /?`), CMD खुद अपनी पूरी गाइड दिखा देता है!',
        simpleEn: 'When CMD opens, the path shown on the prompt tells you which folder you are currently standing in—your Current Working Directory. From there, a handful of tiny commands let you walk around: `dir` peeks inside, `cd` steps into another folder, `md` creates a folder, and `rd` removes one. Ever forget a command\'s flags (switches like `/s` or `/p`)? Just tack on `/?` (for example `dir /?`) and CMD prints its own built-in cheat sheet!',
      ),
      codeSnippet: '''C:\\> D:                 (Switch to D: drive)
D:\\> cd DCA_Lab         (Change directory into DCA_Lab)
D:\\DCA_Lab> cd ..       (Move one level up to parent folder)
D:\\DCA_Lab> dir /a /p   (List all files including hidden, page-wise)
D:\\DCA_Lab> mkdir Notes (Create a new folder named Notes)
D:\\DCA_Lab> rmdir Notes (Remove an empty folder)
D:\\DCA_Lab> tree /f     (Show folder hierarchy with files)
D:\\DCA_Lab> cls         (Clear the CMD screen)''',
    ),
    NoteSection(
      id: 'dca_2_n9',
      tag: BilingualText(hi: 'फाइल कमांड्स', en: 'File Commands'),
      heading: BilingualText(
        hi: '9. फाइल कॉपी, मूव, रीनेम, डिलीट व एट्रिब्यूट कमांड्स',
        en: '9. File Copy, Move, Rename, Delete & Attribute Commands',
      ),
      content: BilingualText(
        hi: 'CMD से सैकड़ों फाइलों को वाइल्डकार्ड (`*` और `?`) की मदद से एक ही कमांड में प्रबंधित किया जा सकता है। उदाहरण के लिए `*.pdf` का अर्थ सभी PDF फाइलें होता है। ध्यान रहे कि `del` कमांड फाइलों को Recycle Bin में भेजे बिना सीधे हटाता है।',
        en: 'Using wildcards (`*` for any string and `?` for any single character), CMD manages hundreds of files in one command—for example, `*.pdf` matches every PDF file. Note that `del` permanently removes files without sending them to the Recycle Bin.',
        simpleHi: 'मान लीजिए एक फोल्डर में 300 फोटो और PDF मिली हुई हैं और आपको सिर्फ PDF कॉपी करनी हैं। माउस से एक-एक चुनने के बजाय CMD में सिर्फ `*.pdf` लिखिए—यहाँ `*` का मतलब "कुछ भी कितने भी अक्षर" है (और `?` का मतलब ठीक एक अक्षर)! `copy`, `move`, `ren` और `attrib` से पूरा ढेर एक सेकंड में सेट हो जाता है। बस एक बड़ी सावधानी रखिए: CMD वाला `del` कमांड फाइल को Recycle Bin में नहीं भेजता, वह उसे सीधे हमेशा के लिए उड़ा देता है!',
        simpleEn: 'Imagine a messy folder stuffed with 300 mixed files and you only want the PDFs. Instead of clicking endlessly, CMD wildcards do the heavy lifting: `*` stands for any number of characters (so `*.pdf` grabs every PDF), and `?` matches exactly one character. Commands like `copy`, `move`, `ren`, and `attrib` handle whole batches in a blink. Just be careful with `del`—it skips the Recycle Bin and wipes files permanently!',
      ),
      codeSnippet: '''copy report.txt D:\\Backup\\        (Copy single file)
xcopy D:\\Work E:\\Backup /s /e     (Copy folders & subfolders)
move *.docx D:\\Docs\\              (Move all Word files)
ren oldname.txt newname.txt       (Rename a file)
del temp*.tmp                     (Permanently delete matching files)
type notes.txt                    (Display text file content)
attrib +h +r secret.txt           (Set Hidden and Read-only attributes)''',
    ),
    NoteSection(
      id: 'dca_2_n10',
      tag: BilingualText(hi: 'सिस्टम व नेटवर्क', en: 'Diagnostics'),
      heading: BilingualText(
        hi: '10. सिस्टम जानकारी व नेटवर्क ट्रबलशूटिंग कमांड्स',
        en: '10. System Info & Network Troubleshooting Commands',
      ),
      content: BilingualText(
        hi: 'इंटरनेट कनेक्टिविटी या सिस्टम त्रुटि जाँचने के लिए CMD में अंतर्निर्मित डायग्नोस्टिक कमांड्स मिलते हैं। ये किसी भी कंप्यूटर टेक्नीशियन के सबसे अधिक उपयोग होने वाले उपकरण हैं।',
        en: 'CMD includes powerful built-in utilities for diagnosing network connectivity, inspecting hardware/OS configuration, and repairing corrupted system files.',
        simpleHi: 'हर अच्छे कंप्यूटर टेक्नीशियन की जेब में ये जादुई CMD औज़ार ज़रूर रहते हैं! इंटरनेट न चले तो `ipconfig` से अपना पता (IP address) देखिए और `ping` से चेक कीजिए कि सामने वाला सर्वर जवाब दे रहा है या नहीं। Windows में अजीब दिक्कत आने लगे तो `sfc /scannow` खुद टूटी हुई सिस्टम फाइलें ढूँढकर मरम्मत कर देता है। और `systeminfo` एक सेकंड में पूरे PC की कुंडली सामने रख देता है।',
        simpleEn: 'Every IT technician relies on these built-in CMD diagnostic tools. When Wi-Fi acts up, `ipconfig` shows your network address and `ping` checks if you can actually reach another server. If Windows itself starts glitching, `sfc /scannow` scans and repairs corrupted system files automatically. And `systeminfo` gives you a full hardware and OS snapshot without hunting through menus.',
      ),
      keyPoints: [
        BilingualText(hi: '`ipconfig /all`: IP एड्रेस, सबनेट मास्क, डिफ़ॉल्ट गेटवे, DNS और MAC एड्रेस दिखाता है।', en: '`ipconfig /all`: displays IP address, subnet mask, gateway, DNS, and MAC address.'),
        BilingualText(hi: '`ping google.com`: नेटवर्क पहुँच व पैकेट लेटेंसी जाँचता है।', en: '`ping google.com`: verifies reachability and round-trip latency.'),
        BilingualText(hi: '`tracert` / `netstat`: रूट पथ और सक्रिय नेटवर्क कनेक्शन/पोर्ट्स दिखाता है।', en: '`tracert` / `netstat`: traces packet hops and lists active TCP/UDP ports.'),
        BilingualText(hi: '`systeminfo`: OS संस्करण, BIOS, RAM व इंस्टॉल किए गए हॉटफ़िक्स दर्शाता है।', en: '`systeminfo`: reports OS build, BIOS, RAM, and installed updates.'),
        BilingualText(hi: '`tasklist` व `taskkill /im notepad.exe /f`: प्रोसेस देखने व जबरदस्ती बंद करने हेतु।', en: '`tasklist` and `taskkill /im notepad.exe /f`: list and force-close running processes.'),
        BilingualText(hi: '`sfc /scannow` व `chkdsk /f`: सिस्टम फाइल और डिस्क त्रुटियों की मरम्मत (Admin CMD)।', en: '`sfc /scannow` and `chkdsk /f`: repair system files and disk errors (Admin CMD).'),
      ],
    ),
    NoteSection(
      id: 'dca_2_n11',
      tag: BilingualText(hi: 'प्रैक्टिकल स्क्रिप्ट', en: 'Batch Files'),
      heading: BilingualText(
        hi: '11. पाइपिंग, आउटपुट रीडायरेक्शन और बैच फाइल (.bat)',
        en: '11. Piping, Redirection & Basic Batch Scripting (.bat)',
      ),
      content: BilingualText(
        hi: 'CMD में `>` ऑपरेटर किसी कमांड के आउटपुट को नई टेक्स्ट फाइल में सहेजता है, जबकि `>>` पुरानी फाइल के अंत में जोड़ता है। `|` (Pipe) एक कमांड के आउटपुट को दूसरे कमांड का इनपुट बनाता है। एकाधिक CMD कमांड्स को `.bat` फाइल में सहेजकर डबल-क्लिक से ऑटोमेट चलाया जा सकता है।',
        en: 'The `>` operator redirects command output into a file (overwriting it), while `>>` appends to an existing file. The pipe `|` feeds one command\'s output directly into another. Saving sequences of commands in a `.bat` file creates a runnable automation script.',
        simpleHi: 'तीनों निशानों को पानी की पाइपलाइन जैसा समझिए! `>` स्क्रीन पर दिखने वाला रिज़ल्ट सीधे एक फाइल में सेव कर देता है (पुरानी फाइल हो तो उसे मिटाकर नया लिख देता है)। `>>` बड़ा शरीफ है—पुरानी बात मिटाए बिना उसके नीचे नई लाइन जोड़ देता है। और `|` (Pipe) एक कमांड का जवाब उठाकर तुरंत दूसरे कमांड को दे देता है (जैसे `dir | find "pdf"`)। जब आप ऐसे कई कमांड एक नोटपैड फाइल में लिखकर `.bat` नाम से सेव कर देते हैं, तो डबल-क्लिक करते ही सारा काम अपने आप चल पड़ता है!',
        simpleEn: 'Think of these three symbols as simple plumbing for text output. A single `>` redirects a command\'s output straight into a file (overwriting whatever was there), while double `>>` politely adds it to the bottom without erasing old lines. The pipe `|` feeds the output of one command right into the next—handy for filtering results like `dir | find "pdf"`. Save a routine list of commands in a `.bat` file and one double-click runs the whole job automatically.',
      ),
      codeSnippet: '''@echo off
title Daily Backup Check
ipconfig /all > D:\\backup_net.txt
dir D:\\Docs /b >> D:\\backup_net.txt
echo Backup Report Saved Successfully!
pause''',
    ),
    NoteSection(
      id: 'dca_2_n12',
      tag: BilingualText(hi: 'मेंटेनेंस', en: 'Maintenance'),
      heading: BilingualText(
        hi: '12. सिस्टम रखरखाव, बैकअप और System Restore',
        en: '12. System Maintenance, Backup & System Restore',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर को सुरक्षित व तेज़ रखने के लिए नियमित रखरखाव आवश्यक है। Disk Cleanup (`cleanmgr`) अस्थायी फाइलें हटाता है, Defragment/Optimize Drives (`dfrgui`) HDD को व्यवस्थित और SSD को TRIM करता है। System Restore किसी खराब अपडेट या ड्राइवर से पहले के सुरक्षित रिस्टोर पॉइंट पर सिस्टम को वापस लौटाता है—व्यक्तिगत फाइलें बिना हटाए।',
        en: 'Routine maintenance keeps Windows reliable and responsive. Disk Cleanup (`cleanmgr`) removes temporary junk, Optimize Drives (`dfrgui`) defragments HDDs and TRIMs SSDs, and System Restore rolls system files and registry settings back to an earlier healthy restore point without deleting personal documents.',
        simpleHi: 'जैसे बाइक या कार की टाइम पर सर्विसिंग ज़रूरी है, वैसे ही कंप्यूटर को भी थोड़ी देखभाल चाहिए। `cleanmgr` (Disk Cleanup) पुरानी कचरा टेम्परेरी फाइलें साफ कर देता है। `dfrgui` पुरानी हार्ड डिस्क (HDD) की बिखरी फाइलें सलीके से जमाता है और SSD में तेज़ी बनाए रखने के लिए TRIM चलाता है (SSD को कभी Defragment नहीं किया जाता!)। और अगर किसी गलत अपडेट से Windows गड़बड़ हो जाए, तो System Restore बिल्कुल टाइम मशीन जैसा है—आपकी फोटो-फाइलें छुए बिना कंप्यूटर को वापस सही तारीख़ वाले हाल में ले आता है।',
        simpleEn: 'Just like servicing a bike keeps it smooth, Windows loves light maintenance. Disk Cleanup (`cleanmgr`) sweeps out temporary junk hogging space. Optimize Drives (`dfrgui`) neatly reorganizes scattered files on older HDDs while running safe TRIM upkeep on modern SSDs. And System Restore works like a tiny time machine—if a bad driver or update breaks Windows, it rewinds system settings back to a healthy day without touching your personal documents or photos.',
      ),
      keyPoints: [
        BilingualText(hi: '3-2-1 बैकअप नियम: 3 प्रतियाँ, 2 अलग मीडिया और 1 ऑफ-साइट/क्लाउड कॉपी।', en: '3-2-1 Backup Rule: 3 copies of data, on 2 different media, with 1 off-site/cloud copy.'),
        BilingualText(hi: 'SSD को कभी भी पारंपरिक डीफ्रैगमेंट नहीं करना चाहिए; Windows स्वयं TRIM चलाता है।', en: 'SSDs should be TRIMmed rather than traditionally defragmented; Windows handles this automatically.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'CLI (Command Line Interface)', en: 'CLI (Command Line Interface)'),
      definition: BilingualText(
        hi: 'टेक्स्ट कमांड टाइप करके ऑपरेटिंग सिस्टम संचालित करने का माध्यम, जैसे Windows CMD।',
        en: 'A text-based interface where users type commands to interact with the OS, such as Windows CMD.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'UAC (User Account Control)', en: 'UAC (User Account Control)'),
      definition: BilingualText(
        hi: 'Windows सुरक्षा सुविधा जो प्रशासनिक परिवर्तन होने से पहले उपयोगकर्ता की पुष्टि माँगती है।',
        en: 'A Windows security prompt asking for consent before permitting administrative changes.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डिवाइस ड्राइवर (Device Driver)', en: 'Device Driver'),
      definition: BilingualText(
        hi: 'विशेष सॉफ्टवेयर जो ऑपरेटिंग सिस्टम को किसी हार्डवेयर डिवाइस से संवाद करना सिखाता है।',
        en: 'Specialized software enabling the OS to communicate properly with a hardware device.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'NTFS', en: 'NTFS'),
      definition: BilingualText(
        hi: 'New Technology File System—Windows का मानक सुरक्षित व जर्नल्ड फाइल सिस्टम।',
        en: 'New Technology File System—Windows\' primary file system supporting permissions, journaling, and large files.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वाइल्डकार्ड (Wildcard)', en: 'Wildcard'),
      definition: BilingualText(
        hi: 'फ़ाइल नाम पैटर्न मिलान हेतु `*` (अनेक वर्ण) व `?` (एकल वर्ण) जैसे विशेष चिह्न।',
        en: 'Pattern symbols `*` (zero or more characters) and `?` (one character) used to match filenames in CLI.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'बैच फाइल (.bat)', en: 'Batch File (.bat)'),
      definition: BilingualText(
        hi: 'CMD कमांड्स की क्रमिक सूची वाली टेक्स्ट फाइल जिसे ऑटोमेशन हेतु चलाया जाता है।',
        en: 'A plain-text script containing sequential CMD commands executed automatically.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'System Restore Point', en: 'System Restore Point'),
      definition: BilingualText(
        hi: 'सिस्टम फाइलों व रजिस्ट्री का सुरक्षित स्नैपशॉट जिससे त्रुटि होने पर वापसी की जा सके।',
        en: 'A saved snapshot of system files and registry state used to recover from faulty updates or drivers.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'NTFS बनाम FAT32 फाइल सिस्टम',
        en: 'NTFS vs FAT32 File Systems',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'FAT32', en: 'FAT32'),
        BilingualText(hi: 'NTFS', en: 'NTFS'),
      ],
      rows: [
        [
          BilingualText(hi: 'अधिकतम एकल फाइल आकार', en: 'Max Single File Size'),
          BilingualText(hi: '4 GB से कम', en: 'Under 4 GB'),
          BilingualText(hi: 'अत्यधिक बड़ा (TB स्तर)', en: 'Very large (TB+ scale)'),
        ],
        [
          BilingualText(hi: 'फ़ाइल सुरक्षा / परमिशन', en: 'File Permissions (ACL)'),
          BilingualText(hi: 'उपलब्ध नहीं', en: 'Not supported'),
          BilingualText(hi: 'पूर्ण समर्थन', en: 'Fully supported'),
        ],
        [
          BilingualText(hi: 'एन्क्रिप्शन / कम्प्रेशन', en: 'Encryption / Compression'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'हाँ (EFS व Compression)', en: 'Yes (EFS & Compression)'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Primary Use'),
          BilingualText(hi: 'छोटी USB/पुराने डिवाइस', en: 'Small USB drives & legacy gear'),
          BilingualText(hi: 'Windows OS ड्राइव', en: 'Windows OS & internal drives'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Administrator बनाम Standard User Account',
        en: 'Administrator vs Standard User Account',
      ),
      headers: [
        BilingualText(hi: 'क्षमता', en: 'Capability'),
        BilingualText(hi: 'Administrator', en: 'Administrator'),
        BilingualText(hi: 'Standard User', en: 'Standard User'),
      ],
      rows: [
        [
          BilingualText(hi: 'सॉफ्टवेयर इंस्टॉल/अनइंस्टॉल', en: 'Install/Remove Software'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
          BilingualText(hi: 'नहीं (Admin पासवर्ड चाहिए)', en: 'No (requires Admin approval)'),
        ],
        [
          BilingualText(hi: 'अन्य यूज़र बनाना/हटाना', en: 'Create/Delete Users'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
          BilingualText(hi: 'नहीं', en: 'No'),
        ],
        [
          BilingualText(hi: 'मैलवेयर से जोखिम', en: 'Malware Risk'),
          BilingualText(hi: 'अधिक (पूर्ण सिस्टम पहुँच)', en: 'Higher (system-wide access)'),
          BilingualText(hi: 'कम (सीमित पहुँच)', en: 'Lower (limited blast radius)'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'OS स्तरीय संरचना (Layered View)',
        en: 'Operating System Layered Architecture',
      ),
      ascii: '''+----------------------------------------------------+
|        Applications (Word, Excel, Browser)         |
+----------------------------------------------------+
|      User Interfaces: GUI (Explorer) | CLI (CMD)   |
+----------------------------------------------------+
|  OS Kernel: Processes | Memory | Files | Security  |
+----------------------------------------------------+
|               Device Drivers / HAL                 |
+----------------------------------------------------+
|       Hardware (CPU, RAM, SSD/HDD, Network)        |
+----------------------------------------------------+''',
      caption: BilingualText(
        hi: 'उपयोगकर्ता व ऐप्स GUI या CLI द्वारा कर्नल से संवाद कर हार्डवेयर संसाधन प्राप्त करते हैं।',
        en: 'Users and apps interact through GUI or CLI shells with the kernel, which manages hardware via drivers.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Windows CMD डायरेक्टरी ट्री उदाहरण',
        en: 'Example Windows Directory Tree',
      ),
      ascii: '''D:\\
 +-- DCA_Course\\
      +-- Notes\\
      |    +-- ch01.txt
      |    +-- ch02.txt
      +-- Practicals\\
           +-- backup.bat''',
      caption: BilingualText(
        hi: '`tree /f` कमांड द्वारा प्रदर्शित पदानुक्रमित फाइल संरचना।',
        en: 'Hierarchical folder and file tree displayed by the `tree /f` command.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + Shift + Esc : Open Task Manager directly',
    'Win + R : Open Run dialog (cmd, control, diskmgmt.msc, devmgmt.msc, services.msc)',
    'Win + I : Open Windows Settings',
    'Win + X : Open Quick Link Admin Menu',
    'Win + L : Lock current user session immediately',
    'ipconfig /all : Show full TCP/IP network configuration',
    'sfc /scannow : Scan and repair protected Windows system files',
  ],
  summaryPoints: [
    BilingualText(hi: 'OS हार्डवेयर व उपयोगकर्ता के बीच संसाधन प्रबंधक और सुरक्षा गार्ड की भूमिका निभाता है।', en: 'The OS serves as both resource manager and security gatekeeper between hardware and users.'),
    BilingualText(hi: 'Control Panel व Settings से सिस्टम कॉन्फ़िगरेशन, जबकि Task Manager से लाइव प्रोसेस मॉनिटरिंग होती है।', en: 'Control Panel/Settings configure Windows, while Task Manager monitors and ends live processes.'),
    BilingualText(hi: 'सुरक्षा हेतु दैनिक उपयोग के लिए Standard अकाउंट और केवल प्रशासनिक कार्यों हेतु Administrator चुनें।', en: 'Follow least privilege: use Standard accounts daily and Administrator accounts only for system tasks.'),
    BilingualText(hi: 'NTFS फाइल सुरक्षा और बड़ी फाइलों को सपोर्ट करता है, जबकि FAT32 की सीमा 4 GB से कम है।', en: 'NTFS supports ACL permissions and huge files, whereas FAT32 caps individual files below 4 GB.'),
    BilingualText(hi: 'CMD के `dir`, `cd`, `mkdir`, `copy`, `xcopy`, `move`, `del` और `attrib` तेज़ फाइल प्रबंधन देते हैं।', en: 'CMD commands (`dir`, `cd`, `mkdir`, `copy`, `xcopy`, `move`, `del`, `attrib`) power rapid file management.'),
    BilingualText(hi: 'नेटवर्क जाँच हेतु `ipconfig`, `ping`, `tracert` तथा सिस्टम मरम्मत हेतु `sfc /scannow` और `chkdsk` अनिवार्य हैं।', en: 'Use `ipconfig`, `ping`, and `tracert` for network checks, and `sfc /scannow` / `chkdsk` for repairs.'),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_2_p1',
      title: BilingualText(
        hi: 'प्रैक्टिकल 1: CMD से फोल्डर संरचना, फाइल निर्माण व नेटवर्क रिपोर्ट',
        en: 'Practical 1: Directory Tree Creation & Network Report via CMD',
      ),
      objective: BilingualText(
        hi: 'Command Prompt का उपयोग करके मल्टी-लेवल फोल्डर बनाना, टेक्स्ट फाइल सहेजना, कॉपी/रीनेम करना और सिस्टम नेटवर्क रिपोर्ट एक्सपोर्ट करना।',
        en: 'Use Command Prompt to build nested folders, copy/rename files, apply attributes, and export a network diagnostic report.',
      ),
      toolName: 'Windows Command Prompt (cmd.exe)',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'Win + R दबाएँ, `cmd` टाइप करें और Enter दबाएँ।', en: 'Press Win + R, type `cmd`, and press Enter.'),
        BilingualText(hi: 'डेस्कटॉप या D: ड्राइव में जाएँ और `mkdir DCA_Admin\\Notes DCA_Admin\\Backup` चलाएँ।', en: 'Navigate to D: or Desktop and run `mkdir DCA_Admin\\Notes DCA_Admin\\Backup`.'),
        BilingualText(hi: '`cd DCA_Admin\\Notes` करें और `ipconfig /all > net_report.txt` से नेटवर्क जानकारी फाइल में सहेजें।', en: 'Run `cd DCA_Admin\\Notes`, then execute `ipconfig /all > net_report.txt` to save network settings.'),
        BilingualText(hi: '`copy net_report.txt ..\\Backup\\net_backup.txt` चलाकर बैकअप प्रति बनाएँ।', en: 'Run `copy net_report.txt ..\\Backup\\net_backup.txt` to create a backup copy.'),
        BilingualText(hi: '`attrib +r ..\\Backup\\net_backup.txt` लगाकर बैकअप को Read-Only सुरक्षित करें।', en: 'Run `attrib +r ..\\Backup\\net_backup.txt` to mark the backup file read-only.'),
        BilingualText(hi: '`cd ..` फिर `tree /f` चलाकर संपूर्ण संरचना स्क्रीन पर सत्यापित करें।', en: 'Return with `cd ..` and run `tree /f` to verify the complete folder structure.'),
      ],
      expectedOutput: BilingualText(
        hi: 'DCA_Admin के भीतर Notes और Backup फोल्डर में दोनों रिपोर्ट फाइलें दिखती हैं तथा net_backup.txt Read-Only मोड में होती है।',
        en: 'Both report files appear under DCA_Admin\\Notes and DCA_Admin\\Backup, with net_backup.txt flagged Read-Only.',
      ),
    ),
    PracticalTask(
      id: 'dca_2_p2',
      title: BilingualText(
        hi: 'प्रैक्टिकल 2: Task Manager व Startup ऑप्टिमाइजेशन लैब',
        en: 'Practical 2: Task Manager Diagnostics & Startup Optimization',
      ),
      objective: BilingualText(
        hi: 'सिस्टम के शीर्ष RAM/CPU उपभोक्ता ऐप्स पहचानना, एक Notepad प्रोसेस को `taskkill` से बंद करना और Startup प्रभाव का विश्लेषण करना।',
        en: 'Identify top CPU/RAM processes, terminate Notepad using `taskkill`, and evaluate Startup apps in Task Manager.',
      ),
      toolName: 'Task Manager + CMD',
      duration: '20 min',
      steps: [
        BilingualText(hi: 'Ctrl + Shift + Esc दबाकर Task Manager खोलें और Performance टैब में CPU कोर व कुल RAM नोट करें।', en: 'Open Task Manager (Ctrl + Shift + Esc) and record CPU cores and total RAM from the Performance tab.'),
        BilingualText(hi: 'Startup टैब खोलें और "High" प्रभाव वाले अनावश्यक प्रोग्रामों की सूची बनाएँ।', en: 'Open the Startup tab and list non-essential programs marked with High startup impact.'),
        BilingualText(hi: 'Win + R -> `notepad` से Notepad खोलें।', en: 'Launch Notepad using Win + R -> `notepad`.'),
        BilingualText(hi: 'CMD में `tasklist | findstr notepad` चलाकर इसका PID नोट करें।', en: 'In CMD, run `tasklist | findstr notepad` and note its Process ID (PID).'),
        BilingualText(hi: '`taskkill /im notepad.exe /f` चलाकर इसे बंद करें और सत्यापित करें कि Notepad बंद हो गया।', en: 'Execute `taskkill /im notepad.exe /f` and confirm Notepad closes immediately.'),
      ],
      expectedOutput: BilingualText(
        hi: 'प्रोसेस PID पहचाना जाता है और `taskkill` के बाद Notepad तुरंत बंद हो जाता है।',
        en: 'Notepad\'s PID is identified via `tasklist` and the process is cleanly terminated by `taskkill`.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि किसी ऑफिस PC में प्रिंट कार्य अटक जाए, तो Services कंसोल से आप उसे कैसे ठीक करेंगे?',
        en: 'If print jobs get stuck on an office PC, how would you resolve it using the Services console?',
      ),
      answer: BilingualText(
        hi: 'Win + R में `services.msc` चलाएँ, "Print Spooler" सेवा खोजें, राइट-क्लिक करके Restart चुनें (या Stop करके spool\\PRINTERS फोल्डर खाली करें और फिर Start करें)।',
        en: 'Open `services.msc` via Run, locate "Print Spooler", right-click and choose Restart (or Stop, clear queued files in `spool\\PRINTERS`, then Start again).',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'CMD में एक 6 GB की वीडियो फाइल कॉपी करने पर USB ड्राइव "file is too large" त्रुटि दे रहा है। कारण व हल बताइए।',
        en: 'Copying a 6 GB video to a USB drive fails with "file is too large". State the cause and fix.',
      ),
      answer: BilingualText(
        hi: 'USB ड्राइव FAT32 में फॉर्मेट है जिसकी अधिकतम फाइल सीमा 4 GB से कम होती है। डेटा बैकअप लेकर ड्राइव को NTFS या exFAT में फॉर्मेट करें।',
        en: 'The USB drive is formatted as FAT32, which caps individual files below 4 GB. Back up its contents and reformat the drive as NTFS or exFAT.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'आप CMD से यह कैसे जाँचेंगे कि किसी वेबसाइट तक आपका कंप्यूटर पहुँच पा रहा है या नहीं?',
        en: 'How can you verify from CMD whether your PC can reach a remote website?',
      ),
      answer: BilingualText(
        hi: '`ping example.com` कमांड चलाकर देखें कि Replies और 0% packet loss आ रहा है या नहीं; रूट जाँचने हेतु `tracert example.com` उपयोग करें।',
        en: 'Run `ping example.com` and check for valid replies with 0% packet loss; use `tracert example.com` to diagnose which hop fails.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'dca_2_q1',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Task Manager सीधे खोलने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut opens Task Manager directly?'),
      options: [
        BilingualText(hi: 'Ctrl + Alt + T', en: 'Ctrl + Alt + T'),
        BilingualText(hi: 'Ctrl + Shift + Esc', en: 'Ctrl + Shift + Esc'),
        BilingualText(hi: 'Win + M', en: 'Win + M'),
        BilingualText(hi: 'Alt + F4', en: 'Alt + F4'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Ctrl + Shift + Esc बिना किसी मध्यवर्ती स्क्रीन के सीधे Task Manager खोलता है।', en: 'Ctrl + Shift + Esc launches Task Manager immediately.'),
    ),
    ExamQuestion(
      id: 'dca_2_q2',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'FAT32 फाइल सिस्टम में एक एकल फाइल की अधिकतम आकार सीमा क्या होती है?', en: 'What is the maximum single-file size supported by FAT32?'),
      options: [
        BilingualText(hi: '2 GB', en: '2 GB'),
        BilingualText(hi: '4 GB से कम', en: 'Just under 4 GB'),
        BilingualText(hi: '16 GB', en: '16 GB'),
        BilingualText(hi: 'असीमित', en: 'Unlimited'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'FAT32 32-बिट आकार फील्ड के कारण 4 GB से बड़ी एकल फाइल संग्रहीत नहीं कर सकता।', en: 'FAT32 cannot store a single file larger than approximately 4 GB.'),
    ),
    ExamQuestion(
      id: 'dca_2_q3',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'CMD में स्क्रीन साफ करने के लिए कौन-सा कमांड उपयोग होता है?', en: 'Which CMD command clears the terminal screen?'),
      options: [
        BilingualText(hi: 'clear', en: 'clear'),
        BilingualText(hi: 'cls', en: 'cls'),
        BilingualText(hi: 'clean', en: 'clean'),
        BilingualText(hi: 'del', en: 'del'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Windows CMD में `cls` (Clear Screen) कमांड प्रयुक्त होता है।', en: '`cls` clears the Windows Command Prompt display.'),
    ),
    ExamQuestion(
      id: 'dca_2_q4',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Disk Management कंसोल खोलने का Run कमांड क्या है?', en: 'Which Run command launches Disk Management?'),
      options: [
        BilingualText(hi: 'devmgmt.msc', en: 'devmgmt.msc'),
        BilingualText(hi: 'diskmgmt.msc', en: 'diskmgmt.msc'),
        BilingualText(hi: 'services.msc', en: 'services.msc'),
        BilingualText(hi: 'appwiz.cpl', en: 'appwiz.cpl'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`diskmgmt.msc` सीधे Disk Management यूटिलिटी खोलता है।', en: '`diskmgmt.msc` opens the Windows Disk Management console.'),
    ),
    ExamQuestion(
      id: 'dca_2_q5',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'IP एड्रेस, गेटवे और DNS सर्वर विवरण देखने के लिए कौन-सा कमांड सबसे उपयुक्त है?', en: 'Which command displays full IP address, gateway, and DNS configuration?'),
      options: [
        BilingualText(hi: 'dir /a', en: 'dir /a'),
        BilingualText(hi: 'ipconfig /all', en: 'ipconfig /all'),
        BilingualText(hi: 'attrib', en: 'attrib'),
        BilingualText(hi: 'chkdsk', en: 'chkdsk'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`ipconfig /all` सभी नेटवर्क एडेप्टर की विस्तृत TCP/IP जानकारी दर्शाता है।', en: '`ipconfig /all` outputs detailed TCP/IP and MAC settings for every adapter.'),
    ),
    ExamQuestion(
      id: 'dca_2_q6',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Device Manager खोलने का सही Run कमांड है:', en: 'The Run command to open Device Manager is:'),
      options: [
        BilingualText(hi: 'devmgmt.msc', en: 'devmgmt.msc'),
        BilingualText(hi: 'control.exe', en: 'control.exe'),
        BilingualText(hi: 'cleanmgr', en: 'cleanmgr'),
        BilingualText(hi: 'ncpa.cpl', en: 'ncpa.cpl'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`devmgmt.msc` हार्डवेयर व ड्राइवर्स की सूची दिखाता है।', en: '`devmgmt.msc` launches Device Manager.'),
    ),
    ExamQuestion(
      id: 'dca_2_q7',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'CMD में `mkdir` कमांड का क्या कार्य है?', en: 'What does the `mkdir` command do in CMD?'),
      options: [
        BilingualText(hi: 'फाइल हटाना', en: 'Delete a file'),
        BilingualText(hi: 'नया फोल्डर (डायरेक्टरी) बनाना', en: 'Create a new directory'),
        BilingualText(hi: 'डायरेक्टरी बदलना', en: 'Change current directory'),
        BilingualText(hi: 'फाइल कॉपी करना', en: 'Copy a file'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`mkdir` (Make Directory) नया फोल्डर बनाता है।', en: '`mkdir` creates one or more new folders.'),
    ),
    ExamQuestion(
      id: 'dca_2_q8',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'प्रिंटिंग कतार प्रबंधित करने वाली Windows सेवा कौन-सी है?', en: 'Which Windows service manages print jobs?'),
      options: [
        BilingualText(hi: 'DHCP Client', en: 'DHCP Client'),
        BilingualText(hi: 'Print Spooler', en: 'Print Spooler'),
        BilingualText(hi: 'Windows Audio', en: 'Windows Audio'),
        BilingualText(hi: 'Task Scheduler', en: 'Task Scheduler'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Print Spooler प्रिंट कार्यों को कतारबद्ध कर प्रिंटर तक भेजता है।', en: 'Print Spooler queues and sends print jobs to installed printers.'),
    ),
    ExamQuestion(
      id: 'dca_2_q9',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'किसी CMD कमांड का आउटपुट पुरानी फाइल के अंत में जोड़ने हेतु किस चिह्न का उपयोग होता है?', en: 'Which redirection operator appends command output to an existing file?'),
      options: [
        BilingualText(hi: '>', en: '>'),
        BilingualText(hi: '>>', en: '>>'),
        BilingualText(hi: '<', en: '<'),
        BilingualText(hi: '&', en: '&'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`>>` मौजूदा कंटेंट मिटाए बिना अंत में नया आउटपुट जोड़ता है।', en: '`>>` appends output without overwriting existing contents.'),
    ),
    ExamQuestion(
      id: 'dca_2_q10',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'दैनिक कंप्यूटर उपयोग के लिए सुरक्षा की दृष्टि से कौन-सा अकाउंट सबसे अच्छा है?', en: 'Which account type is safest for everyday computing?'),
      options: [
        BilingualText(hi: 'Built-in Administrator', en: 'Built-in Administrator'),
        BilingualText(hi: 'Standard User', en: 'Standard User'),
        BilingualText(hi: 'Domain Admin', en: 'Domain Admin'),
        BilingualText(hi: 'SYSTEM Account', en: 'SYSTEM Account'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Standard यूज़र मैलवेयर या गलती से होने वाले सिस्टम बदलाव को रोकता है।', en: 'A Standard account limits unintended or malicious system-wide modifications.'),
    ),
    ExamQuestion(
      id: 'dca_2_q11',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'छतिग्रस्त Windows सिस्टम फाइलों को स्कैन व रिपेयर करने का कमांड क्या है?', en: 'Which command scans and repairs corrupted Windows system files?'),
      options: [
        BilingualText(hi: 'sfc /scannow', en: 'sfc /scannow'),
        BilingualText(hi: 'dir /s', en: 'dir /s'),
        BilingualText(hi: 'ping localhost', en: 'ping localhost'),
        BilingualText(hi: 'ren', en: 'ren'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'System File Checker (`sfc /scannow`) संरक्षित OS फाइलों की जाँच व मरम्मत करता है।', en: '`sfc /scannow` checks and restores corrupted protected OS files.'),
    ),
    ExamQuestion(
      id: 'dca_2_q12',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक फोल्डर से ऊपर (Parent Folder) जाने हेतु CMD में क्या टाइप करते हैं?', en: 'What command moves up one level to the parent folder in CMD?'),
      options: [
        BilingualText(hi: 'cd /', en: 'cd /'),
        BilingualText(hi: 'cd ..', en: 'cd ..'),
        BilingualText(hi: 'up', en: 'up'),
        BilingualText(hi: 'back', en: 'back'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`..` पैरेंट डायरेक्टरी को दर्शाता है।', en: 'Double dots (`..`) represent the parent directory.'),
    ),
    ExamQuestion(
      id: 'dca_2_q13',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Windows बैच स्क्रिप्ट फाइल का एक्सटेंशन क्या होता है?', en: 'What file extension identifies a Windows batch script?'),
      options: [
        BilingualText(hi: '.doc', en: '.doc'),
        BilingualText(hi: '.bat', en: '.bat'),
        BilingualText(hi: '.jpg', en: '.jpg'),
        BilingualText(hi: '.mp3', en: '.mp3'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`.bat` (या `.cmd`) बैच स्क्रिप्ट फाइलों के लिए उपयोग होते हैं।', en: 'Batch files use the `.bat` (or `.cmd`) extension.'),
    ),
    ExamQuestion(
      id: 'dca_2_q14',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सब-फोल्डर्स सहित संपूर्ण डायरेक्टरी कॉपी करने हेतु कौन-सा CMD कमांड श्रेष्ठ है?', en: 'Which CMD command copies folders including all subfolders and files?'),
      options: [
        BilingualText(hi: 'ren', en: 'ren'),
        BilingualText(hi: 'xcopy /s /e', en: 'xcopy /s /e'),
        BilingualText(hi: 'type', en: 'type'),
        BilingualText(hi: 'cls', en: 'cls'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`xcopy /s /e` खाली और गैर-खाली दोनों सब-डायरेक्टरी कॉपी करता है।', en: '`xcopy /s /e` copies both non-empty and empty subdirectories recursively.'),
    ),
    ExamQuestion(
      id: 'dca_2_q15',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Control Panel में सॉफ्टवेयर अनइंस्टॉल करने के लिए Run कमांड क्या है?', en: 'Which Run shortcut opens Programs and Features to uninstall software?'),
      options: [
        BilingualText(hi: 'appwiz.cpl', en: 'appwiz.cpl'),
        BilingualText(hi: 'firewall.cpl', en: 'firewall.cpl'),
        BilingualText(hi: 'desk.cpl', en: 'desk.cpl'),
        BilingualText(hi: 'timedate.cpl', en: 'timedate.cpl'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`appwiz.cpl` सीधे Programs and Features खोलता है।', en: '`appwiz.cpl` opens the Programs and Features applet.'),
    ),
    ExamQuestion(
      id: 'dca_2_q16',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'CMD में किसी फाइल को Hidden बनाने हेतु कौन-सा कमांड प्रयोग होता है?', en: 'Which command marks a file as hidden in Windows CMD?'),
      options: [
        BilingualText(hi: 'hide file.txt', en: 'hide file.txt'),
        BilingualText(hi: 'attrib +h file.txt', en: 'attrib +h file.txt'),
        BilingualText(hi: 'del +h file.txt', en: 'del +h file.txt'),
        BilingualText(hi: 'lock file.txt', en: 'lock file.txt'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`attrib +h` Hidden एट्रिब्यूट सक्रिय करता है।', en: '`attrib +h` sets the hidden attribute flag.'),
    ),
    ExamQuestion(
      id: 'dca_2_q17',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कंप्यूटर को सुरक्षित ढंग से तुरंत लॉक करने की शॉर्टकट कुंजी है:', en: 'Which shortcut locks the current Windows session immediately?'),
      options: [
        BilingualText(hi: 'Win + D', en: 'Win + D'),
        BilingualText(hi: 'Win + L', en: 'Win + L'),
        BilingualText(hi: 'Win + E', en: 'Win + E'),
        BilingualText(hi: 'Ctrl + L', en: 'Ctrl + L'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Win + L स्क्रीन लॉक कर देता है ताकि अनधिकृत व्यक्ति उपयोग न कर सके।', en: 'Win + L locks your desktop immediately.'),
    ),
    ExamQuestion(
      id: 'dca_2_q18',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'चल रहे प्रोसेस को नाम से जबरदस्ती बंद करने हेतु CMD कमांड है:', en: 'Which CMD command forcibly terminates a process by image name?'),
      options: [
        BilingualText(hi: 'tasklist', en: 'tasklist'),
        BilingualText(hi: 'taskkill /im name.exe /f', en: 'taskkill /im name.exe /f'),
        BilingualText(hi: 'rmdir /f', en: 'rmdir /f'),
        BilingualText(hi: 'netstat /f', en: 'netstat /f'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`/im` इमेज नाम और `/f` Force termination निर्दिष्ट करता है।', en: '`/im` specifies the executable name and `/f` forces termination.'),
    ),
    ExamQuestion(
      id: 'dca_2_q19',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'नेटवर्क पैकेट्स किसी गंतव्य तक किन-किन राउटर्स से होकर पहुँचते हैं, यह जानने का कमांड है:', en: 'Which command displays the hop-by-hop route packets take to a destination?'),
      options: [
        BilingualText(hi: 'tracert', en: 'tracert'),
        BilingualText(hi: 'systeminfo', en: 'systeminfo'),
        BilingualText(hi: 'mkdir', en: 'mkdir'),
        BilingualText(hi: 'type', en: 'type'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`tracert` (Trace Route) मार्ग के हर राउटर हॉप को दर्शाता है।', en: '`tracert` traces every router hop along the path to a host.'),
    ),
    ExamQuestion(
      id: 'dca_2_q20',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.mcq,
      prompt: BilingualText(hi: 'NTFS का पूर्ण रूप क्या है?', en: 'What does NTFS stand for?'),
      options: [
        BilingualText(hi: 'Network Text File System', en: 'Network Text File System'),
        BilingualText(hi: 'New Technology File System', en: 'New Technology File System'),
        BilingualText(hi: 'Next Terminal File Service', en: 'Next Terminal File Service'),
        BilingualText(hi: 'Node Transfer Folder System', en: 'Node Transfer Folder System'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'NTFS = New Technology File System, Windows का मानक फाइल सिस्टम।', en: 'NTFS stands for New Technology File System.'),
    ),
    // Fill in the Blanks (10)
    ExamQuestion(
      id: 'dca_2_fb1',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows में किसी प्रशासनिक परिवर्तन से पहले दिखाई देने वाली सुरक्षा प्रॉम्प्ट सुविधा ______ कहलाती है।', en: 'The Windows security prompt requesting consent before administrative changes is called ______.',),
      acceptedAnswers: ['uac', 'user account control'],
      explanation: BilingualText(hi: 'UAC अनधिकृत सिस्टम बदलावों को रोकने में मदद करता है।', en: 'User Account Control guards against unauthorized elevation.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb2',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'CMD में किसी कमांड की सिंटैक्स सहायता देखने के लिए उसके बाद ______ स्विच लगाते हैं।', en: 'To view syntax help for a CMD command, append the ______ flag.',),
      acceptedAnswers: ['/?', '/help'],
      explanation: BilingualText(hi: 'जैसे `dir /?` या `xcopy /?`।', en: 'For example, `dir /?` displays all flags for `dir`.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb3',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एक टेक्स्ट फाइल की सामग्री को CMD स्क्रीन पर देखने हेतु ______ कमांड का उपयोग होता है।', en: 'The ______ command prints the contents of a text file inside CMD.',),
      acceptedAnswers: ['type'],
      explanation: BilingualText(hi: 'जैसे `type readme.txt`।', en: '`type readme.txt` outputs text file contents directly to the console.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb4',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'किसी डिस्क में त्रुटियों की जाँच व मरम्मत हेतु ______ कमांड चलाया जाता है।', en: 'The ______ command checks and repairs disk file system errors.',),
      acceptedAnswers: ['chkdsk', 'chkdsk /f'],
      explanation: BilingualText(hi: '`chkdsk` (Check Disk) फाइल सिस्टम व बैड सेक्टर जाँचता है।', en: '`chkdsk` verifies disk integrity and repairs logical errors.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb5',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows में अस्थायी जंक फाइलें हटाने के लिए Disk Cleanup यूटिलिटी का Run कमांड ______ है।', en: 'The Run command to launch Disk Cleanup in Windows is ______.',),
      acceptedAnswers: ['cleanmgr', 'cleanmgr.exe'],
      explanation: BilingualText(hi: '`cleanmgr` डिस्क क्लीनअप विज़ार्ड खोलता है।', en: '`cleanmgr` launches Disk Cleanup.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb6',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'CMD में ______ ऑपरेटर एक कमांड के आउटपुट को अगले कमांड का इनपुट बनाता है।', en: 'In CMD, the ______ operator pipes one command\'s output into another command.',),
      acceptedAnswers: ['|', 'pipe'],
      explanation: BilingualText(hi: 'उदाहरण: `tasklist | findstr chrome`।', en: 'Example: `tasklist | findstr chrome`.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb7',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'फाइल का नाम बदलने के लिए CMD में `ren` या ______ कमांड उपयोग होता है।', en: 'To rename a file in CMD, use `ren` or ______.',),
      acceptedAnswers: ['rename'],
      explanation: BilingualText(hi: '`ren` और `rename` दोनों समान कार्य करते हैं।', en: '`ren` is shorthand for `rename`.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb8',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एकल वर्ण के स्थान पर मेल खाने वाला वाइल्डकार्ड चिह्न ______ है।', en: 'The wildcard symbol matching any single character is ______.',),
      acceptedAnswers: ['?'],
      explanation: BilingualText(hi: '`?` एक अक्षर और `*` अनेक अक्षरों का प्रतिनिधित्व करता है।', en: '`?` matches one character while `*` matches zero or more.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb9',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'बड़े USB ड्राइव पर Windows और macOS दोनों के लिए ______ फाइल सिस्टम सर्वोत्तम है।', en: 'For large USB drives shared between Windows and macOS, ______ is the best file system.',),
      acceptedAnswers: ['exfat'],
      explanation: BilingualText(hi: 'exFAT में 4 GB सीमा नहीं होती और यह दोनों OS में काम करता है।', en: 'exFAT avoids FAT32\'s 4 GB limit and works natively on both OSes.'),
    ),
    ExamQuestion(
      id: 'dca_2_fb10',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Windows में बैकग्राउंड सेवाएँ प्रबंधित करने वाला Run कमांड ______ है।', en: 'The Run command to manage background Windows services is ______.',),
      acceptedAnswers: ['services.msc'],
      explanation: BilingualText(hi: '`services.msc` Services कंसोल खोलता है।', en: '`services.msc` opens the Services management console.'),
    ),
    // True / False (10)
    ExamQuestion(
      id: 'dca_2_tf1',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'CMD में `del` कमांड से हटाई गई फाइलें सीधे Recycle Bin में जाती हैं।', en: 'Files deleted using CMD\'s `del` command go straight to the Recycle Bin.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत, `del` कमांड फाइलों को स्थायी रूप से हटाता है।', en: 'False. `del` bypasses the Recycle Bin and deletes files permanently.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf2',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'System Restore चलाने पर व्यक्तिगत Documents व फ़ोटो मिट जाते हैं।', en: 'Running System Restore deletes personal documents and photos.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत, यह केवल सिस्टम फाइलों, ड्राइवरों और रजिस्ट्री को पीछे लौटाता है।', en: 'False. It rolls back system files and settings while leaving personal files intact.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf3',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'SSD को पारंपरिक रूप से डीफ्रैगमेंट करने के बजाय TRIM करना चाहिए।', en: 'SSDs should be TRIMmed rather than traditionally defragmented.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही, डीफ्रैगमेंटेशन SSD की उम्र कम कर सकता है; TRIM प्रदर्शन बनाए रखता है।', en: 'True. TRIM preserves SSD speed without unnecessary write wear.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf4',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'CMD कमांड्स सामान्यतः केस-सेंसिटिव (Case-Sensitive) होते हैं।', en: 'Windows CMD commands are strictly case-sensitive.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत, Windows CMD में `DIR` और `dir` समान रूप से कार्य करते हैं।', en: 'False. `DIR` and `dir` work identically in Windows CMD.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf5',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Standard User अकाउंट से बिना अनुमति के नया सिस्टम-व्यापी सॉफ्टवेयर इंस्टॉल नहीं हो सकता।', en: 'A Standard User account cannot install system-wide software without admin approval.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही, सिस्टम सुरक्षा हेतु एडमिनिस्ट्रेटर क्रेडेंशियल आवश्यक होते हैं।', en: 'True. Elevation requires Administrator credentials.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf6',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`ping` कमांड दो होस्ट के बीच नेटवर्क कनेक्टिविटी जाँचने के लिए उपयोग होता है।', en: 'The `ping` command tests network connectivity between two hosts.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही, यह ICMP Echo पैकेट भेजकर प्रतिक्रिया समय दिखाता है।', en: 'True. It sends ICMP echo requests to verify reachability and latency.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf7',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Task Manager के Startup टैब से अनावश्यक ऐप बंद करने पर वे कंप्यूटर से अनइंस्टॉल हो जाते हैं।', en: 'Disabling an app in Task Manager\'s Startup tab uninstalls it.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत, वे केवल Windows बूट होते समय स्वतः नहीं चलते; मैनुअली खोले जा सकते हैं।', en: 'False. Disabling prevents auto-launch at boot without removing the app.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf8',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'NTFS फाइल सिस्टम फाइल-स्तरीय सुरक्षा (Permissions) और जर्नलिंग को सपोर्ट करता है।', en: 'NTFS supports file-level permissions and journaling.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही, यही विशेषताएँ NTFS को Windows के लिए विश्वसनीय बनाती हैं।', en: 'True. ACL permissions and journaling make NTFS robust and secure.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf9',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`rmdir` कमांड बिना किसी स्विच के भरी हुई डायरेक्टरी को भी हटा देता है।', en: 'Plain `rmdir` removes non-empty directories without extra switches.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत, भरी हुई डायरेक्टरी हटाने हेतु `rmdir /s` आवश्यक होता है।', en: 'False. Removing a non-empty folder requires `rmdir /s`.'),
    ),
    ExamQuestion(
      id: 'dca_2_tf10',
      courseId: 'dca',
      chapterId: 'dca_2',
      type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'डिवाइस मैनेजर में पीला विस्मयादिबोधक चिह्न ड्राइवर या हार्डवेयर समस्या का संकेत है।', en: 'A yellow warning icon in Device Manager signals a driver or hardware issue.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही, इसका अर्थ है ड्राइवर गायब, पुराना या त्रुटिपूर्ण है।', en: 'True. It flags missing, corrupted, or conflicting drivers.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'Least Privilege सिद्धांत क्या है?', en: 'What is the Principle of Least Privilege?'),
      answer: BilingualText(hi: 'प्रत्येक उपयोगकर्ता या प्रोग्राम को केवल उतना ही अधिकार देना जितना उसके कार्य के लिए आवश्यक हो—अर्थात दैनिक कार्य Standard अकाउंट से करना ताकि मैलवेयर व मानवीय भूल का नुकसान सीमित रहे।', en: 'Granting users and programs only the minimum permissions needed—using Standard accounts daily so malware or mistakes cannot compromise the entire system.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Task Manager के कोई चार मुख्य टैब बताइए।', en: 'Name four key tabs in Windows Task Manager.'),
      answer: BilingualText(hi: 'Processes (चल रहे ऐप्स व संसाधन उपयोग), Performance (CPU/RAM/Disk ग्राफ), Startup (बूट पर चलने वाले ऐप्स) और Services (बैकग्राउंड Windows सेवाएँ)।', en: 'Processes (active apps & usage), Performance (live hardware graphs), Startup (auto-launch apps), and Services (background OS services).'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '`copy` और `xcopy` में क्या अंतर है?', en: 'What is the difference between `copy` and `xcopy`?'),
      answer: BilingualText(hi: '`copy` मुख्यतः एकल या चुनी हुई फाइलें कॉपी करता है। `xcopy` `/s /e` स्विच के साथ पूरे फोल्डर व सब-फोल्डर ट्री को एक बार में कॉपी कर सकता है।', en: '`copy` handles individual or matched files in one folder, whereas `xcopy` (with `/s /e`) recursively copies entire directory trees and subfolders.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '`>` और `>>` रीडायरेक्शन ऑपरेटर में अंतर लिखिए।', en: 'Differentiate between `>` and `>>` redirection operators.'),
      answer: BilingualText(hi: '`>` नई फाइल बनाता है या पुरानी सामग्री मिटाकर ओवरराइट करता है। `>>` मौजूदा सामग्री सुरक्षित रखते हुए नए आउटपुट को अंत में जोड़ता है।', en: '`>` creates or overwrites the target file, while `>>` appends new output to the end of the file.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'NTFS की तीन प्रमुख विशेषताएँ बताइए।', en: 'List three major advantages of NTFS.'),
      answer: BilingualText(hi: '1. फाइल-स्तरीय सुरक्षा परमिशन (ACL), 2. बहुत बड़े फाइल/पार्टिशन आकार का समर्थन, और 3. जर्नलिंग द्वारा पावर फेलियर के बाद डेटा रिकवरी।', en: '1. File-level ACL permissions, 2. support for multi-terabyte files/volumes, and 3. journaling for crash recovery.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '`ipconfig /all` हमें कौन-सी जानकारी देता है?', en: 'What information does `ipconfig /all` display?'),
      answer: BilingualText(hi: 'यह हर नेटवर्क एडेप्टर का IPv4/IPv6 एड्रेस, सबनेट मास्क, डिफ़ॉल्ट गेटवे, DHCP/DNS सर्वर एड्रेस तथा भौतिक MAC एड्रेस दिखाता है।', en: 'It lists each adapter\'s IPv4/IPv6 address, subnet mask, default gateway, DHCP/DNS servers, and physical MAC address.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Device Driver क्या है और Rollback कब किया जाता है?', en: 'What is a device driver, and when do you use Driver Rollback?'),
      answer: BilingualText(hi: 'ड्राइवर वह सॉफ्टवेयर है जो OS और हार्डवेयर का संवाद कराता है। जब किसी नए ड्राइवर अपडेट से डिवाइस अस्थिर या बंद हो जाए, तब पिछला स्थिर संस्करण लौटाने हेतु Rollback करते हैं।', en: 'A driver bridges the OS and hardware. Rollback restores the previous working version whenever a driver update causes instability or failure.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'System Restore क्या कार्य करता है?', en: 'What does System Restore do?'),
      answer: BilingualText(hi: 'यह खराब सॉफ्टवेयर या अपडेट के कारण हुई समस्या से उबरने हेतु Windows की सिस्टम फाइलों और रजिस्ट्री को पिछले सुरक्षित Restore Point पर लौटाता है।', en: 'It reverts Windows system files, drivers, and registry settings to an earlier healthy restore point without deleting personal files.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'बैच फाइल (.bat) का उपयोग क्यों किया जाता है?', en: 'Why are batch files (.bat) used?'),
      answer: BilingualText(hi: 'बार-बार किए जाने वाले CMD कार्यों (जैसे दैनिक बैकअप, लॉग संग्रह या फोल्डर सफाई) को एक क्लिक में ऑटोमेट चलाने हेतु बैच फाइल बनाई जाती है।', en: 'They automate repetitive sequences of CMD commands—such as backups, log exports, or cleanup tasks—into a single executable file.'),
    ),
    ShortQuestion(
      question: BilingualText(hi: '3-2-1 बैकअप नियम संक्षेप में लिखिए।', en: 'Briefly explain the 3-2-1 backup rule.'),
      answer: BilingualText(hi: 'डेटा की कुल 3 प्रतियाँ रखें, कम से कम 2 अलग प्रकार के स्टोरेज माध्यमों पर (जैसे PC + External HDD) और 1 प्रति अलग स्थान या क्लाउड पर सुरक्षित रखें।', en: 'Keep 3 copies of important data, stored across 2 different media types, with at least 1 copy held off-site or in the cloud.'),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'Windows में Control Panel, Device Manager, Disk Management और Task Manager के प्रशासनिक कार्यों का विस्तार से वर्णन करें।', en: 'Describe in detail the administrative functions of Control Panel, Device Manager, Disk Management, and Task Manager in Windows.'),
      outlineAnswer: BilingualText(
        hi: '1. Control Panel: हार्डवेयर, प्रोग्राम अनइंस्टॉल (`appwiz.cpl`), नेटवर्क (`ncpa.cpl`), पावर विकल्प और Firewall (`firewall.cpl`) प्रबंधन।\n2. Device Manager (`devmgmt.msc`): सभी हार्डवेयर की स्वास्थ्य स्थिति, ड्राइवर अपडेट, Rollback, Disable/Enable व त्रुटि निदान।\n3. Disk Management (`diskmgmt.msc`): नए पार्टिशन बनाना, Shrink/Extend करना, फॉर्मेट (NTFS/FAT32/exFAT) व ड्राइव लेटर बदलना।\n4. Task Manager (Ctrl+Shift+Esc): Processes (End Task), Performance (CPU/RAM/Disk/GPU ग्राफ), Startup ऑप्टिमाइजेशन तथा Services प्रबंधन।\n5. निष्कर्ष: ये चारों GUI टूल्स Windows को स्थिर, तेज़ और सुरक्षित रखने में पूरक भूमिका निभाते हैं।',
        en: '1. Control Panel: manages programs (`appwiz.cpl`), networks (`ncpa.cpl`), power plans, region, and Firewall (`firewall.cpl`).\n2. Device Manager (`devmgmt.msc`): monitors hardware status, updates/rolls back drivers, disables/enables devices, and flags conflicts.\n3. Disk Management (`diskmgmt.msc`): creates, shrinks, extends, and formats partitions (NTFS/FAT32/exFAT) and edits drive letters.\n4. Task Manager (Ctrl+Shift+Esc): tracks live CPU/RAM/Disk/GPU graphs, terminates hung apps, optimizes Startup impact, and controls Services.\n5. Conclusion: Together these GUI consoles cover configuration, hardware health, storage layout, and live troubleshooting.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Command Prompt (CMD) के कम से कम दस महत्वपूर्ण कमांड्स को उनके सिंटैक्स व उदाहरण सहित समझाइए।', en: 'Explain at least ten essential Windows CMD commands with their syntax and practical examples.'),
      outlineAnswer: BilingualText(
        hi: '1. `dir /a /p`: छिपी फाइलों सहित सूची।\n2. `cd Folder` व `cd ..`: डायरेक्टरी बदलना/ऊपर जाना।\n3. `mkdir Reports`: नया फोल्डर बनाना।\n4. `copy a.txt D:\\`: फाइल कॉपी करना।\n5. `xcopy D:\\A E:\\B /s /e`: पूरा ट्री कॉपी करना।\n6. `move *.pdf D:\\PDF\\`: फाइलें स्थानांतरित करना।\n7. `ren old.txt new.txt`: नाम बदलना।\n8. `del temp*.tmp`: स्थायी डिलीट।\n9. `attrib +h +r file.txt`: Hidden व Read-only सेट करना।\n10. `ipconfig /all`, `ping`, `sfc /scannow`: नेटवर्क व OS मरम्मत।',
        en: '1. `dir /a /p`: list directory contents including hidden items.\n2. `cd Folder` and `cd ..`: enter a folder or step up to parent.\n3. `mkdir Reports`: create a directory.\n4. `copy a.txt D:\\`: copy single/matched files.\n5. `xcopy D:\\A E:\\B /s /e`: copy folders and subfolders recursively.\n6. `move *.pdf D:\\PDF\\`: move matched files.\n7. `ren old.txt new.txt`: rename files.\n8. `del temp*.tmp`: permanently delete files.\n9. `attrib +h +r file.txt`: apply Hidden and Read-Only attributes.\n10. `ipconfig /all`, `ping`, and `sfc /scannow`: network diagnostics and system repair.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Windows में User Account प्रबंधन, UAC और सुरक्षा सर्वोत्तम प्रथाओं पर एक विस्तृत लेख लिखिए।', en: 'Write a comprehensive note on Windows User Accounts, UAC, and OS security best practices.'),
      outlineAnswer: BilingualText(
        hi: '1. यूज़र अकाउंट्स की आवश्यकता: एक PC पर निजी प्रोफाइल, सेटिंग्स व फाइल अलगाव।\n2. प्रकार: Administrator (पूर्ण अधिकार), Standard User (सीमित व सुरक्षित) और Guest/सीमित एक्सेस।\n3. Least Privilege सिद्धांत: दैनिक कार्यों हेतु Standard अकाउंट ही उपयोग करना।\n4. UAC (User Account Control): प्रोग्राम द्वारा एलिवेशन माँगने पर उपयोगकर्ता पुष्टि अनिवार्य करना।\n5. अतिरिक्त सुरक्षा: मजबूत पासवर्ड, Windows Firewall/Defender, नियमित अपडेट, और 3-2-1 बैकअप रणनीति।',
        en: '1. Purpose: isolates personal profiles, files, and settings on shared computers.\n2. Account Types: Administrator (full system control), Standard User (restricted daily use).\n3. Least Privilege: operate daily under a Standard account to minimize malware impact.\n4. UAC: forces explicit approval before processes elevate to administrative rights.\n5. Additional Safeguards: strong passwords, active Firewall/Defender, timely patches, and 3-2-1 backups.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'फ़ाइल सिस्टम (FAT32, NTFS, exFAT) की तुलना करते हुए समझाएँ कि Disk Management द्वारा ड्राइव विभाजन कैसे किया जाता है।', en: 'Compare FAT32, NTFS, and exFAT file systems and explain how Disk Management partitions a drive.'),
      outlineAnswer: BilingualText(
        hi: '1. फाइल सिस्टम की भूमिका: डिस्क पर डेटा संग्रह, ट्रैकिंग और एक्सेस नियम तय करना।\n2. FAT32: पुरानी अनुकूलता परंतु अधिकतम 4 GB फाइल सीमा और सुरक्षा का अभाव।\n3. NTFS: Windows मानक, ACL परमिशन, EFS एन्क्रिप्शन, जर्नलिंग और विशाल फाइल समर्थन।\n4. exFAT: आधुनिक USB/SD कार्ड हेतु हल्का, 4 GB से बड़ी फाइलें और Windows/macOS अनुकूलता।\n5. Disk Management चरण: Shrink Volume से Unallocated स्थान बनाना -> New Simple Volume विज़ार्ड -> आकार व ड्राइव लेटर चुनना -> फाइल सिस्टम चुनकर Quick Format करना।',
        en: '1. Role: defines how data is stored, indexed, and secured on storage media.\n2. FAT32: broad legacy compatibility but <4 GB file limit and no permissions.\n3. NTFS: Windows standard with ACL security, EFS encryption, journaling, and massive file support.\n4. exFAT: ideal for modern USB/SD cards needing >4 GB files across Windows and macOS.\n5. Partitioning Steps: Shrink Volume to create unallocated space -> New Simple Volume -> set size and drive letter -> choose file system and format.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'नेटवर्क और सिस्टम धीमा होने की स्थिति में आप चरणबद्ध तरीके से Windows ट्रबलशूटिंग कैसे करेंगे?', en: 'Outline a step-by-step troubleshooting workflow for diagnosing a slow PC or broken network connection in Windows.'),
      outlineAnswer: BilingualText(
        hi: '1. धीमा PC—Task Manager खोलकर उच्च CPU/RAM/Disk उपयोग वाला प्रोसेस पहचानें; अनावश्यक Startup ऐप बंद करें।\n2. स्टोरेज सफाई: Disk Cleanup (`cleanmgr`) से टेम्प फाइलें हटाएँ और कम से कम 15–20% खाली जगह रखें।\n3. सिस्टम स्वास्थ्य: Admin CMD में `sfc /scannow` और `chkdsk /f` से फाइल व डिस्क त्रुटियाँ जाँचें; अपडेट/ड्राइवर समस्या पर System Restore या Rollback अपनाएँ।\n4. नेटवर्क समस्या: `ipconfig /all` से IP/गेटवे सत्यापित करें -> `ping 127.0.0.1` (स्थानीय TCP/IP) -> गेटवे पिंग -> `ping 8.8.8.8` -> DNS जाँच हेतु `ping google.com` व `tracert`।',
        en: '1. Slow PC: open Task Manager to spot runaway CPU/RAM/Disk processes and disable unnecessary Startup entries.\n2. Storage Hygiene: run Disk Cleanup (`cleanmgr`) and retain at least 15–20% free space.\n3. OS Health: run `sfc /scannow` and `chkdsk /f` from Admin CMD; use Driver Rollback or System Restore if recent updates triggered issues.\n4. Network Diagnostics: verify IP/gateway via `ipconfig /all` -> test loopback `ping 127.0.0.1` -> ping default gateway -> ping `8.8.8.8` -> test DNS with `ping google.com` and `tracert`.',
      ),
    ),
  ],
);
