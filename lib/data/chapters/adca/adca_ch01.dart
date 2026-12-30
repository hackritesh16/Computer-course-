import '../../../models/course_models.dart';

const Chapter adcaCh01 = Chapter(
  id: 'adca_1',
  courseId: 'adca',
  number: 1,
  title: BilingualText(
    hi: 'एडवांस्ड कंप्यूटर फंडामेंटल्स एवं ऑपरेटिंग सिस्टम इंटर्नल्स',
    en: 'Advanced Computer Fundamentals & OS Internals',
  ),
  summary: BilingualText(
    hi: 'कर्नेल आर्किटेक्चर, प्रोसेस और थ्रेड प्रबंधन, CPU शेड्यूलिंग एल्गोरिदम, वर्चुअल मेमोरी, पेजिंग, थ्रैशिंग, वर्चुअलाइजेशन, हाइपरवाइजर और Linux बेसिक्स की गहन समझ।',
    en: 'In-depth coverage of kernel architecture, process and thread management, CPU scheduling algorithms, virtual memory, paging, thrashing, virtualization, hypervisors, and Linux basics.',
  ),
  introduction: BilingualText(
    hi: 'आधुनिक कंप्यूटिंग प्रणालियों में ऑपरेटिंग सिस्टम (OS) केवल एक यूजर इंटरफेस नहीं है, बल्कि हार्डवेयर संसाधनों और एप्लिकेशन सॉफ्टवेयर के बीच सबसे महत्वपूर्ण नियंत्रण परत है। ADCA के इस पहले अध्याय में हम कंप्यूटर की आंतरिक कार्यप्रणाली को गहराई से समझेंगे—विशेष रूप से कर्नेल कैसे मेमोरी, प्रोसेसर और इनपुट/आउटपुट उपकरणों का प्रबंधन करता है। हम प्रोसेस बनाम थ्रेड, मल्टी-कोर CPU शेड्यूलिंग नीतियों, वर्चुअल मेमोरी, पेजिंग और थ्रैशिंग जैसे महत्वपूर्ण सिद्धांतों का विश्लेषण करेंगे। इसके अतिरिक्त, आज के क्लाउड और सर्वर वातावरण में उपयोग होने वाले वर्चुअलाइजेशन, टाइप-1 एवं टाइप-2 हाइपरवाइजर और आवश्यक Linux कमांड्स का व्यावहारिक ज्ञान भी प्राप्त करेंगे।',
    en: 'In modern computing systems, the Operating System (OS) is far more than a user interface—it is the critical control layer bridging hardware resources and application software. In this opening chapter of ADCA, we examine how a computer operates internally, focusing on how the kernel orchestrates memory, processor cycles, and I/O devices. You will analyze processes versus threads, multi-core CPU scheduling algorithms, virtual memory translation, paging, and thrashing. Finally, the chapter introduces enterprise virtualization concepts, Type-1 and Type-2 hypervisors, and essential Linux command-line fundamentals used in cloud and server administration.',
    simpleHi: 'कंप्यूटर को बाहर से चलाना एक बात है, पर असली प्रोफेशनल तब बनते हैं जब पता हो कि पर्दे के पीछे OS असल में काम कैसे करता है। इस पहले ADCA चैप्टर में हम सीधे "इंजन रूम" में झांकेंगे—Kernel कैसे CPU और RAM संभालता है, Process और Thread में क्या फर्क है, Virtual Memory व Thrashing क्यों होता है, और Virtualization/Hypervisor से एक ही सर्वर पर कई सिस्टम कैसे चलते हैं। आखिर में हम वे असली Linux कमांड्स भी देखेंगे जो क्लाउड और IT जॉब्स में रोज़ काम आते हैं।',
    simpleEn: 'Using a computer is easy—being a real IT pro means knowing what happens under the hood. In this opening ADCA chapter, we step straight into the engine room to see how the kernel manages your CPU, RAM, and devices. We\'ll break down processes vs threads, scheduling, virtual memory, thrashing, and how hypervisors run multiple servers on one box, wrapping up with hands-on Linux commands you\'ll actually use in cloud and server roles.',
  ),
  durationMinutes: 135,
  notes: [
    NoteSection(
      id: 'adca_1_n1',
      tag: BilingualText(hi: 'आर्किटेक्चर', en: 'Architecture'),
      heading: BilingualText(
        hi: '1. ऑपरेटिंग सिस्टम कर्नेल और मोड स्विचिंग',
        en: '1. Operating System Kernel & Mode Switching',
      ),
      content: BilingualText(
        hi: 'कर्नेल ऑपरेटिंग सिस्टम का केंद्रीय हिस्सा है जो बूटिंग के दौरान मुख्य मेमोरी (RAM) में लोड होता है और सिस्टम बंद होने तक सक्रिय रहता है। यह CPU, RAM, स्टोरेज और पेरिफेरल डिवाइस के बीच मध्यस्थ का काम करता है। सुरक्षा और स्थिरता बनाए रखने के लिए आधुनिक प्रोसेसर कम से कम दो ऑपरेशन मोड प्रदान करते हैं: यूजर मोड (User Mode) और कर्नेल मोड (Kernel Mode / Supervisor Mode)। सामान्य एप्लिकेशन सीमित अधिकारों के साथ यूजर मोड में चलते हैं और हार्डवेयर एक्सेस के लिए सिस्टम कॉल (System Call) द्वारा कर्नेल से अनुरोध करते हैं।',
        en: 'The kernel is the core component of an operating system loaded into RAM during booting that remains resident until shutdown. It mediates access to the CPU, RAM, storage, and peripheral devices. To enforce protection and stability, modern processors implement dual-mode execution: User Mode and Kernel Mode (Supervisor Mode). Regular applications run in restricted User Mode and invoke System Calls whenever they require privileged hardware operations.',
        simpleHi: 'Kernel को अपने कंप्यूटर का "सिक्योरिटी गार्ड और मैनेजर" समझिए। जैसे ही PC ऑन होता है, यह RAM में बैठ जाता है और बंद होने तक पूरा सिस्टम संभालता है। ऐप्स को सीधे हार्डवेयर छूने की इजाज़त नहीं होती—वे सीमित अधिकार वाले User Mode में रहते हैं। जब किसी ऐप को फाइल सेव करनी हो या प्रिंट निकालना हो, तो वह System Call के ज़रिये Kernel (Kernel Mode) से मदद मांगता है। इसी वजह से एक खराब ऐप पूरा कंप्यूटर क्रैश नहीं कर पाता।',
        simpleEn: 'Think of the kernel as your computer\'s head manager and security guard. The moment your PC boots, it stays in RAM until shutdown, controlling the CPU, memory, and devices. Regular apps run in locked-down User Mode so they can\'t accidentally wreck the system. Whenever an app needs hardware access—like saving a file—it politely sends a System Call to the kernel, which handles the job safely in privileged Kernel Mode.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'मोनोलिथिक कर्नेल (जैसे Linux): सभी OS सेवाएं एक ही कर्नेल एड्रेस स्पेस में तेज़ी से चलती हैं।',
          en: 'Monolithic Kernel (e.g., Linux): Core OS services execute inside a single privileged address space for high performance.',
        ),
        BilingualText(
          hi: 'माइक्रोकर्नेल (जैसे Minix, QNX): केवल आवश्यक कार्य (IPC, शेड्यूलिंग) कर्नेल में रहते हैं; ड्राइवर यूजर स्पेस में चलते हैं।',
          en: 'Microkernel (e.g., Minix, QNX): Only minimal primitives (IPC, scheduling) stay in kernel space; drivers run in user space.',
        ),
        BilingualText(
          hi: 'हाइब्रिड कर्नेल (जैसे Windows NT, macOS XNU): गति और मॉड्यूलरिटी का संतुलन प्रदान करता है।',
          en: 'Hybrid Kernel (e.g., Windows NT, macOS XNU): Combines performance benefits of monolithic design with modular structure.',
        ),
        BilingualText(
          hi: 'मोड बिट (Mode Bit): 0 कर्नेल मोड और 1 यूजर मोड को दर्शाता है।',
          en: 'Mode Bit: Hardware flag where 0 indicates Kernel Mode and 1 indicates User Mode.',
        ),
      ],
      advantages: [
        BilingualText(
          hi: 'मेमोरी प्रोटेक्शन और सिस्टम क्रैश से बचाव।',
          en: 'Prevents faulty user applications from corrupting system memory.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'बार-बार यूजर से कर्नेल मोड स्विचिंग में CPU ओवरहेड बढ़ता है।',
          en: 'Frequent mode switches via system calls incur CPU context overhead.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n2',
      tag: BilingualText(hi: 'प्रोसेस', en: 'Processes'),
      heading: BilingualText(
        hi: '2. प्रोसेस और प्रोसेस कंट्रोल ब्लॉक (PCB)',
        en: '2. Processes & Process Control Block (PCB)',
      ),
      content: BilingualText(
        hi: 'डिस्क पर रखा हुआ प्रोग्राम एक निष्क्रिय इकाई (Passive Entity) है, जबकि वही प्रोग्राम जब RAM में लोड होकर निष्पादित (Execute) होता है तो उसे प्रोसेस (Active Entity) कहते हैं। प्रत्येक प्रोसेस का अपना अलग वर्चुअल एड्रेस स्पेस होता है जिसमें टेक्स्ट (कोड), डेटा (ग्लोबल वेरिएबल), हीप (डायनामिक मेमोरी) और स्टैक (फंक्शन कॉल व लोकल वेरिएबल) शामिल हैं। ऑपरेटिंग सिस्टम हर प्रोसेस की जानकारी प्रोसेस कंट्रोल ब्लॉक (PCB) नामक डेटा स्ट्रक्चर में संग्रहीत करता है।',
        en: 'A program stored on disk is a passive entity, whereas a program loaded into RAM and actively executing is called a process (an active entity). Each process owns an isolated address space divided into Text (code), Data (globals), Heap (dynamic allocations), and Stack (local variables and return addresses). The OS tracks every process using a kernel data structure known as the Process Control Block (PCB).',
        simpleHi: 'सीधा फर्क समझिए: जो `.exe` या ऐप आपकी डिस्क पर बस पड़ा हुआ है, वह Program है (जैसे किताब में लिखी रेसिपी)। जैसे ही आप उस पर डबल-क्लिक करके उसे RAM में चलाते हैं, वह Process बन जाता है (यानी असल में खाना पक रहा है)। हर Process को अपना अलग कमरा (Text, Data, Heap, Stack) मिलता है। OS हर Process की पूरी कुंडली—जैसे उसका PID, स्टेटस और काम कहाँ तक पहुंचा—PCB (Process Control Block) नाम के आईडी कार्ड में रखता है।',
        simpleEn: 'Here\'s the easiest way to picture it: a program sitting on disk is like a recipe in a book—passive. The second you launch it into RAM, it becomes a live, active process. Each process gets its own private workspace (Text, Data, Heap, and Stack) so apps don\'t step on each other\'s data. To keep track of everyone, the OS maintains a neat ID card called the PCB (Process Control Block) with its PID, status, and exact stopping point.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'PCB में PID (Process ID), प्रोसेस स्टेट, प्रोग्राम काउंटर, CPU रजिस्टर, शेड्यूलिंग प्राथमिकता और खुली फाइलों की सूची होती है।',
          en: 'PCB stores PID, process state, Program Counter, CPU registers, scheduling priority, memory limits, and open file descriptors.',
        ),
        BilingualText(
          hi: 'पांच मुख्य प्रोसेस अवस्थाएं: New, Ready, Running, Waiting (Blocked), और Terminated।',
          en: 'Five standard process states: New, Ready, Running, Waiting (Blocked), and Terminated.',
        ),
        BilingualText(
          hi: 'कॉन्टेक्स्ट स्विच (Context Switch): एक प्रोसेस का PCB सहेजकर दूसरे प्रोसेस का PCB लोड करने की प्रक्रिया।',
          en: 'Context Switch: Saving the current process state in its PCB and restoring another process PCB to share the CPU.',
        ),
      ],
      example: BilingualText(
        hi: 'यदि आप Chrome की दो अलग विंडो या दो स्वतंत्र Python स्क्रिप्ट चलाते हैं, तो OS उन्हें अलग PID और PCB आवंटित करता है।',
        en: 'Launching two separate Python scripts creates two distinct processes with unique PIDs, memory spaces, and PCBs.',
      ),
    ),
    NoteSection(
      id: 'adca_1_n3',
      tag: BilingualText(hi: 'मल्टीथ्रेडिंग', en: 'Multithreading'),
      heading: BilingualText(
        hi: '3. थ्रेड्स और मल्टीथ्रेडिंग मॉडल',
        en: '3. Threads & Multithreading Models',
      ),
      content: BilingualText(
        hi: 'थ्रेड को अक्सर "लाइटवेट प्रोसेस" (Lightweight Process) कहा जाता है क्योंकि यह एक ही प्रोसेस के भीतर CPU उपयोग की सबसे छोटी इकाई है। एक ही प्रोसेस के सभी थ्रेड कोड, डेटा, हीप और खुली फाइलें आपस में साझा करते हैं, लेकिन प्रत्येक थ्रेड का अपना अलग थ्रेड ID, प्रोग्राम काउंटर, रजिस्टर सेट और स्टैक होता है। मल्टीथ्रेडिंग से मल्टी-कोर प्रोसेसर पर बेहतर समांतरता (Parallelism) और तेज़ रिस्पॉन्स मिलता है।',
        en: 'A thread is often called a lightweight process because it is the smallest unit of CPU utilization within a process. Threads of the same process share code, data, heap, and open files, yet each thread maintains its own Thread ID, Program Counter, register set, and stack. Multithreading improves responsiveness and unlocks true parallelism on multi-core processors.',
        simpleHi: 'अगर एक Process पूरा रेस्टोरेंट है, तो Threads उसके अंदर काम करने वाले शेफ हैं। सारे शेफ एक ही किचन (कोड, डेटा, हीप, खुली फाइलें) शेयर करते हैं, लेकिन हर किसी की अपनी नोटबुक और काम की लिस्ट (Stack, Registers, Program Counter) अलग होती है। इसीलिए नया Process बनाने के मुकाबले Thread बनाना कहीं हल्का और तेज़ है—जैसे Word में आप टाइप करते रहते हैं और बैकग्राउंड का एक Thread स्पेलिंग भी चेक करता रहता है।',
        simpleEn: 'If a process is a restaurant, threads are the chefs working inside it. They share the same kitchen—code, data, heap, and open files—while keeping their own personal checklist (stack, registers, and program counter). That\'s why threads are super lightweight and fast to switch between. It\'s how your editor can spell-check in the background without freezing while you type, and how apps truly fly across multi-core CPUs.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'यूजर-लेवल थ्रेड्स: तेज़ स्विचिंग, पर कर्नेल को इनकी जानकारी नहीं होती; एक ब्लॉक होने पर पूरा प्रोसेस रुक सकता है।',
          en: 'User-Level Threads: Fast switching without kernel traps, but one blocking call can stall the entire process.',
        ),
        BilingualText(
          hi: 'कर्नेल-लेवल थ्रेड्स: OS सीधे शेड्यूल करता है; मल्टी-कोर पर सच्ची समांतरता संभव है।',
          en: 'Kernel-Level Threads: Scheduled directly by the OS, allowing true parallel execution across CPU cores.',
        ),
        BilingualText(
          hi: 'रेस कंडीशन (Race Condition) से बचने के लिए Mutex लॉक और Semaphore का उपयोग होता है।',
          en: 'Synchronization primitives like Mutex locks and Semaphores prevent race conditions on shared data.',
        ),
      ],
      advantages: [
        BilingualText(
          hi: 'प्रोसेस की तुलना में थ्रेड बनाना और कॉन्टेक्स्ट स्विच करना बहुत तेज़ है।',
          en: 'Creating and switching threads is significantly faster and cheaper than processes.',
        ),
        BilingualText(
          hi: 'GUI एप्लिकेशन बैकग्राउंड में डाउनलोड करते हुए भी रिस्पॉन्सिव बने रहते हैं।',
          en: 'Keeps user interfaces responsive while heavy tasks execute on worker threads.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'साझा मेमोरी के कारण सिंक्रनाइज़ेशन बग और डेडलॉक (Deadlock) की संभावना बढ़ जाती है।',
          en: 'Shared memory introduces complex synchronization bugs such as deadlocks and data races.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n4',
      tag: BilingualText(hi: 'शेड्यूलिंग', en: 'Scheduling'),
      heading: BilingualText(
        hi: '4. CPU शेड्यूलिंग मानदंड और एल्गोरिदम',
        en: '4. CPU Scheduling Criteria & Algorithms',
      ),
      content: BilingualText(
        hi: 'मल्टीप्रोग्रामिंग वातावरण में Ready Queue में मौजूद अनेक प्रोसेसों में से यह चुनना कि अगला CPU समय किसे मिलेगा, CPU शेड्यूलर का कार्य है। शेड्यूलिंग दो प्रकार की होती है: नॉन-प्रिएम्प्टिव (Non-Preemptive), जिसमें प्रोसेस स्वयं CPU छोड़ने तक चलता है, और प्रिएम्प्टिव (Preemptive), जिसमें OS समय पूरा होने या उच्च प्राथमिकता वाले प्रोसेस आने पर CPU वापस ले सकता है। प्रमुख प्रदर्शन मापदंडों में टर्नअराउंड टाइम (TAT), वेटिंग टाइम (WT), रिस्पॉन्स टाइम और थ्रूपुट शामिल हैं।',
        en: 'In a multiprogrammed OS, the CPU scheduler decides which ready process gets the processor next. Scheduling is either Non-Preemptive (a process keeps the CPU until it finishes or blocks) or Preemptive (the OS can interrupt a running process when its time slice expires or a higher-priority task arrives). Key metrics include Turnaround Time (TAT), Waiting Time (WT), Response Time, and Throughput.',
        simpleHi: 'सोचिए एक ही डॉक्टर के बाहर 10 मरीज़ बैठे हैं—किसे पहले अंदर बुलाया जाए, यही काम CPU Scheduler का है। Non-Preemptive का मतलब है मरीज़ खुद अपना काम खत्म करके बाहर निकले। Preemptive का मतलब है अगर कोई इमरजेंसी केस आ जाए या टाइम पूरा हो जाए, तो डॉक्टर बीच में रोककर अगले को बुला ले। सिस्टम कितना तेज़ चल रहा है, यह हम Turnaround Time (कुल समय), Waiting Time (इंतज़ार), Response Time और Throughput से नापते हैं।',
        simpleEn: 'Picture ten tasks waiting in line for one CPU—the scheduler is the traffic controller deciding who goes next. In Non-Preemptive scheduling, a running task keeps the CPU until it voluntarily finishes or pauses. In Preemptive scheduling, the OS can tap it on the shoulder mid-way when its time slice ends or an urgent task shows up. We judge how fair and snappy it feels using TAT, WT, Response Time, and Throughput.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'FCFS (First-Come, First-Served): सरल FIFO कतार, पर Convoy Effect के कारण औसत वेटिंग टाइम अधिक हो सकता है।',
          en: 'FCFS: Simple FIFO queue, but suffers from the Convoy Effect when a long job blocks short jobs.',
        ),
        BilingualText(
          hi: 'SJF (Shortest Job First): न्यूनतम औसत वेटिंग टाइम देता है, पर बस्ट टाइम का पहले से अनुमान कठिन है।',
          en: 'SJF: Mathematically optimal for average waiting time, though exact burst times are hard to predict.',
        ),
        BilingualText(
          hi: 'Round Robin (RR): प्रत्येक प्रोसेस को निश्चित टाइम क्वांटम (Time Quantum) मिलता है; टाइम-शेयरिंग सिस्टम के लिए श्रेष्ठ।',
          en: 'Round Robin (RR): Assigns a fixed Time Quantum to each process; ideal for interactive time-sharing systems.',
        ),
        BilingualText(
          hi: 'Priority Scheduling: उच्च प्राथमिकता वाला प्रोसेस पहले चलता है; Starvation रोकने के लिए Aging का प्रयोग होता है।',
          en: 'Priority Scheduling: Runs highest-priority tasks first; uses Aging to prevent indefinite starvation.',
        ),
      ],
      codeSnippet:
          'TAT = Completion Time - Arrival Time\nWT  = Turnaround Time - Burst Time\nRT  = First CPU Start Time - Arrival Time',
    ),
    NoteSection(
      id: 'adca_1_n5',
      tag: BilingualText(hi: 'डेडलॉक', en: 'Deadlock'),
      heading: BilingualText(
        hi: '5. प्रोसेस सिंक्रनाइज़ेशन और डेडलॉक',
        en: '5. Process Synchronization & Deadlock',
      ),
      content: BilingualText(
        hi: 'जब दो या अधिक प्रोसेस ऐसे संसाधनों की प्रतीक्षा में फंस जाते हैं जो एक-दूसरे के पास लॉक हैं, तो इस स्थिति को डेडलॉक (Deadlock) कहते हैं। कोई भी प्रोसेस आगे नहीं बढ़ पाता और सिस्टम रुक सकता है। डेडलॉक होने के लिए कॉफमैन (Coffman) की चार आवश्यक शर्तें एक साथ पूरी होनी चाहिए: Mutual Exclusion, Hold and Wait, No Preemption, और Circular Wait। इन चार में से किसी एक भी शर्त को तोड़कर डेडलॉक रोका जा सकता है।',
        en: 'A deadlock occurs when two or more processes wait indefinitely for resources held by one another, halting progress. Four necessary Coffman conditions must hold simultaneously for deadlock to occur: Mutual Exclusion, Hold and Wait, No Preemption, and Circular Wait. Breaking any single condition prevents deadlock.',
        simpleHi: 'Deadlock बिल्कुल उस ट्रैफिक जाम जैसा है जहां चौराहे पर चारों तरफ से गाड़ियां फंस जाएं—सब एक-दूसरे के हटने का इंतज़ार कर रही हैं, पर हिल कोई नहीं सकता। कंप्यूटर में भी जब Process A उस फाइल का इंतज़ार करे जो B के पास लॉक है, और B उसका जो A के पास है, तो काम वहीं ठप हो जाता है। इसके लिए चारों Coffman शर्तें (Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait) एक साथ होनी चाहिए—इनमें से बस एक भी तोड़ दो, तो Deadlock कभी नहीं होगा।',
        simpleEn: 'A deadlock is basically a four-way traffic gridlock: Process A waits for a lock held by B, while B waits for a lock held by A, so nobody moves—forever. Deadlock can only happen when all four Coffman conditions line up at once: Mutual Exclusion, Hold and Wait, No Preemption, and Circular Wait. Break just one of those four rules, and the gridlock becomes impossible.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Mutual Exclusion: एक संसाधन एक समय में केवल एक प्रोसेस द्वारा उपयोग किया जा सकता है।',
          en: 'Mutual Exclusion: At least one resource must be held in a non-shareable mode.',
        ),
        BilingualText(
          hi: 'Banker\'s Algorithm: डेडलॉक से बचने (Avoidance) के लिए सुरक्षित स्थिति (Safe State) की जांच करता है।',
          en: 'Banker\'s Algorithm: Checks whether allocating a resource keeps the system in a Safe State (deadlock avoidance).',
        ),
        BilingualText(
          hi: 'Ostrich Algorithm: दुर्लभ डेडलॉक को अनदेखा करना (कई डेस्कटॉप OS में उपयोग)।',
          en: 'Ostrich Algorithm: Ignoring rare deadlocks when prevention overhead outweighs risk.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n6',
      tag: BilingualText(hi: 'मेमोरी', en: 'Memory'),
      heading: BilingualText(
        hi: '6. वर्चुअल मेमोरी और एड्रेस ट्रांसलेशन',
        en: '6. Virtual Memory & Address Translation',
      ),
      content: BilingualText(
        hi: 'वर्चुअल मेमोरी एक ऐसी तकनीक है जो फिजिकल RAM से बड़े प्रोग्रामों को भी चलाने की अनुमति देती है। यह प्रत्येक प्रोसेस को एक निरंतर लॉजिकल एड्रेस स्पेस (Logical Address Space) प्रदान करती है, जिसे CPU का मेमोरी मैनेजमेंट यूनिट (MMU) हार्डवेयर स्तर पर फिजिकल RAM पतों में बदलता है। जो डेटा अभी सक्रिय रूप से आवश्यक नहीं है, उसे डिस्क के स्वैप स्पेस (Swap Space / Pagefile) में रखा जाता है।',
        en: 'Virtual memory allows programs larger than physical RAM to execute seamlessly. It gives every process an isolated, contiguous logical address space that the Memory Management Unit (MMU) translates into physical RAM addresses at runtime. Inactive memory blocks are temporarily kept on disk inside Swap Space (Linux) or Pagefile (Windows).',
        simpleHi: 'कभी सोचा है कि 8 GB RAM वाले लैपटॉप पर उससे कहीं बड़े प्रोग्राम और दर्जनों टैब्स एक साथ कैसे चल जाते हैं? यही कमाल Virtual Memory का है। हर ऐप को ऐसा महसूस कराया जाता है जैसे उसे पूरी साफ-सुथरी RAM अकेले मिली हो (Logical Address), जबकि असल में CPU का MMU हार्डवेयर चुपचाप उसे असली RAM के पतों में बदलता रहता है। जो डेटा अभी तुरंत नहीं चाहिए, उसे OS थोड़ी देर के लिए डिस्क की Swap Space / Pagefile में रख देता है।',
        simpleEn: 'Ever wondered how an 8 GB laptop runs giant apps and 30 browser tabs at once? That\'s virtual memory doing clever bookkeeping. Every process thinks it owns one clean, continuous block of RAM (its logical address space), while the CPU\'s MMU quietly translates those addresses to real RAM chips on the fly. Data you aren\'t actively touching gets parked on disk in Swap Space (Linux) or Pagefile (Windows) until you need it again.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'लॉजिकल एड्रेस CPU द्वारा उत्पन्न होता है; फिजिकल एड्रेस RAM हार्डवेयर को भेजा जाता है।',
          en: 'Logical addresses are generated by the CPU; physical addresses index actual RAM chips.',
        ),
        BilingualText(
          hi: 'TLB (Translation Lookaside Buffer) एक तेज़ कैश मेमोरी है जो हाल के पेज ट्रांसलेशन सहेजती है।',
          en: 'TLB (Translation Lookaside Buffer) caches recent address translations to minimize RAM lookups.',
        ),
        BilingualText(
          hi: 'प्रत्येक प्रोसेस को अन्य प्रोसेस की मेमोरी से सुरक्षित रखता है (Isolation)।',
          en: 'Enforces strong memory isolation so one process cannot overwrite another\'s memory.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n7',
      tag: BilingualText(hi: 'पेजिंग', en: 'Paging'),
      heading: BilingualText(
        hi: '7. पेजिंग, पेज फॉल्ट और पेज रिप्लेसमेंट',
        en: '7. Paging, Page Faults & Page Replacement',
      ),
      content: BilingualText(
        hi: 'पेजिंग में लॉजिकल मेमोरी को निश्चित आकार के ब्लॉकों में बांटा जाता है जिन्हें पेज (Pages) कहते हैं, और फिजिकल RAM को समान आकार के फ्रेम (Frames) में बांटा जाता है। एक सामान्य पेज का आकार 4 KB होता है। OS एक पेज टेबल रखता है जो बताती है कि कौन-सा पेज किस फ्रेम में स्थित है। जब कोई प्रोसेस ऐसा पेज मांगता है जो अभी RAM में नहीं है, तो पेज फॉल्ट (Page Fault) उत्पन्न होता है और OS उसे डिस्क से लोड करता है।',
        en: 'Paging divides logical memory into fixed-size blocks called Pages and physical RAM into equal-size blocks called Frames (commonly 4 KB). A Page Table maps each page to its corresponding frame. When a process accesses a page marked invalid (not currently in RAM), a Page Fault trap occurs so the OS loads it from disk.',
        simpleHi: 'RAM में डेटा को टुकड़ों में सेट करने की सबसे स्मार्ट तरकीब Paging है। इसमें प्रोग्राम की मेमोरी बराबर साइज़ के Pages (आमतौर पर 4 KB) में कटती है, और असली RAM भी उतने ही साइज़ के Frames में बंटी होती है। जैसे किताब का इंडेक्स बताता है कि कौन-सा टॉपिक किस पेज पर है, वैसे ही Page Table बताता है कि कौन-सा Page किस Frame में रखा है। अगर ऐप ऐसा Page मांगे जो अभी RAM में नहीं है, तो Page Fault होता है और OS फौरन उसे डिस्क से उठा लाता है।',
        simpleEn: 'Paging is the OS\'s neat way of avoiding messy memory gaps. It chops a program\'s logical memory into equal-sized Pages (usually 4 KB) and slices physical RAM into matching Frames. A Page Table acts like a book index showing which page lives in which frame. If a program asks for a page that isn\'t in RAM yet, a Page Fault triggers and the OS fetches it from disk automatically.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'पेजिंग बाहरी विखंडन (External Fragmentation) को पूरी तरह समाप्त करती है।',
          en: 'Eliminates External Fragmentation because any free frame can hold any page.',
        ),
        BilingualText(
          hi: 'अंतिम पेज में कुछ जगह खाली रह सकती है, जिसे आंतरिक विखंडन (Internal Fragmentation) कहते हैं।',
          en: 'Small leftover space inside the last allocated page causes Internal Fragmentation.',
        ),
        BilingualText(
          hi: 'प्रमुख पेज रिप्लेसमेंट एल्गोरिदम: FIFO, LRU (Least Recently Used), और Optimal (Belady)।',
          en: 'Common Page Replacement algorithms: FIFO, LRU (Least Recently Used), and Optimal.',
        ),
      ],
      steps: [
        BilingualText(
          hi: 'CPU लॉजिकल एड्रेस (Page Number + Offset) बनाता है।',
          en: 'CPU emits a logical address split into Page Number and Offset.',
        ),
        BilingualText(
          hi: 'MMU पहले TLB में जांचता है; मिस होने पर पेज टेबल पढ़ता है।',
          en: 'MMU checks the TLB first; on a miss, it inspects the Page Table in RAM.',
        ),
        BilingualText(
          hi: 'वैलिड बिट 0 होने पर पेज फॉल्ट हैंडलर डिस्क से पेज को खाली फ्रेम में लाता है।',
          en: 'If the valid bit is 0, the page fault handler loads the page from disk into a free frame.',
        ),
        BilingualText(
          hi: 'पेज टेबल अपडेट कर बाधित निर्देश को दोबारा चलाया जाता है।',
          en: 'Page Table updates and the interrupted instruction restarts cleanly.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n8',
      tag: BilingualText(hi: 'प्रदर्शन', en: 'Performance'),
      heading: BilingualText(
        hi: '8. थ्रैशिंग (Thrashing) और वर्किंग सेट मॉडल',
        en: '8. Thrashing & the Working Set Model',
      ),
      content: BilingualText(
        hi: 'जब सिस्टम में बहुत अधिक प्रोसेस एक साथ चलते हैं और सभी को पर्याप्त फिजिकल RAM फ्रेम नहीं मिल पाते, तो CPU उपयोगी निर्देश चलाने के बजाय लगातार डिस्क से पेज स्वैप करने (Page-in / Page-out) में व्यस्त हो जाता है। इस गंभीर प्रदर्शन गिरावट को थ्रैशिंग (Thrashing) कहते हैं। थ्रैशिंग के दौरान CPU उपयोगिता अचानक गिर जाती है और डिस्क I/O 100% तक पहुंच जाता है।',
        en: 'Thrashing occurs when the sum of active processes demands more physical RAM frames than available, forcing the OS to spend more time swapping pages between RAM and disk than executing instructions. During thrashing, CPU utilization plummets sharply while disk I/O spikes near 100%.',
        simpleHi: 'क्या कभी आपका कंप्यूटर अचानक एकदम हैंग होकर सिर्फ हार्ड डिस्क या SSD की बत्ती जलाता रहा है? वही असली Thrashing है! जब हम एक साथ ज़रूरत से ज़्यादा ऐप्स खोल लेते हैं और RAM कम पड़ जाती है, तो OS असली काम करने के बजाय बस डेटा को RAM से डिस्क और डिस्क से RAM में पलटता (Page-in/Page-out) रहता है। नतीजा: Disk I/O 100% और CPU लगभग खाली बैठा रहता है। असली हल—फालतू ऐप्स बंद करो या RAM बढ़ाओ।',
        simpleEn: 'You know that painful moment when your PC practically freezes while the disk hits 100% usage? That\'s thrashing. When too many active apps compete for too little RAM, the OS spends almost all its time juggling pages back and forth to disk instead of actually running code. CPU work drops off a cliff while responsiveness dies. The practical fix in real life: reduce active load or add more RAM.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'प्रमुख कारण: कम RAM, अत्यधिक मल्टीप्रोग्रामिंग, और खराब लोकैलिटी ऑफ रेफरेंस।',
          en: 'Root causes: insufficient RAM, excessive degree of multiprogramming, or poor locality of reference.',
        ),
        BilingualText(
          hi: 'समाधान: वर्किंग सेट मॉडल (Working Set Model) का उपयोग, मल्टीप्रोग्रामिंग कम करना, और अतिरिक्त RAM जोड़ना।',
          en: 'Mitigation: Apply the Working Set Model, suspend low-priority processes, or upgrade physical RAM.',
        ),
        BilingualText(
          hi: 'SSD पर भी थ्रैशिंग सिस्टम को धीमा करती है और ड्राइव के राइट साइकिल घटाती है।',
          en: 'Even on NVMe SSDs, sustained thrashing degrades responsiveness and accelerates flash wear.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n9',
      tag: BilingualText(hi: 'फाइल सिस्टम', en: 'File Systems'),
      heading: BilingualText(
        hi: '9. फाइल सिस्टम और डिस्क संरचना (ext4, NTFS)',
        en: '9. File Systems & Disk Architecture (ext4, NTFS)',
      ),
      content: BilingualText(
        hi: 'फाइल सिस्टम यह नियंत्रित करता है कि स्टोरेज ड्राइव पर डेटा कैसे व्यवस्थित, सहेजा और पुनः प्राप्त किया जाता है। Windows में NTFS (New Technology File System) प्रमुख है, जबकि Linux में ext4 (Fourth Extended File System) सबसे व्यापक है। दोनों जर्नलिंग (Journaling) का समर्थन करते हैं, जिससे बिजली कटने पर डेटा भ्रष्टाचार (Corruption) से सुरक्षा मिलती है। Linux में हर फाइल की मेटाडेटा जानकारी एक इनोड (Inode) में संग्रहीत होती है।',
        en: 'A file system defines how data is organized, stored, and retrieved on drives. Windows relies on NTFS, while Linux commonly uses ext4. Both support Journaling, recording metadata changes before committing them to protect against sudden power loss. In Linux, file metadata (permissions, ownership, size, block pointers) lives inside an Inode structure.',
        simpleHi: 'बिना File System के आपकी SSD या HDD बस लाखों बिखरे हुए 0 और 1 का ढेर होगी। Windows में NTFS और Linux में ext4 यही व्यवस्था करते हैं कि कौन-सी फाइल कहां रखी है और कैसे खुलेगी। दोनों में Journaling नाम की बढ़िया सेफ्टी होती है—जैसे लिखने से पहले रफ डायरी में नोट करना, ताकि अचानक लाइट जाने पर फाइल खराब न हो। और Linux में हर फाइल का पूरा बायोडाटा (साइज़, ओनर, परमिशन) उसके Inode में सेव रहता है।',
        simpleEn: 'Without a file system, your drive is just an unorganized pile of raw bytes. NTFS (on Windows) and ext4 (on Linux) act like the filing cabinet that tracks where every file lives. Both use Journaling—jotting down changes in a safety log before committing them—so sudden power cuts don\'t wreck your drive. On Linux, remember a key interview gem: file metadata (size, owner, permissions) lives in an Inode, not alongside the filename itself.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Inode में फाइल का नाम नहीं होता; नाम डायरेक्टरी एंट्री में इनोड नंबर से जुड़ा होता है।',
          en: 'An Inode stores metadata and block pointers—not the filename, which sits in the directory entry.',
        ),
        BilingualText(
          hi: 'NTFS में फाइल-लेवल परमिशन (ACL), कम्प्रेशन और एन्क्रिप्शन (EFS) उपलब्ध हैं।',
          en: 'NTFS provides Access Control Lists (ACLs), compression, and Encrypting File System (EFS).',
        ),
        BilingualText(
          hi: 'FAT32 सरल और क्रॉस-प्लेटफॉर्म है, पर 4 GB से बड़ी एकल फाइल सहेज नहीं सकता।',
          en: 'FAT32 is widely compatible across OSes but limits individual file size to 4 GB.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n10',
      tag: BilingualText(hi: 'वर्चुअलाइजेशन', en: 'Virtualization'),
      heading: BilingualText(
        hi: '10. वर्चुअलाइजेशन और हाइपरवाइजर (Type-1 व Type-2)',
        en: '10. Virtualization & Hypervisors (Type-1 & Type-2)',
      ),
      content: BilingualText(
        hi: 'वर्चुअलाइजेशन एक ही फिजिकल सर्वर या कंप्यूटर पर एक साथ कई स्वतंत्र वर्चुअल मशीनें (VMs) चलाने की तकनीक है। जो सॉफ्टवेयर या फर्मवेयर परत CPU, RAM और स्टोरेज को विभाजित कर गेस्ट ऑपरेटिंग सिस्टम को प्रदान करती है, उसे हाइपरवाइजर (Hypervisor / VMM) कहते हैं। हार्डवेयर सहायता प्राप्त वर्चुअलाइजेशन (Intel VT-x, AMD-V) के कारण आधुनिक VMs लगभग मूल (Native) गति से चलती हैं।',
        en: 'Virtualization enables multiple isolated Virtual Machines (VMs) to run concurrently on a single physical host. The software or firmware layer that abstracts CPU, RAM, and storage for guest OSes is called a Hypervisor (Virtual Machine Monitor). Hardware extensions like Intel VT-x and AMD-V allow VMs to run at near-native speed.',
        simpleHi: 'आज के क्लाउड (AWS, Azure) की जान है Virtualization—एक बड़े प्लॉट पर अलग-अलग सुरक्षित फ्लैट बनाने जैसा। एक ही ताकतवर फिजिकल सर्वर पर आप Linux, Windows और टेस्ट सर्वर—तीनों को अलग-अलग Virtual Machine (VM) के रूप में चला सकते हैं। बीच में जो परत CPU, RAM और डिस्क को बांटकर देती है, उसे Hypervisor कहते हैं। Type-1 सीधे हार्डवेयर पर चलता है (डेटा सेंटर के लिए), और Type-2 आपके Windows/macOS पर एक ऐप की तरह (सीखने व टेस्टिंग के लिए)।',
        simpleEn: 'Virtualization is the backbone of modern cloud platforms like AWS and Azure—think of it as turning one huge building into separate, private apartments. A layer called the Hypervisor carves up CPU, RAM, and storage so multiple VMs run side by side without interfering. Type-1 (bare-metal) runs straight on server hardware in production, while Type-2 sits atop your laptop OS like a normal app for labs and testing.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Type-1 (Bare-Metal) हाइपरवाइजर: सीधे हार्डवेयर पर इंस्टॉल होता है (जैसे VMware ESXi, Microsoft Hyper-V, KVM, Proxmox)।',
          en: 'Type-1 (Bare-Metal) Hypervisor: Runs directly on physical hardware (VMware ESXi, Hyper-V, KVM, Proxmox).',
        ),
        BilingualText(
          hi: 'Type-2 (Hosted) हाइपरवाइजर: किसी मौजूदा होस्ट OS के ऊपर चलता है (जैसे VirtualBox, VMware Workstation)।',
          en: 'Type-2 (Hosted) Hypervisor: Runs as an application atop a host OS (VirtualBox, VMware Workstation).',
        ),
        BilingualText(
          hi: 'कंटेनराइजेशन (Docker) हाइपरवाइजर से हल्का है क्योंकि यह होस्ट OS का कर्नेल साझा करता है।',
          en: 'Containers (Docker) are lighter than VMs because they share the host OS kernel instead of booting a full guest OS.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n11',
      tag: BilingualText(hi: 'Linux', en: 'Linux'),
      heading: BilingualText(
        hi: '11. Linux डायरेक्टरी हायरार्की और शेल बेसिक्स',
        en: '11. Linux Directory Hierarchy & Shell Basics',
      ),
      content: BilingualText(
        hi: 'Linux में सभी फाइलें और डिवाइस एक एकल रूट डायरेक्टरी `/` के नीचे ट्री संरचना में व्यवस्थित होते हैं। Windows के विपरीत यहां `C:\\` या `D:\\` ड्राइव अक्षर नहीं होते। प्रमुख सिस्टम डायरेक्टरी में `/etc` (कॉन्फिगरेशन फाइलें), `/home` (यूजर डेटा), `/bin` (आवश्यक कमांड), `/var` (लॉग्स व डायनामिक डेटा), और `/proc` (वर्चुअल कर्नेल व प्रोसेस जानकारी) शामिल हैं। Bash शेल में पाइप (`|`) और रीडायरेक्शन (`>`, `>>`) द्वारा शक्तिशाली कमांड श्रृंखलाएं बनाई जाती हैं।',
        en: 'Linux organizes every file, directory, and hardware device under a single root hierarchy `/` rather than drive letters like `C:\\`. Key directories include `/etc` (configuration files), `/home` (user files), `/bin` (essential binaries), `/var` (logs and variable data), and `/proc` (virtual kernel/process runtime info). The Bash shell uses pipes (`|`) and redirection (`>`, `>>`) to chain commands efficiently.',
        simpleHi: 'Linux में Windows की तरह `C:\\` या `D:\\` ड्राइव नहीं होतीं—यहाँ हर चीज़ एक ही पेड़ की जड़ `/` (root) के नीचे रहती है। असली ऑफिस वर्क में ये फोल्डर बार-बार मिलेंगे: `/etc` में सेटिंग्स, `/home` में यूज़र्स का डेटा, `/var/log` में एरर लॉग्स, और `/proc` में चल रहे सिस्टम की लाइव जानकारी। और असली मैजिक है Bash पाइप (`|`)—इससे एक कमांड का रिजल्ट सीधे दूसरे कमांड को भेजकर मिनटों का काम सेकंडों में कर सकते हैं।',
        simpleEn: 'Forget `C:\\` and `D:\\`—in Linux, literally everything starts from one single root directory `/`. In real server work, you\'ll live in `/etc` (configs), `/home` (user data), `/var/log` (logs), and `/proc` (live kernel/process stats). The real superpower of Bash is piping (`|`) and redirection (`>`, `>>`): you can snap small commands together like LEGO bricks to filter massive logs in one line.',
      ),
      codeSnippet:
          'pwd                 # Print current working directory\nls -la              # List all files including hidden with permissions\ncd /var/log         # Change directory to system logs\ngrep -i "error" syslog | tail -n 10\nps aux | grep nginx # Inspect running nginx processes\ndf -h && free -h    # Check disk usage and RAM in human-readable form',
      keyPoints: [
        BilingualText(
          hi: 'पाइप (`|`) पहले कमांड के आउटपुट को दूसरे कमांड के इनपुट के रूप में भेजता है।',
          en: 'The pipe (`|`) passes standard output of one command as standard input to the next.',
        ),
        BilingualText(
          hi: '`>` फाइल को ओवरराइट करता है जबकि `>>` अंत में डेटा जोड़ता (Append) है।',
          en: '`>` overwrites the target file, whereas `>>` appends output safely.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n12',
      tag: BilingualText(hi: 'सुरक्षा', en: 'Permissions'),
      heading: BilingualText(
        hi: '12. Linux फाइल परमिशन और प्रोसेस नियंत्रण',
        en: '12. Linux File Permissions & Process Control',
      ),
      content: BilingualText(
        hi: 'Linux एक मल्टी-यूजर सिस्टम है, इसलिए प्रत्येक फाइल और डायरेक्टरी पर तीन स्तरों की अनुमतियां होती हैं: Owner (u), Group (g), और Others (o)। हर स्तर पर तीन अधिकार दिए जाते हैं: Read (r = 4), Write (w = 2), और Execute (x = 1)। `chmod` कमांड से परमिशन, `chown` से ओनरशिप, और `kill` या `systemctl` से प्रोसेस व बैकग्राउंड सेवाएं नियंत्रित की जाती हैं।',
        en: 'As a multi-user OS, Linux enforces permissions across three scopes: Owner (u), Group (g), and Others (o). Each scope supports Read (r = 4), Write (w = 2), and Execute (x = 1). Administrators adjust permissions with `chmod`, ownership with `chown`, and manage processes or services using `kill` and `systemctl`.',
        simpleHi: 'क्योंकि Linux सर्वर पर एक साथ कई लोग काम करते हैं, इसलिए हर फाइल पर तीन ताले होते हैं: Owner (मालिक), Group (टीम), और Others (बाकी दुनिया)। नंबर याद रखना बहुत आसान है—Read = 4, Write = 2, Execute = 1। बस जोड़ दो! `755` का मतलब मालिक को सब अधिकार (4+2+1=7), और बाकी सबको सिर्फ देखने-चलाने का (4+1=5)। फाइल की परमिशन `chmod` से, मालिक `chown` से, और अटके हुए प्रोसेस `kill` या `systemctl` से संभाले जाते हैं।',
        simpleEn: 'Since many users can share one Linux server, every file tracks access for three crowds: Owner, Group, and Others. Memorize three tiny numbers—Read (4), Write (2), Execute (1)—and just add them up! `chmod 755` gives the owner full power (7) and everyone else read+run (5). Use `chown` to switch ownership, and `kill` or `systemctl` to tame misbehaving processes and services.',
      ),
      codeSnippet:
          'chmod 755 deploy.sh       # rwxr-xr-x (Owner full, others read+exec)\nchmod 600 id_rsa          # rw------- (Private key protection)\nsudo chown user:staff f   # Change owner and group\nkill -15 1234             # Graceful SIGTERM termination\nkill -9 1234              # Forceful SIGKILL termination',
      keyPoints: [
        BilingualText(
          hi: '`chmod 755` का अर्थ: Owner=7 (4+2+1), Group=5 (4+1), Others=5 (4+1)।',
          en: '`chmod 755` translates to Owner=7 (rwx), Group=5 (r-x), Others=5 (r-x).',
        ),
        BilingualText(
          hi: 'सामान्यतः पहले `SIGTERM` (15) का उपयोग करें ताकि प्रोसेस सुरक्षित बंद हो।',
          en: 'Prefer `SIGTERM` (15) before `SIGKILL` (9) so processes can flush buffers and exit cleanly.',
        ),
      ],
    ),
    NoteSection(
      id: 'adca_1_n13',
      tag: BilingualText(hi: 'बूटिंग', en: 'Boot Process'),
      heading: BilingualText(
        hi: '13. UEFI/BIOS बूट प्रक्रिया और systemd',
        en: '13. UEFI/BIOS Boot Sequence & systemd',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर ऑन करते समय सबसे पहले फर्मवेयर (UEFI या लेगेसी BIOS) POST (Power-On Self-Test) चलाकर हार्डवेयर की जांच करता है। इसके बाद वह बूटलोडर (जैसे Linux में GRUB2 या Windows Boot Manager) को लोड करता है। बूटलोडर OS कर्नेल और प्रारंभिक RAM डिस्क (initramfs) को मेमोरी में लोड करता है। अंततः कर्नेल PID 1 प्रोसेस—आधुनिक Linux में `systemd`—शुरू करता है जो नेटवर्किंग, लॉगिंग और ग्राफिकल डेस्कटॉप जैसी सेवाएं चालू करता है।',
        en: 'On power-up, firmware (UEFI or legacy BIOS) executes POST (Power-On Self-Test) to verify hardware integrity. It then loads the bootloader (GRUB2 on Linux, Windows Boot Manager on Windows), which places the OS kernel and initial RAM disk (initramfs) into memory. Finally, the kernel launches PID 1—`systemd` on modern Linux distributions—to start networking, logging, and user sessions.',
        simpleHi: 'पावर बटन दबाते ही लॉगिन स्क्रीन तक 4-स्टेप की रिले रेस होती है। पहले UEFI/BIOS उठकर POST से चेक करता है कि RAM, कीबोर्ड और डिस्क सही हैं या नहीं। फिर वह कमान Bootloader (GRUB2 / Windows Boot Manager) को देता है। Bootloader असली Kernel और `initramfs` को RAM में डालता है। आखिर में Kernel पहला बॉस प्रोसेस PID 1 (`systemd`) चलाता है, जो Wi-Fi, लॉग्स और आपका डेस्कटॉप चालू कर देता है।',
        simpleEn: 'From pressing power to seeing your login screen is a fast 4-step relay race. First, UEFI/BIOS wakes up and runs POST to verify your hardware works. Next, it hands off to the bootloader (like GRUB2 or Windows Boot Manager), which loads the kernel and `initramfs` into RAM. Finally, the kernel starts PID 1 (`systemd` on modern Linux), which spins up networking, logs, and your desktop.',
      ),
      steps: [
        BilingualText(hi: 'Power On -> UEFI/BIOS POST हार्डवेयर जांच।', en: 'Power On -> UEFI/BIOS executes POST checks.'),
        BilingualText(hi: 'बूटलोडर (GRUB2) चयन और लोडिंग।', en: 'Bootloader (GRUB2) loads selected OS configuration.'),
        BilingualText(hi: 'कर्नेल व initramfs मेमोरी में अनपैक होते हैं।', en: 'Kernel and initramfs unpack into RAM and mount root FS.'),
        BilingualText(hi: '`systemd` (PID 1) सिस्टम सेवाएं व लॉगिन स्क्रीन शुरू करता है।', en: '`systemd` (PID 1) brings up services and the login prompt.'),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'कर्नेल (Kernel)', en: 'Kernel'),
      definition: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम का मुख्य प्रोग्राम जो हार्डवेयर संसाधनों और प्रोसेस सुरक्षा का प्रत्यक्ष नियंत्रण करता है।',
        en: 'The central privileged program of an OS managing hardware resources, memory, and process scheduling.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'कॉन्टेक्स्ट स्विच (Context Switch)', en: 'Context Switch'),
      definition: BilingualText(
        hi: 'एक प्रोसेस की रजिस्टर व PCB स्थिति सहेजकर दूसरे प्रोसेस की स्थिति CPU में लोड करने की क्रिया।',
        en: 'Saving the execution state of one process/thread and restoring another so multiple tasks share a CPU.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वर्चुअल मेमोरी (Virtual Memory)', en: 'Virtual Memory'),
      definition: BilingualText(
        hi: 'RAM और डिस्क स्वैप स्पेस को मिलाकर प्रत्येक प्रोसेस को बड़ा व सुरक्षित एड्रेस स्पेस देने वाली तकनीक।',
        en: 'A memory management abstraction combining RAM and disk swap space to provide isolated address spaces.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'पेज फॉल्ट (Page Fault)', en: 'Page Fault'),
      definition: BilingualText(
        hi: 'एक इंटरप्ट जो तब उत्पन्न होता है जब प्रोसेस ऐसा मेमोरी पेज एक्सेस करता है जो अभी RAM में लोड नहीं है।',
        en: 'A trap raised when a program references a virtual memory page not currently resident in physical RAM.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'थ्रैशिंग (Thrashing)', en: 'Thrashing'),
      definition: BilingualText(
        hi: 'अत्यधिक पेज स्वैपिंग की वह स्थिति जिसमें उपयोगी प्रोसेसिंग रुक-सी जाती है और CPU उपयोगिता गिर जाती है।',
        en: 'Severe slowdown caused by continuous swapping between RAM and disk due to insufficient physical frames.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'हाइपरवाइजर (Hypervisor)', en: 'Hypervisor'),
      definition: BilingualText(
        hi: 'वह सॉफ्टवेयर या फर्मवेयर जो एक होस्ट मशीन पर कई वर्चुअल मशीनें बनाता और संचालित करता है।',
        en: 'Software or firmware (VMM) that creates, isolates, and manages virtual machines on a physical host.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'इनोड (Inode)', en: 'Inode'),
      definition: BilingualText(
        hi: 'Linux फाइल सिस्टम का डेटा स्ट्रक्चर जो फाइल के अधिकार, आकार और डिस्क ब्लॉक पते रखता है।',
        en: 'Index node in Unix/Linux file systems storing file metadata and pointers to disk data blocks.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'TLB', en: 'TLB (Translation Lookaside Buffer)'),
      definition: BilingualText(
        hi: 'CPU MMU के भीतर एक उच्च-गति कैश जो हाल के वर्चुअल-से-फिजिकल पेज अनुवादों को सहेजता है।',
        en: 'A high-speed associative cache inside the MMU that speeds up virtual-to-physical address translation.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'प्रोसेस बनाम थ्रेड की तुलना',
        en: 'Process vs Thread Comparison',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'प्रोसेस (Process)', en: 'Process'),
        BilingualText(hi: 'थ्रेड (Thread)', en: 'Thread'),
      ],
      rows: [
        [
          BilingualText(hi: 'मेमोरी स्पेस', en: 'Memory Space'),
          BilingualText(hi: 'अलग (Isolated) एड्रेस स्पेस', en: 'Isolated address space'),
          BilingualText(hi: 'पैरेंट प्रोसेस के साथ साझा', en: 'Shared with parent process'),
        ],
        [
          BilingualText(hi: 'कॉन्टेक्स्ट स्विच', en: 'Context Switch'),
          BilingualText(hi: 'धीमा (TLB फ्लश आवश्यक)', en: 'Slower (requires TLB flush)'),
          BilingualText(hi: 'तेज़ (समान पेज टेबल)', en: 'Fast (same page table)'),
        ],
        [
          BilingualText(hi: 'संचार (IPC)', en: 'Communication'),
          BilingualText(hi: 'पाइप, सॉकेट या शेयर्ड मेमोरी आवश्यक', en: 'Needs pipes, sockets, or IPC'),
          BilingualText(hi: 'साझा ग्लोबल वेरिएबल से प्रत्यक्ष', en: 'Direct via shared memory'),
        ],
        [
          BilingualText(hi: 'क्रैश प्रभाव', en: 'Fault Isolation'),
          BilingualText(hi: 'अन्य प्रोसेस सुरक्षित रहते हैं', en: 'Other processes remain unaffected'),
          BilingualText(hi: 'पूरा प्रोसेस क्रैश हो सकता है', en: 'Can crash the entire process'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'Type-1 बनाम Type-2 हाइपरवाइजर',
        en: 'Type-1 vs Type-2 Hypervisor',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Type-1 (Bare-Metal)', en: 'Type-1 (Bare-Metal)'),
        BilingualText(hi: 'Type-2 (Hosted)', en: 'Type-2 (Hosted)'),
      ],
      rows: [
        [
          BilingualText(hi: 'स्थापना परत', en: 'Installation Layer'),
          BilingualText(hi: 'सीधे फिजिकल हार्डवेयर पर', en: 'Directly on physical hardware'),
          BilingualText(hi: 'होस्ट ऑपरेटिंग सिस्टम के ऊपर', en: 'On top of a host OS'),
        ],
        [
          BilingualText(hi: 'प्रदर्शन', en: 'Performance'),
          BilingualText(hi: 'उच्च (कम ओवरहेड)', en: 'High (minimal overhead)'),
          BilingualText(hi: 'मध्यम (OS परत का ओवरहेड)', en: 'Moderate (host OS overhead)'),
        ],
        [
          BilingualText(hi: 'मुख्य उपयोग', en: 'Primary Use'),
          BilingualText(hi: 'डेटा सेंटर व क्लाउड सर्वर', en: 'Data centers & enterprise cloud'),
          BilingualText(hi: 'डेस्कटॉप टेस्टिंग व शिक्षा', en: 'Desktop labs & development'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Examples'),
          BilingualText(hi: 'ESXi, Hyper-V, KVM, Proxmox', en: 'ESXi, Hyper-V, KVM, Proxmox'),
          BilingualText(hi: 'VirtualBox, VMware Workstation', en: 'VirtualBox, VMware Workstation'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'प्रोसेस स्टेट ट्रांजिशन आरेख',
        en: 'Process State Transition Diagram',
      ),
      ascii: '''[New] --admitted--> [Ready] <--interrupt-- [Running] --exit--> [Terminated]
                      ^  |                   |
                      |  +----dispatched---->|
                  I/O done             I/O or wait
                      |                      |
                      +<---- [Waiting] <-----+''',
      caption: BilingualText(
        hi: 'प्रोसेस अपने जीवनकाल में New, Ready, Running, Waiting और Terminated अवस्थाओं के बीच बदलता रहता है।',
        en: 'Lifecycle transitions of a process from creation through scheduling, blocking, and termination.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'पेजिंग और TLB एड्रेस ट्रांसलेशन फ्लो',
        en: 'Paging & TLB Address Translation Flow',
      ),
      ascii: '''[CPU] -> (Page# | Offset)
            |
            v
        [  TLB  ] --hit--> [Frame# | Offset] -> [Physical RAM]
            |
          miss
            v
      [Page Table] --valid=1--> update TLB & access RAM
            |
         valid=0
            v
     [Page Fault Trap] -> OS loads page from Disk Swap''',
      caption: BilingualText(
        hi: 'MMU पहले TLB कैश जांचता है और केवल मिस होने पर मुख्य मेमोरी में पेज टेबल देखता है।',
        en: 'MMU probes the TLB first, falling back to the Page Table and disk swap on a fault.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + Shift + Esc : Open Windows Task Manager directly',
    'Win + X : Open Power User / Admin menu in Windows',
    'ps aux : List all running processes in Linux',
    'top / htop : Monitor live CPU, RAM, and load average',
    'free -h : Display RAM and swap memory usage',
    'df -h : Check mounted disk space usage',
    'chmod 755 file : Set rwxr-xr-x permissions',
    'sudo systemctl status <svc> : Check Linux service health',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कर्नेल यूजर मोड और कर्नेल मोड के माध्यम से हार्डवेयर सुरक्षा सुनिश्चित करता है।',
      en: 'The kernel protects hardware integrity via dual-mode execution and system calls.',
    ),
    BilingualText(
      hi: 'प्रोसेस अलग मेमोरी स्पेस रखते हैं जबकि थ्रेड अपने पैरेंट प्रोसेस की मेमोरी साझा करते हैं।',
      en: 'Processes isolate memory; threads share memory within the same process for fast switching.',
    ),
    BilingualText(
      hi: 'Round Robin इंटरैक्टिव सिस्टम के लिए और SJF न्यूनतम औसत वेटिंग टाइम के लिए उपयुक्त है।',
      en: 'Round Robin suits interactive workloads while SJF minimizes average waiting time.',
    ),
    BilingualText(
      hi: 'डेडलॉक रोकने के लिए कॉफमैन की चार में से किसी एक शर्त को तोड़ना आवश्यक है।',
      en: 'Breaking any one of the four Coffman conditions prevents deadlock.',
    ),
    BilingualText(
      hi: 'वर्चुअल मेमोरी पेजिंग का उपयोग करती है; अत्यधिक स्वैपिंग से थ्रैशिंग उत्पन्न होती है।',
      en: 'Virtual memory relies on paging; excessive swapping triggers severe thrashing.',
    ),
    BilingualText(
      hi: 'Type-1 हाइपरवाइजर सीधे हार्डवेयर पर चलते हैं जबकि Type-2 होस्ट OS पर निर्भर होते हैं।',
      en: 'Type-1 hypervisors run bare-metal; Type-2 hypervisors run atop a host OS.',
    ),
    BilingualText(
      hi: 'Linux में फाइलें `/` रूट के अंतर्गत होती हैं और `chmod` से ऑक्टल परमिशन नियंत्रित होती है।',
      en: 'Linux roots everything at `/` and governs access via numeric `chmod` permissions.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'adca_1_p1',
      title: BilingualText(
        hi: 'Linux प्रोसेस, मेमोरी और परमिशन विश्लेषण',
        en: 'Linux Process, Memory & Permission Audit',
      ),
      objective: BilingualText(
        hi: 'टर्मिनल कमांड द्वारा सिस्टम संसाधनों का निरीक्षण और फाइल परमिशन सेट करना सीखना।',
        en: 'Inspect live system resources and configure file permissions using standard Linux commands.',
      ),
      toolName: 'Ubuntu Linux / WSL2 / Termux',
      duration: '30 mins',
      steps: [
        BilingualText(
          hi: 'टर्मिनल खोलें और `uname -a && free -h && df -h` चलाकर कर्नेल, RAM व स्टोरेज देखें।',
          en: 'Open terminal and run `uname -a && free -h && df -h` to inspect kernel, RAM, and disk.',
        ),
        BilingualText(
          hi: '`mkdir lab1 && cd lab1` चलाकर एक टेक्स्ट फाइल `report.sh` बनाएं।',
          en: 'Create workspace with `mkdir lab1 && cd lab1` and create a script file `report.sh`.',
        ),
        BilingualText(
          hi: '`chmod 750 report.sh` लागू करें और `ls -l report.sh` से `-rwxr-x---` की पुष्टि करें।',
          en: 'Apply `chmod 750 report.sh` and confirm `-rwxr-x---` via `ls -l report.sh`.',
        ),
        BilingualText(
          hi: '`ps aux | head -n 15` द्वारा शीर्ष चल रहे प्रोसेस और उनके PID दर्ज करें।',
          en: 'Run `ps aux | head -n 15` to record active processes, PIDs, and memory usage.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'सिस्टम रिपोर्ट स्क्रिप्ट सही परमिशन के साथ चलेगी और कर्नेल/मेमोरी स्थिति प्रदर्शित करेगी।',
        en: 'Executable script running with verified permissions plus a documented snapshot of system resources.',
      ),
    ),
    PracticalTask(
      id: 'adca_1_p2',
      title: BilingualText(
        hi: 'VirtualBox में Type-2 वर्चुअल मशीन सेटअप',
        en: 'Type-2 Virtual Machine Setup in VirtualBox',
      ),
      objective: BilingualText(
        hi: 'होस्ट OS पर वर्चुअल CPU, RAM और नेटवर्किंग कॉन्फिगर करके गेस्ट Linux VM बनाना।',
        en: 'Provision a guest Linux VM by allocating virtual CPU cores, RAM, and NAT networking.',
      ),
      toolName: 'Oracle VirtualBox',
      duration: '45 mins',
      steps: [
        BilingualText(
          hi: 'VirtualBox में New पर क्लिक करें और Ubuntu Server ISO चुनें।',
          en: 'Click New in VirtualBox and attach a lightweight Ubuntu Server ISO image.',
        ),
        BilingualText(
          hi: '2 vCPU, 2048 MB RAM और 20 GB डायनामिक VDI डिस्क आवंटित करें।',
          en: 'Allocate 2 vCPUs, 2048 MB RAM, and a 20 GB dynamically allocated VDI disk.',
        ),
        BilingualText(
          hi: 'VM बूट कर इंस्टॉलेशन पूरा करें और एक स्नैपशॉट (Snapshot) सहेजें।',
          en: 'Boot the VM, finish installation, and capture a clean recovery snapshot.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'एक कार्यशील Linux वर्चुअल मशीन जिसका बैकअप स्नैपशॉट तैयार हो।',
        en: 'Bootable guest Linux VM with a verified rollback snapshot.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr1',
      title: BilingualText(
        hi: 'ऑटोमेटेड Linux सिस्टम हेल्थ मॉनिटर स्क्रिप्ट',
        en: 'Automated Linux System Health Monitor Script',
      ),
      summary: BilingualText(
        hi: 'एक Bash स्क्रिप्ट जो CPU लोड, RAM उपयोग, स्वैप स्थिति, डिस्क स्पेस और शीर्ष 5 प्रोसेस को टाइमस्टैम्प के साथ लॉग फाइल में सहेजे।',
        en: 'Build a Bash script that logs CPU load, RAM/swap utilization, disk usage, and the top 5 memory-consuming processes with timestamps.',
      ),
      difficulty: 'Intermediate',
      estimatedHours: '3 Hours',
      technologies: ['Linux Bash', 'cron', 'ps/free/df', 'grep/awk'],
      deliverables: [
        BilingualText(hi: 'निष्पादन योग्य `health_check.sh` स्क्रिप्ट।', en: 'Executable `health_check.sh` script.'),
        BilingualText(hi: 'सैम्पल लॉग आउटपुट फाइल `health.log`।', en: 'Sample log output file `health.log`.'),
      ],
      steps: [
        BilingualText(hi: 'स्क्रिप्ट हेडर (`#!/bin/bash`) और टाइमस्टैम्प वेरिएबल लिखें।', en: 'Add shebang (`#!/bin/bash`) and timestamp variable.'),
        BilingualText(hi: '`free -h`, `df -h`, और `uptime` आउटपुट को लॉग फाइल में अपेंड करें।', en: 'Append `free -h`, `df -h`, and `uptime` output to the log file.'),
        BilingualText(hi: '`ps aux --sort=-%mem | head -n 6` जोड़ें।', en: 'Capture top 5 memory processes using `ps aux --sort=-%mem | head -n 6`.'),
        BilingualText(hi: '`chmod +x health_check.sh` लगाकर परीक्षण करें।', en: 'Make executable with `chmod +x health_check.sh` and verify log generation.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि Linux में किसी फाइल की परमिशन `-rwxr--r--` है, तो उसका ऑक्टल मान क्या होगा और कौन उसे संपादित कर सकता है?',
        en: 'If a Linux file displays permissions `-rwxr--r--`, what is its octal value and who can modify it?',
      ),
      answer: BilingualText(
        hi: 'ऑक्टल मान 744 है (Owner: rwx=7, Group: r--=4, Others: r--=4)। केवल फाइल का Owner ही इसे संपादित और निष्पादित कर सकता है; Group और Others केवल पढ़ सकते हैं।',
        en: 'Its octal value is 744 (Owner: rwx=7, Group: r--=4, Others: r--=4). Only the Owner can modify or execute the file; Group and Others have read-only access.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'चार प्रोसेस P1..P4 के लिए Arrival=0 और Burst Time क्रमशः 5, 3, 8, 6 ms हैं। FCFS में औसत वेटिंग टाइम निकालें।',
        en: 'Given four processes P1..P4 arriving at 0 ms with Burst Times 5, 3, 8, and 6 ms, compute average Waiting Time under FCFS.',
      ),
      answer: BilingualText(
        hi: 'वेटिंग टाइम: P1=0, P2=5, P3=8, P4=16 ms। कुल = 0+5+8+16 = 29 ms। औसत वेटिंग टाइम = 29 / 4 = 7.25 ms।',
        en: 'Waiting times: P1=0, P2=5, P3=8, P4=16 ms. Sum = 29 ms. Average Waiting Time = 29 / 4 = 7.25 ms.',
      ),
      marks: 4,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'थ्रैशिंग होने पर Task Manager या `htop` में आप कौन-से दो लक्षण देखेंगे?',
        en: 'Which two symptoms in Task Manager or `htop` confirm that a system is thrashing?',
      ),
      answer: BilingualText(
        hi: '1) RAM लगभग 95–100% भरी होगी और Swap/Pagefile उपयोग तेज़ी से बढ़ेगा। 2) डिस्क I/O 100% के करीब होगा जबकि वास्तविक CPU उपयोग बहुत कम हो सकता है।',
        en: '1) RAM near 95–100% full with rapidly climbing Swap/Pagefile activity. 2) Disk I/O pinned near 100% while useful CPU utilization drops steeply.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'adca_1_q1',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Linux ऑपरेटिंग सिस्टम किस प्रकार के कर्नेल आर्किटेक्चर का उपयोग करता है?',
        en: 'Which kernel architecture does the Linux operating system primarily use?',
      ),
      options: [
        BilingualText(hi: 'शुद्ध माइक्रोकर्नेल', en: 'Pure Microkernel'),
        BilingualText(hi: 'मॉड्यूलर मोनोलिथिक कर्नेल', en: 'Modular Monolithic Kernel'),
        BilingualText(hi: 'एक्सोकर्नेल', en: 'Exokernel'),
        BilingualText(hi: 'नैनोकर्नेल', en: 'Nanokernel'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Linux एक मोनोलिथिक कर्नेल है जो गति के लिए एक ही एड्रेस स्पेस में चलता है और लोडेबल कर्नेल मॉड्यूल (LKM) का समर्थन करता है।',
        en: 'Linux uses a monolithic kernel for high performance with dynamic loadable kernel module (LKM) support.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q2',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा घटक किसी प्रोसेस के थ्रेड्स के बीच साझा नहीं होता?',
        en: 'Which component is NOT shared among threads of the same process?',
      ),
      options: [
        BilingualText(hi: 'हीप मेमोरी (Heap)', en: 'Heap memory'),
        BilingualText(hi: 'खुली फाइलें (Open Files)', en: 'Open file descriptors'),
        BilingualText(hi: 'थ्रेड स्टैक (Stack)', en: 'Thread stack'),
        BilingualText(hi: 'कोड सेक्शन (Text)', en: 'Code (Text) segment'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'प्रत्येक थ्रेड का अपना अलग स्टैक, प्रोग्राम काउंटर और रजिस्टर सेट होता है, जबकि कोड, डेटा और हीप साझा होते हैं।',
        en: 'Each thread maintains its own private stack, program counter, and registers while sharing code, data, and heap.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q3',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा CPU शेड्यूलिंग एल्गोरिदम न्यूनतम औसत वेटिंग टाइम प्रदान करने के लिए सिद्ध है?',
        en: 'Which CPU scheduling algorithm guarantees the minimum possible average waiting time?',
      ),
      options: [
        BilingualText(hi: 'FCFS', en: 'FCFS'),
        BilingualText(hi: 'Round Robin', en: 'Round Robin'),
        BilingualText(hi: 'Shortest Job First (SJF)', en: 'Shortest Job First (SJF)'),
        BilingualText(hi: 'LIFO', en: 'LIFO'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'SJF सबसे छोटे बस्ट टाइम वाले प्रोसेस को पहले चलाकर औसत वेटिंग टाइम को गणितीय रूप से न्यूनतम रखता है।',
        en: 'SJF minimizes average waiting time by executing jobs with the shortest next CPU burst first.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q4',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Round Robin शेड्यूलिंग में यदि टाइम क्वांटम बहुत बड़ा हो जाए, तो यह किसके समान व्यवहार करता है?',
        en: 'When the Time Quantum in Round Robin scheduling becomes very large, it behaves like:',
      ),
      options: [
        BilingualText(hi: 'FCFS', en: 'FCFS'),
        BilingualText(hi: 'SJF', en: 'SJF'),
        BilingualText(hi: 'Priority Scheduling', en: 'Priority Scheduling'),
        BilingualText(hi: 'SRTF', en: 'SRTF'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'बहुत बड़े टाइम क्वांटम में हर प्रोसेस अपनी पहली बारी में ही पूरा हो जाता है, जो FCFS के समान है।',
        en: 'If the time quantum exceeds the longest burst time, every job finishes in a single turn like FCFS.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q5',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'यूजर मोड से कर्नेल मोड में सुरक्षित प्रवेश किसके माध्यम से होता है?',
        en: 'How does a user program safely request a privileged service from the kernel?',
      ),
      options: [
        BilingualText(hi: 'सिस्टम कॉल (System Call)', en: 'System Call'),
        BilingualText(hi: 'डायरेक्ट पॉइंटर जंप', en: 'Direct pointer jump'),
        BilingualText(hi: 'BIOS रीबूट', en: 'BIOS reboot'),
        BilingualText(hi: 'कैश फ्लश', en: 'Cache flush'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सिस्टम कॉल एक नियंत्रित सॉफ्टवेयर इंटरप्ट (Trap) के जरिए यूजर मोड से कर्नेल मोड में स्विच कराता है।',
        en: 'A System Call invokes a controlled software trap to switch execution safely into Kernel Mode.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q6',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Convoy Effect किस शेड्यूलिंग एल्गोरिदम की प्रमुख समस्या है?',
        en: 'The Convoy Effect is a well-known drawback of which scheduling algorithm?',
      ),
      options: [
        BilingualText(hi: 'SRTF', en: 'SRTF'),
        BilingualText(hi: 'FCFS', en: 'FCFS'),
        BilingualText(hi: 'Round Robin', en: 'Round Robin'),
        BilingualText(hi: 'Multilevel Queue', en: 'Multilevel Queue'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'FCFS में एक लंबा CPU-बाउंड प्रोसेस सभी छोटे प्रोसेसों को अपने पीछे रोक देता है, इसे Convoy Effect कहते हैं।',
        en: 'In FCFS, short jobs stuck waiting behind one very long CPU-bound job create the Convoy Effect.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q7',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'लॉजिकल एड्रेस को फिजिकल एड्रेस में बदलने वाला हार्डवेयर यूनिट कौन-सा है?',
        en: 'Which hardware unit translates logical addresses into physical RAM addresses?',
      ),
      options: [
        BilingualText(hi: 'ALU', en: 'ALU'),
        BilingualText(hi: 'MMU', en: 'MMU'),
        BilingualText(hi: 'FPU', en: 'FPU'),
        BilingualText(hi: 'RTC', en: 'RTC'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Memory Management Unit (MMU) रनटाइम पर वर्चुअल पतों को वास्तविक RAM पतों में अनुवादित करता है।',
        en: 'The Memory Management Unit (MMU) handles dynamic virtual-to-physical address translation.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q8',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी कॉफमैन की चार डेडलॉक शर्तों में से नहीं है?',
        en: 'Which of the following is NOT one of Coffman\'s four deadlock conditions?',
      ),
      options: [
        BilingualText(hi: 'Mutual Exclusion', en: 'Mutual Exclusion'),
        BilingualText(hi: 'Circular Wait', en: 'Circular Wait'),
        BilingualText(hi: 'Hold and Wait', en: 'Hold and Wait'),
        BilingualText(hi: 'Preemptive Paging', en: 'Preemptive Paging'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'चार शर्तें हैं: Mutual Exclusion, Hold and Wait, No Preemption और Circular Wait।',
        en: 'The four necessary conditions are Mutual Exclusion, Hold and Wait, No Preemption, and Circular Wait.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q9',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Priority Scheduling में Starvation की समस्या को दूर करने के लिए किस तकनीक का उपयोग होता है?',
        en: 'Which technique resolves Starvation in Priority Scheduling?',
      ),
      options: [
        BilingualText(hi: 'Aging', en: 'Aging'),
        BilingualText(hi: 'Swapping', en: 'Swapping'),
        BilingualText(hi: 'Thrashing', en: 'Thrashing'),
        BilingualText(hi: 'Spooling', en: 'Spooling'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'Aging लंबे समय से प्रतीक्षा कर रहे प्रोसेस की प्राथमिकता धीरे-धीरे बढ़ाती है ताकि उसे अंततः CPU मिले।',
        en: 'Aging gradually boosts the priority of processes waiting for a long time in the ready queue.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q10',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'पेजिंग किस प्रकार के विखंडन (Fragmentation) को समाप्त करती है?',
        en: 'Which type of fragmentation is eliminated by paging?',
      ),
      options: [
        BilingualText(hi: 'आंतरिक विखंडन (Internal)', en: 'Internal Fragmentation'),
        BilingualText(hi: 'बाहरी विखंडन (External)', en: 'External Fragmentation'),
        BilingualText(hi: 'नेटवर्क विखंडन', en: 'Network Fragmentation'),
        BilingualText(hi: 'फाइल डुप्लीकेशन', en: 'File Duplication'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'सभी फ्रेम समान आकार के होने से कोई भी खाली फ्रेम किसी भी पेज को रख सकता है, अतः बाहरी विखंडन नहीं होता।',
        en: 'Fixed-size pages fit into any free frame, eliminating External Fragmentation completely.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q11',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'कौन-सा पेज रिप्लेसमेंट एल्गोरिदम Belady\'s Anomaly से प्रभावित हो सकता है?',
        en: 'Which page replacement algorithm can suffer from Belady\'s Anomaly?',
      ),
      options: [
        BilingualText(hi: 'LRU', en: 'LRU'),
        BilingualText(hi: 'Optimal', en: 'Optimal'),
        BilingualText(hi: 'FIFO', en: 'FIFO'),
        BilingualText(hi: 'Clock-Pro', en: 'Clock-Pro'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'FIFO में फ्रेम की संख्या बढ़ाने पर भी कभी-कभी पेज फॉल्ट बढ़ जाते हैं; इसे Belady\'s Anomaly कहते हैं।',
        en: 'Under FIFO, granting more physical frames can paradoxically raise page faults (Belady\'s Anomaly).',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q12',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सा Type-1 (Bare-Metal) हाइपरवाइजर का उदाहरण है?',
        en: 'Which of the following is an example of a Type-1 (Bare-Metal) Hypervisor?',
      ),
      options: [
        BilingualText(hi: 'Oracle VirtualBox', en: 'Oracle VirtualBox'),
        BilingualText(hi: 'VMware Workstation Player', en: 'VMware Workstation Player'),
        BilingualText(hi: 'VMware ESXi', en: 'VMware ESXi'),
        BilingualText(hi: 'Parallels Desktop', en: 'Parallels Desktop'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'VMware ESXi बिना किसी होस्ट OS के सीधे सर्वर हार्डवेयर पर इंस्टॉल होता है।',
        en: 'VMware ESXi installs directly on bare-metal server hardware without requiring a general host OS.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q13',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'थ्रैशिंग (Thrashing) की स्थिति में सिस्टम के साथ क्या होता है?',
        en: 'What happens to a system experiencing thrashing?',
      ),
      options: [
        BilingualText(hi: 'CPU उपयोगिता 100% उपयोगी कार्य करती है', en: 'CPU executes 100% useful work'),
        BilingualText(hi: 'डिस्क स्वैपिंग अत्यधिक बढ़ जाती है और सिस्टम धीमा हो जाता है', en: 'Disk swapping spikes and useful work collapses'),
        BilingualText(hi: 'RAM पूरी तरह खाली हो जाती है', en: 'RAM becomes completely empty'),
        BilingualText(hi: 'सभी प्रोसेस तेज़ी से पूरे हो जाते हैं', en: 'All processes finish faster'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'थ्रैशिंग में OS लगातार पेज-इन व पेज-आउट में व्यस्त रहता है जिससे थ्रूपुट गिर जाता है।',
        en: 'Thrashing traps the OS in nonstop page swapping, causing throughput and responsiveness to collapse.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q14',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Linux में सिस्टम कॉन्फिगरेशन फाइलें सामान्यतः किस डायरेक्टरी में होती हैं?',
        en: 'In Linux, system-wide configuration files are normally stored in:',
      ),
      options: [
        BilingualText(hi: '/home', en: '/home'),
        BilingualText(hi: '/etc', en: '/etc'),
        BilingualText(hi: '/tmp', en: '/tmp'),
        BilingualText(hi: '/boot', en: '/boot'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`/etc` डायरेक्टरी में नेटवर्क, यूजर और सेवाओं की कॉन्फिगरेशन फाइलें रहती हैं।',
        en: 'The `/etc` directory holds host-specific configuration files for services and system settings.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q15',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Linux में `chmod 600 secret.key` कमांड का क्या अर्थ है?',
        en: 'What permissions does `chmod 600 secret.key` assign in Linux?',
      ),
      options: [
        BilingualText(hi: 'सभी यूजर पढ़ व लिख सकते हैं', en: 'Everyone can read and write'),
        BilingualText(hi: 'केवल Owner पढ़ व लिख सकता है; अन्य कोई नहीं', en: 'Only Owner can read and write; no access for others'),
        BilingualText(hi: 'Owner निष्पादित कर सकता है', en: 'Owner can execute only'),
        BilingualText(hi: 'केवल Group पढ़ सकता है', en: 'Only Group can read'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '6 = 4(read)+2(write), 0 = कोई अधिकार नहीं। अतः केवल Owner को rw- मिलता है।',
        en: '6 equals read (4) + write (2), giving `-rw-------` exclusively to the file owner.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q16',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'आधुनिक Linux में बूट होने के बाद PID 1 वाला पहला यूजर-स्पेस प्रोसेस कौन-सा होता है?',
        en: 'Which user-space process normally runs with PID 1 on modern Linux distributions?',
      ),
      options: [
        BilingualText(hi: 'bash', en: 'bash'),
        BilingualText(hi: 'systemd', en: 'systemd'),
        BilingualText(hi: 'cron', en: 'cron'),
        BilingualText(hi: 'sshd', en: 'sshd'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: '`systemd` आधुनिक Linux में मुख्य init सिस्टम (PID 1) है जो सभी सेवाएं शुरू और मॉनिटर करता है।',
        en: '`systemd` acts as the init daemon (PID 1), starting and supervising all system services.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q17',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Linux फाइल सिस्टम में फाइल का मेटाडेटा (आकार, परमिशन, ब्लॉक पॉइंटर) कहाँ संग्रहीत होता है?',
        en: 'Where does a Linux file system store file metadata such as permissions and block pointers?',
      ),
      options: [
        BilingualText(hi: 'Inode में', en: 'In an Inode'),
        BilingualText(hi: 'MBR में', en: 'In the MBR'),
        BilingualText(hi: 'Swap फाइल में', en: 'In Swap space'),
        BilingualText(hi: 'TLB में', en: 'In the TLB'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'प्रत्येक फाइल का एक इनोड होता है जिसमें परमिशन, ओनर, टाइमस्टैम्प और डेटा ब्लॉक एड्रेस होते हैं।',
        en: 'Each file is represented by an Inode containing its metadata and pointers to physical data blocks.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q18',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Banker\'s Algorithm का मुख्य उद्देश्य क्या है?',
        en: 'What is the primary purpose of Banker\'s Algorithm?',
      ),
      options: [
        BilingualText(hi: 'मेमोरी कम्प्रेशन', en: 'Memory compression'),
        BilingualText(hi: 'डेडलॉक से बचाव (Deadlock Avoidance)', en: 'Deadlock Avoidance'),
        BilingualText(hi: 'डिस्क डीफ्रैग्मेंटेशन', en: 'Disk defragmentation'),
        BilingualText(hi: 'नेटवर्क रूटिंग', en: 'Network routing'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'Banker\'s Algorithm संसाधन देने से पहले सुरक्षित अनुक्रम (Safe Sequence) की जांच कर डेडलॉक से बचाता है।',
        en: 'Banker\'s Algorithm simulates allocations to verify a safe state before granting resources.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q19',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Turnaround Time (TAT) का सही सूत्र कौन-सा है?',
        en: 'Which formula correctly computes Turnaround Time (TAT)?',
      ),
      options: [
        BilingualText(hi: 'Burst Time - Arrival Time', en: 'Burst Time - Arrival Time'),
        BilingualText(hi: 'Completion Time - Arrival Time', en: 'Completion Time - Arrival Time'),
        BilingualText(hi: 'Arrival Time + Burst Time', en: 'Arrival Time + Burst Time'),
        BilingualText(hi: 'Waiting Time - Burst Time', en: 'Waiting Time - Burst Time'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'प्रोसेस के आने से लेकर पूरा होने तक का कुल समय Turnaround Time कहलाता है।',
        en: 'Turnaround Time measures the total elapsed interval from submission to completion.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_q20',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.mcq,
      prompt: BilingualText(
        hi: 'Docker कंटेनर और वर्चुअल मशीन (VM) में मुख्य अंतर क्या है?',
        en: 'What is the key architectural difference between a Docker container and a VM?',
      ),
      options: [
        BilingualText(hi: 'कंटेनर होस्ट OS का कर्नेल साझा करते हैं', en: 'Containers share the host OS kernel'),
        BilingualText(hi: 'कंटेनर के लिए अलग BIOS आवश्यक है', en: 'Containers emulate a full BIOS'),
        BilingualText(hi: 'VM केवल Linux पर चलते हैं', en: 'VMs only run Linux'),
        BilingualText(hi: 'कंटेनर RAM का उपयोग नहीं करते', en: 'Containers use no RAM'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'कंटेनर होस्ट कर्नेल साझा करने के कारण हल्के और सेकंडों में स्टार्ट हो जाते हैं, जबकि VM पूरा गेस्ट OS चलाती है।',
        en: 'Containers isolate processes while sharing the host kernel, making them much lighter than full VMs.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb1',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'ऑपरेटिंग सिस्टम प्रत्येक प्रोसेस की जानकारी ________ नामक डेटा स्ट्रक्चर में रखता है।',
        en: 'The operating system stores per-process state information in a kernel structure called the ________.',
      ),
      acceptedAnswers: ['pcb', 'process control block'],
      explanation: BilingualText(
        hi: 'PCB (Process Control Block) में PID, स्टेट, प्रोग्राम काउंटर व रजिस्टर मान रहते हैं।',
        en: 'The Process Control Block (PCB) tracks PID, state, registers, and scheduling details.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb2',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'वर्चुअल-से-फिजिकल पेज अनुवाद को तेज़ करने वाले MMU कैश को ________ कहते हैं।',
        en: 'The high-speed MMU cache storing recent virtual-to-physical page translations is the ________.',
      ),
      acceptedAnswers: ['tlb', 'translation lookaside buffer'],
      explanation: BilingualText(
        hi: 'TLB (Translation Lookaside Buffer) पेज टेबल लुकअप का समय काफी घटा देता है।',
        en: 'TLB (Translation Lookaside Buffer) caches page-to-frame mappings inside hardware.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb3',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'जब कोई प्रोग्राम RAM में अनुपस्थित पेज को एक्सेस करता है, तो ________ उत्पन्न होता है।',
        en: 'Accessing a virtual memory page not currently loaded in RAM triggers a ________.',
      ),
      acceptedAnswers: ['page fault', 'page-fault'],
      explanation: BilingualText(
        hi: 'पेज फॉल्ट OS को डिस्क स्वैप से वांछित पेज को फिजिकल फ्रेम में लाने के लिए बाध्य करता है।',
        en: 'A page fault traps into the OS so it can fetch the missing page from backing storage.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb4',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक ही फिजिकल सर्वर पर अनेक VM चलाने वाली सॉफ्टवेयर परत को ________ कहते हैं।',
        en: 'The virtualization layer that creates and runs multiple VMs on one physical host is a ________.',
      ),
      acceptedAnswers: ['hypervisor', 'vmm', 'virtual machine monitor'],
      explanation: BilingualText(
        hi: 'हाइपरवाइजर (VMM) गेस्ट ऑपरेटिंग सिस्टम को हार्डवेयर संसाधन विभाजित कर देता है।',
        en: 'A Hypervisor (VMM) abstracts host CPU, memory, and I/O for guest machines.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb5',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'अत्यधिक पेज स्वैपिंग के कारण सिस्टम प्रदर्शन में भारी गिरावट को ________ कहते हैं।',
        en: 'Severe system slowdown caused by nonstop page swapping between RAM and disk is called ________.',
      ),
      acceptedAnswers: ['thrashing'],
      explanation: BilingualText(
        hi: 'थ्रैशिंग होने पर डिस्क व्यस्त हो जाती है और CPU उपयोगी कार्य नहीं कर पाता।',
        en: 'Thrashing occurs when paging activity overwhelms useful CPU execution.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb6',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Linux में फाइल की अनुमतियां (Permissions) बदलने के लिए ________ कमांड का उपयोग होता है।',
        en: 'The Linux command used to change file access permissions is ________.',
      ),
      acceptedAnswers: ['chmod'],
      explanation: BilingualText(
        hi: '`chmod` ऑक्टल (जैसे 755) या सिम्बोलिक (जैसे +x) मोड में परमिशन सेट करता है।',
        en: '`chmod` modifies read, write, and execute flags for owner, group, and others.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb7',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'एक कमांड के आउटपुट को दूसरे कमांड के इनपुट में भेजने वाला Linux ऑपरेटर ________ है।',
        en: 'In Linux shells, the operator that sends one command\'s output into another\'s input is ________.',
      ),
      acceptedAnswers: ['|', 'pipe'],
      explanation: BilingualText(
        hi: 'पाइप (`|`) द्वारा `ps aux | grep ssh` जैसे संयुक्त कमांड बनाए जाते हैं।',
        en: 'The pipe operator (`|`) chains standard output directly into the next command\'s input.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb8',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'बूट के समय फर्मवेयर द्वारा हार्डवेयर जांच की प्रक्रिया को ________ (संक्षिप्त रूप) कहते हैं।',
        en: 'The hardware diagnostic run by firmware at power-on is abbreviated as ________.',
      ),
      acceptedAnswers: ['post', 'power-on self-test'],
      explanation: BilingualText(
        hi: 'POST (Power-On Self-Test) CPU, RAM और स्टोरेज कंट्रोलर की प्रारंभिक जांच करता है।',
        en: 'POST verifies basic hardware health before handing control to the bootloader.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb9',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'Linux का डिफॉल्ट आधुनिक जर्नलिंग फाइल सिस्टम सामान्यतः ________ है।',
        en: 'The standard modern journaling file system on most Linux distributions is ________.',
      ),
      acceptedAnswers: ['ext4'],
      explanation: BilingualText(
        hi: 'ext4 बड़ी फाइलें, फास्ट रिकवरी और जर्नलिंग समर्थन प्रदान करता है।',
        en: 'ext4 supports journaling, large volumes, and fast filesystem integrity recovery.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_fb10',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'मोड बिट का मान ________ होने पर CPU कर्नेल मोड में निष्पादित होता है।',
        en: 'When the hardware mode bit equals ________, the CPU executes in Kernel Mode.',
      ),
      acceptedAnswers: ['0', 'zero'],
      explanation: BilingualText(
        hi: 'मानक ड्यूल-मोड आर्किटेक्चर में 0 कर्नेल मोड और 1 यूजर मोड को दर्शाता है।',
        en: 'A mode bit of 0 grants privileged Kernel Mode execution; 1 restricts to User Mode.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf1',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'एक प्रोसेस के भीतर सभी थ्रेड्स एक ही वर्चुअल एड्रेस स्पेस साझा करते हैं।',
        en: 'All threads inside the same process share the same virtual address space.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। थ्रेड कोड, डेटा और हीप साझा करते हैं जबकि उनका स्टैक व रजिस्टर अलग होते हैं।',
        en: 'True. Threads share code, data, and heap segments while maintaining private stacks.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf2',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'पेजिंग आंतरिक विखंडन (Internal Fragmentation) को पूरी तरह समाप्त कर देती है।',
        en: 'Paging completely eliminates Internal Fragmentation.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। पेजिंग बाहरी विखंडन समाप्त करती है, पर अंतिम पेज में थोड़ा आंतरिक विखंडन रह सकता है।',
        en: 'False. Paging eliminates External Fragmentation; the final allocated page may still hold unused bytes.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf3',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'VirtualBox एक Type-2 (Hosted) हाइपरवाइजर है।',
        en: 'Oracle VirtualBox is a Type-2 (Hosted) hypervisor.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। VirtualBox किसी मौजूदा Windows, Linux या macOS होस्ट OS के ऊपर चलता है।',
        en: 'True. VirtualBox runs atop an existing host operating system.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf4',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Round Robin एक नॉन-प्रिएम्प्टिव CPU शेड्यूलिंग एल्गोरिदम है।',
        en: 'Round Robin is a non-preemptive CPU scheduling algorithm.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। Round Robin प्रिएम्प्टिव है क्योंकि टाइम क्वांटम पूरा होते ही CPU वापस ले लिया जाता है।',
        en: 'False. Round Robin preempts the running process as soon as its time slice expires.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf5',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Linux में हर फाइल की परमिशन और ओनरशिप जानकारी इनोड में रहती है।',
        en: 'In Linux, file ownership and permission bits are stored inside the Inode.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। डायरेक्टरी में केवल नाम और इनोड नंबर होता है, जबकि मेटाडेटा इनोड में सुरक्षित रहता है।',
        en: 'True. Directory entries map filenames to inode numbers; the inode stores metadata.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf6',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'FAT32 फाइल सिस्टम 10 GB की एकल वीडियो फाइल आसानी से सहेज सकता है।',
        en: 'The FAT32 file system can store a single 10 GB video file.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। FAT32 में अधिकतम एकल फाइल आकार की सीमा लगभग 4 GB है।',
        en: 'False. FAT32 imposes a strict 4 GB maximum individual file size limit.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf7',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'थ्रैशिंग होने पर डिस्क I/O गतिविधि बहुत बढ़ जाती है और सिस्टम धीमा हो जाता है।',
        en: 'During thrashing, disk I/O activity spikes sharply while system speed drops.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। सिस्टम लगातार RAM व स्वैप के बीच पेज बदलता रहता है।',
        en: 'True. Excessive paging saturates disk bandwidth and halts productive execution.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf8',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'Linux में `>>` ऑपरेटर लक्ष्य फाइल के पिछले डेटा को मिटाकर ओवरराइट कर देता है।',
        en: 'In Linux Bash, the `>>` redirection operator overwrites existing file contents.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। `>` ओवरराइट करता है जबकि `>>` मौजूदा फाइल के अंत में नया आउटपुट जोड़ता है।',
        en: 'False. `>` overwrites; `>>` appends new output to the end of the file.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf9',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'डेडलॉक केवल तभी संभव है जब कॉफमैन की चारों शर्तें एक साथ लागू हों।',
        en: 'A deadlock can occur only when all four Coffman conditions hold simultaneously.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही। किसी एक शर्त के न होने पर भी डेडलॉक नहीं हो सकता।',
        en: 'True. Preventing even one Coffman condition makes deadlock impossible.',
      ),
    ),
    ExamQuestion(
      id: 'adca_1_tf10',
      courseId: 'adca',
      chapterId: 'adca_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'SIGTERM (15) प्रोसेस को तुरंत बिना सेव किए जबरन मारने का सिग्नल है।',
        en: 'SIGTERM (15) forcefully terminates a process immediately without allowing cleanup.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत। SIGTERM (15) सौम्य समाप्ति का अनुरोध करता है; SIGKILL (9) जबरन बंद करता है।',
        en: 'False. SIGTERM (15) requests graceful shutdown; SIGKILL (9) forces immediate termination.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(hi: 'मोनोलिथिक कर्नेल और माइक्रोकर्नेल में क्या अंतर है?', en: 'Differentiate between a monolithic kernel and a microkernel.'),
      answer: BilingualText(
        hi: 'मोनोलिथिक कर्नेल में सभी प्रमुख OS सेवाएं (ड्राइवर, फाइल सिस्टम, IPC) एक ही कर्नेल स्पेस में चलती हैं जिससे गति अधिक मिलती है (जैसे Linux)। माइक्रोकर्नेल में केवल अनिवार्य सेवाएं कर्नेल मोड में रहती हैं और ड्राइवर यूजर मोड में चलते हैं जिससे सुरक्षा बढ़ती है।',
        en: 'A monolithic kernel runs core OS services (drivers, file systems, IPC) in a single privileged address space for speed (e.g., Linux), while a microkernel moves non-essential services to user space for better fault isolation.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'प्रोसेस कंट्रोल ब्लॉक (PCB) की चार प्रमुख जानकारियां लिखिए।', en: 'List four essential items stored inside a Process Control Block (PCB).'),
      answer: BilingualText(
        hi: 'PCB में प्रोसेस ID (PID), वर्तमान प्रोसेस स्टेट (Ready/Running/Waiting), प्रोग्राम काउंटर (अगले निर्देश का पता), और CPU रजिस्टर मान एवं मेमोरी सीमाएं संग्रहीत रहती हैं।',
        en: 'A PCB stores Process ID (PID), process state, Program Counter, CPU register context, scheduling priority, and open file descriptors.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'प्रिएम्प्टिव और नॉन-प्रिएम्प्टिव शेड्यूलिंग को समझाइए।', en: 'Explain preemptive versus non-preemptive CPU scheduling.'),
      answer: BilingualText(
        hi: 'नॉन-प्रिएम्प्टिव में एक प्रोसेस पूरा होने या I/O प्रतीक्षा में जाने तक CPU अपने पास रखता है। प्रिएम्प्टिव में OS समय-सीमा पूरी होने या उच्च प्राथमिकता कार्य आने पर प्रोसेस को बीच में रोक सकता है।',
        en: 'In non-preemptive scheduling, a running process holds the CPU until it finishes or blocks. In preemptive scheduling, the OS can interrupt it when a time slice expires or higher-priority work arrives.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'पेजिंग में आंतरिक और बाहरी विखंडन से क्या तात्पर्य है?', en: 'Explain internal and external fragmentation in paging.'),
      answer: BilingualText(
        hi: 'पेजिंग समान आकार के फ्रेम का उपयोग करती है जिससे खाली मेमोरी टुकड़ों में न बंटकर बाहरी विखंडन समाप्त हो जाता है। केवल अंतिम आंशिक रूप से भरे पेज की बची जगह को आंतरिक विखंडन कहते हैं।',
        en: 'Paging removes external fragmentation because every free frame fits any page equally. Internal fragmentation occurs only in the leftover unused bytes of a process\'s final allocated page.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'TLB (Translation Lookaside Buffer) क्यों आवश्यक है?', en: 'Why is the TLB critical for virtual memory performance?'),
      answer: BilingualText(
        hi: 'TLB के बिना प्रत्येक मेमोरी एक्सेस के लिए दो बार RAM पढ़नी पड़ती—एक बार पेज टेबल और दूसरी बार वास्तविक डेटा। TLB हाल के अनुवाद कैश कर तेज़ एकल-चरण लुकअप संभव बनाता है।',
        en: 'Without the TLB, every memory access would require two RAM reads (page table then data). The TLB caches recent mappings inside the CPU for near-instant translation.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'कॉफमैन की चारों डेडलॉक शर्तों के नाम लिखिए।', en: 'Name the four Coffman conditions necessary for deadlock.'),
      answer: BilingualText(
        hi: '1) Mutual Exclusion, 2) Hold and Wait, 3) No Preemption, और 4) Circular Wait।',
        en: '1) Mutual Exclusion, 2) Hold and Wait, 3) No Preemption, and 4) Circular Wait.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'थ्रैशिंग से बचाव के दो उपाय बताइए।', en: 'State two practical ways to prevent or mitigate thrashing.'),
      answer: BilingualText(
        hi: 'अधिक फिजिकल RAM लगाना, अनावश्यक बैकग्राउंड प्रोसेस बंद करके मल्टीप्रोग्रामिंग का स्तर घटाना, और वर्किंग सेट मॉडल लागू करना।',
        en: 'Add physical RAM, reduce the degree of multiprogramming by closing idle apps, and enforce the Working Set Model for frame allocation.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Type-1 और Type-2 हाइपरवाइजर का एक-एक उदाहरण लिखिए।', en: 'Give one example each of Type-1 and Type-2 hypervisors.'),
      answer: BilingualText(
        hi: 'Type-1 (Bare-Metal): VMware ESXi या KVM/Proxmox। Type-2 (Hosted): Oracle VirtualBox या VMware Workstation।',
        en: 'Type-1 (Bare-Metal): VMware ESXi (or KVM/Proxmox). Type-2 (Hosted): Oracle VirtualBox (or VMware Workstation).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Linux में `/etc`, `/var` और `/home` डायरेक्टरी का उद्देश्य लिखिए।', en: 'What are the purposes of `/etc`, `/var`, and `/home` in Linux?'),
      answer: BilingualText(
        hi: '`/etc` सिस्टम कॉन्फिगरेशन फाइलें रखता है, `/var` लॉग व बदलते डेटा फाइलों के लिए होता है, और `/home` प्रत्येक सामान्य यूजर की व्यक्तिगत फाइलें सहेजता है।',
        en: '`/etc` holds system configuration files, `/var` stores logs and variable runtime data, and `/home` contains individual user personal directories.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(hi: 'Linux कमांड `chmod 755 app.sh` को स्पष्ट कीजिए।', en: 'Interpret the Linux command `chmod 755 app.sh`.'),
      answer: BilingualText(
        hi: 'Owner को 7 (Read+Write+Execute), Group को 5 (Read+Execute) और Others को 5 (Read+Execute) अधिकार दिए जाते हैं। यह स्क्रिप्ट व प्रोग्राम के लिए मानक अनुमति है।',
        en: 'It grants Owner 7 (rwx), Group 5 (r-x), and Others 5 (r-x), which is standard for executable scripts and public directories.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'वर्चुअल मेमोरी, पेजिंग, पेज फॉल्ट और थ्रैशिंग की संपूर्ण कार्यप्रणाली का आरेख सहित वर्णन कीजिए।',
        en: 'Explain the complete mechanism of virtual memory, paging, page faults, and thrashing with mitigation strategies.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. वर्चुअल मेमोरी की परिभाषा: RAM व स्वैप स्पेस का संयुक्त अमूर्त मॉडल जो प्रत्येक प्रोसेस को सुरक्षित व बड़ा एड्रेस स्पेस देता है।\n2. पेजिंग प्रक्रिया: लॉजिकल मेमोरी को पेज और RAM को समान फ्रेम (4 KB) में बांटना; पेज टेबल और TLB द्वारा एड्रेस ट्रांसलेशन।\n3. पेज फॉल्ट चरण: वैलिड बिट 0 मिलने पर हार्डवेयर ट्रैप -> डिस्क से पेज खोजना -> खाली फ्रेम (या LRU/FIFO द्वारा रिप्लेस) में लोड -> पेज टेबल अपडेट -> निर्देश पुनः चलाना।\n4. थ्रैशिंग: जब सक्रिय प्रोसेसों का वर्किंग सेट RAM से बड़ा हो जाए, तब लगातार स्वैपिंग से CPU उपयोगिता गिरती है और डिस्क I/O 100% पहुंच जाती है।\n5. समाधान: मल्टीप्रोग्रामिंग कम करना, वर्किंग सेट मॉडल और अतिरिक्त RAM जोड़ना।',
        en: '1. Concept: Virtual memory combines physical RAM with disk swap space to give every process an isolated, larger address space.\n2. Paging & TLB: Splits logical space into Pages and RAM into equal Frames (typically 4 KB); MMU checks TLB cache before consulting the Page Table.\n3. Page Fault Handling: Invalid bit triggers an OS trap -> locate page on swap -> select free frame (or evict via LRU/FIFO) -> load page from disk -> update table -> restart instruction.\n4. Thrashing: Occurs when total working sets exceed physical frames, causing continuous swapping, near-100% disk I/O, and collapsed CPU utilization.\n5. Prevention: Apply Working Set allocation, lower multiprogramming degree, and upgrade RAM.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'प्रोसेस और थ्रेड में विस्तृत तुलना कीजिए और चार प्रमुख CPU शेड्यूलिंग एल्गोरिदम की विशेषताएं बताइए।',
        en: 'Compare processes and threads in detail, then evaluate four major CPU scheduling algorithms.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. प्रोसेस बनाम थ्रेड: मेमोरी आइसोलेशन, कॉन्टेक्स्ट स्विच लागत, IPC बनाम शेयरिंग, क्रैश प्रभाव और उपयोग उदाहरण।\n2. FCFS: सरल FIFO, नॉन-प्रिएम्प्टिव, Convoy Effect का दोष।\n3. SJF: न्यूनतम औसत वेटिंग टाइम, पर बस्ट टाइम अनुमान कठिन।\n4. Round Robin: निश्चित टाइम क्वांटम, प्रिएम्प्टिव, इंटरैक्टिव सिस्टम के लिए सर्वश्रेष्ठ।\n5. Priority Scheduling: महत्वपूर्ण कार्य पहले, Starvation रोकने के लिए Aging आवश्यक।',
        en: '1. Process vs Thread: Compare memory isolation, context-switch overhead, communication methods, fault containment, and responsiveness.\n2. FCFS: Non-preemptive FIFO queue; simple but vulnerable to the Convoy Effect.\n3. SJF: Optimal average waiting time, though burst times must be estimated.\n4. Round Robin: Preemptive fixed time quantum; excels in interactive time-sharing systems.\n5. Priority Scheduling: Runs urgent tasks first; requires Aging to prevent starvation of low-priority jobs.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'डेडलॉक क्या है? कॉफमैन की चार आवश्यक शर्तों और डेडलॉक से बचाव की तकनीकों की व्याख्या कीजिए।',
        en: 'Define deadlock and thoroughly discuss Coffman\'s four necessary conditions along with prevention and avoidance techniques.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. परिभाषा: दो या अधिक प्रोसेस एक-दूसरे के पास लॉक संसाधनों की अनंत प्रतीक्षा में फंस जाएं।\n2. चार शर्तें: Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait।\n3. रोकथाम (Prevention): एक साथ सभी संसाधन मांगना (Hold & Wait तोड़ना), संसाधन क्रम संख्या (Circular Wait तोड़ना)।\n4. बचाव (Avoidance): Banker\'s Algorithm द्वारा Safe State की जांच करना।\n5. पता लगाना व रिकवरी: Wait-for Graph से चक्र ढूंढना और प्रोसेस समाप्त या रोलबैक करना।',
        en: '1. Definition: Mutual indefinite blocking where processes wait cyclically for resources held by one another.\n2. Four Conditions: Mutual Exclusion, Hold and Wait, No Preemption, Circular Wait.\n3. Prevention: Break at least one condition (e.g., strict resource ordering eliminates Circular Wait).\n4. Avoidance: Use Banker\'s Algorithm to grant resources only when a Safe State remains.\n5. Detection & Recovery: Scan Wait-for Graphs for cycles and abort or preempt victim processes.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'वर्चुअलाइजेशन क्या है? Type-1 हाइपरवाइजर, Type-2 हाइपरवाइजर और Docker कंटेनर के बीच तुलना कीजिए।',
        en: 'Explain virtualization architecture and compare Type-1 hypervisors, Type-2 hypervisors, and Docker containers.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. वर्चुअलाइजेशन अवधारणा: हार्डवेयर एब्स्ट्रैक्शन (Intel VT-x / AMD-V) द्वारा एक सर्वर पर कई पृथक वातावरण।\n2. Type-1 (Bare-Metal): सीधे हार्डवेयर पर चलता है (ESXi, Hyper-V, KVM), डेटा सेंटर के लिए श्रेष्ठ।\n3. Type-2 (Hosted): होस्ट OS के ऊपर चलता है (VirtualBox, VMware Workstation), लैब व परीक्षण हेतु उपयुक्त।\n4. कंटेनर (Docker): पूरा गेस्ट OS नहीं चलाता, होस्ट कर्नेल साझा करता है; सेकंडों में बूट और कम RAM उपयोग।',
        en: '1. Virtualization Basics: Hardware-assisted abstraction (Intel VT-x / AMD-V) isolating multiple workloads on shared hardware.\n2. Type-1 (Bare-Metal): Direct hardware access (ESXi, Hyper-V, KVM); optimal performance and density for enterprise servers.\n3. Type-2 (Hosted): Runs over host OS (VirtualBox, Workstation); easy setup for labs and desktop testing.\n4. Containers (Docker): OS-level virtualization sharing the host kernel; ultra-fast startup and minimal footprint compared to VMs.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'Linux ऑपरेटिंग सिस्टम की बूट प्रक्रिया, डायरेक्टरी संरचना और फाइल परमिशन मॉडल को उदाहरण सहित समझाइए।',
        en: 'Describe the Linux boot sequence, root directory hierarchy, and octal permission model with command examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. बूट चरण: Power On -> UEFI/BIOS POST -> GRUB2 बूटलोडर -> कर्नेल व initramfs -> `systemd` (PID 1)।\n2. डायरेक्टरी ट्री: `/`, `/etc`, `/home`, `/bin`, `/var`, `/proc`, `/boot` की भूमिका।\n3. परमिशन मॉडल: Owner/Group/Others पर r=4, w=2, x=1; `chmod 755`, `chmod 600` और `chown` के उदाहरण।\n4. व्यावहारिक निगरानी: `ps aux`, `top`, `free -h`, `df -h` और पाइप (`|`) का उपयोग।',
        en: '1. Boot Flow: Power On -> UEFI/BIOS POST -> GRUB2 bootloader -> Kernel + initramfs -> `systemd` (PID 1).\n2. Directory Hierarchy: Roles of `/`, `/etc`, `/home`, `/bin`, `/var`, `/proc`, and `/boot`.\n3. Permission Model: Scopes (u/g/o) with octal values r=4, w=2, x=1; examples using `chmod 755`, `chmod 600`, and `chown`.\n4. Admin Monitoring: Combining `ps aux`, `free -h`, `df -h`, and shell pipes (`|`) for diagnostics.',
      ),
    ),
  ],
);
