import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/dashboard/homePage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../models/customer_list/loan_detail_model.dart';

class OtherDetailsView extends StatefulWidget {
  final userName;
  final userId;

  const OtherDetailsView({Key? key, required this.userName, required this.userId})
      : super(key: key);

  @override
  State<OtherDetailsView> createState() => _OtherDetailsViewState();
}

class _OtherDetailsViewState extends State<OtherDetailsView> {
  List<String> pdStatus = ["Selected PD Status", "Positive", "Negative", "Refer to credit"];
  var selectedPdStatus = "Selected PD Status".obs;
  List<String> branchList = [
    "Manufacturing unit",
    "office",
    "godown",
    "retail outlet",
    "showroom",
    "Others"
  ];
  var selectBranch = "Select Branch Type".obs;
  TextEditingController anyOtherSourceOfIncomeCtrl = TextEditingController();
  TextEditingController applicantWantThisLoanForPurchasingCtrl = TextEditingController();
  TextEditingController addressCtrl = TextEditingController();
  TextEditingController propertyOwnershipOrRentedCtrl = TextEditingController();
  TextEditingController areaAndMVofThePropertyCtrl = TextEditingController();
  TextEditingController propertyTypeCtrl = TextEditingController();
  TextEditingController otherObservationCtrl = TextEditingController();
  TextEditingController specifyReasonCtrl = TextEditingController();
  TextEditingController DedupCtrl = TextEditingController();
  TextEditingController remark1 = TextEditingController();
  TextEditingController remark2 = TextEditingController();
  TextEditingController remark3 = TextEditingController();
  TextEditingController remark4 = TextEditingController();
  TextEditingController remark5 = TextEditingController();

  TextEditingController carNameCtrl = TextEditingController();
  TextEditingController twoWheeler = TextEditingController();

  TextEditingController mainProductCtrl = TextEditingController();
  TextEditingController noOfCustomerCtrl = TextEditingController();
  TextEditingController noOfSupplierCtrl = TextEditingController();

  var loanDetailData = <OtherDetails>[].obs;
  var loanDetailDataReport = <ReportDetails>[].obs;

  final ApiController _apiController = ApiController();
  getLoanDetails() async {
    var res = await _apiController.customerLoanDetailsApi(id: widget.userId.toString());
    if (res.reportDetails!.isNotEmpty) {
      loanDetailData.value = res.otherDetails!;
      loanDetailDataReport.value = res.reportDetails!;
      anyOtherSourceOfIncomeCtrl.text = res.reportDetails![0].otherSourceOfIncome! ?? "";
      setData();
    }
  }

  @override
  void initState() {
    getLoanDetails();
    super.initState();
  }

  setData() {
    var customerData = loanDetailData[0];
    var reportDetails = loanDetailDataReport[0];
    // anyOtherSourceOfIncomeCtrl.text = customerData.otherSourceOfIncome!;
    applicantWantThisLoanForPurchasingCtrl.text = customerData.loanFor!.toString();
    addressCtrl.text = customerData.pdAddress!.toString();
    propertyOwnershipOrRentedCtrl.text = customerData.propertyRentOwn!.toString();
    areaAndMVofThePropertyCtrl.text = customerData.areaAndMVOfTheProperty!.toString();
    propertyTypeCtrl.text = customerData.propertType!.toString();
    otherObservationCtrl.text = customerData.otherObservations!.toString();
    specifyReasonCtrl.text = customerData.specifyReason!.toString();
    DedupCtrl.text = reportDetails.DedupCtrl!.toString();
    carNameCtrl.text = reportDetails.carNameCtrl!.toString();
    twoWheeler.text = reportDetails.twoWheeler!.toString();
    mainProductCtrl.text = reportDetails.mainProductCtrl!.toString();
    noOfCustomerCtrl.text = reportDetails.noOfCustomerCtrl!.toString();
    noOfSupplierCtrl.text = reportDetails.noOfSupplierCtrl!.toString();
    remark1.text = customerData.remark1.toString();
    remark2.text = customerData.remark1.toString();
    remark3.text = customerData.remark1.toString();
    remark4.text = customerData.remark1.toString();
    remark5.text = customerData.remark1.toString();

    if (customerData.branch != "") {
      selectBranch.value = customerData.branch!.toString();
    }
    if (customerData.pdStatus! != "") {
      selectedPdStatus.value = customerData.pdStatus!.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(titleSpacing: 0.0, elevation: 0.0, title: Text("Other Details")),
        body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField.titleText(title: "End Use of the loan funds"),
                CustomFormField(
                    controller: applicantWantThisLoanForPurchasingCtrl,
                    label:
                        "Applicant wants this loan for purchasing property, details are below mentioned."),
                CustomFormField(
                  controller: addressCtrl,
                  label: "Address",
                ),
                CustomFormField(
                  controller: propertyOwnershipOrRentedCtrl,
                  label: "Property Ownership or Rented:",
                ),
                CustomFormField(
                  controller: areaAndMVofThePropertyCtrl,
                  label: "Area and MV of the property",
                ),
                CustomFormField(
                  controller: propertyTypeCtrl,
                  label: "Property Type",
                ),
                CustomFormField(
                  controller: carNameCtrl,
                  label: "Four-wheeler(Car Name)",
                ),
                CustomFormField(
                  controller: twoWheeler,
                  label: "Two-wheeler (Name: )",
                ),
                CustomFormField(
                  controller: mainProductCtrl,
                  label: "Main Product",
                ),
                CustomFormField(
                  controller: noOfCustomerCtrl,
                  label: "No. Of Customer",
                ),
                CustomFormField(
                  controller: noOfSupplierCtrl,
                  label: "No. Of Supplier",
                ),
                CustomTextField.titleText(title: "Other Observation"),
                CustomFormField(
                  controller: otherObservationCtrl,
                  label: "Other Observation",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: remark1,
                  label: "Remark 1",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: remark2,
                  label: "Remark 2",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: remark3,
                  label: "Remark 3",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: remark4,
                  label: "Remark 4",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: remark5,
                  maxLines: 5,
                  label: "Remark 5",
                ),
                Obx(() => Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xffE4E4E4),
                        ),
                        borderRadius: BorderRadius.circular(4)),
                    child: DropdownButton<String>(
                        isExpanded: true,
                        hint: Text(selectBranch.value.toString(),
                            style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black)),
                        items: branchList.map((String value) {
                          return DropdownMenuItem<String>(value: value, child: Text(value));
                        }).toList(),
                        underline: SizedBox(),
                        onChanged: (var value) {
                          setState(() {
                            selectBranch.value = value!.toString();
                          });
                        }))),
                Obx(() => Container(
                    margin: EdgeInsets.symmetric(vertical: 4),
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xffE4E4E4),
                        ),
                        borderRadius: BorderRadius.circular(4)),
                    child: DropdownButton<String>(
                        isExpanded: true,
                        hint: Text(selectedPdStatus.value.toString(),
                            style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black)),
                        items: pdStatus.map((String value) {
                          return DropdownMenuItem<String>(value: value, child: Text(value));
                        }).toList(),
                        underline: SizedBox(),
                        onChanged: (var value) {
                          setState(() {
                            selectedPdStatus.value = value!.toString();
                          });
                        }))),
                CustomFormField(
                  controller: specifyReasonCtrl,
                  label: "Specify Reason",
                  maxLines: 5,
                ),
                CustomFormField(
                  controller: DedupCtrl,
                  label: "Dedup",
                  maxLines: 5,
                ),
                CustomTextField.btn(
                    context: context,
                    title: "Save Form",
                    onClick: () {
                      registerDetails();
                    }),
              ],
            )));
  }

  registerDetails() async {
    CustomProgressIndicator.progressBar(context);
    Map reqData = {
      "customer_id": widget.userId.toString(),
      "loan_for": applicantWantThisLoanForPurchasingCtrl.text.toString(),
      "pd_address": addressCtrl.text.toString(),
      "property_rent_own": propertyOwnershipOrRentedCtrl.text.toString(),
      "area_and_m_v_of_the_property": areaAndMVofThePropertyCtrl.text.toString(),
      "propert_type": propertyTypeCtrl.text.toString(),
      "other_observations": otherObservationCtrl.text.toString(),
      "specify_reason": specifyReasonCtrl.text.toString(),
      "branch": selectBranch.toString(),
      "pd_status": selectedPdStatus.toString(),
      "remark1": remark1.text.toString(),
      "remark2": remark2.text.toString(),
      "remark3": remark3.text.toString(),
      "remark4": remark4.text.toString(),
      "remark5": remark5.text.toString(),
      "carNameCtrl": carNameCtrl.text.toString(),
      "twoWheeler": twoWheeler.text.toString(),
      "DedupCtrl": DedupCtrl.text.toString(),
      "mainProductCtrl": mainProductCtrl.text.toString(),
      "noOfCustomerCtrl": noOfCustomerCtrl.text.toString(),
      "noOfSupplierCtrl": noOfSupplierCtrl.text.toString(),
      "form_name": "form5",
    };
    debugPrint("Registration Data:==>$reqData", wrapWidth: 1024);

    var res = await _apiController.registerShop(reqBody: reqData);
    if (res.status == true && res.message == "report updated successfully") {
      Fluttertoast.showToast(msg: res.message!.toUpperCase());
      Navigator.pop(context);
      Navigator.pushAndRemoveUntil(
          context, MaterialPageRoute(builder: (_) => HomePage()), (route) => false);
    } else {
      Fluttertoast.showToast(msg: "Please enter username");
    }
  }
}
