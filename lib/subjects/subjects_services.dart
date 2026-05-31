import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api_s.dart';

class SubjectsServices {
  final scientificUrl = Uri.parse(
      APIs.server + APIs.get_subject_by_category + '?namegategory=Scientific');
  final mathUrl = Uri.parse(
      APIs.server + APIs.get_subject_by_category + '?namegategory=Math');
  final languageUrl = Uri.parse(
      APIs.server + APIs.get_subject_by_category + '?namegategory=Language');
  final literatureUrl = Uri.parse(
      APIs.server + APIs.get_subject_by_category + '?namegategory=Literature');
  final artUrl = Uri.parse(
      APIs.server + APIs.get_subject_by_category + '?namegategory=Art');
  final get_online = Uri.parse(APIs.server + APIs.get_courses);

  var ScientificResponse;
  var ArtResponse;
  var MathResponse;
  var LanguageResponse;
  var LiteratureResponse;
  var lessonsById;
  var courses;

  Future<bool> get_scientific(var token) async {
    bool isCorrect = false;
    await http.get(
      scientificUrl,
      headers: {
        'Accept': 'application/json',
        'token': token,
      },
    ).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        isCorrect = true;
        ScientificResponse = response['subjects'];
      } else {
        isCorrect = false;
      }
    });
    return isCorrect;
  }

  Future<bool> get_Literature(var token) async {
    bool result = false;
    await http.get(literatureUrl, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        LiteratureResponse = response['subjects'];
        result = true;
      } else {
        result = false;
      }
    }).catchError((onError) {
      result = false;
      print(onError);
    });

    return result;
  }

  Future<bool> get_art(var token) async {
    bool result = false;
    await http.get(artUrl, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      ArtResponse = response['subjects'];
      result = true;
    }).catchError((onError) {
      print(onError.toString());
    });
    return result;
  }

  Future<bool> get_language(var token) async {
    bool result = false;
    await http.get(languageUrl, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        LanguageResponse = response['subjects'];
        result = true;
      } else {
        result = false;
      }
    }).catchError((onError) {
      result = false;
      print(onError.toString());
    });
    return result;
  }

  Future<bool> get_math(var token) async {
    bool result = false;
    await http.get(mathUrl, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        MathResponse = response['subjects'];
        result = true;
      } else {
        result = false;
      }
    }).catchError((onError) {
      result = false;
      print(onError.toString());
    });
    return result;
  }

  Future<bool> get_lessons_by_id(var token, int id) async {
    bool result = false;
    var url = Uri.parse(
        APIs.server + APIs.get_lesons_by_id_subject + '?Idsubject=$id');
    await http.get(url, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        lessonsById = response['lessons'];
        result = true;
      } else {
        result = false;
      }
    }).catchError((onError) {
      result = false;
      print(onError.toString());
    });
    return result;
  }

  Future<bool> get_courses(var token) async {
    bool result = false;
    await http.get(get_online, headers: {
      'token': token,
      'Accept': 'application/json',
    }).then((value) {
      var response = jsonDecode(value.body);
      if (value.statusCode == 200) {
        courses = response['online'];
        result = true;
      } else {
        result = false;
      }
    }).catchError((onError) {
      result = false;
      print(onError.toString());
    });
    return result;
  }
}
