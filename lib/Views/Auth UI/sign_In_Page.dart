import "package:awesome_dialog/awesome_dialog.dart";
import "package:flutter/material.dart";
import "package:font_awesome_flutter/font_awesome_flutter.dart";
import "package:lottie/lottie.dart";
import "package:notes/Consts/Colors.dart";
import "package:notes/Consts/TextFont.dart";
import "package:notes/Custom_Mine/Custom_Auth_TextField.dart";
import "package:notes/UserAuthentication/getUser.dart";
import "package:notes/Views/Auth%20UI/sign_up_page.dart";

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
                  icon: Icon(FontAwesomeIcons.backwardStep),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )),
            body: Container(
              width: screenWidth,
              height: screenHeight,
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Lottie.network(
                        "https://assets5.lottiefiles.com/packages/lf20_jfXcHs2ED8.json"),
                  ),
                  SizedBox(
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
                            padding: EdgeInsets.all(40),
                            child: Container(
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
                              Container(
                                width: 500,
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
                                  print(obtscure);
                                },
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("New User? Try it Out "),
                              TextButton(
                                  style: TextButton.styleFrom(
                                      textStyle: TextStyle(
                                          color:
                                              CaydroColors().kDarkTitleBack)),
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                SignUpPage()));
                                    setState(() {});
                                    //Last Thing You made the the SignUp Link between pages // signIn auth is done
                                  },
                                  child: Text("Sign Up")),
                            ],
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            width: 350,
                            height: 40,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CaydroColors().kDarkTitleBack,
                                shape: StadiumBorder(),
                              ),
                              child: Text("Sign In"),
                              onPressed: () async {
                                print(email.text);

                                try {
                                  await UserData()
                                      .signInUser(email.text, password.text);
                                  Navigator.of(context).pop();
                                  SnackBar(
                                    backgroundColor:
                                        CaydroColors().kDarkTitleBack,
                                    content: Text("Hello ${email.text}",
                                        style: CaydroSnackBarStyle),
                                  );

                                  setState(() {});
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor:
                                          CaydroColors().kDarkTitleBack,
                                      content: Text("${e.toString()}",
                                          style: CaydroSnackBarStyle),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                          SizedBox(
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
