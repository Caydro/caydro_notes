// ignore_for_file: override_on_non_overriding_member, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:notes/Consts/Names.dart';
import 'package:notes/Views/Choose.dart';
import 'package:notes/Views/Custom_Widgets_Page.dart';
import 'package:notes/Views/Home_Page.dart';

import 'package:firebase_core/firebase_core.dart';
// DART FIRE IS WORKING WOOOOH//////////////////////

import 'package:firedart/firedart.dart';
import 'package:notes/windows_manager_package.dart';
import 'Consts/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Firestore.initialize("newdesktopapp");

  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyCwdnhIXD7f7HIx6GjHbMUABi-F2cbfB40",
          appId: "1:70227098422:web:1993ceb2f1b22a612c9197",
          messagingSenderId: "70227098422",
          projectId: "newdesktopapp"));
  CaydroWindowsManager().toolBarController().then((value) => print(value));
  //last update
  runApp(MaterialCall());
}

class MaterialCall extends StatefulWidget {
  @override
  State<MaterialCall> createState() => _MaterialCallState();
}

class _MaterialCallState extends State<MaterialCall> {
  @override
  bool caydroCheckk = false;
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          "$homePage1": (context) => HomeChoose(),
          homeCustomWidgets: (context) => PageCustomWidgets(),
        },
        theme: !themeHere ? ThemeData.dark() : ThemeData.light(),
        title: "CaydroasdsadsadPlugins",
        home: HomePage());
  }
}
