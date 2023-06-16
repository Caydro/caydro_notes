import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:notes/Consts/Names.dart';
import 'package:notes/UserAuthentication/getUser.dart';

class CaydroCustomContainer extends StatefulWidget {
  const CaydroCustomContainer({
    super.key,
  });

  @override
  State<CaydroCustomContainer> createState() => _CaydroCustomContainerState();
}

class _CaydroCustomContainerState extends State<CaydroCustomContainer> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
        stream: UserData().getId().asStream(),
        builder: (context, snapshot) {
          return Stack(
            children: [
              Container(
                child: Builder(builder: (context) {
                  return InkWell(
                    child: Icon(
                      Icons.home,
                      color:
                          !themeHere ? const Color(0xff181818) : Colors.white,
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
                duration: const Duration(seconds: 5),
              )
              .fadeIn(curve: Curves.elasticOut);
        });
  }
}
