import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import '../api_s.dart';

class LessonsServices {
  final teacherClassesUrl = Uri.parse(APIs.server + APIs.teacher_classes);
  final teacherUpLoadLessonsUrl =
      Uri.parse(APIs.server + APIs.teacher_up_lessons);

  var teacher_classes;
  var teacher_sections;
  var teacher_subjects;
  var teacher_lessons;

  Future<bool> getTeacherClasses(var token) async {
    bool isCorrect = false;

    await http.get(
      teacherClassesUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      // print('the value is :${value.body}');
      //print('the response is : ${response['classes']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_classes = response['classes'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getTeachersSections(var token, var index) async {
    bool isCorrect = false;
    final teacherSectionsUrl =
        Uri.parse(APIs.server + APIs.teacher_sections + '?IdClass=$index');

    await http.get(
      teacherSectionsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      // print('the value is :${value.body}');
      // print('the response is : ${response['sections']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_sections = response['sections'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getTeachersSubjects(var token, var index) async {
    bool isCorrect = false;
    final teacherSubjectsUrl =
        Uri.parse(APIs.server + APIs.teacher_subjects + '?IdSection=$index');

    await http.get(
      teacherSubjectsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      print('the value is :${value.body}');
      print('the response is : ${response['subjects']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_subjects = response['subjects'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getTeachersLessons(var token, var index1, var index2) async {
    bool isCorrect = false;
    final teacherLessonsUrl = Uri.parse(APIs.server +
        APIs.teacher_lessons +
        '?IdSection=$index1&IdSubject=$index2');

    await http.get(
      teacherLessonsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_lessons = response['lessons'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> deleteLesson(var token, var id) async {
    bool isCorrect = false;
    final deleteLesson =
        Uri.parse(APIs.server + APIs.delete_lesson + '?IdLesson=$id');

    await http.delete(
      deleteLesson,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      print('the value is :${value.body}');
      if (value.statusCode == 200) {
        isCorrect = true;
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> upLoadTeachersLessons(var token, var index1, var index2,
      String title, String description, var file, var quize) async {
    try {
      bool isCorrect = false;
      print('start service');
      print(title);
      print(description);
      print(index1);
      print(index2);

      final response = await http.post(teacherUpLoadLessonsUrl, headers: {
        'Accept': 'application/json',
        'token': token,
      }, body: {
        'IdSection': index1.toString(),
        'IdSubject': index2.toString(),
        'title': title,
        'description': description,
        'filename': file,
        'question': quize.toString()
      });

      final jsonResponse = jsonDecode(response.body);
      print('the value is :${response.body}');
      //  print('the response is : ${response['subjects']}');
      if (response.statusCode == 200) {
        isCorrect = true;
        teacher_lessons = jsonResponse['lessons'];
      } else {
        isCorrect = false;
      }
      ;
      return isCorrect;
    } catch (e) {
      print(e);
      rethrow;
    }
  }
}
