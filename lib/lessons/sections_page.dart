import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './lessons_controller.dart';
import '../library/widgets_library.dart';

class TeacherSectionsPage extends StatelessWidget {
  LessonsController _controller = Get.find();
  final list = Get.arguments;
  @override
  Widget build(BuildContext context) {
    print(list);
    final indexn = list[0];

    final moreInfo = MediaQuery.of(context).size;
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
          list[1],
        ),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SafeArea(
        child: FutureBuilder(
          future: _controller.getTeacherSections(indexn),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () async {
              await _controller.getTeacherSections(indexn);
            },
            child: _controller.isLoading1
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : _controller.teacher_sections_list.isEmpty
                    ? SizedBox(
                        width: moreInfo.width,
                        height: moreInfo.height * .78,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Nothing to show'.tr,
                              style: TextStyle(
                                  fontSize: 20, fontFamily: 'new_project_font'),
                            ),
                            Image.asset('assets/images/Work time-pana.png'),
                          ],
                        ),
                      )
                    : Container(
                        margin:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        child: GridView.builder(
                          itemCount: _controller.teacher_sections_list.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 3 / 3,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 40,
                            mainAxisExtent: 90,
                          ),
                          itemBuilder: (context, index) => GestureDetector(
                            onTap: () {
                              Get.toNamed('/show_subjects', arguments: [
                                _controller.teacher_sections_list[index]['id'],
                                indexn,
                                _controller.teacher_sections_list[index]
                                    ['Name_Section'],
                              ]);
                            },
                            child: Container(
                              height: 70,
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(
                                    255, 100, 100, _controller.getRandom(.5)),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: GridTile(
                                footer: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.vertical(
                                        bottom: Radius.circular(20),
                                      ),
                                      color: Colors.white38),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        '${_controller.teacher_sections_list[index]['Name_Section']}',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'new_project_font',
                                        ),
                                      ),
                                      Text(
                                        '  section'.tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'new_project_font',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                child: const Icon(Icons.content_paste_search),
                              ),
                            ),
                          ),
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
