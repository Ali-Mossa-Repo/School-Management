import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../subjects/view_file_and_quize.dart';
import './subjects_controller.dart';
import '../widget/appbar.dart';
import '../widget/colors.dart';

class ViewLessonsPage extends StatefulWidget {
  @override
  State<ViewLessonsPage> createState() => _ViewLessonsPageState();
}

class _ViewLessonsPageState extends State<ViewLessonsPage> {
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
          ),
        ),
      ),
      body: FutureBuilder(
        future: _controller.get_lessons_by_id(list[0]),
        builder: (context, snapshot) => RefreshIndicator(
          onRefresh: () => _controller.get_lessons_by_id(list[0]),
          child: _controller.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: ColorsInfo.mainColor),
                )
              : _controller.lessons_list.isEmpty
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
                            color: list[1],
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: Colors.grey.withOpacity(.8),
                                width: 1,
                                strokeAlign: BorderSide.strokeAlignInside),
                          ),
                          child: InkWell(
                            onTap: () async {
                              _controller
                                  .saveData(_controller.lessons_list[index],
                                      _controller.lessons_list[index])
                                  .then(
                                    (value) => Get.to(
                                      ViewFileandQuize(),
                                    ),
                                  );
                            },
                            child: ListTile(
                              trailing: Icon(
                                CupertinoIcons.book_solid,
                                color: Colors.green.withOpacity(.8),
                              ),
                              style: ListTileStyle.drawer,
                              title: Text(
                                '${_controller.lessons_list[index]['Lesson_Title']}',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text('Date: '.tr),
                                      Text(
                                          '${_controller.lessons_list[index]['Lesson_Year']}'),
                                    ],
                                  ),
                                  Text(
                                    _controller.lessons_list[index]
                                        ['Lesson_Description'],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                        itemCount: _controller.lessons_list.length,
                      ),
                    ),
        ),
      ),
    );
  }
}
