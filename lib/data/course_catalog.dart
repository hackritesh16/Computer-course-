import '../models/course_models.dart';
import 'adca_course_data.dart';
import 'basic_course_data.dart';
import 'dca_course_data.dart';

class CourseCatalog {
  static final List<Course> courses = [
    basicCourse,
    dcaCourse,
    adcaCourse,
  ];

  static Course? byId(String id) {
    for (final course in courses) {
      if (course.id == id) return course;
    }
    return null;
  }

  static Chapter? chapterById(String chapterId) {
    for (final course in courses) {
      for (final chapter in course.chapters) {
        if (chapter.id == chapterId) return chapter;
      }
    }
    return null;
  }
}
