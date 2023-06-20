import "package:awesome_dialog/awesome_dialog.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:lottie/lottie.dart";
import "package:notes/Chat/Consts/Styles.dart";
import "package:notes/Consts/Colors.dart";
import "package:notes/Consts/Names.dart";
import "package:notes/Consts/TextFont.dart";
import "package:notes/Custom_Mine/Custom_Auth_TextField.dart";
import "package:notes/UserAuthentication/getUser.dart";
import "package:notes/Views/Auth%20UI/sign_up_page.dart";
import "package:notes/Views/Choose.dart";
import "package:notes/Views/Custom_Widgets_Page.dart";

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool obtscure = true;
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshot) {
          return Scaffold(
            appBar: AppBar(
                backgroundColor: CaydroColors().kDarkTitleBack,
                title: snapshot.hasData
                    ? Text("Already signed In", style: titleStyle)
                    : Text(
                        "Sign In",
                        style: titleStyle,
                      ),
                centerTitle: true,
                leading: IconButton(
                  icon: const Icon(FontAwesomeIcons.backwardStep),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )),
            body: SizedBox(
              width: screenWidth,
              height: screenHeight,
              child: Row(
                children: [
                  screenWidth <= 400
                      ? Container()
                      : Expanded(
                          flex: 2,
                          child: Lottie.network(
                              "https://assets5.lottiefiles.com/packages/lf20_jfXcHs2ED8.json"),
                        ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    flex: 2,
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Lottie.network(
                              "https://assets5.lottiefiles.com/temp/lf20_kul3rQ.json",
                              width: 200),
                          Padding(
                            padding: const EdgeInsets.all(40),
                            child: SizedBox(
                              width: 600,
                              child: CustomAuthTextField(
                                obtscure: false,
                                title: "Email",
                                controller: email,
                                padding: 30,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: screenWidth <= 400 ? 300 : 500,
                                child: CustomAuthTextField(
                                    obtscure: obtscure,
                                    title: "Password",
                                    controller: password,
                                    padding: 30),
                              ),
                              IconButton(
                                icon: Icon(
                                  Icons.password,
                                  color: CaydroColors().kDarkTitleBack,
                                ),
                                onPressed: () {
                                  setState(() {
                                    if (obtscure) {
                                      obtscure = false;
                                    } else {
                                      obtscure = true;
                                    }
                                  });
                                },
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text("New User? Try it Out "),
                              TextButton(
                                  style: TextButton.styleFrom(
                                      textStyle: TextStyle(
                                          color:
                                              CaydroColors().kDarkTitleBack)),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                const SignUpPage()));
                                    setState(() {});
                                    //Last Thing You made the the SignUp Link between pages // signIn auth is done
                                  },
                                  child: const Text("Sign Up")),
                            ],
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          SizedBox(
                            width: 350,
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CaydroColors().kDarkTitleBack,
                                shape: const StadiumBorder(),
                              ),
                              child: const Text("Sign In"),
                              onPressed: () async {
                                try {
                                  await UserData()
                                      .signInUser(email.text, password.text);

                                  AwesomeDialog(
                                    context: context,
                                    animType: AnimType.topSlide,
                                    dialogType: DialogType.success,
                                    title: 'Sucessfully Logged in',
                                    titleTextStyle: themeHere
                                        ? textCustom
                                        : CaydroSnackBarStyle,
                                    btnOkColor: CaydroColors().kDarkTitleBack,
                                    btnOkText: "Okay",
                                    btnOkOnPress: () {
                                      Navigator.of(context).push(
                                        MaterialPageRoute(
                                          builder: (context) => HomeChoose(),
                                        ),
                                      );
                                    },
                                  ).show();

                                  setState(() {});
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor:
                                          CaydroColors().kDarkTitleBack,
                                      content: Text(e.toString(),
                                          style: CaydroSnackBarStyle),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        });
  }
}
