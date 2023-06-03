import 'package:clipboard/clipboard.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:avatar_glow/avatar_glow.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'package:notes/Chat/Consts/Colors.dart';
import 'package:notes/Chat/Consts/Styles.dart';
import 'package:notes/Chat/Consts/caydroLogics.dart';
import 'package:notes/Chat/Services/Api_Service.dart';
import 'package:notes/Chat/Widgets/Custom_TextField_for_Chat.dart';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/TextFont.dart';
import '../Models/chat_model.dart';

class ChatPageAI extends StatefulWidget {
  ChatPageAI({super.key});

  @override
  State<ChatPageAI> createState() => _ChatPageAIState();
}

class _ChatPageAIState extends State<ChatPageAI> {
  bool tftkr = false;
  String apiKey = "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";

  TextEditingController text = TextEditingController();

  final List<ChatMessage> message = [];
  bool isListening = false;
  var scrollController = ScrollController();
  bool colorCheck = false;
  scrollMethod() {
    scrollController.animateTo(scrollController.position.maxScrollExtent + 200,
        duration: Duration(seconds: 1), curve: Curves.easeInOut);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: CaydroColors().kDarkTitleBack,
        elevation: 0,
        title: Text('Caydro Limited Edition', style: textTitle),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        actions: [
          IconButton(
              onPressed: () {
                setState(() {
                  message.clear();
                });
              },
              icon: Icon(Icons.refresh)),
        ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Column(children: [
          !isListening
              ? DefaultTextStyle(
                  style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: colorCheck == true
                          ? CaydroColors().kDarkTitleBack
                          : Colors.white,
                      fontFamily: "mainFont",
                      fontSize: 25),
                  child: AnimatedTextKit(
                    onFinished: () {
                      setState(() {
                        colorCheck = true;
                      });
                    },
                    isRepeatingAnimation: false,
                    animatedTexts: [
                      TyperAnimatedText('Chat-GPT Turbo',
                          speed: Duration(milliseconds: 100)),
                    ],
                    onTap: () {
                      print("Tap Event");
                    },
                  ),
                )
              : CircularProgressIndicator(
                  color: CaydroColors().kDarkTitleBack,
                ),
          SizedBox(height: 12),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView.builder(
                  controller: scrollController,
                  itemCount: message.length,
                  itemBuilder: (context, int index) {
                    var chat = message[index];

                    return ChatBubble(chattext: chat.text, type: chat.type);
                  }),
            ),
          ),
          SizedBox(
            height: 12,
          ),
          Expanded(
            flex: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 10,
                  child: Container(
                      margin: EdgeInsets.only(right: 60),
                      child: CustomTextField(
                        controller: text,
                        hintText: "Ask Anything..",
                        label: "Enter your questions here.. ",
                        onSubmitted: (val) {
                          setState(() {
                            isListening = true;
                            scrollMethod();
                            print('${isListening}');
                          });
                          LogicImportantMethods(context);
                          scrollMethod();
                        },
                      )),
                ),
                Expanded(
                  flex: 0,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: StadiumBorder(),
                      backgroundColor: CaydroColors().kDarkTitleBack,
                      padding:
                          EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                    ),
                    onPressed: () async {
                      setState(() {
                        isListening = true;
                        scrollMethod();
                      });

                      await LogicImportantMethods(context);
                    },
                    child: Icon(
                      Icons.done_all,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 4,
          ),
        ]),
      ),
    );
  }

  Future<void> LogicImportantMethods(BuildContext context) async {
    isListening = true;
    if (text.text.isNotEmpty) {
      scrollMethod();
      if (text.text == "who are you" ||
          text.text == "who" ||
          text.text == "how did you created" ||
          text.text == "what are you doing?" ||
          text.text == "what are you making?" ||
          text.text == "what are you doin?" ||
          text.text == "what can you do for me" ||
          text.text == "what can you do" ||
          text.text == "what can you" ||
          text.text == "how do you work?" ||
          text.text == "how you work?" ||
          text.text == "who made you" ||
          text.text == "who made yo" ||
          text.text == "who created yo" ||
          text.text == "who created you" ||
          text.text == "who create yo" ||
          text.text == "who are yo") {
        Future.delayed(
            Duration(
              milliseconds: 2000,
            ), () {
          setState(() {
            message
                .add(ChatMessage(text: text.text, type: ChatMessageType.user));
            message.add(ChatMessage(text: caydro, type: ChatMessageType.bot));
            text.clear();
            scrollMethod();
            setState(() {
              tftkr = true;
              isListening = false;
            });
          });
        });
      } else if (text.text == "who is caydro" ||
          text.text == "caydro" ||
          text.text == "caydr" ||
          text.text == "who is caydro" ||
          text.text == "what is caydro" ||
          text.text == "what is caydr" ||
          text.text == "what is cydro" ||
          text.text == "who caydro" ||
          text.text == "who caydo" ||
          text.text == "who cadro") {
        setState(() {
          message.add(ChatMessage(text: caydro2, type: ChatMessageType.bot));
        });

        scrollMethod();
        text.clear();
        return;
      } else if (text.text.contains("Egypt".toLowerCase())) {
        message.add(ChatMessage(text: text.text, type: ChatMessageType.user));
        var msg = await ApiServices.sendMessage(text.text);
        text.clear();
        scrollMethod();
        msg = msg;
        setState(() {
          message.add(ChatMessage(
              text: "Masr Om El Donya ely heya $msg",
              type: ChatMessageType.bot));
        });
      }
      if (tftkr = false) {
        message.add(ChatMessage(text: text.text, type: ChatMessageType.user));
        var msg = await ApiServices.sendMessage(text.text);
        scrollMethod();

        text.clear();
        msg = msg;
        setState(() {
          message.add(ChatMessage(text: msg, type: ChatMessageType.bot));
        });
        scrollMethod();
        isListening = false;
      } else {
        return null;
      }
    } else {
      scrollMethod();
      AwesomeDialog(
        context: context,
        animType: AnimType.topSlide,
        dialogType: DialogType.error,
        title: 'This is Ignored',
        titleTextStyle: textCustom,
        btnOkColor: Colors.red[400],
        btnOkText: "Okay",
        btnOkOnPress: () {},
      )..show();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: CaydroColors().kDarkTitleBack,
          content: Text("Say Somthing"),
        ),
      );
    }
  }

  Widget ChatBubble({required chattext, required ChatMessageType? type}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: CaydroColors().kDarkTitleBack,
          child: type == ChatMessageType.bot
              ? Image.asset(
                  'assets/images/icon.jpg',
                  fit: BoxFit.fill,
                )
              : Icon(FontAwesomeIcons.mandalorian, color: Colors.white),
        ),
        SizedBox(
          width: 12,
        ),
        Expanded(
          child: Container(
              padding: EdgeInsets.all(14),
              margin: EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: type == ChatMessageType.bot
                    ? CaydroColors().kDarkTitleBack
                    : Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: ListTile(
                trailing: IconButton(
                  hoverColor: type == ChatMessageType.bot
                      ? Colors.green
                      : CaydroColors().kDarkTitleBack,
                  icon: Icon(FontAwesomeIcons.copy),
                  color: type == ChatMessageType.bot
                      ? Colors.white
                      : CaydroColors().kDarkTitleBack,
                  onPressed: () {
                    scrollMethod();
                    Clipboard.setData(new ClipboardData(text: chattext));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          duration: Duration(milliseconds: 400),
                          content: Text(
                            "Copied",
                            style: titleStyle,
                            textAlign: TextAlign.center,
                          ),
                          backgroundColor: CaydroColors().kDarkTitleBack),
                    );
                  },
                ),
                title: DefaultTextStyle(
                  child: AnimatedTextKit(
                    isRepeatingAnimation: false,
                    totalRepeatCount: 0,
                    animatedTexts: [
                      TyperAnimatedText(chattext,
                          speed: Duration(microseconds: 1111)),
                    ],
                  ),
                  style: TextStyle(
                    color: type == ChatMessageType.bot ? Colors.white : bgColor,
                    fontSize: 23,
                    fontFamily: "mainFont",
                  ),
                ),
              )),
        ),
      ],
    );
  }
}
