import "package:get/get.dart";

import "../lessons/lessons_controller.dart";

class LessonsDependencies implements Bindings {
  @override
  void dependencies() {
    Get.put<LessonsController>(LessonsController());
  }
}
