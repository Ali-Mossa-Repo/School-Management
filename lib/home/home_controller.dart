import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get/get.dart';
import '../home/services_home_page.dart';

class HomeController extends GetxController {
  var connection;
  RxInt studentClass = 2.obs;
  RxInt section = 1.obs;
  int specialization = 2;
  int currentDegreesRate = 75;
  RxBool temp = true.obs;
  RxBool dmo = false.obs;
  Rx<String> name = ''.obs;
  String image = 'assets/images/High School-bro.png';
  String title = '';
  String type = '';
  String job = '';
  String address = '';
  String phone = '';
  String mother_phone = "";
  String mother_name = '';
  String email = '';
  String age = '';
  String academic_year = '';
  String response = '';
  String? camera_choice;
  List<String> childreen = [];
  List news = [];
  List? listNews;

  ////////////////////////////////////////

  var student_color = Colors.black.withOpacity(1);

  ////////////////////////////////////////

  update_d() {
    FlutterNativeSplash.remove();
    update();
  }

  Future<void> getInfo() async {
    var token;
    ServicesHomePage _services = ServicesHomePage();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    token = sharedPreferences.getString('token')!;
    await _services.getInfo(token).then((value) {
      news = _services.news;
      title = news[0]['title'];
      temp.value = false;
      update();
    }).catchError((onError) {
      response = onError;
      temp.value = false;
    });
    update();
  }

  @override
  void onReady() {
    watting_date();
    super.onReady();
  }

  Future<void> watting_date() async {
    await readAllDate().then((_) => FlutterNativeSplash.remove());
  }

  Future<void> readAllDate() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();

    if (sharedPreferences.getString('type') == 'student') {
      name.value = sharedPreferences.getString('name')!;
      age = sharedPreferences.getString('birthday')!;
      studentClass.value = sharedPreferences.getInt('class')!;
      currentDegreesRate = sharedPreferences.getInt('grade')!;
      section.value = sharedPreferences.getInt('section')!;
      type = sharedPreferences.getString('type')!;
      academic_year = sharedPreferences.getString('academic_year')!;
      image = 'assets/images/Processing-pana.png';
    } else if (sharedPreferences.getString('type') == 'teacher') {
      name.value = sharedPreferences.getString('name')!;
      email = sharedPreferences.getString('email')!;
      address = sharedPreferences.getString('address')!;
      specialization = sharedPreferences.getInt('specialization')!;
      phone = sharedPreferences.getString('phone')!;
      type = sharedPreferences.getString('type')!;
      image = 'assets/images/kanban method-rafiki.png';
    } else if (sharedPreferences.getString('type') == 'parent') {
      name.value = sharedPreferences.getString('name')!;
      email = sharedPreferences.getString('emial')!;
      phone = sharedPreferences.getString('phone')!;
      job = sharedPreferences.getString('job')!;
      address = sharedPreferences.getString('address')!;
      type = sharedPreferences.getString('type')!;
      mother_name = sharedPreferences.getString('monther_name')!;
      mother_phone = sharedPreferences.getString('phone_mother')!;
    }
  }
}
