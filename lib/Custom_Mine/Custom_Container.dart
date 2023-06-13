import 'package:firedart/auth/exceptions.dart';
import 'package:firedart/auth/user_gateway.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:notes/Consts/Names.dart';
import 'package:firedart/firedart.dart';
import 'package:notes/Consts/TextFont.dart';
import 'package:notes/UserAuthentication/getUser.dart';
import 'package:notes/Views/Auth%20UI/sign_In_Page.dart';

class CaydroCustomContainer extends StatefulWidget {
  CaydroCustomContainer({
    super.key,
  });

  @override
  State<CaydroCustomContainer> createState() => _CaydroCustomContainerState();
}

class _CaydroCustomContainerState extends State<CaydroCustomContainer> {
  @override
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshot) {
          return Container(
            child: Stack(
              children: [
                Container(
                  child: Builder(builder: (context) {
                    return InkWell(
                      child: Icon(
                        Icons.home,
                        color: !themeHere ? Color(0xff181818) : Colors.white,
                        size: 200,
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, "HomeOfNotes");
                      },
                    );
                  }),
                ),
              ],
            )
                .animate(
                  autoPlay: true,
                )
                .fadeIn(
                  duration: Duration(seconds: 5),
                )
                .fadeIn(curve: Curves.elasticOut),
          );
        });
  }
}
