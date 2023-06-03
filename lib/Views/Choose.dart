import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:notes/Chat/Views/text_to_speech.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/routes.dart';
import 'package:notes/Custom_Mine/Custom_TextField.dart';
import 'package:notes/Views/Plugins.dart';
import 'package:notes/main.dart';
import "package:notes/Consts/Names.dart";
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

    Future<void> doSearch(String text) async {
      if (!await launchUrl(
          Uri.parse('https://www.google.com/search?q=${text}'))) {
        throw Exception("Could not launch");
      }
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: !themeHere
            ? CaydroColors().kDarkTitleBack
            : CaydroColors().klightTitleBack,
        centerTitle: true,
        title: Text(
          "Choose One",
          style: titleStyle,
        ),
      ),
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 80,
              width: 600,
              child: TextFormField(
                onFieldSubmitted: (val) {
                  doSearch(val);
                },
                keyboardType: TextInputType.url,
                cursorColor: CaydroColors().kDarkTitleBack,
                cursorHeight: 30,
                cursorWidth: 3,
                controller: searchInput,
                decoration: InputDecoration(
                  suffixIcon: Padding(
                    padding: EdgeInsets.all(20),
                    child: Icon(
                      FontAwesomeIcons.google,
                      size: 40,
                      color: CaydroColors().kDarkTitleBack,
                    ),
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 30, vertical: 60),
                  labelStyle: CaydroTextFieldStyle,
                  label: Text("Search"),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: !themeHere
                            ? CaydroColors().kDarkTitleBack
                            : CaydroColors().klightTitleBack),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: !themeHere
                            ? CaydroColors().kDarkTitleBack
                            : CaydroColors().klightTitleBack),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              //Search FIELDS
            ).animate().fadeIn(duration: Duration(seconds: 2)).slide(
                curve: Curves.easeInOutCubic, duration: Duration(seconds: 2)),
            SizedBox(
              height: 100,
            ),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 210,
                    height: 320,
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
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        elevation: 20,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text("Plugins", style: chooseFonts),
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
                  ).animate().fadeIn(duration: Duration(seconds: 2)).slide(
                      curve: Curves.bounceOut, duration: Duration(seconds: 2)),
                  SizedBox(
                    width: 200,
                  ),
                  Container(
                    width: 220,
                    height: 320,
                    child: InkWell(
                      onHover: (call) {},
                      onTap: () {
                        Navigator.of(context).pushNamed(homeCustomWidgets);
                      },
                      child: Card(
                        elevation: 20,
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text("Custom Widgets", style: chooseFonts),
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
                  ).animate().fadeIn(duration: Duration(seconds: 2)).slide(
                      curve: Curves.bounceOut, duration: Duration(seconds: 2)),
                  SizedBox(
                    width: 200,
                  ),
                  Container(
                    width: 220,
                    height: 320,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context)
                            .push(MaterialPageRoute(builder: (context) {
                          return ChatPageAI();
                        }));
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(20))),
                        elevation: 20,
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Text("Chat-GPT", style: chooseFonts),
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
                  ).animate().fadeIn(duration: Duration(seconds: 2)).slide(
                      curve: Curves.bounceOut, duration: Duration(seconds: 2)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
