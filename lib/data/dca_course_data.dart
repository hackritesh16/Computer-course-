import 'package:flutter/material.dart';

import '../models/course_models.dart';
import 'chapters/dca/dca_ch01.dart';
import 'chapters/dca/dca_ch02.dart';
import 'chapters/dca/dca_ch03.dart';
import 'chapters/dca/dca_ch04.dart';
import 'chapters/dca/dca_ch05.dart';
import 'chapters/dca/dca_ch06.dart';
import 'chapters/dca/dca_ch07.dart';
import 'chapters/dca/dca_ch08.dart';
import 'chapters/dca/dca_ch09.dart';
import 'chapters/dca/dca_ch10.dart';
import 'chapters/dca/dca_ch11.dart';
import 'chapters/dca/dca_ch12.dart';

const Course dcaCourse = Course(
  id: 'dca',
  code: '02',
  name: 'DCA',
  subtitle: BilingualText(
    hi: 'डिप्लोमा इन कंप्यूटर एप्लीकेशन',
    en: 'Diploma in Computer Applications',
  ),
  levelLabel: BilingualText(
    hi: 'मध्यम स्तर • विस्तृत सिलेबस + Practical Labs',
    en: 'Intermediate • Full Syllabus + Practical Labs',
  ),
  duration: BilingualText(hi: '6 महीने', en: '6 Months'),
  description: BilingualText(
    hi: 'नंबर सिस्टम, Windows CLI, एडवांस MS Word, MS Excel फ़ॉर्मूले, PowerPoint, MS Access डेटाबेस, क्लाउड नेटवर्किंग, सिक्योरिटी, ऑफिस ऑटोमेशन, इंटीग्रेटेड लैब्स और वाइवा की संपूर्ण तैयारी।',
    en: 'Comprehensive intermediate diploma covering computer architecture, number systems, OS CLI, advanced Word, Excel formulas, PowerPoint, MS Access databases, cloud networking, security, automation, labs, and viva preparation.',
  ),
  icon: Icons.desktop_windows,
  chapters: [
    dcaCh01,
    dcaCh02,
    dcaCh03,
    dcaCh04,
    dcaCh05,
    dcaCh06,
    dcaCh07,
    dcaCh08,
    dcaCh09,
    dcaCh10,
    dcaCh11,
    dcaCh12,
  ],
);
