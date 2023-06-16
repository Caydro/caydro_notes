import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_code_editor/flutter_code_editor.dart';
import 'package:flutter_highlight/themes/androidstudio.dart';
import 'package:flutter_highlight/themes/arduino-light.dart';
import 'package:flutter_highlight/themes/atelier-dune-dark.dart';
import 'package:flutter_highlight/themes/atelier-seaside-dark.dart';
import 'package:flutter_highlight/themes/atom-one-light.dart';
import 'package:flutter_highlight/themes/default.dart';
import 'package:flutter_highlight/themes/far.dart';
import 'package:flutter_highlight/themes/github-gist.dart';
import 'package:flutter_highlight/themes/github.dart';
import 'package:flutter_highlight/themes/gml.dart';
import 'package:flutter_highlight/themes/gruvbox-dark.dart';
import 'package:flutter_highlight/themes/monokai-sublime.dart';
import 'package:flutter_highlight/themes/monokai.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Views/Names_choose.dart';
import 'package:highlight/languages/dart.dart';
import 'package:highlight/languages/php.dart';
import 'package:highlight/languages/javascript.dart';
import 'package:flutter_highlight/themes/atom-one-dark.dart';

class CaydroAlertDialogLogics extends StatefulWidget {
  CaydroAlertDialogLogics(
      {super.key,
      required this.title,
      required this.note,
      required this.languageCheck});

  @override
  State<CaydroAlertDialogLogics> createState() =>
      _CaydroAlertDialogLogicsState();
  String? title;

  String? note;
  Object? languageCheck;
}

class _CaydroAlertDialogLogicsState extends State<CaydroAlertDialogLogics> {
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    return AlertDialog(
      icon: Padding(
        padding: EdgeInsets.only(right: allWidth / 1.2),
        child: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.of(context).pop();
            }),
      ),
      scrollable: true,
      title: Column(
        children: [
          Divider(
            indent: allWidth / 4,
            endIndent: allWidth / 4,
            color: CaydroColors().kDarkTitleBack,
          ),
          Container(
            child: AnimatedTextKit(
              repeatForever: true,
              animatedTexts: [
                ColorizeAnimatedText(
                  '${widget.title}',
                  textAlign: TextAlign.center,
                  speed: const Duration(seconds: 2),
                  textStyle: const TextStyle(
                    fontSize: 100,
                    fontFamily: "mainFont",
                  ),
                  colors: CaydroColors().colorizeColors,
                ),
              ],
            ),
          ),
          Divider(
            indent: allWidth / 4,
            endIndent: allWidth / 4,
            color: CaydroColors().kDarkTitleBack,
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        height: double.maxFinite,
        child: CodeTheme(
          data: CodeThemeData(
            styles: widget.languageCheck == "PHP"
                ? monokaiSublimeTheme
                : gruvboxDarkTheme,
          ),
          child: CodeField(
            cursorColor: CaydroColors().kDarkTitleBack,
            background: Colors.black26,
            textSelectionTheme: TextSelectionThemeData(
              cursorColor: CaydroColors().kDarkTitleBack,
              selectionColor: ColorEffect.defaultValue,
            ),
            controller: CodeController(
              language: widget.languageCheck == "PHP" ? php : javascript,
              text: "${widget.note}",
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          padding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 10,
          ),
          icon: Icon(
            Icons.copy_all,
            size: 30,
            color: CaydroColors().kDarkTitleBack,
          ),
          onPressed: () {
            FlutterClipboard.copy(
              widget.note!,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "${widget.title} has been copied to clipboard",
                  style: CaydroSnackBarStyle,
                ),
                backgroundColor: CaydroColors().kDarkTitleBack,
              ),
            );
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
