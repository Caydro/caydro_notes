import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/mono-blue.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:flutter_highlight/themes/monokai.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Consts/globalKeys.dart';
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
                  title: Text(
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
                          ? Color(0xff4B70B1)
                          : CaydroColors().klightTitleBack,
                    ),
                  ),
                ),
                Divider(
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

                                return Expanded(
                                  flex: 1,
                                  child: Container(
                                    height: 60,
                                    child: Card(
                                      child: ListTile(
                                        shape: RoundedRectangleBorder(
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
                                          icon: Icon(
                                            Icons.delete,
                                          ),
                                          onPressed: () {
                                            deleteOne(datta.id);
                                            widget.keepRefreshUI.call();
                                          },
                                        ),
                                        leading: IconButton(
                                          icon: Icon(Icons.details),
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
                                                          FlutterClipboard.copy(
                                                              copyMow);
                                                          Navigator.of(context)
                                                              .pop();
                                                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                                              duration:
                                                                  Duration(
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
                                                        icon: Icon(
                                                            Icons.copy_all),
                                                        color: CaydroColors()
                                                            .kDarkTitleBack,
                                                      ),
                                                    ],
                                                    scrollable: true,
                                                    title: Center(
                                                      child: Card(
                                                        elevation: 2,
                                                        color: CaydroColors()
                                                            .kDarkTitleBack,
                                                        child: Container(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      20,
                                                                  vertical: 4),
                                                          child: Text(
                                                            datta["title"],
                                                            style: titleStyle,
                                                            textAlign: TextAlign
                                                                .center,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    content:
                                                        SingleChildScrollView(
                                                      child: Container(
                                                        height:
                                                            double.maxFinite,
                                                        width: double.maxFinite,
                                                        child: CodeTheme(
                                                            data: CodeThemeData(
                                                              styles:
                                                                  monokaiSublimeTheme,
                                                            ),
                                                            child: CodeField(
                                                              cursorColor:
                                                                  CaydroColors()
                                                                      .kDarkTitleBack,
                                                              enabled:
                                                                  checkForEdit,
                                                              background: Colors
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
                                                                language: dart,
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
                                );
                              }),
                        );
                      } else {
                        return Center(child: Text("No Data"));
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
