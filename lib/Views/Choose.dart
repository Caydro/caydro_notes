import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Chat/Views/text_to_speech.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/routes.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Auth%20UI/sign_In_Page.dart';
import 'package:notes/Views/Plugins.dart';

import "package:notes/Consts/Names.dart";
import 'package:notes/url_controller/url_control.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeChoose extends StatefulWidget {
  const HomeChoose({super.key});

  @override
  State<HomeChoose> createState() => _HomeChooseState();
}

class _HomeChooseState extends State<HomeChoose> {
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    double allHeight = MediaQuery.of(context).size.height;
    TextEditingController searchInput = TextEditingController();

    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
              actions: [
                snapshot.hasData
                    ? InkWell(
                        onTap: () {
                          CaydroUrlController().gitHub();
                        },
                        child: Lottie.network(
                          "https://assets6.lottiefiles.com/packages/lf20_cwqf5i6h.json",
                          fit: BoxFit.cover,
                        ),
                      )
                    : LottieBuilder.network(
                        "https://assets7.lottiefiles.com/packages/lf20_jvki4wd1.json",
                        width: 100,
                        filterQuality: FilterQuality.high,
                      )
              ],
              backgroundColor: !themeHere
                  ? CaydroColors().kDarkTitleBack
                  : CaydroColors().klightTitleBack,
              centerTitle: true,
              title: snapshot.hasData
                  ? Text(
                      "Choose One",
                      style: titleStyle,
                    )
                  : Text(
                      "You Need To Sign In or Up",
                      style: titleStyle,
                    ),
            ),
            body: StreamBuilder(
                stream: UserData().getId().asStream(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      width: double.infinity,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 2,
                                  child: Container(
                                    padding: EdgeInsets.all(30),
                                    child: TextFormField(
                                      onFieldSubmitted: (val) {
                                        CaydroUrlController().doSearch(val);
                                        setState(() {
                                          val = " ";
                                        });
                                      },
                                      keyboardType: TextInputType.url,
                                      cursorColor:
                                          CaydroColors().kDarkTitleBack,
                                      cursorHeight: 30,
                                      cursorWidth: 3,
                                      controller: searchInput,
                                      decoration: InputDecoration(
                                        suffixIcon: Padding(
                                          padding: EdgeInsets.all(20),
                                          child: Icon(
                                            FontAwesomeIcons.google,
                                            size: 40,
                                            color:
                                                CaydroColors().kDarkTitleBack,
                                          ),
                                        ),
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 30, vertical: 60),
                                        labelStyle: CaydroTextFieldStyle,
                                        label: Text("Google Search"),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: !themeHere
                                                  ? CaydroColors()
                                                      .kDarkTitleBack
                                                  : CaydroColors()
                                                      .klightTitleBack),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: !themeHere
                                                  ? CaydroColors()
                                                      .kDarkTitleBack
                                                  : CaydroColors()
                                                      .klightTitleBack),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    //Search FIELDS
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: Lottie.network(
                                      "https://assets5.lottiefiles.com/private_files/lf30_SEyHT8.json"),
                                ),
                              ],
                            )
                                .animate()
                                .fadeIn(duration: Duration(seconds: 2))
                                .slide(
                                    curve: Curves.easeInOutCubic,
                                    duration: Duration(seconds: 2)),
                          ),
                          Expanded(
                            flex: 2,
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(30),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.of(context).push(
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return PluginsPage();
                                              },
                                            ),
                                          );
                                        },
                                        child: Card(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(20))),
                                          elevation: 20,
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("Plugins",
                                                  style: chooseFonts),
                                              Divider(
                                                height: 30,
                                              ),
                                              Expanded(
                                                  child: Image.asset(
                                                "assets/images/coding.png",
                                                fit: BoxFit.contain,
                                              )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                        .animate()
                                        .fadeIn(duration: Duration(seconds: 2))
                                        .slide(
                                            curve: Curves.bounceOut,
                                            duration: Duration(seconds: 2)),
                                    SizedBox(
                                      width: 200,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: InkWell(
                                        onHover: (call) {},
                                        onTap: () {
                                          Navigator.of(context)
                                              .pushNamed(homeCustomWidgets);
                                        },
                                        child: Card(
                                          elevation: 20,
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(20))),
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("Custom Widgets",
                                                  style: chooseFonts),
                                              Divider(
                                                height: 30,
                                              ),
                                              Expanded(
                                                  child: Image.asset(
                                                "assets/images/custom.png",
                                                fit: BoxFit.contain,
                                              )),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                        .animate()
                                        .fadeIn(duration: Duration(seconds: 2))
                                        .slide(
                                            curve: Curves.bounceOut,
                                            duration: Duration(seconds: 2)),
                                    SizedBox(
                                      width: 200,
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (context) {
                                            return ChatPageAI();
                                          }));
                                        },
                                        child: Card(
                                          shape: RoundedRectangleBorder(
                                              borderRadius: BorderRadius.all(
                                                  Radius.circular(20))),
                                          elevation: 20,
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: 10,
                                              ),
                                              Text("Chat-GPT",
                                                  style: chooseFonts),
                                              Divider(
                                                height: 30,
                                              ),
                                              Expanded(
                                                child: Image.asset(
                                                  "assets/images/brain.png",
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                        .animate()
                                        .fadeIn(duration: Duration(seconds: 2))
                                        .slide(
                                            curve: Curves.bounceOut,
                                            duration: Duration(seconds: 2)),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else if (snapshot.connectionState == null) {
                    return Container(child: Text("Error Connections"));
                  } else {
                    return Container(
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Lottie.network(
                                "https://assets6.lottiefiles.com/private_files/lf30_kw5jwkm0.json",
                                width: 200),
                          ),
                          Padding(
                            padding: EdgeInsets.all(50),
                            child: Container(
                              height: 60,
                              width: 500,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      CaydroColors().kDarkTitleBack,
                                  shape: StadiumBorder(),
                                ),
                                child: Text("Sign In"),
                                onPressed: () {
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                          builder: (context) => SignInPage()));
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                }),
          );
        });
  }
}
