import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:notes/Consts/Names.dart';

class CaydroCustomContainer extends StatefulWidget {
  const CaydroCustomContainer({super.key});

  @override
  State<CaydroCustomContainer> createState() => _CaydroCustomContainerState();
}

class _CaydroCustomContainerState extends State<CaydroCustomContainer> {
  @override
  Widget build(BuildContext context) {
    double wid = MediaQuery.of(context).size.width;
    double hei = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.only(bottom: 60, left: 370),
          child: Builder(builder: (context) {
            return InkWell(
              child: Icon(
                Icons.home,
                color: !themeHere ? Color(0xff181818) : Colors.white,
                size: 250,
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
        .fadeIn(curve: Curves.elasticOut);
  }
}
