import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:clipboard/clipboard.dart';

import 'package:flutter/material.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/atelier-lakeside-dark.dart';
import 'package:flutter_highlight/themes/darcula.dart';
import 'package:flutter_highlight/themes/gruvbox-dark.dart';
import 'package:flutter_highlight/themes/gruvbox-light.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/Consts/globalKeys.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';
import 'package:highlight/languages/php.dart';
import 'package:highlight/languages/javascript.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Api_Pages/AlertDialog_Logic_review.dart';
import 'package:notes/Views/Api_Pages/Alert_for_logicNote.dart';
import 'package:notes/Views/Custom_Widgets_Page.dart';
import 'package:notes/Views/Names_choose.dart';
import 'package:notes/Views/alert_dialog.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Views/alert_for_names.dart';

class ApiPageTwo extends StatefulWidget {
  ApiPageTwo({super.key, this.apiTextTitle});
  String? apiTextTitle;

  @override
  State<ApiPageTwo> createState() => _ApiPageTwoState();
}

Object selectedLang = "PHP";

class _ApiPageTwoState extends State<ApiPageTwo> {
  List languagesAvailabe = [
    "JavaScript",
    "PHP",
  ];
  String textSaved = "";
  bool checkForEdit = false;
  Map<dynamic, dynamic> testCode = {};

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          var notaaa = Firestore.instance
              .collection(apiNote)
              .where("id", isEqualTo: "${snapshotID.data}")
              .where("logic_Name", isEqualTo: widget.apiTextTitle)
              .get();
          return Scaffold(
            appBar: AppBar(
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              backgroundColor: CaydroColors().kDarkTitleBack,
              title: Text(
                '${widget.apiTextTitle}',
                style: titleStyle,
              ),
              centerTitle: true,
              actions: [
                Padding(
                  padding: EdgeInsets.only(right: 30),
                  child: DropdownButton(
                    alignment: Alignment.center,
                    iconSize: 30,
                    underline: Divider(color: Colors.transparent),
                    icon: Icon(
                      FontAwesomeIcons.typo3,
                      color: Colors.white,
                    ),
                    items: languagesAvailabe
                        .map(
                          (e) => DropdownMenuItem(
                            child:
                                Text(e, style: TextStyle(color: Colors.white)),
                            value: e,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedLang = value!;
                      });
                    },
                    value: selectedLang,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    showSearch(
                        context: context,
                        delegate: CaydroSearchCustomWidget(
                            collection: apiNote,
                            searchFilter: widget.apiTextTitle!));
                  },
                ),
                SizedBox(
                  width: 10,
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
                                                styles: selectedLang == "PHP"
                                                    ? monokaiSublimeTheme
                                                    : themeHere
                                                        ? gruvboxLightTheme
                                                        : gruvboxDarkTheme,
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
                                                  language:
                                                      selectedLang == "PHP"
                                                          ? php
                                                          : javascript,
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
                      ],
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
            floatingActionButton: FloatingActionButton.extended(
              backgroundColor: CaydroColors().klightTitleBack,
              isExtended: true,
              tooltip: "Create a New Custom Widget",
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (context) {
                      return AlertForApiNote(
                        userID: snapshotID.data,
                        widget_Name: widget.apiTextTitle!,
                        refreshUI: () {
                          setState(() {});
                        },
                      );
                    });
              },
              label: Text('Api Plays', style: CaydroSnackBarStyle),
              icon: Icon(
                Icons.add,
                color: Colors.white,
              ),
            ),
          );
        });
  }
}

deleteOne(id) {
  Firestore.instance.collection(apiNote).document(id).delete();
}

class CaydroSearchCustomWidget extends SearchDelegate {
  CaydroSearchCustomWidget(
      {required this.collection, required this.searchFilter});
  String searchFilter;
  String collection;
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clean_hands),
        onPressed: () {
          query = "";
        },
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
              .where("logic_Name", isEqualTo: searchFilter)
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

                    if (datta['note']
                        .toString()
                        .toLowerCase()
                        .trim()
                        .contains(query.toLowerCase().trim())) {
                      return Container(
                        child: InkWell(
                          onTap: () {
                            // Your onTap logic
                            showDialog(
                              context: context,
                              builder: (context) => CaydroAlertDialogLogics(
                                  note: datta["description"],
                                  title: datta["note"],
                                  languageCheck: selectedLang),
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
