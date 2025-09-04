import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../main/MyViewModel.dart';

class readerTheme extends StatelessWidget {
  const readerTheme({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var myViewModel = Provider.of<MyViewModel>(context, listen: false);
    int selectedRadio;

    if (myViewModel.getThemeView() == false) {
      selectedRadio = 0; // the theme is light
    } else {
      selectedRadio = 1; // the theme is dark
    }
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setState) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: List<Widget>.generate(2, (int index) {
            return Container(
              margin: new EdgeInsets.symmetric(horizontal: 20.0),
              child: ListTile(
                  title: index == 0
                      ? //const Text('Light/ مظهر مضيئ', nights_stay_sharp
                      RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                  text: " الوضع المضيئ ",
                                  style: TextStyle(
                                    fontFamily: 'Kufi',
                                    fontSize: 10,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  )),
                              WidgetSpan(
                                child: Icon(Icons.wb_sunny_outlined, size: 20),
                              )
                            ],
                          ),
                        )
                      : index == 1
                          ? //const Text( 'Dark/ مظهر مظلم', //nights_stay_rounded
                          RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: " الوضع المظلم ",
                                      style: TextStyle(
                                        fontFamily: 'Kufi',
                                        fontSize: 10,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      )),
                                  WidgetSpan(
                                    child: Icon(Icons.nights_stay_rounded,
                                        size: 20),
                                  )
                                ],
                              ),
                            )
                          : Text(''),
                  leading: Radio<int>(
                    value: index,
                    groupValue: selectedRadio,
                    activeColor: Colors.green[600],
                    onChanged: (int value) {
                      setState(() {
                        selectedRadio = value;
                        if (index == 0) {
                          myViewModel.setThemView(false);
                        } else {
                          myViewModel.setThemView(true);
                        }
                      });
                    },
                  )),
            );
          }),
        );
      },
    );
  }
}
