import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notes/Chat/Consts/Styles.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Add_plugin_view.dart';
import 'package:url_launcher/url_launcher.dart';

class PluginsTwo extends StatefulWidget {
  PluginsTwo({super.key, required this.titleData});

  @override
  String? titleData;
  @override
  State<PluginsTwo> createState() => _PluginsTwoState();
}

class _PluginsTwoState extends State<PluginsTwo> {
  @override
  Widget build(BuildContext context) {
    @override
    double allWidth = MediaQuery.of(context).size.width;
    var intNum;
    double allHeight = MediaQuery.of(context).size.height;
    var touchFireStore = Firestore.instance;

    var data = widget.titleData;
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshotID) {
          var datCollection = touchFireStore
              .collection("PluginData")
              .where("PluginFolder", isEqualTo: "${widget.titleData}")
              .where("id", isEqualTo: "${snapshotID.data}")
              .get();
          return SizedBox(
            width: double.maxFinite,
            height: double.maxFinite,
            child: AlertDialog(
              scrollable: true,
              icon: IconButton(
                alignment: Alignment.topLeft,
                hoverColor: Colors.transparent,
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              title: Center(
                child: widget.titleData == null || widget.titleData!.isEmpty
                    ? Text(
                        "Folder has no name",
                        style: chooseFonts,
                      )
                    : Container(
                        child: Column(
                          children: [
                            Container(
                              child: AnimatedTextKit(
                                repeatForever: true,
                                animatedTexts: [
                                  ColorizeAnimatedText(widget.titleData!,
                                      textAlign: TextAlign.center,
                                      speed: const Duration(seconds: 2),
                                      textStyle: const TextStyle(
                                          fontSize: 100,
                                          fontFamily: "mainFont"),
                                      colors: CaydroColors().colorizeColors)
                                ],
                              ),
                            ),
                            const Divider(
                              indent: 400,
                              endIndent: 400,
                            )
                          ],
                        ),
                      ),
              ),
              content: StreamBuilder(
                stream: datCollection.asStream(),
                builder: (context, snapshot) {
                  if (snapshot.data == null) {
                    return Column(
                      children: [
                        Center(
                            child: Text(
                          "Searching...",
                          style: customStyle,
                        )),
                        Center(
                          child: CircularProgressIndicator(
                            color: CaydroColors().kDarkTitleBack,
                          ),
                        ),
                      ],
                    );
                  } else if (snapshot.data!.isEmpty) {
                    return Container(
                      child: Text(
                        "No Plugins Yet",
                        textAlign: TextAlign.center,
                        style: chooseFonts2,
                      ),
                    );
                  } else {
                    return SizedBox(
                      height: allHeight,
                      width: allWidth,
                      child: GridView.builder(
                              padding: const EdgeInsets.all(50),
                              itemCount: snapshot.data!.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                      mainAxisExtent: 130, crossAxisCount: 3),
                              itemBuilder: (context, index) {
                                var datta = snapshot.data![index];
                                var dattafilter = datta["title"];

                                return InkWell(
                                  onTap: () async {
                                    try {
                                      await launchUrl(
                                          Uri.parse("${datta["link"]}"));
                                    } catch (e) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                              backgroundColor:
                                                  CaydroColors().kDarkTitleBack,
                                              content: Text(
                                                "Website You Added is not able to open in browser please recheck it",
                                                style: CaydroSnackBarStyle,
                                              )));
                                      Navigator.of(context).pop();

                                      print("done");
                                    }
                                  },
                                  child: Card(
                                    shape: BeveledRectangleBorder(
                                        borderRadius: BorderRadius.circular(5)),
                                    color: CaydroColors().kDarkTitleBack,
                                    child: ListTile(
                                      title: Container(
                                        alignment: Alignment.center,
                                        child: Text(
                                          "${datta["title"]}",
                                          style: const TextStyle(
                                              fontSize: 24,
                                              fontFamily: "mainFont",
                                              fontStyle: FontStyle.italic),
                                        ),
                                      ),
                                      trailing: IconButton(
                                        icon: const Icon(
                                            FontAwesomeIcons.deleteLeft),
                                        onPressed: () {
                                          setState(() {
                                            deleteOne(datta.id);
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                );
                              })
                          .animate()
                          .fadeIn(duration: const Duration(seconds: 2)),
                    );
                  }
                },
              ),
              actions: [
                IconButton(
                    onPressed: () {
                      Navigator.of(context)
                          .push(MaterialPageRoute(builder: (context) {
                        return AddPluginPage(
                          plugFolder: data,
                        );
                      }));
                    },
                    icon: const Icon(FontAwesomeIcons.add))
              ],
              actionsPadding: const EdgeInsets.all(30),
            ),
          );
        });
  }
}

deleteOne(id) {
  Firestore.instance.collection("PluginData").document(id).delete();
}
