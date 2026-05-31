import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/lessons/lessons_services_page.dart';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

enum answers { firstChoice, secondChoice, thirdChoice }

class LessonsController extends GetxController {
  final form = GlobalKey<FormState>();
  LessonsServices service = LessonsServices();
  String lessons_title = '';
  String lessons_des = '';
  bool isLoading = false;
  bool isLoading1 = false;
  bool isLoading2 = false;
  bool isWating = false;

  answers? choice = answers.firstChoice;
  var first_choice = answers.firstChoice;
  var second_choice = answers.secondChoice;
  var thurd_choice = answers.thirdChoice;
  final answer_1 = FocusNode();
  final answer_2 = FocusNode();
  final answer_3 = FocusNode();

  RxBool watting = false.obs;

  List quizes = [];
  List<RxBool> show_detials = [
    false.obs,
    false.obs,
    false.obs,
    false.obs,
    false.obs
  ];
  List teacher_classes_list = [];
  List teacher_sections_list = [];
  List teacher_subjects_list = [];
  List teacher_lessons_list = [];

  String? class_type;
  String qustion = '';
  String first_answer = '';
  String second_answer = '';
  String thurd_answer = '';
  String notice = '';
  String name_file_path = '';

  Future<void> change() async {
    update();
  }

  double getRandom(double max) {
    final random = Random();

    return max + random.nextDouble();
  }

  Future<void> update_quize(int index, Map quize) async {
    quizes.removeAt(index);
    quizes.insert(index, quize);
  }

  Future<void> delete_quize(int index, BuildContext context) async {
    await showDialog(
        context: context,
        builder: (con) {
          return AlertDialog(
            title: Text('Do you want to remove this quize?',
                style: TextStyle(color: Colors.red)),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                      onPressed: () {
                        quizes.removeAt(index);
                        Get.close(1);
                      },
                      child: Text('yes')),
                  ElevatedButton(
                      onPressed: () {
                        Get.close(1);
                      },
                      child: Text('no')),
                ],
              )
            ],
          );
        });
  }

  void add_notice(var moreInfo) {
    Get.bottomSheet(
      Container(
        height: moreInfo.height * .4,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Form(
          key: form,
          child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: moreInfo.width * .8,
                  child: TextFormField(
                    maxLines: 5,
                    minLines: 1,
                    validator: (value) {
                      if (value!.isEmpty || value.length < 8) {
                        return 'Short notice';
                      } else {
                        return null;
                      }
                    },
                    keyboardType: TextInputType.visiblePassword,
                    textInputAction: TextInputAction.done,
                    onChanged: (value) {
                      notice = value;
                    },
                    decoration: InputDecoration(
                      hintText: 'Notice',
                    ),
                  ),
                ),
                SizedBox(
                  width: moreInfo.width * .6,
                  height: moreInfo.height * .1,
                  child: ElevatedButton(
                      style: ButtonStyle(
                        elevation: MaterialStateProperty.all(10),
                        shape: MaterialStateProperty.all(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        backgroundColor: MaterialStateProperty.all(
                            const Color.fromRGBO(243, 97, 58, 1)),
                      ),
                      onPressed: () {
                        final validate = form.currentState!.validate();
                        print('the validate is : $validate');
                        if (validate) {
                          Get.back();
                        }
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.save_alt_rounded,
                            size: 30,
                          ),
                          Text(
                            'Save',
                            style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontFamily: 'new_project_font'),
                          )
                        ],
                      )),
                ),
              ]),
        ),
      ),
      elevation: 5,

      // persistent: bool.fromEnvironment('name')
    );
  }

  Future<void> saveNotice() async {
    Get.close(1);
  }

  Future<void> get_file() async {
    FilePickerResult? temp = await FilePicker.platform.pickFiles();
    if (temp != null)
      name_file_path = temp.files.single.name;
    else
      name_file_path = '';

    update();
  }

  Future<void> show_quize_info(int index) async {
    show_detials[index].value = !show_detials[index].value;

    update();
  }

  Future<void> getTeacherClasses() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeacherClasses(token).then((_) {
      teacher_classes_list = service.teacher_classes;
      //print('the length is : ${teacher_classes_list.length}');
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getTeacherSections(int index) async {
    isLoading1 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeachersSections(token, index).then((_) {
      teacher_sections_list = service.teacher_sections;
      print('the length is : ${teacher_sections_list.length}');
      isLoading1 = false;
    }).catchError((onError) {
      isLoading1 = false;
    });
  }

  Future<void> getTeacherSubjects(int index) async {
    isLoading2 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeachersSubjects(token, index).then((_) {
      teacher_subjects_list = service.teacher_subjects;
      print('the length is : ${teacher_subjects_list.length}');
      print('the length is : ${teacher_subjects_list[0]['name']}');

      isLoading2 = false;
    }).catchError((onError) {
      isLoading2 = false;
    });
  }

  Future<void> getTeacherLessons(int index1, int index2) async {
    isLoading2 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeachersLessons(token, index1, index2).then((_) {
      teacher_lessons_list = service.teacher_lessons;

      isLoading2 = false;
    }).catchError((onError) {
      isLoading2 = false;
    });
  }

  Future<void> createLesson(int index1, int index2) async {
    isLoading2 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service
        .upLoadTeachersLessons(token, index1, index2, lessons_title,
            lessons_des, name_file_path, quizes)
        .then((Value) {
      if (Value) {
        Get.back();
      }

      isLoading2 = false;
    }).catchError((onError) {
      isLoading2 = false;
    });
  }

  void wating(BuildContext context) {
    if (isWating)
      showDialog(
          context: context,
          builder: (c) => AlertDialog(
                content: Center(
                    child: CircularProgressIndicator(
                  color: Colors.deepOrange,
                )),
              ));
  }

  Future<bool> deleteLesson(int id, BuildContext context) async {
    wating(context);
    var result = false;
    isLoading2 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.deleteLesson(token, id).then((Value) {
      if (Value) {
        result = true;
        update();
      } else
        result = false;

      isLoading2 = false;
    }).catchError((onError) {
      isLoading2 = false;
    });
    return result;
  }
}
