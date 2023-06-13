import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Chat/Consts/Styles.dart';
import 'package:notes/Consts/Code_Style.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:firedart/firedart.dart';
import 'package:notes/Firebas_all_logic/firebase_desktop_data.dart';
import 'package:notes/Models/Plugins_model.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Plugins.dart';

class AddPluginPage extends StatefulWidget {
  AddPluginPage({
    super.key,
    required this.plugFolder,
  });

  @override
  State<AddPluginPage> createState() => _AddPluginPageState();
  String? plugFolder;
}

class _AddPluginPageState extends State<AddPluginPage> {
  TextEditingController pluginTitle = TextEditingController();
  TextEditingController pluginLink = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var hola = Firestore.instance;
    var coll = hola.collection("PluginData");
    double allWidth = MediaQuery.of(context).size.width;
    double allHeight = MediaQuery.of(context).size.height;

    return StreamBuilder(
        stream: coll.stream,
        builder: (context, snapshot) {
          return StreamBuilder(
              stream: UserData().getId().asStream(),
              builder: (context, snapshot) {
                return Scaffold(
                  appBar: AppBar(
                    centerTitle: true,
                    backgroundColor: CaydroColors().kDarkTitleBack,
                    title: Text(
                      "Add Your Plugin",
                      style: titleStyle,
                    ),
                  ),
                  body: SingleChildScrollView(
                    padding: EdgeInsets.all(20),
                    child: Container(
                      width: allWidth,
                      child: Column(
                        children: [
                          LottieBuilder.network(
                            "https://assets3.lottiefiles.com/packages/lf20_2glqweqs.json",
                            height: 400,
                          ),
                          Container(
                            width: allWidth - 600,
                            child: CaydroTextField(
                                title: "Plugin title",
                                padding: 20,
                                controller: pluginTitle),
                          ),
                          SizedBox(
                            height: 50,
                          ),
                          Container(
                            width: allWidth - 400,
                            child: CaydroTextField(
                                title: "Url Link",
                                padding: 20,
                                controller: pluginLink),
                          ),
                          SizedBox(
                            height: 50,
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: StadiumBorder(),
                              backgroundColor: CaydroColors().kDarkTitleBack,
                              padding: EdgeInsets.symmetric(
                                horizontal: 70,
                              ),
                            ),
                            onPressed: () {
                              String data = widget.plugFolder.toString();
                              print(widget.plugFolder);
                              CaydroFireBase().addDataWithCollection(
                                "PluginData",
                                PluginsModel(
                                  link: pluginLink.text,
                                  title: pluginTitle.text,
                                  pluginFolder: "$data",
                                  userId: snapshot.data,
                                ).toMap(),
                              );
                              Navigator.of(context).pop();
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                backgroundColor: CaydroColors().kDarkTitleBack,
                                content: Text(
                                  "${pluginTitle.text} Added Successfully to ${widget.plugFolder.toString()}",
                                  style: customStyle,
                                  textAlign: TextAlign.center,
                                ),
                              ));
                            },
                            child: Text(
                              "Save",
                              style: textTitle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              });
        });
  }
}
