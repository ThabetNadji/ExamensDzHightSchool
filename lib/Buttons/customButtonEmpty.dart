import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import '../PDFreader/quotations.dart';

// ignore: must_be_immutable
class CustomButtonEmpty extends StatelessWidget {
  String courseName;
  IconData icon;
  String years;
  var random = Random();
  quotations _quotaion = new quotations();
  CustomButtonEmpty(this.courseName, this.icon, this.years);

  // ignore: unused_element
  void _showAlert(BuildContext context) {
    String writedQutaiton =
        _quotaion.getQutation(random.nextInt(_quotaion.getLenght()));
    QuickAlert.show(
        //customAsset: 'assets/images/error_message.png',
        context: context,
        type: QuickAlertType.success,
        //titleColor: Color.fromARGB(255, 0, 110, 4),
        title: 'حكمة اليوم',
        textColor: Color.fromARGB(255, 7, 102, 35),
        text: writedQutaiton,
        confirmBtnText: 'OK',
        backgroundColor: Colors.white60,
        confirmBtnColor: Color.fromARGB(255, 7, 102, 35));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.all(8),
        width: 130,
        height: 45,
        // ignore: deprecated_member_use
        child: ElevatedButton.icon(
          label: Text(
            courseName,
            style: TextStyle(color: Colors.white),
          ),
          icon: Icon(
            icon,
            color: Colors.white,
          ),
          style: ElevatedButton.styleFrom(
            //primary: Color.fromARGB(255, 22, 133, 66),
            primary: Colors.green[900],
            onPrimary: const Color(0xFF63d471),
          ),
          onPressed: () {
            _showAlert(context);
          },
        ));
  }
}
