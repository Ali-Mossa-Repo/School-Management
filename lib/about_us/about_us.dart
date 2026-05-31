import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../library/widgets_library.dart';

class AboutUs extends StatelessWidget {
  const AboutUs({super.key});

  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30)),
        ),
        flexibleSpace: AppBarWidget(),
        toolbarHeight: moreInfo.height * .15,
        title: FittedBox(
          child: Text(
            'About us',
            style: TextStyle(
              fontSize: 15,
              fontFamily: 'new_project_font',
            ),
          ),
        ),
        centerTitle: true,
        leading: SizedBox(),
        actions: [
          IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(CupertinoIcons.arrow_turn_up_left),
          ),
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
              child: Text(
                'Hello and welcome in our application it helps you to keep in contact with your school and have all information you need without searching the internet without opserving \n and we wish you have alot of advantages.',
                style: TextStyle(overflow: TextOverflow.clip, fontSize: 15),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Center(
                child: InkWell(
              onTap: () async {
                final url = await Uri(path: 'pub.dev', scheme: 'https');
                if (await canLaunchUrl(url)) launchUrl(url);
              },
              child: Text(
                'Visite our site for more informatoin.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.blue,
                  inherit: true,
                ),
              ),
            )),
          )
        ],
      ),
    );
  }
}
