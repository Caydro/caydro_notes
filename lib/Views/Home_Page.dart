import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/Custom_Mine/Custom_Container.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Auth%20UI/sign_In_Page.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key, required this.setState});

  @override
  State<HomePage> createState() => _HomePageState();
  VoidCallback? setState;
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    double allWidth = MediaQuery.of(context).size.width;
    print(allWidth);
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: allWidth,
            decoration: const BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(
                      "assets/images/backk.jpg",
                    ))),
            child: Container(),
          ),
          Positioned(
            child: Align(
              alignment: Alignment.topLeft,
              child: Tooltip(
                message: "LogOut",
                child: InkWell(
                  child: Lottie.network(
                      "https://assets3.lottiefiles.com/packages/lf20_GbabwrUY2k.json",
                      width: 120,
                      filterQuality: FilterQuality.high),
                  onTap: () {
                    UserData().signOutUser(context);
                  },
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
                backgroundColor:
                    !themeHere ? Colors.red.shade400 : Colors.black,
              ),
              child: Text(
                !themeHere ? "Light Mode" : "Dark Mode",
              ),
              onPressed: () {
                themeHere = !themeHere;
                widget.setState!.call();
              },
            ),
          ),
          Center(
            child: Container(
              margin: EdgeInsets.only(left: 360, top: 100),
              child: const CaydroCustomContainer(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(0),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Tooltip(
                message: "Sign In",
                child: InkWell(
                  child: Lottie.network(
                      filterQuality: FilterQuality.high,
                      "https://assets9.lottiefiles.com/packages/lf20_jcikwtux.json",
                      width: 200),
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) {
                      return const SignInPage();
                    }));
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
