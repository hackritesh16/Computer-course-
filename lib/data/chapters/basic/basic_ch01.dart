import '../../../models/course_models.dart';

const Chapter basicCh01 = Chapter(
  id: 'basic_1',
  courseId: 'basic',
  number: 1,
  title: BilingualText(
    hi: 'कंप्यूटर का परिचय',
    en: 'Introduction to Computer',
  ),
  summary: BilingualText(
    hi: 'कंप्यूटर की परिभाषा, IPO चक्र, विशेषताएं, सीमाएं, इतिहास, पीढ़ियां, प्रकार और दैनिक जीवन में उपयोग।',
    en: 'Definition of computer, IPO cycle, characteristics, limitations, history, generations, types, and everyday applications.',
  ),
  introduction: BilingualText(
    hi: 'आज के आधुनिक युग में कंप्यूटर हमारे दैनिक जीवन, शिक्षा, व्यापार, बैंकिंग और विज्ञान का एक अनिवार्य हिस्सा बन चुका है। इस अध्याय में हम बिल्कुल शुरुआती स्तर से यह समझेंगे कि कंप्यूटर क्या है, यह डेटा को सूचना में कैसे बदलता है और इसका विकास समय के साथ कैसे हुआ। हम कंप्यूटर की प्रमुख विशेषताओं, सीमाओं, पांच पीढ़ियों और आकार व कार्य के आधार पर इसके विभिन्न प्रकारों का अध्ययन करेंगे। यह अध्याय आगे के सभी कंप्यूटर पाठ्यक्रमों की मजबूत नींव तैयार करता है।',
    en: 'In today\'s modern world, computers have become an essential part of daily life, education, business, banking, and science. In this chapter, we start from the very basics to understand what a computer is, how it transforms raw data into meaningful information, and how it evolved over time. We will explore its key characteristics, limitations, five generations, and classification by size and working principle. This chapter builds a strong foundation for every computer topic that follows.',
    simpleHi: 'नमस्ते! कंप्यूटर सीखने का सफर यहीं से शुरू होता है। आजकल फोन हो, लैपटॉप हो या ऑफिस का PC — हर जगह कंप्यूटर ही चल रहा है। इस चैप्टर में हम बिल्कुल आसान भाषा में समझेंगे कि कंप्यूटर असल में क्या है, ये काम कैसे करता है, इसकी ताकत और कमियां क्या हैं, और रोज़मर्रा की ज़िंदगी में हम इसका सही इस्तेमाल कैसे करते हैं। पुराना इतिहास बस हल्का-सा बैकग्राउंड के लिए देखेंगे, असली फोकस आज के काम पर रहेगा।',
    simpleEn: 'Welcome to your first step in learning computers! Whether it is your smartphone, a laptop, or an office PC, computers are everywhere today. In this chapter, we will keep things simple and learn what a computer really is, how it works step by step, what it is great at (and where it falls short), and how you use it every day. We will only touch lightly on old history for background and focus mainly on today\'s practical use.',
  ),
  durationMinutes: 75,
  notes: [
    NoteSection(
      id: 'basic_1_n1',
      tag: BilingualText(hi: 'मूल अवधारणा', en: 'Core Concept'),
      heading: BilingualText(
        hi: '1. कंप्यूटर क्या है? (What is a Computer?)',
        en: '1. What is a Computer?',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर शब्द लैटिन/अंग्रेजी शब्द "Compute" से बना है, जिसका अर्थ होता है "गणना करना"। कंप्यूटर एक इलेक्ट्रॉनिक मशीन है जो उपयोगकर्ता (User) से कच्चा डेटा (Raw Data) इनपुट के रूप में लेती है, पूर्व-निर्धारित निर्देशों (Instructions/Programs) के अनुसार उसकी प्रोसेसिंग करती है और हमें उपयोगी परिणाम (Output/Information) प्रदान करती है। इसके अलावा कंप्यूटर बड़ी मात्रा में डेटा को भविष्य में उपयोग के लिए सुरक्षित स्टोर भी कर सकता है।',
        en: 'The word "Computer" comes from the word "Compute", which means "to calculate". A computer is an electronic device that accepts raw data from the user as input, processes it according to a set of stored instructions (programs), and produces meaningful results as output (information). It can also store large amounts of data safely for future retrieval and reuse.',
        simpleHi: 'सीधी भाषा में कहें तो कंप्यूटर एक स्मार्ट बिजली वाली मशीन है। आप इसे कुछ काम करने को देते हैं (Input), ये अंदर दिमाग लगाकर उस पर काम करता है (Process), और फिर आपको साफ-सुथरा रिजल्ट दिखा देता है (Output)। साथ ही ये आपकी फाइलें, फोटो और हिसाब-किताब बाद के लिए सेव (Store) भी रखता है — आपका PC, लैपटॉप और स्मार्टफोन सब इसी तरह काम करते हैं।',
        simpleEn: 'Put simply, a computer is a smart electronic machine. You give it something to work on (input), it thinks and works through it using instructions (processing), and it gives you a useful answer (output). It also saves your photos, files, and work for later. Your desktop, laptop, and even your phone all work this way.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'यह एक स्वचालित इलेक्ट्रॉनिक डेटा प्रोसेसिंग मशीन है।',
          en: 'It is an automatic electronic data processing machine.',
        ),
        BilingualText(
          hi: 'यह डेटा ग्रहण करता है, प्रोसेस करता है, आउटपुट देता है और स्टोर करता है।',
          en: 'It accepts, processes, outputs, and stores data.',
        ),
        BilingualText(
          hi: 'बिना निर्देशों (Software) के कंप्यूटर स्वयं कोई निर्णय नहीं ले सकता।',
          en: 'Without instructions (software), a computer cannot decide or act on its own.',
        ),
      ],
      example: BilingualText(
        hi: 'कैलकुलेटर में 25 + 15 टाइप करना इनपुट है, जोड़ने की क्रिया प्रोसेसिंग है, और स्क्रीन पर 40 दिखना आउटपुट है।',
        en: 'Typing 25 + 15 into a calculator is input, performing the addition is processing, and displaying 40 on the screen is output.',
      ),
    ),
    NoteSection(
      id: 'basic_1_n2',
      tag: BilingualText(hi: 'कार्यप्रणाली', en: 'Working Cycle'),
      heading: BilingualText(
        hi: '2. IPO चक्र (Input-Process-Output Cycle)',
        en: '2. IPO Cycle (Input-Process-Output Cycle)',
      ),
      content: BilingualText(
        hi: 'प्रत्येक कंप्यूटर एक सरल लेकिन शक्तिशाली सिद्धांत पर काम करता है जिसे IPO चक्र कहते हैं। पहले इनपुट डिवाइस से डेटा अंदर जाता है, फिर CPU (Central Processing Unit) उसे प्रोसेस करता है, उसके बाद आउटपुट डिवाइस पर परिणाम दिखाई देता है और आवश्यकता पड़ने पर परिणाम को स्टोरेज में सहेजा जाता है। यही प्रक्रिया दुनिया के हर छोटे या बड़े कंप्यूटर सिस्टम में दोहराई जाती है।',
        en: 'Every computer operates on a simple yet powerful principle called the IPO cycle. First, data enters through an input device; next, the CPU (Central Processing Unit) processes that data; then the result is presented through an output device; and when needed, it is saved in storage. This exact cycle is repeated across every computer system, from a smartwatch to a supercomputer.',
        simpleHi: 'IPO को जूसर मिक्सी की तरह समझिए! आप आम डालते हैं — ये Input है। मिक्सी उसे पीसती है — ये Process है। फिर गिलास में जूस मिलता है — ये Output है। और अगर आप जूस फ्रिज में रख दें तो वो Storage है। हर कंप्यूटर, लैपटॉप और मोबाइल ठीक इसी 3-स्टेप चक्र पर चलता है।',
        simpleEn: 'Think of the IPO cycle like making juice! Putting fruit in the blender is Input. Blending it is Processing. Pouring the juice into a glass is Output. Keeping extra juice in the fridge is Storage. Every PC, laptop, and smartphone follows this exact same cycle.',
      ),
      steps: [
        BilingualText(
          hi: 'Input (इनपुट): कीबोर्ड, माउस या स्कैनर से डेटा व निर्देश दर्ज करना।',
          en: 'Input: Entering raw data and instructions using devices such as a keyboard, mouse, or scanner.',
        ),
        BilingualText(
          hi: 'Process (प्रोसेसिंग): CPU द्वारा गणना, तुलना और तार्किक संचालन करना।',
          en: 'Process: Performing calculations, comparisons, and logical operations inside the CPU.',
        ),
        BilingualText(
          hi: 'Output (आउटपुट): मॉनिटर, प्रिंटर या स्पीकर पर परिणाम दिखाना।',
          en: 'Output: Presenting the processed result via a monitor, printer, or speakers.',
        ),
        BilingualText(
          hi: 'Storage (स्टोरेज): डेटा और परिणाम को HDD, SSD या पेन ड्राइव में सुरक्षित रखना।',
          en: 'Storage: Saving data and results permanently in an HDD, SSD, or pen drive.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n3',
      tag: BilingualText(hi: 'बुनियादी शब्दावली', en: 'Core Difference'),
      heading: BilingualText(
        hi: '3. डेटा बनाम सूचना (Data vs Information)',
        en: '3. Data vs Information',
      ),
      content: BilingualText(
        hi: 'अक्सर विद्यार्थी डेटा और सूचना को एक ही मान लेते हैं, लेकिन दोनों में बड़ा अंतर है। डेटा कच्चे, असंगठित तथ्य, अंक या अक्षर होते हैं जिनका अकेले कोई स्पष्ट अर्थ नहीं निकलता। जब कंप्यूटर उस डेटा को व्यवस्थित और प्रोसेस करके किसी सार्थक रूप में प्रस्तुत करता है, तो वह सूचना (Information) कहलाती है, जिसकी मदद से निर्णय लिए जा सकते हैं।',
        en: 'Beginners often confuse data with information, yet the two are very different. Data consists of raw, unorganized facts, numbers, or symbols that carry no clear meaning on their own. When a computer organizes and processes that data into a structured, meaningful form, it becomes information that supports real-world decisions.',
        simpleHi: 'डेटा मतलब कच्चा सामान और सूचना मतलब तैयार डिश! जैसे किसी ने बस "80, 90, 75" लिख दिया — इससे साफ नहीं पता चलता कि ये किसके नंबर हैं। ये Data है। पर जब कंप्यूटर इसे जोड़कर बताए कि "रोहित के कुल 245 नंबर हैं और 81.6% बने" — तो अब ये काम की बात बन गई, इसे Information कहते हैं।',
        simpleEn: 'Data is raw material; information is the finished result! If someone just hands you "80, 90, 75", you cannot tell what those numbers mean — that is data. Once the computer adds them up and says "Rohit scored 245 out of 300 (81.6%)", it suddenly makes sense — that is information.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'डेटा: 78, 84, 91, 69 (केवल असंगठित अंक)।',
          en: 'Data: 78, 84, 91, 69 (raw, unorganized numbers).',
        ),
        BilingualText(
          hi: 'सूचना: छात्र का कुल अंक 322/400 और प्रतिशत 80.5% है।',
          en: 'Information: Student scored 322/400 total marks with 80.5%.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n4',
      tag: BilingualText(hi: 'विशेषताएं', en: 'Characteristics'),
      heading: BilingualText(
        hi: '4. कंप्यूटर की प्रमुख विशेषताएं',
        en: '4. Key Characteristics of a Computer',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर को अन्य सामान्य मशीनों से अलग और उपयोगी बनाने वाली कई प्रमुख विशेषताएं हैं। यह एक सेकंड में लाखों-करोड़ों गणनाएं बिना थके और बिना गलती के कर सकता है। सही डेटा और सही निर्देश मिलने पर इसकी सटीकता लगभग 100 प्रतिशत होती है। इसके अतिरिक्त यह एक साथ कई प्रकार के कार्य (जैसे टाइपिंग, संगीत और गणना) कर सकता है।',
        en: 'Several standout characteristics make computers far more capable than ordinary machines. A computer can execute millions or even billions of calculations per second without fatigue or carelessness. Given accurate input and instructions, its results are consistently accurate. It is also versatile enough to handle typing, music, accounting, and graphics seamlessly.',
        simpleHi: 'कंप्यूटर की सबसे बड़ी खूबी है कि ये गजब का तेज है, कभी थकता नहीं, और सही जानकारी दो तो गलती भी नहीं करता। ऊपर से ये ऑलराउंडर है — अभी आप इस पर टाइपिंग कर लीजिए, थोड़ी देर में वीडियो देख लीजिए या दुकान का बिल बना लीजिए। इंसान घंटों बाद थक जाते हैं, पर कंप्यूटर एक जैसी स्पीड से काम करता रहता है।',
        simpleEn: 'What makes computers so helpful? They are super fast, never get tired or bored, and stay accurate as long as you give them right inputs. Plus, they are true all-rounders — you can type a letter, watch a video, calculate bills, and chat with friends on the very same laptop or phone.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'गति (Speed): नैनोसेकंड (10^-9 s) और पिकोसेकंड में गणना की क्षमता।',
          en: 'Speed: Capable of processing instructions in nanoseconds and picoseconds.',
        ),
        BilingualText(
          hi: 'सटीकता (Accuracy): सही इनपुट पर हमेशा त्रुटिहीन परिणाम देता है।',
          en: 'Accuracy: Produces error-free output when supplied with correct input and logic.',
        ),
        BilingualText(
          hi: 'लगन/कर्मठता (Diligence): बिना थकान या बोरियत के घंटों एक जैसा काम करता है।',
          en: 'Diligence: Works continuously for hours without tiredness or loss of concentration.',
        ),
        BilingualText(
          hi: 'बहुउपयोगिता (Versatility): शिक्षा, बैंक, अस्पताल और गेमिंग जैसे अलग-अलग काम करता है।',
          en: 'Versatility: Performs diverse tasks across education, banking, healthcare, and design.',
        ),
        BilingualText(
          hi: 'विशाल भंडारण (Storage): गीगाबाइट से टेराबाइट तक डेटा वर्षों सुरक्षित रखता है।',
          en: 'Storage: Retains gigabytes to terabytes of data reliably for years.',
        ),
        BilingualText(
          hi: 'स्वचालन (Automation): एक बार कमांड देने पर कार्य अपने आप पूरा करता है।',
          en: 'Automation: Completes an entire workflow automatically once started.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n5',
      tag: BilingualText(hi: 'सीमाएं', en: 'Limitations'),
      heading: BilingualText(
        hi: '5. कंप्यूटर की सीमाएं और GIGO सिद्धांत',
        en: '5. Limitations of a Computer & GIGO Principle',
      ),
      content: BilingualText(
        hi: 'अद्भुत क्षमता के बावजूद कंप्यूटर में अपनी कोई बुद्धिमत्ता (Zero IQ), भावनाएं या नैतिक समझ नहीं होती। यह केवल उन्हीं निर्देशों का पालन करता है जो प्रोग्रामर द्वारा लिखे जाते हैं। कंप्यूटर विज्ञान में एक प्रसिद्ध सिद्धांत है GIGO — "Garbage In, Garbage Out" — जिसका अर्थ है यदि आप गलत डेटा डालेंगे तो परिणाम भी गलत ही मिलेगा।',
        en: 'Despite its remarkable capabilities, a computer has zero natural intelligence (No IQ), no emotions, and no sense of judgment. It strictly obeys the instructions written by humans. A classic rule in computing is GIGO — "Garbage In, Garbage Out" — meaning inaccurate input always produces inaccurate output.',
        simpleHi: 'पर एक बात याद रखिए — कंप्यूटर तेज जरूर है, अपने आप से होशियार नहीं है! इसमें अपना दिमाग (IQ) या भावनाएं नहीं होतीं। आप जो बोलोगे, ये वही करेगा। इसी को GIGO कहते हैं: अगर आप गलत नंबर टाइप करोगे तो आंसर भी गलत ही आएगा। इसलिए फैसला हमेशा इंसान को लेना पड़ता है।',
        simpleEn: 'Still, remember one big truth: a computer is fast, not smart on its own! It has zero common sense or feelings — it only follows what you tell it. That is why people say GIGO ("Garbage In, Garbage Out"): if you type wrong numbers, you get wrong answers. Checking your input is always your job.',
      ),
      advantages: [
        BilingualText(
          hi: 'तेज गति, उच्च सटीकता और समय व श्रम की बड़ी बचत।',
          en: 'High speed, reliable accuracy, and significant savings in time and effort.',
        ),
        BilingualText(
          hi: 'कागज रहित (Paperless) रिकॉर्ड प्रबंधन और आसान डेटा साझाकरण।',
          en: 'Paperless record management and effortless data sharing.',
        ),
      ],
      disadvantages: [
        BilingualText(
          hi: 'स्वयं सोचने या सही-गलत पहचानने की क्षमता नहीं (No IQ/No Feelings)।',
          en: 'No independent thinking, creativity, or emotional judgment.',
        ),
        BilingualText(
          hi: 'बिजली पर निर्भरता, वायरस का खतरा और अत्यधिक उपयोग से स्वास्थ्य पर असर।',
          en: 'Depends on electricity, vulnerable to malware, and overuse can cause eye or posture strain.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n6',
      tag: BilingualText(hi: 'इतिहास', en: 'History'),
      heading: BilingualText(
        hi: '6. कंप्यूटर का प्रारंभिक इतिहास',
        en: '6. Early History of Computing Devices',
      ),
      content: BilingualText(
        hi: 'आधुनिक कंप्यूटर एक दिन में नहीं बना, बल्कि हजारों वर्षों के आविष्कारों का परिणाम है। सबसे पहला गणना यंत्र "अबेकस" (Abacus) था जो लगभग 3000 ईसा पूर्व विकसित हुआ। इसके बाद नेपियर बोन्स, पास्कलाइन, और 19वीं सदी में चार्ल्स बैबेज का एनालिटिकल इंजन आया। चार्ल्स बैबेज को आधुनिक कंप्यूटर का जनक (Father of Computer) कहा जाता है क्योंकि उनके डिजाइन में इनपुट, प्रोसेसिंग, मेमोरी और आउटपुट की संकल्पना पहली बार शामिल थी।',
        en: 'Modern computers did not appear overnight; they evolved through centuries of invention. The earliest counting tool was the Abacus, developed around 3000 BCE. Later came Napier\'s Bones, Pascaline, and in the 19th century, Charles Babbage\'s Analytical Engine. Babbage is honored as the "Father of the Computer" because his design first introduced input, processing, memory, and output concepts.',
        simpleHi: 'इसे बस छोटे से बैकग्राउंड की तरह पढ़ लीजिए — आज के काम में Abacus वगैरह की जरूरत नहीं पड़ती। पुराने जमाने में गिनती के लिए Abacus (मोतियों वाला फ्रेम) और बाद में चार्ल्स बैबेज का इंजन बना। चार्ल्स बैबेज ने सबसे पहले इनपुट, मेमोरी और आउटपुट का आइडिया दिया, इसलिए उन्हें Father of Computer कहते हैं। एग्जाम में बस यही 2-3 नाम काफी हैं!',
        simpleEn: 'Treat this section just as quick background — you will not use an Abacus in real life today! Long ago people counted with beads (Abacus), and later Charles Babbage designed an early computing engine with input, memory, and output ideas. That is why we call him the Father of the Computer. Just remember those main names for exams and move on to modern PCs.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Abacus (अबेकस): चीन में विकसित सबसे पहला गणना यंत्र (मोतियों वाला फ्रेम)।',
          en: 'Abacus: Earliest known mechanical counting frame using sliding beads.',
        ),
        BilingualText(
          hi: 'Pascaline (1642): ब्लेज पास्कल द्वारा बनाया गया पहला यांत्रिक जोड़-घटाव कैलकुलेटर।',
          en: 'Pascaline (1642): First mechanical adding machine built by Blaise Pascal.',
        ),
        BilingualText(
          hi: 'Analytical Engine (1837): चार्ल्स बैबेज द्वारा डिजाइन किया गया प्रोग्रामयोग्य इंजन।',
          en: 'Analytical Engine (1837): First general-purpose programmable engine designed by Charles Babbage.',
        ),
        BilingualText(
          hi: 'Ada Lovelace (एडा लवलेस): विश्व की पहली कंप्यूटर प्रोग्रामर।',
          en: 'Ada Lovelace: Recognized as the world\'s first computer programmer.',
        ),
        BilingualText(
          hi: 'ENIAC (1946): पहला सामान्य-उद्देश्य इलेक्ट्रॉनिक डिजिटल कंप्यूटर।',
          en: 'ENIAC (1946): First general-purpose electronic digital computer.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n7',
      tag: BilingualText(hi: 'पीढ़ियां', en: 'Generations'),
      heading: BilingualText(
        hi: '7. कंप्यूटर की पांच पीढ़ियां (Generations of Computers)',
        en: '7. Five Generations of Computers',
      ),
      content: BilingualText(
        hi: 'हार्डवेयर तकनीक में हुए क्रांतिकारी बदलावों के आधार पर कंप्यूटर के विकास को पांच पीढ़ियों में बांटा गया है। हर नई पीढ़ी ने कंप्यूटर का आकार छोटा किया, बिजली की खपत कम की, लागत घटाई और कार्य गति को कई गुना बढ़ाया। वैक्यूम ट्यूब से शुरू होकर आज हम आर्टिफिशियल इंटेलिजेंस (AI) आधारित पांचवीं पीढ़ी तक पहुंच चुके हैं।',
        en: 'Based on major breakthroughs in hardware technology, computer evolution is divided into five generations. Each generation reduced physical size, power consumption, and cost while multiplying processing speed and reliability. Starting from bulky vacuum tubes, computing has progressed to today\'s artificial intelligence (AI)-driven fifth generation.',
        simpleHi: 'कंप्यूटर भी मोबाइल फोन की तरह समय के साथ छोटे और स्मार्ट होते गए! पुरानी Vacuum Tube वाली पहली पीढ़ी कमरे जितनी बड़ी थी — वो बस इतिहास की बात है। फिर Transistor और IC आए, और आज चौथी व पांचवीं पीढ़ी में आपके पास पतला लैपटॉप, स्मार्टफोन और AI असिस्टेंट हैं। याद रखने के लिए बस क्रम जान लें: Vacuum Tube → Transistor → IC → Microprocessor → AI।',
        simpleEn: 'Just like phones shrank from bricks to pocket screens, computers evolved through five generations. Bulky Vacuum Tubes from the 1st generation are strictly old history now. Each step — Transistor, IC, Microprocessor — made computers smaller, cheaper, and faster, bringing us to today\'s laptops, smartphones, and AI assistants.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'प्रथम पीढ़ी (1940–1956): Vacuum Tube — आकार कमरे जितना बड़ा, अत्यधिक गर्मी।',
          en: '1st Generation (1940–1956): Vacuum Tubes — room-sized systems generating extreme heat.',
        ),
        BilingualText(
          hi: 'द्वितीय पीढ़ी (1956–1963): Transistor — छोटा, तेज और अधिक भरोसेमंद।',
          en: '2nd Generation (1956–1963): Transistors — smaller, faster, and more reliable.',
        ),
        BilingualText(
          hi: 'तृतीय पीढ़ी (1964–1971): IC (Integrated Circuit) — कीबोर्ड और मॉनिटर का आगमन।',
          en: '3rd Generation (1964–1971): Integrated Circuits (IC) — introduced keyboards and monitors.',
        ),
        BilingualText(
          hi: 'चतुर्थ पीढ़ी (1971–वर्तमान): Microprocessor (VLSI) — पर्सनल कंप्यूटर और लैपटॉप।',
          en: '4th Generation (1971–Present): Microprocessors (VLSI) — personal computers and laptops.',
        ),
        BilingualText(
          hi: 'पंचम पीढ़ी (वर्तमान और भविष्य): ULSI व AI — मशीन लर्निंग, वॉयस असिस्टेंट और रोबोटिक्स।',
          en: '5th Generation (Present & Future): ULSI and AI — machine learning, voice assistants, and robotics.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n8',
      tag: BilingualText(hi: 'वर्गीकरण', en: 'By Size'),
      heading: BilingualText(
        hi: '8. आकार और क्षमता के आधार पर कंप्यूटर के प्रकार',
        en: '8. Classification of Computers by Size and Power',
      ),
      content: BilingualText(
        hi: 'कार्य की विशालता और गति की आवश्यकता के अनुसार कंप्यूटर चार मुख्य श्रेणियों में आते हैं: सुपर कंप्यूटर, मेनफ्रेम कंप्यूटर, मिनी कंप्यूटर और माइक्रो कंप्यूटर। सबसे तेज और महंगा सुपर कंप्यूटर मौसम विज्ञान और अंतरिक्ष अनुसंधान में उपयोग होता है, जबकि घरों और दफ्तरों में उपयोग होने वाले डेस्कटॉप व लैपटॉप माइक्रो कंप्यूटर कहलाते हैं।',
        en: 'Depending on workload scale and processing power, computers fall into four major categories: Supercomputers, Mainframes, Minicomputers, and Microcomputers. Supercomputers are the fastest and most expensive, used in weather forecasting and space science, whereas everyday desktops, laptops, and tablets belong to the microcomputer family.',
        simpleHi: 'काम कितना बड़ा है, उस हिसाब से कंप्यूटर छोटे-बड़े होते हैं। घर, दुकान और स्कूल में हम जो Desktop, Laptop, Tablet या Smartphone चलाते हैं, वे सब Microcomputer हैं — यही हमारे रोज़ के काम आते हैं। बड़े बैंक Mainframe और मौसम/अंतरिक्ष वैज्ञानिक Supercomputer (जैसे भारत का PARAM) इस्तेमाल करते हैं।',
        simpleEn: 'Computers come in sizes to match the job. The desktops, laptops, tablets, and smartphones you use at home, school, or work are all Microcomputers — those are what you will touch every day. Big banks and railways rely on Mainframes, while weather and space labs use giant Supercomputers like India\'s PARAM.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'सुपर कंप्यूटर (Supercomputer): सबसे तेज; भारत के प्रसिद्ध उदाहरण PARAM और Pratyush।',
          en: 'Supercomputer: Fastest systems; famous Indian examples include PARAM and Pratyush.',
        ),
        BilingualText(
          hi: 'मेनफ्रेम कंप्यूटर (Mainframe): बड़े बैंक, रेलवे और सरकारी डेटाबेस में उपयोग।',
          en: 'Mainframe: Powers large banks, railways, and centralized government databases.',
        ),
        BilingualText(
          hi: 'मिनी कंप्यूटर (Minicomputer): मध्यम आकार के संस्थानों और विभागीय सर्वरों के लिए।',
          en: 'Minicomputer: Mid-range systems used by medium organizations and departments.',
        ),
        BilingualText(
          hi: 'माइक्रो कंप्यूटर (Microcomputer): डेस्कटॉप PC, लैपटॉप, टैबलेट और स्मार्टफोन।',
          en: 'Microcomputer: Personal systems such as desktops, laptops, tablets, and smartphones.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n9',
      tag: BilingualText(hi: 'तकनीक के अनुसार', en: 'By Signal Type'),
      heading: BilingualText(
        hi: '9. एनालॉग, डिजिटल और हाइब्रिड कंप्यूटर',
        en: '9. Analog, Digital, and Hybrid Computers',
      ),
      content: BilingualText(
        hi: 'सिग्नल प्रोसेसिंग के तरीके के आधार पर कंप्यूटर तीन प्रकार के होते हैं। एनालॉग कंप्यूटर तापमान, दबाव और वोल्टेज जैसे निरंतर (Continuous) मानों को मापते हैं। डिजिटल कंप्यूटर बाइनरी अंकों (0 और 1) पर कार्य करते हैं और सबसे अधिक सटीक व लोकप्रिय हैं। हाइब्रिड कंप्यूटर दोनों की विशेषताएं जोड़ते हैं, जैसे अस्पतालों की ICU मशीनें।',
        en: 'Based on how they handle signals, computers are grouped into three types. Analog computers measure continuous physical values like temperature, pressure, and voltage. Digital computers process discrete binary digits (0 and 1) and are the most accurate and widely used. Hybrid computers combine both strengths, such as patient monitoring systems in ICUs.',
        simpleHi: 'इसे एक झटके में समझिए: Analog सुई वाले मीटर जैसा होता है (जैसे पुरानी बाइक का स्पीडोमीटर), जो तापमान या रफ्तार नापता है। Digital वो है जो हम रोज़ चलाते हैं — Laptop, PC, ATM, मोबाइल — ये 0 और 1 की भाषा में सटीक काम करता है। और Hybrid दोनों का मेल है, जैसे अस्पताल की ICU मशीन।',
        simpleEn: 'Here is the quick way to remember these three: Analog works like a needle gauge (like an old bike speedometer) measuring changing values. Digital is what you use daily — your PC, laptop, phone, and ATM — working with exact numbers (0s and 1s). Hybrid blends both, like hospital ICU monitors.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'Analog: स्पीडोमीटर, थर्मामीटर और पेट्रोल पंप का प्रवाह मीटर।',
          en: 'Analog: Speedometers, analog thermometers, and continuous voltage gauges.',
        ),
        BilingualText(
          hi: 'Digital: लैपटॉप, डेस्कटॉप, ATM और स्मार्टफोन।',
          en: 'Digital: Laptops, desktops, ATMs, and smartphones.',
        ),
        BilingualText(
          hi: 'Hybrid: ICU मॉनिटर और ECG मशीनें जो एनालॉग सिग्नल को डिजिटल रीडिंग में बदलती हैं।',
          en: 'Hybrid: ICU monitors and ECG machines converting analog body signals into digital readings.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n10',
      tag: BilingualText(hi: 'अनुप्रयोग', en: 'Applications'),
      heading: BilingualText(
        hi: '10. दैनिक जीवन में कंप्यूटर के उपयोग',
        en: '10. Everyday Applications of Computers',
      ),
      content: BilingualText(
        hi: 'आज शायद ही कोई ऐसा क्षेत्र हो जहाँ कंप्यूटर का उपयोग न होता हो। स्कूलों में स्मार्ट क्लास और ऑनलाइन परीक्षाएं, बैंकों में ATM व UPI लेनदेन, अस्पतालों में डिजिटल रिपोर्ट और MRI स्कैन, तथा रेलवे व एयरलाइंस में टिकट बुकिंग — हर जगह कंप्यूटर काम को आसान, तेज और पारदर्शी बना रहा है।',
        en: 'Today, scarcely any field operates without computers. Schools rely on smart classrooms and online exams, banks power ATMs and UPI payments, hospitals run digital records and MRI scans, and railways and airlines manage instant ticket reservations. Across every domain, computers make work faster, simpler, and more transparent.',
        simpleHi: 'सुबह से रात तक देखिए, कंप्यूटर हर जगह काम आ रहा है! ऑनलाइन क्लास व फॉर्म भरना, मोबाइल से UPI पेमेंट, ATM से पैसे निकालना, ट्रेन का टिकट बुक करना, या अस्पताल की डिजिटल रिपोर्ट — आज लैपटॉप/मोबाइल चलाना आना हर किसी के लिए उतना ही जरूरी है जितना पढ़ना-लिखना।',
        simpleEn: 'Look around your own day — computers are quietly helping everywhere! Joining online classes, paying with UPI or an ATM, booking a train ticket, checking hospital reports, or filling government forms online. Knowing basic PC, laptop, and mobile skills is now as essential as reading and writing.',
      ),
      keyPoints: [
        BilingualText(
          hi: 'शिक्षा: ई-लर्निंग, डिजिटल लाइब्रेरी, ऑनलाइन टेस्ट और प्रेजेंटेशन।',
          en: 'Education: E-learning, digital libraries, online tests, and presentations.',
        ),
        BilingualText(
          hi: 'बैंकिंग व वित्त: ऑनलाइन बैंकिंग, NEFT/UPI, खाते का रखरखाव और ATM।',
          en: 'Banking & Finance: Online banking, NEFT/UPI, accounting, and ATMs.',
        ),
        BilingualText(
          hi: 'स्वास्थ्य सेवा: रोगी रिकॉर्ड, CT/MRI स्कैनिंग और टेलीमेडिसिन।',
          en: 'Healthcare: Electronic patient records, CT/MRI imaging, and telemedicine.',
        ),
        BilingualText(
          hi: 'सरकार व यात्रा: आधार, पासपोर्ट सेवा, ऑनलाइन टिकट आरक्षण और GPS नेविगेशन।',
          en: 'Government & Travel: Digital ID portals, passport services, ticket booking, and GPS.',
        ),
      ],
    ),
    NoteSection(
      id: 'basic_1_n11',
      tag: BilingualText(hi: 'अवलोकन', en: 'System Overview'),
      heading: BilingualText(
        hi: '11. हार्डवेयर और सॉफ्टवेयर का संक्षिप्त परिचय',
        en: '11. Quick Overview of Hardware and Software',
      ),
      content: BilingualText(
        hi: 'एक पूर्ण कंप्यूटर सिस्टम मुख्य रूप से दो भागों से मिलकर बनता है — हार्डवेयर और सॉफ्टवेयर। हार्डवेयर वे सभी भौतिक भाग हैं जिन्हें हम देख और छू सकते हैं, जैसे मॉनिटर, कीबोर्ड, माउस और CPU कैबिनेट। सॉफ्टवेयर उन प्रोग्रामों और निर्देशों का समूह है जिन्हें हम छू नहीं सकते, लेकिन जो हार्डवेयर को बताते हैं कि क्या और कैसे करना है।',
        en: 'A complete computer system consists of two essential parts: hardware and software. Hardware includes all the physical components you can see and touch, such as the monitor, keyboard, mouse, and CPU cabinet. Software is the collection of programs and instructions that you cannot physically touch, yet they direct hardware on what tasks to perform.',
        simpleHi: 'आसान उदाहरण से समझिए: आपका मोबाइल या लैपटॉप का स्क्रीन, कीबोर्ड, माउस — जिन्हें आप हाथ से छू सकते हैं — वो Hardware है। और उसके अंदर के Apps जैसे WhatsApp, Chrome, MS Word या Windows — जिन्हें छू नहीं सकते, पर वही काम करवाते हैं — वो Software है। दोनों एक-दूसरे के बिना अधूरे हैं।',
        simpleEn: 'Easy rule: if you can touch it (monitor, keyboard, mouse, phone screen), it is Hardware. If it is inside telling the hardware what to do (apps like Windows, Chrome, WhatsApp, MS Word), it is Software. Neither can work without the other.',
      ),
      example: BilingualText(
        hi: 'जैसे मानव शरीर हार्डवेयर है और उसमें कार्य करने की बुद्धि व विचार सॉफ्टवेयर के समान हैं।',
        en: 'Think of the human body as hardware, while thoughts and learned skills act like software guiding every action.',
      ),
    ),
    NoteSection(
      id: 'basic_1_n12',
      tag: BilingualText(hi: 'अच्छी आदतें', en: 'Best Practices'),
      heading: BilingualText(
        hi: '12. शुरुआत करते समय कंप्यूटर सुरक्षा और देखभाल',
        en: '12. Basic Computer Care and Healthy Usage Habits',
      ),
      content: BilingualText(
        hi: 'कंप्यूटर सीखने के पहले दिन से ही सही देखभाल और सुरक्षित उपयोग की आदत डालना आवश्यक है। कंप्यूटर को हमेशा धूल, नमी और सीधी धूप से दूर साफ मेज पर रखें। काम पूरा होने पर सीधे बिजली स्विच बंद न करें, बल्कि सही ढंग से Shut Down विकल्प का उपयोग करें ताकि फाइलें और ऑपरेटिंग सिस्टम सुरक्षित रहें।',
        en: 'Developing proper care and healthy habits from day one keeps both you and your computer safe. Place the computer on a clean, dry desk away from dust, liquids, and direct sunlight. Always shut down through the operating system rather than cutting the main power directly so your files and system remain protected.',
        simpleHi: 'पहले दिन से ये छोटी-सी अच्छी आदतें डाल लें: कंप्यूटर के पास चाय-पानी न रखें, धूल से बचाएं, और काम खत्म होने पर सीधा प्लग न खींचें — हमेशा Start → Shut Down से ही बंद करें। अपनी आंखों के लिए भी 20-20-20 नियम अपनाएं ताकि थकान न हो।',
        simpleEn: 'Build good habits from day one: keep tea and water away from your PC, wipe dust gently, and never yank the power switch — always use Shut Down so your files stay safe. Give your eyes a break too with the 20-20-20 rule!',
      ),
      keyPoints: [
        BilingualText(
          hi: '20-20-20 नियम: हर 20 मिनट बाद 20 फीट दूर 20 सेकंड देखें।',
          en: '20-20-20 rule: Every 20 minutes, look 20 feet away for 20 seconds to rest your eyes.',
        ),
        BilingualText(
          hi: 'कीबोर्ड और मॉनिटर को नरम सूखे माइक्रोफाइबर कपड़े से साफ करें।',
          en: 'Clean the keyboard and monitor gently using a soft, dry microfiber cloth.',
        ),
        BilingualText(
          hi: 'पावर कट से बचाव के लिए UPS (Uninterruptible Power Supply) का प्रयोग करें।',
          en: 'Use a UPS (Uninterruptible Power Supply) to prevent sudden shutdowns during power cuts.',
        ),
      ],
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'कंप्यूटर (Computer)', en: 'Computer'),
      definition: BilingualText(
        hi: 'एक इलेक्ट्रॉनिक यंत्र जो डेटा को इनपुट के रूप में लेकर प्रोसेस करता है और सार्थक आउटपुट देता है।',
        en: 'An electronic machine that takes input data, processes it using instructions, and delivers meaningful output.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'डेटा (Data)', en: 'Data'),
      definition: BilingualText(
        hi: 'कच्चे, असंगठित तथ्य, अंक या अक्षर जो प्रोसेसिंग से पहले कंप्यूटर को दिए जाते हैं।',
        en: 'Raw, unorganized facts, numbers, or characters fed into a computer before processing.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सूचना (Information)', en: 'Information'),
      definition: BilingualText(
        hi: 'प्रोसेस किया हुआ व्यवस्थित और अर्थपूर्ण डेटा जिसका उपयोग निर्णय लेने में होता है।',
        en: 'Processed, structured, and meaningful data that helps users understand and make decisions.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'GIGO सिद्धांत', en: 'GIGO Principle'),
      definition: BilingualText(
        hi: 'Garbage In, Garbage Out — गलत इनपुट डालने पर कंप्यूटर हमेशा गलत आउटपुट ही देता है।',
        en: 'Garbage In, Garbage Out — supplying incorrect input always yields incorrect output.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'CPU', en: 'CPU'),
      definition: BilingualText(
        hi: 'Central Processing Unit — कंप्यूटर का मस्तिष्क जो सभी गणनाएं और नियंत्रण कार्य करता है।',
        en: 'Central Processing Unit — the brain of the computer that executes instructions and calculations.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'सुपर कंप्यूटर (Supercomputer)', en: 'Supercomputer'),
      definition: BilingualText(
        hi: 'अत्यधिक तेज व शक्तिशाली कंप्यूटर जो मौसम पूर्वानुमान और वैज्ञानिक शोध में प्रयुक्त होता है।',
        en: 'An ultra-fast computer built for complex scientific research, simulations, and weather forecasting.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'माइक्रोप्रोसेसर (Microprocessor)', en: 'Microprocessor'),
      definition: BilingualText(
        hi: 'एक छोटी सिलिकॉन चिप जिस पर चौथी पीढ़ी के कंप्यूटर का संपूर्ण CPU स्थित होता है।',
        en: 'A single silicon chip containing the core processing unit of modern fourth-generation computers.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'हार्डवेयर व सॉफ्टवेयर', en: 'Hardware & Software'),
      definition: BilingualText(
        hi: 'भौतिक भाग हार्डवेयर कहलाते हैं जबकि उन्हें चलाने वाले निर्देश सॉफ्टवेयर कहलाते हैं।',
        en: 'Physical parts form hardware, whereas the instructions that run them form software.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'कंप्यूटर की पांच पीढ़ियों की तुलना',
        en: 'Comparison of the Five Generations of Computers',
      ),
      headers: [
        BilingualText(hi: 'पीढ़ी', en: 'Generation'),
        BilingualText(hi: 'अवधि', en: 'Period'),
        BilingualText(hi: 'मुख्य तकनीक', en: 'Core Technology'),
        BilingualText(hi: 'उदाहरण', en: 'Examples'),
      ],
      rows: [
        [
          BilingualText(hi: 'प्रथम (1st)', en: 'First (1st)'),
          BilingualText(hi: '1940–1956', en: '1940–1956'),
          BilingualText(hi: 'Vacuum Tubes', en: 'Vacuum Tubes'),
          BilingualText(hi: 'ENIAC, UNIVAC', en: 'ENIAC, UNIVAC'),
        ],
        [
          BilingualText(hi: 'द्वितीय (2nd)', en: 'Second (2nd)'),
          BilingualText(hi: '1956–1963', en: '1956–1963'),
          BilingualText(hi: 'Transistors', en: 'Transistors'),
          BilingualText(hi: 'IBM 7094, CDC 1604', en: 'IBM 7094, CDC 1604'),
        ],
        [
          BilingualText(hi: 'तृतीय (3rd)', en: 'Third (3rd)'),
          BilingualText(hi: '1964–1971', en: '1964–1971'),
          BilingualText(hi: 'Integrated Circuits (IC)', en: 'Integrated Circuits (IC)'),
          BilingualText(hi: 'IBM System/360', en: 'IBM System/360'),
        ],
        [
          BilingualText(hi: 'चतुर्थ (4th)', en: 'Fourth (4th)'),
          BilingualText(hi: '1971–वर्तमान', en: '1971–Present'),
          BilingualText(hi: 'Microprocessor (VLSI)', en: 'Microprocessor (VLSI)'),
          BilingualText(hi: 'Desktop PC, Laptop', en: 'Desktop PC, Laptop'),
        ],
        [
          BilingualText(hi: 'पंचम (5th)', en: 'Fifth (5th)'),
          BilingualText(hi: 'वर्तमान व भविष्य', en: 'Present & Future'),
          BilingualText(hi: 'ULSI और AI', en: 'ULSI & AI'),
          BilingualText(hi: 'AI Systems, Robotics', en: 'AI Systems, Robotics'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'डेटा बनाम सूचना',
        en: 'Data vs Information',
      ),
      headers: [
        BilingualText(hi: 'आधार', en: 'Basis'),
        BilingualText(hi: 'डेटा (Data)', en: 'Data'),
        BilingualText(hi: 'सूचना (Information)', en: 'Information'),
      ],
      rows: [
        [
          BilingualText(hi: 'स्वरूप', en: 'Form'),
          BilingualText(hi: 'कच्चे व असंगठित तथ्य', en: 'Raw, unorganized facts'),
          BilingualText(hi: 'प्रोसेस व संगठित परिणाम', en: 'Processed, organized output'),
        ],
        [
          BilingualText(hi: 'अर्थ', en: 'Meaning'),
          BilingualText(hi: 'अकेले स्पष्ट अर्थ नहीं', en: 'No clear standalone meaning'),
          BilingualText(hi: 'अर्थपूर्ण व समझने योग्य', en: 'Meaningful and easy to interpret'),
        ],
        [
          BilingualText(hi: 'निर्णय में उपयोग', en: 'Decision Use'),
          BilingualText(hi: 'सीधे निर्णय नहीं ले सकते', en: 'Cannot directly drive decisions'),
          BilingualText(hi: 'निर्णय लेने में सहायक', en: 'Directly supports decisions'),
        ],
        [
          BilingualText(hi: 'उदाहरण', en: 'Example'),
          BilingualText(hi: '92, 85, 78', en: '92, 85, 78'),
          BilingualText(hi: 'औसत अंक = 85%', en: 'Average score = 85%'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'IPO चक्र (Input-Process-Output Diagram)',
        en: 'IPO Cycle (Input-Process-Output Diagram)',
      ),
      ascii: r'''
+------------+       +-------------------+       +-------------+
|   INPUT    | ----> |   PROCESS (CPU)   | ----> |   OUTPUT    |
| (Raw Data) |       |  ALU + CU + Reg.  |       |(Information)|
+------------+       +---------+---------+       +-------------+
                               |
                               v
                      +-----------------+
                      |     STORAGE     |
                      | (HDD / SSD / DB)|
                      +-----------------+
''',
      caption: BilingualText(
        hi: 'चित्र 1.1: कंप्यूटर किस प्रकार इनपुट लेकर प्रोसेसिंग करता है और आउटपुट व स्टोरेज प्रदान करता है।',
        en: 'Fig 1.1: How a computer accepts input, processes it inside the CPU, produces output, and saves data in storage.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'कंप्यूटर के प्रकारों का पदानुक्रम (क्षमता के अनुसार)',
        en: 'Computer Classification Hierarchy (By Power)',
      ),
      ascii: r'''
  [ Supercomputer ]   <-- Fastest & Most Powerful (Research / Weather)
          |
  [ Mainframe ]       <-- Large Multi-User Databases (Banks / Railways)
          |
  [ Minicomputer ]    <-- Mid-Range Organizational Servers
          |
  [ Microcomputer ]   <-- Desktop, Laptop, Tablet, Smartphone
''',
      caption: BilingualText(
        hi: 'चित्र 1.2: ऊपर से नीचे जाने पर आकार व कीमत घटती है और व्यक्तिगत उपयोग बढ़ता है।',
        en: 'Fig 1.2: Moving top to bottom decreases size and cost while increasing everyday personal use.',
      ),
    ),
  ],
  shortcuts: [
    'Charles Babbage is known as the Father of the Modern Computer.',
    'Ada Lovelace is recognized as the world\'s first computer programmer.',
    'ENIAC (1946) was the first general-purpose electronic digital computer.',
    'IPO stands for Input – Process – Output.',
    'GIGO stands for Garbage In, Garbage Out.',
    '1st Generation used Vacuum Tubes; 2nd Transistors; 3rd ICs; 4th Microprocessors; 5th AI & ULSI.',
    'PARAM is India\'s landmark series of supercomputers.',
    'Ctrl + Alt + Delete opens Windows security options (useful quick check for beginners).',
  ],
  summaryPoints: [
    BilingualText(
      hi: 'कंप्यूटर एक इलेक्ट्रॉनिक मशीन है जो IPO (Input-Process-Output) चक्र पर काम करती है।',
      en: 'A computer is an electronic machine operating on the IPO (Input-Process-Output) cycle.',
    ),
    BilingualText(
      hi: 'डेटा कच्चे तथ्य होते हैं, जबकि प्रोसेस किया हुआ अर्थपूर्ण रूप सूचना कहलाता है।',
      en: 'Data consists of raw facts, while processed and meaningful data is information.',
    ),
    BilingualText(
      hi: 'गति, सटीकता, लगन, बहुउपयोगिता और भंडारण कंप्यूटर की प्रमुख शक्तियां हैं।',
      en: 'Speed, accuracy, diligence, versatility, and storage are key strengths of a computer.',
    ),
    BilingualText(
      hi: 'कंप्यूटर में अपनी बुद्धिमत्ता नहीं होती और यह GIGO सिद्धांत का पालन करता है।',
      en: 'A computer has zero natural IQ and strictly follows the GIGO principle.',
    ),
    BilingualText(
      hi: 'कंप्यूटर का विकास वैक्यूम ट्यूब से लेकर आज की AI आधारित पांचवीं पीढ़ी तक हुआ है।',
      en: 'Computing evolved from vacuum tubes to today\'s AI-enabled fifth generation.',
    ),
    BilingualText(
      hi: 'आकार के अनुसार कंप्यूटर सुपर, मेनफ्रेम, मिनी और माइक्रो चार प्रकार के होते हैं।',
      en: 'By size, computers are super, mainframe, mini, and microcomputer.',
    ),
    BilingualText(
      hi: 'सिग्नल के अनुसार ये एनालॉग, डिजिटल और हाइब्रिड श्रेणियों में बांटे जाते हैं।',
      en: 'By signal type, they are analog, digital, and hybrid computers.',
    ),
    BilingualText(
      hi: 'सुरक्षित Shut Down और 20-20-20 नेत्र नियम कंप्यूटर उपयोग की अच्छी आदतें हैं।',
      en: 'Proper Shut Down and the 20-20-20 eye rule are essential beginner habits.',
    ),
  ],
  practicals: [
    PracticalTask(
      id: 'basic_1_p1',
      title: BilingualText(
        hi: 'कंप्यूटर लैब का अवलोकन और मुख्य भागों की पहचान',
        en: 'Computer Lab Tour & Identifying Basic Components',
      ),
      objective: BilingualText(
        hi: 'एक डेस्कटॉप कंप्यूटर सिस्टम के मुख्य इनपुट, प्रोसेसिंग, आउटपुट और स्टोरेज घटकों की पहचान करना।',
        en: 'Identify the basic input, processing, output, and storage components of a desktop computer system.',
      ),
      toolName: 'Desktop PC / Lab Setup',
      duration: '20 min',
      steps: [
        BilingualText(
          hi: 'अपनी सीट पर रखे कंप्यूटर के मॉनिटर, CPU कैबिनेट, कीबोर्ड, माउस और UPS का निरीक्षण करें।',
          en: 'Observe the monitor, CPU cabinet, keyboard, mouse, and UPS at your desk.',
        ),
        BilingualText(
          hi: 'नोटबुक में एक तालिका बनाएं और प्रत्येक भाग को Input, Process, Output या Power में वर्गीकृत करें।',
          en: 'Create a table in your notebook classifying each part as Input, Process, Output, or Power.',
        ),
        BilingualText(
          hi: 'जांचें कि सभी केबल पीछे की ओर सुरक्षित रूप से जुड़ी हुई हैं या नहीं।',
          en: 'Visually check that the display, keyboard, mouse, and power cables are firmly connected (do not unplug).',
        ),
        BilingualText(
          hi: 'UPS ऑन करें, फिर CPU का पावर बटन दबाएं और डेस्कटॉप दिखने का समय नोट करें।',
          en: 'Turn on the UPS, press the CPU power button, and note how many seconds it takes to reach the desktop.',
        ),
        BilingualText(
          hi: 'अवलोकन पूरा होने पर Start Menu -> Power -> Shut down से सिस्टम सुरक्षित बंद करें।',
          en: 'Once finished, safely power off the computer via Start Menu -> Power -> Shut down.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'छात्र प्रत्येक भौतिक घटक का नाम व IPO भूमिका सही बता पाएंगे और कंप्यूटर को सुरक्षित चालू/बंद करना सीखेंगे।',
        en: 'Students can accurately name each physical unit, map its IPO role, and safely start/shut down the PC.',
      ),
    ),
    PracticalTask(
      id: 'basic_1_p2',
      title: BilingualText(
        hi: 'कैलकुलेटर द्वारा IPO चक्र का व्यावहारिक प्रदर्शन',
        en: 'Demonstrating the IPO Cycle Using Windows Calculator',
      ),
      objective: BilingualText(
        hi: 'कच्चे डेटा को इनपुट करके प्रोसेसिंग और प्राप्त सूचना (आउटपुट) का प्रत्यक्ष अनुभव लेना।',
        en: 'Experience raw data input, automatic processing, and meaningful output using Calculator.',
      ),
      toolName: 'Windows Calculator',
      duration: '15 min',
      steps: [
        BilingualText(
          hi: 'Start Menu खोलें और "Calculator" टाइप करके ऐप लॉन्च करें।',
          en: 'Open the Start Menu, type "Calculator", and launch the app.',
        ),
        BilingualText(
          hi: 'पांच विषयों के अंक (जैसे 78, 84, 91, 69, 88) एक-एक करके जोड़ें और कुल योग लिखें।',
          en: 'Enter five subject marks (e.g., 78, 84, 91, 69, 88) and add them to find the total.',
        ),
        BilingualText(
          hi: 'कुल योग को 5 से विभाजित करके प्रतिशत निकालें।',
          en: 'Divide the total sum by 5 to compute the percentage score.',
        ),
        BilingualText(
          hi: 'अपनी कॉपी में लिखें कि कौन-सा भाग Input था, क्या Process हुआ और कौन-सा Output मिला।',
          en: 'Record in your notebook which numbers were Input, what operation was Process, and what became Output.',
        ),
      ],
      expectedOutput: BilingualText(
        hi: 'कुल योग 410 और प्रतिशत 82% की सही गणना तथा IPO चक्र की स्पष्ट समझ।',
        en: 'Accurate total of 410 and average of 82%, paired with a clear mapping of the IPO cycle.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'डेस्कटॉप कंप्यूटर चालू और बंद करने का सही क्रम क्या है?',
        en: 'What is the correct sequence to turn on and shut down a desktop computer?',
      ),
      answer: BilingualText(
        hi: 'चालू करने के लिए: मुख्य पावर स्विच -> UPS -> CPU पावर बटन -> मॉनिटर बटन (यदि बंद हो)। बंद करने के लिए: सभी खुले ऐप बंद करें -> Start Menu -> Power -> Shut down -> स्क्रीन बंद होने पर UPS और मुख्य स्विच बंद करें।',
        en: 'To power on: Main wall switch -> UPS -> CPU power button -> Monitor button (if off). To shut down: Close open apps -> Start Menu -> Power -> Shut down -> wait for screen to turn off, then switch off UPS and wall power.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि आप कैलकुलेटर में गलत संख्या दर्ज कर दें तो कौन-सा सिद्धांत लागू होगा? उदाहरण दें।',
        en: 'Which computing principle applies if you enter wrong numbers into Calculator? Give an example.',
      ),
      answer: BilingualText(
        hi: 'GIGO (Garbage In, Garbage Out) सिद्धांत लागू होता है। जैसे 250 + 50 के बजाय यदि आप 250 + 500 टाइप कर देंगे, तो कंप्यूटर सही नियम से जोड़कर 750 देगा, जो आपकी आवश्यकता के लिए गलत परिणाम है।',
        en: 'The GIGO (Garbage In, Garbage Out) principle applies. If you intend to add 250 + 50 but accidentally type 250 + 500, the computer accurately returns 750, which is still wrong for your goal.',
      ),
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर लैब में उपयोगकर्ता को कौन-सी तीन सावधानियां रखनी चाहिए?',
        en: 'List three precautions a beginner should follow inside a computer lab.',
      ),
      answer: BilingualText(
        hi: '1) कंप्यूटर के पास पानी या खाने-पीने की वस्तु न रखें। 2) बिना अनुमति के केबल या पेन ड्राइव न निकालें/लगाएं। 3) काम समाप्त होने पर सही तरीके से Shut Down करें और कुर्सी व्यवस्थित रखें।',
        en: '1) Keep water and food away from computer desks. 2) Do not unplug cables or insert unknown USB drives without permission. 3) Shut down properly and leave the workstation neat after finishing.',
      ),
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'basic_1_q1',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'कंप्यूटर शब्द की उत्पत्ति किस शब्द से हुई है?',
        en: 'The word "Computer" is derived from which word?',
      ),
      options: [
        BilingualText(hi: 'Compute', en: 'Compute'),
        BilingualText(hi: 'Compare', en: 'Compare'),
        BilingualText(hi: 'Connect', en: 'Connect'),
        BilingualText(hi: 'Control', en: 'Control'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'कंप्यूटर शब्द "Compute" से आया है, जिसका अर्थ गणना करना होता है।',
        en: 'The word computer originates from "Compute", meaning to calculate.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q2',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'IPO चक्र में "P" का क्या अर्थ है?',
        en: 'What does "P" stand for in the IPO cycle?',
      ),
      options: [
        BilingualText(hi: 'Print (प्रिंट)', en: 'Print'),
        BilingualText(hi: 'Process (प्रोसेस)', en: 'Process'),
        BilingualText(hi: 'Power (पावर)', en: 'Power'),
        BilingualText(hi: 'Port (पोर्ट)', en: 'Port'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'IPO का पूर्ण रूप Input – Process – Output है।',
        en: 'IPO stands for Input – Process – Output.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q3',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'आधुनिक कंप्यूटर का जनक किसे कहा जाता है?',
        en: 'Who is known as the Father of the Modern Computer?',
      ),
      options: [
        BilingualText(hi: 'ब्लेज पास्कल', en: 'Blaise Pascal'),
        BilingualText(hi: 'एलन ट्यूरिंग', en: 'Alan Turing'),
        BilingualText(hi: 'चार्ल्स बैबेज', en: 'Charles Babbage'),
        BilingualText(hi: 'बिल गेट्स', en: 'Bill Gates'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'चार्ल्स बैबेज ने एनालिटिकल इंजन का डिजाइन तैयार किया था।',
        en: 'Charles Babbage designed the Analytical Engine, earning the title Father of the Computer.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q4',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'विश्व की पहली कंप्यूटर प्रोग्रामर किसे माना जाता है?',
        en: 'Who is recognized as the world\'s first computer programmer?',
      ),
      options: [
        BilingualText(hi: 'एडा लवलेस', en: 'Ada Lovelace'),
        BilingualText(hi: 'ग्रेस हॉपर', en: 'Grace Hopper'),
        BilingualText(hi: 'मैरी क्यूरी', en: 'Marie Curie'),
        BilingualText(hi: 'मार्गरेट हैमिल्टन', en: 'Margaret Hamilton'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'एडा लवलेस ने चार्ल्स बैबेज के एनालिटिकल इंजन के लिए पहला एल्गोरिदम लिखा था।',
        en: 'Ada Lovelace wrote the first algorithm intended for Charles Babbage\'s Analytical Engine.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q5',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'कच्चे और असंगठित तथ्यों को क्या कहा जाता है?',
        en: 'What are raw, unorganized facts called?',
      ),
      options: [
        BilingualText(hi: 'सूचना (Information)', en: 'Information'),
        BilingualText(hi: 'आउटपुट (Output)', en: 'Output'),
        BilingualText(hi: 'प्रोग्राम (Program)', en: 'Program'),
        BilingualText(hi: 'डेटा (Data)', en: 'Data'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'असंगठित तथ्य डेटा कहलाते हैं; प्रोसेस होने पर वे सूचना बनते हैं।',
        en: 'Raw facts are data; once processed into meaning, they become information.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q6',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'प्रथम पीढ़ी के कंप्यूटरों में किस तकनीक का उपयोग हुआ था?',
        en: 'Which technology was used in first-generation computers?',
      ),
      options: [
        BilingualText(hi: 'ट्रांजिस्टर', en: 'Transistors'),
        BilingualText(hi: 'वैक्यूम ट्यूब', en: 'Vacuum Tubes'),
        BilingualText(hi: 'माइक्रोप्रोसेसर', en: 'Microprocessors'),
        BilingualText(hi: 'एकीकृत परिपथ (IC)', en: 'Integrated Circuits (IC)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'प्रथम पीढ़ी (1940–1956) के कंप्यूटर वैक्यूम ट्यूब पर आधारित थे।',
        en: 'First-generation computers (1940–1956) relied on vacuum tubes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q7',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'द्वितीय पीढ़ी के कंप्यूटरों का मुख्य इलेक्ट्रॉनिक घटक क्या था?',
        en: 'What was the main electronic component of second-generation computers?',
      ),
      options: [
        BilingualText(hi: 'ट्रांजिस्टर', en: 'Transistors'),
        BilingualText(hi: 'वैक्यूम ट्यूब', en: 'Vacuum Tubes'),
        BilingualText(hi: 'ULSI चिप', en: 'ULSI Chip'),
        BilingualText(hi: 'लेजर डायोड', en: 'Laser Diode'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'ट्रांजिस्टर ने वैक्यूम ट्यूब की जगह ली जिससे कंप्यूटर छोटे व तेज हुए।',
        en: 'Transistors replaced vacuum tubes, making systems smaller, cooler, and faster.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q8',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'तीसरी पीढ़ी के कंप्यूटरों में किसका आविष्कार प्रयोग हुआ?',
        en: 'Which invention powered third-generation computers?',
      ),
      options: [
        BilingualText(hi: 'पंच कार्ड', en: 'Punched Cards'),
        BilingualText(hi: 'मैग्नेटिक ड्रम', en: 'Magnetic Drums'),
        BilingualText(hi: 'इंटीग्रेटेड सर्किट (IC)', en: 'Integrated Circuit (IC)'),
        BilingualText(hi: 'रोबोटिक्स', en: 'Robotics'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'तृतीय पीढ़ी (1964–1971) में IC चिप्स का व्यापक उपयोग हुआ।',
        en: 'The third generation (1964–1971) introduced Integrated Circuits (ICs).',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q9',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'माइक्रोप्रोसेसर किस पीढ़ी की मुख्य पहचान है?',
        en: 'Microprocessors are the defining feature of which generation?',
      ),
      options: [
        BilingualText(hi: 'प्रथम पीढ़ी', en: 'First generation'),
        BilingualText(hi: 'द्वितीय पीढ़ी', en: 'Second generation'),
        BilingualText(hi: 'तृतीय पीढ़ी', en: 'Third generation'),
        BilingualText(hi: 'चतुर्थ पीढ़ी', en: 'Fourth generation'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'चतुर्थ पीढ़ी ने VLSI माइक्रोप्रोसेसर के माध्यम से पर्सनल कंप्यूटर दिए।',
        en: 'Fourth-generation computers use VLSI microprocessors that enabled personal PCs.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q10',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'पांचवीं पीढ़ी के कंप्यूटर मुख्यतः किस तकनीक पर केंद्रित हैं?',
        en: 'Fifth-generation computers mainly focus on which technology?',
      ),
      options: [
        BilingualText(hi: 'आर्टिफिशियल इंटेलिजेंस (AI)', en: 'Artificial Intelligence (AI)'),
        BilingualText(hi: 'वैक्यूम ट्यूब', en: 'Vacuum Tubes'),
        BilingualText(hi: 'अबेकस मोती', en: 'Abacus Beads'),
        BilingualText(hi: 'एनालॉग गेज', en: 'Analog Gauges'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'पांचवीं पीढ़ी ULSI और AI आधारित बुद्धिमान प्रणालियों पर केंद्रित है।',
        en: 'Fifth-generation computing focuses on ULSI chips and Artificial Intelligence (AI).',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q11',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'सबसे पहला ज्ञात गणना यंत्र कौन-सा है?',
        en: 'Which is the earliest known mechanical counting device?',
      ),
      options: [
        BilingualText(hi: 'ENIAC', en: 'ENIAC'),
        BilingualText(hi: 'पास्कलाइन', en: 'Pascaline'),
        BilingualText(hi: 'अबेकस (Abacus)', en: 'Abacus'),
        BilingualText(hi: 'कैलकुलेटर', en: 'Calculator'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'अबेकस को सबसे पुराना गणना यंत्र माना जाता है।',
        en: 'The Abacus is considered the earliest known counting frame in history.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q12',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'GIGO का सही पूर्ण रूप क्या है?',
        en: 'What is the correct full form of GIGO?',
      ),
      options: [
        BilingualText(hi: 'Get In, Get Out', en: 'Get In, Get Out'),
        BilingualText(hi: 'Garbage In, Garbage Out', en: 'Garbage In, Garbage Out'),
        BilingualText(hi: 'Good Input, Great Output', en: 'Good Input, Great Output'),
        BilingualText(hi: 'General Input, General Output', en: 'General Input, General Output'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत डेटा डालने से गलत परिणाम मिलने को GIGO कहते हैं।',
        en: 'Garbage In, Garbage Out expresses that inaccurate input leads to inaccurate output.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q13',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'निम्न में से कौन-सी कंप्यूटर की विशेषता नहीं है?',
        en: 'Which of the following is NOT a characteristic of a computer?',
      ),
      options: [
        BilingualText(hi: 'उच्च गति', en: 'High Speed'),
        BilingualText(hi: 'सटीकता', en: 'Accuracy'),
        BilingualText(hi: 'लगन (Diligence)', en: 'Diligence'),
        BilingualText(hi: 'भावनाएं और बुद्धिमत्ता (IQ)', en: 'Feelings and Natural IQ'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'कंप्यूटर में अपनी भावनाएं या प्राकृतिक IQ नहीं होता।',
        en: 'Computers have no emotions or natural human intelligence.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q14',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'कंप्यूटर की बिना थके लगातार काम करने की क्षमता क्या कहलाती है?',
        en: 'A computer\'s ability to work tirelessly for hours is called:',
      ),
      options: [
        BilingualText(hi: 'लगन / कर्मठता (Diligence)', en: 'Diligence'),
        BilingualText(hi: 'बहुउपयोगिता (Versatility)', en: 'Versatility'),
        BilingualText(hi: 'स्वचालन (Automation)', en: 'Automation'),
        BilingualText(hi: 'स्टोरेज (Storage)', en: 'Storage'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'मनुष्य थकता है, परंतु कंप्यूटर बिना थकान काम करता है — इसे Diligence कहते हैं।',
        en: 'Working continuously without fatigue or boredom is called diligence.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q15',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'मौसम पूर्वानुमान और अंतरिक्ष अनुसंधान में कौन-सा कंप्यूटर उपयोग होता है?',
        en: 'Which type of computer is used for weather forecasting and space research?',
      ),
      options: [
        BilingualText(hi: 'माइक्रो कंप्यूटर', en: 'Microcomputer'),
        BilingualText(hi: 'सुपर कंप्यूटर', en: 'Supercomputer'),
        BilingualText(hi: 'स्मार्टफोन', en: 'Smartphone'),
        BilingualText(hi: 'नोटबुक PC', en: 'Notebook PC'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'अत्यधिक जटिल गणनाओं के लिए सबसे तेज सुपर कंप्यूटर प्रयुक्त होते हैं।',
        en: 'Supercomputers handle massive scientific simulations and weather models.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q16',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'निम्न में से कौन भारत का प्रसिद्ध सुपर कंप्यूटर है?',
        en: 'Which of the following is a famous Indian supercomputer?',
      ),
      options: [
        BilingualText(hi: 'ENIAC', en: 'ENIAC'),
        BilingualText(hi: 'Pascaline', en: 'Pascaline'),
        BilingualText(hi: 'PARAM', en: 'PARAM'),
        BilingualText(hi: 'Abacus', en: 'Abacus'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'PARAM श्रृंखला भारत के स्वदेशी सुपर कंप्यूटरों का गौरव है।',
        en: 'The PARAM series represents India\'s landmark supercomputers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q17',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'लैपटॉप और डेस्कटॉप किस श्रेणी के कंप्यूटर हैं?',
        en: 'Laptops and desktops belong to which category of computers?',
      ),
      options: [
        BilingualText(hi: 'मेनफ्रेम कंप्यूटर', en: 'Mainframe computer'),
        BilingualText(hi: 'मिनी कंप्यूटर', en: 'Minicomputer'),
        BilingualText(hi: 'सुपर कंप्यूटर', en: 'Supercomputer'),
        BilingualText(hi: 'माइक्रो कंप्यूटर', en: 'Microcomputer'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(
        hi: 'व्यक्तिगत उपयोग के PC, लैपटॉप और टैबलेट माइक्रो कंप्यूटर कहलाते हैं।',
        en: 'Personal PCs, laptops, and tablets are all microcomputers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q18',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'अस्पताल की ICU में प्रयुक्त ECG मॉनिटर किस प्रकार का कंप्यूटर है?',
        en: 'An ECG monitor used in a hospital ICU is an example of which computer type?',
      ),
      options: [
        BilingualText(hi: 'हाइब्रिड कंप्यूटर', en: 'Hybrid computer'),
        BilingualText(hi: 'केवल सुपर कंप्यूटर', en: 'Only supercomputer'),
        BilingualText(hi: 'मैकेनिकल कैलकुलेटर', en: 'Mechanical calculator'),
        BilingualText(hi: 'केवल मेनफ्रेम', en: 'Only mainframe'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'हाइब्रिड कंप्यूटर एनालॉग सिग्नल मापकर उन्हें डिजिटल रूप में दिखाते हैं।',
        en: 'Hybrid computers combine analog signal sensing with digital display and calculation.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q19',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: 'डिजिटल कंप्यूटर किन दो अंकों (Binary) पर कार्य करता है?',
        en: 'Digital computers work using which two binary digits?',
      ),
      options: [
        BilingualText(hi: '1 और 2', en: '1 and 2'),
        BilingualText(hi: '0 और 1', en: '0 and 1'),
        BilingualText(hi: '2 और 8', en: '2 and 8'),
        BilingualText(hi: '0 और 9', en: '0 and 9'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'डिजिटल कंप्यूटर केवल बाइनरी संख्या प्रणाली (0 और 1) समझते हैं।',
        en: 'Digital computers operate purely on binary digits 0 and 1.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_q20',
      courseId: 'basic',
      chapterId: 'basic_1',
      prompt: BilingualText(
        hi: '20-20-20 नेत्र सुरक्षा नियम में स्क्रीन से कितनी देर के लिए नज़र हटानी चाहिए?',
        en: 'In the 20-20-20 eye rule, for how many seconds should you look away from the screen?',
      ),
      options: [
        BilingualText(hi: '5 सेकंड', en: '5 seconds'),
        BilingualText(hi: '10 सेकंड', en: '10 seconds'),
        BilingualText(hi: '20 सेकंड', en: '20 seconds'),
        BilingualText(hi: '60 सेकंड', en: '60 seconds'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(
        hi: 'हर 20 मिनट बाद 20 फीट दूर 20 सेकंड देखने से आँखों की थकान कम होती है।',
        en: 'Every 20 minutes, looking 20 feet away for 20 seconds relieves eye strain.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb1',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: '________ को आधुनिक कंप्यूटर का जनक कहा जाता है।',
        en: '________ is known as the Father of the Modern Computer.',
      ),
      acceptedAnswers: ['charles babbage', 'babbage'],
      explanation: BilingualText(
        hi: 'चार्ल्स बैबेज ने एनालिटिकल इंजन का निर्माण प्रस्तावित किया था।',
        en: 'Charles Babbage conceptualized the Analytical Engine.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb2',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर एक ________ मशीन है जो कच्चे डेटा को सूचना में बदलती है।',
        en: 'A computer is an ________ machine that converts raw data into information.',
      ),
      acceptedAnswers: ['electronic'],
      explanation: BilingualText(
        hi: 'कंप्यूटर बिजली के संकेतों पर चलने वाली इलेक्ट्रॉनिक मशीन है।',
        en: 'A computer is an electronic device powered by electrical signals.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb3',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रोसेस किए गए अर्थपूर्ण डेटा को ________ कहा जाता है।',
        en: 'Processed and meaningful data is called ________.',
      ),
      acceptedAnswers: ['information'],
      explanation: BilingualText(
        hi: 'कच्चे डेटा को व्यवस्थित करने पर वह सूचना (Information) बन जाता है।',
        en: 'Once organized and processed, raw data becomes information.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb4',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर की कार्यप्रणाली के तीन मुख्य चरणों का संक्षिप्त नाम ________ है।',
        en: 'The short name for the three-stage working cycle of a computer is ________.',
      ),
      acceptedAnswers: ['ipo', 'ipo cycle'],
      explanation: BilingualText(
        hi: 'Input – Process – Output चक्र को संक्षेप में IPO कहते हैं।',
        en: 'Input – Process – Output is abbreviated as IPO.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb5',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'गलत इनपुट पर गलत आउटपुट मिलने का सिद्धांत ________ कहलाता है।',
        en: 'The rule that wrong input produces wrong output is called ________.',
      ),
      acceptedAnswers: ['gigo'],
      explanation: BilingualText(
        hi: 'GIGO का अर्थ Garbage In, Garbage Out होता है।',
        en: 'GIGO stands for Garbage In, Garbage Out.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb6',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'प्रथम पीढ़ी के कंप्यूटरों में ________ का उपयोग हुआ था।',
        en: 'First-generation computers used ________ as their primary component.',
      ),
      acceptedAnswers: ['vacuum tubes', 'vacuum tube'],
      explanation: BilingualText(
        hi: 'पहली पीढ़ी में बड़े आकार की वैक्यूम ट्यूब प्रयुक्त होती थीं।',
        en: 'First-generation computers relied on large glass vacuum tubes.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb7',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'सबसे पहला ज्ञात गणना यंत्र ________ था।',
        en: 'The earliest known counting device was the ________.',
      ),
      acceptedAnswers: ['abacus'],
      explanation: BilingualText(
        hi: 'मोतियों के फ्रेम वाला अबेकस हजारों साल पहले विकसित हुआ।',
        en: 'The bead-based Abacus was invented thousands of years ago.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb8',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर में अपनी ________ (IQ) नहीं होती।',
        en: 'A computer has zero natural ________ (IQ).',
      ),
      acceptedAnswers: ['intelligence', 'iq'],
      explanation: BilingualText(
        hi: 'कंप्यूटर केवल मानव निर्देशों का पालन करता है; इसमें अपनी प्राकृतिक बुद्धि नहीं होती।',
        en: 'A computer only follows instructions and possesses no natural intelligence.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb9',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'भारत के प्रसिद्ध स्वदेशी सुपर कंप्यूटर की श्रृंखला का नाम ________ है।',
        en: 'India\'s famous indigenous supercomputer series is named ________.',
      ),
      acceptedAnswers: ['param'],
      explanation: BilingualText(
        hi: 'PARAM भारत की प्रतिष्ठित सुपर कंप्यूटर श्रृंखला है।',
        en: 'PARAM is India\'s pioneering series of supercomputers.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_fb10',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.fillBlank,
      prompt: BilingualText(
        hi: 'कंप्यूटर के भौतिक भाग जिन्हें हम छू सकते हैं, ________ कहलाते हैं।',
        en: 'The physical parts of a computer that you can touch are called ________.',
      ),
      acceptedAnswers: ['hardware'],
      explanation: BilingualText(
        hi: 'मॉनिटर, कीबोर्ड, माउस जैसे भौतिक उपकरण हार्डवेयर कहलाते हैं।',
        en: 'Tangible components like monitor, keyboard, and mouse are hardware.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf1',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर बिना बिजली या बैटरी के काम कर सकता है।',
        en: 'A computer can operate without electricity or a battery.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — कंप्यूटर एक इलेक्ट्रॉनिक यंत्र है जिसे ऊर्जा की आवश्यकता होती है।',
        en: 'False — a computer is an electronic device and requires electrical power.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf2',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'चार्ल्स बैबेज ने एनालिटिकल इंजन डिजाइन किया था।',
        en: 'Charles Babbage designed the Analytical Engine.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — इसी कारण उन्हें कंप्यूटर का जनक कहा जाता है।',
        en: 'True — this achievement earned him the title Father of the Computer.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf3',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर को लगातार काम करने से थकान और बोरियत होती है।',
        en: 'A computer feels tired and bored when working continuously.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — लगन (Diligence) इसकी मुख्य विशेषता है; यह कभी नहीं थकता।',
        en: 'False — diligence ensures computers never experience fatigue or boredom.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf4',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'सही इनपुट और निर्देश देने पर कंप्यूटर अत्यधिक सटीक परिणाम देता है।',
        en: 'Given accurate input and instructions, a computer produces highly accurate results.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — त्रुटियां सामान्यतः मानवीय इनपुट या सॉफ्टवेयर बग से होती हैं।',
        en: 'True — errors usually come from wrong human input or software bugs.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf5',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'पांचवीं पीढ़ी के कंप्यूटर वैक्यूम ट्यूब पर आधारित हैं।',
        en: 'Fifth-generation computers are based on vacuum tubes.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — वैक्यूम ट्यूब पहली पीढ़ी में थे; पांचवीं पीढ़ी AI और ULSI पर आधारित है।',
        en: 'False — vacuum tubes belonged to the 1st generation; 5th generation uses AI and ULSI.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf6',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'स्मार्टफोन और लैपटॉप माइक्रो कंप्यूटर के उदाहरण हैं।',
        en: 'Smartphones and laptops are examples of microcomputers.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — व्यक्तिगत उपयोग वाले कंप्यूटर माइक्रो कंप्यूटर श्रेणी में आते हैं।',
        en: 'True — personal computing devices belong to the microcomputer class.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf7',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'सुपर कंप्यूटर घरों में केवल लेटर टाइप करने के लिए बनाए जाते हैं।',
        en: 'Supercomputers are built for homes just to type letters.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — सुपर कंप्यूटर मौसम, रक्षा व बड़े वैज्ञानिक शोध के लिए बनाए जाते हैं।',
        en: 'False — supercomputers serve complex research, climate, and scientific workloads.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf8',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'डेटा हमेशा प्रोसेसिंग के बाद सूचना के रूप में प्राप्त होता है।',
        en: 'Meaningful information is obtained after raw data is processed.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — प्रोसेसिंग से कच्चा डेटा अर्थपूर्ण सूचना बनता है।',
        en: 'True — processing transforms raw facts into useful information.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf9',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'कंप्यूटर को बंद करने के लिए हमेशा सीधे मुख्य बिजली स्विच बंद करना चाहिए।',
        en: 'You should always turn off the wall power switch directly to shut down a PC.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(
        hi: 'गलत — इससे डेटा नष्ट हो सकता है; हमेशा Shut Down विकल्प का उपयोग करें।',
        en: 'False — cutting power directly risks data loss; always use the Shut Down option.',
      ),
    ),
    ExamQuestion(
      id: 'basic_1_tf10',
      courseId: 'basic',
      chapterId: 'basic_1',
      type: QuestionType.trueFalse,
      prompt: BilingualText(
        hi: 'ENIAC पहला सामान्य-उद्देश्य इलेक्ट्रॉनिक डिजिटल कंप्यूटर था।',
        en: 'ENIAC was the first general-purpose electronic digital computer.',
      ),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(
        hi: 'सही — ENIAC का निर्माण 1946 में प्रथम पीढ़ी के दौरान हुआ था।',
        en: 'True — ENIAC was completed in 1946 during the first generation.',
      ),
    ),
  ],
  shortQuestions: [
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की परिभाषा लिखिए।',
        en: 'Define a computer.',
      ),
      answer: BilingualText(
        hi: 'कंप्यूटर एक इलेक्ट्रॉनिक मशीन है जो उपयोगकर्ता से डेटा व निर्देश इनपुट के रूप में स्वीकार करती है, उसे प्रोसेस करती है, अर्थपूर्ण आउटपुट देती है और भविष्य के उपयोग हेतु स्टोर करती है।',
        en: 'A computer is an electronic machine that accepts data and instructions as input, processes them, outputs meaningful information, and stores data for future use.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'IPO चक्र क्या है?',
        en: 'What is the IPO cycle?',
      ),
      answer: BilingualText(
        hi: 'IPO चक्र (Input–Process–Output) कंप्यूटर की कार्यप्रणाली है: पहले डेटा इनपुट होता है, फिर CPU उसे प्रोसेस करता है और अंत में आउटपुट डिवाइस पर परिणाम दिखाई देता है।',
        en: 'The IPO cycle (Input–Process–Output) describes how a computer works: raw data is entered as input, processed by the CPU, and delivered as useful output.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'डेटा और सूचना में एक उदाहरण सहित अंतर बताइए।',
        en: 'Differentiate between data and information with an example.',
      ),
      answer: BilingualText(
        hi: 'डेटा कच्चे असंगठित तथ्य होते हैं (जैसे 80, 90, 70), जबकि सूचना प्रोसेस किया हुआ अर्थपूर्ण रूप है (जैसे औसत अंक = 80%)।',
        en: 'Data refers to raw, unorganized facts (like 80, 90, 70), whereas information is the processed, meaningful result (like average score = 80%).',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की किन्हीं चार विशेषताओं के नाम लिखिए।',
        en: 'Name any four characteristics of a computer.',
      ),
      answer: BilingualText(
        hi: 'कंप्यूटर की चार प्रमुख विशेषताएं हैं: गति (Speed), सटीकता (Accuracy), लगन (Diligence), और बहुउपयोगिता (Versatility)।',
        en: 'Four major characteristics of a computer are Speed, Accuracy, Diligence, and Versatility.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'GIGO सिद्धांत क्या समझाता है?',
        en: 'What does the GIGO principle explain?',
      ),
      answer: BilingualText(
        hi: 'GIGO (Garbage In, Garbage Out) बताता है कि यदि कंप्यूटर को गलत या त्रुटिपूर्ण इनपुट दिया जाएगा तो वह परिणाम भी गलत ही देगा।',
        en: 'GIGO (Garbage In, Garbage Out) states that if inaccurate or flawed data is entered, the computer will also output inaccurate results.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'चार्ल्स बैबेज को कंप्यूटर का जनक क्यों कहा जाता है?',
        en: 'Why is Charles Babbage called the Father of the Computer?',
      ),
      answer: BilingualText(
        hi: 'क्योंकि 1837 में उन्होंने एनालिटिकल इंजन का डिजाइन बनाया था, जिसमें पहली बार आधुनिक कंप्यूटर जैसी इनपुट, मेमोरी, प्रोसेसिंग और आउटपुट की संरचना थी।',
        en: 'Because in 1837 he designed the Analytical Engine, introducing input, memory, processing, and output concepts foundational to modern computers.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'सुपर कंप्यूटर और माइक्रो कंप्यूटर में क्या अंतर है?',
        en: 'What is the difference between a supercomputer and a microcomputer?',
      ),
      answer: BilingualText(
        hi: 'सुपर कंप्यूटर अत्यंत तेज, विशाल और महंगे होते हैं जिन्हें मौसम विज्ञान व अंतरिक्ष शोध में उपयोग करते हैं। माइक्रो कंप्यूटर छोटे व सस्ते होते हैं, जैसे लैपटॉप और डेस्कटॉप।',
        en: 'Supercomputers are massive, ultra-fast systems used for weather and scientific research, while microcomputers are affordable personal devices like desktops and laptops.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'हाइब्रिड कंप्यूटर क्या होते हैं? एक उदाहरण दें।',
        en: 'What are hybrid computers? Give one example.',
      ),
      answer: BilingualText(
        hi: 'जो कंप्यूटर एनालॉग और डिजिटल दोनों के गुण रखते हैं वे हाइब्रिड कंप्यूटर कहलाते हैं। उदाहरण: अस्पतालों के ICU में लगा ECG मॉनिटर।',
        en: 'Hybrid computers combine analog sensing with digital processing. Example: an ECG monitoring system in a hospital ICU.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की दो मुख्य सीमाएं लिखिए।',
        en: 'Write two major limitations of a computer.',
      ),
      answer: BilingualText(
        hi: '1) इसमें अपनी बुद्धिमत्ता (Zero IQ) और भावनाएं नहीं होतीं। 2) यह काम करने के लिए पूरी तरह बिजली और मानव निर्देशों पर निर्भर करता है।',
        en: '1) It lacks natural intelligence (Zero IQ) and emotions. 2) It relies completely on electricity and human-written instructions.',
      ),
    ),
    ShortQuestion(
      question: BilingualText(
        hi: '20-20-20 नियम क्या है?',
        en: 'What is the 20-20-20 rule?',
      ),
      answer: BilingualText(
        hi: 'यह आंखों को स्वस्थ रखने का नियम है: कंप्यूटर पर हर 20 मिनट बाद 20 फीट दूर किसी वस्तु को 20 सेकंड तक देखना चाहिए।',
        en: 'It is an eye-care habit: every 20 minutes on a screen, look at an object 20 feet away for 20 seconds.',
      ),
    ),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की प्रमुख विशेषताओं और सीमाओं का विस्तार से वर्णन कीजिए।',
        en: 'Explain in detail the key characteristics and limitations of a computer.',
      ),
      outlineAnswer: BilingualText(
        hi: 'प्रमुख विशेषताएं:\n1. गति (Speed): नैनोसेकंड में लाखों गणनाएं।\n2. सटीकता (Accuracy): सही इनपुट पर लगभग शून्य त्रुटि।\n3. लगन (Diligence): बिना थकान घंटों एक जैसा प्रदर्शन।\n4. बहुउपयोगिता (Versatility): शिक्षा, बैंक, अस्पताल और मीडिया में अलग-अलग कार्य।\n5. विशाल स्टोरेज: डेटा को वर्षों सुरक्षित रखना।\n6. स्वचालन (Automation): एक बार कमांड से कार्य पूरा करना।\n\nसीमाएं:\n1. Zero IQ — स्वयं निर्णय लेने की क्षमता नहीं।\n2. भावनाएं नहीं — मानवीय संवेदना या नैतिक समझ नहीं।\n3. GIGO — गलत इनपुट पर गलत परिणाम।\n4. बिजली व रखरखाव पर निर्भरता।',
        en: 'Key Characteristics:\n1. Speed: Executes millions of operations in nanoseconds.\n2. Accuracy: Virtually error-free when given correct data and programs.\n3. Diligence: Works continuously without tiredness or boredom.\n4. Versatility: Performs varied jobs across education, banking, health, and design.\n5. Storage: Holds massive datasets reliably for years.\n6. Automation: Completes multi-step workflows automatically.\n\nLimitations:\n1. Zero IQ — cannot think or invent rules independently.\n2. No emotions or moral judgment.\n3. GIGO — wrong input always yields wrong output.\n4. Depends on electricity, software security, and proper care.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'कंप्यूटर की पांच पीढ़ियों का वर्णन कीजिए तथा उनकी तकनीक और उदाहरण लिखिए।',
        en: 'Describe the five generations of computers along with their technologies and examples.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. प्रथम पीढ़ी (1940–1956): Vacuum Tubes — अत्यंत बड़े व गर्म कंप्यूटर (ENIAC, UNIVAC)।\n2. द्वितीय पीढ़ी (1956–1963): Transistors — छोटा आकार, कम बिजली खपत (IBM 7094)।\n3. तृतीय पीढ़ी (1964–1971): Integrated Circuits (IC) — कीबोर्ड व मॉनिटर का आगमन (IBM System/360)।\n4. चतुर्थ पीढ़ी (1971–वर्तमान): Microprocessors (VLSI) — पर्सनल कंप्यूटर, लैपटॉप व इंटरनेट युग।\n5. पंचम पीढ़ी (वर्तमान व भविष्य): ULSI और Artificial Intelligence (AI) — मशीन लर्निंग, स्मार्ट असिस्टेंट व रोबोटिक्स।',
        en: '1. First Generation (1940–1956): Vacuum Tubes — huge, heat-heavy machines (ENIAC, UNIVAC).\n2. Second Generation (1956–1963): Transistors — smaller, faster, more reliable (IBM 7094).\n3. Third Generation (1964–1971): Integrated Circuits (IC) — introduced keyboards and monitors (IBM System/360).\n4. Fourth Generation (1971–Present): Microprocessors (VLSI) — enabled affordable desktops, laptops, and the internet era.\n5. Fifth Generation (Present & Future): ULSI & Artificial Intelligence (AI) — smart assistants, machine learning, and robotics.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'आकार व क्षमता और सिग्नल तकनीक के आधार पर कंप्यूटर का वर्गीकरण समझाइए।',
        en: 'Explain the classification of computers based on size/power and signal type.',
      ),
      outlineAnswer: BilingualText(
        hi: 'आकार व क्षमता के आधार पर:\n1. सुपर कंप्यूटर: सबसे तेज, मौसम व परमाणु शोध (PARAM)।\n2. मेनफ्रेम कंप्यूटर: बैंक व रेलवे जैसे बड़े संस्थानों का डेटाबेस।\n3. मिनी कंप्यूटर: मध्यम स्तर के विभागीय सर्वर।\n4. माइक्रो कंप्यूटर: व्यक्तिगत डेस्कटॉप, लैपटॉप, टैबलेट व स्मार्टफोन।\n\nसिग्नल तकनीक के आधार पर:\n1. एनालॉग: निरंतर भौतिक मान मापना (स्पीडोमीटर)।\n2. डिजिटल: 0 व 1 बाइनरी डेटा प्रोसेसिंग (PC, ATM)।\n3. हाइब्रिड: दोनों का संगम (ICU ECG मॉनिटर)।',
        en: 'By Size and Power:\n1. Supercomputers: Fastest systems for weather and scientific simulation (PARAM).\n2. Mainframes: Large multi-user servers for banks and railways.\n3. Minicomputers: Mid-range systems for medium organizations.\n4. Microcomputers: Personal desktops, laptops, tablets, and smartphones.\n\nBy Signal Type:\n1. Analog: Measures continuous values (speedometer).\n2. Digital: Processes binary 0 and 1 digits (PC, ATM).\n3. Hybrid: Combines analog sensing and digital precision (ICU ECG monitor).',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'दैनिक जीवन के विभिन्न क्षेत्रों में कंप्यूटर के पांच महत्वपूर्ण उपयोग लिखिए।',
        en: 'Describe five important applications of computers in everyday life.',
      ),
      outlineAnswer: BilingualText(
        hi: '1. शिक्षा: स्मार्ट क्लास, ई-लर्निंग, ऑनलाइन परीक्षा और डिजिटल पुस्तकालय।\n2. बैंकिंग व वित्त: ATM, ऑनलाइन बैंकिंग, UPI भुगतान और डिजिटल बहीखाता।\n3. स्वास्थ्य सेवा: डिजिटल मरीज रिकॉर्ड, MRI/CT स्कैन और टेलीमेडिसिन।\n4. यात्रा व संचार: रेलवे/फ्लाइट टिकट बुकिंग, GPS मैप, ईमेल और वीडियो कॉल।\n5. व्यापार व सरकार: इन्वेंटरी प्रबंधन, ऑनलाइन बिलिंग, आधार व पासपोर्ट सेवाएं।',
        en: '1. Education: Smart classrooms, e-learning platforms, online exams, and digital libraries.\n2. Banking & Finance: ATMs, net banking, UPI payments, and digital accounting.\n3. Healthcare: Patient records, MRI/CT imaging, and telemedicine.\n4. Travel & Communication: Ticket reservation, GPS maps, email, and video calls.\n5. Business & Government: Inventory management, billing, digital ID, and passport portals.',
      ),
    ),
    LongQuestion(
      question: BilingualText(
        hi: 'IPO चक्र और डेटा-सूचना के संबंध को चित्र एवं उदाहरण सहित समझाइए।',
        en: 'Explain the IPO cycle and the relationship between data and information with an example.',
      ),
      outlineAnswer: BilingualText(
        hi: 'IPO चक्र चार क्रमिक गतिविधियों से जुड़ा है:\n1. Input: उपयोगकर्ता कीबोर्ड/माउस से कच्चा डेटा डालता है (जैसे 5 विषयों के अंक)।\n2. Process: CPU निर्देशों के अनुसार गणना करता है (अंकों का योग व प्रतिशत निकालना)।\n3. Output: मॉनिटर या प्रिंटर पर अर्थपूर्ण सूचना मिलती है (कुल = 410, प्रतिशत = 82%)।\n4. Storage: परिणाम को हार्ड डिस्क या SSD में भविष्य के लिए सहेजा जाता है।\n\nनिष्कर्ष: इनपुट में दिया गया असंगठित तथ्य डेटा होता है और आउटपुट में मिला उपयोगी परिणाम सूचना कहलाता है।',
        en: 'The IPO cycle connects four sequential steps:\n1. Input: The user enters raw data via keyboard/mouse (e.g., marks in five subjects).\n2. Process: The CPU executes calculations (summing marks and finding the percentage).\n3. Output: The monitor or printer delivers meaningful information (Total = 410, Percentage = 82%).\n4. Storage: Results are stored on an HDD or SSD for future retrieval.\n\nConclusion: Unorganized facts entering the cycle are data, while the meaningful processed results leaving it are information.',
      ),
    ),
  ],
);
