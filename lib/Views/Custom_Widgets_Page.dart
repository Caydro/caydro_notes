import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:clipboard/clipboard.dart';

import 'package:flutter/material.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/a11y-dark.dart';
import 'package:flutter_highlight/themes/agate.dart';
import 'package:flutter_highlight/themes/an-old-hope.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_highlight/themes/monokai.dart';
import 'package:flutter_highlight/themes/tomorrow-night-blue.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Consts/globalKeys.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:highlight/languages/dart.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Names_choose.dart';
import 'package:notes/Views/alert_dialog.dart';
import 'package:lottie/lottie.dart';

class PageCustomWidgets extends StatefulWidget {
  const PageCustomWidgets({Key? key}) : super(key: key);

  @override
  State<PageCustomWidgets> createState() => _PageCustomWidgetsState();
}

class _PageCustomWidgetsState extends State<PageCustomWidgets> {
  String textSaved = "";
  bool checkForEdit = false;
  Map<dynamic, dynamic> testCode = {};

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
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
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    showSearch(
                        context: context,
                        delegate:
                            SearchCustomWidget(collection: customWidgetsData));
                  },
                ),
              ],
            ),
            body: Container(
              child: Column(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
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
                                              padding: const EdgeInsets.all(20),
                                              height: 100,
                                              child: Card(
                                                child: Text(
                                                  datta["note"],
                                                  textAlign: TextAlign.center,
                                                  style: codeTitle,
                                                ),
                                              ),
                                            ),
                                            onTap: () {
                                              FlutterClipboard.copy(
                                                  datta["description"]);
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  duration: const Duration(
                                                      seconds: 2),
                                                  backgroundColor:
                                                      CaydroColors()
                                                          .kDarkTitleBack,
                                                  content: Text(
                                                    "Copied 😆",
                                                    textAlign: TextAlign.center,
                                                    style: customStyle,
                                                  ),
                                                ),
                                              );
                                            },
                                            subtitle: CodeTheme(
                                              data: CodeThemeData(
                                                styles: themeHere
                                                    ? atomOneLightTheme
                                                    : anOldHopeTheme,
                                              ),
                                              child: CodeField(
                                                cursorColor: CaydroColors()
                                                    .kDarkTitleBack,
                                                enabled: checkForEdit,
                                                onChanged: (changedText) {
                                                  textSaved = changedText;
                                                },
                                                background: Colors.black26,
                                                textSelectionTheme:
                                                    TextSelectionThemeData(
                                                  cursorColor: CaydroColors()
                                                      .kDarkTitleBack,
                                                  selectionColor:
                                                      ColorEffect.defaultValue,
                                                ),
                                                controller: CodeController(
                                                  language: dart,
                                                  text:
                                                      "${datta["description"]}",
                                                ),
                                              ),
                                            ),
                                            leading: IconButton(
                                              icon: const Icon(Icons.edit),
                                              onPressed: () {
                                                setState(() {
                                                  if (checkForEdit) {
                                                    if (textSaved.isNotEmpty) {
                                                      checkForEdit = false;
                                                      var holy =
                                                          datta.reference;
                                                      holy.update({
                                                        "description":
                                                            textSaved,
                                                      });
                                                    } else {
                                                      textSaved = textSaved;
                                                    }
                                                  } else {
                                                    checkForEdit = true;
                                                  }
                                                });
                                              },
                                            ),
                                            trailing: IconButton(
                                              icon: const Icon(Icons.delete),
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
                                  },
                                );
                              } else {
                                return SizedBox(
                                  width: double.maxFinite,
                                  child: Center(
                                    child: Lottie.network(
                                      frameRate: FrameRate.max,
                                      fit: BoxFit.fill,
                                      "https://assets5.lottiefiles.com/packages/lf20_4kmUDEKo63.json",
                                    ),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                        width > 500
                            ? Expanded(
                                flex: 1,
                                child: WidgetNames(
                                  keepRefreshUI: () {
                                    setState(() {});
                                  },
                                ),
                              )
                            : Container(),
                      ],
                    ),
                  ),
                ],
              ),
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
  SearchCustomWidget({required this.collection});
  String collection;
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.close),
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
        icon: const Icon(Icons.clear));
  }

  @override
  Widget buildResults(BuildContext context) {
    return Container();
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var data = Firestore.instance;
    double allWidth = MediaQuery.of(context).size.width;
    return StreamBuilder(
      stream: UserData().getId().asStream(),
      builder: (context, snapshotID) {
        if (snapshotID.connectionState == ConnectionState.waiting) {
          return const CircularProgressIndicator();
        } else if (snapshotID.hasData) {
          var alldata = data
              .collection(collection)
              .where("id", isEqualTo: snapshotID.data)
              .get();

          return StreamBuilder(
            stream: alldata.asStream(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Text("Choosing..");
              } else if (snapshot.hasData) {
                var data = snapshot.data;
                if (data == null || data.isEmpty) {
                  return const Text("No Data yet available");
                }
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    var datta = data[index];
                    Map<String, dynamic> holy = {};

                    if (datta != null &&
                        datta['note']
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
                                  icon: IconButton(
                                    icon: Icon(
                                      FontAwesomeIcons.arrowUp91,
                                      color: CaydroColors().kDarkTitleBack,
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                  scrollable: true,
                                  title: Container(
                                    child: AnimatedTextKit(
                                      repeatForever: true,
                                      animatedTexts: [
                                        ColorizeAnimatedText(
                                          '${datta['note']}',
                                          textAlign: TextAlign.center,
                                          speed: const Duration(seconds: 2),
                                          textStyle: const TextStyle(
                                            fontSize: 100,
                                            fontFamily: "mainFont",
                                          ),
                                          colors: CaydroColors().colorizeColors,
                                        ),
                                      ],
                                    ),
                                  ),
                                  content: SizedBox(
                                    width: double.maxFinite,
                                    height: double.maxFinite,
                                    child: CodeTheme(
                                      data: CodeThemeData(
                                        styles: tomorrowNightBlueTheme,
                                      ),
                                      child: CodeField(
                                        cursorColor:
                                            CaydroColors().kDarkTitleBack,
                                        enabled: checkForEdit,
                                        background: Colors.black26,
                                        textSelectionTheme:
                                            TextSelectionThemeData(
                                          cursorColor:
                                              CaydroColors().kDarkTitleBack,
                                          selectionColor:
                                              ColorEffect.defaultValue,
                                        ),
                                        controller: CodeController(
                                          language: dart,
                                          text: "${datta['description']}",
                                        ),
                                      ),
                                    ),
                                  ),
                                  actions: [
                                    IconButton(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 20,
                                        horizontal: 10,
                                      ),
                                      icon: Icon(
                                        Icons.copy_all,
                                        size: 30,
                                        color: CaydroColors().kDarkTitleBack,
                                      ),
                                      onPressed: () {
                                        FlutterClipboard.copy(
                                          datta["description"],
                                        );
                                      },
                                    ),
                                  ],
                                );
                              },
                            );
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
                      return Container();
                    }
                  },
                );
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else {
                return Center(child: Text("No Data yet available"));
              }
            },
          );
        } else if (snapshotID.hasError) {
          return Center(child: Text('Error: ${snapshotID.error}'));
        } else {
          return Center(child: Text("No Data yet available"));
        }
      },
    );
  }
}
