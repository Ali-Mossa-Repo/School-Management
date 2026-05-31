import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class ShowStudentNotesPage extends StatelessWidget {
  InformationsController controller = Get.find();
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
        title: Text(
          'Student notes'.tr,
        ),
      ),
      body: FutureBuilder(
        future: controller.getStudentNotes(),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () async {
            await controller.getStudentNotes();
          },
          child: controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : controller.student_notes.isEmpty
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
                          margin:
                              EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.grey.withOpacity(0.05),
                            border: Border.all(
                                color: Colors.grey.withOpacity(.8),
                                width: 1,
                                strokeAlign: BorderSide.strokeAlignInside),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            trailing: FittedBox(
                              child: Icon(
                                Icons.not_listed_location_rounded,
                                color: Colors.orange.withOpacity(.5),
                              ),
                            ),
                            style: ListTileStyle.drawer,
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                      '${controller.student_notes[index]['Note']}',
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                      )),
                                ),
                              ],
                            ),
                            subtitle: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'student:'.tr,
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      '${controller.student_notes[index]['Note_student']}',
                                      style: TextStyle(
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 10,
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'teacher:'.tr,
                                      style: TextStyle(
                                        color: Colors.black.withOpacity(.5),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Text(
                                      '${controller.student_notes[index]['Note_teacher']}',
                                      style: TextStyle(
                                        color: Colors.black.withOpacity(.5),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        itemCount: controller.student_notes.length,
                      ),
                    ),
        ),
      ),
    );
  }
}
