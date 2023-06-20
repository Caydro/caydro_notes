import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firedart/firedart.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Chat/Consts/Styles.dart';
import 'package:notes/Consts/Colors.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/Custom_Mine/Custom_Auth_TextField.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Auth%20UI/sign_In_Page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController mainName = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double wid = MediaQuery.of(context).size.width;
    double hei = MediaQuery.of(context).size.height;
    var touchFire = Firestore.instance;
    var collectionFire = touchFire.collection(userDataSignUp);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CaydroColors().kDarkTitleBack,
        title: Text("Sign Up easily", style: titleStyle),
        centerTitle: true,
      ),
      body: SizedBox(
        width: wid,
        height: hei,
        child: Row(
          children: [
            wid <= 400
                ? Container()
                : Expanded(
                    flex: 1,
                    child: Lottie.network(
                        "https://assets4.lottiefiles.com/packages/lf20_UW8DlCRljO.json"),
                  ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Lottie.network(
                          "https://assets10.lottiefiles.com/packages/lf20_TwMAB48r0t.json"),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Expanded(
                      flex: 1,
                      child: CustomAuthTextField(
                        title: "Nickname",
                        controller: mainName,
                        obtscure: false,
                        padding: 20,
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Expanded(
                      flex: 1,
                      child: CustomAuthTextField(
                        title: "Email Address",
                        controller: email,
                        obtscure: false,
                        padding: 20,
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Expanded(
                      flex: 1,
                      child: CustomAuthTextField(
                        title: "Password",
                        controller: password,
                        obtscure: true,
                        padding: 30,
                      ),
                    ),
                    SizedBox(
                      height: 50,
                      child: Row(children: [
                        Text("Already Have An Account", style: Ziadtest),
                        TextButton(
                          child: Text("Login",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: wid <= 400 ? 16 : 22,
                              )),
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => const SignInPage(),
                              ),
                            );
                          },
                        ),
                      ]),
                    ),
                    Expanded(
                      flex: 1,
                      child: SizedBox(
                        width: 400,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: CaydroColors().kDarkTitleBack,
                            shape: LinearBorder.top(
                                side: const BorderSide(color: Colors.white)),
                          ),
                          child: Text("Sign Up", style: titleStyle),
                          onPressed: () async {
                            // We created UUI FOR SIGNUP NEED TO MAKE LOGIC THEN TEST THE PLUGIN PAGES AND OTHER THAT AUTH IS WORKING
                            try {
                              await UserData()
                                  .addNewUser(email.text, password.text);

                              await collectionFire.add({
                                "name": mainName.text,
                                "email": email.text,
                              });

                              AwesomeDialog(
                                width: 200,
                                context: context,
                                dialogType: DialogType.success,
                                animType: AnimType.rightSlide,
                                title: 'Congratulations',
                                btnOkColor: CaydroColors().kDarkTitleBack,
                                desc:
                                    'Hello ${mainName.text},Your Email ${email.text} is successfully Signed Up',
                                btnOkOnPress: () {
                                  Navigator.of(context)
                                      .pushReplacement(MaterialPageRoute(
                                    builder: (context) => const SignInPage(),
                                  ));
                                },
                              ).show();
                            } catch (e) {
                              AwesomeDialog(
                                context: context,
                                dialogType: DialogType.error,
                                animType: AnimType.rightSlide,
                                title: 'Error',
                                desc: ': $e',
                                btnOkOnPress: () {},
                                btnOkColor: CaydroColors().kDarkTitleBack,
                              ).show();
                            }

                            //backk :)
                          },
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
