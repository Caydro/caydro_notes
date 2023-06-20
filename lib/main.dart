// ignore_for_file: override_on_non_overriding_member, prefer_const_constructors

import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/material.dart';

import 'package:notes/Consts/Names.dart';
import 'package:notes/Views/Api_Pages/Api_Page.dart';
import 'package:notes/Views/Choose.dart';
import 'package:notes/Views/Custom_Widgets_Page.dart';
import 'package:notes/Views/Home_Page.dart';
import 'package:firebase_core/firebase_core.dart';
// DART FIRE IS WORKING WOOOOH//////////////////////r

import 'package:firedart/firedart.dart';
import 'package:notes/windows_manager_package.dart';
import 'Consts/routes.dart';

late SharedPreferences sharedPreferences;
late double allWidthApp;
void main() async {
// DART FIRE IS WORKING WOOOOH//////////////////////
  sharedPreferences = await SharedPreferences.getInstance();
  TokenStore token = VolatileStore();
  WidgetsFlutterBinding.ensureInitialized();

  if (Platform.isWindows) {
    CaydroWindowsManager().toolBarController();
  }
  Firestore.initialize("testingassistantfinalnoteproj");
  FirebaseAuth.initialize("AIzaSyD3DVSh7IsXoN-ShSBTdV1t33o_cUHnqAw", token);

  await Firebase.initializeApp(
      options: FirebaseOptions(
          apiKey: "AIzaSyD3DVSh7IsXoN-ShSBTdV1t33o_cUHnqAw",
          authDomain: "testingassistantfinalnoteproj.firebaseapp.com",
          projectId: "testingassistantfinalnoteproj",
          storageBucket: "testingassistantfinalnoteproj.appspot.com",
          messagingSenderId: "390025914532",
          appId: "1:390025914532:web:6c8f12f1df5c7dedb39e31"));
  //last update
  runApp(MaterialCall());
}

class MaterialCall extends StatefulWidget {
  const MaterialCall({super.key});

  @override
  State<MaterialCall> createState() => _MaterialCallState();
}

class _MaterialCallState extends State<MaterialCall> {
  @override
  bool caydroCheckk = false;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        homePage1: (context) => HomeChoose(),
        homeCustomWidgets: (context) => PageCustomWidgets(),
        homeSign: (context) => HomePage(setState: () {
              setState(() {});
            }),
        homeApis: (context) => ApiPageCaydro(),
      },
      theme: !themeHere ? ThemeData.dark() : ThemeData.light(),
      title: "CaydroAssistant",
      home: HomePage(
        setState: () {
          setState(() {});
        },
      ),
    );
  }
}
//Developed By Khaled Mohamed Mohamed Elsaghir 


// Tt Was A good training

// Now You need StateManagement

// Thanks 