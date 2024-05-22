import 'package:bank_form/controller/customer_list_controller.dart';
import 'package:bank_form/view/auth/login.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../widget/active_list_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  CustomerListController customerListController =
      Get.put(CustomerListController());

  @override
  initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: customerListController.recall,
          child: Icon(Icons.refresh),
        ),
        appBar: PreferredSize(
            preferredSize: Size.fromHeight(110),
            child: AppBar(
              leading: SizedBox(),
              title: Column(children: [
                Container(
                    margin: EdgeInsets.only(left: 8, top: 8),
                    child:
                        Image.asset('assets/logo.png', height: 35, width: 35)),
                Text('GKC Management', style: TextStyle(fontSize: 12))
              ]),
              centerTitle: true,
              actions: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GestureDetector(
                    onTap: () {
                      GetStorage().erase();
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (_) => LoginScreen()),
                          (route) => false);
                    },
                    child: Column(
                      children: const [
                        Icon(Icons.logout, size: 20),
                        Text("Logout"),
                      ],
                    ),
                  ),
                ),
              ],
              bottom: TabBar(
                labelColor: Colors.black,
                unselectedLabelColor: Colors.white,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                    color: Colors.white),
                tabs: const [
                  Tab(text: 'Active'),
                  Tab(text: 'Hold'),
                  Tab(text: 'History'),
                ],
                labelStyle: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontFamily: "AbhayaLibre",
                  letterSpacing: 0.6,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )),
        body: TabBarView(
          children: [activeWidget(), holdWidget(), historyWidget()],
        ),
      ),
    );
  }

  Widget activeWidget() {
    // print("Length of active ${activeCustomerList.length}");
    return Obx(() {
      if (customerListController.isLoading.isTrue) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: CircularProgressIndicator()));
      } else if (customerListController.isLoading.isFalse &&
          customerListController.activeCustomerList.isEmpty) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: Text("No Data Found")));
      } else {
        return SingleChildScrollView(
            child: Column(
                children: customerListController.activeCustomerList.value
                    .map((e) => ActiveUserList(datum: e, txt: 'Active'))
                    .toList()));
      }
    });
  }

  Widget holdWidget() {
    return Obx(() {
      if (customerListController.isLoading.isTrue) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: CircularProgressIndicator()));
      } else if (customerListController.isLoading.isFalse &&
          customerListController.holdCustomerList.isEmpty) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: Text("No Data Found")));
      } else {
        return SingleChildScrollView(
            child: Column(
                children: customerListController.holdCustomerList.value
                    .map((e) => ActiveUserList(datum: e, txt: 'Hold'))
                    .toList()));
      }
    });
  }

  Widget historyWidget() {
    return Obx(() {
      if (customerListController.isLoading.isTrue) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: CircularProgressIndicator()));
      } else if (customerListController.isLoading.isFalse &&
          customerListController.historyOfCustomerList.isEmpty) {
        return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Center(child: Text("No Data Found")));
      } else {
        return SingleChildScrollView(
            child: Column(
                children: customerListController.historyOfCustomerList.value
                    .map((e) => ActiveUserList(datum: e, txt: 'History'))
                    .toList()));
      }
    });
  }
}
