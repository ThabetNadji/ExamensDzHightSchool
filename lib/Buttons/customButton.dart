import 'package:flutter/material.dart';
import 'package:myEduApp/CourseProcessing/showCourses.dart';
import 'package:myEduApp/EndEduc/showCoursesEnd.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

// ignore: must_be_immutable
class CustomBTN extends StatelessWidget {
  String courseName, years, level, sp, yearX;
  IconData icon;
  CustomBTN(
      this.courseName, this.icon, this.years, this.level, this.sp, this.yearX);

  // ignore: unused_element
  void _showAlert(BuildContext context) {
    QuickAlert.show(
        customAsset: 'assets/images/error_message.png',
        context: context,
        type: QuickAlertType.success,
        //titleColor: Color.fromARGB(255, 0, 110, 4),
        title: 'Opps ...',
        textColor: Color.fromARGB(255, 246, 19, 3),
        text: ' لم تقم بإختيار الشعبية التي تدرسها ',
        confirmBtnText: 'OK',
        backgroundColor: Colors.white60,
        confirmBtnColor: Color.fromARGB(255, 246, 19, 3));
  }

  void _showAlert2(BuildContext context) {
    print('object');
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              content: RichText(
                text: TextSpan(
                  children: [
                    WidgetSpan(
                      child: Icon(Icons.mood_bad_sharp,
                          size: MediaQuery.of(context).size.width * 0.06),
                    ),
                    TextSpan(
                        text: "قم بإختيار السنة التي تريد عرض مواضيعها",
                        style: TextStyle(
                            color: Colors.orange,
                            fontSize: MediaQuery.of(context).size.width * 0.06,
                            fontFamily: 'Kufi',
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.all(8),
        width: 130,
        height: 45,
        // ignore: deprecated_member_use
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            //primary: Color.fromARGB(255, 22, 133, 66),
            primary: Colors.green[900],
            onPrimary: const Color(0xFF63d471),
          ),
          onPressed: () {
            if (sp == 'noChanged') {
              _showAlert(context);
            } else {
              if (yearX == '' && years == 'bac') {
                _showAlert2(context);
              } else {
                if (years == 'Bac') {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) =>
                              showCoursesEnd(courseName, years, sp, yearX)));
                } else {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (BuildContext context) =>
                              ShowCourses(courseName, years, level, sp)));
                }
              }
            }
          },
          label: Text(
            courseName,
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Kufi',
                fontSize: 10,
                fontWeight: FontWeight.bold),
          ),
          icon: Icon(
            icon,
            color: Colors.white,
          ),
        ));
  }
}
