import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:new_team_project/main.dart';
import '../library/widgets_library.dart';
import '../home/home_controller.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final moreinfo = MediaQuery.of(context).size;
    HomeController _controller = Get.find();
    return Drawer(
      width: moreinfo.width * .8,
      child: SingleChildScrollView(
          child: Column(
        children: [
          top(
            moreinfo.height * .35,
            moreinfo.height * .2,
            moreinfo.width * .5,
          ),
          menu(
            moreinfo.height * .6,
          )
        ],
      )),
    );
  }
}

class top extends StatelessWidget {
  final height;
  final pictureHeight;
  final pictureWidth;
  top(this.height, this.pictureHeight, this.pictureWidth);
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Container(
      width: moreInfo.width,
      padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: const BoxDecoration(
          color: ColorsInfo.mainColor,
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30))),
      height: height,
      child: Column(
        children: [
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: pictureHeight * 1.1,
            width: pictureWidth * 1.1,
            child: CircleAvatar(
              backgroundColor: Colors.white60,
              child: GetBuilder<HomeController>(builder: (controller) {
                return SizedBox(
                  width: moreInfo.width,
                  child: ImageWidget2(),
                );
              }),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}

class menu extends StatelessWidget {
  final height;
  menu(this.height);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(5),
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          InkWell(
            onTap: () {
              Get.toNamed('/profile_page');
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.deepOrangeAccent.withAlpha(20),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                title: Text(
                  'profile'.tr,
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'new_project_font',
                    color: Colors.blue.withOpacity(.8),
                  ),
                ),
                trailing: Icon(
                  CupertinoIcons.person_alt_circle,
                  color: Colors.blue.withOpacity(.5),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Get.toNamed('/setting_page');
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.deepOrange.withAlpha(20),
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                title: Text(
                  'settings'.tr,
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'new_project_font',
                    color: Colors.black.withOpacity(.8),
                  ),
                ),
                trailing: Icon(
                  CupertinoIcons.gear_alt_fill,
                  color: Colors.black.withOpacity(.5),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Get.toNamed('/about_us_page');
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent.withAlpha(20),
                  borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                title: Text(
                  'about us'.tr,
                  style: TextStyle(
                    fontFamily: 'new_project_font',
                    fontSize: 15,
                    color: Colors.green.withOpacity(0.8),
                  ),
                ),
                trailing: Icon(
                  Icons.info,
                  color: Colors.green.withOpacity(0.5),
                ),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              Get.toNamed('/contact_us_page');
            },
            child: Container(
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Colors.deepOrangeAccent.withAlpha(20),
                  borderRadius: BorderRadius.circular(20)),
              child: ListTile(
                title: Text(
                  'contact us'.tr,
                  style: TextStyle(
                    fontSize: 15,
                    fontFamily: 'new_project_font',
                    color: Colors.purple.withOpacity(0.8),
                  ),
                ),
                trailing: Icon(
                  Icons.contact_phone,
                  color: Colors.purple.withOpacity(.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
