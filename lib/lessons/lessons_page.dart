import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './lessons_controller.dart';
import '../library/widgets_library.dart';

class TeacherLessosnsPage extends StatelessWidget {
  LessonsController _controller = Get.find();
  final list = Get.arguments;

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButton: SizedBox(
        height: moreInfo.height * .1,
        width: moreInfo.height * .1,
        child: ElevatedButton(
          style: ButtonStyle(
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(1000)),
              ),
            ),
          ),
          child: Icon(Icons.add),
          onPressed: () {
            Get.toNamed(
              '/add_lessons_page',
              arguments: [list[0], list[1]],
            );
          },
        ),
      ),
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
          '${list[2]}',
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
          future: _controller.getTeacherLessons(list[0], list[1]),
          builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () async {
              await _controller.getTeacherLessons(list[0], list[1]);
            },
            child: _controller.isLoading2
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : _controller.teacher_lessons_list.isEmpty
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
                          itemCount: _controller.teacher_subjects_list.length,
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
                              print('${list[0]}');
                            },
                            onLongPress: () {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  content: Text('Are you sure ?'.tr),
                                  actions: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        ElevatedButton(
                                          onPressed: () {
                                            Get.close(1);

                                            _controller
                                                .deleteLesson(
                                                    _controller
                                                            .teacher_lessons_list[
                                                        index]['Lesson_Id'],
                                                    context)
                                                .catchError(
                                              (onError) {
                                                showDialog(
                                                    context: context,
                                                    builder: (_) {
                                                      return AlertDialog(
                                                        title: Text('Error'.tr),
                                                        content: Text(
                                                            onError.toString()),
                                                        contentTextStyle:
                                                            TextStyle(
                                                          color: Colors.red
                                                              .withOpacity(.8),
                                                          fontSize: 15,
                                                          fontFamily:
                                                              'new_project_font',
                                                        ),
                                                        titleTextStyle:
                                                            const TextStyle(
                                                          color: Colors.red,
                                                          fontSize: 20,
                                                          fontFamily:
                                                              'new_project_font',
                                                        ),
                                                        actions: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              ElevatedButton(
                                                                onPressed: () {
                                                                  Get.close(1);
                                                                },
                                                                child: Text(
                                                                    'OK'.tr),
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      );
                                                    });
                                              },
                                            );
                                          },
                                          child: Text('Yes'.tr),
                                        ),
                                        ElevatedButton(
                                            onPressed: () {
                                              Get.close(1);
                                            },
                                            child: Text('No')),
                                      ],
                                    ),
                                  ],
                                  title: Text(
                                    'Confirme'.tr,
                                  ),
                                  contentTextStyle: TextStyle(
                                    color: Colors.red.withOpacity(.8),
                                    fontSize: 15,
                                    fontFamily: 'new_project_font',
                                  ),
                                  titleTextStyle: const TextStyle(
                                    color: Colors.red,
                                    fontSize: 20,
                                    fontFamily: 'new_project_font',
                                  ),
                                ),
                              );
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
                                    'lessons'.tr,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontFamily: 'new_project_font',
                                      fontSize: 10,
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
        ),
      ),
    );
  }
}
