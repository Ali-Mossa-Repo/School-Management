import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:new_team_project/contact_us/contact_us_services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ContactUsController extends GetxController {
  final key = GlobalKey<FormState>();
  FocusNode name = FocusNode();
  FocusNode message = FocusNode();
  RxBool done = false.obs;
  String messageS = '';
  String subjectS = '';
  String error = 'Some thing worng has been done';

  Future<bool> send_email() async {
    done.value = true;
    var temp = false;
    ContactUsServices services = ContactUsServices();
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String email = sharedPreferences.getString('email')!;
    String name = sharedPreferences.getString('name')!;
    await services.send_email(email, name, messageS, subjectS).then((value) {
      if (value) {
        done.value = false;
        temp = true;
      } else {
        temp = false;
      }
    }).catchError((onError) {
      done.value = false;
      temp = false;
    });
    return temp;
  }
}
