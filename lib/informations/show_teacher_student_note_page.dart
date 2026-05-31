import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import './infromations_controller.dart';
import '../library/widgets_library.dart';

class ShwoTeacherStudentNotePage extends StatefulWidget {
  @override
  State<ShwoTeacherStudentNotePage> createState() =>
      _ShwoTeacherStudentNotePageState();
}

class _ShwoTeacherStudentNotePageState
    extends State<ShwoTeacherStudentNotePage> {
  InformationsController _controller = Get.find();
  List list = Get.arguments;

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
        leading: InkWell(
          child: Icon(Icons.add),
          onTap: () {
            _controller.add_student_notice(
              moreInfo,
              _controller.students_list[list[0]]['Student_Name'],
              _controller.students_list[list[0]]['Student_Id'],
            );
          },
        ),
        title: FittedBox(
          child: Text(_controller.students_list[list[0]]['Student_Name']),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () => _controller.getTeacherStudetnNote(
            _controller.students_list[list[0]]['Student_Id']),
        child: FutureBuilder(
          future: _controller.getTeacherStudetnNote(
              _controller.students_list[list[0]]['Student_Id']),
          builder: (context, snapshot) => _controller.isLoading1
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : _controller.teacher_student_note.isEmpty
                  ? SizedBox(
                      width: moreInfo.width,
                      height: moreInfo.height * .78,
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text(
                              'Nothing to show'.tr,
                              style: TextStyle(
                                  fontSize: 20, fontFamily: 'new_project_font'),
                            ),
                            Image.asset('assets/images/Work time-pana.png'),
                          ],
                        ),
                      ),
                    )
                  : GetBuilder<InformationsController>(
                      builder: (contrller) => Container(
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
                              onLongPress: () async {
                                SharedPreferences t =
                                    await SharedPreferences.getInstance();
                                _controller.ensurDeleteNote(
                                    _controller.teacher_student_note[index]
                                        ['Note_Id'],
                                    index);
                              },
                              trailing: FittedBox(
                                child: Icon(
                                  CupertinoIcons.info_circle_fill,
                                  color: Colors.orange.withOpacity(.5),
                                ),
                              ),
                              style: ListTileStyle.drawer,
                              title: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      child: Text(
                                          '${_controller.teacher_student_note[index]['Note']}',
                                          style: TextStyle(
                                              overflow: TextOverflow.ellipsis,
                                              fontWeight: FontWeight.bold)),
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: Row(
                                children: [
                                  Text(
                                    'teacher: '.tr,
                                  ),
                                  Text(
                                    '${_controller.teacher_student_note[index]['Note_teacher']}',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          itemCount: _controller.teacher_student_note.length,
                        ),
                      ),
                    ),
        ),
      ),
    );
  }
}
