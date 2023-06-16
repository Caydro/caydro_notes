import 'package:flutter/material.dart';

class CaydroSnackBar extends StatelessWidget {
  const CaydroSnackBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldMessenger(
        child: SnackBar(
      content: Text("hello"),
    ));
  }
}
