import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api_s.dart';

class InformationsServices {
  final teacherUrl = Uri.parse(APIs.server + APIs.teachers_list);
  final resutlsUrl = Uri.parse(APIs.server + APIs.results_list);
  final resutlsDetailsUrl = Uri.parse(APIs.server + APIs.results_details_list);
  final attendance = Uri.parse(APIs.server + APIs.attendance);
  final timeTable = Uri.parse(APIs.server + APIs.time_table);
  final studentsUrl = Uri.parse(APIs.server + APIs.students_list);
  final teacherClassesUrl = Uri.parse(APIs.server + APIs.teacher_classes);
  final curriculumUrl = Uri.parse(APIs.server + APIs.get_curriculum);
  final teacherSchedule = Uri.parse(APIs.server + APIs.teacher_schedule);
  final booksUrl = Uri.parse(APIs.server + APIs.get_books);
  final questionUrl = Uri.parse(APIs.server + APIs.get_question);
  final teacherAccountsUrl = Uri.parse(APIs.server + APIs.get_teacher_account);
  final showStudentNotes = Uri.parse(APIs.server + APIs.get_student_notes);
  final setNoteUrl = Uri.parse(APIs.server + APIs.set_note);

  var teacher_list;
  var teacher_scheldule;
  var quizzes_list;
  var quizzes_details_list;
  var attendance_list;
  var time_table;
  var students_list;
  var teacher_classes;
  var curriculum;
  var books;
  var question;
  var teacher_accounts_list;
  var student_notes_list;
  var teacher_student_note;

  Future<bool> getTeachersList(var token) async {
    bool isCorrect = false;
    await http.get(teacherUrl, headers: {
      'Accept': 'application/json',
      'token': token,
    }).then((value) {
      var response = jsonDecode(value.body);

      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_list = response['teachers'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getResultsList(var token) async {
    bool isCorrect = false;
    await http.get(
      resutlsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then(
      (value) {
        var response = jsonDecode(value.body);
        if (value.statusCode == 200) {
          isCorrect = true;
          quizzes_list = response['quizzes'];
        } else {
          isCorrect = false;
        }
      },
    );
    return isCorrect;
  }

  Future<bool> getResultsDetailsList(var token, int index) async {
    bool isCorrect = false;
    var url = Uri.parse(
        APIs.server + APIs.results_details_list + '?id_quizze=$index');
    await http.get(
      url,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then(
      (value) {
        var response = jsonDecode(value.body);
        if (value.statusCode == 200) {
          isCorrect = true;
          quizzes_details_list = response['results'];
        } else {
          isCorrect = false;
        }
      },
    );
    return isCorrect;
  }

  Future<bool> getAttendance(var token) async {
    bool isCorrect = false;
    await http.get(
      attendance,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then(
      (value) {
        var response = jsonDecode(value.body);

        if (value.statusCode == 200) {
          isCorrect = true;
          attendance_list = response['attendances'];
        } else {
          isCorrect = false;
        }
      },
    );
    return isCorrect;
  }

  Future<bool> getTimeTable(var token) async {
    bool isCorrect = false;
    await http.get(
      timeTable,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        time_table = response['TimeTable'][0]['timetable_Lecture'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getTeacherSchedule(var token) async {
    bool isCorrect = false;
    await http.get(
      teacherSchedule,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_scheldule = response['lectures'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getStudentsList(var token) async {
    bool isCorrect = false;
    await http.get(
      studentsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      print('the response is : ${response['students']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        students_list = response['students'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getCurriculum(var token) async {
    bool isCorrect = false;
    await http.get(
      curriculumUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      print('the response is : ${response['Curriculums']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        curriculum = response['Curriculums'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getBooks(var token) async {
    bool isCorrect = false;
    await http.get(
      booksUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) async {
      var response = jsonDecode(value.body);

      print('the response is : ${response['books']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        books = response['books'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getQuestion(var token) async {
    bool isCorrect = false;
    await http.get(
      questionUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);

      print('the response is : ${response['questions']}');
      if (value.statusCode == 200) {
        isCorrect = true;
        question = response['questions'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getTeacherAccounts(var token) async {
    bool isCorrect = false;
    await http.get(
      teacherAccountsUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        teacher_accounts_list = response['Accountant'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> getStudentNotes(var token) async {
    bool isCorrect = false;

    await http.get(
      showStudentNotes,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        student_notes_list = response['Notes'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> setNote(var token, var note, var id) async {
    bool isCorrect = false;
    await http.post(setNoteUrl, headers: {
      'token': token,
      'Accept': 'application/json',
    }, body: {
      'note': '$note',
      'IdStudent': '$id',
    }).then((value) async {
      if (value.statusCode == 200) {
        isCorrect = true;
      } else {
        isCorrect = false;
      }
    });

    return isCorrect;
  }

  Future<bool> getNote(var token, int id) async {
    print('start get note');
    bool isCorrect = false;
    var url = Uri.parse(
        APIs.server + APIs.get_teacher_student_note + '?IdStudent=$id');
    await http.get(
      url,
      headers: {
        'token': token,
        'Accept': 'application/json',
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        teacher_student_note = response['Notes'];
        isCorrect = true;
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> deleteNote(var token, int id) async {
    print('start delete note');
    bool isCorrect = false;
    var url = Uri.parse(APIs.server + APIs.delete_note + '?IdNote=$id');
    await http.delete(
      url,
      headers: {
        'token': token,
        'Accept': 'application/json',
      },
    ).then((value) {
      // var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }
}
