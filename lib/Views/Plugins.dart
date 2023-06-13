// ignore_for_file: sort_child_properties_last, prefer_const_constructors, deprecated_member_use

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firedart/firestore/firestore.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notes/Chat/Consts/Styles.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/Firebas_all_logic/firebase_desktop_data.dart';
import 'package:notes/Models/Plugins_model.dart';
import 'package:hover_animation/hover_animation.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Custom_Widgets_Page.dart';
import 'package:notes/Views/Plugins_part_two.dart';
import 'package:notes/trying_resposive/MediaQuery_condition_plugins.dart';
import 'package:notes/url_controller/url_control.dart';

class PluginsPage extends StatefulWidget {
  const PluginsPage({super.key});

  @override
  State<PluginsPage> createState() => _PluginsPageState();
}

class _PluginsPageState extends State<PluginsPage> {
  @override
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    double allheight = MediaQuery.of(context).size.height;

    TextEditingController pluginsFolder = TextEditingController();
    var lookData = Firestore.instance;
    bool colorPlay = false;
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          print(allWidth);
          var coll = lookData
              .collection("PluginFolder")
              .where("id", isEqualTo: "${snapshotID.data}")
              .get();
          return Scaffold(
            appBar: AppBar(
              actions: [
                IconButton(
                  icon: Icon(FontAwesomeIcons.add),
                  onPressed: () {
                    AlertDialogForPluginsFolder(
                        context, allWidth, pluginsFolder, colorPlay);
                  },
                ),
              ],
              backgroundColor: CaydroColors().kDarkTitleBack,
              centerTitle: true,
              title: Text("Plugins", style: titleStyle),
            ),
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: 50),
              width: allWidth,
              height: allheight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SizedBox(
                    height: 20,
                  ),
                  StreamBuilder(
                      stream: coll.asStream(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          return Container(
                            height: MediaQuery.of(context).size.height - 100,
                            padding: EdgeInsets.all(40),
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: allWidth < 1450 ? 3 : 6,
                                      childAspectRatio: 1),
                              scrollDirection: Axis.vertical,
                              dragStartBehavior: DragStartBehavior.start,
                              shrinkWrap: true,
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                var datta = snapshot.data![index];
                                return Column(
                                  children: [
                                    Container(
                                        child: ListTile(
                                      trailing: IconButton(
                                        icon: Icon(FontAwesomeIcons.deleteLeft),
                                        onPressed: () {
                                          setState(() {
                                            deleteOne(datta.id);
                                          });
                                        },
                                      ),
                                      title: HoverAnimation(
                                        curve: Curves.easeInCirc,
                                        duration: Duration(milliseconds: 158),
                                        hoverBackgroundColor: Colors.black26,
                                        size: Size(200, 200),
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return PluginsTwo(
                                                titleData: datta["title"],
                                              );
                                            },
                                          );
                                        },
                                        child: Card(
                                          color: CaydroColors().kDarkTitleBack,
                                          elevation: 12,
                                          child: Center(
                                              child: RichText(
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.center,
                                            textWidthBasis:
                                                TextWidthBasis.parent,
                                            text: TextSpan(
                                              style: customStyle,
                                              text: '${datta["title"]}',
                                            ),
                                          )),
                                        ),
                                        hoverColor: Colors.white,
                                        primaryColor:
                                            CaydroColors().kDarkTitleBack,
                                      ),
                                    )),
                                  ],
                                );
                              },
                            ),
                          );
                        } else {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 250,
                                ),
                                CircularProgressIndicator(
                                  color: CaydroColors().kDarkTitleBack,
                                ),
                                SizedBox(
                                  height: 30,
                                ),
                                Text(
                                  "Internet Connection Failed Or Somthing Like This",
                                ),
                              ],
                            ),
                          );
                        }
                      }),
                ],
              ),
            ),
            floatingActionButton: FloatingActionButton(
              tooltip: "Flutter Gems",
              backgroundColor: Colors.transparent,
              onPressed: () {
                CaydroUrlController().flutterGemsUrl();
              },
              child: Image.asset(
                "assets/images/flutterlogo.png",
                fit: BoxFit.fill,
              ),
            ),
          );
        });
  }

  void AlertDialogForPluginsFolder(BuildContext context, double allWidth,
      TextEditingController pluginsFolder, bool colorPlay) {
    showDialog(
      context: context,
      builder: (context) {
        return StreamBuilder(
            stream: UserData().getId().asStream(),
            builder: (context, snapshotID) {
              return AlertDialog(
                title: Container(
                  child: TextLiquidFill(
                    text: 'Here You Can Create Add Plugins',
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
                content: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CaydroTextField(
                        title: "Plugin folder name",
                        padding: 20,
                        controller: pluginsFolder),
                    SizedBox(
                      height: 80,
                    ),
                    Center(
                      child: ElevatedButton(
                        onHover: (value) {
                          setState(() {
                            colorPlay = value;
                            print(colorPlay);
                          });
                        },
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(100, 100),
                            backgroundColor: colorPlay == false
                                ? CaydroColors().kDarkTitleBack
                                : Colors.white,
                            shape: StarBorder()),
                        child: Text(
                          "Save",
                          style: TextStyle(
                              fontFamily: "mainFont",
                              color: colorPlay == false
                                  ? Colors.white
                                  : CaydroColors().kDarkTitleBack),
                        ),
                        onPressed: () {
                          if (pluginsFolder.text.isNotEmpty) {
                            CaydroFireBase().addDataWithCollection(
                              "PluginFolder",
                              {
                                "title": "${pluginsFolder.text.trim()}",
                                "id": "${snapshotID.data.toString()}",
                              },
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: CaydroColors().kDarkTitleBack,
                                content: Text(
                                  " Cant With Empty",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 20),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            );
                          }
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
}

deleteOne(id) {
  Firestore.instance.collection("PluginFolder").document(id).delete();
}
