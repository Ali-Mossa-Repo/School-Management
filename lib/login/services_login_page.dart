import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../api_s.dart';

class ServicesLoginPage {
  final loginUrl = Uri.parse(APIs.server + APIs.login);
  var error;
  var response;
  bool respVal = false;

  Future<bool> login(String email, String password, String type) async {
    await http.post(
      loginUrl,
      headers: {
        'Accept': 'application/json',
      },
      body: {
        'email': email,
        'password': password,
        'type': type,
      },
    ).then((value) async {
      response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        SharedPreferences sharedPreferences =
            await SharedPreferences.getInstance();
        if (type == 'student') {
          sharedPreferences.setString('token', response['access_token']);
          sharedPreferences.setString('type', type);
          sharedPreferences.setString('name', response['user']['name']);
          sharedPreferences.setString('emial', response['user']['email']);
          sharedPreferences.setString(
              'birthday', response['user']['Date_Birth']);
          sharedPreferences.setInt('class', response['user']['Classroom_id']);
          sharedPreferences.setInt('section', response['user']['section_id']);
          sharedPreferences.setInt('grade', response['user']['Grade_id']);
          sharedPreferences.setString(
              'academic_year', response['user']['academic_year']);
        } else if (type == 'teacher') {
          sharedPreferences.setString('token', response['access_token']);
          sharedPreferences.setString('type', type);
          sharedPreferences.setString('name', response['user']['Name']);
          sharedPreferences.setString('email', response['user']['email']);
          sharedPreferences.setString('address', response['user']['Address']);
          sharedPreferences.setString('phone', response['user']['phone']);

          sharedPreferences.setInt(
              'specialization', response['user']['Specialization_id']);
        } else if (type == 'parent') {
          sharedPreferences.setString('token', response['access_token']);
          sharedPreferences.setString('type', type);
          sharedPreferences.setString('name', response['user']['Name_Father']);
          sharedPreferences.setString('emial', response['user']['email']);
          sharedPreferences.setString(
              'phone', response['user']['Phone_Father']);
          sharedPreferences.setString('job', response['user']['Job_Father']);
          sharedPreferences.setString(
              'address', response['user']['Address_Father']);
          sharedPreferences.setString(
              'monther_name', response['user']['Name_Mother']);
          sharedPreferences.setString(
              'phone_mother', response['user']['Phone_Mother']);
        }
        respVal = true;
      } else {
        print('the response is : ${error}');
        error = response['error'];
        respVal = false;
      }
    }).catchError((onError) {
      throw onError;
    });

    return respVal;
  }
}
