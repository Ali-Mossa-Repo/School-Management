import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/lessons/lessons_controller.dart';
import '../library/widgets_library.dart';

class ClassesPage extends StatelessWidget {
  LessonsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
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
          'Classes'.tr,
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
        future: _controller.getTeacherClasses(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () async {
            await _controller.getTeacherClasses();
          },
          child: _controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : _controller.teacher_classes_list.isEmpty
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
                        itemCount: _controller.teacher_classes_list.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 3 / 3,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 40,
                          mainAxisExtent: 90,
                        ),
                        itemBuilder: (context, index) => GestureDetector(
                          onTap: () async {
                            Get.toNamed('/show_sections', arguments: [
                              _controller.teacher_classes_list[index]['id'],
                              _controller.teacher_classes_list[index]
                                  ['Name_Class'],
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
                                child: Text(
                                  _controller.teacher_classes_list[index]
                                      ['Name_Class'],
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              ),
                              child: const Icon(Icons.content_paste_search),
                            ),
                          ),
                        ),
                      ),
                    ),
        ),
      )),
    );
  }
}
