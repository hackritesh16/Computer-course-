import 'package:flutter/material.dart';

import '../models/course_models.dart';
import 'chapters/basic/basic_ch01.dart';
import 'chapters/basic/basic_ch02.dart';
import 'chapters/basic/basic_ch03.dart';
import 'chapters/basic/basic_ch04.dart';
import 'chapters/basic/basic_ch05.dart';
import 'chapters/basic/basic_ch06.dart';
import 'chapters/basic/basic_ch07.dart';
import 'chapters/basic/basic_ch08.dart';
import 'chapters/basic/basic_ch09.dart';
import 'chapters/basic/basic_ch10.dart';
import 'chapters/basic/basic_ch11.dart';
import 'chapters/basic/basic_ch12.dart';

const Course basicCourse = Course(
  id: 'basic',
  code: '01',
  name: 'Basic Computer Course',
  subtitle: BilingualText(
    hi: 'कंप्यूटर की संपूर्ण व मजबूत शुरुआत',
    en: 'Complete foundation in everyday computing',
  ),
  levelLabel: BilingualText(
    hi: 'शुरुआती स्तर • 12 अध्याय + Practicals',
    en: 'Beginner • 12 Textbook Chapters + Practicals',
  ),
  duration: BilingualText(hi: '3 महीने', en: '3 Months'),
  description: BilingualText(
    hi: 'कंप्यूटर का परिचय, हार्डवेयर-सॉफ्टवेयर, I/O डिवाइस, मेमोरी, Windows, MS Paint, Notepad, MS Word, इंटरनेट, ईमेल, साइबर सुरक्षा, शॉर्टकट्स और परीक्षा तैयारी — संपूर्ण हिंदी + English पाठ्यपुस्तक और प्रैक्टिकल सहित।',
    en: 'Complete beginner textbook covering computer history, fundamentals, I/O devices, memory, Windows, MS Paint, Notepad, MS Word, internet, email, cyber safety, shortcuts, and exam preparation with hands-on practicals.',
  ),
  icon: Icons.computer,
  chapters: [
    basicCh01,
    basicCh02,
    basicCh03,
    basicCh04,
    basicCh05,
    basicCh06,
    basicCh07,
    basicCh08,
    basicCh09,
    basicCh10,
    basicCh11,
    basicCh12,
  ],
);
