import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/Firebase_Logic/add_remember_widget_logic.dart';
import 'package:notes/UserAuthentication/getUser.dart';

class CaydroWidgetNamesToRemember extends StatefulWidget {
  CaydroWidgetNamesToRemember({super.key, required this.refreshUI});

  @override
  State<CaydroWidgetNamesToRemember> createState() =>
      _CaydroWidgetNamesToRememberState();
  VoidCallback refreshUI;
}

TextEditingController widgetName = TextEditingController();
TextEditingController defaultValues = TextEditingController();

class _CaydroWidgetNamesToRememberState
    extends State<CaydroWidgetNamesToRemember> {
  @override
  void dispose() {
    widgetName.clear();
    defaultValues.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          return SingleChildScrollView(
            child: AlertDialog(
              iconPadding: EdgeInsets.only(right: allWidth - 150),
              icon: IconButton(
                icon: const Icon(FontAwesomeIcons.backwardStep),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              contentPadding: EdgeInsets.all(50),
              title: Container(
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    ColorizeAnimatedText(
                        " ADD Only Widget Names To Remember Later with default values",
                        textAlign: TextAlign.center,
                        speed: const Duration(seconds: 2),
                        textStyle: const TextStyle(
                            fontSize: 50, fontFamily: "mainFont"),
                        colors: CaydroColors().colorizeColors)
                  ],
                ),
              ),
              content: Column(
                children: [
                  Container(
                    width: 600,
                    child: CaydroTextField(
                        title: "Widget Name",
                        padding: 15,
                        controller: widgetName),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  CaydroTextField(
                      title: "Defualt Values for this Widget",
                      padding: 150,
                      controller: defaultValues),
                  const SizedBox(
                    height: 30,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                        backgroundColor: CaydroColors().kDarkTitleBack,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 140, vertical: 20)),
                    onPressed: () {
                      FirebaseActions().addData(
                          widgetName.text, defaultValues.text, snapshotID.data);
                      Navigator.of(context).pop();
                      widget.refreshUI.call();

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: CaydroColors().kDarkTitleBack,
                          content: const Text(" Done😋"),
                        ),
                      );
                    },
                    child: const Text("Save"),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
