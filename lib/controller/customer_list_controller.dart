import 'package:bank_form/models/customer_list/active_custom_list_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomerListController extends GetxController {
  final ApiController _apiController = ApiController();

  RxList<CustomerData> activeCustomerList = <CustomerData>[].obs;
  RxList<CustomerData> holdCustomerList = <CustomerData>[].obs;
  RxList<CustomerData> historyOfCustomerList = <CustomerData>[].obs;
  RxBool isLoading = true.obs;

  @override
  onInit() {
    recall();
    super.onInit();
  }

  void recall() {
    activeCustomerList.clear();
    holdCustomerList.clear();
    historyOfCustomerList.clear();
    callActiveCustomerApi();
    callHoldCustomerApi();
    callHistoryCustomerApi();
  }

  Future<void> callActiveCustomerApi() async {
    print("Active calling...");
    try {
      var res = await _apiController.activeCustomerApi();
      if (res.data!.isNotEmpty) {
        activeCustomerList.value = res.data!;
        debugPrint("Active data :==>${res.data!.length}", wrapWidth: 2048);
      }
    } catch (e) {
      print("Error :==>$e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> callHoldCustomerApi() async {
    print("Hold calling...");
    var res = await _apiController.holdCustomerApi();
    if (res.data!.isNotEmpty) {
      holdCustomerList.value = res.data!;
      print("hold data :==>${res.data!.length}");
    }
  }

  Future<void> callHistoryCustomerApi() async {
    print("History calling...");
    var res = await _apiController.verifiedCustomerApi();
    if (res.data!.isNotEmpty) {
      historyOfCustomerList.value = res.data!;
      print("history data :==>${res.data!.length}");
    }
  }
}
