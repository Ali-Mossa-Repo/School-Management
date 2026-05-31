import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../subjects/subjects_services.dart';
import '../lessons/lessons_controller.dart';

class SubjectsController extends GetxController {
  SubjectsServices _services = SubjectsServices();

  bool isLoading = false;
  List scientific_list = [];
  List literature_list = [];
  List math_list = [];
  List language_list = [];
  List art_list = [];
  List lessons_list = [];
  List courses_list = [];
  List<Color> color = [Colors.black, Colors.black, Colors.black];
  String response = 'ther is no lessons';
  answers? choice = answers.firstChoice;
  var first_choice = answers.firstChoice;
  var second_choice = answers.secondChoice;
  var thurd_choice = answers.thirdChoice;

  Future<void> change_choice_color(int index) async {
    for (int i = 0; i < color.length; i++) {
      if (i == index)
        color[i] = Colors.blue;
      else
        color[i] = Colors.grey;
    }
    update();
  }

  Future<void> change() async {
    update();
  }

  Future<void> saveData(var one, var tow) async {
    SharedPreferences pre = await SharedPreferences.getInstance();
    pre.setString('Lesson_Question', one['Lesson_Question']);
    pre.setString('Lesson_file', tow['Lesson_file']);
  }

  Future<void> get_sceintific_lessons() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_scientific(token).then((value) {
      if (value) {
        scientific_list = _services.ScientificResponse;
        print(scientific_list);
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((onError) {
      isLoading = false;
      response = onError.toString();
      print(onError.toString());
    });
  }

  Future<void> get_literature_lesssons() async {
    isLoading = true;
    SubjectsServices _services = SubjectsServices();
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_Literature(token).then((value) {
      if (value) {
        literature_list = _services.LiteratureResponse;
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((error) {
      isLoading = false;

      response = error.toString();
    });
    ;
  }

  Future<void> get_art_lessons() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_art(token).then((value) {
      if (value) {
        art_list = _services.ArtResponse;
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((onError) {
      isLoading = false;
      response = onError.toString();
      print(onError.toString());
    });
  }

  Future<void> get_math_lessons() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_math(token).then((value) {
      if (value) {
        math_list = _services.MathResponse;
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((error) {
      isLoading = false;
      response = error.toString();
      print('the math error ${error.toString()}');
    });
  }

  Future<void> get_language_lessons() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_language(token).then((value) {
      if (value) {
        language_list = _services.LanguageResponse;
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((error) {
      isLoading = false;
      response = error.toString();
    });
    ;
  }

  Future<void> get_lessons_by_id(int id) async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_lessons_by_id(token, id).then((value) {
      if (value) {
        lessons_list = _services.lessonsById;
        isLoading = false;
      } else {
        isLoading = false;
      }
    }).catchError((error) {
      isLoading = false;
      response = error.toString();
    });
    ;
  }

  Future<void> get_courses() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await _services.get_courses(token).then((value) {
      courses_list = _services.courses;
      isLoading = false;
    }).catchError((error) {
      isLoading = false;
      response = error.toString();
    });
    ;
  }
}
