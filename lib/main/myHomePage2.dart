import 'package:flutter/material.dart';
import 'package:myEduApp/main/timaRemaing.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:myEduApp/main/CurvePainter.dart';
import 'cardHomeWidgetDark.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;

class myHomePage2 extends StatefulWidget {
  const myHomePage2({Key key}) : super(key: key);

  @override
  State<myHomePage2> createState() => _myHomePage2State();
}

class _myHomePage2State extends State<myHomePage2> {
  int estimateTs = DateTime(2024, 06, 12, 00, 00, 00).millisecondsSinceEpoch;
  String now = DateTime.now().year.toString();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Column(
                children: <Widget>[
                  SizedBox(
                    height: 30, //Use of SizedBox
                  ),
                  Container(
                    child: Column(
                      children: <Widget>[
                        timeRemaing(),
                        //Text('qdfqdsfsd'),
                        SizedBox(
                          height: 15, //Use of SizedBox
                        ),
                        cardHomeWidgetDark(
                            'assets/images/educ_re.png',
                            'مواضيع شهادة البكالوريا لسنوات الماضيه مع التصحيح النموذجي',
                            'Bac',
                            'Bac',
                            '3_high'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height / 24, //Use of SizedBox
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Column(
                children: [
                  InkWell(
                      child: Text('قيمنا على متجر التطبيقات',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/details?id=com.Secondaire.ExamensDZ')),
                  Image(
                    image: const AssetImage('assets/images/rating.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2,
                  ),
                ],
              ),
              Column(
                children: [
                  InkWell(
                      child: Text('إكتشف المزيد من تطبيقاتنا',
                          style: TextStyle(
                              fontFamily: 'Kufi',
                              fontSize: MediaQuery.of(context).size.width / 35,
                              fontWeight: FontWeight.bold)),
                      onTap: () => launch(
                          'https://play.google.com/store/apps/dev?id=5349427085100767597&pli=1')),
                  Image(
                    image:
                        const AssetImage('assets/images/google-play-badge.png'),
                    height: MediaQuery.of(context).size.height / 7,
                    width: MediaQuery.of(context).size.width / 2.5,
                  ),
                ],
              )
            ]),
            SizedBox(
              width: MediaQuery.of(context).size.width / 1.25,
              height: 5, //Use of SizedBox
              child: CustomPaint(
                size: const Size(200, 3),
                painter: CurvePainter(),
              ),
            ),
            Center(
                child: Text('$now  ExamensDZ  جميع الحقوق محفوظة    ',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontFamily: 'Kufi',
                        fontSize: MediaQuery.of(context).size.height * 0.012,
                        fontWeight: FontWeight.bold)))
          ],
        ),
      ),
    );
  }
}
