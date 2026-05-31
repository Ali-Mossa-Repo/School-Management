import 'package:flutter/material.dart';

class ChatAppBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final morinfo = MediaQuery.of(context).size;
    return Stack(
      children: [
        Positioned(
          bottom: morinfo.height * .06,
          right: morinfo.width * .55,
          child: Container(
            height: morinfo.height * .7,
            width: morinfo.width * .7,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white38, width: 2),
              borderRadius: BorderRadius.circular(200),
            ),
          ),
        ),
        Positioned(
          bottom: morinfo.height * .09,
          right: morinfo.width * .6,
          child: Container(
            height: morinfo.height * .65,
            width: morinfo.width * .65,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white38, width: 2),
              borderRadius: BorderRadius.circular(200),
            ),
          ),
        ),
        Positioned(
          top: morinfo.height * .02,
          left: morinfo.width * .8,
          child: SizedBox(
            height: morinfo.height * .4,
            width: morinfo.width * .4,
            child: const CircleAvatar(
              backgroundColor: Colors.white38,
            ),
          ),
        ),
      ],
    );
  }
}
