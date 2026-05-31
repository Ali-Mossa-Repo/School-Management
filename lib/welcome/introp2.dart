import 'package:flutter/material.dart';

// ignore: camel_case_types
class introp2 extends StatelessWidget {
  const introp2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.blueAccent[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              width: double.infinity,
            ),
            Container(
              height: 350,
              child: Image.asset(
                "images/Thesis-rafiki.png",
                fit: BoxFit.fitHeight,
              ),
            ),
            Container(
              height: 300,
              width: 300,
              decoration: const BoxDecoration(
                color: Color(0xff407bff),
                borderRadius: BorderRadius.all(Radius.circular(15)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text(
                    "as a student ",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.w500),
                  ),
                  Text(
                    "keep up the letest news in your school     tidy your ideas ",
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
