import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/subjects/subjects_controller.dart';

class ChoiceWidget extends StatelessWidget {
  int index;
  double heigth;
  double width;
  String _text;
  ChoiceWidget(
    this.heigth,
    this.width,
    this.index,
    this._text,
  );
  SubjectsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _controller.change_choice_color(index),
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: Colors.deepOrange,
        ),
        height: heigth * .15,
        width: width * .3,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _text,
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GetBuilder<SubjectsController>(
                  builder: (controller) {
                    print(
                      controller.color[index],
                    );
                    return Container(
                      width: width * .03,
                      height: heigth * .02,
                      decoration: BoxDecoration(
                        color: controller.color[index],
                        borderRadius: BorderRadius.circular(1000),
                      ),
                    );
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
