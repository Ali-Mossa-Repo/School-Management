import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class TeachersPage extends GetView<InformationsController> {
  const TeachersPage({super.key});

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
              'Teachers names'.tr,
            ),
          )),
      body: FutureBuilder(
        future: controller.getTeacherList(),
        builder: (context, snapshot) => RefreshIndicator(
            onRefresh: () async {
              await controller.getTeacherList();
            },
            child: controller.isLoading
                ? Center(
                    child:
                        CircularProgressIndicator(color: ColorsInfo.mainColor),
                  )
                : controller.teacher_list.isEmpty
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
                        margin: EdgeInsets.only(top: 10, bottom: 10),
                        child: ListView.builder(
                          physics: BouncingScrollPhysics(),
                          itemBuilder: (context, index) => Container(
                            margin: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.05),
                              border: Border.all(
                                  color: Colors.grey.withOpacity(.8),
                                  width: 1,
                                  strokeAlign: BorderSide.strokeAlignInside),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: ListTile(
                              onTap: () => controller.showTeacherDetails(
                                  context,
                                  index,
                                  moreInfo.height,
                                  moreInfo.width),
                              onLongPress: () async {
                                controller.tel_sms(controller
                                    .teacher_list[index]['teacher_phone']);
                              },
                              trailing: FittedBox(
                                child: Icon(
                                  CupertinoIcons.person_solid,
                                  color: Colors.orange.withOpacity(.5),
                                ),
                              ),
                              style: ListTileStyle.drawer,
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    '${controller.teacher_list[index]['teacher_Name']}',
                                    style: TextStyle(
                                      overflow: TextOverflow.ellipsis,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    ' ${controller.teacher_list[index]['teacher_Specialization']}',
                                    style: TextStyle(
                                      color: Colors.black.withOpacity(.5),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Row(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        'phone: '.tr,
                                        style: TextStyle(
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Text(
                                        '${controller.teacher_list[index]['teacher_phone']}',
                                        style: TextStyle(
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          itemCount: controller.teacher_list.length,
                        ),
                      )),
      ),
    );
  }
}
