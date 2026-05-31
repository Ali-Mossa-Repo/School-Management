import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../setting/setting_serivices.dart';

class SettingController extends GetxController {
  final key = GlobalKey<FormState>();
  RxBool current_password = false.obs;
  RxBool new_password = false.obs;
  RxBool confirme_new_password = false.obs;
  RxBool password_check = false.obs;
  RxBool isLogout = false.obs;
  final FocusNode current_password_focus = FocusNode();
  final FocusNode new_password_focus = FocusNode();
  final FocusNode confirme_password_focus = FocusNode();
  String old_password_s = '';
  String new_password_s = '';
  String confirme_new_password_s = '';
  String response = '';
  var error;

  Future<bool> change_password() async {
    bool isChanged = false;
    SettingsServices _services = SettingsServices();
    await _services
        .change_password(
            old_password_s, new_password_s, confirme_new_password_s)
        .then((value) {
      if (value) {
        isChanged = true;
        response = _services.response;
      } else
        isChanged = false;
    }).catchError((onError) {
      isChanged = false;
      response = onError.toString();
    });
    return isChanged;
  }

  Future<bool> logout() async {
    var temp = false;
    isLogout.value = true;
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String? token = sharedPreferences.getString('token');
    String? type = sharedPreferences.getString('type');
    SettingsServices servicesLoginPage = SettingsServices();
    await servicesLoginPage.logout(token, type).then(
      (value) {
        if (value) {
          isLogout.value = false;

          temp = true;
        } else {
          error = servicesLoginPage.error['error'];
          isLogout.value = false;
          temp = false;
        }
      },
    ).catchError((error) {
      isLogout.value = false;

      throw error;
    });
    return temp;
  }
}
