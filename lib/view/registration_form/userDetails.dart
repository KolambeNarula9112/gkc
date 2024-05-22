import 'dart:convert';

import 'package:bank_form/controller/loan_details_controller.dart';
import 'package:bank_form/models/assets_model.dart';
import 'package:bank_form/models/customer_list/loan_detail_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/registration_form/firmRegistration.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../controller/ListController.dart';
import '../../models/customer_list/getLoanTypesModel.dart';

class UserDetails extends StatefulWidget {
  String? userId;
  String? userName;

  UserDetails({Key? key, required this.userId, required this.userName})
      : super(key: key);

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  RxString bankName = "Bank Name".obs;
  String bankLogo = "";
  BankParametersAll? allBankParameters;
  List<TextEditingController> parameterControllers = [];
  bool bankParamsFetched = false;
  // List<String> typeOfLoan = [
  //   'Aditya Birla STUL',
  //   'Aditya Birla STSL',
  //   'Aditya Birla BL',
  //   'Aditya Birla DL',
  //   'IDFC',
  //   'HDFC Business Loan',
  //   'HDFC Mortgage Loan',
  //   'HDFC Auto Loan',
  //   'HDFC Superbike Loan',
  //   'HDFC Personal Loan',
  //   'HerFincorp Used Car Loan (UCL)',
  //   'HerFincorp Unsecured Business Loan (UBL)',
  //   'IIFL Swaraj',
  //   'IIFL Insta HL',
  //   'IIFL Samman',
  //   'Indusind LAP',
  //   'Yes Bank',
  //   'Chola Mandalam',
  // ].obs;

  List<String> entityType = [
    "Proprietorship",
    "Partnership Firm",
    "LLP",
    "PVT LTD",
    "HUF",
    "Public Ltd",
    "Salaried",
  ].obs;
  RxString selectedTypeOfLoan = "Select Loan Type ".obs;
  RxString entityTypeSelectedValue = "Select Entity Type".obs;
  var los = TextEditingController().obs;
  var loanAmount = TextEditingController().obs;
  // var contactPersonName = TextEditingController().obs;
  // var contactPersonPhone = TextEditingController().obs;
  // var officeAddress = TextEditingController().obs;
  // var dateAndTimeOfVisit = TextEditingController().obs;
  // var companyName = TextEditingController().obs;

  // var pdConductedCntl = TextEditingController().obs;
  // var businessBoardSeenCntl = TextEditingController().obs;
  // var dateOfVisitTimeCntl = TextEditingController().obs;
  // var otherFirmPartnersCntl = TextEditingController().obs;
  // var shareHoldingPatternCtnl = TextEditingController().obs;

  // var assetOwned = <AssetsOwned>[].obs;
  var loanDetailData = <ReportDetails>[].obs;
  var customerDetails = <Customer>[].obs;
  // var selectedTypeOfLoan = <LoanTypes>[].obs;
  final _loanTypeController = Get.put(LoanTypeController());

  // addAssets() {
  //   assetOwned.add(AssetsOwned(name: "Smartphone", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Washing Machine", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Car RC No:", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Two-Wheeler", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Computer/Laptop", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "AC", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Fridge", status: false.obs));
  //   assetOwned.add(AssetsOwned(name: "Induction", status: false.obs));
  // }

  ///Server Keys*/
  final ApiController _apiController = ApiController();
  LoanDetailController? loanDetailController;
  var count = 0;

  @override
  initState() {
    count = 0;
    // addAssets();
    getLoanDetails();
    super.initState();
  }

  LoanTypes? types;

  setData() {
    print("Build count:==> if");
    var customerData = loanDetailData[0];
    var details = customerDetails[0];
    los.value.text = customerData.losNo!.toString();
    loanAmount.value.text = customerData.loanAmount!.toString();
    // contactPersonName.value.text = customerData.personContacted!.toString();
    // contactPersonPhone.value.text = customerData.pcContactNo!.toString();
    // companyName.value.text = customerData.companyName!.toString();
    // officeAddress.value.text = customerData.officeAddress!.toString();
    // pdConductedCntl.value.text = customerData.pdConductedCntl!.toString() ?? '';
    // businessBoardSeenCntl.value.text =
    //     customerData.businessBoardSeenCntl!.toString();
    // dateOfVisitTimeCntl.value.text =
    //     customerData.dateOfVisitTimeCntl!.toString();
    // otherFirmPartnersCntl.value.text =
    //     customerData.otherFirmPartnersCntl!.toString();
    // shareHoldingPatternCtnl.value.text =
    // customerData.shareHoldingPatternCtnl!.toString();
    print("ssssssssssssss" + customerData.typeOfLoan.toString());

    var assetsValues = details.assets!.toSet().toList();
    // if (assetsValues.isNotEmpty) {
    //   assetOwned.clear();
    //   for (var item in assetsValues) {
    //     assetOwned
    //         .add(AssetsOwned(name: item.assetName!, status: item.status!.obs));
    //   }
    //   assetOwned.toSet().toList();
    // }
    // if (customerData.typeOfLoan!.toString() != "") {
    //   //types = customerData.typeOfLoan!;
    //   selectedTypeOfLoan.value = customerData.typeOfLoan!;
    //   // _loanTypeController.loanTypeListing.value = customerData.typeOfLoan!;
    // }
    // if (customerData.entityType! != "") {
    //   entityTypeSelectedValue.value = customerData.entityType!;
    // }
    bankName.value = details.bankName!;
    print("Build count:==> end");
  }

  ApiController apiController = ApiController();

  getBankParameters(String? bank_id) async {
    allBankParameters =
        await apiController.customerBankDetailsApi(id: bank_id.toString());
    parameterControllers = [];
    for (int i = 0; i < allBankParameters!.bank_parameters!.length; i++) {
      parameterControllers.add(TextEditingController());
    }
    setState(() {
      bankParamsFetched = true;
    });
  }

  getLoanDetails() async {
    var res = await apiController.customerLoanDetailsApi(
        id: widget.userId.toString());
    if (res.reportDetails!.isNotEmpty || res.customer!.isNotEmpty) {
      customerDetails.value = res.customer!;
      await getBankParameters(res.customer![0].bankId);
      loanDetailData.value = res.reportDetails!;
      // setData();
    }
  }

  @override
  Widget build(BuildContext context) {
    print("Build count:==> ${count++}");
    return Scaffold(
      appBar: AppBar(
          titleSpacing: 0.0,
          elevation: 0.0,
          title: Text("${widget.userName} Details")),
      body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 8),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField.titleText(title: "Loan Details"),
                  Row(
                    children: [
                      bankLogo.isNotEmpty
                          ? Image.network(bankLogo, height: 50, width: 50)
                          : Image.asset('assets/logo.png',
                              height: 50, width: 50),
                      SizedBox(width: 10),
                      Expanded(child: Text(bankName.value))
                    ],
                  ),
                  CustomFormField(controller: los.value, label: "Los No."),
                  CustomFormField(
                    controller: loanAmount.value,
                    label: "Loan Amount",
                  ),
                  Container(
                      margin: EdgeInsets.symmetric(vertical: 8),
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                          border: Border.all(color: Color(0xffE4E4E4)),
                          borderRadius: BorderRadius.circular(4)),
                      child: DropdownButton<LoanTypes>(
                          //    value: selectedTypeOfLoan.value,
                          value: types,
                          isExpanded: true,
                          hint: Text(
                            '${selectedTypeOfLoan.value}',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                          // items: typeOfLoan.map((String value) {
                          items:
                              _loanTypeController.loanTypeListing.map((value) {
                            return DropdownMenuItem<LoanTypes>(
                              value: value,
                              child: Text(value.name.toString()),
                            );
                          }).toList(),
                          underline: SizedBox(),
                          onChanged: (value) {
                            print("jhgfgyfyguyfuguf" + value.toString());
                            setState(() {
                              types = value;
                              selectedTypeOfLoan.value = value!.name.toString();
                              print(
                                  "selected Loan Type:==>$selectedTypeOfLoan");
                            });
                          })),
                  // CustomTextField.titleText(title: "Name of the Applicant"),
                  // SizedBox(height: 10),
                  // CustomFormField(
                  //     controller: contactPersonName.value,
                  //     label: "Contact Person Name",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //   label: "Contact Person Phone",
                  //   controller: contactPersonPhone.value,
                  // ),
                  // CustomFormField(
                  //     label: "Office Address",
                  //     controller: officeAddress.value,
                  //     keyboardType: TextInputType.text,
                  //     maxLines: 5),
                  if (bankParamsFetched)
                    for (int i = 0;
                        i < allBankParameters!.bank_parameters!.length;
                        i++)
                      CustomFormField(
                          controller: parameterControllers[i],
                          label:
                              allBankParameters!.bank_parameters![i].label_name,
                          placeholder_name: allBankParameters!
                              .bank_parameters![i].placeholder_name),

                  // Container(
                  //   margin: EdgeInsets.symmetric(vertical: 8),
                  //   padding: EdgeInsets.symmetric(horizontal: 8),
                  //   decoration: BoxDecoration(
                  //       border: Border.all(color: Color(0xffE4E4E4)),
                  //       borderRadius: BorderRadius.circular(4)),
                  //   child: DropdownButton<String>(
                  //     isExpanded: true,
                  //     hint: Text(entityTypeSelectedValue.toString(),
                  //         style: TextStyle(
                  //             fontWeight: FontWeight.w500,
                  //             color: Colors.black)),
                  //     items: entityType.map((String value) {
                  //       return DropdownMenuItem<String>(
                  //           value: value, child: Text(value));
                  //     }).toList(),
                  //     underline: SizedBox(),
                  //     onChanged: (String? value) {
                  //       setState(() {
                  //         print("cnjxbhjcgxgcxjgcgx-----------" +
                  //             value.toString());
                  //         entityTypeSelectedValue.value = value!;
                  //       });
                  //     },
                  //   ),
                  // ),
                  // ...assetOwned.map((e) => Obx(() => CheckboxListTile(
                  //     title: Text(e.name),
                  //     value: e.status.value,
                  //     onChanged: (bool? val) {
                  //       e.status.value = !e.status.value;
                  //     }))),
                  // CustomFormField(
                  //     controller: companyName.value,
                  //     label: "Name of Company",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //     controller: pdConductedCntl.value,
                  //     label: "PD conducted @ Factory /office ",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //     controller: businessBoardSeenCntl.value,
                  //     label: "Business board seen ",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //     controller: dateOfVisitTimeCntl.value,
                  //     label: "Date of Visit & Time",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //     controller: otherFirmPartnersCntl.value,
                  //     label:
                  //         "Any other firm operated by customer / directors/ partners",
                  //     keyboardType: TextInputType.text),
                  // CustomFormField(
                  //     controller: shareHoldingPatternCtnl.value,
                  //     label: "Share holding Pattern",
                  //     keyboardType: TextInputType.text),
                  CustomTextField.btn(
                      context: context,
                      title: "Save & Next",
                      onClick: () {
                        CustomProgressIndicator.progressBar(context);
                        saveReport();
                      })
                ],
              ))),
    );
  }

  bool validate() {
    if (bankName.value != "Bank Name") {
      Fluttertoast.showToast(msg: "Select Bank");
      return false;
    }
    if (los.value.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter LOS");
      return false;
    }
    if (loanAmount.value.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Loan Amount");
      return false;
    }
    if (selectedTypeOfLoan.isEmpty) {
      Fluttertoast.showToast(msg: "Select Loan Type");
      return false;
    }
    // if (contactPersonName.value.text.isEmpty) {
    //   Fluttertoast.showToast(msg: "Enter Contact Person");
    //   return false;
    // }
    // if (contactPersonPhone.value.text.isEmpty) {
    //   Fluttertoast.showToast(msg: "Enter Contact Number");
    //   return false;
    // }
    // if (officeAddress.value.text.isEmpty) {
    //   Fluttertoast.showToast(msg: "Enter Office Address");
    //   return false;
    // }
    if (entityTypeSelectedValue.isEmpty) {
      Fluttertoast.showToast(msg: "Select Entity");
      return false;
    }
    // if (companyName.value.text.isEmpty) {
    //   Fluttertoast.showToast(msg: "Enter Company Name");
    //   return false;
    // }
    return true;
  }

  saveReport() async {
    List parameters = [];
    for (int i = 0; i < allBankParameters!.bank_parameters!.length; i++) {
      parameters.add({
        "parameterid": allBankParameters!.bank_parameters![i].perameter_id,
        "parametervalue": parameterControllers[i].text.trim()
      });
    }
    Map<String, dynamic> reqData = {
      "parameters": jsonEncode(parameters),
      "reportid": widget.userId
    };

    var res = await _apiController.reportSave(reqBody: reqData);
    if (res.containsKey('status') && res['status']) {
      Navigator.of(context).pop();
      Fluttertoast.showToast(msg: res['message']!.toUpperCase());
      Navigator.of(context).pop();
    }
  }

  // registerDetails() async {
  //   print(assetOwned);
  //   Map<String, dynamic> reqData = {
  //     "customer_id": widget.userId.toString(),
  //     "los_no": los.value.text.toString(),
  //     "loan_amt": loanAmount.value.text.toString(),
  //     "type_of_loan": selectedTypeOfLoan.value.toString(),
  //     "person_contacted": contactPersonName.value.text.toString(),
  //     "pc_contact_no": contactPersonPhone.value.text.toString(),
  //     "office_address": officeAddress.value.text.toString(),
  //     "pdConductedCntl": pdConductedCntl.value.text.toString(),
  //     "businessBoardSeenCntl": businessBoardSeenCntl.value.text.toString(),
  //     "dateOfVisitTimeCntl": dateOfVisitTimeCntl.value.text.toString(),
  //     "otherFirmPartnersCntl": otherFirmPartnersCntl.value.text.toString(),
  //     "shareHoldingPatternCtnl": shareHoldingPatternCtnl.value.text.toString(),
  //     "entity_type": entityTypeSelectedValue.value.toString(),
  //     "assets": assetOwned.toString(),
  //     "company_name": companyName.value.text.toString(),
  //     "form_name": "form1",
  //   };
  //   debugPrint("Registration Data:==>$reqData", wrapWidth: 1024);
  //   var res = await _apiController.registerShop(reqBody: reqData);
  //   if (res.status == true && res.message == "report updated successfully") {
  //     Navigator.pop(context);
  //     Navigator.push(
  //         context,
  //         MaterialPageRoute(
  //             builder: (_) => FrimRegistration(
  //                 userId: widget.userId, userName: widget.userName)));
  //     Fluttertoast.showToast(msg: res.message!.toUpperCase());
  //   } else {
  //     Fluttertoast.showToast(msg: "Please enter username");
  //   }
  // }
}
