import 'package:flutter/material.dart';

// ignore: camel_case_types
class introp3 extends StatelessWidget {
  const introp3({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.greenAccent[200],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: double.infinity,
            ),
            Container(
              height: 350,
              child: Image.asset(
                "images/Seminar-bro.png",
                fit: BoxFit.fitHeight,
              ),
            ),
            Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                color: Color(0xff2db24f),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text(
                    "as a parent ",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "you can see your child performance ",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.black, fontSize: 20),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 122,
            )
          ],
        ),
      ),
    );
  }
}
