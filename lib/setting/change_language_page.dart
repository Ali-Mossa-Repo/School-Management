import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/local/controller.dart';
import '../widget/appbar.dart';

class ChangeLanguagePage extends StatelessWidget {
  LocalController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: AppBarWidget(),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        leading: SizedBox(),
        toolbarHeight: moreInfo.height * .12,
        centerTitle: true,
        title: Text(
          'Change the language'.tr,
          style: TextStyle(fontFamily: 'new_project_font'),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SafeArea(
        child: Obx(
          () => Column(
            children: [
              RadioListTile(
                  value: 'en',
                  groupValue: _controller.language_code.value,
                  onChanged: (c) async {
                    _controller.language_code.value = c!;
                    await _controller.change_lang(c);
                  },
                  title: Text('English'.tr)),
              RadioListTile(
                value: 'ar',
                groupValue: _controller.language_code.value,
                onChanged: (c) async {
                  _controller.language_code.value = c!;
                  await _controller.change_lang(c);
                },
                title: Text('Arabic'.tr),
              )
            ],
          ),
        ),
      ),
    );
  }
}
