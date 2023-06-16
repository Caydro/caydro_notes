import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firedart/firestore/firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/agate.dart';
import 'package:flutter_highlight/themes/an-old-hope.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_highlight/themes/github-gist.dart';
import 'package:flutter_highlight/themes/googlecode.dart';
import 'package:flutter_highlight/themes/gruvbox-dark.dart';
import 'package:flutter_highlight/themes/hopscotch.dart';
import 'package:flutter_highlight/themes/paraiso-dark.dart';
import 'package:flutter_highlight/themes/railscasts.dart';
import 'package:flutter_highlight/themes/rainbow.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:highlight/languages/dart.dart';
import 'package:notes/Custom_Mine/Custom_drop_down_button.dart';

class DialogAlertCaydro extends StatefulWidget {
  DialogAlertCaydro({super.key, required this.userID, required this.refreshUI});

  @override
  State<DialogAlertCaydro> createState() => _DialogAlertCaydroState();
  String? userID;
  Function? refreshUI;
}

Object selectedLang = "StateFullWidget";

TextEditingController myNoteController = TextEditingController();
TextEditingController myCodedescController = TextEditingController();

class _DialogAlertCaydroState extends State<DialogAlertCaydro> {
  @override
  void dispose() {
    myCodedescController.clear();
    myNoteController.clear();
    super.dispose();
  }

  Future addData() async {
    Firestore ref = Firestore.instance;
    var alldat = ref.collection(customWidgetsData);
    Map<String, dynamic> holy = {};
    var currentDate = DateTime.now();
    var formatDate = DateFormat.yMMMMEEEEd().format(currentDate);
    Map<String, dynamic> allData = {
      "note": myNoteController.text,
      'description': textSaved,
      'time': formatDate.toString(),
      "id": widget.userID
    };

    alldat.add(allData);
    widget.refreshUI!.call();
  }

  String? textSaved;
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    double allHeight = MediaQuery.of(context).size.height;
    return AlertDialog(
      iconPadding: EdgeInsets.only(right: allWidth - 150, top: 30),
      icon: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      scrollable: true,
      alignment: Alignment.center,
      elevation: 5,
      content: SingleChildScrollView(
        child: Container(
          width: allWidth,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    ColorizeAnimatedText(
                      'Here You Can Create Your Custom Widgets and Add It Local So, You can See it anytime',
                      textAlign: TextAlign.center,
                      speed: const Duration(seconds: 2),
                      textStyle: const TextStyle(
                        fontSize: 50,
                        fontFamily: "mainFont",
                      ),
                      colors: CaydroColors().colorizeColors,
                    ),
                  ],
                ),
              ),
              Divider(
                indent: allHeight / 0.9,
                endIndent: allHeight / 0.9,
                color: CaydroColors().kDarkTitleBack,
              ),
              const SizedBox(
                height: 20,
              ),
              SizedBox(
                width: 600,
                child: CaydroTextField(
                  title: "Title of code ",
                  controller: myNoteController,
                  padding: 15,
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              Container(
                margin: EdgeInsets.only(left: allWidth - 300),
                child: CaydroDropDownButton(
                  setState: () {
                    setState(() {});
                  },
                ),
              ),
              Container(
                height: allWidth / 3,
                child: SingleChildScrollView(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    child: CodeTheme(
                      data: CodeThemeData(
                        styles:
                            themeHere ? githubGistTheme : monokaiSublimeTheme,
                      ),
                      child: CodeField(
                        cursorColor: CaydroColors().kDarkTitleBack,
                        onChanged: (changedText) {
                          textSaved = changedText;
                        },
                        background: Colors.black26,
                        textSelectionTheme: TextSelectionThemeData(
                          cursorColor: CaydroColors().kDarkTitleBack,
                          selectionColor: ColorEffect.defaultValue,
                        ),
                        controller: CodeController(
                          text: selectedLang == "StateFullWidget"
                              ? "class ${myNoteController.text} extends StatefulWidget{\n//StateFullWidget//\n \nconst ${myNoteController.text}({super.key}); \n@override \nState<${myNoteController.text}> createState() => _${myNoteController.text}State(); }\n class _${myNoteController.text}State extends State<${myNoteController.text}> {\n @override \nWidget build(BuildContext context) \n{\n return Container(\n\n\nchild:\t\t//return your widget here// ,\n\n);\t\t//Container\n }\n}\n"
                              : "class ${myNoteController.text} extends StatelessWidget {\n//StateLessWidget//\n\nconst ${myNoteController.text}({super.key});\n\n @override\n\n Widget build(BuildContext context) {\nreturn Container(\n\nchild:\t\t //return Widget Here// ,\n\n);//Container\n}\n}\n",
                          language: dart,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Divider(),
              const SizedBox(
                height: 40,
              ),
              SizedBox(
                width: 400,
                height: 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CaydroColors().kDarkTitleBack,
                  ),
                  child: const Text("Save Widget"),
                  onPressed: () {
                    try {
                      addData();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "Widget ${myNoteController.text} Added Successfully"),
                        ),
                      );
                      Future.delayed(
                        const Duration(seconds: 5),
                      );

                      Navigator.of(context).pop();
                    } catch (e) {
                      print('$e');
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CaydroDropDownButton extends StatefulWidget {
  CaydroDropDownButton({
    super.key,
    required this.setState,
  });
  Function? setState;
  @override
  State<CaydroDropDownButton> createState() => _CaydroDropDownButtonState();
}

class _CaydroDropDownButtonState extends State<CaydroDropDownButton> {
  List languagesAvailabe = [
    "StateFullWidget",
    "StatelessWidget",
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      child: DropdownButton(
        alignment: Alignment.center,
        iconSize: 30,
        underline: Divider(color: Colors.transparent),
        icon: Icon(
          FontAwesomeIcons.typo3,
          color: themeHere ? CaydroColors().kDarkTitleBack : Colors.white,
        ),
        items: languagesAvailabe
            .map(
              (e) => DropdownMenuItem(
                child: Text(e,
                    style: TextStyle(
                        color: themeHere
                            ? CaydroColors().kDarkTitleBack
                            : Colors.white)),
                value: e,
              ),
            )
            .toList(),
        onChanged: (value) {
          selectedLang = value!;

          widget.setState!.call();
        },
        value: selectedLang,
      ),
    );
  }
}
