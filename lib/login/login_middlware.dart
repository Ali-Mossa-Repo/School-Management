import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';

class LoginMiddlware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? rout) {
    if (mainShared!.getString('token') != null) {
      if (mainShared!.getString('type') == 'student')
        return RouteSettings(name: '/student_home_page');
      else if (mainShared!.getString('type') == 'teacher')
        return RouteSettings(name: '/teacher_home_page');
      else
        return RouteSettings(name: '/parent_home_page');
    } else
      return null;
  }
}
