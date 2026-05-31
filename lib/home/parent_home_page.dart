import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../library/widgets_library.dart';
import '../drawer/drawer.dart';
import '../home/home_controller.dart';

class ParentHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    HomeController _controller = Get.find();

    final morinfo = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        flexibleSpace: AppBarWidget(),
        toolbarHeight: morinfo.height * .2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        leading: const SizedBox(),
        centerTitle: true,
        title: ImageWidget(),
      ),

      endDrawer: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: const SideDrawer(),
      ),
      // endDrawerEnableOpenDragGesture: false,
      drawerScrimColor: Colors.white.withOpacity(.1),

      body: FutureBuilder(
        future: _controller.getInfo(),
        builder: (context, snapshot) => SizedBox(
          height: morinfo.height * .8,
          width: morinfo.width,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(
                decelerationRate: ScrollDecelerationRate.normal),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  height: morinfo.height * .02,
                ),
                //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
                InkWell(
                  onTap: () {
                    Get.toNamed('/news_page');
                  },
                  child: SizedBox(
                    width: morinfo.width * .9,
                    height: morinfo.height * .3,
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      color: const Color.fromRGBO(188, 230, 255, .8),
                      elevation: 7,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: morinfo.width * .4,
                                height: morinfo.height * .4,
                                child: Image.asset(
                                    'assets/images/Taking notes-rafiki.png'),
                              ),
                              Obx(
                                () => Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Center(
                                        child: _controller.temp.value
                                            ? const CircularProgressIndicator(
                                                color: Colors.white,
                                              )
                                            : SizedBox(
                                                width: MediaQuery.of(context)
                                                        .size
                                                        .width *
                                                    .4,
                                                child: !_controller.news.isEmpty
                                                    ? Text(
                                                        '${_controller.news[0]['title']}...',
                                                        softWrap: true,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 8,
                                                        style: TextStyle(
                                                          inherit: false,
                                                          fontFamily:
                                                              'new_project_font',
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontSize: _controller
                                                                  .temp.value
                                                              ? 15
                                                              : 18,
                                                          color: _controller
                                                                  .temp.value
                                                              ? Colors.black54
                                                              : Colors.red
                                                                  .withOpacity(
                                                                      0.9),
                                                        ),
                                                      )
                                                    : Text(
                                                        _controller.response),
                                              ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ]),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),

                Container(
                  height: morinfo.height * .8,
                  child: GridView.builder(
                    itemCount: 0,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      childAspectRatio: 3 / 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 20,
                      mainAxisExtent: 80,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius:
                                BorderRadius.all(Radius.circular(30))),
                        child: GridTile(
                          footer: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.circular(20),
                                ),
                                color: Colors.white38),
                            child: const Text(
                              'Child',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  inherit: false,
                                  fontFamily: 'new_project_font',
                                  color: Colors.black),
                            ),
                          ),
                          child: const Icon(CupertinoIcons.person),
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
