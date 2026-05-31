import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:new_team_project/informations/infromations_controller.dart';
import 'package:new_team_project/main.dart';

import '../widget/appbar.dart';

class ViewFilePage extends StatefulWidget {
  @override
  State<ViewFilePage> createState() => _ViewFilePageState();
}

class _ViewFilePageState extends State<ViewFilePage> {
  final list = Get.arguments;
  InformationsController _controller = Get.find();
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: moreInfo.height * .1,
        title: FittedBox(
          child: Text(
            list[1],
            style: TextStyle(fontSize: 15),
          ),
        ),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(CupertinoIcons.arrow_turn_up_left),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      ),
      body: _controller.temp_file == null
          ? Center(
              child: Text(
              'Error had been occuredd'.tr,
              style: TextStyle(fontSize: 15),
            ))
          : FutureBuilder(
              future: _controller.get_file(list[0]),
              builder: (context, snapshot) => PDFView(
                filePath: list[0],
              ),
            ),
    );
  }
}
