import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/lessons/lessons_controller.dart';
import 'package:new_team_project/widget/add_quize_widget.dart';
import 'package:new_team_project/widget/add_quize_widget_2.dart';

import '../widget/appbar.dart';

class AddQuizePage extends StatelessWidget {
  LessonsController _controller = Get.find();
  var arguments = Get.arguments;
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    print(arguments);
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        flexibleSpace: AppBarWidget(),
        toolbarHeight: moreInfo.height * .15,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        leading: const SizedBox(),
        centerTitle: true,
        title: Text(
          'Add Quize'.tr,
        ),
        //ImageWidget(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SafeArea(
        child: arguments != null
            ? AddQuizeWidget(moreInfo, _controller, arguments)
            : AddQuizeWidget2(moreInfo, _controller),
      ),
    );
  }
}
