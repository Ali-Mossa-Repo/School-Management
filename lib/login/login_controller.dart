import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import './services_login_page.dart';

class LoginController extends GetxController {
  final form = GlobalKey<FormState>();
  RxBool eye = true.obs;
  RxBool isLoging = false.obs;
  FocusNode emalFocusNode = FocusNode();
  FocusNode passwordFocusNode = FocusNode();
  bool isParent = false;
  bool isStudent = false;
  bool isTeacher = false;
  String type = '';
  String emale = '';
  String password = '';
  String error = 'Error has been occured';
  bool errorOccured = false;

  Future<bool> login() async {
    var temp = false;
    isLoging.value = true;
    ServicesLoginPage servicesLoginPage = ServicesLoginPage();
    await servicesLoginPage.login(emale, password, type).then(
      (value) {
        if (value) {
          print('the valud is $value');
          isLoging.value = false;
          temp = true;
        } else {
          errorOccured = true;
          error = servicesLoginPage.error;
          isLoging.value = false;
          temp = false;
        }
      },
    ).catchError((onError) {
      isLoging.value = false;
      print(onError);
    });
    return temp;
  }

  @override
  void onReady() {
    FlutterNativeSplash.remove();
    super.onReady();
  }
}
