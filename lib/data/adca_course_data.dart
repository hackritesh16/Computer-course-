import 'package:flutter/material.dart';

import '../models/course_models.dart';
import 'chapters/adca/adca_ch01.dart';
import 'chapters/adca/adca_ch02.dart';
import 'chapters/adca/adca_ch03.dart';
import 'chapters/adca/adca_ch04.dart';
import 'chapters/adca/adca_ch05.dart';
import 'chapters/adca/adca_ch06.dart';
import 'chapters/adca/adca_ch07.dart';
import 'chapters/adca/adca_ch08.dart';
import 'chapters/adca/adca_ch09.dart';
import 'chapters/adca/adca_ch10.dart';
import 'chapters/adca/adca_ch11.dart';
import 'chapters/adca/adca_ch12.dart';

const Course adcaCourse = Course(
  id: 'adca',
  code: '03',
  name: 'ADCA',
  subtitle: BilingualText(
    hi: 'एडवांस्ड डिप्लोमा इन कंप्यूटर एप्लीकेशन',
    en: 'Advanced Diploma in Computer Applications',
  ),
  levelLabel: BilingualText(
    hi: 'एडवांस स्तर • Deep Lessons + Projects & Labs',
    en: 'Advanced • Deep Textbook Lessons + Projects & Labs',
  ),
  duration: BilingualText(hi: '12 महीने', en: '12 Months'),
  description: BilingualText(
    hi: 'एडवांस OS, PivotTable/XLOOKUP/Macros, Tally Prime & GST, HTML5, CSS3, प्रोग्रामिंग लॉजिक, SQL DBMS, Photoshop, हार्डवेयर असेंबली, OSI/TCP-IP नेटवर्किंग, कैपस्टोन प्रोजेक्ट्स और करियर तैयारी।',
    en: 'Industry-ready advanced diploma covering OS internals, Advanced Excel dashboards, Tally Prime & GST, HTML5, CSS3, programming logic, SQL DBMS, Photoshop, PC hardware assembly, networking, capstone projects, and career prep.',
  ),
  icon: Icons.code,
  chapters: [
    adcaCh01,
    adcaCh02,
    adcaCh03,
    adcaCh04,
    adcaCh05,
    adcaCh06,
    adcaCh07,
    adcaCh08,
    adcaCh09,
    adcaCh10,
    adcaCh11,
    adcaCh12,
  ],
);
