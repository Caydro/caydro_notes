import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hover_animation/hover_animation.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/Firebas_all_logic/firebase_desktop_data.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Api_Pages/Api_page_two.dart';
import 'package:notes/url_controller/url_control.dart';

class ApiPageCaydro extends StatefulWidget {
  const ApiPageCaydro({super.key});

  @override
  State<ApiPageCaydro> createState() => _ApiPageCaydroState();
}

class _ApiPageCaydroState extends State<ApiPageCaydro> {
  @override
  Widget build(BuildContext context) {
    TextEditingController pluginsFolder = TextEditingController();

    double allWidth = MediaQuery.of(context).size.width;
    double allheight = MediaQuery.of(context).size.height;
    var lookData = Firestore.instance;
    bool colorPlay = false;
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          var coll = lookData
              .collection("LogicFolder")
              .where("id", isEqualTo: "${snapshotID.data}")
              .get();
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              actions: [
                IconButton(
                  icon: Icon(FontAwesomeIcons.add),
                  onPressed: () {
                    AlertDialogForPluginsFolder(
                        context, allWidth, pluginsFolder, colorPlay, () {
                      setState(() {});
                    });
                  },
                ),
              ],
              backgroundColor: CaydroColors().kDarkTitleBack,
              centerTitle: true,
              title: Text("Api & BackEnd Logic", style: titleStyle),
            ),
            body: Container(
              padding: EdgeInsets.symmetric(horizontal: 0),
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
                        print(allWidth);
                        if (snapshot.hasData) {
                          return Container(
                            height: MediaQuery.of(context).size.height - 100,
                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: (allWidth <= 749)
                                    ? 2
                                    : allWidth < 400
                                        ? 3
                                        : allWidth < 1200
                                            ? 3
                                            : 5,
                              ),
                              scrollDirection: Axis.vertical,
                              dragStartBehavior: DragStartBehavior.start,
                              shrinkWrap: true,
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index) {
                                var datta = snapshot.data![index];
                                return Container(
                                  alignment: Alignment.center,
                                  child: Stack(
                                    children: [
                                      ListTile(
                                        title: HoverAnimation(
                                          curve: Curves.easeInCirc,
                                          duration: Duration(milliseconds: 158),
                                          hoverBackgroundColor:
                                              Colors.transparent,
                                          size: Size(230, 150),
                                          onTap: () {
                                            // Edit here to navigate to another page
                                            Navigator.of(context).push(
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    ApiPageTwo(
                                                  apiTextTitle: datta["title"],
                                                ),
                                              ),
                                            );
                                          },
                                          child: Card(
                                            color:
                                                CaydroColors().kDarkTitleBack,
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
                                              ),
                                            ),
                                          ),
                                          hoverColor: Colors.white,
                                          primaryColor:
                                              CaydroColors().kDarkTitleBack,
                                        ),
                                      ),
                                      Positioned(
                                        top: 0,
                                        right: 0,
                                        child: IconButton(
                                          icon:
                                              Icon(FontAwesomeIcons.deleteLeft),
                                          onPressed: () {
                                            setState(() {
                                              deleteOne(datta.id);
                                            });
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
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
          );
        });
  }
}

void AlertDialogForPluginsFolder(BuildContext context, double allWidth,
    TextEditingController apisFolder, bool colorPlay, Function setState) {
  showDialog(
    context: context,
    builder: (context) {
      return StreamBuilder(
          stream: UserData().getId().asStream(),
          builder: (context, snapshotID) {
            return AlertDialog(
              icon: Padding(
                // padding for arrow back
                padding: EdgeInsets.only(right: allWidth / 1.2),
                child: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
              title: Container(
                width: allWidth,
                child: Column(
                  children: [
                    AnimatedTextKit(
                      repeatForever: true,
                      animatedTexts: [
                        ColorizeAnimatedText(
                            'Here You Can Create Add Api Logics',
                            textAlign: TextAlign.center,
                            speed: const Duration(seconds: 2),
                            textStyle: const TextStyle(
                                fontSize: 50, fontFamily: "mainFont"),
                            colors: CaydroColors().colorizeColors)
                      ],
                    ),
                    Divider(
                      height: 50,
                      indent: allWidth / 4,
                      endIndent: allWidth / 4,
                    ),
                  ],
                ),
              ),
              content: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 500,
                    padding: EdgeInsets.only(top: 50),
                    child: CaydroTextField(
                        title: "Api Logic folder name",
                        padding: 20,
                        controller: apisFolder),
                  ),
                  SizedBox(
                    height: 100,
                  ),
                  Container(
                    width: 200,
                    height: 50,
                    child: ElevatedButton(
                      onHover: (value) {
                        setState.call();
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: colorPlay == false
                              ? CaydroColors().kDarkTitleBack
                              : Colors.white,
                          shape: StadiumBorder()),
                      child: Text(
                        "Save",
                        style: TextStyle(
                            fontFamily: "mainFont",
                            color: colorPlay == false
                                ? Colors.white
                                : CaydroColors().kDarkTitleBack),
                      ),
                      onPressed: () {
                        if (apisFolder.text.isNotEmpty) {
                          CaydroFireBase().addDataWithCollection(
                            "LogicFolder",
                            {
                              "title": apisFolder.text.trim(),
                              "id": snapshotID.data.toString(),
                            },
                          );
                          setState.call();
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

deleteOne(id) {
  Firestore.instance.collection("LogicFolder").document(id).delete();
}
