import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Chat/Views/text_to_speech.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/routes.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Auth%20UI/sign_In_Page.dart';
import 'package:notes/Views/Home_Page.dart';
import 'package:notes/Views/MobileViewChoose.dart';
import 'package:notes/Views/Plugins.dart';

import "package:notes/Consts/Names.dart";
import 'package:notes/main.dart';
import 'package:notes/url_controller/url_control.dart';

class HomeChoose extends StatefulWidget {
  const HomeChoose({super.key});

  @override
  State<HomeChoose> createState() => _HomeChooseState();
}

class _HomeChooseState extends State<HomeChoose> {
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    allWidthApp = allWidth;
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
                    : Tooltip(
                        message: "Need To Sign In",
                        child: InkWell(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => SignInPage(),
                              ),
                            );
                          },
                          child: LottieBuilder.network(
                            "https://assets7.lottiefiles.com/packages/lf20_jvki4wd1.json",
                            width: 100,
                            filterQuality: FilterQuality.high,
                          ),
                        ),
                      ),
              ],
              leading: IconButton(
                icon: Icon(
                  Icons.home,
                  size: 40,
                ),
                onPressed: () {
                  Navigator.of(context).pushReplacementNamed(homeSign);
                },
              ),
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
                      "🔐  Login Or Register  📝",
                      style: titleStyle,
                    ),
            ),
            body: StreamBuilder(
                stream: UserData().getId().asStream(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Container(
                      width: allWidth,
                      height: allHeight,
                      child: Column(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Container(
                                    padding: const EdgeInsets.all(30),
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
                                          padding: const EdgeInsets.all(20),
                                          child: Icon(
                                            FontAwesomeIcons.google,
                                            size: 40,
                                            color:
                                                CaydroColors().kDarkTitleBack,
                                          ),
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 30, vertical: 60),
                                        labelStyle: allWidth <= 427
                                            ? caydroTextField
                                            : CaydroTextFieldStyle,
                                        label: const Text("Google Search"),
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
                                allWidth <= 440
                                    ? Container()
                                    : Expanded(
                                        flex: 1,
                                        child: Lottie.network(
                                            "https://assets5.lottiefiles.com/private_files/lf30_SEyHT8.json"),
                                      ),
                              ],
                            )
                                .animate()
                                .fadeIn(duration: const Duration(seconds: 2))
                                .slide(
                                    curve: Curves.easeInOutCubic,
                                    duration: const Duration(seconds: 2)),
                          ),
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: allWidth > 650
                                  ? Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Flexible(
                                          flex: 3,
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
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20))),
                                              elevation: 20,
                                              child: Column(
                                                children: [
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Container(
                                                    child: AnimatedTextKit(
                                                      repeatForever: true,
                                                      animatedTexts: [
                                                        ColorizeAnimatedText(
                                                            "Plugins",
                                                            textAlign: TextAlign
                                                                .center,
                                                            speed:
                                                                const Duration(
                                                                    seconds: 2),
                                                            textStyle:
                                                                const TextStyle(
                                                                    fontSize:
                                                                        30,
                                                                    fontFamily:
                                                                        "mainFont"),
                                                            colors: CaydroColors()
                                                                .colorizeColors)
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
                                                    height: 30,
                                                  ),
                                                  Expanded(
                                                      flex: 1,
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
                                            .fadeIn(
                                                duration:
                                                    const Duration(seconds: 2))
                                            .slide(
                                                curve: Curves.bounceOut,
                                                duration:
                                                    const Duration(seconds: 2)),
                                        const SizedBox(
                                          width: 50,
                                        ),
                                        Flexible(
                                          flex: 3,
                                          child: InkWell(
                                            onHover: (call) {},
                                            onTap: () {
                                              Navigator.of(context)
                                                  .pushNamed(homeCustomWidgets);
                                            },
                                            child: Card(
                                              elevation: 20,
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20))),
                                              child: Column(
                                                children: [
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Container(
                                                    child: AnimatedTextKit(
                                                      repeatForever: true,
                                                      animatedTexts: [
                                                        ColorizeAnimatedText(
                                                            "Snippest Of Code",
                                                            textAlign: TextAlign
                                                                .center,
                                                            speed:
                                                                const Duration(
                                                                    seconds: 2),
                                                            textStyle:
                                                                const TextStyle(
                                                                    fontSize:
                                                                        30,
                                                                    fontFamily:
                                                                        "mainFont"),
                                                            colors: CaydroColors()
                                                                .colorizeColors)
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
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
                                            .fadeIn(
                                                duration:
                                                    const Duration(seconds: 2))
                                            .slide(
                                                curve: Curves.bounceOut,
                                                duration:
                                                    const Duration(seconds: 2)),
                                        const SizedBox(
                                          width: 50,
                                        ),
                                        Flexible(
                                          flex: 3,
                                          child: InkWell(
                                            onHover: (call) {},
                                            onTap: () {
                                              Navigator.of(context)
                                                  .pushNamed(homeApis);
                                            },
                                            child: Card(
                                              elevation: 20,
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20))),
                                              child: Column(
                                                children: [
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Container(
                                                    child: AnimatedTextKit(
                                                      repeatForever: true,
                                                      animatedTexts: [
                                                        ColorizeAnimatedText(
                                                            "Apis & Logic",
                                                            textAlign: TextAlign
                                                                .center,
                                                            speed:
                                                                const Duration(
                                                                    seconds: 2),
                                                            textStyle:
                                                                const TextStyle(
                                                                    fontSize:
                                                                        30,
                                                                    fontFamily:
                                                                        "mainFont"),
                                                            colors: CaydroColors()
                                                                .colorizeColors)
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
                                                    height: 30,
                                                  ),
                                                  Expanded(
                                                      child: Image.asset(
                                                    "assets/images/api2.png",
                                                    fit: BoxFit.contain,
                                                  )),
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                            .animate()
                                            .fadeIn(
                                                duration:
                                                    const Duration(seconds: 2))
                                            .slide(
                                                curve: Curves.bounceOut,
                                                duration:
                                                    const Duration(seconds: 2)),
                                        SizedBox(
                                          width: 50,
                                        ),
                                        Flexible(
                                          flex: 3,
                                          child: InkWell(
                                            onTap: () {
                                              Navigator.of(context).push(
                                                  MaterialPageRoute(
                                                      builder: (context) {
                                                return const ChatPageAI();
                                              }));
                                            },
                                            child: Card(
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  20))),
                                              elevation: 20,
                                              child: Column(
                                                children: [
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Container(
                                                    child: AnimatedTextKit(
                                                      repeatForever: true,
                                                      animatedTexts: [
                                                        ColorizeAnimatedText(
                                                            "Chat-GPT",
                                                            textAlign: TextAlign
                                                                .center,
                                                            speed:
                                                                const Duration(
                                                                    seconds: 2),
                                                            textStyle:
                                                                const TextStyle(
                                                                    fontSize:
                                                                        30,
                                                                    fontFamily:
                                                                        "mainFont"),
                                                            colors: CaydroColors()
                                                                .colorizeColors)
                                                      ],
                                                    ),
                                                  ),
                                                  const Divider(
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
                                            .fadeIn(
                                                duration:
                                                    const Duration(seconds: 2))
                                            .slide(
                                                curve: Curves.bounceOut,
                                                duration:
                                                    const Duration(seconds: 2)),
                                      ],
                                    )
                                  : MobileViewForChoose(),
                            ),
                          ),
                        ],
                      ),
                    );
                  } else if (snapshot.connectionState == null) {
                    return Container(child: const Text("Error Connections"));
                  } else {
                    return SizedBox(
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
                            padding: const EdgeInsets.all(50),
                            child: SizedBox(
                              height: 60,
                              width: 500,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      CaydroColors().kDarkTitleBack,
                                  shape: const StadiumBorder(),
                                ),
                                child: const Text("Sign In"),
                                onPressed: () {
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              const SignInPage()));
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
