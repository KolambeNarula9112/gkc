// ignore_for_file: prefer_typing_uninitialized_variables

import 'dart:convert';

import 'package:bank_form/view/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../util/shared_pref.dart';
import 'api_constant.dart';

class ApiService {
  Future<dynamic> get(String url) async {
    var baseUrl = APIConstants.getBaseUrl() + url;
    debugPrint("Base Url:==>$baseUrl");
    debugPrint("Header:==>${APIConstants.defaultUserHeader()}");
    debugPrint("Token:==>${GetStorage().read(SharePref.token)}");
    var responseJson;
    try {
      final response = await http
          .get(
            Uri.parse(baseUrl),
            headers: APIConstants.defaultUserHeader(),
          )
          .timeout(Duration(seconds: 120));
      debugPrint("Status Code==>${response.statusCode}", wrapWidth: 1024);
      debugPrint("Response body==>$baseUrl   ${response.body}", wrapWidth: 1024);
      responseJson = _returnResponse(response);
    } catch (e) {
      responseJson = null;
    }
    return responseJson;
  }

  Future<dynamic> post(String url, Map reqBody) async {
    var baseUrl = APIConstants.getBaseUrl() + url;
    var responseJson;

    debugPrint("data==>$reqBody", wrapWidth: 1024);
    debugPrint("Base Url:==>$baseUrl");
    debugPrint("Header:==>${APIConstants.defaultUserHeader()}");
    debugPrint("Post method:==>");

    var response = await http.post(
      Uri.parse(baseUrl),
      body: jsonEncode(reqBody),
      headers: APIConstants.defaultUserHeader(),
    );
    print("Status Code==>${response.statusCode}");
    print("Response data==>$baseUrl ${response.body}");
    responseJson = _returnResponse(response);
    return responseJson;
    try {} catch (e) {
      e.toString();
    }
  }

  dynamic _returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
        Get.back();
        return Get.dialog(Text("Incorrect Credential"));
      case 405:
        print("Status code 405");
        Get.back();
        Get.dialog(Text("Server issue"));
        return null;
      case 500:
        Get.offAll(() => LoginScreen());
        return Fluttertoast.showToast(msg: "Please login first");
      default:
        return null;
    }
  }
}
