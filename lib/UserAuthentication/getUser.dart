import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/material.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Consts/firebase_collections.dart';
import 'package:notes/main.dart';

import '../Chat/Consts/Styles.dart';

class UserData {
  var fireAuth = FirebaseAuth.instance;
  var fireStore = Firestore.instance;

  Future checkUser() async {
    var userCheck = await fireAuth.getUser();
    var userlast = userCheck.id;

    return userlast;
  }

  Future getId() async {
    var currentUser = await fireAuth.getUser();

    return currentUser.id;
  }

  Future addNewUser(String email, String password) async {
    await fireAuth.signUp(email, password);
  }

  Future signInUser(String email, String password) async {
    await fireAuth.signIn(email, password);
  }

  Future updateDataCustomWidget(
    String userID,
  ) async {
    var hola = await fireStore
        .collection(customWidgetsData)
        .where("id", isEqualTo: "${userID}")
        .get();
    for (var i in hola) {
      print(i.id);
    }
  }

  signOutUser(BuildContext contxt) {
    fireAuth.signOut();
    AwesomeDialog(
      context: contxt,
      animType: AnimType.topSlide,
      dialogType: DialogType.success,
      title: 'Sucessfully signed out',
      titleTextStyle: themeHere ? textCustom : CaydroSnackBarStyle,
      btnOkColor: CaydroColors().kDarkTitleBack,
      btnOkText: "Okay",
      btnOkOnPress: () {},
    ).show();
  }
}
