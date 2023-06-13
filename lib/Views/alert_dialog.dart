import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firedart/firestore/firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/Models/note_model.dart';
import 'package:notes/Views/Custom_Widgets_Page.dart';

class DialogAlertCaydro extends StatefulWidget {
  DialogAlertCaydro({super.key, required this.userID, required this.refreshUI});

  @override
  State<DialogAlertCaydro> createState() => _DialogAlertCaydroState();
  String? userID;
  Function? refreshUI;
}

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
      'description': myCodedescController.text,
      'time': formatDate.toString(),
      "id": widget.userID
    };

    alldat.add(allData);
    widget.refreshUI!.call();
  }

  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    return AlertDialog(
      iconPadding: EdgeInsets.only(right: allWidth - 150, top: 30),
      icon: IconButton(
        icon: Icon(Icons.arrow_back_ios_new),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      scrollable: true,
      alignment: Alignment.center,
      elevation: 5,
      content: SingleChildScrollView(
        child: Expanded(
          flex: 1,
          child: Column(
            children: [
              Container(
                width: allWidth - 20,
                child: TextLiquidFill(
                  text:
                      'Here You Can Create Your Custom Widgets and Add It Local So, You can See it anytime',
                  waveColor: CaydroColors().kDarkTitleBack,
                  boxBackgroundColor:
                      !themeHere ? Colors.grey.shade800 : Colors.white,
                  boxWidth: allWidth - 20,
                  textAlign: TextAlign.center,
                  textStyle: TextStyle(
                    fontSize: 50.0,
                    color: Colors.blue,
                  ),
                  boxHeight: 200.0,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Container(
                width: 600,
                child: CaydroTextField(
                  title: "Title of code ",
                  controller: myNoteController,
                  padding: 15,
                ),
              ),
              SizedBox(
                height: 50,
              ),
              CaydroTextField(
                title: "Your Code here ..",
                padding: 100,
                controller: myCodedescController,
              ),
              SizedBox(
                height: 70,
              ),
              Container(
                width: 400,
                height: 70,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: CaydroColors().kDarkTitleBack,
                  ),
                  child: Text("Save Widget"),
                  onPressed: () {
                    try {
                      addData();

                      Future.delayed(
                        Duration(seconds: 5),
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
