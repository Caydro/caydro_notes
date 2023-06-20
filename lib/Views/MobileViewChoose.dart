import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:notes/Chat/Views/text_to_speech.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/routes.dart';
import 'package:notes/Views/Plugins.dart';

class MobileViewForChoose extends StatelessWidget {
  const MobileViewForChoose({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Expanded(
                  flex: 0,
                  child: Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (context) {
                          return PluginsPage();
                        }));
                      },
                      child: ListTile(
                          title: Container(
                            child: AnimatedTextKit(
                              repeatForever: true,
                              animatedTexts: [
                                ColorizeAnimatedText("Plugins",
                                    speed: const Duration(seconds: 2),
                                    textStyle: const TextStyle(
                                        fontSize: 30, fontFamily: "mainFont"),
                                    colors: CaydroColors().colorizeColors)
                              ],
                            ),
                          ),
                          subtitle: Image.asset(
                            "assets/images/coding.png",
                            fit: BoxFit.contain,
                            width: 120,
                          )),
                    ),
                  ))
              .animate()
              .fade(duration: const Duration(seconds: 2))
              .slide(
                  curve: Curves.fastEaseInToSlowEaseOut,
                  duration: const Duration(seconds: 2)),
          Expanded(
                  flex: 0,
                  child: Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(homeCustomWidgets);
                      },
                      child: ListTile(
                          title: Container(
                            child: AnimatedTextKit(
                              repeatForever: true,
                              animatedTexts: [
                                ColorizeAnimatedText("Snippest Of Code",
                                    speed: const Duration(seconds: 2),
                                    textStyle: const TextStyle(
                                        fontSize: 30, fontFamily: "mainFont"),
                                    colors: CaydroColors().colorizeColors)
                              ],
                            ),
                          ),
                          subtitle: Image.asset(
                            "assets/images/custom.png",
                            fit: BoxFit.contain,
                            width: 120,
                          )),
                    ),
                  ))
              .animate()
              .fade(duration: const Duration(seconds: 2))
              .slide(
                  curve: Curves.fastEaseInToSlowEaseOut,
                  duration: const Duration(seconds: 2)),
          Expanded(
                  flex: 0,
                  child: Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(homeApis);
                      },
                      child: ListTile(
                          title: Container(
                            child: AnimatedTextKit(
                              repeatForever: true,
                              animatedTexts: [
                                ColorizeAnimatedText("Apis & Logic",
                                    speed: const Duration(seconds: 2),
                                    textStyle: const TextStyle(
                                        fontSize: 30, fontFamily: "mainFont"),
                                    colors: CaydroColors().colorizeColors)
                              ],
                            ),
                          ),
                          subtitle: Image.asset(
                            "assets/images/api2.png",
                            fit: BoxFit.contain,
                            width: 120,
                          )),
                    ),
                  ))
              .animate()
              .fade(duration: const Duration(seconds: 2))
              .slide(
                  curve: Curves.fastEaseInToSlowEaseOut,
                  duration: const Duration(seconds: 2)),
          Expanded(
                  flex: 0,
                  child: Card(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (context) {
                          return const ChatPageAI();
                        }));
                      },
                      child: ListTile(
                          title: Container(
                            child: AnimatedTextKit(
                              repeatForever: true,
                              animatedTexts: [
                                ColorizeAnimatedText("CHATGPT-4",
                                    speed: const Duration(seconds: 2),
                                    textStyle: const TextStyle(
                                        fontSize: 30, fontFamily: "mainFont"),
                                    colors: CaydroColors().colorizeColors)
                              ],
                            ),
                          ),
                          subtitle: Image.asset(
                            "assets/images/brain.png",
                            fit: BoxFit.contain,
                            width: 120,
                          )),
                    ),
                  ))
              .animate()
              .fade(duration: const Duration(seconds: 2))
              .slide(
                  curve: Curves.fastEaseInToSlowEaseOut,
                  duration: const Duration(seconds: 2)),
        ],
      ),
    );
  }
}
