import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';
import '../home/home_controller.dart';

class ImageWidget extends StatelessWidget {
  HomeController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final morinfo = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () => Get.toNamed('/profile_page'),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          FittedBox(
            child: SizedBox(
              width: morinfo.width * .22,
              height: morinfo.height * .22,
              child: CircleAvatar(
                backgroundColor: Colors.white70,
                child: GetBuilder<HomeController>(
                  builder: (controller) {
                    return SizedBox(
                        width: morinfo.width * .2,
                        height: morinfo.height * .2,
                        child: CircleAvatar(
                          backgroundColor: Colors.white70,
                          child: FadeInImage(
                              placeholder: AssetImage(
                                'assets/images/Work time-pana.png',
                              ),
                              image: AssetImage(
                                controller.image,
                              )),
                        ));
                  },
                ),
              ),
            ),
          ),
          const SizedBox(
            width: 10,
          ),
          Obx(
            () => Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _controller.name.value,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontFamily: 'new_project_font',
                    ),
                  ),
                  if (mainShared!.getString('type') == 'student')
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Class: '.tr,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontFamily: 'new_project_font',
                              ),
                            ),
                            Text(
                              '${_controller.studentClass}',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontFamily: 'new_project_font',
                              ),
                            )
                          ],
                        ),
                        const SizedBox(
                          //  width: 10,
                          child: Text(
                            '|',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'Sec: '.tr,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontFamily: 'new_project_font',
                              ),
                            ),
                            Text(
                              '${_controller.section}',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontFamily: 'new_project_font',
                              ),
                            )
                          ],
                        ),
                      ],
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
