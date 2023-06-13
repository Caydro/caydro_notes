import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firedart/auth/user_gateway.dart';
import 'package:flutter/material.dart';

import 'package:firedart/firedart.dart';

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
    print(currentUser.id);
    return currentUser.id;
  }

  Future addNewUser(String email, String password) async {
    await fireAuth.signUp(email, password);
  }

  Future signInUser(String email, String password) async {
    await fireAuth.signIn(email, password);

    print("Signed in successfully");
  }

  signOutUser() {
    fireAuth.signOut();
    print("Signed Out");
  }
}
