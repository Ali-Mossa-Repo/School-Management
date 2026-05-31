import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../subjects/subjects_controller.dart';
import '../subjects/view_file_page.dart';
import '../subjects/view_quize_page.dart';
import '../library/widgets_library.dart';

class ViewFileandQuize extends StatefulWidget {
  @override
  State<ViewFileandQuize> createState() => _ViewFileandQuizeState();
}

class _ViewFileandQuizeState extends State<ViewFileandQuize> {
  SubjectsController _controller = Get.find();
  var list = Get.arguments;
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        flexibleSpace: AppBarWidget(),
        toolbarHeight: moreInfo.height * .12,
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        leading: SizedBox(),
        title: FittedBox(
          child: Text(
            'Lessons'.tr,
            style: TextStyle(fontSize: 15),
          ),
        ),
      ),
      body: _controller.lessons_list.isEmpty
          ? SizedBox(
              width: moreInfo.width,
              height: moreInfo.height * .78,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'there is no lessons'.tr,
                    style:
                        TextStyle(fontSize: 20, fontFamily: 'new_project_font'),
                  ),
                  Image.asset('assets/images/Thesis-rafiki.png'),
                ],
              ),
            )
          : FutureBuilder(
              future: _controller.get_lessons_by_id(list[0]),
              builder: (context, _) => Column(
                children: [
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: moreInfo.width * .9,
                        height: moreInfo.height * .3,
                        child: GridView(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 3 / 3,
                            crossAxisSpacing: 15,
                            mainAxisSpacing: 20,
                            mainAxisExtent: 80,
                          ),
                          children: [
                            GestureDetector(
                              onTap: () async {
                                Get.to(
                                  ViewLessonsFilePage(),
                                  arguments: [
                                    _controller.lessons_list[0]['Lesson_file'],
                                    _controller.lessons_list[0]['Lesson_Title'],
                                  ],
                                );
                              },
                              child: Hero(
                                tag: 'file',
                                child: Container(
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: Colors.purple.withOpacity(.5),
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
                                        'file'.tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            inherit: false,
                                            fontFamily: 'new_project_font',
                                            color: Colors.black),
                                      ),
                                    ),
                                    child: const Icon(
                                        CupertinoIcons.doc_text_fill),
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () =>
                                  Get.to(ViewQuizePage(), arguments: 0),
                              child: Hero(
                                tag: 'Quizes',
                                child: Container(
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(.5),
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
                                        'Quize'.tr,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            inherit: false,
                                            fontFamily: 'new_project_font',
                                            color: Colors.black),
                                      ),
                                    ),
                                    child: const Icon(Icons.text_snippet_sharp),
                                  ),
                                ),
                              ),
                            ),
                          ],
                          primary: false,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
