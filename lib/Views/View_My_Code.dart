import 'package:flutter/material.dart';
import 'package:notes/Consts/routes.dart';

class ViewMyCodePage extends StatefulWidget {
  const ViewMyCodePage({super.key});

  @override
  State<ViewMyCodePage> createState() => _ViewMyCodePageState();
}

class _ViewMyCodePageState extends State<ViewMyCodePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            Navigator.of(context).pushReplacementNamed(homeCustomWidgets);
          },
        ),
      ),
    );
  }
}
