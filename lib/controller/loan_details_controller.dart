import 'package:bank_form/models/customer_list/loan_detail_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:get/get.dart';

class LoanDetailController extends GetxController {
  var isLoading = true.obs;
  var loanDetailData = <ReportDetails>[].obs;
  var financialDetails = <FinancialDetails>[].obs;
  var otherDetails = <OtherDetails>[].obs;
  var customerDetails = <Customer>[].obs;
  // List<FinancialDetail>? financialDetails;
  var userId = "5";
  LoanDetailController({required this.userId});
  ApiController apiController = ApiController();

  @override
  onInit() {
    super.onInit();
    getLoadDetails();
  }

  @override
  onReady() {
    getLoadDetails();
    super.onReady();
  }

  getLoadDetails() async {
    loanDetailData.clear();
    try {
      var res = await apiController.customerLoanDetailsApi(id: userId.toString());
      if (res.reportDetails!.isNotEmpty) {
        customerDetails.value = res.customer!;
        loanDetailData.value = res.reportDetails!;
        financialDetails.value = res.financialDetails!;
        otherDetails.value = res.otherDetails!;
      }
    } finally {
      isLoading.value = false;
    }
  }
}
