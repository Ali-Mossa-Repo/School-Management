import 'dart:ui';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalController extends GetxController {
  RxString language_code = 'en'.obs;

  Future<void> change_lang(String code) async {
    Locale local = Locale(code);

    SharedPreferences s = await SharedPreferences.getInstance();
    s.setString('language', code);
    Get.updateLocale(local);
  }

  Future<void> get_lang() async {
    SharedPreferences s = await SharedPreferences.getInstance();
    if (s.getString('language')!.isEmpty)
      language_code.value = 'en';
    else
      language_code.value = s.getString('language')!;
  }

  @override
  void onInit() {
    super.onInit();
    get_lang();
  }
}
