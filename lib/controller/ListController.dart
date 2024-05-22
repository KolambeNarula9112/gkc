import 'package:get/get.dart';

import '../models/customer_list/getLoanTypesModel.dart';
import '../service/api_controller.dart';

class LoanTypeController extends GetxController {
  final httpServices = ApiController();
  final loanTypeListing = <LoanTypes>[].obs;
  LoanTypes? types;
  @override
  void onInit() {
    LoanTypesmethod();
    // TODO: implement onInit
    super.onInit();
  }

  LoanTypesmethod() async {
    var res = await httpServices.getloanTypesApi();
    if (res.status == true) {
      loanTypeListing.value = res!.loanTypes!;
    }
  }
}
