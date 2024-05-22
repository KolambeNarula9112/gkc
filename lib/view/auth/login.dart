// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/util/shared_pref.dart';
import 'package:bank_form/view/dashboard/mainLandingPage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final ApiController _apiController = ApiController();
  TextEditingController usernameCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  bool isObscureText = false;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.png',
              height: 150,
              width: 150,
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: usernameCtrl,
              decoration: InputDecoration(
                labelText: "Username",
                labelStyle: TextStyle(
                    fontFamily: 'goldLeaf',
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: Colors.black),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: passwordCtrl,
              obscureText: isObscureText,
              obscuringCharacter: '*',
              decoration: InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(
                    fontFamily: 'goldLeaf',
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                    color: Colors.black),
                border: OutlineInputBorder(),
                suffixIcon: InkWell(
                    onTap: () {
                      setState(() {
                        isObscureText = !isObscureText;
                      });
                    },
                    child: Icon(isObscureText ? Icons.visibility : Icons.visibility_off)),
              ),
            ),
            GestureDetector(
                onTap: () {
                  if (validate()) {
                    CustomProgressIndicator.progressBar(context);
                    callApi();
                  }
                },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.4,
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5), color: Color(0xffED232A)),
                  child: Center(
                      child: Text(
                    "Login",
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 18, color: Color(0xFFFFFFFF)),
                  )),
                ))
          ],
        ),
      ),
    );
  }

  callApi() async {
    var res = await _apiController.login(
        email: usernameCtrl.text.toString(), password: passwordCtrl.text.toString());
    if (res.status == true && res.message == "success") {
      print("hsdhcbjhb");
      GetStorage().write(SharePref.token, res.token!);
      GetStorage().write(SharePref.userId, res.agent!.id.toString());
      GetStorage().write(SharePref.userDetailsJson, jsonEncode(res.agent));
      Get.offAll(
        () => const MainLandingPage(),
        transition: Transition.rightToLeft,
      );
      // Navigator.pushReplacement(
      //     context, MaterialPageRoute(builder: (context) => MainLandingPage()));
    } else if (res.message == "incorrect email ID or password!") {
      Navigator.pop(context);
      Fluttertoast.showToast(msg: res.message!.toUpperCase());
    }
  }

  bool validate() {
    if (usernameCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter username");
      return false;
    }
    if (passwordCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Please enter password");
      return false;
    }
    if (usernameCtrl.text.isEmail) {
      return true;
    } else {
      Fluttertoast.showToast(msg: "Please enter correct email");
      return false;
    }
  }
}
