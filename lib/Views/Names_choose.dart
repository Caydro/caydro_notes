import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/alert_for_names.dart';
import 'package:firedart/firedart.dart';
import 'package:highlight/languages/dart.dart';

import 'package:clipboard/clipboard.dart';

//Half of CustomWidget page ///////////////
class WidgetNames extends StatefulWidget {
  WidgetNames({super.key, required this.keepRefreshUI});

  @override
  State<WidgetNames> createState() => _WidgetNamesState();
  VoidCallback keepRefreshUI;
}

var data = Firestore.instance;
bool checkForEdit = false;

class _WidgetNamesState extends State<WidgetNames> {
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    double allHeight = MediaQuery.of(context).size.height;

    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          var dataCollection = data
              .collection(rememberDefaultWidgetsData)
              .where("id", isEqualTo: "${snapshotID.data}")
              .get();

          /// DATA ADDED DONE, RECHECK FOR MAKE CODE BETTER FROM THIS SHIT :()
          return Container(
            decoration: BoxDecoration(
                border:
                    Border.all(color: CaydroColors().kDarkTitleBack, width: 2)),
            child: Column(
              children: [
                ListTile(
                  leading:
                      Image.asset("assets/images/remember.png", height: 30),
                  title: const Text(
                    "Widgets names only to remember Here ",
                    maxLines: 5,
                    style: TextStyle(fontSize: 13),
                  ),
                  trailing: IconButton(
                    iconSize: 28,
                    tooltip: "Add Only Widgets Names",
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: (context) {
                            return CaydroWidgetNamesToRemember(
                              refreshUI: widget.keepRefreshUI,
                            );
                          });
                    },
                    icon: Icon(
                      FontAwesomeIcons.readme,
                      color: !themeHere
                          ? const Color(0xff4B70B1)
                          : CaydroColors().klightTitleBack,
                    ),
                  ),
                ),
                const Divider(
                  height: 20,
                ),
                StreamBuilder(
                    stream: dataCollection.asStream(),
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return Expanded(
                          child: ListView.separated(
                              separatorBuilder: (context, index) {
                                return Divider(
                                  height: 20,
                                  indent: 100,
                                  endIndent: 100,
                                  color: CaydroColors().kDarkTitleBack,
                                );
                              },
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                var datta = snapshot.data![index];

                                return Flex(
                                  direction: Axis.horizontal,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Card(
                                        child: ListTile(
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                              Radius.circular(5),
                                            ),
                                          ),
                                          tileColor:
                                              CaydroColors().kDarkTitleBack,
                                          title: Text(
                                            "  ${datta["title"]}",
                                            textAlign: TextAlign.start,
                                          ),
                                          trailing: IconButton(
                                            icon: const Icon(
                                              Icons.delete,
                                            ),
                                            onPressed: () {
                                              deleteOne(datta.id);
                                              widget.keepRefreshUI.call();
                                            },
                                          ),
                                          leading: IconButton(
                                            icon: const Icon(Icons.details),
                                            onPressed: () {
                                              showDialog(
                                                  context: context,
                                                  builder: (context) {
                                                    return AlertDialog(
                                                      actions: [
                                                        IconButton(
                                                          iconSize: 50,
                                                          onPressed: () {
                                                            String copyMow = datta[
                                                                "defaultWidget"];
                                                            FlutterClipboard
                                                                .copy(copyMow);
                                                            Navigator.of(
                                                                    context)
                                                                .pop();
                                                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                                duration:
                                                                    const Duration(
                                                                        seconds:
                                                                            2),
                                                                backgroundColor:
                                                                    CaydroColors()
                                                                        .kDarkTitleBack,
                                                                content: Text(
                                                                    "Copied 😆",
                                                                    textAlign:
                                                                        TextAlign
                                                                            .center,
                                                                    style:
                                                                        customStyle)));
                                                          },
                                                          icon: const Icon(
                                                              Icons.copy_all),
                                                          color: CaydroColors()
                                                              .kDarkTitleBack,
                                                        ),
                                                      ],
                                                      scrollable: true,
                                                      icon: IconButton(
                                                        icon: Icon(
                                                          Icons.arrow_upward,
                                                          color: CaydroColors()
                                                              .kDarkTitleBack,
                                                        ),
                                                        onPressed: () {
                                                          Navigator.of(context)
                                                              .pop();
                                                        },
                                                      ),
                                                      title: Center(
                                                        child: Container(
                                                          child:
                                                              AnimatedTextKit(
                                                            repeatForever: true,
                                                            animatedTexts: [
                                                              ColorizeAnimatedText(
                                                                  datta[
                                                                      "title"],
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  speed: const Duration(
                                                                      seconds:
                                                                          2),
                                                                  textStyle: const TextStyle(
                                                                      fontSize:
                                                                          50,
                                                                      fontFamily:
                                                                          "mainFont"),
                                                                  colors: CaydroColors()
                                                                      .colorizeColors)
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      content:
                                                          SingleChildScrollView(
                                                        child: SizedBox(
                                                          height:
                                                              double.maxFinite,
                                                          width:
                                                              double.maxFinite,
                                                          child: CodeTheme(
                                                              data:
                                                                  CodeThemeData(
                                                                styles:
                                                                    monokaiSublimeTheme,
                                                              ),
                                                              child: CodeField(
                                                                cursorColor:
                                                                    CaydroColors()
                                                                        .kDarkTitleBack,
                                                                enabled:
                                                                    checkForEdit,
                                                                background:
                                                                    Colors
                                                                        .black26,
                                                                textSelectionTheme: TextSelectionThemeData(
                                                                    cursorColor:
                                                                        CaydroColors()
                                                                            .kDarkTitleBack,
                                                                    selectionColor:
                                                                        ColorEffect
                                                                            .defaultValue),
                                                                controller:
                                                                    CodeController(
                                                                  language:
                                                                      dart,
                                                                  text:
                                                                      "${datta["defaultWidget"]}",
                                                                ),
                                                              )),
                                                        ),
                                                      ),
                                                    );
                                                  });
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                        );
                      } else {
                        return const Center(child: Text("No Data"));
                      }
                    }),
              ],
            ),
          );
        });
  }
}

deleteOne(id) {
  Firestore.instance
      .collection(rememberDefaultWidgetsData)
      .document(id)
      .delete();
}
