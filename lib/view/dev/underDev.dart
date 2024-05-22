import 'package:flutter/material.dart';

class UnderDevelopment extends StatefulWidget {
  const UnderDevelopment({Key? key}) : super(key: key);
  @override
  State<UnderDevelopment> createState() => _UnderDevelopmentState();
}

class _UnderDevelopmentState extends State<UnderDevelopment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0.0,
        centerTitle: true,
        title: Text("Under Development"),
      ),
      body: Center(
        child: Text('Under Development'),
      ),
    );
  }
}
