import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class LibraryPage extends GetView<InformationsController> {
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
                bottomRight: Radius.circular(30))),
        leading: SizedBox(),
        title: FittedBox(
          child: Text(
            'Library'.tr,
          ),
        ),
      ),
      body: FutureBuilder(
        future: controller.fun(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () => controller.fun(),
          child: Column(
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
                          onTap: () => Get.toNamed('/curriculum_page'),
                          child: Hero(
                            tag: 'curriculum',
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
                                    'Crriculum'.tr,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                child: const Icon(CupertinoIcons.book_solid),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.toNamed('/books_page'),
                          child: Hero(
                            tag: 'books',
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
                                    'Books'.tr,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                child: const Icon(Icons.menu_book_rounded),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.toNamed('/quizes_page'),
                          child: Hero(
                            tag: 'quizes',
                            child: Container(
                              height: 70,
                              decoration: BoxDecoration(
                                color: Colors.red.withOpacity(.5),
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
                                    'Quizes'.tr,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      inherit: false,
                                      fontFamily: 'new_project_font',
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                child:
                                    const Icon(CupertinoIcons.question_diamond),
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
      ),
    );
  }
}
