import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import './infromations_services.dart';

class InformationsController extends GetxController {
  InformationsServices service = InformationsServices();

  var form = GlobalKey<FormState>();
  var temp_file;
  Rx<int> length_of_abseneces = 0.obs;
  int length = 0;
  int length1 = 0;
  String selectedDay = 'Sun';
  String student_notice = '';
  RxBool isLoadingNote = false.obs;
  bool isLoading = false;
  bool isLoadingD = false;
  bool isLoading1 = false;
  List teacher_student_note = [];
  List student_notes = [];
  List students_list = [];
  List results_list = [];
  List results_details_list = [];
  List teacher_list = [];
  List absences_list = [];
  List curriculum = [];
  List books = [];
  List question = [];
  List teacher_accounts = [];
  List schedule_list = [];
  List teacher_schedul_list = [];
  List Sun = [];
  List Mon = [];
  List Tues = [];
  List Thur = [];
  List Wed = [];
  List Sun1 = [];
  List Mon1 = [];
  List Tues1 = [];
  List Thur1 = [];
  List Wed1 = [];
  List Days = [];
  List Days1 = [];

  List days_background = [
    Colors.deepOrange,
    Colors.white,
    Colors.white,
    Colors.white,
    Colors.white,
  ];
  List days_Texts = [
    Colors.white,
    Colors.deepOrange,
    Colors.deepOrange,
    Colors.deepOrange,
    Colors.deepOrange,
  ];

  var color = Colors.deepOrange;

  Map Icons_subjects = {
    'Physic': {
      'icon': Icon(
        Icons.science_rounded,
        color: Colors.white,
      ),
      'color': Colors.green.withOpacity(.5)
    },
    'Chemical': {
      'icon': Icon(
        Icons.science_rounded,
        color: Colors.white,
      ),
      'color': Colors.green.withOpacity(.5),
    },
    'English': {
      'icon': Icon(
        CupertinoIcons.textformat_alt,
        color: Colors.white,
      ),
      'color': Colors.deepOrangeAccent.withOpacity(.5),
    },
    'Arabic': {
      'icon': Icon(
        CupertinoIcons.textformat_alt,
        color: Colors.white,
      ),
      'color': Colors.deepOrangeAccent.withOpacity(.5),
    },
    'Mathematics': {
      'icon': Icon(
        Icons.calculate_rounded,
        color: Colors.white,
      ),
      'color': Colors.blue.withOpacity(.5),
    },
    'Art': {
      'icon': Icon(
        Icons.brush_rounded,
        color: Colors.white,
      ),
      'color': Colors.indigo.withOpacity(.5),
    },
    'Sport': {
      'icon': Icon(
        Icons.sports_basketball_rounded,
        color: Colors.white,
      ),
      'color': Colors.red
    },
    'Science': {
      'icon': Icon(
        Icons.science_rounded,
        color: Colors.white,
      ),
      'color': Colors.blue
    },
    'History': {
      'icon': Icon(
        Icons.auto_stories_rounded,
        color: Colors.white,
      ),
      'color': Colors.orangeAccent
    }
  };

  void showTeacherDetails(
      BuildContext context, int index, double height, double width) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        contentPadding: EdgeInsets.all(5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        title: Text(
          'Details',
          style: TextStyle(color: Colors.deepOrange),
        ),
        content: Container(
          height: height * .5,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Name: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  SizedBox(
                    width: width * .5,
                    child: Text(
                      '${teacher_list[index]['teacher_Name']}',
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Specialization: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  Text(
                    '${teacher_list[index]['teacher_Specialization']}',
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Gender: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  Text(
                    '${teacher_list[index]['teacher_Gender']}',
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Address: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  SizedBox(
                    width: width * .4,
                    child: FittedBox(
                      child: Text(
                        '${teacher_list[index]['teacher_Address']}',
                      ),
                    ),
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Joining Date: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  Text(
                    '${teacher_list[index]['teacher_Joining_Date']}',
                  )
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Phone: ',
                    style: TextStyle(
                      color: Colors.black.withOpacity(.5),
                    ),
                  ),
                  Text(
                    '${teacher_list[index]['teacher_phone']}',
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void setDays() {
    for (int i = 0; i < schedule_list.length; i++) {
      switch (schedule_list[i]['lecture_Day']) {
        case 'Sunday':
          Sun.add(schedule_list[i]);
          break;
        case 'Monday':
          Mon.add(schedule_list[i]);
          break;
        case 'Tuesday':
          Tues.add(schedule_list[i]);
          break;
        case 'Wednesday':
          Wed.add(schedule_list[i]);
          break;
        case 'Thursday':
          Thur.add(schedule_list[i]);
          break;
      }
    }
  }

  void setTeacherDays() {
    for (int i = 0; i < teacher_schedul_list.length; i++) {
      switch (teacher_schedul_list[i]['lecture_Day']) {
        case 'Sunday':
          Sun1.add(teacher_schedul_list[i]);
          break;
        case 'Monday':
          Mon1.add(teacher_schedul_list[i]);
          break;
        case 'Tuesday':
          Tues1.add(teacher_schedul_list[i]);
          break;
        case 'Wednesday':
          Wed1.add(teacher_schedul_list[i]);
          break;
        case 'Thursday':
          Thur1.add(teacher_schedul_list[i]);
          break;
      }
    }
  }

  Future<void> change_days_color(int index) async {
    days_Texts[index] = Colors.white;
    days_background[index] = Colors.deepOrange;

    for (int i = 0; i < 5; i++) {
      if (i == index)
        continue;
      else {
        days_Texts[i] = Colors.deepOrange;
        days_background[i] = Colors.white;
      }
    }

    update();
  }

  Future<void> get_update_days(String day) async {
    switch (day) {
      case 'Sun':
        {
          Days = Sun;
          length = Sun.length;
        }

        break;
      case 'Mon':
        {
          Days = Mon;
          length = Mon.length;
        }

        break;
      case 'Tues':
        {
          Days = Tues;
          length = Tues.length;
        }

        break;
      case 'Wed':
        {
          Days = Wed;
          length = Wed.length;
        }

        break;
      case 'Thur':
        {
          Days = Thur;
          length = Thur.length;
        }
        break;
    }
    update();
  }

  Future<void> get_update_teacher_days(String day) async {
    switch (day) {
      case 'Sun':
        {
          Days1 = Sun1;
          length1 = Sun1.length;
        }

        break;
      case 'Mon':
        {
          Days1 = Mon1;
          length1 = Mon1.length;
        }

        break;
      case 'Tues':
        {
          Days1 = Tues1;
          length1 = Tues1.length;
        }

        break;
      case 'Wed':
        {
          Days1 = Wed1;
          length1 = Wed1.length;
        }

        break;
      case 'Thur':
        {
          Days1 = Thur1;
          length1 = Thur1.length;
        }
        break;
    }
    update();
  }

  @override
  void onReady() {
    choice();
    choice1();
    get_update_teacher_days('Sun');
    get_update_days('Sun');
    super.onReady();
  }

  Future<void> choice() async {
    if (mainShared!.getString('type') == 'teacher') {
      getTeacherSchedule();
    } else {
      getTimeTable();
    }
  }

  Future<void> choice1() async {
    if (mainShared!.getString('type') == 'teacher')
      setTeacherDays();
    else
      setDays();
  }

  Future<void> fun() async {}
  void change_button() {
    color = Colors.orange;

    update();
  }

  void add_student_notice(var moreInfo, String name, int id) {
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    'add notice to :',
                    style: TextStyle(
                        color: Colors.deepOrange.withOpacity(.5),
                        fontSize: moreInfo.width * 0.05),
                  ),
                  Text(
                    '$name',
                    style: TextStyle(
                        fontSize: moreInfo.width * 0.05,
                        overflow: TextOverflow.ellipsis),
                  )
                ],
              ),
              SizedBox(
                width: moreInfo.width * .8,
                child: TextFormField(
                  maxLines: 5,
                  minLines: 1,
                  validator: (value) {
                    if (value!.isEmpty || value.length < 5) {
                      return 'Short notice';
                    } else {
                      return null;
                    }
                  },
                  keyboardType: TextInputType.visiblePassword,
                  textInputAction: TextInputAction.done,
                  onChanged: (value) {
                    student_notice = value;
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
                      const Color.fromRGBO(243, 97, 58, 1),
                    ),
                  ),
                  onPressed: () {
                    final validate = form.currentState!.validate();
                    if (validate) {
                      createNote(
                        student_notice,
                        id,
                      ).then((value) {
                        if (value) Get.close(1);
                      });
                    }
                  },
                  child: Obx(
                    () => isLoadingNote.value
                        ? Center(
                            child:
                                CircularProgressIndicator(color: Colors.white),
                          )
                        : Container(
                            //margin: EdgeInsets.all(10),
                            child: Column(
                              children: [
                                Icon(Icons.upload_rounded),
                                FittedBox(
                                  child: Text('Add note'),
                                )
                              ],
                            ),
                          ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      elevation: 5,
    );
  }

  void ensurDeleteNote(int index, int index2) {
    Get.dialog(AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      content: Obx(
        () => isLoadingNote.value
            ? Container(
                width: 10,
                height: 10,
                child: LinearProgressIndicator(
                  color: Colors.deepOrange,
                ))
            : Text('Are you sure ?'),
      ),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            ElevatedButton(
              onPressed: () {
                deleteNote(index, index2).then(
                  (value) {
                    if (value) {
                      update();
                      Get.close(1);
                    }
                  },
                ).catchError(
                  (onError) {
                    Get.dialog(
                      AlertDialog(
                        title: Text('Error'),
                        content: Text(onError.toString()),
                        contentTextStyle: TextStyle(
                          color: Colors.red.withOpacity(.8),
                          fontSize: 15,
                          fontFamily: 'new_project_font',
                        ),
                        titleTextStyle: const TextStyle(
                          color: Colors.red,
                          fontSize: 20,
                          fontFamily: 'new_project_font',
                        ),
                        actions: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ElevatedButton(
                                  onPressed: () {
                                    update();
                                    Get.close(1);
                                  },
                                  child: Text('OK')),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
                ;
              },
              child: Text('Yes'),
            ),
            ElevatedButton(
              onPressed: () {
                Get.close(1);
              },
              child: Text('No'),
            ),
          ],
        ),
      ],
      title: Text(
        'Confirme',
      ),
      contentTextStyle: TextStyle(
        color: Colors.red.withOpacity(.8),
        fontSize: 15,
        fontFamily: 'new_project_font',
      ),
      titleTextStyle: const TextStyle(
        color: Colors.red,
        fontSize: 20,
        fontFamily: 'new_project_font',
      ),
    ));
  }

  Future<void> tel_sms(
    String path,
  ) async {
    Get.dialog(AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      title: Text('choos what you need', style: TextStyle()),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ElevatedButton(
              style: ButtonStyle(
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              onPressed: () async {
                final url = Uri(path: path, scheme: 'sms');
                if (await canLaunchUrl(url)) {
                  await launchUrl(url);
                }
              },
              child: Text(
                'message',
                style: TextStyle(),
              ),
            ),
            ElevatedButton(
              style: ButtonStyle(
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              onPressed: () async {
                final url = Uri(scheme: 'tel', path: path);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url);
                }
              },
              child: Text('call', style: TextStyle()),
            )
          ],
        )
      ],
    ));
  }

  Future<bool> deleteNote(int id, index2) async {
    var x = false;
    isLoadingNote.value = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.deleteNote(token, id).then((value) {
      if (value) {
        teacher_student_note.removeAt(index2);
        update();
      }
      x = value;
      isLoadingNote.value = false;
    }).catchError((onError) {
      isLoadingNote.value = false;
    });
    return x;
  }

  Future<bool> createNote(
    String note,
    int id,
  ) async {
    bool x = false;
    isLoadingNote.value = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.setNote(token, note, id).then((v) async {
      if (v) {
        await getTeacherStudetnNote(id);
        update();
      }
      print("the v value is :$v");
      x = v;
      isLoadingNote.value = false;
    }).catchError((onError) {
      isLoadingNote.value = false;
    });
    return x;
  }

  Future<void> getTeacherStudetnNote(int id) async {
    isLoading1 = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getNote(token, id).then((_) {
      teacher_student_note = service.teacher_student_note;
      print("the value of list is : ${teacher_student_note}");
      update();
      isLoading1 = false;
    }).catchError((onError) {
      isLoading1 = false;
    });
  }

  Future<void> getTeacherList() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeachersList(token).then((_) {
      teacher_list = service.teacher_list;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getResultsList() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getResultsList(token).then((_) {
      results_list = service.quizzes_list;
      isLoading = false;
      update();
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getResultsDetailsList(int index) async {
    isLoadingD = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getResultsDetailsList(token, index).then((_) {
      results_details_list = service.quizzes_details_list;
      isLoadingD = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getAttendance() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getAttendance(token).then((_) {
      absences_list = service.attendance_list;
      length_of_abseneces.value = absences_list.length;
      isLoading = false;
      update();
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> clearDate() async {
    schedule_list.clear();
    Sun.clear();
    Mon.clear();
    Tues.clear();
    Wed.clear();
    Thur.clear();
    teacher_schedul_list.clear();
    Sun1.clear();
    Mon1.clear();
    Tues1.clear();
    Wed1.clear();
    Thur1.clear();
  }

  Future<void> getTimeTable() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTimeTable(token).then((_) async {
      await clearDate();
      schedule_list = service.time_table;
      setDays();
      get_update_days('Sun');
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getTimeTable_R(String name) async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTimeTable(token).then((_) async {
      await clearDate();
      schedule_list = service.time_table;
      setDays();
      get_update_days(name);
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getTeacherSchedule() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeacherSchedule(token).then((_) async {
      await clearDate();
      teacher_schedul_list = service.teacher_scheldule;
      setTeacherDays();
      get_update_teacher_days('Sun');
      print('the days  is $Mon1');
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getTeacherSchedule_R(String name) async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeacherSchedule(token).then((_) async {
      await clearDate();
      teacher_schedul_list = service.teacher_scheldule;
      setTeacherDays();
      get_update_teacher_days(name);
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getStudentsList() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getStudentsList(token).then((_) {
      students_list = service.students_list;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getCurriculum() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getCurriculum(token).then((_) {
      curriculum = service.curriculum;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getBooks() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getBooks(token).then((_) {
      books = service.books;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getQuestion() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getQuestion(token).then((_) {
      question = service.question;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getTeacherAccounts() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getTeacherAccounts(token).then((_) {
      teacher_accounts = service.teacher_accounts_list;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> getStudentNotes() async {
    isLoading = true;
    SharedPreferences temp = await SharedPreferences.getInstance();
    var token = temp.getString('token');
    await service.getStudentNotes(token).then((_) {
      student_notes = service.student_notes_list;
      isLoading = false;
    }).catchError((onError) {
      isLoading = false;
    });
  }

  Future<void> get_file(int index) async {
    // Completer<File> completer = Completer();

    // final url = "http://www.pdf995.com/samples/pdf.pdf";
    // final filename = url.substring(url.lastIndexOf("/") + 1);
    // var request = await HttpClient().getUrl(Uri.parse(url));
    // var response = await request.close();
    // var bytes = await consolidateHttpClientResponseBytes(response);
    // var dir = await getApplicationDocumentsDirectory();
    // print("Download files");
    // print("${dir.path}/$filename");
    // File file = File("${dir.path}/$filename");
    // var dir1 = await getApplicationDocumentsDirectory();
    // File file1 = File("${dir1.path}/${books[index]['Book_path']}");
    // var data = await rootBundle.load(asset);
    // var bytes1 = data.buffer.asUint8List();
    // await file1.writeAsBytes(bytes1, flush: true);
    // completer.complete(file1);
    // temp_file = file1.path;
  }
}
