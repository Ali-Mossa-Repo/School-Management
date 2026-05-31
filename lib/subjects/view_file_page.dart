import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';

class ViewLessonsFilePage extends StatefulWidget {
  @override
  State<ViewLessonsFilePage> createState() => _ViewFilePageState();
}

class _ViewFilePageState extends State<ViewLessonsFilePage> {
  final list = Get.arguments;
  @override
  Widget build(BuildContext context) {
    final moreInfo = MediaQuery.of(context).size;
    return Hero(
      tag: 'file',
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: moreInfo.height * .1,
          title: FittedBox(
            child: Text(
              list[1],
              style: TextStyle(fontSize: 15),
            ),
          ),
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
        ),
        body: PDFView(
          enableSwipe: true,
          swipeHorizontal: true,
          filePath: list[0],
        ),
      ),
    );
  }
}
