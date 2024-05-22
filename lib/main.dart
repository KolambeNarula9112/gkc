import 'package:bank_form/util/colors.dart';
import 'package:bank_form/view/splash.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  await GetStorage.init();
  // runApp(MultiProvider(
  //   providers: [ChangeNotifierProvider(create: (context) => AssetsOwned())],
  //   child: MyApp(),
  // ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Loan Form',
      theme:
          ThemeData(appBarTheme: AppBarTheme(color: MyColors.mainColor), fontFamily: "AbhayaLibre"),
      home: SplashScreen(),
    );
  }
}
