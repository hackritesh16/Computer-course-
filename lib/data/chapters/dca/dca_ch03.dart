import '../../../models/course_models.dart';

const Chapter dcaCh03 = Chapter(
  id: 'dca_3',
  courseId: 'dca',
  number: 3,
  title: BilingualText(
    hi: 'MS Word एडवांस्ड (प्रोफेशनल डॉक्यूमेंटेशन)',
    en: 'MS Word Advanced (Professional Documentation)',
  ),
  summary: BilingualText(
    hi: 'Mail Merge, Styles और Themes, स्वचालित Table of Contents, Section Breaks, Track Changes & Comments, Macros और Templates का व्यावहारिक प्रशिक्षण।',
    en: 'Practical mastery of Mail Merge, Styles and Themes, automatic Table of Contents, Section Breaks, Track Changes and Comments, Macros, and Templates.',
  ),
  introduction: BilingualText(
    hi: 'केवल टेक्स्ट टाइप करके उसे बोल्ड या कलर करना MS Word का बुनियादी स्तर है। कार्यालय, विश्वविद्यालय और कॉर्पोरेट वातावरण में पेशेवर रिपोर्ट, थीसिस, सैकड़ों व्यक्तिगत पत्र और अनुबंध बनाने के लिए MS Word के एडवांस्ड टूल्स अनिवार्य होते हैं। इस अध्याय में आप Mail Merge से ऑटोमेशन, Styles से एकरूप डिज़ाइन, स्वचालित विषय-सूची (TOC), Section Breaks से मिश्रित लेआउट, Track Changes से सहयोगात्मक संपादन, Macros और पुन: प्रयोज्य Templates बनाना सीखेंगे।',
    en: 'Typing text and applying manual bolding or color is only basic word processing. In offices, universities, and corporate environments, producing polished reports, theses, personalized bulk letters, and contracts requires MS Word\'s advanced tools. In this chapter, you will master Mail Merge automation, Styles and Themes, automatic Tables of Contents, Section Breaks for mixed layouts, Track Changes for collaborative review, Macros, and reusable Templates.',
    simpleHi: 'टेक्स्ट लिखकर बोल्ड, इटैलिक और लाल-नीला रंग करना तो MS Word का बस पहला कदम है। असली ऑफिस में जब 500 छात्रों के नाम वाले एडमिट कार्ड बनाने हों, 100 पन्नों की रिपोर्ट में अपने आप बनने वाला Index चाहिए, या एक ही फाइल में कुछ पन्ने खड़े (Portrait) और कुछ आड़े (Landscape) रखने हों—तब एडवांस्ड Word काम आता है! इस चैप्टर में आप वही स्मार्ट टूल्स सीखेंगे (Mail Merge, Styles, Section Breaks, Track Changes, Templates और Macros) जिनसे घंटों की मजदूरी मिनटों में खत्म हो जाती है।',
    simpleEn: 'Typing paragraphs and clicking Bold is only day-one Word. Real offices demand tools that save hours: generating 500 personalized admit cards in minutes, building an automatic Table of Contents for a 100-page report, mixing Portrait and Landscape pages inside one file, and reviewing drafts cleanly with teammates. In this chapter, you will pick up the smart intermediate features—Mail Merge, Styles, Section Breaks, Track Changes, Templates, and Macros—that turn slow manual work into polished output.',
  ),
  durationMinutes: 100,
  notes: [
    NoteSection(
      id: 'dca_3_n1',
      tag: BilingualText(hi: 'Styles', en: 'Styles'),
      heading: BilingualText(
        hi: '1. Styles और Themes से एकरूप फॉर्मेटिंग',
        en: '1. Styles & Themes for Consistent Formatting',
      ),
      content: BilingualText(
        hi: 'Style फ़ॉन्ट, आकार, रंग, लाइन स्पेसिंग और पैराग्राफ संरेखण का एक सहेजा हुआ सेट होता है जिसे एक क्लिक में लागू किया जा सकता है। Heading 1, Heading 2 और Heading 3 स्टाइल उपयोग करने से पूरा दस्तावेज़ एकसमान दिखता है, Navigation Pane सक्रिय होता है और स्वचालित Table of Contents (TOC) बन सकता है।',
        en: 'A Style is a saved bundle of font, size, color, spacing, and alignment rules applied in one click. Using built-in Heading 1, Heading 2, and Heading 3 styles enforces visual consistency, unlocks the Navigation Pane, and enables automatic Table of Contents generation.',
        simpleHi: 'सोचिए आपके पास 40 पेज की रिपोर्ट है और बॉस ने कह दिया—"सारी हेडिंग्स को नीला करके थोड़ा बड़ा कर दो!" अगर आपने हाथ से एक-एक बोल्ड किया होगा, तो आधा घंटा बर्बाद होगा। लेकिन अगर आप Styles (Heading 1, Heading 2) इस्तेमाल करते हैं, तो बस एक जगह स्टाइल बदलते ही पूरे 40 पन्नों की सारी हेडिंग्स एक क्लिक में बदल जाती हैं! साथ ही यही Heading स्टाइल आगे चलकर अपने आप बनने वाली विषय-सूची (TOC) की जान होती है।',
        simpleEn: 'Imagine your boss asks you to change every heading in a 40-page report to dark blue and slightly larger. If you formatted them manually, you are stuck scrolling for half an hour. Styles solve that forever: a Style bundles font, size, color, and spacing into one reusable button. Update Heading 1 once, and every matching heading updates instantly—plus Word uses those exact styles to unlock the Navigation Pane and build automatic Tables of Contents.',
      ),
      keyPoints: [
        BilingualText(hi: 'किसी स्टाइल को Modify करने पर पूरे डॉक्यूमेंट के सभी संबंधित शीर्षक स्वतः अपडेट हो जाते हैं।', en: 'Modifying a style updates every matching heading across the entire document automatically.'),
        BilingualText(hi: 'Theme पूरे डॉक्यूमेंट का कलर पैलेट, फॉन्ट जोड़ी और इफेक्ट सेट बदलती है।', en: 'Themes govern the document-wide color palette, font pairing, and visual effects.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n2',
      tag: BilingualText(hi: 'TOC व रेफरेंस', en: 'TOC & References'),
      heading: BilingualText(
        hi: '2. स्वचालित Table of Contents (TOC) और Footnotes',
        en: '2. Automatic Table of Contents & Citations/Footnotes',
      ),
      content: BilingualText(
        hi: 'References टैब का Table of Contents टूल Heading स्टाइल्स को पढ़कर पृष्ठ संख्याओं सहित क्लिक करने योग्य विषय-सूची बनाता है। Footnote वर्तमान पृष्ठ के निचले हिस्से में व्याख्या देता है जबकि Endnote पूरे दस्तावेज़ या सेक्शन के अंत में सूचीबद्ध होता है।',
        en: 'The Table of Contents tool under the References tab reads Heading styles to generate a clickable index with accurate page numbers. Footnotes place explanatory notes at the bottom of the current page, while Endnotes gather them at the end of the document or section.',
        simpleHi: 'अब हाथ से डॉट-डॉट लगाकर पेज नंबर लिखने का जमाना गया! अगर आपने Heading 1 और Heading 2 स्टाइल लगाए हैं, तो References टैब में जाकर Table of Contents पर क्लिक कीजिए—Word अपने आप बिल्कुल सही पेज नंबर वाली क्लिकेबल सूची बना देगा। कोई चैप्टर आगे-पीछे हो जाए, तो बस Update Table दबा दीजिए। और हाँ, Footnote उसी पन्ने के नीचे छोटा नोट दिखाता है, जबकि Endnote सारे नोट्स बिल्कुल डॉक्यूमेंट के आखिर में इकट्ठा रखता है।',
        simpleEn: 'Never type dots and page numbers by hand for an index! Once your headings use Heading 1 and Heading 2 styles, the Table of Contents tool builds a clickable index automatically. If you add ten new paragraphs later, just click Update Table and every page number fixes itself. Also keep this simple pair straight: a Footnote sits at the foot (bottom) of the same page, while an Endnote waits at the very end of the document or section.',
      ),
      steps: [
        BilingualText(hi: 'सभी अध्यायों को Heading 1 और उप-शीर्षकों को Heading 2 लागू करें।', en: 'Apply Heading 1 to chapter titles and Heading 2 to subheadings.'),
        BilingualText(hi: 'कर्सर को डॉक्यूमेंट के शुरुआती खाली पृष्ठ पर रखें।', en: 'Place the cursor on the blank page where the TOC should appear.'),
        BilingualText(hi: 'References -> Table of Contents -> Automatic Table चुनें।', en: 'Go to References -> Table of Contents -> select an Automatic Table.'),
        BilingualText(hi: 'एडिटिंग के बाद Update Table -> Update entire table से पृष्ठ संख्या ताज़ा करें।', en: 'After edits, click Update Table -> Update entire table to refresh headings and page numbers.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n3',
      tag: BilingualText(hi: 'पेज लेआउट', en: 'Section Breaks'),
      heading: BilingualText(
        hi: '3. Page Break बनाम Section Break और Header/Footer नियंत्रण',
        en: '3. Page Break vs Section Break & Independent Headers/Footers',
      ),
      content: BilingualText(
        hi: 'Page Break केवल टेक्स्ट को अगले पृष्ठ पर ले जाता है लेकिन पेज ओरिएंटेशन, मार्जिन और हेडर वही रहते हैं। Section Break (Layout -> Breaks) डॉक्यूमेंट को स्वतंत्र खंडों में विभाजित करता है जिससे आप एक ही फाइल में Portrait और Landscape पृष्ठ, अलग कॉलम संख्या तथा भिन्न Header/Footer रख सकते हैं।',
        en: 'A Page Break simply pushes content onto the next page while keeping margins, orientation, and headers unchanged. A Section Break (Layout -> Breaks) divides a document into independent sections so a single file can mix Portrait and Landscape pages, distinct column layouts, and unique headers/footers.',
        simpleHi: 'अक्सर लोग Page Break और Section Break में कन्फ्यूज़ रहते हैं, तो एक आसान फर्क याद रखिए। Page Break बस कर्सर को अगले पन्ने पर भेजता है—बाकी पन्ने का आकार, मार्जिन और हेडर सब वही रहते हैं। लेकिन Section Break मानो आपकी फाइल के बीच एक दीवार खींच देता है! इससे आप पहले पन्ने को Portrait, बीच वाली चौड़ी टेबल वाले पन्ने को Landscape, और दोनों के Header/Footer बिल्कुल अलग रख सकते हैं। (बस नया हेडर बदलते वक्त "Link to Previous" बंद करना न भूलें!)',
        simpleEn: 'People mix these two up all the time, so picture a wall. A Page Break simply pushes your text onto a fresh page, sharing the exact same margins, orientation, and headers. A Section Break drops an invisible wall inside your document so each section plays by its own rules—you can put a wide table on a Landscape page right between two Portrait pages, or give each chapter its own Header and Footer (just remember to toggle off Link to Previous!).',
      ),
      keyPoints: [
        BilingualText(hi: 'मुख्य Section Break प्रकार: Next Page, Continuous, Even Page और Odd Page।', en: 'Four Section Break types: Next Page, Continuous, Even Page, and Odd Page.'),
        BilingualText(hi: 'अलग हेडर/फुटर रखने के लिए नए सेक्शन में "Link to Previous" को बंद करना अनिवार्य है।', en: 'Disable "Link to Previous" in the new section to give it an independent header or footer.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n4',
      tag: BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
      heading: BilingualText(
        hi: '4. Mail Merge: सिद्धांत और आवश्यक घटक',
        en: '4. Mail Merge: Concept & Core Components',
      ),
      content: BilingualText(
        hi: 'Mail Merge MS Word की एक शक्तिशाली ऑटोमेशन सुविधा है जिससे एक ही मुख्य टेम्पलेट (जैसे प्रवेश पत्र, सैलरी स्लिप या निमंत्रण) को सैकड़ों प्राप्तकर्ताओं के लिए व्यक्तिगत रूप में मिनटों में तैयार किया जाता है। यह मुख्य दस्तावेज़ (Main Document) और डेटा स्रोत (Data Source) को Merge Fields के माध्यम से जोड़ता है।',
        en: 'Mail Merge automates producing personalized bulk documents—such as admit cards, offer letters, certificates, or address labels—by combining a single Main Document template with a structured Data Source through Merge Fields.',
        simpleHi: 'सोचिए आपको 200 छात्रों को उनके नाम, रोल नंबर और सेंटर के साथ अलग-अलग एडमिट कार्ड भेजने हैं—200 बार कॉपी-पेस्ट करेंगे तो पूरा दिन निकल जाएगा और गलतियाँ भी होंगी! यहीं Mail Merge जादू की तरह काम आता है। आपको सिर्फ दो चीज़ें चाहिए: Word में एक ही कॉमन लेटर टेम्पलेट (Main Document) और Excel में छात्रों की लिस्ट (Data Source)। फिर दोनों को `«Name»`, `«Roll_No»` जैसे Merge Fields से जोड़ दीजिए—मिनटों में 200 एकदम व्यक्तिगत पत्र तैयार!',
        simpleEn: 'Suppose you need to send 200 admit cards or job offer letters, each with a different name, roll number, and date. Copy-pasting 200 times invites typos and steals your afternoon. Mail Merge solves this cleanly by pairing just two files: one reusable Word template (Main Document) and one Excel table of details (Data Source). Drop placeholders like `«Name»` and `«Roll_No»` (Merge Fields) into the letter, and Word stamps out all 200 personalized copies automatically.',
      ),
      keyPoints: [
        BilingualText(hi: 'Main Document: सामान्य टेक्स्ट व लेआउट जो सबके लिए समान रहेगा।', en: 'Main Document: the shared letter, envelope, or label template.'),
        BilingualText(hi: 'Data Source: Excel शीट, Access टेबल या Outlook कॉन्टैक्ट्स जहाँ नाम, रोल नंबर, पता आदि हों।', en: 'Data Source: structured recipient list from Excel, Access, CSV, or Outlook.'),
        BilingualText(hi: 'Merge Fields: `<<Name>>`, `<<Roll_No>>` जैसे गतिशील फ़ील्ड टैग्स।', en: 'Merge Fields: dynamic field tags like `<<Name>>` and `<<Roll_No>>`.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n5',
      tag: BilingualText(hi: 'Mail Merge चरण', en: 'Merge Workflow'),
      heading: BilingualText(
        hi: '5. Mail Merge की चरणबद्ध प्रक्रिया (6 स्टेप्स)',
        en: '5. Step-by-Step Mail Merge Workflow',
      ),
      content: BilingualText(
        hi: 'Mailings टैब से आप Step-by-Step Mail Merge Wizard द्वारा किसी भी Excel सूची को Word लेटर से जोड़ सकते हैं। भेजने या प्रिंट करने से पहले Preview Results से हर रिकॉर्ड की जाँच करना हमेशा सर्वोत्तम अभ्यास है।',
        en: 'From the Mailings tab, the Step-by-Step Mail Merge Wizard guides you cleanly from connecting an Excel list to producing finalized letters or emails. Always preview several records before committing to print.',
        simpleHi: 'पहली बार Mail Merge करते समय बिल्कुल घबराने की ज़रूरत नहीं—Mailings टैब में Word का Step-by-Step Mail Merge Wizard आपको उंगली पकड़कर 6 आसान स्टेप में पूरा काम करवाता है। बस डॉक्यूमेंट टाइप चुनिए, Excel शीट जोड़िए, जहाँ नाम-पता आना है वहाँ Merge Fields लगाइए, और प्रिंट करने से पहले एक बार Preview Results पर क्लिक करके ज़रूर देख लीजिए कि स्पेसिंग और स्पेलिंग बिल्कुल सही बैठ रही है या नहीं।',
        simpleEn: 'If Mail Merge sounds intimidating the first time, let Word hold your hand! Under the Mailings tab, the Step-by-Step Mail Merge Wizard walks you through connecting your Excel list, inserting Merge Fields into the exact spots you want, and finalizing the batch. Just make it a habit to click Preview Results and flip through a few records first—catching a missing space before printing 200 pages feels great.',
      ),
      steps: [
        BilingualText(hi: 'Mailings -> Start Mail Merge -> Letters (या Envelopes/Labels) चुनें।', en: 'Choose Mailings -> Start Mail Merge -> Letters (or Envelopes/Labels).'),
        BilingualText(hi: 'Select Recipients -> Use an Existing List से Excel फाइल चुनें।', en: 'Click Select Recipients -> Use an Existing List to link your Excel file.'),
        BilingualText(hi: 'मुख्य लेटर में उचित स्थान पर Insert Merge Field से `<<Name>>`, `<<Course>>` आदि जोड़ें।', en: 'Use Insert Merge Field to place `<<Name>>`, `<<Course>>`, etc. inside the template.'),
        BilingualText(hi: 'Rules -> If...Then...Else से शर्तीय टेक्स्ट (जैसे Mr./Ms. या Pass/Fail) जोड़ा जा सकता है।', en: 'Optionally use Rules -> If...Then...Else for conditional wording.'),
        BilingualText(hi: 'Preview Results से कम से कम 3–4 रिकॉर्ड जाँचें।', en: 'Click Preview Results to inspect multiple merged records.'),
        BilingualText(hi: 'Finish & Merge -> Edit Individual Documents या Print Documents चुनें।', en: 'Click Finish & Merge -> Edit Individual Documents or Print Documents.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n6',
      tag: BilingualText(hi: 'रिव्यू व सहयोग', en: 'Track Changes'),
      heading: BilingualText(
        hi: '6. Track Changes और Comments से सहयोगात्मक संपादन',
        en: '6. Track Changes & Comments for Collaborative Review',
      ),
      content: BilingualText(
        hi: 'जब कई लेखक या संपादक एक ही रिपोर्ट या अनुबंध पर काम करते हैं, तो Review टैब का Track Changes (Ctrl + Shift + E) हर जोड़े, हटाए या फॉर्मेट किए गए टेक्स्ट को लाल/रंगीन निशान से चिह्नित करता है। Comments बिना मूल टेक्स्ट बदले किनारे पर सुझाव व प्रश्न जोड़ने की सुविधा देते हैं।',
        en: 'When multiple editors review a report or legal draft, Track Changes (Ctrl + Shift + E) under the Review tab records every insertion, deletion, and formatting edit visually. Comments attach feedback notes in the margin without altering the body text.',
        simpleHi: 'जब दो-तीन लोग मिलकर एक ही रिपोर्ट या एग्रीमेंट सुधारते हैं, तो सबसे बड़ी समस्या होती है—"किसने कौन-सी लाइन बदल दी?" इसका हल है Track Changes (Ctrl + Shift + E)! इसे चालू करते ही जो भी नया शब्द जुड़ा या हटा, वह लाल रंग और अंडरलाइन/स्ट्राइकथ्रू से साफ दिखता है—बाद में आप अपनी मर्ज़ी से Accept या Reject कर सकते हैं। और अगर सीधा टेक्स्ट न बदलकर सिर्फ सलाह देनी हो, तो साइड में Comment लगा दीजिए।',
        simpleEn: 'Whenever two or three people edit the same contract or report, the hardest question is "wait—who changed that line?" Turn on Track Changes (Ctrl + Shift + E) and every edit glows in color, showing exactly what was added or struck out so you can click Accept or Reject on each change. Want to leave a question without touching the actual draft? Drop a Comment right in the margin instead.',
      ),
      keyPoints: [
        BilingualText(hi: 'Accept / Reject: अंतिम लेखक प्रत्येक सुझाव को स्वीकार या अस्वीकार कर सकता है।', en: 'Accept / Reject: reviewers finalize the draft by accepting or rejecting each edit.'),
        BilingualText(hi: 'Compare Documents: एक ही फाइल के दो संस्करणों के अंतर स्वतः खोजकर दिखाता है।', en: 'Compare Documents: highlights every difference between two versions of a document.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n7',
      tag: BilingualText(hi: 'Templates', en: 'Templates'),
      heading: BilingualText(
        hi: '7. Templates (.dotx) बनाना और उनका लाभ',
        en: '7. Creating & Reusing Document Templates (.dotx)',
      ),
      content: BilingualText(
        hi: 'Template एक पूर्व-निर्मित ब्लूप्रिंट फाइल होती है (एक्सटेंशन `.dotx`) जिसमें कंपनी का लोगो, हेडर, स्टाइल, मार्जिन और मानक लेआउट सहेजे होते हैं। जब भी आप `.dotx` फाइल पर डबल-क्लिक करते हैं, तो Word मूल टेम्पलेट को सुरक्षित रखते हुए उसकी एक नई `.docx` कॉपी खोलता है।',
        en: 'A Template (`.dotx`) is a master blueprint containing pre-configured headers, logos, styles, margins, and boilerplate layout. Double-clicking a `.dotx` file opens a brand-new `.docx` copy while keeping the original template completely untouched.',
        simpleHi: 'ऑफिस के लेटरहेड या इनवॉइस को बार-बार नए सिरे से कौन सेट करेगा? एक बार अच्छे से लोगो, पता, मार्जिन और स्टाइल सजाकर उसे `.dotx` Template की तरह सेव कर दीजिए। इसकी सबसे अच्छी बात ये है कि जब भी आप `.dotx` पर डबल-क्लिक करेंगे, Word उसकी एक नई फ्रेश `.docx` कॉपी खोलता है—यानी असली मास्टर टेम्पलेट कभी गलती से खराब या ओवरराइट नहीं होता!',
        simpleEn: 'Why rebuild your company letterhead, fonts, and margins from scratch every single Monday? Save your perfected layout once as a `.dotx` Template. The magic of `.dotx` is safety: every time you double-click it, Word opens a fresh, untitled `.docx` copy for today\'s letter, leaving your original master blueprint untouched and spotless.',
      ),
      advantages: [
        BilingualText(hi: 'कंपनी की ब्रांडिंग और लेआउट हर दस्तावेज़ में एकसमान रहते हैं।', en: 'Guarantees consistent corporate branding across every document.'),
        BilingualText(hi: 'बार-बार सेटिंग करने में लगने वाला समय काफी बचता है।', en: 'Saves significant repetitive setup time for recurring forms and letters.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n8',
      tag: BilingualText(hi: 'Macros', en: 'Macros'),
      heading: BilingualText(
        hi: '8. Macros और दोहराए जाने वाले कार्यों का ऑटोमेशन',
        en: '8. Macros for Automating Repetitive Tasks',
      ),
      content: BilingualText(
        hi: 'Macro रिकॉर्ड किए गए कीस्ट्रोक्स और कमांड्स की एक श्रृंखला है जो VBA (Visual Basic for Applications) कोड के रूप में सहेजी जाती है। एक शॉर्टकट कुंजी या Quick Access बटन दबाकर आप जटिल फॉर्मेटिंग, टेबल स्टाइलिंग या हस्ताक्षर ब्लॉक जोड़ने जैसे कार्य सेकंडों में कर सकते हैं। मैक्रो वाली Word फाइल `.docm` एक्सटेंशन में सहेजी जाती है।',
        en: 'A Macro records a sequence of actions and keystrokes as VBA (Visual Basic for Applications) code so you can replay them with one button or shortcut. Word files storing active macros must be saved with the macro-enabled `.docm` extension.',
        simpleHi: 'क्या आप रोज़ एक ही 6 स्टेप की फॉर्मेटिंग या कंपनी का सिग्नेचर ब्लॉक बार-बार दोहराते हैं? Macro को अपनी स्मार्ट रिकॉर्डिंग मशीन समझिए! Record दबाकर एक बार वह काम खुद कर लीजिए—Word आपके हर क्लिक को पीछे VBA कोड में याद कर लेता है। अगली बार बस एक शॉर्टकट की दबाइए और पूरा काम पलक झपकते ही दोबारा हो जाएगा। बस याद रखिए कि मैक्रो वाली फाइल साधारण `.docx` में नहीं, `.docm` एक्सटेंशन में सेव होती है।',
        simpleEn: 'Do you repeat the same six formatting steps or type the same signature block twenty times a week? Record a Macro! Hit Record, perform those steps once, and Word silently saves them as VBA code behind the scenes. Next time, one keyboard shortcut replays the entire routine in a split second. Just remember to save macro-powered documents as `.docm`, since normal `.docx` files strip macros out for security.',
      ),
      disadvantages: [
        BilingualText(hi: 'अज्ञात स्रोतों से आई `.docm` फाइलों में मैक्रो वायरस का सुरक्षा जोखिम हो सकता है।', en: 'Opening `.docm` files from untrusted senders poses macro malware risks.'),
      ],
    ),
    NoteSection(
      id: 'dca_3_n9',
      tag: BilingualText(hi: 'प्रोटेक्शन', en: 'Security'),
      heading: BilingualText(
        hi: '9. Document Protection, Password और Watermark',
        en: '9. Document Protection, Encryption & Watermarks',
      ),
      content: BilingualText(
        hi: 'संवेदनशील रिपोर्ट या अनुबंधों को सुरक्षित रखने हेतु File -> Info -> Protect Document में Encrypt with Password विकल्प होता है। Restrict Editing द्वारा आप तय कर सकते हैं कि अन्य लोग केवल Comments जोड़ें, केवल Form भरें या कुछ भी न बदलें। Design -> Watermark पृष्ठ की पृष्ठभूमि में "CONFIDENTIAL" या "DRAFT" छापता है।',
        en: 'Protect sensitive files via File -> Info -> Protect Document -> Encrypt with Password. Restrict Editing limits others to comments only, tracked revisions only, or filling forms. Design -> Watermark stamps faint background labels like "CONFIDENTIAL" or "DRAFT" across pages.',
        simpleHi: 'ऑफिस के गोपनीय कागज़ात और सैलरी रिपोर्ट बिना ताले के नहीं छोड़ते! File -> Info -> Protect Document से आप पूरी फाइल पर पासवर्ड ताला (Encrypt) लगा सकते हैं—बिना पासवर्ड कोई खोल ही नहीं पाएगा। अगर चाहते हैं कि लोग फाइल पढ़ें पर कुछ मिटा न सकें, तो Restrict Editing लगाइए। और हर पन्ने के पीछे हल्के अक्षरों में "CONFIDENTIAL" या "DRAFT" दिखाने के लिए Watermark सबसे साफ तरीका है।',
        simpleEn: 'Confidential contracts and salary sheets deserve a proper lock. Encrypt with Password (under File -> Info -> Protect Document) stops anyone without the password from even opening the file. If colleagues should read or fill out a form without altering your wording, use Restrict Editing. And adding a faint background Watermark like "DRAFT" or "CONFIDENTIAL" makes the document\'s status unmistakable on every printed page.',
      ),
    ),
    NoteSection(
      id: 'dca_3_n10',
      tag: BilingualText(hi: 'Find & Replace', en: 'Wildcards'),
      heading: BilingualText(
        hi: '10. एडवांस्ड Find & Replace और Formatting Search',
        en: '10. Advanced Find & Replace with Formatting & Wildcards',
      ),
      content: BilingualText(
        hi: 'Ctrl + H दबाकर खोले गए Find and Replace बॉक्स में More>> पर क्लिक करके आप न केवल शब्द बल्कि विशिष्ट फॉन्ट, रंग, बोल्ड फॉर्मेट, पैराग्राफ मार्क (`^p`) और मैनुअल पेज ब्रेक (`^m`) भी ढूँढकर बदल सकते हैं। दोहरे खाली पैराग्राफ हटाने के लिए `^p^p` को `^p` से बदलना एक बेहद उपयोगी तकनीक है।',
        en: 'Clicking More>> inside Find & Replace (Ctrl + H) lets you search and replace fonts, colors, special characters like paragraph marks (`^p`), manual page breaks (`^m`), and wildcard patterns. Replacing `^p^p` with `^p` rapidly removes accidental double blank lines.',
        simpleHi: 'ज़्यादातर लोग `Ctrl + H` से सिर्फ एक शब्द की जगह दूसरा शब्द बदलना जानते हैं, लेकिन `More>>` बटन दबाते ही इसका असली पावर खुलता है! आप किसी एक फॉन्ट या रंग वाले सारे शब्द बदल सकते हैं, या छिपे हुए निशान जैसे पैराग्राफ ब्रेक (`^p`) ढूँढ सकते हैं। एक गजब की ऑफिस ट्रिक नोट कर लो: अगर किसी कॉपी-पेस्ट फाइल में ढेर सारी डबल खाली लाइनें हों, तो `^p^p` को `^p` से Replace All कर दो—पूरी फाइल 2 सेकंड में एकदम साफ!',
        simpleEn: 'Most users open Find & Replace (`Ctrl + H`) just to swap words—click `More>>` and you unlock its real superpower. You can search by font, color, or formatting, and target hidden symbols like paragraph breaks (`^p`) and manual page breaks (`^m`). Here is a classic office time-saver: if pasted text is full of double blank lines, replace `^p^p` with `^p` once and clean up 50 pages in a flash.',
      ),
    ),
    NoteSection(
      id: 'dca_3_n11',
      tag: BilingualText(hi: 'लेआउट व ऑब्जेक्ट्स', en: 'Columns & Tables'),
      heading: BilingualText(
        hi: '11. मल्टी-कॉलम लेआउट, Drop Cap और टेबल फॉर्मूला',
        en: '11. Multi-Column Layouts, Drop Cap & Table Formulas',
      ),
      content: BilingualText(
        hi: 'अखबार या न्यूज़लेटर जैसा लुक देने के लिए Layout -> Columns का उपयोग होता है। Drop Cap (Insert टैब) पैराग्राफ का पहला अक्षर बड़ा व सजावटी बनाता है। MS Word की टेबल में भी Table Layout -> Formula से `=SUM(ABOVE)` या `=AVERAGE(LEFT)` जैसी सरल गणनाएँ की जा सकती हैं।',
        en: 'Newsletter and brochure layouts rely on Layout -> Columns, often paired with Insert -> Drop Cap for decorative opening letters. Even Word tables support simple calculations through Table Layout -> Formula, such as `=SUM(ABOVE)` or `=AVERAGE(LEFT)`.',
        simpleHi: 'न्यूज़पेपर या स्कूल मैगज़ीन जैसा स्मार्ट लेआउट बनाना हो, तो Layout -> Columns से पन्ने को 2 या 3 कॉलम में बाँट दीजिए और Drop Cap से पैराग्राफ का पहला अक्षर बड़ा और शानदार बना दीजिए। और एक मज़ेदार बात जो कम लोग जानते हैं—छोटे बिल या जोड़-घटाव के लिए हर बार Excel खोलने की ज़रूरत नहीं! Word की टेबल के अंदर भी Table Layout -> Formula में जाकर `=SUM(ABOVE)` लिखिए और सीधा टोटल निकाल लीजिए।',
        simpleEn: 'Want a crisp newsletter or magazine look? Split text neatly with Layout -> Columns and crown the opening paragraph with a decorative oversized Drop Cap. Plus, here is a neat hidden gem: for quick bill totals inside a Word table, you do not even need to open Excel—click Table Layout -> Formula and drop in `=SUM(ABOVE)` or `=AVERAGE(LEFT)` right where the total belongs.',
      ),
    ),
    NoteSection(
      id: 'dca_3_n12',
      tag: BilingualText(hi: 'फॉर्म्स व एक्सपोर्ट', en: 'Cross-Ref & PDF'),
      heading: BilingualText(
        hi: '12. Captions, Cross-References और PDF एक्सपोर्ट',
        en: '12. Captions, Cross-References & PDF Publishing',
      ),
      content: BilingualText(
        hi: 'लंबी रिपोर्ट में प्रत्येक चित्र या तालिका पर References -> Insert Caption से स्वचालित नंबरिंग (Figure 1, Table 1) लगाई जाती है और Insert Table of Figures से सूची बनती है। Cross-reference डॉक्यूमेंट के भीतर "See Figure 2 on page 8" जैसे डायनेमिक लिंक बनाता है। अंत में File -> Save As / Export -> PDF द्वारा किसी भी डिवाइस पर एकसमान लेआउट सुनिश्चित होता है।',
        en: 'Long reports use References -> Insert Caption to auto-number figures and tables, enabling an automatic Table of Figures. Cross-references create live internal links ("see Table 2"). Exporting to PDF preserves exact fonts, breaks, and pagination on every device.',
        simpleHi: 'थीसिस या लंबी प्रोजेक्ट रिपोर्ट में बार-बार "Figure 1, Figure 2" हाथ से लिखने से गड़बड़ हो जाती है—अगर बीच में एक नई फोटो डाल दो, तो आगे के सारे नंबर बदलने पड़ते हैं! Insert Caption लगाइए, Word अपने आप गिनती सही रखेगा और Cross-reference से "देखिए Figure 2" वाला स्मार्ट लिंक भी अपडेट रखेगा। और काम पूरा होते ही फाइल को PDF में एक्सपोर्ट कर दीजिए ताकि मोबाइल हो या किसी और का कंप्यूटर, आपका लेआउट बिल्कुल न बिगड़े!',
        simpleEn: 'Manually numbering "Figure 1, Figure 2" in a long project report turns into a headache the moment you insert one extra image. Insert Caption keeps every figure and table number synced automatically, and Cross-reference links ("see Table 2") stay accurate even when pages shift. Finally, exporting to PDF locks in your exact fonts and margins so the document looks identical on every phone, laptop, or print shop.',
      ),
    ),
  ],
  terminology: [
    TermDefinition(
      term: BilingualText(hi: 'Mail Merge', en: 'Mail Merge'),
      definition: BilingualText(
        hi: 'एक टेम्पलेट और डेटा स्रोत को मिलाकर अनेक व्यक्तिगत दस्तावेज़ स्वतः तैयार करने की सुविधा।',
        en: 'A Word feature that merges a single template document with a data source to produce personalized bulk copies.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Merge Field', en: 'Merge Field'),
      definition: BilingualText(
        hi: 'डेटा स्रोत के कॉलम नाम को दर्शाने वाला टैग जैसे `<<Student_Name>>`।',
        en: 'A dynamic tag like `<<Student_Name>>` mapped to a column in the Mail Merge data source.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Section Break', en: 'Section Break'),
      definition: BilingualText(
        hi: 'डॉक्यूमेंट को अलग लेआउट, ओरिएंटेशन या हेडर/फुटर वाले स्वतंत्र भागों में बाँटने वाला विभाजक।',
        en: 'A divider separating document regions so each can have independent orientation, margins, columns, or headers/footers.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Track Changes', en: 'Track Changes'),
      definition: BilingualText(
        hi: 'सभी संपादनों (जोड़/हटाव/फॉर्मेटिंग) को चिह्नित करने वाली समीक्षा सुविधा।',
        en: 'A review mode that visually records insertions, deletions, and formatting edits for later approval.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Template (.dotx)', en: 'Template (.dotx)'),
      definition: BilingualText(
        hi: 'पूर्व-निर्धारित लेआउट और स्टाइल्स वाली मास्टर ब्लूप्रिंट फाइल।',
        en: 'A master blueprint file (.dotx) that launches a fresh .docx copy every time it is opened.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Macro (.docm)', en: 'Macro (.docm)'),
      definition: BilingualText(
        hi: 'दोहराए जाने वाले कार्यों को स्वचालित करने हेतु रिकॉर्ड किए गए VBA निर्देशों का समूह।',
        en: 'A recorded sequence of actions stored as VBA code to automate repetitive Word tasks.',
      ),
    ),
    TermDefinition(
      term: BilingualText(hi: 'Footnote व Endnote', en: 'Footnote & Endnote'),
      definition: BilingualText(
        hi: 'Footnote पृष्ठ के निचले हिस्से में और Endnote पूरे दस्तावेज़ के अंत में संदर्भ व्याख्या दिखाता है।',
        en: 'Footnotes appear at the bottom of the current page; Endnotes appear at the end of the document or section.',
      ),
    ),
  ],
  comparisonTables: [
    NoteTable(
      title: BilingualText(
        hi: 'Page Break बनाम Section Break',
        en: 'Page Break vs Section Break',
      ),
      headers: [
        BilingualText(hi: 'विशेषता', en: 'Feature'),
        BilingualText(hi: 'Page Break', en: 'Page Break'),
        BilingualText(hi: 'Section Break', en: 'Section Break'),
      ],
      rows: [
        [
          BilingualText(hi: 'अलग ओरिएंटेशन (Portrait/Landscape)', en: 'Mixed Orientation'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
        ],
        [
          BilingualText(hi: 'अलग Header / Footer', en: 'Independent Header/Footer'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'हाँ (Link to Previous बंद करें)', en: 'Yes (turn off Link to Previous)'),
        ],
        [
          BilingualText(hi: 'अलग पेज नंबरिंग शुरू करना', en: 'Restart Page Numbering'),
          BilingualText(hi: 'नहीं', en: 'No'),
          BilingualText(hi: 'हाँ', en: 'Yes'),
        ],
        [
          BilingualText(hi: 'शॉर्टकट / पथ', en: 'Shortcut / Location'),
          BilingualText(hi: 'Ctrl + Enter', en: 'Ctrl + Enter'),
          BilingualText(hi: 'Layout -> Breaks -> Section Breaks', en: 'Layout -> Breaks -> Section Breaks'),
        ],
      ],
    ),
    NoteTable(
      title: BilingualText(
        hi: 'MS Word फाइल एक्सटेंशन की तुलना',
        en: 'MS Word File Extensions Compared',
      ),
      headers: [
        BilingualText(hi: 'एक्सटेंशन', en: 'Extension'),
        BilingualText(hi: 'प्रकार', en: 'Type'),
        BilingualText(hi: 'मुख्य विशेषता', en: 'Key Feature'),
      ],
      rows: [
        [
          BilingualText(hi: '.docx', en: '.docx'),
          BilingualText(hi: 'मानक डॉक्यूमेंट', en: 'Standard Document'),
          BilingualText(hi: 'बिना मैक्रो वाला आधुनिक XML डॉक्यूमेंट', en: 'Modern XML file, macros disabled'),
        ],
        [
          BilingualText(hi: '.docm', en: '.docm'),
          BilingualText(hi: 'मैक्रो-सक्षम डॉक्यूमेंट', en: 'Macro-Enabled Document'),
          BilingualText(hi: 'सक्रिय VBA मैक्रो सुरक्षित रखता है', en: 'Stores runnable VBA macros'),
        ],
        [
          BilingualText(hi: '.dotx', en: '.dotx'),
          BilingualText(hi: 'टेम्पलेट', en: 'Template'),
          BilingualText(hi: 'हर बार नई .docx प्रति खोलता है', en: 'Blueprint spawning fresh .docx copies'),
        ],
        [
          BilingualText(hi: '.pdf', en: '.pdf'),
          BilingualText(hi: 'फिक्स्ड लेआउट', en: 'Fixed Layout Export'),
          BilingualText(hi: 'प्रिंट/शेयर हेतु अपरिवर्तनीय दृश्य', en: 'Preserves exact layout across devices'),
        ],
      ],
    ),
  ],
  diagrams: [
    NoteDiagram(
      title: BilingualText(
        hi: 'Mail Merge डेटा प्रवाह आरेख',
        en: 'Mail Merge Data Flow Diagram',
      ),
      ascii: '''+---------------------+     +----------------------+
|    Main Document    |     |     Data Source      |
|  (Letter Template   |  +  | (Excel / Access List |
|   + <<MergeField>>) |     |  Rows of Recipients) |
+----------+----------+     +----------+-----------+
           |                           |
           +------------+--------------+
                        v
            +-----------------------+
            |   Finish & Merge      |
            |  Individual Letters / |
            |   Labels / Emails     |
            +-----------------------+''',
      caption: BilingualText(
        hi: 'मुख्य टेम्पलेट और डेटा स्रोत मिलकर प्रत्येक प्राप्तकर्ता का व्यक्तिगत दस्तावेज़ बनाते हैं।',
        en: 'The template and recipient table combine to generate one tailored document per row.',
      ),
    ),
    NoteDiagram(
      title: BilingualText(
        hi: 'Section Break द्वारा मिश्रित पेज ओरिएंटेशन',
        en: 'Mixed Page Orientation Using Section Breaks',
      ),
      ascii: '''[Section 1: Portrait] --(Next Page Break)--> [Section 2: Landscape] --(Break)--> [Section 3: Portrait]
  Title & Text                                Wide Data Table                         Summary & Annex
  Header: "Chapter 1"                         Header: "Data Sheet"                    Header: "Appendix"''',
      caption: BilingualText(
        hi: 'एक ही Word फाइल में अलग-अलग सेक्शन में ओरिएंटेशन व हेडर स्वतंत्र रूप से तय किए जाते हैं।',
        en: 'Each section independently manages page orientation, margins, and headers/footers.',
      ),
    ),
  ],
  shortcuts: [
    'Ctrl + Shift + E : Toggle Track Changes ON/OFF',
    'Ctrl + Alt + 1 / 2 / 3 : Apply Heading 1 / 2 / 3 Style',
    'Ctrl + Enter : Insert Manual Page Break',
    'Ctrl + H : Open Find and Replace dialog',
    'Ctrl + Shift + N : Apply Normal style quickly',
    'Alt + Shift + D : Insert current Date field',
    'F9 : Update selected field (TOC, formula, or page number)',
  ],
  summaryPoints: [
    BilingualText(hi: 'Heading स्टाइल्स (1/2/3) से एकरूप फॉर्मेटिंग और स्वचालित Table of Contents संभव होता है।', en: 'Heading styles enforce consistent formatting and power automatic Tables of Contents.'),
    BilingualText(hi: 'Section Break और "Link to Previous" बंद करके एक ही फाइल में Portrait/Landscape व भिन्न Header बनाए जाते हैं।', en: 'Section Breaks plus turning off "Link to Previous" enable mixed orientations and independent headers.'),
    BilingualText(hi: 'Mail Merge मुख्य टेम्पलेट को Excel/Access सूची से जोड़कर सैकड़ों व्यक्तिगत पत्र कुछ मिनटों में बनाता है।', en: 'Mail Merge blends a master template with Excel/Access rows to generate personalized bulk documents.'),
    BilingualText(hi: 'Track Changes और Comments टीम समीक्षा व अनुबंध संपादन का मानक तरीका हैं।', en: 'Track Changes and Comments streamline collaborative editing and version review.'),
    BilingualText(hi: 'पुन: उपयोग हेतु `.dotx` टेम्पलेट, ऑटोमेशन हेतु `.docm` मैक्रो और सुरक्षित शेयरिंग हेतु PDF उपयोग करें।', en: 'Use `.dotx` for reusable templates, `.docm` for macros, and PDF for fixed-layout distribution.'),
    BilingualText(hi: 'Ctrl + H में `^p` व फॉर्मेट सर्च से बड़े डॉक्यूमेंट की सफाई अत्यंत तेज़ी से होती है।', en: 'Advanced Find & Replace with special tokens (`^p`, `^m`) cleans large manuscripts quickly.'),
  ],
  practicals: [
    PracticalTask(
      id: 'dca_3_p1',
      title: BilingualText(
        hi: 'प्रैक्टिकल 1: Excel सूची से Mail Merge द्वारा 5 एडमिट कार्ड बनाना',
        en: 'Practical 1: Generate 5 Personalized Admit Cards via Mail Merge',
      ),
      objective: BilingualText(
        hi: 'Excel डेटा स्रोत बनाकर उसे MS Word लेटर टेम्पलेट से जोड़ना और 5 छात्रों के व्यक्तिगत एडमिट कार्ड तैयार करना।',
        en: 'Link an Excel student roster to an MS Word template and produce 5 personalized admit cards using Mail Merge.',
      ),
      toolName: 'MS Word + MS Excel',
      duration: '35 min',
      steps: [
        BilingualText(hi: 'Excel में RollNo, Name, Course, ExamDate और Center कॉलम के साथ 5 छात्रों का डेटा भरें और `students.xlsx` सहेजें।', en: 'Create `students.xlsx` with columns RollNo, Name, Course, ExamDate, and Center for 5 students.'),
        BilingualText(hi: 'MS Word में संस्था का नाम व एडमिट कार्ड का लेआउट तैयार करें।', en: 'Design the admit card layout with institute header in MS Word.'),
        BilingualText(hi: 'Mailings -> Start Mail Merge -> Letters चुनें।', en: 'Open Mailings -> Start Mail Merge -> Letters.'),
        BilingualText(hi: 'Select Recipients -> Use an Existing List द्वारा `students.xlsx` जोड़ें।', en: 'Link `students.xlsx` using Select Recipients -> Use an Existing List.'),
        BilingualText(hi: 'सही स्थानों पर Insert Merge Field से पाँचों फ़ील्ड डालें और Preview Results से जाँचें।', en: 'Insert all five merge fields and inspect records via Preview Results.'),
        BilingualText(hi: 'Finish & Merge -> Edit Individual Documents -> All चुनकर 5-पृष्ठ का अंतिम डॉक्यूमेंट सहेजें।', en: 'Run Finish & Merge -> Edit Individual Documents -> All to save the 5-page output.'),
      ],
      expectedOutput: BilingualText(
        hi: 'एक नई Word फाइल में 5 अलग-अलग पृष्ठ तैयार होते हैं, प्रत्येक पर संबंधित छात्र का सटीक विवरण छपा होता है।',
        en: 'A merged document containing 5 individual pages, each accurately populated with one student\'s details.',
      ),
    ),
    PracticalTask(
      id: 'dca_3_p2',
      title: BilingualText(
        hi: 'प्रैक्टिकल 2: Heading Styles, स्वचालित TOC और मिश्रित ओरिएंटेशन रिपोर्ट',
        en: 'Practical 2: Auto Table of Contents & Mixed-Orientation Report',
      ),
      objective: BilingualText(
        hi: 'एक लघु प्रोजेक्ट रिपोर्ट बनाना जिसमें पहले पृष्ठ पर स्वचालित TOC हो और तीसरे पृष्ठ पर Section Break द्वारा Landscape टेबल हो।',
        en: 'Build a multi-page report featuring an automatic TOC on page 1 and a Landscape table page created via Section Breaks.',
      ),
      toolName: 'MS Word',
      duration: '30 min',
      steps: [
        BilingualText(hi: 'पृष्ठ 1 खाली छोड़ें और पृष्ठ 2 पर Heading 1 व Heading 2 स्टाइल्स से "Introduction" और "Objectives" लिखें।', en: 'Leave page 1 blank; on page 2 add headings styled with Heading 1 and Heading 2.'),
        BilingualText(hi: 'पृष्ठ 2 के अंत में Layout -> Breaks -> Section Breaks -> Next Page डालें।', en: 'Insert Layout -> Breaks -> Section Breaks -> Next Page at the end of page 2.'),
        BilingualText(hi: 'पृष्ठ 3 पर जाकर Orientation को Landscape करें और एक 6-कॉलम डेटा टेबल बनाएँ।', en: 'Set page 3 Orientation to Landscape and insert a 6-column table.'),
        BilingualText(hi: 'पृष्ठ 3 के हेडर में "Link to Previous" बंद कर हेडर टेक्स्ट "Annexure Table" लिखें।', en: 'Turn off "Link to Previous" in page 3\'s header and label it "Annexure Table".'),
        BilingualText(hi: 'पृष्ठ 1 पर जाकर References -> Table of Contents -> Automatic Table 1 डालें।', en: 'On page 1, insert References -> Table of Contents -> Automatic Table 1.'),
      ],
      expectedOutput: BilingualText(
        hi: 'क्लिक करने योग्य स्वचालित TOC और स्वतंत्र हेडर के साथ सही Portrait/Landscape लेआउट।',
        en: 'A clickable automatic TOC paired with mixed Portrait/Landscape sections and independent headers.',
      ),
    ),
  ],
  practicalQuestions: [
    PracticalQuestion(
      question: BilingualText(hi: 'यदि आपने Section 2 में नया Header बदला और Section 1 का Header भी बदल गया, तो आपसे कौन-सा चरण छूटा?', en: 'If changing the header in Section 2 also changed Section 1\'s header, which setting did you miss?'),
      answer: BilingualText(hi: 'Section 2 के Header में जाकर Header & Footer Tools के अंतर्गत "Link to Previous" विकल्प को बंद करना छूटा था।', en: 'You forgot to turn off "Link to Previous" in Section 2\'s header before editing it.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'पूरे डॉक्यूमेंट में एक साथ अनावश्यक दोहरी खाली लाइनें (double blank lines) कैसे हटाएँ?', en: 'How do you remove all accidental double blank lines in one step?'),
      answer: BilingualText(hi: 'Ctrl + H दबाकर Find What में `^p^p` और Replace With में `^p` लिखकर Replace All दबाएँ (आवश्यक हो तो दोहराएँ)।', en: 'Press Ctrl + H, enter `^p^p` in Find what and `^p` in Replace with, and click Replace All.'),
      marks: 3,
    ),
    PracticalQuestion(
      question: BilingualText(hi: 'Mail Merge में नया छात्र जोड़ने के बाद TOC या डॉक्यूमेंट में बदलाव न दिखने पर क्या करना चाहिए?', en: 'After adding a heading or updating TOC source pages, why might old page numbers still show?'),
      answer: BilingualText(hi: 'क्योंकि TOC एक फील्ड है जिसे ताज़ा करना पड़ता है। उस पर क्लिक कर Update Table -> Update entire table चुनें या F9 दबाएँ।', en: 'Because the TOC is a dynamic field; click it and choose Update Table -> Update entire table (or press F9).'),
      marks: 3,
    ),
  ],
  questions: [
    ExamQuestion(
      id: 'dca_3_q1', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'स्वचालित Table of Contents (TOC) बनाने के लिए सबसे पहले क्या उपयोग करना आवश्यक है?', en: 'What must be applied before generating an automatic Table of Contents?'),
      options: [
        BilingualText(hi: 'केवल Bold और बड़ा फॉन्ट', en: 'Manual bold and larger font'),
        BilingualText(hi: 'Heading 1/2/3 स्टाइल्स', en: 'Heading 1/2/3 styles'),
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
        BilingualText(hi: 'Watermark', en: 'Watermark'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'TOC टूल केवल Heading स्टाइल्स को पहचानकर स्वचालित सूची बनाता है।', en: 'Word\'s TOC generator reads built-in Heading styles.'),
    ),
    ExamQuestion(
      id: 'dca_3_q2', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'एक ही MS Word फाइल में Portrait और Landscape पेज रखने के लिए किसका उपयोग होता है?', en: 'Which feature allows mixing Portrait and Landscape pages in one Word file?'),
      options: [
        BilingualText(hi: 'Page Break', en: 'Page Break'),
        BilingualText(hi: 'Section Break', en: 'Section Break'),
        BilingualText(hi: 'Line Break', en: 'Line Break'),
        BilingualText(hi: 'Tab Stop', en: 'Tab Stop'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Section Break स्वतंत्र पेज ओरिएंटेशन व मार्जिन की अनुमति देता है।', en: 'Section Breaks isolate page setup per section.'),
    ),
    ExamQuestion(
      id: 'dca_3_q3', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Mail Merge किस टैब में उपलब्ध होता है?', en: 'Under which Ribbon tab is Mail Merge located?'),
      options: [
        BilingualText(hi: 'Insert', en: 'Insert'),
        BilingualText(hi: 'Review', en: 'Review'),
        BilingualText(hi: 'Mailings', en: 'Mailings'),
        BilingualText(hi: 'Design', en: 'Design'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'Mailings टैब में Start Mail Merge, Recipients और Finish & Merge होते हैं।', en: 'All Mail Merge tools reside under the Mailings tab.'),
    ),
    ExamQuestion(
      id: 'dca_3_q4', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Track Changes चालू/बंद करने की शॉर्टकट कुंजी क्या है?', en: 'What is the shortcut key to toggle Track Changes?'),
      options: [
        BilingualText(hi: 'Ctrl + Shift + E', en: 'Ctrl + Shift + E'),
        BilingualText(hi: 'Ctrl + Shift + C', en: 'Ctrl + Shift + C'),
        BilingualText(hi: 'Ctrl + T', en: 'Ctrl + T'),
        BilingualText(hi: 'Alt + M', en: 'Alt + M'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Ctrl + Shift + E Track Changes को तुरंत ऑन/ऑफ करता है।', en: 'Ctrl + Shift + E toggles Track Changes mode.'),
    ),
    ExamQuestion(
      id: 'dca_3_q5', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'MS Word टेम्पलेट फाइल का मानक एक्सटेंशन क्या है?', en: 'What is the standard file extension of a modern MS Word template?'),
      options: [
        BilingualText(hi: '.docx', en: '.docx'),
        BilingualText(hi: '.dotx', en: '.dotx'),
        BilingualText(hi: '.docm', en: '.docm'),
        BilingualText(hi: '.xlsx', en: '.xlsx'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`.dotx` Word टेम्पलेट का आधुनिक XML एक्सटेंशन है।', en: '`.dotx` represents a standard Word template file.'),
    ),
    ExamQuestion(
      id: 'dca_3_q6', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'मैक्रो युक्त MS Word डॉक्यूमेंट को किस एक्सटेंशन में सहेजना पड़ता है?', en: 'Which extension is required to save an MS Word document containing macros?'),
      options: [
        BilingualText(hi: '.docx', en: '.docx'),
        BilingualText(hi: '.docm', en: '.docm'),
        BilingualText(hi: '.dotx', en: '.dotx'),
        BilingualText(hi: '.txt', en: '.txt'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`.docm` में अंतिम "m" Macro-Enabled दर्शाता है।', en: 'The "m" in `.docm` denotes Macro-Enabled.'),
    ),
    ExamQuestion(
      id: 'dca_3_q7', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'नए सेक्शन में अलग Header रखने के लिए कौन-सा विकल्प बंद करना पड़ता है?', en: 'Which option must be turned off to give a new section an independent header?'),
      options: [
        BilingualText(hi: 'Mirror Margins', en: 'Mirror Margins'),
        BilingualText(hi: 'Link to Previous', en: 'Link to Previous'),
        BilingualText(hi: 'Track Changes', en: 'Track Changes'),
        BilingualText(hi: 'Wrap Text', en: 'Wrap Text'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '"Link to Previous" बंद किए बिना हेडर पिछले सेक्शन से जुड़ा रहता है।', en: 'Disabling "Link to Previous" unlinks headers from the prior section.'),
    ),
    ExamQuestion(
      id: 'dca_3_q8', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Endnote कहाँ प्रदर्शित होता है?', en: 'Where does an Endnote appear by default?'),
      options: [
        BilingualText(hi: 'हर पृष्ठ के शीर्ष पर', en: 'Top of each page'),
        BilingualText(hi: 'वर्तमान पृष्ठ के निचले भाग में', en: 'Bottom of the current page'),
        BilingualText(hi: 'पूरे डॉक्यूमेंट या सेक्शन के अंत में', en: 'End of the document or section'),
        BilingualText(hi: 'मार्जिन कमेंट बॉक्स में', en: 'Inside a margin comment box'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'Footnote पृष्ठ के नीचे और Endnote दस्तावेज़/सेक्शन के अंत में दिखता है।', en: 'Endnotes collect at the end of the document or section.'),
    ),
    ExamQuestion(
      id: 'dca_3_q9', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Find & Replace में पैराग्राफ मार्क (Enter) के लिए कौन-सा विशेष कोड प्रयुक्त होता है?', en: 'Which special code represents a paragraph mark in Word\'s Find & Replace?'),
      options: [
        BilingualText(hi: '^t', en: '^t'),
        BilingualText(hi: '^p', en: '^p'),
        BilingualText(hi: '^m', en: '^m'),
        BilingualText(hi: '^l', en: '^l'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: '`^p` पैराग्राफ मार्क, `^t` टैब और `^m` मैनुअल पेज ब्रेक दर्शाता है।', en: '`^p` stands for paragraph mark, `^t` for tab, and `^m` for page break.'),
    ),
    ExamQuestion(
      id: 'dca_3_q10', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Mail Merge में प्राप्तकर्ताओं की सूची क्या कहलाती है?', en: 'What is the recipient list called in Mail Merge?'),
      options: [
        BilingualText(hi: 'Main Document', en: 'Main Document'),
        BilingualText(hi: 'Data Source', en: 'Data Source'),
        BilingualText(hi: 'Style Sheet', en: 'Style Sheet'),
        BilingualText(hi: 'Watermark', en: 'Watermark'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Excel/Access/CSV फाइल जो नाम, पता आदि रखती है, Data Source कहलाती है।', en: 'The structured file containing recipient records is the Data Source.'),
    ),
    ExamQuestion(
      id: 'dca_3_q11', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Word में रिकॉर्ड किया गया Macro किस प्रोग्रामिंग भाषा में सेव होता है?', en: 'In which language are recorded MS Word macros stored?'),
      options: [
        BilingualText(hi: 'Python', en: 'Python'),
        BilingualText(hi: 'VBA (Visual Basic for Applications)', en: 'VBA (Visual Basic for Applications)'),
        BilingualText(hi: 'HTML', en: 'HTML'),
        BilingualText(hi: 'SQL', en: 'SQL'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'MS Office के सभी मैक्रो VBA कोड के रूप में सहेजे जाते हैं।', en: 'Office macros record and store instructions in VBA.'),
    ),
    ExamQuestion(
      id: 'dca_3_q12', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'पृष्ठ के पीछे हल्के अक्षरों में "CONFIDENTIAL" छापने वाली सुविधा क्या कहलाती है?', en: 'What feature prints faint background text like "CONFIDENTIAL" behind page text?'),
      options: [
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
        BilingualText(hi: 'Watermark', en: 'Watermark'),
        BilingualText(hi: 'Footnote', en: 'Footnote'),
        BilingualText(hi: 'Caption', en: 'Caption'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Design -> Watermark से टेक्स्ट या लोगो वॉटरमार्क लगाया जाता है।', en: 'Watermarks appear behind text and are configured from the Design tab.'),
    ),
    ExamQuestion(
      id: 'dca_3_q13', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Heading 1 स्टाइल लागू करने की शॉर्टकट कुंजी क्या है?', en: 'Which shortcut applies the Heading 1 style?'),
      options: [
        BilingualText(hi: 'Ctrl + 1', en: 'Ctrl + 1'),
        BilingualText(hi: 'Ctrl + Alt + 1', en: 'Ctrl + Alt + 1'),
        BilingualText(hi: 'Alt + H', en: 'Alt + H'),
        BilingualText(hi: 'Shift + F1', en: 'Shift + F1'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Ctrl + Alt + 1/2/3 क्रमशः Heading 1, 2 और 3 लगाते हैं।', en: 'Ctrl + Alt + 1/2/3 apply Headings 1, 2, and 3.'),
    ),
    ExamQuestion(
      id: 'dca_3_q14', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'TOC या अन्य फील्ड को अपडेट करने हेतु कौन-सी फंक्शन कुंजी प्रयोग होती है?', en: 'Which function key refreshes selected dynamic fields like a TOC?'),
      options: [
        BilingualText(hi: 'F1', en: 'F1'),
        BilingualText(hi: 'F5', en: 'F5'),
        BilingualText(hi: 'F9', en: 'F9'),
        BilingualText(hi: 'F12', en: 'F12'),
      ],
      correctOptionIndex: 2,
      explanation: BilingualText(hi: 'F9 फील्ड को पुनः गणना/अपडेट करता है।', en: 'Pressing F9 updates selected Word fields.'),
    ),
    ExamQuestion(
      id: 'dca_3_q15', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Review टैब का Compare Documents टूल क्या करता है?', en: 'What does the Compare Documents tool under Review do?'),
      options: [
        BilingualText(hi: 'फॉन्ट साइज मिलाता है', en: 'Matches font sizes'),
        BilingualText(hi: 'एक ही फाइल के दो संस्करणों के अंतर दिखाता है', en: 'Highlights differences between two versions of a document'),
        BilingualText(hi: 'PDF में बदलता है', en: 'Exports to PDF'),
        BilingualText(hi: 'टेबल जोड़ता है', en: 'Merges tables'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Compare दो ड्राफ्ट्स के बीच हर बदलाव को Track Changes रूप में दिखाता है।', en: 'Compare generates a marked-up comparison highlighting every edit.'),
    ),
    ExamQuestion(
      id: 'dca_3_q16', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'पैराग्राफ का पहला अक्षर बड़ा व सजावटी बनाने की सुविधा है:', en: 'The feature that enlarges the opening letter of a paragraph across multiple lines is:'),
      options: [
        BilingualText(hi: 'Drop Cap', en: 'Drop Cap'),
        BilingualText(hi: 'WordArt', en: 'WordArt'),
        BilingualText(hi: 'Small Caps', en: 'Small Caps'),
        BilingualText(hi: 'Superscript', en: 'Superscript'),
      ],
      correctOptionIndex: 0,
      explanation: BilingualText(hi: 'Drop Cap मैगज़ीन व अखबार शैली का सजावटी पहला अक्षर बनाता है।', en: 'Drop Cap creates decorative opening letters.'),
    ),
    ExamQuestion(
      id: 'dca_3_q17', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'निम्न में से कौन-सा Section Break का प्रकार नहीं है?', en: 'Which of the following is NOT a valid Section Break type?'),
      options: [
        BilingualText(hi: 'Next Page', en: 'Next Page'),
        BilingualText(hi: 'Continuous', en: 'Continuous'),
        BilingualText(hi: 'Odd Page', en: 'Odd Page'),
        BilingualText(hi: 'Diagonal Page', en: 'Diagonal Page'),
      ],
      correctOptionIndex: 3,
      explanation: BilingualText(hi: 'चार ही प्रकार होते हैं: Next Page, Continuous, Even Page और Odd Page।', en: 'Valid types are Next Page, Continuous, Even Page, and Odd Page.'),
    ),
    ExamQuestion(
      id: 'dca_3_q18', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Word टेबल में ऊपर की सभी संख्याओं को जोड़ने का सही सूत्र क्या है?', en: 'Which formula sums all numbers above a cell inside a Word table?'),
      options: [
        BilingualText(hi: '=ADD(TOP)', en: '=ADD(TOP)'),
        BilingualText(hi: '=SUM(ABOVE)', en: '=SUM(ABOVE)'),
        BilingualText(hi: '=TOTAL(UP)', en: '=TOTAL(UP)'),
        BilingualText(hi: '=PLUS(ALL)', en: '=PLUS(ALL)'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'Word टेबल फॉर्मूला `=SUM(ABOVE)` ऊपर के लगातार अंक जोड़ता है।', en: '`=SUM(ABOVE)` totals contiguous numeric cells directly above.'),
    ),
    ExamQuestion(
      id: 'dca_3_q19', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'Mail Merge में `<<Name>>` किस प्रकार का तत्व है?', en: 'What is `<<Name>>` inside a Mail Merge letter template?'),
      options: [
        BilingualText(hi: 'Bookmark', en: 'Bookmark'),
        BilingualText(hi: 'Merge Field', en: 'Merge Field'),
        BilingualText(hi: 'Macro Call', en: 'Macro Call'),
        BilingualText(hi: 'Comment', en: 'Comment'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'डबल एंगल ब्रैकेट वाले टैग Merge Fields होते हैं जो डेटा स्रोत से मान लाते हैं।', en: 'Double-chevron tags denote Merge Fields populated from the data source.'),
    ),
    ExamQuestion(
      id: 'dca_3_q20', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.mcq,
      prompt: BilingualText(hi: 'सभी डिवाइस पर बिना लेआउट बिगड़े रिपोर्ट शेयर करने हेतु सर्वोत्तम फॉर्मेट है:', en: 'Which export format preserves exact pagination and fonts across devices?'),
      options: [
        BilingualText(hi: '.txt', en: '.txt'),
        BilingualText(hi: '.pdf', en: '.pdf'),
        BilingualText(hi: '.rtf', en: '.rtf'),
        BilingualText(hi: '.csv', en: '.csv'),
      ],
      correctOptionIndex: 1,
      explanation: BilingualText(hi: 'PDF (Portable Document Format) मूल लेआउट को सुरक्षित रखता है।', en: 'PDF locks layout, fonts, and page breaks reliably.'),
    ),
    // Fill in the Blanks (10)
    ExamQuestion(id: 'dca_3_fb1', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Word में मैनुअल Page Break डालने की शॉर्टकट कुंजी Ctrl + ______ है।', en: 'The shortcut to insert a manual Page Break is Ctrl + ______.',), acceptedAnswers: ['enter', 'return'], explanation: BilingualText(hi: 'Ctrl + Enter से कर्सर नए पृष्ठ पर चला जाता है।', en: 'Ctrl + Enter inserts a hard page break.')),
    ExamQuestion(id: 'dca_3_fb2', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'वर्तमान पृष्ठ के निचले हिस्से में दिखाई देने वाली संदर्भ टिप्पणी ______ कहलाती है।', en: 'A reference note appearing at the bottom of the current page is called a ______.',), acceptedAnswers: ['footnote'], explanation: BilingualText(hi: 'Footnote उसी पृष्ठ के नीचे दिखता है।', en: 'Footnotes appear at the foot of the page.')),
    ExamQuestion(id: 'dca_3_fb3', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Mail Merge में `<<City>>` जैसे टैग को ______ फील्ड कहते हैं।', en: 'Tags like `<<City>>` in Mail Merge are called ______ fields.',), acceptedAnswers: ['merge'], explanation: BilingualText(hi: 'ये Data Source कॉलम से जुड़ते हैं।', en: 'Merge fields pull values from recipient columns.')),
    ExamQuestion(id: 'dca_3_fb4', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'डॉक्यूमेंट के किनारे पर बिना मूल टेक्स्ट बदले सुझाव जोड़ने हेतु ______ का उपयोग होता है।', en: 'To add review feedback in the margin without editing body text, use ______.',), acceptedAnswers: ['comments', 'comment'], explanation: BilingualText(hi: 'Review -> New Comment से टिप्पणी जोड़ी जाती है।', en: 'Comments attach side notes cleanly.')),
    ExamQuestion(id: 'dca_3_fb5', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Word टेम्पलेट फाइल का एक्सटेंशन ______ होता है।', en: 'The file extension of a modern Word template is ______.',), acceptedAnswers: ['.dotx', 'dotx'], explanation: BilingualText(hi: '`.dotx` से हर बार नई `.docx` कॉपी खुलती है।', en: '`.dotx` is the XML Word template format.')),
    ExamQuestion(id: 'dca_3_fb6', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Find & Replace में टैब कैरेक्टर खोजने हेतु ______ कोड उपयोग होता है।', en: 'In Word\'s Find & Replace, the special token for a tab character is ______.',), acceptedAnswers: ['^t'], explanation: BilingualText(hi: '`^t` टैब और `^p` पैराग्राफ मार्क के लिए है।', en: '`^t` matches tab characters.')),
    ExamQuestion(id: 'dca_3_fb7', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'चित्र या तालिका को स्वचालित संख्या देने हेतु References टैब का Insert ______ टूल प्रयुक्त होता है।', en: 'To auto-number figures and tables, use Insert ______ on the References tab.',), acceptedAnswers: ['caption'], explanation: BilingualText(hi: 'Insert Caption से Table of Figures बनाना आसान होता है।', en: 'Captions enable automatic Tables of Figures.')),
    ExamQuestion(id: 'dca_3_fb8', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'TOC का पूर्ण रूप Table of ______ है।', en: 'TOC stands for Table of ______.',), acceptedAnswers: ['contents'], explanation: BilingualText(hi: 'Table of Contents डॉक्यूमेंट का मानचित्र प्रदान करता है।', en: 'Table of Contents lists headings and page numbers.')),
    ExamQuestion(id: 'dca_3_fb9', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Normal स्टाइल तुरंत लगाने की शॉर्टकट कुंजी Ctrl + Shift + ______ है।', en: 'The shortcut to apply the Normal style is Ctrl + Shift + ______.',), acceptedAnswers: ['n'], explanation: BilingualText(hi: 'Ctrl + Shift + N पैराग्राफ को Normal स्टाइल देता है।', en: 'Ctrl + Shift + N reverts text to Normal style.')),
    ExamQuestion(id: 'dca_3_fb10', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.fillBlank, prompt: BilingualText(hi: 'Continuous ______ Break एक ही पृष्ठ पर अलग-अलग कॉलम संख्या रखने देता है।', en: 'A Continuous ______ Break allows changing column counts on the same page.',), acceptedAnswers: ['section'], explanation: BilingualText(hi: 'Continuous Section Break बिना नया पृष्ठ शुरू किए नया सेक्शन बनाता है।', en: 'Continuous Section Breaks switch layout mid-page.')),
    // True / False (10)
    ExamQuestion(id: 'dca_3_tf1', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'एक ही `.dotx` टेम्पलेट को बार-बार खोलने से मूल टेम्पलेट ओवरराइट हो जाता है।', en: 'Opening a `.dotx` template repeatedly overwrites the original template file.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, यह हर बार नई अनाम `.docx` कॉपी बनाता है।', en: 'False. Double-clicking `.dotx` opens a fresh `.docx` copy.')),
    ExamQuestion(id: 'dca_3_tf2', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Page Break के बाद आप अलग Header सेट कर सकते हैं।', en: 'You can set a different header immediately after a simple Page Break.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, स्वतंत्र हेडर के लिए Section Break और "Link to Previous" बंद करना जरूरी है।', en: 'False. Independent headers require a Section Break.')),
    ExamQuestion(id: 'dca_3_tf3', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Track Changes में बदलाव तब तक स्थायी नहीं होते जब तक उन्हें Accept न किया जाए।', en: 'Edits made under Track Changes remain marked until accepted or rejected.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, समीक्षक प्रत्येक बदलाव को स्वीकार या अस्वीकार कर सकता है।', en: 'True. Reviewers retain full control over finalizing tracked edits.')),
    ExamQuestion(id: 'dca_3_tf4', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Excel शीट को Mail Merge के Data Source के रूप में उपयोग किया जा सकता है।', en: 'An Excel workbook can serve as the Data Source for Word Mail Merge.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, Excel सर्वाधिक प्रचलित Data Source है।', en: 'True. Excel spreadsheets are the most common Mail Merge source.')),
    ExamQuestion(id: 'dca_3_tf5', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Word `.docx` फाइलें सक्रिय VBA मैक्रो संग्रहीत करती हैं।', en: 'Standard `.docx` files store runnable VBA macros.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, सक्रिय मैक्रो के लिए `.docm` आवश्यक है।', en: 'False. Only `.docm` files retain runnable macros.')),
    ExamQuestion(id: 'dca_3_tf6', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Heading 1 स्टाइल को Modify करने पर पूरे डॉक्यूमेंट के सभी Heading 1 शीर्षक बदल जाते हैं।', en: 'Modifying the Heading 1 style updates every Heading 1 paragraph throughout the document.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, यही स्टाइल्स की सबसे बड़ी ताकत है।', en: 'True. Style updates cascade automatically.')),
    ExamQuestion(id: 'dca_3_tf7', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Restrict Editing से आप किसी फाइल को केवल "Read/Comment Only" बना सकते हैं।', en: 'Restrict Editing can lock a document to allow comments only.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, पासवर्ड सहित संपादन सीमा लगाई जा सकती है।', en: 'True. Reviewers can be restricted solely to adding comments.')),
    ExamQuestion(id: 'dca_3_tf8', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Word में Tables के भीतर `=SUM(ABOVE)` जैसी गणना नहीं की जा सकती।', en: 'MS Word tables cannot perform formulas like `=SUM(ABOVE)`.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, Table Layout -> Formula से सरल गणनाएँ संभव हैं।', en: 'False. Word tables support basic formula calculations.')),
    ExamQuestion(id: 'dca_3_tf9', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'अज्ञात ईमेल से आई `.docm` फाइल के मैक्रो तुरंत Enable कर देने चाहिए।', en: 'Macros inside `.docm` files from unknown senders should always be enabled immediately.'), options: trueFalseOptions, correctOptionIndex: 1, explanation: BilingualText(hi: 'गलत, इससे मैक्रो वायरस/मैलवेयर कंप्यूटर को संक्रमित कर सकता है।', en: 'False. Untrusted macros pose a severe malware risk.')),
    ExamQuestion(id: 'dca_3_tf10', courseId: 'dca', chapterId: 'dca_3', type: QuestionType.trueFalse, prompt: BilingualText(hi: 'Cross-reference किसी Figure या Heading से डायनेमिक आंतरिक लिंक बनाता है।', en: 'Cross-references create dynamic internal links to captions or headings.'), options: trueFalseOptions, correctOptionIndex: 0, explanation: BilingualText(hi: 'सही, पेज बदलने पर इसे Update Field से ताज़ा किया जा सकता है।', en: 'True. Cross-references update automatically when refreshed.')),
  ],
  shortQuestions: [
    ShortQuestion(question: BilingualText(hi: 'Styles उपयोग करने के दो मुख्य लाभ बताइए।', en: 'State two key benefits of using Styles in MS Word.'), answer: BilingualText(hi: '1. एक क्लिक में संपूर्ण दस्तावेज़ में एकरूप फॉर्मेटिंग व आसान संशोधन, 2. स्वचालित Table of Contents और Navigation Pane का निर्माण।', en: '1. Consistent formatting and global one-step updates, 2. enables automatic Table of Contents and Navigation Pane.')),
    ShortQuestion(question: BilingualText(hi: 'Mail Merge के तीन मुख्य घटकों के नाम लिखिए।', en: 'Name the three core components of Mail Merge.'), answer: BilingualText(hi: '1. Main Document (मुख्य टेम्पलेट), 2. Data Source (प्राप्तकर्ताओं की सूची) और 3. Merge Fields (`<<Name>>` जैसे टैग) जिनसे दोनों जुड़ते हैं।', en: '1. Main Document (shared template), 2. Data Source (recipient table), and 3. Merge Fields linking both.')),
    ShortQuestion(question: BilingualText(hi: 'Footnote और Endnote में क्या अंतर है?', en: 'Differentiate between Footnote and Endnote.'), answer: BilingualText(hi: 'Footnote वर्तमान पृष्ठ के निचले भाग में दिखता है, जबकि Endnote पूरे दस्तावेज़ या सेक्शन के अंत में एक साथ प्रदर्शित होता है।', en: 'Footnotes appear at the bottom of the current page; Endnotes appear together at the end of the document or section.')),
    ShortQuestion(question: BilingualText(hi: 'Page Break और Section Break का अंतर स्पष्ट करें।', en: 'Clarify the difference between a Page Break and a Section Break.'), answer: BilingualText(hi: 'Page Break केवल सामग्री अगले पृष्ठ पर ले जाता है। Section Break स्वतंत्र लेआउट खंड बनाता है जिससे अलग ओरिएंटेशन, मार्जिन, कॉलम या हेडर संभव होते हैं।', en: 'Page Break moves content to the next page only. Section Break creates an independent layout segment supporting unique orientation, margins, columns, or headers.')),
    ShortQuestion(question: BilingualText(hi: 'Track Changes कब उपयोग किया जाता है?', en: 'When should Track Changes be enabled?'), answer: BilingualText(hi: 'जब दो या अधिक लोग किसी रिपोर्ट, थीसिस या अनुबंध की समीक्षा कर रहे हों, ताकि हर जोड़ा/हटाया गया टेक्स्ट सुरक्षित दिखे और Accept/Reject किया जा सके।', en: 'During collaborative review of reports, theses, or contracts so every insertion and deletion is logged for approval.')),
    ShortQuestion(question: BilingualText(hi: '`.docx`, `.docm` और `.dotx` में अंतर बताइए।', en: 'Distinguish between `.docx`, `.docm`, and `.dotx`.'), answer: BilingualText(hi: '`.docx` मानक डॉक्यूमेंट, `.docm` सक्रिय VBA मैक्रो सहित डॉक्यूमेंट और `.dotx` पुन: प्रयोज्य ब्लूप्रिंट टेम्पलेट फाइल है।', en: '`.docx` is a standard document, `.docm` is macro-enabled, and `.dotx` is a reusable template.')),
    ShortQuestion(question: BilingualText(hi: 'MS Word Macro से क्या लाभ और क्या जोखिम है?', en: 'What is one benefit and one risk of MS Word Macros?'), answer: BilingualText(hi: 'लाभ: दोहराए जाने वाले जटिल फॉर्मेटिंग कार्य एक क्लिक में स्वतः पूरे होते हैं। जोखिम: अज्ञात `.docm` फाइलों से मैक्रो मैलवेयर फैल सकता है।', en: 'Benefit: automates repetitive formatting in one click. Risk: untrusted `.docm` files may carry macro malware.')),
    ShortQuestion(question: BilingualText(hi: 'Watermark और Header में अंतर लिखिए।', en: 'What is the difference between a Watermark and a Header?'), answer: BilingualText(hi: 'Header पृष्ठ के ऊपरी मार्जिन में शीर्षक/लोगो दिखाता है। Watermark पृष्ठ के केंद्र में हल्के पारदर्शी टेक्स्ट/छवि के रूप में मूल टेक्स्ट के पीछे छपता है।', en: 'A Header sits in the top margin; a Watermark sits faintly behind the main body text across the page.')),
    ShortQuestion(question: BilingualText(hi: 'Find & Replace में `^p` और `^m` क्या दर्शाते हैं?', en: 'What do `^p` and `^m` represent in Word Find & Replace?'), answer: BilingualText(hi: '`^p` पैराग्राफ मार्क (Enter कुंजी) और `^m` मैनुअल पेज ब्रेक दर्शाता है, जिनसे डॉक्यूमेंट की संरचना सफाई तेज़ होती है।', en: '`^p` represents a paragraph mark and `^m` represents a manual page break for structural cleanup.')),
    ShortQuestion(question: BilingualText(hi: 'Update Table में दोनों विकल्प क्या करते हैं?', en: 'What are the two options when updating a Word Table of Contents?'), answer: BilingualText(hi: '"Update page numbers only" केवल पृष्ठ संख्याएँ बदलता है, जबकि "Update entire table" नए जोड़े/बदले गए शीर्षक और पृष्ठ संख्याएँ दोनों अपडेट करता है।', en: '"Update page numbers only" refreshes numbers; "Update entire table" refreshes both heading text and page numbers.')),
  ],
  longQuestions: [
    LongQuestion(
      question: BilingualText(hi: 'Mail Merge क्या है? किसी Excel सूची से 100 निमंत्रण पत्र तैयार करने की संपूर्ण चरणबद्ध प्रक्रिया लिखिए।', en: 'What is Mail Merge? Describe the complete step-by-step process to generate 100 personalized invitation letters from an Excel list.'),
      outlineAnswer: BilingualText(
        hi: '1. परिचय: एक सामान्य टेम्पलेट व संरचित डेटा स्रोत से व्यक्तिगत बल्क डॉक्यूमेंट बनाना।\n2. डेटा तैयारी: Excel में स्पष्ट कॉलम शीर्षक (Name, Address, City, EventDate) सहित 100 पंक्तियाँ बनाकर सहेजें।\n3. टेम्पलेट चयन: Word -> Mailings -> Start Mail Merge -> Letters चुनें और मुख्य पत्र लिखें।\n4. डेटा जोड़ना: Select Recipients -> Use an Existing List द्वारा Excel शीट चुनें (आवश्यक हो तो Edit Recipient List से फ़िल्टर करें)।\n5. फ़ील्ड व नियम: Insert Merge Field से `<<Name>>`, `<<Address>>` जोड़ें।\n6. जाँच व आउटपुट: Preview Results से कुछ रिकॉर्ड सत्यापित करें -> Finish & Merge -> Print Documents या Edit Individual Documents चुनें।',
        en: '1. Concept: merges one shared template with a structured recipient table to automate bulk personalized letters.\n2. Data Prep: create an Excel sheet with clean headers (Name, Address, City, EventDate) and 100 rows.\n3. Main Document: open Word -> Mailings -> Start Mail Merge -> Letters and draft the invitation.\n4. Link Data: Select Recipients -> Use an Existing List and pick the Excel sheet (filter if needed via Edit Recipient List).\n5. Insert Fields: place `<<Name>>`, `<<Address>>`, etc. using Insert Merge Field.\n6. Preview & Finish: verify several records in Preview Results -> Finish & Merge -> Print Documents or Edit Individual Documents.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'MS Word में लंबी रिपोर्ट तैयार करने हेतु Styles, स्वचालित Table of Contents, Captions और Cross-References का समन्वय कैसे किया जाता है?', en: 'Explain how Styles, automatic Table of Contents, Captions, and Cross-References work together in a long report.'),
      outlineAnswer: BilingualText(
        hi: '1. Styles: अध्याय शीर्षकों को Heading 1 व उप-शीर्षकों को Heading 2/3 लागू करें—एकरूप डिज़ाइन व Navigation Pane।\n2. Automatic TOC: References -> Table of Contents -> Automatic Table 1 द्वारा क्लिक करने योग्य विषय-सूची।\n3. Captions: हर चित्र व तालिका पर References -> Insert Caption से स्वचालित नंबरिंग (Figure 1, Table 1) और Table of Figures।\n4. Cross-References: मुख्य टेक्स्ट में "See Figure 2" जैसे लाइव संदर्भ जोड़ना।\n5. अद्यतन: अंतिम बदलाव के बाद Ctrl+A फिर F9 दबाकर सभी TOC, कैप्शन और क्रॉस-रेफरेंस एक साथ अपडेट करना।',
        en: '1. Styles: apply Heading 1/2/3 consistently to unlock uniform design and the Navigation Pane.\n2. Automatic TOC: insert References -> Table of Contents -> Automatic Table 1.\n3. Captions: tag figures and tables via References -> Insert Caption and generate a Table of Figures.\n4. Cross-References: link narrative text dynamically ("See Figure 2").\n5. Refresh: press Ctrl+A then F9 before exporting to PDF so every TOC entry and reference is accurate.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Section Breaks के चारों प्रकार बताते हुए समझाएँ कि एक ही रिपोर्ट में अलग-अलग पेज ओरिएंटेशन व हेडर कैसे रखे जाते हैं।', en: 'Explain all four types of Section Breaks and demonstrate how to mix page orientations and headers inside a single report.'),
      outlineAnswer: BilingualText(
        hi: '1. प्रकार: (a) Next Page—नए पृष्ठ से सेक्शन, (b) Continuous—उसी पृष्ठ पर नया सेक्शन (जैसे 1 कॉलम से 2 कॉलम), (c) Even Page—अगले सम पृष्ठ से, (d) Odd Page—अगले विषम पृष्ठ से।\n2. मिश्रित ओरिएंटेशन: टेबल से ठीक पहले Next Page Section Break डालें -> नए सेक्शन की Orientation Landscape करें -> टेबल के बाद पुनः Next Page Section Break डालकर Portrait लौटें।\n3. स्वतंत्र Header/Footer: प्रत्येक नए सेक्शन के Header/Footer में "Link to Previous" बंद करें और नया टेक्स्ट व पेज नंबरिंग (Format Page Numbers -> Start at 1) तय करें।',
        en: '1. Four Types: (a) Next Page, (b) Continuous (mid-page layout change such as columns), (c) Even Page, and (d) Odd Page.\n2. Mixed Orientation: insert Next Page Section Break before a wide table -> switch that section to Landscape -> insert another Next Page Section Break after the table and revert to Portrait.\n3. Independent Headers/Footers: turn off "Link to Previous" in each new section header/footer and customize text or restart page numbering.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Track Changes, Comments और Document Protection एक टीम को सुरक्षित रूप से दस्तावेज़ संपादित करने में कैसे मदद करते हैं?', en: 'How do Track Changes, Comments, and Document Protection support safe team collaboration on a document?'),
      outlineAnswer: BilingualText(
        hi: '1. Track Changes (Ctrl+Shift+E): किस समीक्षक ने क्या जोड़ा या हटाया, रंगीन निशानों व नाम सहित रिकॉर्ड होता है।\n2. Comments: मूल टेक्स्ट बिगाड़े बिना किनारे पर प्रश्न, कारण या सुझाव लिखने हेतु।\n3. Compare Documents: यदि कोई बिना ट्रैकिंग एडिट कर दे, तो दोनों फाइलों का अंतर खोजने हेतु।\n4. Accept/Reject: अंतिम संपादक प्रत्येक बदलाव की जाँच कर साफ़ फाइनल ड्राफ्ट तैयार करता है।\n5. Document Protection: पासवर्ड एन्क्रिप्शन, Restrict Editing (केवल Comments या Track Changes की अनुमति) और DRAFT/CONFIDENTIAL Watermark से सुरक्षा।',
        en: '1. Track Changes (Ctrl+Shift+E): records every insertion, deletion, and edit tagged by author name.\n2. Comments: keeps questions and suggestions neatly in the margin without altering text.\n3. Compare Documents: detects edits even if a reviewer forgot to turn on tracking.\n4. Accept/Reject Workflow: enables clean finalization before publication.\n5. Document Protection: applies encryption passwords, Restrict Editing locks (comments-only/tracked-only), and Watermarks.',
      ),
    ),
    LongQuestion(
      question: BilingualText(hi: 'Templates (.dotx) और Macros (.docm) क्या हैं? ऑफिस कार्य में इनके व्यावहारिक उपयोग, लाभ व सुरक्षा सावधानियाँ लिखिए।', en: 'What are Templates (.dotx) and Macros (.docm)? Discuss their office use cases, advantages, and security precautions.'),
      outlineAnswer: BilingualText(
        hi: '1. Templates (.dotx): लोगो, हेडर, स्टाइल व मानक फ़ील्ड वाला ब्लूप्रिंट; हर बार खोलने पर सुरक्षित नई `.docx` कॉपी बनती है। उपयोग: इनवॉइस, ऑफर लेटर, नोटिस।\n2. Macros (.docm): VBA कोड में रिकॉर्ड किए गए कीस्ट्रोक्स/कमांड्स जो एक बटन/शॉर्टकट से दोहराए जाने वाले कार्य स्वतः पूरे करते हैं। उपयोग: साप्ताहिक रिपोर्ट टेबल फॉर्मेटिंग व हस्ताक्षर ब्लॉक।\n3. लाभ: समय की बचत, शून्य मानवीय त्रुटि और ब्रांड एकरूपता।\n4. सुरक्षा सावधानियाँ: अज्ञात स्रोतों की `.docm` फाइलों के मैक्रो कभी Enable न करें; Trust Center में सुरक्षित सेटिंग रखें और भरोसेमंद मैक्रो को ही डिजिटल साइन करें।',
        en: '1. Templates (.dotx): master blueprints preserving logos, styles, and margins; opening creates a fresh `.docx` copy for invoices, memos, or letters.\n2. Macros (.docm): VBA-recorded command sequences automating repetitive formatting or boilerplate insertion.\n3. Advantages: dramatic time savings, fewer manual errors, and consistent branding.\n4. Security Precautions: never enable macros from untrusted emails; keep Trust Center warnings active and inspect or digitally sign internal macro templates.',
      ),
    ),
  ],
);
