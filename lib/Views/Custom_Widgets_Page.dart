import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:clipboard/clipboard.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:flutter/material.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:notes/Consts/Code_Style.dart';

import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Consts/globalKeys.dart';
import 'package:notes/Models/note_model.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:highlight/languages/dart.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Names_choose.dart';
import 'package:notes/Views/View_My_Code.dart';
import 'package:notes/Views/alert_dialog.dart';
import 'package:lottie/lottie.dart';

class PageCustomWidgets extends StatefulWidget {
  const PageCustomWidgets({super.key});

  @override
  State<PageCustomWidgets> createState() => _PageCustomWidgetsState();
}

class _PageCustomWidgetsState extends State<PageCustomWidgets> {
  @override
  bool checkForEdit = false;

  Map<dynamic, dynamic> testCode = {};

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          var notaaa = Firestore.instance
              .collection(customWidgetsData)
              .where("id", isEqualTo: "${snapshotID.data}")
              .get();
          return Scaffold(
            key: scaffoldKey,
            appBar: AppBar(
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: CaydroColors().kDarkTitleBack,
              title: Text(
                'Custom Widgets Codes',
                style: titleStyle,
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: Icon(Icons.search),
                  onPressed: () {
                    showSearch(
                        context: context, delegate: SearchCustomWidget());
                  },
                ),
              ],
            ),
            body: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Row(children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        child: StreamBuilder(
                            stream: notaaa.asStream(),
                            builder: (context, snapshot) {
                              if (snapshot.hasData) {
                                return ListView.builder(
                                    itemCount: snapshot.data!.length,
                                    itemBuilder: (context, cum) {
                                      var datta = snapshot.data![cum];
                                      return Column(
                                        children: [
                                          Card(
                                            elevation: 5,
                                            child: ListTile(
                                              isThreeLine: true,
                                              iconColor:
                                                  CaydroColors().kDarkTitleBack,
                                              title: Container(
                                                  padding: EdgeInsets.all(20),
                                                  height: 100,
                                                  child: Card(
                                                      child: Text(
                                                    datta["note"],
                                                    textAlign: TextAlign.center,
                                                    style: codeTitle,
                                                  ))),
                                              onTap: () {
                                                FlutterClipboard.copy(
                                                    datta["description"]);

                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(SnackBar(
                                                        duration: Duration(
                                                            seconds: 2),
                                                        backgroundColor:
                                                            CaydroColors()
                                                                .kDarkTitleBack,
                                                        content: Text(
                                                            "Copied 😆",
                                                            textAlign: TextAlign
                                                                .center,
                                                            style:
                                                                customStyle)));
                                              },
                                              subtitle: CodeTheme(
                                                  data: CodeThemeData(
                                                    styles: monokaiSublimeTheme,
                                                  ),
                                                  child: CodeField(
                                                    cursorColor: CaydroColors()
                                                        .kDarkTitleBack,
                                                    enabled: checkForEdit,
                                                    background: Colors.black26,
                                                    textSelectionTheme:
                                                        TextSelectionThemeData(
                                                            cursorColor:
                                                                CaydroColors()
                                                                    .kDarkTitleBack,
                                                            selectionColor:
                                                                ColorEffect
                                                                    .defaultValue),
                                                    controller: CodeController(
                                                      language: dart,
                                                      text:
                                                          "${datta["description"]}",
                                                    ),
                                                  )),
                                              leading: IconButton(
                                                icon: Icon(Icons.edit),
                                                onPressed: () {
                                                  setState(() {
                                                    if (checkForEdit) {
                                                      checkForEdit = false;
                                                    } else {
                                                      checkForEdit = true;
                                                    }
                                                  });
                                                },
                                              ),
                                              trailing: IconButton(
                                                icon: Icon(Icons.delete),
                                                onPressed: () {
                                                  deleteOne(datta.id);
                                                  setState(() {});
                                                },
                                              ),
                                            ),
                                          ),
                                          Text(
                                            datta["time"],
                                            textAlign: TextAlign.right,
                                          ),
                                        ],
                                      );
                                    });
                              } else {
                                return Container(
                                  width: double.maxFinite,
                                  child: Center(
                                    child: Lottie.network(
                                        frameRate: FrameRate.max,
                                        fit: BoxFit.fill,
                                        "https://assets5.lottiefiles.com/packages/lf20_4kmUDEKo63.json"),
                                  ),
                                );
                              }
                            }),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: WidgetNames(
                        keepRefreshUI: () {
                          setState(() {});
                        },
                      ),
                    ),
                  ]),
                ),
              ],
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            floatingActionButton: FloatingActionButton.extended(
              backgroundColor: CaydroColors().klightTitleBack,
              isExtended: true,
              tooltip: "Create a New Custom Widget",
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return DialogAlertCaydro(
                        userID: snapshotID.data,
                        refreshUI: () {
                          setState(() {});
                        },
                      );
                    });
              },
              label: Text('Add Custom Code', style: buttonTextStyle),
            ),
          );
        });
  }
}

deleteOne(id) {
  Firestore.instance.collection(customWidgetsData).document(id).delete();
}

class SearchCustomWidget extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.close),
        onPressed: () {},
      )
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.clear));
  }

  @override
  Widget buildResults(BuildContext context) {
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var data = Firestore.instance;

    var alldata = data.collection(customWidgetsData).get();
    double allWidth = MediaQuery.of(context).size.width;
    return StreamBuilder(
        stream: alldata.asStream(),
        builder: (context, snapshot) {
          return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                var datta = snapshot.data![index];
                Map<String, dynamic> holy = {};
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text("Choosing..");
                } else if (datta['note']
                    .toString()
                    .toLowerCase()
                    .trim()
                    .contains(query.toLowerCase().trim())) {
                  return Container(
                    child: InkWell(
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                scrollable: true,
                                title: TextLiquidFill(
                                  text: '${datta['note']}',
                                  waveColor: CaydroColors().kDarkTitleBack,
                                  boxBackgroundColor: !themeHere
                                      ? Colors.grey.shade800
                                      : Colors.white,
                                  boxWidth: allWidth - 20,
                                  textAlign: TextAlign.center,
                                  textStyle: TextStyle(
                                    fontSize: 30,
                                    color: Colors.blue,
                                  ),
                                  boxHeight: 150.0,
                                ),
                                content: Container(
                                  width: double.maxFinite,
                                  height: double.maxFinite,
                                  child: CodeTheme(
                                      data: CodeThemeData(
                                        styles: monokaiSublimeTheme,
                                      ),
                                      child: CodeField(
                                        cursorColor:
                                            CaydroColors().kDarkTitleBack,
                                        enabled: checkForEdit,
                                        background: Colors.black26,
                                        textSelectionTheme:
                                            TextSelectionThemeData(
                                                cursorColor: CaydroColors()
                                                    .kDarkTitleBack,
                                                selectionColor:
                                                    ColorEffect.defaultValue),
                                        controller: CodeController(
                                          language: dart,
                                          text: "${datta['description']}",
                                        ),
                                      )),
                                ),
                                actions: [
                                  IconButton(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 20, horizontal: 10),
                                    icon: Icon(
                                      Icons.copy_all,
                                      size: 30,
                                      color: CaydroColors().kDarkTitleBack,
                                    ),
                                    onPressed: () {
                                      FlutterClipboard.copy(
                                          datta["description"]);
                                    },
                                  ),
                                ],
                              );
                            });
                      },
                      child: Card(
                        child: ListTile(
                          title: Text(datta['note']),
                          subtitle: Text(datta['description'], maxLines: 5),
                        ),
                      ),
                    ),
                  );
                } else {
                  Text("No Data yet available");
                }
                return null;
                // check LATER FOR SEARCH
              });
        });
  }
}
