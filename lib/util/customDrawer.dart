// ignore_for_file: prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:bank_form/util/shared_pref.dart';
import 'package:bank_form/widget/cms.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import 'colors.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({Key? key}) : super(key: key);

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  late Map user;

  @override
  initState() {
    loadSharedPrefs();
    super.initState();
  }

  loadSharedPrefs() async {
    try {
      setState(() {
        user = jsonDecode(GetStorage().read(SharePref.userDetailsJson));
      });
    } catch (e) {
      print("Error on drawer:==> $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    List<DrawerItemList> itemList = [
      DrawerItemList(
          icon: Icons.accessible,
          titleText: "About Us",
          onClick: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => CMS(type: 'about_us', title: 'About Us')));
          }),
      DrawerItemList(
          icon: Icons.account_balance_wallet_rounded,
          titleText: "Terms and Condition",
          onClick: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => CMS(type: 'terms', title: 'Terms and Condition')));
          }),
      DrawerItemList(
          icon: Icons.adb,
          titleText: "Privacy Policy",
          onClick: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => CMS(type: 'privacy', title: 'Privacy Policy')));
          }),
    ];
    return SafeArea(
      child: Drawer(
        backgroundColor: MyColors.colorWhite,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(color: Color(0xFF231F20)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // profileGetUser?.image == null
                    //     ? Container(
                    //         margin: EdgeInsets.only(
                    //             left: 30, top: 20),
                    //         height: 60.0,
                    //         width: 60.0,
                    //         decoration: BoxDecoration(
                    //           color: MyColors.colorWhite,
                    //           border: Border.all(
                    //               color: Colors.white,
                    //               width: 1),
                    //           shape: BoxShape.circle,
                    //           image: const DecorationImage(
                    //             image: AssetImage(
                    //               "assets/drawer/noimage.png",
                    //             ),
                    //             fit: BoxFit.fill,
                    //           ),
                    //         ),
                    //       )
                    //     : Container(
                    //         margin: EdgeInsets.only(
                    //             left: 30, top: 20),
                    //         height: 60.0,
                    //         width: 60.0,
                    //         decoration: BoxDecoration(
                    //           border: Border.all(
                    //               color: Colors.white,
                    //               width: 1),
                    //           shape: BoxShape.circle,
                    //           image: DecorationImage(
                    //             image: NetworkImage(
                    //                 "http://teknikoglobal.in/gks.appmantra.live/public/uploads/customer/1663154389.jpg"),
                    //             fit: BoxFit.fill,
                    //           ),
                    //         ),
                    //       ),
                    Container(
                        margin: EdgeInsets.only(left: 30, top: 20),
                        height: 70.0,
                        width: 70.0,
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 1),
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: NetworkImage(user['image']), fit: BoxFit.fill))),

                    Padding(
                        padding: EdgeInsets.only(left: 20, top: 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user['name'],
                              style: TextStyle(
                                  color: MyColors.colorWhite,
                                  fontWeight: FontWeight.w900,
                                  fontFamily: "LatoBold",
                                  fontSize: 18),
                            ),
                            Text(
                              user['phone'],
                              style: TextStyle(
                                  color: MyColors.colorWhite,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: "LatoBold",
                                  fontSize: 18),
                            ),
                          ],
                        ))
                  ],
                ),
              ),
              ...itemList.map(
                (e) => listTile(
                  icon: e.icon!,
                  title: e.titleText!,
                  onClick: e.onClick!,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  listTile({required IconData icon, required String title, required VoidCallback onClick}) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onClick,
        child: Row(
          children: [
            Icon(icon),
            SizedBox(width: 10),
            Expanded(child: Text(title)),
            Icon(Icons.arrow_forward_ios_outlined, size: 20),
          ],
        ),
      ),
    );
  }
}

class DrawerItemList {
  IconData? icon;
  String? titleText;
  VoidCallback? onClick;

  DrawerItemList({
    required this.icon,
    required this.titleText,
    required this.onClick,
  });
}
