import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/home_controller.dart';
import '../library/widgets_library.dart';

class NewsPage extends StatelessWidget {
  HomeController _controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final morinfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        flexibleSpace: AppBarWidget(),
        toolbarHeight: morinfo.height * .2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
        primary: true,
        leading: const SizedBox(),
        title: GestureDetector(
          child: ImageWidget(),
          onTap: () => Get.toNamed('/profile_page'),
        ),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _controller.getInfo,
        child: Container(
          height: morinfo.height,
          width: morinfo.width,
          child: !_controller.news.isEmpty
              ? GetBuilder<HomeController>(
                  builder: (_controller) => ListView.builder(
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.deepOrange),
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        margin: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  _controller.news[index]['title'],
                                  style: TextStyle(color: Colors.deepOrange),
                                )
                              ],
                            ),
                            Container(
                              constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 8),
                              child: Center(
                                  child: Text(
                                _controller.news[index]['description'],
                                // style: TextStyle(fontSize: 12),
                              )),
                            ),
                            SizedBox(
                              height: 5,
                            ),
                            FittedBox(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'start at :${_controller.news[index]['start']}',
                                    style: TextStyle(color: Colors.grey),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Text(
                                    'end at :${_controller.news[index]['end_time']}',
                                    style: TextStyle(color: Colors.grey),
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    },
                    itemCount: _controller.news.length,
                  ),
                )
              : Image.asset('assets/images/No_connection-pana.png'),
        ),
      ),
    );
  }
}
