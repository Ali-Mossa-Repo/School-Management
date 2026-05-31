import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../api_s.dart';

class SettingsServices {
  final url = Uri.parse(APIs.server);
  final logoutUrl = Uri.parse(APIs.server + APIs.logout);

  var response;
  var error;

  Future<bool> change_password(String currentPasswrod, String newPassword,
      String confrimeNewPassword) async {
    bool respVal = false;
    await http.post(url, headers: {}, body: {
      'current': '',
      'new': '',
      'confirme': '',
    }).then((value) {
      response = jsonDecode(value.body);
      //final status = jsonDecode(value.statusCode);
      if (value.statusCode == 200) {
        respVal = true;
      } else {
        // print('${temp}');
        // print(' the body is :${value.body}');

        respVal = false;
      }
    }).catchError((onError) {
      throw onError;
    });
    return respVal;
  }

  Future<bool> logout(var token, var type) async {
    print('start');
    await http.post(
      logoutUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
      body: {
        'type': type,
      },
    ).then((value) async {
      response = jsonDecode(value.body);
      print(response);
      //final status = jsonDecode(value.statusCode);

      if (value.statusCode == 200) {
        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();
        String? s = sharedPreferences.getString('language');

        sharedPreferences.clear();
        sharedPreferences.setString('language', s!);
        response = true;
      } else {
        //  print('${temp}');
        error = response;

        response = false;
      }
    }).catchError((onError) {
      //respVal = true;
      throw onError;
    });

    return response;
  }
}
