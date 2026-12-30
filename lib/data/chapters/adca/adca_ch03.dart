import '../../../models/course_models.dart';

const Chapter adcaCh03 = Chapter(
  id: 'adca_3',
  courseId: 'adca',
  number: 3,
  title: BilingualText(
    hi: 'टैली प्राइम एवं GST अकाउंटिंग',
    en: 'Tally Prime & GST Accounting',
  ),
  summary: BilingualText(
    hi: 'डबल-एंट्री प्रणाली, गोल्डन रूल्स, ग्रुप्स, लेजर, वाउचर (F4–F9), इन्वेंटरी प्रबंधन, CGST/SGST/IGST, ट्रायल बैलेंस, लाभ-हानि खाता और बैलेंस शीट।',
    en: 'Comprehensive coverage of Double-Entry bookkeeping, Golden Rules, Groups, Ledgers, Vouchers (F4–F9), Inventory, CGST/SGST/IGST, Trial Balance, P&L Account, and Balance Sheet.',
  ),
  introduction: BilingualText(
    hi: 'भारत के लघु, मध्यम और बड़े व्यवसायों में वित्तीय लेखांकन और GST अनुपालन (Compliance) के लिए Tally Prime सबसे लोकप्रिय और विश्वसनीय अकाउंटिंग सॉफ्टवेयर है। इस अध्याय में हम केवल सॉफ्टवेयर के बटन नहीं सीखेंगे, बल्कि डबल-एंट्री बुककीपिंग की नींव और खातों के तीनों गोल्डन रूल्स (Personal, Real, Nominal) को गहराई से समझेंगे। आप सीखेंगे कि Tally Prime में कंपनी कैसे बनाते हैं, ग्रुप्स और लेजर कैसे संरचित किए जाते हैं, F4 से F9 वाउचर का सही उपयोग कैसे होता है, और Stock/Godown इन्वेंटरी के साथ CGST, SGST व IGST की स्वचालित गणना कैसे की जाती है। अंत में ट्रायल बैलेंस, ट्रेडिंग व लाभ-हानि खाता, और बैलेंस शीट का विश्लेषण एवं GST रिटर्न तैयार करने की प्रक्रिया भी कवर की गई है।',
    en: 'Tally Prime is India\'s most widely adopted accounting and GST compliance platform across small, medium, and enterprise businesses. Rather than simply memorizing menus, this chapter grounds you in Double-Entry bookkeeping and the three Golden Rules of Accounting (Personal, Real, Nominal). You will learn company creation, Groups and Ledgers hierarchy, accurate entry of F4–F9 vouchers, inventory tracking with stock items and godowns, and automated CGST/SGST/IGST taxation. Finally, you will interpret Trial Balance, Profit & Loss Accounts, Balance Sheets, and key GST compliance reports.',
    simpleHi: 'भारत में लगभग हर दुकान, ऑफिस और कंपनी की असली अकाउंटिंग Tally Prime पर चलती है—इसीलिए यह स्किल सीधे जॉब दिलाने वाली है। इस अध्याय में हम सिर्फ मेनू रटने के बजाय अकाउंटिंग का असली लॉजिक समझेंगे: Double-Entry और तीनों Golden Rules, 28 Groups, F4 से F9 वाउचर का सटीक उपयोग, गोदाम/स्टॉक इन्वेंटरी और ऑटोमैटिक CGST/SGST/IGST कैलकुलेशन। आखिर में P&L, Balance Sheet और GST रिटर्न पढ़ना भी क्रिस्टल क्लियर हो जाएगा।',
    simpleEn: 'Across Indian businesses, Tally Prime is the everyday backbone of accounting and GST compliance—making it one of the most employable skills in ADCA. Instead of blindly memorizing shortcuts, we\'ll nail the real logic behind Double-Entry and the three Golden Rules, set up Groups, Ledgers, and Inventory cleanly, master F4–F9 vouchers, automate CGST/SGST/IGST, and read Trial Balances, P&L, Balance Sheets, and GST returns with confidence.',
  ),
  durationMinutes: 145,
  notes: [
    NoteSection(
      id: 'adca_3_n1',
      tag: BilingualText(hi: 'मूल सिद्धांत', en: 'Core Theory'),
      heading: BilingualText(
        hi: '1. डबल-एंट्री सिस्टम और अकाउंटिंग समीकरण',
        en: '1. Double-Entry System & Accounting Equation',
      ),
      content: BilingualText(
        hi: 'डबल-एंट्री लेखांकन प्रणाली के अनुसार प्रत्येक व्यावसायिक लेन-देन के दो बराबर और विपरीत प्रभाव होते हैं—एक डेबिट (Dr) और एक क्रेडिट (Cr)। हर समय कुल डेबिट का योग कुल क्रेडिट के योग के बराबर होना अनिवार्य है। यह पूरा सिस्टम मूलभूत लेखांकन समीकरण पर टिका है: `Assets = Liabilities + Capital`। यदि कोई व्यवसाय नकद ₹50,000 लगाकर शुरू होता है, तो Cash (Asset) डेबिट होता है और Capital क्रेडिट होता है।',
        en: 'Under the Double-Entry system, every financial transaction affects at least two accounts with equal and opposite value—one Debit (Dr) and one Credit (Cr). Total debits must always equal total credits. This maintains the fundamental accounting equation: `Assets = Liabilities + Capital`. When an owner invests ₹50,000 cash, Cash (Asset) increases on the debit side while Capital increases on the credit side.',
        simpleHi: 'Double-Entry का सीधा-सा तराज़ू नियम है—बिज़नेस में हर लेन-देन हमेशा दो जगह असर डालता है, बिल्कुल बराबर! एक तरफ Debit (Dr) और दूसरी तरफ Credit (Cr)। अगर तराज़ू एक रुपये भी इधर-उधर हो, तो Tally एंट्री सेव ही नहीं करने देगा। इसी से गोल्डन इक्वेशन हमेशा बैलेंस रहती है: `Assets = Liabilities + Capital`—यानी जो भी संपत्ति है, वह या तो मालिक की पूंजी से आई है या किसी कर्ज/देयता से।',
        simpleEn: 'Think of Double-Entry as a perfectly balanced scale: every transaction touches at least two accounts with equal Debit (Dr) and Credit (Cr) amounts. That balance protects the core equation `Assets = Liabilities + Capital`—everything a business owns is funded by what it owes or what the owner invested. Tally won\'t even let you save an entry if Dr doesn\'t equal Cr.',
      ),
      keyPoints: [
        BilingualText(hi: 'प्रत्येक लेन-देन का द्वैत प्रभाव (Dual Aspect Principle) होता है।', en: 'Every transaction follows the Dual Aspect Principle.'),
        BilingualText(hi: 'त्रुटियां पकड़ने में ट्रायल बैलेंस तुरंत मदद करता है।', en: 'Trial Balance checks arithmetic equality of all debits and credits.'),
        BilingualText(hi: 'Tally Prime असंतुलित (Dr ≠ Cr) वाउचर को सहेजने की अनुमति नहीं देता।', en: 'Tally Prime prevents saving unbalanced vouchers where Dr ≠ Cr.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n2',
      tag: BilingualText(hi: 'गोल्डन रूल्स', en: 'Golden Rules'),
      heading: BilingualText(
        hi: '2. खातों के प्रकार और तीन गोल्डन रूल्स',
        en: '2. Types of Accounts & the Three Golden Rules',
      ),
      content: BilingualText(
        hi: 'पारंपरिक लेखांकन में सभी खातों को तीन श्रेणियों में बांटा जाता है: 1) व्यक्तिगत खाता (Personal Account—व्यक्ति, कंपनी, बैंक, पूंजी), 2) वास्तविक खाता (Real Account—मशीनरी, नकद, भवन जैसी संपत्तियां), और 3) नाममात्र खाता (Nominal Account—वेतन, किराया, बिजली व्यय और आय/ब्याज)। सही डेबिट और क्रेडिट तय करने के लिए तीन गोल्डन रूल्स अनिवार्य रूप से याद होने चाहिए।',
        en: 'Traditional accounting classifies ledgers into three categories: Personal Accounts (individuals, firms, banks, capital), Real Accounts (tangible/intangible assets like cash, machinery, furniture), and Nominal Accounts (expenses, losses, incomes, and gains). Applying the three Golden Rules ensures flawless voucher entries.',
        simpleHi: 'कहां Dr लगेगा और कहां Cr, इसमें कभी कन्फ्यूज़ नहीं होना चाहते? बस तीन छोटे नियम पक्के कर लो। Personal (इंसान, कंपनी, बैंक): जो पाए वह Dr, जो दे वह Cr। Real (कैश, मशीन जैसी संपत्ति): जो अंदर आए वह Dr, जो बाहर जाए वह Cr। Nominal (खर्चे व कमाई): सारे खर्चे/नुकसान Dr, और सारी इनकम/फायदा Cr। बस, रियल जॉब में 99% वाउचर एंट्री यहीं से सही बन जाती हैं!',
        simpleEn: 'Never guess Debit vs Credit again—just match the account type and apply its rule. Personal (people, firms, banks): Debit the receiver, Credit the giver. Real (assets like cash or machines): Debit what comes in, Credit what goes out. Nominal (expenses & income): Debit expenses and losses, Credit incomes and gains. Master those three lines and 99% of voucher entries click right into place.',
      ),
      keyPoints: [
        BilingualText(hi: 'Personal Account: पाने वाले को डेबिट करें, देने वाले को क्रेडिट करें (Debit the Receiver, Credit the Giver)।', en: 'Personal Account: Debit the Receiver, Credit the Giver.'),
        BilingualText(hi: 'Real Account: जो आए उसे डेबिट करें, जो जाए उसे क्रेडिट करें (Debit what comes in, Credit what goes out)।', en: 'Real Account: Debit what comes in, Credit what goes out.'),
        BilingualText(hi: 'Nominal Account: सभी व्यय व हानि डेबिट, सभी आय व लाभ क्रेडिट (Debit expenses & losses, Credit incomes & gains)।', en: 'Nominal Account: Debit all expenses and losses; Credit all incomes and gains.'),
      ],
      example: BilingualText(
        hi: '₹10,000 किराया बैंक से दिया गया: Rent A/c (Nominal - व्यय) Dr ₹10,000; Bank A/c (Personal - देने वाला) Cr ₹10,000।',
        en: 'Paying ₹10,000 rent via bank: Rent A/c (Nominal expense) Dr ₹10,000; Bank A/c (Personal giver) Cr ₹10,000.',
      ),
    ),
    NoteSection(
      id: 'adca_3_n3',
      tag: BilingualText(hi: 'कंपनी सेटअप', en: 'Setup'),
      heading: BilingualText(
        hi: '3. Tally Prime इंटरफेस, Go To और कंपनी निर्माण',
        en: '3. Tally Prime Interface, Go To & Company Creation',
      ),
      content: BilingualText(
        hi: 'Tally Prime ने पुराने Tally.ERP 9 की तुलना में सरल टॉप मेनू और शक्तिशाली `Go To` (`Alt + G`) खोज बार प्रस्तुत किया है। आप बिना वर्तमान स्क्रीन बंद किए सीधे Balance Sheet, Day Book या GST रिपोर्ट देख सकते हैं। कंपनी बनाते समय राज्य (State), वित्तीय वर्ष की शुरुआत (`01-Apr-20XX`), और `F11` फीचर्स से GST व इन्वेंटरी सक्रिय करना अत्यंत महत्वपूर्ण है क्योंकि राज्य के आधार पर ही CGST+SGST या IGST तय होता है।',
        en: 'Tally Prime streamlines navigation with a clean top bar and universal `Go To` (`Alt + G`) search, allowing accountants to inspect Balance Sheet or GST reports without leaving an active voucher. During Company Creation, setting the exact State, Financial Year beginning (`01-Apr-20XX`), and enabling GST/Inventory under `F11` Features is critical because state codes govern intra-state versus inter-state taxes.',
        simpleHi: 'Tally Prime का सबसे प्यारा फीचर है `Alt + G` (Go To)—बिल बनाते-बनाते बिना काम अधूरा छोड़े सीधे Balance Sheet या GST रिपोर्ट देख आओ! कंपनी बनाते समय बस एक चीज़ बहुत ध्यान से भरना: State और Financial Year (`01-Apr-20XX`)। क्योंकि इसी राज्य से Tally तय करता है कि बिल में CGST+SGST लगाना है या IGST। और सेव करते ही `F11` में जाकर Inventory व GST को Yes करना मत भूलना।',
        simpleEn: 'The biggest time-saver in Tally Prime is `Alt + G` (Go To)—it lets you jump straight into a Balance Sheet or GST report without closing the voucher you\'re typing. During company setup, double-check your State, Financial Year (`01-Apr-20XX`), and turn on GST/Inventory in `F11`. Get the State wrong, and Tally won\'t know whether to apply CGST+SGST or IGST.',
      ),
      steps: [
        BilingualText(hi: 'Create Company चुनें और नाम, पता, State (जैसे Uttar Pradesh), PIN दर्ज करें।', en: 'Select Create Company and enter legal name, address, State, and PIN.'),
        BilingualText(hi: 'Financial Year Begins From `1-4-2026` और Books Beginning From सेट करें।', en: 'Set Financial Year beginning date and Books beginning date.'),
        BilingualText(hi: '`Ctrl + A` से सेव करें; खुलने वाले `F11` फीचर स्क्रीन में Maintain Inventory व Enable GST को Yes करें।', en: 'Save with `Ctrl + A`; enable Maintain Inventory and GST in the `F11` screen.'),
        BilingualText(hi: 'कंपनी का 15-अंकीय GSTIN और मासिक/त्रैमासिक रिटर्न अवधि दर्ज करें।', en: 'Enter the 15-character GSTIN and filing periodicity (Monthly/QRMP).'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n4',
      tag: BilingualText(hi: 'चार्ट ऑफ अकाउंट्स', en: 'Groups & Ledgers'),
      heading: BilingualText(
        hi: '4. पूर्व-निर्धारित ग्रुप्स और लेजर संरचना',
        en: '4. Pre-Defined Accounting Groups & Ledgers',
      ),
      content: BilingualText(
        hi: 'Tally Prime में पहले से **28 पूर्व-निर्धारित ग्रुप्स** उपलब्ध होते हैं—इनमें **15 प्राइमरी ग्रुप्स** और **13 सब-ग्रुप्स** हैं। केवल दो लेजर डिफॉल्ट रूप से बने होते हैं: `Cash` और `Profit & Loss A/c`। प्रत्येक नया लेजर सही ग्रुप में रखना अनिवार्य है क्योंकि ग्रुप ही यह तय करता है कि लेजर Trial Balance, P&L Account या Balance Sheet में कहाँ प्रदर्शित होगा।',
        en: 'Tally Prime provides **28 pre-defined accounting groups**: **15 Primary Groups** and **13 Sub-Groups**. Only two ledgers exist by default: `Cash` and `Profit & Loss A/c`. Assigning every custom ledger to the correct parent group ensures automatic placement inside the Trial Balance, P&L Account, or Balance Sheet.',
        simpleHi: 'एग्जाम और इंटरव्यू में यह सवाल पक्का आता है: Tally में पहले से **28 Groups** (15 Primary + 13 Sub-groups) और सिर्फ **2 Ledgers** (`Cash` और `Profit & Loss A/c`) बने होते हैं। Groups को अलग-अलग लेबल वाली दराज़ें समझिए—सही लेजर सही दराज़ में डालोगे (जैसे उधार ग्राहक `Sundry Debtors` में, और सप्लायर `Sundry Creditors` में), तो P&L और Balance Sheet अपने आप एकदम सटीक बन जाएंगी!',
        simpleEn: 'Here\'s a classic exam and interview fact: Tally Prime comes with **28 pre-built Groups** (15 Primary, 13 Sub-Groups) and just **2 default Ledgers** (`Cash` and `Profit & Loss A/c`). Think of Groups as labeled filing drawers. Drop every new ledger into the right drawer—customers under `Sundry Debtors`, suppliers under `Sundry Creditors`, tax under `Duties & Taxes`—and Tally builds accurate financial statements automatically.',
      ),
      keyPoints: [
        BilingualText(hi: 'ग्राहक (उधार बिक्री) -> `Sundry Debtors`; आपूर्तिकर्ता (उधार खरीद) -> `Sundry Creditors`।', en: 'Credit customers -> `Sundry Debtors`; credit suppliers -> `Sundry Creditors`.'),
        BilingualText(hi: 'बिक्री/खरीद लेजर -> क्रमशः `Sales Accounts` और `Purchase Accounts`।', en: 'Sales & Purchase ledgers -> `Sales Accounts` and `Purchase Accounts`.'),
        BilingualText(hi: 'CGST, SGST, IGST लेजर -> `Duties & Taxes`।', en: 'CGST, SGST, IGST ledgers -> `Duties & Taxes`.'),
        BilingualText(hi: 'ऑफिस किराया, वेतन, बिजली -> `Indirect Expenses`; कारखाना मजदूरी/ढुलाई -> `Direct Expenses`।', en: 'Office rent/salary -> `Indirect Expenses`; factory wages/freight inward -> `Direct Expenses`.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n5',
      tag: BilingualText(hi: 'वाउचर F4–F5', en: 'Contra & Payment'),
      heading: BilingualText(
        hi: '5. कॉन्ट्रा (F4) और पेमेंट (F5) वाउचर',
        en: '5. Contra (F4) & Payment (F5) Vouchers',
      ),
      content: BilingualText(
        hi: 'Tally में प्रत्येक वित्तीय घटना को वाउचर के रूप में दर्ज किया जाता है। `F4` (Contra) केवल नकद और बैंक के बीच आंतरिक हस्तांतरण के लिए होता है—जैसे बैंक में नकद जमा करना, बैंक से नकद निकालना, या एक बैंक खाते से दूसरे बैंक खाते में फंड ट्रांसफर करना। `F5` (Payment) किसी बाहरी पक्ष, कर्मचारी, बिजली बिल, किराया या आपूर्तिकर्ता को नकद/बैंक भुगतान करने पर उपयोग होता है।',
        en: 'Every transaction in Tally is recorded through a designated voucher. `F4` (Contra) exclusively records internal transfers involving Cash and Bank accounts—cash deposits, cash withdrawals, or bank-to-bank transfers. `F5` (Payment) records all outgoing payments to suppliers, employees, landlords, or expenses via cash or bank.',
        simpleHi: '`F4` और `F5` में बिल्कुल कन्फ्यूजन मत रखिए! अगर पैसा सिर्फ आपकी ही जेब (Cash) और आपके ही बैंक (Bank) के बीच घूम रहा है—जमा, निकासी, या एक बैंक से दूसरे बैंक ट्रांसफर—तो आँख बंद करके `F4` (Contra) लगाओ। और जैसे ही पैसा किसी बाहरी को गया—किराया, सैलरी, बिजली बिल, या सप्लायर का पेमेंट—तो वह `F5` (Payment) है।',
        simpleEn: 'It\'s super easy to tell `F4` and `F5` apart. If money is just moving within your own business pockets—Cash to Bank, Bank to Cash, or Bank A to Bank B—it\'s `F4` (Contra). The moment money leaves your business to pay rent, salary, bills, or a supplier, reach for `F5` (Payment).',
      ),
      keyPoints: [
        BilingualText(hi: 'F4 नियम: केवल `Cash`, `Bank Accounts`, और `Bank OD` लेजर ही प्रयोग होते हैं।', en: 'F4 rule: Only `Cash`, `Bank Accounts`, and `Bank OD` ledgers appear.'),
        BilingualText(hi: 'F5 को Single Entry मोड में भी चलाया जा सकता है (`Ctrl + H` Change Mode)।', en: 'Switch voucher modes (Single/Double/Invoice) anytime via `Ctrl + H`.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n6',
      tag: BilingualText(hi: 'वाउचर F6–F7', en: 'Receipt & Journal'),
      heading: BilingualText(
        hi: '6. रिसीप्ट (F6) और जर्नल (F7) वाउचर',
        en: '6. Receipt (F6) & Journal (F7) Vouchers',
      ),
      content: BilingualText(
        hi: 'जब व्यवसाय को ग्राहकों, पूंजी निवेश, किराये की आय या बैंक ब्याज के रूप में धन प्राप्त होता है, तो उसे `F6` (Receipt) वाउचर में दर्ज किया जाता है। `F7` (Journal) गैर-नकद (Non-Cash) समायोजन प्रविष्टियों के लिए होता है—जैसे संपत्ति पर मूल्यह्रास (Depreciation), बकाया वेतन (Outstanding Expense), डूबत ऋण (Bad Debts), या दो लेजर के बीच समायोजन।',
        en: '`F6` (Receipt) records all incoming cash or bank receipts from customers, capital infusion, rent received, or commissions. `F7` (Journal) handles non-cash adjustment entries—such as depreciation on fixed assets, outstanding expenses, prepaid adjustments, and bad debts—where neither cash nor bank flows directly.',
        simpleHi: 'बिज़नेस में किसी भी रास्ते से कैश या बैंक में पैसा आए—कस्टमर से पेमेंट, मालिक की पूंजी, या कमीशन—उसे `F6` (Receipt) में चढ़ा दो। वहीं `F7` (Journal) एक ख़ास वाउचर है जहां कोई कैश/बैंक नहीं हिलता; यह सिर्फ अकाउंटिंग एडजस्टमेंट के लिए होता है, जैसे मशीन का Depreciation, बकाया सैलरी, या Bad Debts सेटल करना।',
        simpleEn: 'Whenever real money flows *into* your cash drawer or bank account—from customers, fresh capital, or interest—log it under `F6` (Receipt). `F7` (Journal) is strictly for non-cash accounting adjustments where no money physically moves, like depreciation on machinery, outstanding salary, or writing off bad debts.',
      ),
      example: BilingualText(
        hi: 'मशीनरी पर ₹5,000 मूल्यह्रास (`F7`): Depreciation A/c Dr ₹5,000; Machinery A/c Cr ₹5,000।',
        en: 'Recording ₹5,000 depreciation (`F7`): Depreciation A/c Dr ₹5,000; Machinery A/c Cr ₹5,000.',
      ),
    ),
    NoteSection(
      id: 'adca_3_n7',
      tag: BilingualText(hi: 'वाउचर F8–F9', en: 'Sales & Purchase'),
      heading: BilingualText(
        hi: '7. सेल्स (F8), परचेज (F9) एवं डेबिट/क्रेडिट नोट',
        en: '7. Sales (F8), Purchase (F9), Debit & Credit Notes',
      ),
      content: BilingualText(
        hi: 'सामान या सेवा बेचने पर `F8` (Sales) और खरीदने पर `F9` (Purchase) वाउचर उपयोग होता है। इन्हें `Item Invoice` मोड (मात्रा, दर, HSN व GST के साथ) या `Accounting Invoice` मोड (सेवा बिल के लिए) में दर्ज किया जाता है। माल वापसी के लिए दो विशेष वाउचर हैं: `Alt + F6` (Credit Note / Sales Return) और `Alt + F5` (Debit Note / Purchase Return)।',
        en: '`F8` (Sales) records sales of goods or services, while `F9` (Purchase) records inward purchases. Use `Item Invoice` mode when tracking stock quantities, rates, and HSN codes, or `Accounting Invoice` mode for pure services. For returns and post-sale price adjustments, use Credit Note (`Alt + F6`, Sales Return) and Debit Note (`Alt + F5`, Purchase Return).',
        simpleHi: 'असली रोज़मर्रा की बिलिंग यहीं होती है: बेचना है तो `F8` (Sales), खरीदना है तो `F9` (Purchase)। अगर सामान गिनती/मात्रा के साथ है तो `Item Invoice` मोड रखो, और सिर्फ सर्विस का बिल है तो `Accounting Invoice`। कई बार ग्राहक खराब माल वापस कर देता है—तब `Alt + F6` (Credit Note) बनाओ; और जब आप सप्लायर को माल लौटाओ तो `Alt + F5` (Debit Note)।',
        simpleEn: 'This is where daily billing happens: `F8` for Sales, `F9` for Purchases. Use `Item Invoice` mode when you\'re moving physical stock with quantities and HSN codes, or switch to `Accounting Invoice` for pure services. For returns, remember the pair: Credit Note (`Alt + F6`) when a customer sends goods back to you, and Debit Note (`Alt + F5`) when you send goods back to a supplier.',
      ),
      keyPoints: [
        BilingualText(hi: 'Bill-wise Details (`New Ref`, `Agst Ref`, `Advance`, `On Account`) से उधार वसूली सटीक रहती है।', en: 'Bill-wise tracking (`New Ref`, `Agst Ref`, `Advance`) keeps receivable/payable ageing accurate.'),
        BilingualText(hi: 'GST सेल बिल को `Ctrl + P` से सीधे टैक्स इनवॉइस के रूप में प्रिंट/PDF किया जा सकता है।', en: 'Print or export compliant GST Tax Invoices directly via `Ctrl + P`.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n8',
      tag: BilingualText(hi: 'इन्वेंटरी', en: 'Inventory'),
      heading: BilingualText(
        hi: '8. इन्वेंटरी प्रबंधन: Stock Group, Unit, Godown और Item',
        en: '8. Inventory Masters: Groups, Units, Godowns & Stock Items',
      ),
      content: BilingualText(
        hi: 'Tally Prime केवल पैसे ही नहीं बल्कि माल की मात्रा और मूल्य (Closing Stock) का भी सटीक हिसाब रखता है। इन्वेंटरी सेटअप का सही क्रम है: 1) Unit of Measure (जैसे `Nos`, `Kg`, `Pcs`, `Box`), 2) Stock Group (जैसे `Electronics`, `Laptops`), 3) Godown/Location (वेयरहाउस स्थान), और 4) Stock Item (HSN/SAC कोड, GST दर व Opening Stock के साथ)।',
        en: 'Tally Prime integrates real-time quantity and valuation tracking with financial books. Set up inventory masters in order: 1) Units of Measure (`Nos`, `Kg`, `Pcs`), 2) Stock Groups (`Electronics`, `Stationery`), 3) Godowns/Locations (warehouses or branches), and 4) Stock Items containing HSN/SAC codes, GST tax slabs, and opening balances.',
        simpleHi: 'गोदाम में कितने पीस पड़े हैं और उनकी कीमत कितनी है—यह हिसाब रखने के लिए बस एक सीधा क्रम फॉलो करो: पहले यूनिट बनाओ (`Pcs`, `Kg`, `Box`), फिर कैटेगरी यानी Stock Group (`Laptops`), फिर लोकेशन (`Godown`), और आखिर में असली Stock Item—जिसमें HSN कोड और GST रेट वहीं डाल दो ताकि बिलिंग के वक्त सब अपने आप आए।',
        simpleEn: 'Tally doesn\'t just track rupees—it tracks every box sitting in your warehouse. Always set up inventory in this neat 4-step order: 1) Units (`Pcs`, `Kg`, `Box`), 2) Stock Groups (categories like `Laptops`), 3) Godowns (warehouse locations), and 4) Stock Items with their HSN/SAC codes and GST rates baked right in for fast billing.',
      ),
      keyPoints: [
        BilingualText(hi: 'Compound Units (जैसे `1 Box = 12 Pcs`) थोक व खुदरा व्यापार के लिए उपयोगी हैं।', en: 'Compound Units (e.g., `1 Box = 12 Pcs`) streamline wholesale and retail billing.'),
        BilingualText(hi: 'स्टॉक मूल्यांकन के लिए FIFO, Weighted Average आदि विधियाँ उपलब्ध हैं।', en: 'Supports FIFO, Average Cost, and other stock valuation methods automatically.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n9',
      tag: BilingualText(hi: 'GST सिद्धांत', en: 'GST Framework'),
      heading: BilingualText(
        hi: '9. GST की संरचना: CGST, SGST/UTGST और IGST',
        en: '9. Indian GST Framework: CGST, SGST/UTGST & IGST',
      ),
      content: BilingualText(
        hi: 'GST (Goods and Services Tax) एक गंतव्य-आधारित अप्रत्यक्ष कर (Destination-Based Indirect Tax) है जिसने VAT, Service Tax और Excise जैसे कई पुराने करों को समाहित किया है। यह दो प्रकार के लेन-देन पर आधारित है: **Intra-State** (एक ही राज्य के भीतर बिक्री—जैसे दिल्ली से दिल्ली) जिसमें कर आधा-आधा CGST (केंद्र) और SGST (राज्य) में बंटता है; और **Inter-State** (एक राज्य से दूसरे राज्य में बिक्री—जैसे दिल्ली से यूपी) जिसमें पूरा कर IGST (Integrated GST) के रूप में लगता है।',
        en: 'GST (Goods and Services Tax) is a unified, destination-based indirect tax replacing legacy levies such as VAT, Excise, and Service Tax. On **Intra-State** supplies (within the same state), tax splits equally into CGST (Central) and SGST (State) or UTGST (Union Territory). On **Inter-State** supplies (across state borders), the full rate is charged as IGST (Integrated GST).',
        simpleHi: 'GST समझना बहुत आसान है—बस देखो खरीदार और बेचने वाला एक ही राज्य में हैं या अलग-अलग! अगर दोनों एक ही राज्य में हैं (**Intra-State**), तो 18% GST आधा-आधा बंट जाता है: 9% CGST (केंद्र को) + 9% SGST (राज्य को)। अगर अलग राज्य में बिक्री हुई (**Inter-State**), तो पूरा 18% एक साथ IGST बन जाता है। और बढ़िया बात—खरीद पर दिया गया GST (Input Tax Credit) आप बिक्री वाले GST से घटा सकते हो।',
        simpleEn: 'Here\'s GST without the legalese—just check whether buyer and seller are in the same state. Same state (**Intra-State**)? Split the rate in half: 18% becomes 9% CGST + 9% SGST. Different states (**Inter-State**)? Charge the full 18% as IGST. Even better, Input Tax Credit (ITC) lets businesses subtract the GST they paid on purchases from the GST they owe on sales.',
      ),
      example: BilingualText(
        hi: '₹1,00,000 के सामान पर 18% GST: समान राज्य (Intra-State) में CGST ₹9,000 + SGST ₹9,000 = ₹18,000। अन्य राज्य (Inter-State) में IGST ₹18,000।',
        en: 'On ₹1,00,000 taxable goods at 18% GST: Intra-state charges CGST ₹9,000 + SGST ₹9,000; Inter-state charges IGST ₹18,000.',
      ),
      keyPoints: [
        BilingualText(hi: '15-अंकीय GSTIN की संरचना: पहले 2 अंक राज्य कोड, अगले 10 अंक PAN, और अंतिम 3 अंक एंटिटी/चेकसम।', en: '15-digit GSTIN: 2-digit State Code + 10-digit PAN + entity number + Z + checksum.'),
        BilingualText(hi: 'इनपुट टैक्स क्रेडिट (ITC): खरीद पर दिए गए GST को बिक्री पर देय GST से घटाया जा सकता है।', en: 'Input Tax Credit (ITC) offsets GST paid on business purchases against output GST liability.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n10',
      tag: BilingualText(hi: 'GST रिपोर्ट्स', en: 'GST Compliance'),
      heading: BilingualText(
        hi: '10. HSN/SAC कोड और GSTR-1, GSTR-2B, GSTR-3B',
        en: '10. HSN/SAC Codes & GST Returns (GSTR-1, 2B, 3B)',
      ),
      content: BilingualText(
        hi: 'वस्तुओं के वर्गीकरण हेतु **HSN (Harmonized System of Nomenclature)** और सेवाओं हेतु **SAC (Services Accounting Code)** अनिवार्य हैं। Tally Prime में वाउचर दर्ज करते ही तीन प्रमुख GST रिपोर्ट स्वतः तैयार हो जाती हैं: `GSTR-1` (बाहरी बिक्री का विवरण), `GSTR-2B` (आपूर्तिकर्ताओं द्वारा अपलोड खरीद/ITC मिलान), और `GSTR-3B` (मासिक सारांश व शुद्ध कर भुगतान रिटर्न)।',
        en: 'Goods are categorized by **HSN** codes and services by **SAC** codes. From properly tagged vouchers, Tally Prime automatically compiles statutory returns: `GSTR-1` (outward supplies/sales), `GSTR-2B` (auto-drafted ITC reconciliation statement), and `GSTR-3B` (monthly summary return for net GST payment).',
        simpleHi: 'जैसे हर प्रोडक्ट का बारकोड होता है, वैसे ही टैक्स के लिए सामान पर **HSN** कोड और सर्विस पर **SAC** कोड लगता है। अगर बिल सही ढंग से डाले गए हैं, तो Tally खुद तीन बड़ी रिपोर्ट बना देता है: `GSTR-1` (आपने क्या बेचा), `GSTR-2B` (आपके सप्लायर ने खरीद अपलोड की या नहीं—ITC मिलान के लिए), और `GSTR-3B` (आखिर में सरकार को कितना शुद्ध टैक्स भरना है)। फाइलिंग से पहले `Uncertain Transactions` को हमेशा 0 रखना!',
        simpleEn: 'Think of **HSN** (for goods) and **SAC** (for services) as tax ID codes. Tag your items properly, and Tally generates the big three returns for you: `GSTR-1` (your sales), `GSTR-2B` (auto-matched supplier bills for your ITC claims), and `GSTR-3B` (your monthly summary to pay net tax). Always fix anything flagged under `Uncertain Transactions` before exporting your JSON.',
      ),
      keyPoints: [
        BilingualText(hi: 'गलत राज्य कोड या छूटे HSN वाले बिल `Uncertain Transactions` में दिखते हैं—फाइलिंग से पहले सुधारें।', en: 'Always clear `Uncertain Transactions (Corrections needed)` before exporting JSON for GST portal.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n11',
      tag: BilingualText(hi: 'वित्तीय विवरण', en: 'Trial Balance'),
      heading: BilingualText(
        hi: '11. ट्रायल बैलेंस (Trial Balance) का विश्लेषण',
        en: '11. Analyzing the Trial Balance',
      ),
      content: BilingualText(
        hi: 'ट्रायल बैलेंस किसी निश्चित तिथि पर सभी लेजर खातों के डेबिट और क्रेडिट शेषों का सारांश पत्र है। यह सिद्ध करता है कि खाता-बही अंकगणितीय रूप से सही (Debits = Credits) है। ट्रायल बैलेंस से ही अंतिम खाते (Final Accounts—Trading, P&L और Balance Sheet) तैयार किए जाते हैं।',
        en: 'The Trial Balance lists closing debit and credit balances across all ledgers on a given date. It verifies the mathematical accuracy of double-entry postings (`Total Dr = Total Cr`) and acts as the bridge between day-to-day ledgers and Final Accounts (Trading, P&L, Balance Sheet).',
        simpleHi: 'Trial Balance को फाइनल एग्जाम से पहले का "सैलरी/मॉक चेक" समझिए। यह एक ही पन्ने पर हर खाते का क्लोजिंग Debit और Credit बैलेंस दिखा देता है। अगर दोनों का टोटल बराबर है, तो समझ लो जोड़-घटाना एकदम सही है—और इसी से आगे चलकर P&L और Balance Sheet तैयार होती हैं।',
        simpleEn: 'Think of the Trial Balance as your final sanity check before building financial statements. It pulls every ledger\'s closing debit or credit balance onto one sheet to confirm `Total Dr = Total Cr`—bridging daily entries straight into the P&L Account and Balance Sheet.',
      ),
      keyPoints: [
        BilingualText(hi: 'Assets और Expenses प्रायः Debit शेष दिखाते हैं; Liabilities, Capital और Income Credit शेष दिखाते हैं।', en: 'Assets & Expenses carry Debit balances; Liabilities, Capital & Incomes carry Credit balances.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n12',
      tag: BilingualText(hi: 'वित्तीय विवरण', en: 'P&L & BS'),
      heading: BilingualText(
        hi: '12. लाभ-हानि खाता (P&L) और बैलेंस शीट (Balance Sheet)',
        en: '12. Profit & Loss Account & Balance Sheet',
      ),
      content: BilingualText(
        hi: '**लाभ-हानि खाता (P&L Account)** एक वित्तीय वर्ष के दौरान व्यवसाय के परिचालन प्रदर्शन को दर्शाता है—ऊपरी भाग (Trading Account) में बिक्री, खरीद व प्रत्यक्ष व्यय से **Gross Profit** निकलता है, और निचले भाग में अप्रत्यक्ष व्यय घटाकर **Net Profit**। **बैलेंस शीट** किसी निश्चित तिथि पर व्यवसाय की वित्तीय स्थिति (संपत्तियां = देयताएं + पूंजी) को दिखाती है।',
        en: 'The **Profit & Loss Account** measures performance over a period: the upper Trading section derives **Gross Profit** (`Sales - Cost of Goods Sold`), while the lower section deducts indirect expenses to compute **Net Profit**. The **Balance Sheet** presents a point-in-time snapshot proving `Assets = Liabilities + Capital`.',
        simpleHi: 'इन दोनों में एक मज़ेदार फर्क है: **P&L Account** पूरे साल की "मूवी" है—जो बताता है कि व्यापार से पहले Gross Profit कितना बना और ऑफिस के सारे खर्चे घटाकर असली Net Profit कितना बचा। जबकि **Balance Sheet** किसी एक तारीख का "फोटो" है—जो साफ दिखाता है कि उस दिन कंपनी के पास कुल कितनी संपत्तियां हैं और कितना कर्ज़/पूंजी है। Tally में `Alt + F1` दबाकर पूरा डिटेल एक सेकंड में खुल जाता है।',
        simpleEn: 'Here\'s an easy mental picture: the **P&L Account** is a full-year *video* showing how your business performed—Gross Profit on top, then minus indirect expenses for true Net Profit. The **Balance Sheet** is a single-day *snapshot* proving `Assets = Liabilities + Capital`. Hit `Alt + F1` inside either report in Tally to expand full details instantly.',
      ),
      keyPoints: [
        BilingualText(hi: 'Net Profit स्वतः Capital में जुड़ता है और Balance Sheet के दोनों पक्ष हमेशा बराबर रहते हैं।', en: 'Net Profit carries into the Balance Sheet automatically so both sides match precisely.'),
        BilingualText(hi: '`Alt + F1` दबाकर किसी भी रिपोर्ट का विस्तृत (Detailed) दृश्य देखें।', en: 'Press `Alt + F1` inside any financial report to toggle Detailed vs Condensed view.'),
      ],
    ),
    NoteSection(
      id: 'adca_3_n13',
      tag: BilingualText(hi: 'नियंत्रण', en: 'Backup & BRS'),
      heading: BilingualText(
        hi: '13. बैंक रिकंसिलिएशन (BRS), डेटा बैकअप और सुरक्षा',
        en: '13. Bank Reconciliation (BRS), Backup & TallyVault',
      ),
      content: BilingualText(
        hi: 'कैश/बैंक बुक के शेष और वास्तविक बैंक स्टेटमेंट के शेष में चेक क्लियरेंस के कारण अंतर आ सकता है; इसे मिलाने की प्रक्रिया **Bank Reconciliation (BRS)** कहलाती है। डेटा क्षति से बचाव के लिए नियमित बैकअप (`Alt + Y -> Backup`), TallyVault एन्क्रिप्शन पासवर्ड, और विभिन्न कर्मचारियों के लिए Role-Based Security Control का उपयोग आवश्यक है।',
        en: 'Differences between a firm\'s bank ledger and actual bank statement arise from uncleared cheques or bank charges; matching them is called **Bank Reconciliation (BRS)**. Safeguard company books with regular encrypted backups (`Alt + Y -> Backup`), TallyVault passwords, and user-level access permissions.',
        simpleHi: 'आपकी Tally की बैंक बुक और असली बैंक स्टेटमेंट का बैलेंस कई बार इसलिए नहीं मिलता क्योंकि चेक अभी क्लियर नहीं हुआ होता या बैंक ने कोई चार्ज काट लिया होता है—दोनों को मिलाना ही **BRS (Bank Reconciliation)** है। और हाँ, एक असली अकाउंटेंट की पहचान है रोज़ का बैकअप (`Alt + Y -> Backup`), TallyVault लॉक और यूज़र वाइज़ परमिशन, ताकि कंपनी का कीमती डेटा कभी न खोए और न गलत हाथों में जाए।',
        simpleEn: 'Cheques waiting to clear and surprise bank charges often cause your Tally bank ledger to differ from the real statement—reconciling them is **BRS**. And never skip the pro safety net: run daily backups (`Alt + Y -> Backup`), lock sensitive books with TallyVault, and set user-level permissions so junior staff only see what they should.',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'लेजर (Ledger)', en: 'Ledger'),
      definition: BilingualText(
        hi: 'किसी एक विशेष व्यक्ति, संपत्ति, व्यय या आय से संबंधित सभी लेन-देन दर्ज करने वाला मुख्य खाता।',
        en: 'An individual account record summarizing all debit and credit transactions for one entity, asset, expense, or income.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'वाउचर (Voucher)', en: 'Voucher'),
      definition: BilingualText(
        hi: 'किसी वित्तीय लेन-देन का प्रमाणिक डिजिटल दस्तावेज़ (जैसे F4 Contra, F5 Payment, F8 Sales)।',
        en: 'A structured transaction document capturing date, debit/credit ledgers, amounts, and narration.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Sundry Debtors', en: 'Sundry Debtors'),
      definition: BilingualText(
        hi: 'वे ग्राहक जिन्हें उधार माल/सेवा बेची गई है और जिनसे भविष्य में भुगतान प्राप्त होना है।',
        en: 'Customers who owe money to the business for credit sales (Accounts Receivable).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Sundry Creditors', en: 'Sundry Creditors'),
      definition: BilingualText(
        hi: 'वे आपूर्तिकर्ता जिनसे उधार माल खरीदा गया है और जिन्हें भुगतान करना बाकी है।',
        en: 'Suppliers to whom the business owes money for credit purchases (Accounts Payable).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ITC (इनपुट टैक्स क्रेडिट)', en: 'ITC (Input Tax Credit)'),
      definition: BilingualText(
        hi: 'व्यावसायिक खरीद पर चुकाया गया GST जिसे बिक्री पर देय आउटपुट GST से घटाया जा सकता है।',
        en: 'Credit claimed for GST paid on eligible inward supplies, reducing net output tax payable.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'HSN / SAC कोड', en: 'HSN / SAC Code'),
      definition: BilingualText(
        hi: 'GST के अंतर्गत वस्तुओं (HSN) और सेवाओं (SAC) की अंतरराष्ट्रीय मानक पहचान संख्या।',
        en: 'Standardized classification codes required on GST invoices for goods (HSN) and services (SAC).',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'ट्रायल बैलेंस (Trial Balance)', en: 'Trial Balance'),
      definition: BilingualText(
        hi: 'सभी लेजर खातों के डेबिट और क्रेडिट शेषों का सारांश जो अंकगणितीय शुद्धता की जांच करता है।',
        en: 'A summary worksheet listing all debit and credit balances to verify mathematical equality.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'बैंक रिकंसिलिएशन (BRS)', en: 'Bank Reconciliation (BRS)'),
      definition: BilingualText(
        hi: 'कंपनी की बैंक बुक और बैंक पासबुक/स्टेटमेंट के शेष को मिलाने की प्रक्रिया।',
        en: 'Process of matching company bank ledger dates/balances against the official bank statement.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Tally Prime के प्रमुख अकाउंटिंग वाउचर (F4–F9)',
        en: 'Tally Prime Core Vouchers (F4–F9)',
      ),
      headers: [
        BilingualText(hi: 'शॉर्टकट', en: 'Key'),
        BilingualText(hi: 'वाउचर', en: 'Voucher'),
        BilingualText(hi: 'मुख्य उपयोग', en: 'Primary Use'),
      ],
      rows: [
        [BilingualText(hi: 'F4', en: 'F4'), BilingualText(hi: 'Contra', en: 'Contra'), BilingualText(hi: 'नकद जमा, नकद निकासी, बैंक ट्रांसफर', en: 'Cash deposit, withdrawal, bank-to-bank transfer')],
        [BilingualText(hi: 'F5', en: 'F5'), BilingualText(hi: 'Payment', en: 'Payment'), BilingualText(hi: 'खर्च व आपूर्तिकर्ता भुगतान', en: 'All outgoing cash/bank payments')],
        [BilingualText(hi: 'F6', en: 'F6'), BilingualText(hi: 'Receipt', en: 'Receipt'), BilingualText(hi: 'ग्राहक से वसूली, आय, पूंजी प्राप्ति', en: 'Incoming cash/bank receipts & capital')],
        [BilingualText(hi: 'F7', en: 'F7'), BilingualText(hi: 'Journal', en: 'Journal'), BilingualText(hi: 'गैर-नकद समायोजन व मूल्यह्रास', en: 'Non-cash adjustments & depreciation')],
        [BilingualText(hi: 'F8', en: 'F8'), BilingualText(hi: 'Sales', en: 'Sales'), BilingualText(hi: 'नकद/उधार माल या सेवा बिक्री', en: 'Cash or credit sales invoices')],
        [BilingualText(hi: 'F9', en: 'F9'), BilingualText(hi: 'Purchase', en: 'Purchase'), BilingualText(hi: 'नकद/उधार माल या सेवा खरीद', en: 'Cash or credit purchase bills')],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'CGST + SGST बनाम IGST तुलना',
        en: 'CGST + SGST vs IGST Comparison',
      ),
      headers: [
        BilingualText(hi: 'मानदंड', en: 'Criteria'),
        BilingualText(hi: 'Intra-State (समान राज्य)', en: 'Intra-State Supply'),
        BilingualText(hi: 'Inter-State (अन्य राज्य)', en: 'Inter-State Supply'),
      ],
      rows: [
        [BilingualText(hi: 'लागू कर', en: 'Taxes Applied'), BilingualText(hi: 'CGST + SGST (या UTGST)', en: 'CGST + SGST (or UTGST)'), BilingualText(hi: 'IGST (एकीकृत)', en: 'IGST (Integrated)')],
        [BilingualText(hi: 'विभाजन (18% उदाहरण)', en: '18% Rate Split'), BilingualText(hi: '9% CGST + 9% SGST', en: '9% CGST + 9% SGST'), BilingualText(hi: '18% IGST', en: '18% IGST')],
        [BilingualText(hi: 'राजस्व प्राप्तकर्ता', en: 'Revenue Recipient'), BilingualText(hi: 'केंद्र व उसी राज्य की सरकार', en: 'Central + Same State Govt'), BilingualText(hi: 'केंद्र (फिर गंतव्य राज्य)', en: 'Central (shared to destination state)')],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'Tally Prime में अकाउंटिंग चक्र और रिपोर्ट प्रवाह',
        en: 'Tally Prime Accounting Cycle & Report Flow',
      ),
      ascii: '''[Company & GST Setup (F11)]
            |
            v
[Create Groups / Ledgers / Stock Items]
            |
            v
[Record Vouchers: F4 F5 F6 F7 F8 F9]
            |
     +------+------+-------------+
     |             |             |
     v             v             v
[Trial Balance] [P&L Account] [GSTR-1 / 3B]
                   |
                   v
            [Balance Sheet]''',
      caption: BilingualText(
        hi: 'एक बार सही वाउचर दर्ज होते ही ट्रायल बैलेंस, लाभ-हानि, बैलेंस शीट और GST रिटर्न स्वतः बन जाते हैं।',
        en: 'Every validated voucher automatically updates Trial Balance, P&L, Balance Sheet, and GST returns.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'गोल्डन रूल्स निर्णय वृक्ष',
        en: 'Golden Rules Decision Flow',
      ),
      ascii: '''Transaction -> Identify Two Accounts
   |-- Person/Firm/Bank (Personal) -> Receiver = Dr | Giver = Cr
   |-- Asset/Cash/Goods (Real)     -> Comes In = Dr | Goes Out = Cr
   |-- Expense/Income   (Nominal)  -> Expense/Loss = Dr | Income/Gain = Cr''',
      caption: BilingualText(
        hi: 'प्रत्येक खाते के प्रकार की पहचान करके तुरंत सही डेबिट और क्रेडिट तय किया जाता है।',
        en: 'Classify each account first to reliably determine Debit and Credit sides.',
      ),
    ),
  ],
  shortcuts: [
    'Alt + G : Universal Go To search bar',
    'Alt + C : Create master (Ledger/Item) on the fly',
    'Ctrl + A : Save / Accept screen instantly',
    'F2 / Alt + F2 : Change Voucher Date / Reporting Period',
    'F4 : Contra | F5 : Payment | F6 : Receipt',
    'F7 : Journal | F8 : Sales | F9 : Purchase',
    'Alt + F5 : Debit Note | Alt + F6 : Credit Note',
    'Alt + F1 : Toggle Detailed / Condensed report view',
    'F11 : Company Features (GST, Inventory, TDS)',
  ],
  summaryPoints: [
    BilingualText(hi: 'प्रत्येक लेन-देन `Assets = Liabilities + Capital` समीकरण को संतुलित रखता है।', en: 'Every transaction preserves the `Assets = Liabilities + Capital` balance.'),
    BilingualText(hi: 'तीन गोल्डन रूल्स (Personal, Real, Nominal) सही डेबिट/क्रेडिट का आधार हैं।', en: 'The three Golden Rules govern Debit and Credit across all account types.'),
    BilingualText(hi: 'Tally Prime में 28 पूर्व-निर्धारित ग्रुप्स (15 प्राइमरी + 13 सब-ग्रुप्स) होते हैं।', en: 'Tally Prime includes 28 built-in groups (15 Primary + 13 Sub-Groups).'),
    BilingualText(hi: 'केवल Cash और Bank के बीच लेन-देन हेतु `F4` Contra प्रयुक्त होता है।', en: '`F4` Contra exclusively handles transfers between Cash and Bank accounts.'),
    BilingualText(hi: 'Intra-State बिक्री पर CGST+SGST और Inter-State बिक्री पर IGST लगता है।', en: 'Intra-State sales levy CGST+SGST; Inter-State sales levy IGST.'),
    BilingualText(hi: 'GSTR-1 बिक्री विवरण, GSTR-2B ITC मिलान, और GSTR-3B मासिक सारांश रिटर्न है।', en: 'GSTR-1 reports sales, GSTR-2B reconciles ITC, and GSTR-3B summarizes tax payable.'),
    BilingualText(hi: 'Net Profit स्वतः Balance Sheet के Capital हिस्से में समायोजित हो जाता है।', en: 'Net Profit flows directly into the Balance Sheet so both sides stay balanced.'),
  ],
  practicals: [
    PracticalTask(
      id: 'adca_3_p1',
      title: BilingualText(
        hi: 'GST सक्षम कंपनी, इन्वेंटरी और F4–F9 वाउचर अभ्यास',
        en: 'GST Company Setup, Inventory & F4–F9 Voucher Lab',
      ),
      objective: BilingualText(
        hi: 'एक काल्पनिक ट्रेडिंग कंपनी बनाकर पूंजी, बैंक जमा, GST खरीद-बिक्री और अंतिम रिपोर्ट सत्यापित करना।',
        en: 'Create a trading firm in Tally Prime, post core vouchers with GST, and verify financial statements.',
      ),
      toolName: 'Tally Prime (Educational Mode)',
      duration: '50 mins',
      steps: [
        BilingualText(hi: 'नई कंपनी `Bharat Tech Traders` (State: Uttar Pradesh) बनाएं और `F11` से GST सक्रिय करें।', en: 'Create `Bharat Tech Traders` (State: UP) and enable GST under `F11`.'),
        BilingualText(hi: 'लेजर बनाएं: Capital, SBI Bank, Purchase @18%, Sales @18%, CGST, SGST, IGST, Local Supplier (UP), Delhi Buyer (Inter-State)।', en: 'Create ledgers for Capital, Bank, Purchase/Sales @18%, CGST/SGST/IGST, Local Supplier, and Inter-State Buyer.'),
        BilingualText(hi: 'Unit `Nos` और Stock Item `Wireless Keyboard` (HSN 8471, 18% GST) बनाएं।', en: 'Create Unit `Nos` and Stock Item `Wireless Keyboard` (HSN 8471, 18% GST).'),
        BilingualText(hi: 'F6 (₹5,00,000 पूंजी), F4 (₹3,00,000 बैंक जमा), F9 (20 पीस खरीद), F8 (10 पीस बिक्री) और F5 (₹12,000 किराया) दर्ज करें।', en: 'Post F6 capital, F4 bank deposit, F9 purchase, F8 inter-state sales, and F5 rent payment.'),
        BilingualText(hi: 'Balance Sheet, P&L Account और GSTR-1 रिपोर्ट जांचें।', en: 'Inspect Balance Sheet, P&L Account, and GSTR-1 summary.'),
      ],
      expectedOutput: BilingualText(
        hi: 'संतुलित बैलेंस शीट, शुद्ध लाभ और सही CGST/SGST/IGST कर विवरण।',
        en: 'Balanced Balance Sheet, computed Net Profit, and accurate tax separation in GSTR-1.',
      ),
    ),
  ],
  projects: [
    ProjectTask(
      id: 'adca_pr3',
      title: BilingualText(
        hi: 'पूर्ण मासिक रिटेल स्टोर अकाउंटिंग व GST प्रोजेक्ट',
        en: 'Full Monthly Retail Store Accounting & GST Project',
      ),
      summary: BilingualText(
        hi: 'एक इलेक्ट्रॉनिक्स रिटेल स्टोर की एक माह की पूरी खाता-बही तैयार करें जिसमें Godown ट्रांसफर, GST खरीद/बिक्री, माल वापसी (Debit/Credit Note), BRS और GSTR-3B मिलान शामिल हो।',
        en: 'Manage one full month of books for an electronics retailer covering godown inventory, GST invoicing, returns (Debit/Credit Notes), BRS, and GSTR-3B tax payable calculation.',
      ),
      difficulty: 'Advanced',
      estimatedHours: '5 Hours',
      technologies: ['Tally Prime', 'GST (CGST/SGST/IGST)', 'Inventory/Godowns', 'BRS'],
      deliverables: [
        BilingualText(hi: 'निर्यातित Trial Balance, P&L और Balance Sheet PDF।', en: 'Exported Trial Balance, P&L, and Balance Sheet PDFs.'),
        BilingualText(hi: 'GSTR-1 और GSTR-3B शुद्ध ITC सारांश शीट।', en: 'Reconciled GSTR-1 and GSTR-3B net ITC summary.'),
      ],
      steps: [
        BilingualText(hi: 'कंपनी, दो गोदाम (Main Store व Warehouse), और 5 HSN आधारित स्टॉक आइटम बनाएं।', en: 'Configure company, two godowns, and 5 HSN-tagged stock items.'),
        BilingualText(hi: 'महीने के 20 विविध लेन-देन (F4–F9 तथा Alt+F5/F6 वापसी) दर्ज करें।', en: 'Post 20 realistic monthly vouchers including returns (Debit/Credit Notes).'),
        BilingualText(hi: 'बैंक स्टेटमेंट से तारीख मिलान कर BRS पूरा करें और `Uncertain Transactions` शून्य करें।', en: 'Reconcile bank entries (BRS) and resolve all GST `Uncertain Transactions`.'),
        BilingualText(hi: 'आउटपुट GST से इनपुट ITC घटाकर देय शुद्ध कर ज्ञात करें।', en: 'Compute final net GST liability after offsetting eligible Input Tax Credit.'),
      ],
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(
        hi: 'यदि उत्तर प्रदेश की कंपनी ₹2,00,000 का लैपटॉप (18% GST) महाराष्ट्र के ग्राहक को उधार बेचती है, तो कौन-सा वाउचर व कौन-सा GST लेजर उपयोग होगा और कुल बिल राशि कितनी होगी?',
        en: 'A UP firm sells ₹2,00,000 worth of laptops (18% GST) on credit to a Maharashtra buyer. State the voucher, GST ledger, and total invoice value.',
      ),
      answer: BilingualText(
        hi: 'वाउचर: `F8` (Sales)। यह Inter-State बिक्री है, अतः `IGST` (18% = ₹36,000) लगेगा। कुल बिल राशि = ₹2,00,000 + ₹36,000 = **₹2,36,000**।',
        en: 'Voucher: `F8` (Sales). Since it is Inter-State, charge `IGST` at 18% (₹36,000). Total invoice = ₹2,00,000 + ₹36,000 = **₹2,36,000**.',
      ),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'निम्न दो लेन-देन के लिए वाउचर कुंजी और Debit/Credit बताइए: (क) बैंक से कार्यालय उपयोग हेतु ₹15,000 नकद निकाले, (ख) ₹8,000 बिजली बिल चेक से दिया।',
        en: 'Identify voucher keys and Dr/Cr entries for: (a) ₹15,000 cash withdrawn from bank for office, (b) ₹8,000 electricity bill paid by cheque.',
      ),
      answer: BilingualText(
        hi: '(क) `F4` (Contra): Cash A/c Dr ₹15,000; Bank A/c Cr ₹15,000। (ख) `F5` (Payment): Electricity Expense A/c Dr ₹8,000; Bank A/c Cr ₹8,000।',
        en: '(a) `F4` (Contra): Cash Dr ₹15,000; Bank Cr ₹15,000. (b) `F5` (Payment): Electricity Expense Dr ₹8,000; Bank Cr ₹8,000.',
      ),
      marks: 4,
    ),
    PracticalQuestion(
      question: BilingualText(
        hi: 'Tally Prime में `GST` लेजर, `ग्राहक` लेजर और `स्टाफ वेतन` लेजर किन ग्रुप्स के अंतर्गत बनाए जाएंगे?',
        en: 'Under which Tally Prime Groups should you create GST, Customer, and Staff Salary ledgers?',
      ),
      answer: BilingualText(
        hi: 'GST -> `Duties & Taxes`; ग्राहक -> `Sundry Debtors`; स्टाफ वेतन -> `Indirect Expenses`।',
        en: 'GST -> `Duties & Taxes`; Customer -> `Sundry Debtors`; Staff Salary -> `Indirect Expenses`.',
      ),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'adca_3_q1', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मूलभूत लेखांकन समीकरण (Accounting Equation) कौन-सा है?', en: 'Which is the fundamental Accounting Equation?'),
      options: [
        BilingualText(hi: 'Assets = Liabilities + Capital', en: 'Assets = Liabilities + Capital'),
        BilingualText(hi: 'Assets = Liabilities - Capital', en: 'Assets = Liabilities - Capital'),
        BilingualText(hi: 'Capital = Assets + Liabilities', en: 'Capital = Assets + Liabilities'),
        BilingualText(hi: 'Profit = Assets + Expenses', en: 'Profit = Assets + Expenses'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'कुल संपत्तियां हमेशा देयताओं और स्वामी की पूंजी के योग के बराबर होती हैं।', en: 'Total resources (Assets) always equal claims by outsiders (Liabilities) plus owners (Capital).'),
    ),
    ExamQuestion(
      id: 'adca_3_q2', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: '“जो आए उसे डेबिट, जो जाए उसे क्रेडिट” किस खाते का गोल्डन रूल है?', en: '"Debit what comes in, Credit what goes out" is the Golden Rule for which account?'),
      options: [
        BilingualText(hi: 'Personal Account', en: 'Personal Account'),
        BilingualText(hi: 'Real Account', en: 'Real Account'),
        BilingualText(hi: 'Nominal Account', en: 'Nominal Account'),
        BilingualText(hi: 'Suspense Account', en: 'Suspense Account'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Real Account नकद, मशीनरी, फर्नीचर जैसी संपत्तियों से संबंधित होता है।', en: 'Real Accounts cover tangible and intangible assets.'),
    ),
    ExamQuestion(
      id: 'adca_3_q3', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Tally Prime में कुल कितने पूर्व-निर्धारित अकाउंटिंग ग्रुप्स होते हैं?', en: 'How many pre-defined accounting groups exist in Tally Prime?'),
      options: [
        BilingualText(hi: '15', en: '15'),
        BilingualText(hi: '22', en: '22'),
        BilingualText(hi: '28', en: '28'),
        BilingualText(hi: '34', en: '34'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '28 ग्रुप्स: 15 प्राइमरी ग्रुप्स और 13 सब-ग्रुप्स।', en: 'Tally Prime ships with 15 Primary Groups and 13 Sub-Groups (28 total).'),
    ),
    ExamQuestion(
      id: 'adca_3_q4', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Tally Prime में नई कंपनी बनाते ही डिफॉल्ट रूप से कौन-से दो लेजर बने होते हैं?', en: 'Which two ledgers are created by default in a new Tally Prime company?'),
      options: [
        BilingualText(hi: 'Sales व Purchase', en: 'Sales & Purchase'),
        BilingualText(hi: 'Cash व Profit & Loss A/c', en: 'Cash & Profit & Loss A/c'),
        BilingualText(hi: 'Capital व Bank', en: 'Capital & Bank'),
        BilingualText(hi: 'CGST व SGST', en: 'CGST & SGST'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'केवल `Cash` और `Profit & Loss A/c` पहले से उपलब्ध होते हैं।', en: 'Only `Cash` and `Profit & Loss A/c` exist initially.'),
    ),
    ExamQuestion(
      id: 'adca_3_q5', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'बैंक में नकद जमा करने के लिए कौन-सा वाउचर उपयोग किया जाता है?', en: 'Which voucher records a cash deposit into the company bank account?'),
      options: [
        BilingualText(hi: 'Contra (F4)', en: 'Contra (F4)'),
        BilingualText(hi: 'Payment (F5)', en: 'Payment (F5)'),
        BilingualText(hi: 'Receipt (F6)', en: 'Receipt (F6)'),
        BilingualText(hi: 'Sales (F8)', en: 'Sales (F8)'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Cash और Bank के मध्य किसी भी आंतरिक हस्तांतरण हेतु `F4` Contra प्रयुक्त होता है।', en: 'Internal cash-bank transfers strictly use `F4` Contra.'),
    ),
    ExamQuestion(
      id: 'adca_3_q6', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'संपत्ति पर मूल्यह्रास (Depreciation) किस वाउचर में दर्ज किया जाता है?', en: 'In which voucher is depreciation on fixed assets recorded?'),
      options: [
        BilingualText(hi: 'F4 Contra', en: 'F4 Contra'),
        BilingualText(hi: 'F5 Payment', en: 'F5 Payment'),
        BilingualText(hi: 'F7 Journal', en: 'F7 Journal'),
        BilingualText(hi: 'F9 Purchase', en: 'F9 Purchase'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'मूल्यह्रास एक गैर-नकद समायोजन है अतः इसे `F7` Journal में दर्ज करते हैं।', en: 'Depreciation involves no cash outflow, so it uses `F7` Journal.'),
    ),
    ExamQuestion(
      id: 'adca_3_q7', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'उधार माल बेचने वाले ग्राहक का लेजर किस ग्रुप में बनाया जाता है?', en: 'Under which group is a customer buying goods on credit placed?'),
      options: [
        BilingualText(hi: 'Sundry Creditors', en: 'Sundry Creditors'),
        BilingualText(hi: 'Sundry Debtors', en: 'Sundry Debtors'),
        BilingualText(hi: 'Direct Income', en: 'Direct Income'),
        BilingualText(hi: 'Current Liabilities', en: 'Current Liabilities'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'देनदार ग्राहक `Sundry Debtors` (Current Assets) के अंतर्गत आते हैं।', en: 'Receivable customers belong under `Sundry Debtors`.'),
    ),
    ExamQuestion(
      id: 'adca_3_q8', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक ही राज्य (Intra-State) में 12% GST दर से बिक्री पर कौन-से कर लगेंगे?', en: 'Which taxes apply to an Intra-State supply taxable at 12% GST?'),
      options: [
        BilingualText(hi: '12% IGST', en: '12% IGST'),
        BilingualText(hi: '6% CGST + 6% SGST', en: '6% CGST + 6% SGST'),
        BilingualText(hi: '12% CGST + 12% SGST', en: '12% CGST + 12% SGST'),
        BilingualText(hi: 'केवल 12% VAT', en: '12% VAT only'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Intra-State आपूर्ति में GST केंद्र व राज्य के बीच बराबर बंटता है।', en: 'Intra-State GST splits 50/50 between CGST and SGST.'),
    ),
    ExamQuestion(
      id: 'adca_3_q9', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Tally Prime में यूनिवर्सल `Go To` नेविगेशन बार खोलने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut opens the universal `Go To` bar in Tally Prime?'),
      options: [
        BilingualText(hi: 'Alt + G', en: 'Alt + G'),
        BilingualText(hi: 'Ctrl + G', en: 'Ctrl + G'),
        BilingualText(hi: 'Alt + C', en: 'Alt + C'),
        BilingualText(hi: 'F11', en: 'F11'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`Alt + G` से किसी भी रिपोर्ट या मास्टर पर तुरंत जाया जा सकता है।', en: '`Alt + G` lets you jump to any report without closing your current screen.'),
    ),
    ExamQuestion(
      id: 'adca_3_q10', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Sales Return (ग्राहक द्वारा लौटाया गया माल) किस वाउचर में दर्ज होता है?', en: 'Which voucher records a Sales Return from a customer?'),
      options: [
        BilingualText(hi: 'Debit Note (Alt + F5)', en: 'Debit Note (Alt + F5)'),
        BilingualText(hi: 'Credit Note (Alt + F6)', en: 'Credit Note (Alt + F6)'),
        BilingualText(hi: 'Contra (F4)', en: 'Contra (F4)'),
        BilingualText(hi: 'Receipt (F6)', en: 'Receipt (F6)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Credit Note ग्राहक के खाते को क्रेडिट कर देय राशि कम करता है।', en: 'A Credit Note (`Alt + F6`) reduces the customer\'s receivable balance.'),
    ),
    ExamQuestion(
      id: 'adca_3_q11', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'CGST, SGST और IGST लेजर किस ग्रुप के अंतर्गत बनाए जाते हैं?', en: 'Under which group are CGST, SGST, and IGST ledgers created?'),
      options: [
        BilingualText(hi: 'Direct Expenses', en: 'Direct Expenses'),
        BilingualText(hi: 'Duties & Taxes', en: 'Duties & Taxes'),
        BilingualText(hi: 'Loans (Liability)', en: 'Loans (Liability)'),
        BilingualText(hi: 'Fixed Assets', en: 'Fixed Assets'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'सभी वैधानिक कर खाते `Duties & Taxes` में रहते हैं।', en: 'All statutory tax ledgers belong under `Duties & Taxes`.'),
    ),
    ExamQuestion(
      id: 'adca_3_q12', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'GST के 15-अंकीय GSTIN के पहले दो अंक क्या दर्शाते हैं?', en: 'What do the first two digits of a 15-character GSTIN represent?'),
      options: [
        BilingualText(hi: 'पिन कोड', en: 'PIN code'),
        BilingualText(hi: 'राज्य कोड (State Code)', en: 'State Code'),
        BilingualText(hi: 'बैंक कोड', en: 'Bank code'),
        BilingualText(hi: 'टैक्स स्लैब', en: 'Tax slab'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'जैसे 07 दिल्ली के लिए और 09 उत्तर प्रदेश के लिए होता है।', en: 'Example: `07` denotes Delhi and `09` denotes Uttar Pradesh.'),
    ),
    ExamQuestion(
      id: 'adca_3_q13', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'वाउचर एंट्री के बीच में नया लेजर तुरंत बनाने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut creates a new ledger on the fly during voucher entry?'),
      options: [
        BilingualText(hi: 'Alt + C', en: 'Alt + C'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'F12', en: 'F12'),
        BilingualText(hi: 'Alt + F1', en: 'Alt + F1'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`Alt + C` से तुरंत सेकेंडरी मास्टर क्रिएशन खुलता है।', en: '`Alt + C` enables secondary creation without leaving the voucher.'),
    ),
    ExamQuestion(
      id: 'adca_3_q14', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'बाहरी बिक्री (Outward Supplies) का विवरण किस GST रिटर्न में दर्ज होता है?', en: 'Which GST return reports outward supplies (sales invoices)?'),
      options: [
        BilingualText(hi: 'GSTR-1', en: 'GSTR-1'),
        BilingualText(hi: 'GSTR-2B', en: 'GSTR-2B'),
        BilingualText(hi: 'GSTR-9C', en: 'GSTR-9C'),
        BilingualText(hi: 'Form 26AS', en: 'Form 26AS'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: '`GSTR-1` B2B और B2C बिक्री बिलों का विवरण प्रस्तुत करता है।', en: '`GSTR-1` compiles all outward supply details.'),
    ),
    ExamQuestion(
      id: 'adca_3_q15', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'बैलेंस शीट में कौन-सा संबंध हमेशा सत्य होता है?', en: 'Which balance holds true in every accurately prepared Balance Sheet?'),
      options: [
        BilingualText(hi: 'Assets = Liabilities + Capital', en: 'Assets = Liabilities + Capital'),
        BilingualText(hi: 'Income = Expenses', en: 'Income = Expenses'),
        BilingualText(hi: 'Sales = Purchase', en: 'Sales = Purchase'),
        BilingualText(hi: 'Cash = Profit', en: 'Cash = Profit'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'संपत्तियों का कुल मूल्य देयताओं व पूंजी के कुल योग के बराबर होता है।', en: 'Both sides of a Balance Sheet must always reconcile identically.'),
    ),
    ExamQuestion(
      id: 'adca_3_q16', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Tally Prime में किसी वाउचर को तुरंत सेव करने की कुंजी कौन-सी है?', en: 'Which shortcut immediately saves/accepts a voucher or master screen?'),
      options: [
        BilingualText(hi: 'Ctrl + S', en: 'Ctrl + S'),
        BilingualText(hi: 'Ctrl + A', en: 'Ctrl + A'),
        BilingualText(hi: 'Ctrl + Enter', en: 'Ctrl + Enter'),
        BilingualText(hi: 'Alt + Q', en: 'Alt + Q'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`Ctrl + A` पूरी स्क्रीन को बिना बार-बार Enter दबाए सहेज देता है।', en: '`Ctrl + A` saves any Tally screen instantaneously.'),
    ),
    ExamQuestion(
      id: 'adca_3_q17', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सेवाओं (Services) के लिए GST बिल में कौन-सा वर्गीकरण कोड प्रयुक्त होता है?', en: 'Which standardized code classifies services on a GST invoice?'),
      options: [
        BilingualText(hi: 'HSN', en: 'HSN'),
        BilingualText(hi: 'SAC', en: 'SAC'),
        BilingualText(hi: 'IFSC', en: 'IFSC'),
        BilingualText(hi: 'MICR', en: 'MICR'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'SAC (Services Accounting Code) सेवाओं के लिए तथा HSN वस्तुओं के लिए प्रयुक्त होता है।', en: 'SAC classifies services; HSN classifies physical goods.'),
    ),
    ExamQuestion(
      id: 'adca_3_q18', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Tally Prime में GST, Inventory या TDS फीचर चालू करने की फंक्शन कुंजी कौन-सी है?', en: 'Which function key opens Company Features (GST, Inventory, TDS) in Tally Prime?'),
      options: [
        BilingualText(hi: 'F2', en: 'F2'),
        BilingualText(hi: 'F8', en: 'F8'),
        BilingualText(hi: 'F11', en: 'F11'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: '`F11` कंपनी-विशिष्ट फीचर्स और `F12` स्क्रीन कॉन्फिगरेशन खोलता है।', en: '`F11` toggles company-wide features; `F12` adjusts screen configuration.'),
    ),
    ExamQuestion(
      id: 'adca_3_q19', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Gross Profit किस वित्तीय खाते के माध्यम से निकाला जाता है?', en: 'Which financial statement determines Gross Profit?'),
      options: [
        BilingualText(hi: 'Trading Account', en: 'Trading Account'),
        BilingualText(hi: 'Balance Sheet', en: 'Balance Sheet'),
        BilingualText(hi: 'Trial Balance', en: 'Trial Balance'),
        BilingualText(hi: 'Contra Register', en: 'Contra Register'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Trading भाग में बिक्री व प्रत्यक्ष व्यय से Gross Profit तथा P&L भाग में Net Profit निकलता है।', en: 'The Trading Account computes Gross Profit before transferring to P&L for Net Profit.'),
    ),
    ExamQuestion(
      id: 'adca_3_q20', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'कंपनी की बैंक बुक और वास्तविक बैंक स्टेटमेंट के शेष का मिलान क्या कहलाता है?', en: 'Reconciling company bank ledger entries with the official bank statement is called:'),
      options: [
        BilingualText(hi: 'Inventory Audit', en: 'Inventory Audit'),
        BilingualText(hi: 'Bank Reconciliation (BRS)', en: 'Bank Reconciliation (BRS)'),
        BilingualText(hi: 'Stock Valuation', en: 'Stock Valuation'),
        BilingualText(hi: 'Cost Center Allocation', en: 'Cost Center Allocation'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'BRS अ-क्लियर चेक और बैंक शुल्क के अंतर को स्पष्ट करता है।', en: 'BRS explains timing differences such as uncleared cheques.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb1', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'वेतन, किराया और बिजली बिल ________ अकाउंट की श्रेणी में आते हैं।', en: 'Salary, rent, and electricity bills belong to the ________ Account category.'),
      acceptedAnswers: ['nominal', 'nominal account'],
      explanation: BilingualText(hi: 'सभी आय व व्यय Nominal Account होते हैं।', en: 'Expenses, losses, incomes, and gains are Nominal Accounts.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb2', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'एक राज्य से दूसरे राज्य (Inter-State) में बिक्री पर ________ कर लगता है।', en: 'Inter-State supplies between two different states attract ________.'),
      acceptedAnswers: ['igst', 'integrated gst'],
      explanation: BilingualText(hi: 'IGST (Integrated GST) अंतर-राज्यीय आपूर्ति पर देय होता है।', en: 'IGST applies to all inter-state transactions.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb3', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Tally Prime में Payment वाउचर की शॉर्टकट कुंजी ________ है।', en: 'The shortcut key for the Payment voucher in Tally Prime is ________.'),
      acceptedAnswers: ['f5'],
      explanation: BilingualText(hi: '`F5` Payment और `F6` Receipt वाउचर खोलता है।', en: '`F5` opens Payment vouchers.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb4', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'खरीद पर दिए गए GST को बिक्री के GST से घटाने की सुविधा ________ कहलाती है।', en: 'Offsetting GST paid on purchases against output GST liability is known as ________.'),
      acceptedAnswers: ['itc', 'input tax credit'],
      explanation: BilingualText(hi: 'Input Tax Credit (ITC) दोहरे कराधान को रोकता है।', en: 'ITC prevents cascading double taxation across the supply chain.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb5', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'वस्तुओं के GST वर्गीकरण कोड का संक्षिप्त रूप ________ है।', en: 'The standardized GST code classifying physical goods is abbreviated as ________.'),
      acceptedAnswers: ['hsn'],
      explanation: BilingualText(hi: 'HSN (Harmonized System of Nomenclature) वस्तुओं के लिए अनिवार्य है।', en: 'HSN classifies goods; SAC classifies services.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb6', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'जिन आपूर्तिकर्ताओं से उधार माल खरीदा जाता है, उन्हें ________ ग्रुप में रखा जाता है।', en: 'Credit suppliers to whom the firm owes money belong under the ________ group.'),
      acceptedAnswers: ['sundry creditors'],
      explanation: BilingualText(hi: 'उधार आपूर्तिकर्ता `Sundry Creditors` (Current Liabilities) हैं।', en: 'Suppliers are grouped under `Sundry Creditors`.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb7', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Tally Prime में Purchase Return (Debit Note) की शॉर्टकट कुंजी ________ है।', en: 'The shortcut key for Debit Note (Purchase Return) in Tally Prime is ________.'),
      acceptedAnswers: ['alt+f5', 'alt + f5'],
      explanation: BilingualText(hi: '`Alt + F5` Debit Note और `Alt + F6` Credit Note खोलता है।', en: '`Alt + F5` opens Debit Notes in Tally Prime.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb8', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'सभी लेजर शेषों की अंकगणितीय शुद्धता जांचने वाला विवरण ________ कहलाता है।', en: 'The summary listing all debit and credit ledger balances to verify equality is the ________.'),
      acceptedAnswers: ['trial balance'],
      explanation: BilingualText(hi: 'Trial Balance में कुल Debit = कुल Credit होना आवश्यक है।', en: 'Trial Balance confirms mathematical parity before preparing Final Accounts.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb9', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'मासिक सारांश GST रिटर्न जो शुद्ध कर भुगतान के लिए दाखिल होता है, वह ________ है।', en: 'The monthly summary GST return used to pay net tax liability is ________.'),
      acceptedAnswers: ['gstr-3b', 'gstr3b'],
      explanation: BilingualText(hi: '`GSTR-3B` में आउटपुट कर और ITC सारांश दाखिल होता है।', en: '`GSTR-3B` consolidates outward tax and ITC claims monthly.'),
    ),
    ExamQuestion(
      id: 'adca_3_fb10', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.fillBlank,
      prompt: BilingualText(hi: 'Tally Prime में कंपनी की किसी रिपोर्ट को विस्तृत (Detailed) करने की कुंजी ________ है।', en: 'Pressing ________ toggles Detailed view inside Tally Prime financial reports.'),
      acceptedAnswers: ['alt+f1', 'alt + f1'],
      explanation: BilingualText(hi: '`Alt + F1` (या `Alt + F5`) सब-ग्रुप व लेजर स्तर का विवरण खोलता है।', en: '`Alt + F1` expands groups into detailed ledger breakdowns.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf1', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Tally Prime में असंतुलित जर्नल वाउचर (जहां Debit ≠ Credit) सेव किया जा सकता है।', en: 'Tally Prime allows saving an unbalanced journal voucher where Debit does not equal Credit.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। डबल-एंट्री नियम के कारण Dr = Cr होने पर ही वाउचर सहेजा जा सकता है।', en: 'False. Double-Entry enforcement blocks saving unbalanced vouchers.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf2', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Personal Account का नियम है: पाने वाले को डेबिट और देने वाले को क्रेडिट।', en: 'The Golden Rule for Personal Accounts is Debit the Receiver, Credit the Giver.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। यह व्यक्तियों, फर्मों और बैंकों पर लागू होता है।', en: 'True. Personal Accounts track human and legal entities.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf3', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'एक ही राज्य के भीतर बिक्री होने पर IGST लगाया जाता है।', en: 'IGST is charged on intra-state sales within the same state.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। समान राज्य में CGST + SGST और अलग राज्य में IGST लगता है।', en: 'False. Intra-state supplies charge CGST + SGST.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf4', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Contra वाउचर (`F4`) का उपयोग ग्राहक से उधार बिक्री के पैसे लेने के लिए होता है।', en: 'The Contra voucher (`F4`) is used to record customer payments against credit sales.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। ग्राहक से वसूली के लिए `F6` Receipt वाउचर उपयोग होता है।', en: 'False. Customer receipts use `F6` Receipt.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf5', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Net Profit बैलेंस शीट में Capital के साथ जुड़ता है।', en: 'Net Profit from the P&L Account increases Capital on the Balance Sheet.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। लाभ स्वामी की पूंजी में वृद्धि करता है।', en: 'True. Retained profit adds to equity/capital.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf6', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'भारत में एक सामान्य GSTIN 15 अक्षरों/अंकों का होता है।', en: 'A valid Indian GSTIN consists of 15 alphanumeric characters.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। 2-अंक राज्य कोड + 10-अंक PAN + 3 अन्य अक्षर।', en: 'True. It encodes state code, PAN, entity number, and checksum.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf7', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'Tally Prime में `GSTR-2B` बाहरी बिक्री अपलोड करने के लिए होता है।', en: '`GSTR-2B` is used to upload outward sales invoices.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। `GSTR-1` बिक्री के लिए और `GSTR-2B` खरीद/ITC मिलान के लिए होता है।', en: 'False. `GSTR-1` reports sales; `GSTR-2B` reconciles purchase ITC.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf8', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: '`Ctrl + H` से Tally Prime में वाउचर मोड (Item Invoice / Accounting Invoice) बदला जा सकता है।', en: 'Pressing `Ctrl + H` changes voucher entry mode in Tally Prime.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। `Ctrl + H` Change Mode सूची खोलता है।', en: 'True. `Ctrl + H` toggles Item Invoice, Accounting Invoice, and As Voucher modes.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf9', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'कंपनी के सभी लेजर बिना किसी ग्रुप के स्वतंत्र बनाए जाते हैं।', en: 'Ledgers in Tally Prime can be created without assigning any parent Group.'),
      options: trueFalseOptions,
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'गलत। प्रत्येक लेजर का किसी न किसी अकाउंटिंग ग्रुप के अधीन होना अनिवार्य है।', en: 'False. Every ledger must belong to an accounting group.'),
    ),
    ExamQuestion(
      id: 'adca_3_tf10', courseId: 'adca', chapterId: 'adca_3', type: QuestionType.trueFalse,
      prompt: BilingualText(hi: 'BRS के जरिए कैश/बैंक बुक और बैंक स्टेटमेंट के शेष का अंतर मिलाया जाता है।', en: 'BRS reconciles timing differences between bank ledger books and the bank statement.'),
      options: trueFalseOptions,
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'सही। यह अन-क्लियर चेक व बैंक चार्जेज की सटीक पहचान करता है।', en: 'True. BRS aligns book balances with actual bank clearance dates.'),
    ),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: 'डबल-एंट्री लेखांकन प्रणाली क्या है?', en: 'What is Double-Entry bookkeeping?'), answer: BilingualText(hi: 'ऐसी प्रणाली जिसमें हर व्यावसायिक लेन-देन का समान डेबिट और क्रेडिट दो खातों पर दर्ज होता है, जिससे लेखांकन समीकरण सदैव संतुलित रहता है।', en: 'A system recording every transaction with equal Debit and Credit entries across at least two accounts, keeping books balanced.')),
    ShortQuestion(question: BilingualText(hi: 'खातों के तीनों गोल्डन रूल्स लिखिए।', en: 'State the three Golden Rules of Accounting.'), answer: BilingualText(hi: 'Personal: पाने वाला Dr, देने वाला Cr। Real: आने वाली वस्तु Dr, जाने वाली Cr। Nominal: सभी व्यय/हानि Dr, सभी आय/लाभ Cr।', en: 'Personal: Dr Receiver, Cr Giver. Real: Dr comes in, Cr goes out. Nominal: Dr expenses/losses, Cr incomes/gains.')),
    ShortQuestion(question: BilingualText(hi: '`F4` Contra और `F5` Payment में क्या अंतर है?', en: 'Differentiate between `F4` Contra and `F5` Payment.'), answer: BilingualText(hi: '`F4` केवल Cash और Bank खातों के बीच आंतरिक हस्तांतरण हेतु होता है, जबकि `F5` बाहरी पार्टियों या खर्चों के भुगतान हेतु।', en: '`F4` moves funds strictly between internal Cash/Bank accounts; `F5` pays external parties or expenses.')),
    ShortQuestion(question: BilingualText(hi: 'Sundry Debtors और Sundry Creditors को समझाइए।', en: 'Distinguish between Sundry Debtors and Sundry Creditors.'), answer: BilingualText(hi: 'Debtors वे ग्राहक हैं जिनसे उधार बिक्री का पैसा लेना है (Asset), जबकि Creditors वे आपूर्तिकर्ता हैं जिन्हें खरीद का पैसा देना है (Liability)।', en: 'Debtors owe the business for credit sales (asset); Creditors are owed money for credit purchases (liability).')),
    ShortQuestion(question: BilingualText(hi: 'Intra-State और Inter-State GST में क्या अंतर है?', en: 'Compare Intra-State and Inter-State GST.'), answer: BilingualText(hi: 'Intra-State (समान राज्य) में CGST + SGST आधा-आधा लगता है; Inter-State (भिन्न राज्य) में पूरा कर IGST के रूप में लगता है।', en: 'Intra-state splits tax into CGST + SGST; inter-state charges the combined rate as IGST.')),
    ShortQuestion(question: BilingualText(hi: 'Input Tax Credit (ITC) से क्या लाभ है?', en: 'What is Input Tax Credit (ITC)?'), answer: BilingualText(hi: 'खरीद पर चुकाया गया GST बिक्री के समय देय GST से घटाया जा सकता है, जिससे कर पर कर (Cascading Effect) नहीं लगता।', en: 'Businesses deduct GST already paid on purchases from output GST collected on sales, preventing double taxation.')),
    ShortQuestion(question: BilingualText(hi: 'HSN और SAC कोड में क्या अंतर है?', en: 'State the difference between HSN and SAC codes.'), answer: BilingualText(hi: 'HSN कोड भौतिक वस्तुओं की पहचान करता है, जबकि SAC कोड सेवाओं का वर्गीकरण करता है।', en: 'HSN classifies tangible goods; SAC classifies services under GST.')),
    ShortQuestion(question: BilingualText(hi: 'Debit Note और Credit Note कब जारी होते हैं?', en: 'When are Debit Notes and Credit Notes issued?'), answer: BilingualText(hi: 'Credit Note (`Alt+F6`) ग्राहक द्वारा माल लौटाने पर (Sales Return) और Debit Note (`Alt+F5`) आपूर्तिकर्ता को माल लौटाने पर (Purchase Return)।', en: 'Credit Note (`Alt+F6`) records Sales Returns; Debit Note (`Alt+F5`) records Purchase Returns.')),
    ShortQuestion(question: BilingualText(hi: 'Tally Prime में `Alt + G` (`Go To`) की उपयोगिता बताइए।', en: 'Explain the usefulness of `Alt + G` (`Go To`) in Tally Prime.'), answer: BilingualText(hi: 'यह किसी भी चालू वाउचर को बंद किए बिना तुरंत किसी भी रिपोर्ट (Trial Balance, P&L, GSTR-1) या मास्टर पर जाने की सुविधा देता है।', en: 'It enables instant multitasking to view reports or create masters without exiting an active voucher.')),
    ShortQuestion(question: BilingualText(hi: 'ट्रायल बैलेंस बनाने का मुख्य उद्देश्य क्या है?', en: 'What is the main objective of a Trial Balance?'), answer: BilingualText(hi: 'यह जांचना कि सभी डेबिट और क्रेडिट शेषों का योग बराबर है और अंतिम खाते (P&L व Balance Sheet) तैयार करने का आधार देना।', en: 'To verify mathematical accuracy (`Dr = Cr`) and supply balances needed to compile Final Accounts.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'खातों के प्रकार, तीनों गोल्डन रूल्स और Tally Prime के F4–F9 वाउचर का उदाहरण सहित विस्तृत वर्णन कीजिए।', en: 'Explain account classifications, the three Golden Rules, and Tally Prime vouchers (F4–F9) with journal examples.'),
      outlineAnswer: BilingualText(hi: '1. तीन खाते: Personal, Real, Nominal और उनके गोल्डन रूल्स।\n2. वाउचर विवरण: F4 Contra (नकद जमा), F5 Payment (किराया), F6 Receipt (पूंजी/वसूली), F7 Journal (मूल्यह्रास), F8 Sales, F9 Purchase।\n3. प्रत्येक का एक डेबिट/क्रेडिट उदाहरण और डेबिट नोट/क्रेडिट नोट का उल्लेख।\n4. निष्कर्ष: सही वाउचर चयन से अंतिम खाते स्वतः शुद्ध बनते हैं।', en: '1. Three account classes and Golden Rules.\n2. Voucher breakdown: F4 Contra, F5 Payment, F6 Receipt, F7 Journal, F8 Sales, F9 Purchase.\n3. One concrete Dr/Cr journal entry per voucher plus Debit/Credit Notes.\n4. Result: Proper voucher choice ensures error-free statutory reports.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Tally Prime में GST सक्षम कंपनी बनाने से लेकर CGST, SGST, IGST बिलिंग और GSTR-1/2B/3B रिपोर्टिंग की प्रक्रिया समझाइए।', en: 'Describe end-to-end GST setup in Tally Prime from company activation through invoicing and GSTR-1/2B/3B reporting.'),
      outlineAnswer: BilingualText(hi: '1. कंपनी सेटअप: State व `F11` से GST सक्रिय करना, GSTIN भरना।\n2. मास्टर निर्माण: `Duties & Taxes` में CGST/SGST/IGST लेजर, स्टॉक आइटम में HSN व टैक्स दर।\n3. लेन-देन: Intra-State (CGST+SGST) व Inter-State (IGST) उदाहरण सहित गणना।\n4. अनुपालन: `Uncertain Transactions` ठीक करना, GSTR-1 (बिक्री), GSTR-2B (ITC मिलान) व GSTR-3B (शुद्ध कर भुगतान)।', en: '1. Company Setup: State selection, `F11` GST activation, GSTIN.\n2. Master Setup: Tax ledgers under `Duties & Taxes`, HSN & GST slabs on items.\n3. Invoicing: Worked Intra-state (CGST+SGST) and Inter-state (IGST) calculations.\n4. Filing Prep: Clearing `Uncertain Transactions`, reconciling GSTR-1, 2B, and 3B.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'इन्वेंटरी प्रबंधन के प्रमुख मास्टर्स (Unit, Group, Godown, Stock Item) और बिल-वाइज प्रबंधन का वर्णन कीजिए।', en: 'Explain Tally Prime inventory masters (Units, Groups, Godowns, Stock Items) and bill-wise tracking.'),
      outlineAnswer: BilingualText(hi: '1. क्रमबद्ध सेटअप: Simple/Compound Units, Stock Groups, Godowns, Stock Items (HSN, Opening Stock)।\n2. Godown ट्रांसफर (Stock Journal) और स्टॉक मूल्यांकन विधियाँ।\n3. Bill-wise Details: `New Ref`, `Agst Ref`, `Advance`, `On Account` द्वारा बकाया राशि का सटीक ट्रैकिंग।', en: '1. Ordered setup: Simple/Compound Units, Stock Groups, Godowns, Stock Items.\n2. Inter-godown transfers and closing stock valuation methods.\n3. Bill-wise accounting (`New Ref`, `Agst Ref`, `Advance`, `On Account`) for receivable ageing.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'ट्रायल बैलेंस, लाभ-हानि खाता (P&L) और बैलेंस शीट के परस्पर संबंध और व्यावसायिक महत्व को स्पष्ट कीजिए।', en: 'Explain the relationship and analytical importance of Trial Balance, Profit & Loss Account, and Balance Sheet.'),
      outlineAnswer: BilingualText(hi: '1. Trial Balance: सभी लेजर शेषों की अंकगणितीय जांच (`Dr = Cr`)।\n2. Trading व P&L: बिक्री व प्रत्यक्ष खर्चों से Gross Profit, अप्रत्यक्ष खर्चों के बाद Net Profit।\n3. Balance Sheet: निश्चित तिथि पर संपत्ति, देयताएं व पूंजी (`Assets = Liabilities + Capital`)।\n4. जुड़ाव: P&L का Net Profit स्वतः Capital में जुड़ता है और Closing Stock दोनों में दिखता है।', en: '1. Trial Balance: Validates arithmetic accuracy (`Dr = Cr`).\n2. Trading & P&L: Computes Gross Profit then Net Profit over the period.\n3. Balance Sheet: Point-in-time snapshot of `Assets = Liabilities + Capital`.\n4. Interlinkage: Net Profit updates Capital while Closing Stock bridges P&L and Balance Sheet.'),
    ),
    LongQuestion(
      question: BilingualText(hi: 'बैंक रिकंसिलिएशन स्टेटमेंट (BRS), डेटा बैकअप और Tally Prime सुरक्षा नियंत्रण का विस्तृत वर्णन कीजिए।', en: 'Discuss Bank Reconciliation (BRS), encrypted backups, and security controls in Tally Prime.'),
      outlineAnswer: BilingualText(hi: '1. BRS की आवश्यकता: अन-क्लियर चेक, बैंक ब्याज व चार्जेज के कारण बुक व पासबुक अंतर।\n2. Tally में BRS चरण: Banking -> Bank Reconciliation -> Bank Date दर्ज करना।\n3. बैकअप व रिस्टोर (`Alt + Y`) की नियमित नीति।\n4. सुरक्षा: TallyVault एन्क्रिप्शन और यूजर-आधारित अधिकार (डिलीट/ऑल्टर प्रतिबंध)।', en: '1. Why BRS matters: Uncleared cheques, direct deposits, bank charges.\n2. Steps in Tally: Update actual Bank Clearance Dates inside Banking -> BRS.\n3. Backup & Restore cadence (`Alt + Y`) against hardware failure.\n4. Security: TallyVault encryption and role-based user permissions.'),
    ),
  ],
);
