import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/informations/infromations_controller.dart';

class TeacherScheduleDaysWidget extends StatelessWidget {
  final width;
  final height;

  TeacherScheduleDaysWidget(this.width, this.height);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: height * .05),
      child: SizedBox(
        width: width * 0.9,
        height: height * .1,
        child: GetBuilder<InformationsController>(
          builder: (_controller) => FittedBox(
            child: FittedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: _controller.days_background[0],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        await _controller.change_days_color(
                          0,
                        );
                        await _controller.get_update_teacher_days('Sun');
                        _controller.selectedDay = 'Sun';
                      },
                      child: Text(
                        'Sun'.tr,
                        style: TextStyle(
                          color: _controller.days_Texts[0],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _controller.days_background[1],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        await _controller.change_days_color(
                          1,
                        );
                        await _controller.get_update_teacher_days('Mon');
                        _controller.selectedDay = 'Mon';
                      },
                      child: Text(
                        'Mon'.tr,
                        style: TextStyle(
                          color: _controller.days_Texts[1],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _controller.days_background[2],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        await _controller.change_days_color(
                          2,
                        );
                        await _controller.get_update_teacher_days('Tues');
                        _controller.selectedDay = 'Tues';
                      },
                      child: Text(
                        'Teus'.tr,
                        style: TextStyle(
                          color: _controller.days_Texts[2],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _controller.days_background[3],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        await _controller.change_days_color(3);
                        await _controller.get_update_teacher_days('Wed');
                        _controller.selectedDay = 'Wed';
                      },
                      child: Text(
                        'Wed'.tr,
                        style: TextStyle(
                          color: _controller.days_Texts[3],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: _controller.days_background[4],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextButton(
                      onPressed: () async {
                        await _controller.change_days_color(4);
                        await _controller.get_update_teacher_days('Thur');
                        _controller.selectedDay = 'Thur';
                      },
                      child: Text(
                        'Thur'.tr,
                        style: TextStyle(
                          color: _controller.days_Texts[4],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
