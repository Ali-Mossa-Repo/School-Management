import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:new_team_project/api_s.dart';

class ContactUsServices {
  final service = 'service_xkgwnp7';
  final template = 'template_0d927uc';
  final publicKey = '940qn1xL-9Em8z8pU';
  final url = Uri.parse(APIs.send_email);
  Future<bool> send_email(
      String email, String name, String message, String subject) async {
    bool result = false;
    print('start http request');
    await http
        .post(
      url,
      headers: {
        'origin': 'http://localhost',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'service_id': service,
        'template_id': template,
        'user_id': publicKey,
        'template_params': {
          'user_name': name,
          'user_email': email,
          'user_subject': '$subject',
          'user_message': '$message'
        },
      }),
    )
        .then((value) {
      print('start  \"then\" request');
      print(' status code is : ${value.statusCode}');
      final f = jsonDecode(value.body);
      print(' status code is : ${f}');

      if (value.statusCode == 200)
        result = true;
      else
        result = false;
    }).catchError((onError) {
      print('start catchError request');

      print(onError.toString());
    });
    return result;
  }
}
