import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../widget/appbar.dart';
import '../widget/colors.dart';
import './subjects_controller.dart';
import 'lessons_view_page.dart';

class LanguagePage extends StatelessWidget {
  SubjectsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'language_page',
      child: Scaffold(
        appBar: AppBar(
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
          title: Text(
            'Language lessons'.tr,
          ),
        ),
        body: SafeArea(
          child: FutureBuilder(
            future: controller.get_language_lessons(),
            builder: (context, snapshot) => RefreshIndicator(
              onRefresh: () => controller.get_language_lessons(),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                child: controller.isLoading
                    ? Center(
                        child: CircularProgressIndicator(
                            color: ColorsInfo.mainColor),
                      )
                    : controller.language_list.isEmpty
                        ? SizedBox(
                            width: moreInfo.width,
                            height: moreInfo.height * .78,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'there is no lessons'.tr,
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontFamily: 'new_project_font'),
                                ),
                                Image.asset('assets/images/Thesis-rafiki.png'),
                              ],
                            ),
                          )
                        : Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 20, vertical: 20),
                            child: GridView.builder(
                              itemCount: controller.language_list.length,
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
                                  Get.to(ViewLessonsPage(), arguments: [
                                    controller.language_list[index]
                                        ['subject_id']
                                  ]);
                                },
                                child: Container(
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: Colors.orange.withOpacity(.5),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: GridTile(
                                    footer: SizedBox(
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.vertical(
                                              bottom: Radius.circular(20),
                                            ),
                                            color: Colors.white38),
                                        child: Text(
                                          '${controller.language_list[index]['subject_name']}',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'new_project_font',
                                          ),
                                        ),
                                      ),
                                    ),
                                    child:
                                        const Icon(Icons.content_paste_search),
                                  ),
                                ),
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
