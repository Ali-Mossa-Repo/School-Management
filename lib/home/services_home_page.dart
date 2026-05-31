import 'dart:convert';
import '../api_s.dart';
import 'package:http/http.dart' as http;

class ServicesHomePage {
  final url = Uri.parse(APIs.server + APIs.news);
  var response;
  var error;
  var news;
  bool respVal = false;

  Future<bool> getInfo(var token) async {
    await http.get(url, headers: {
      'Accept': 'application/json',
      'token': token,
    }).then((value) {
      response = jsonDecode(value.body);

      news = response['events'];

      if (value.statusCode == 200) {
        respVal = true;
      } else {
        error = response;

        respVal = false;
      }
    }).catchError((onError) {
      throw onError;
    });

    return respVal;
  }
}
