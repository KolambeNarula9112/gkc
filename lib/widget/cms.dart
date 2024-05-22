import 'dart:convert';

import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class CMS extends StatefulWidget {
  final String type;
  final String title;

  CMS({Key? key, required this.type, required this.title}) : super(key: key);

  @override
  State<CMS> createState() => _CMSState();
}

class _CMSState extends State<CMS> {
  final ApiController _apiController = ApiController();
  bool isLoading = true;

  String cmsData = "";

  @override
  initState() {
    callCMSAPI();
    super.initState();
  }

  void callCMSAPI() async {
    setState(() {
      isLoading = true;
    });
    final response = await _apiController.getCms(reqBody: {"type": widget.type.toString()});
    print(jsonEncode(response));
    if (response.status == true) {
      print("Response form CMS page:->${jsonEncode(response)}");
      if (response.data != null) {
        setState(() {
          cmsData = response.data!;
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 10.0,
        title: Text(widget.title.toString()),
      ),
      body: isLoading == false
          ? SingleChildScrollView(padding: EdgeInsets.all(8.0), child: Html(data: cmsData))
          : Center(child: CustomProgressIndicator.cardProgressIndicator()),
    );
  }
}
