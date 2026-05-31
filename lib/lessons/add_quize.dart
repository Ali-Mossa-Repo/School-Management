import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/library/widgets_library.dart';
import '../widget/appbar.dart';
import './lessons_controller.dart';

class AddQuize extends StatefulWidget {
  @override
  State<AddQuize> createState() => _AddQuizeState();
}

class _AddQuizeState extends State<AddQuize>
    with SingleTickerProviderStateMixin {
  LessonsController _controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      floatingActionButton: _controller.quizes.length < 5
          ? SizedBox(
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
                  Get.toNamed('/add_quize_question')!.then(
                    (value) => setState(() {}),
                  );
                },
              ),
            )
          : null,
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
        title: Text('Quize'.tr),
        //ImageWidget(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: SafeArea(
          child: ListView.builder(
        physics: BouncingScrollPhysics(),
        itemCount: _controller.quizes.length,
        itemBuilder: (context, index) {
          return GetBuilder<LessonsController>(
            builder: (_controller) => Container(
              margin: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.deepOrange.withOpacity(.8),
                  borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                title: Column(
                  children: [
                    GestureDetector(
                      onDoubleTap: () {
                        Get.toNamed('/add_quize_question', arguments: {
                          'quesion': _controller.quizes[index]['quesion'],
                          'first_choice': _controller.quizes[index]
                              ['first_choice'],
                          'second_choice': _controller.quizes[index]
                              ['second_choice'],
                          'third_choice': _controller.quizes[index]
                              ['third_choice'],
                          'answer': _controller.quizes[index]['answer'],
                          'index': index
                        })!
                            .then((_) => _controller.update());
                      },
                      onLongPress: () {
                        _controller
                            .delete_quize(index, context)
                            .then((value) => setState(() {}));
                      },
                      child: Container(
                        constraints:
                            BoxConstraints(maxWidth: moreInfo.width * .8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SizedBox(
                              width: 10,
                            ),
                            Container(
                              width: moreInfo.width * .7,
                              constraints:
                                  BoxConstraints(maxWidth: moreInfo.width * .6),
                              child: Text(
                                _controller.quizes[index]['quesion'],
                                overflow: TextOverflow.ellipsis,
                                softWrap: true,
                                style: TextStyle(
                                  fontFamily: 'new_project_font',
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                await _controller.show_quize_info(index);
                              },
                              icon: !_controller.show_detials[index].value
                                  ? Icon(
                                      CupertinoIcons.chevron_down,
                                      color: Colors.white,
                                    )
                                  : Icon(
                                      CupertinoIcons.chevron_up,
                                      color: Colors.white,
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (_controller.show_detials[index].value)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: moreInfo.width * .05,
                              ),
                              Text(
                                '-first choice:'.tr,
                                style: TextStyle(
                                  color: Colors.white.withOpacity(.9),
                                ),
                                softWrap: true,
                              ),
                              SizedBox(
                                width: moreInfo.width * .3,
                                child: Text(
                                  '${_controller.quizes[index]['first_choice']}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: moreInfo.width * .05,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: moreInfo.width * .06,
                              ),
                              Text(
                                '-second choice:'.tr,
                                style: TextStyle(
                                    color: Colors.white.withOpacity(.9)),
                                softWrap: true,
                              ),
                              SizedBox(
                                width: moreInfo.width * .3,
                                child: Text(
                                  '${_controller.quizes[index]['second_choice']}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: moreInfo.width * .06,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: moreInfo.width * .04,
                              ),
                              Text(
                                '-third choice:'.tr,
                                style: TextStyle(
                                    color: Colors.white.withOpacity(.9)),
                                softWrap: true,
                              ),
                              SizedBox(
                                width: moreInfo.width * .3,
                                child: Text(
                                  '${_controller.quizes[index]['third_choice']}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: moreInfo.width * .05,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: moreInfo.width * .04,
                              ),
                              Text(
                                '-the answer:'.tr,
                                style: TextStyle(
                                    color: Colors.white.withOpacity(.9)),
                                softWrap: true,
                              ),
                              SizedBox(
                                width: moreInfo.width * .3,
                                child: Text(
                                  '${_controller.quizes[index]['answer'].toString().substring(8)}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: moreInfo.width * .05,
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          )
                        ],
                      )
                  ],
                ),
              ),
            ),
          );
        },
      )),
    );
  }
}
