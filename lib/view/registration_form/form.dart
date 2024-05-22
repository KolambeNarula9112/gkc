// // ignore_for_file: use_build_context_synchronously, depend_on_referenced_packages
//
// import 'dart:convert';
// import 'dart:io';
//
// import 'package:bank_form/models/customer_list/customerLoanDetailModel.dart';
// import 'package:bank_form/service/api_constant.dart';
// import 'package:bank_form/service/api_controller.dart';
// import 'package:bank_form/util/colors.dart';
// import 'package:bank_form/util/custom_progress_indicator.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:get/get.dart';
// import 'package:get/utils.dart';
// import 'package:http/http.dart' as http;
// import 'package:image_picker/image_picker.dart';
// import 'package:path/path.dart' as path;
//
// import '../../models/assets_model.dart';
//
// class BankForm extends StatefulWidget {
//   final userId;
//   final userName;
//
//   const BankForm({Key? key, required this.userId, required this.userName}) : super(key: key);
//
//   @override
//   State<BankForm> createState() => _BankFormState();
// }
//
// class _BankFormState extends State<BankForm> {
//   TextEditingController los = TextEditingController();
//   TextEditingController loanAmount = TextEditingController();
//   TextEditingController contactPersonName = TextEditingController();
//   TextEditingController contactPersonPhone = TextEditingController();
//   TextEditingController dateAndTimeOfVisit = TextEditingController();
//   TextEditingController companyName = TextEditingController();
//   TextEditingController gstIn = TextEditingController();
//   TextEditingController pan = TextEditingController();
//   TextEditingController aadharCard = TextEditingController();
//   TextEditingController caCsIcwa = TextEditingController();
//   TextEditingController mcrNo = TextEditingController();
//   TextEditingController mcNo = TextEditingController();
//   TextEditingController barCouncilNo = TextEditingController();
//   TextEditingController idNo = TextEditingController();
//   TextEditingController hospitalRegNo = TextEditingController();
//   TextEditingController noOfYearInBusiness = TextEditingController();
//   TextEditingController propertyCtrl = TextEditingController();
//   TextEditingController lic = TextEditingController();
//   TextEditingController fd = TextEditingController();
//   TextEditingController chitFunds = TextEditingController();
//   TextEditingController postOfficeSaving = TextEditingController();
//   TextEditingController mutualFund = TextEditingController();
//   TextEditingController manufacturingProcess = TextEditingController();
//   TextEditingController officeAreaInSqyd = TextEditingController();
//   TextEditingController monthlySalesWithMargin = TextEditingController();
//   TextEditingController contactDetails = TextEditingController();
//   TextEditingController relationShip = TextEditingController();
//   TextEditingController location = TextEditingController();
//   TextEditingController officeAddress = TextEditingController();
//   TextEditingController detailsOfBusiness = TextEditingController();
//   TextEditingController officeLocality = TextEditingController();
//   TextEditingController yearlyTurnOver = TextEditingController();
//   TextEditingController currentlyTurnOver = TextEditingController();
//   TextEditingController totalTurnOver = TextEditingController();
//   TextEditingController avgMonthlyTurnOver = TextEditingController();
//   TextEditingController conveyanceExpenses = TextEditingController();
//   TextEditingController monthlyInsurancePremium = TextEditingController();
//   TextEditingController yearlyProfitInPercentage = TextEditingController();
//   TextEditingController debtorsCollectionPeriod = TextEditingController();
//   TextEditingController creditorsPaymentsPeriod = TextEditingController();
//   TextEditingController currentDebtorsOutStanding = TextEditingController();
//   TextEditingController currentCreditorsOutStanding = TextEditingController();
//   TextEditingController salesDoneOnCreditCash = TextEditingController();
//   TextEditingController monthlyExpanses = TextEditingController();
//   TextEditingController netMargins = TextEditingController();
//   TextEditingController gstPercentageApplicable = TextEditingController();
//   TextEditingController latestQuarterGstReturnPaidDetails = TextEditingController();
//   TextEditingController avgLevelOfStock = TextEditingController();
//   TextEditingController noOfStaff = TextEditingController();
//   TextEditingController actualStaffSeenDuringPD = TextEditingController();
//   TextEditingController anyOtherSourceOfIncome = TextEditingController();
//   TextEditingController applicantWantThisLoanForPurchasing = TextEditingController();
//   TextEditingController address = TextEditingController();
//   TextEditingController propertyOwnershipOrRented = TextEditingController();
//   TextEditingController areaAndMVofTheProperty = TextEditingController();
//   TextEditingController propertyType = TextEditingController();
//   TextEditingController otherObservation = TextEditingController();
//   TextEditingController specifyReason = TextEditingController();
//   String selectedTypeOfLoan = "Select Loan Type ";
//   String entityTypeSelectedValue = "Select Entity Type";
//   String typeOfOffice = "Select Type of Office";
//   String selectBranch = "Select Branch Type";
//   String selectedPropertyMortgaged = "Select Property Mortgaged";
//   List<String> typeOfLoan = [
//     'Business Loan',
//     'Auto loan',
//     'super bike loan',
//     'Personal Loan',
//     'LAP(MORTGAGE)',
//     'UCL',
//     'STSL',
//     'STUL',
//     'BIL',
//     'HOME Loan'
//   ];
//
//   List<String> entityType = [
//     "Proprietorship",
//     "Partnership Firm",
//     "LLP",
//     "PVT LTD",
//     "HUF",
//     "Public Ltd"
//   ];
//
//   List<String> typeOfOfficeList = ['Owned', "Rented", 'Others'];
//   List<String> branchList = [
//     "Manufacturing unit",
//     "office",
//     "godown",
//     "retail outlet",
//     "showroom",
//     "Others"
//   ];
//   List<String> pdStatus = ["Selected PD Status", "Positive", "Negative", "Refer to credit"];
//   String? selectedPdStatus = "Selected PD Status";
//   String? isShareHolding;
//   String? isAnyFrim;
//   String? employeeAttendence;
//   String? electricBill;
//   String? rentAgreement;
//   String? salarySlip;
//   String? idCard;
//   String? propertyMortgaged = "No";
//   bool disclaimer = true;
//
//   @override
//   void initState() {
//     callCustomerLoanApi();
//     // addAssets();
//     majorCustomer.add(MajorCustomerAndSupplier(
//         contDetail: TextEditingController(),
//         relation: TextEditingController(),
//         loc: TextEditingController()));
//     majorSuppliers.add(MajorCustomerAndSupplier(
//         contDetail: TextEditingController(),
//         relation: TextEditingController(),
//         loc: TextEditingController()));
//     references.add(MajorCustomerAndSupplier(
//         contDetail: TextEditingController(),
//         relation: TextEditingController(),
//         loc: TextEditingController()));
//     super.initState();
//   }
//
//   List<AssetsOwned> assetOwned = [];
//
//   addAssets() {
//     assetOwned.add(AssetsOwned(name: "Smartphone", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Washing Machine", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Car RC No:", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Two-Wheeler", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Computer/Laptop", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "AC", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Fridge", status: false.obs));
//     assetOwned.add(AssetsOwned(name: "Induction", status: false.obs));
//   }
//
//   List<MajorCustomerAndSupplier> majorCustomer = [];
//   List<MajorCustomerAndSupplier> majorSuppliers = [];
//   List<MajorCustomerAndSupplier> references = [];
//
//   final ApiController _apiController = ApiController();
//   List<Customer>? customer;
//   bool isLoading = false;
//   File? aadharCardFrontPic;
//   File? aadharCardBackPic;
//   File? panCardPic;
//   var picImageHeightBox = 230.0;
//   var picImageWidthBox = 170.0;
//   File? _clientImage;
//   String? fileLocation;
//   var selectedImagePath = '';
//   var selectedImageSize = '';
//   bool btnPermanentAddress = false;
//   bool aadharIdFront = false;
//   bool aadharIdBack = false;
//   bool panCard = false;
//   final _picker = ImagePicker();
//   File? type1;
//   File? type2;
//   File? type3;
//   File? type4;
//   File? type5;
//
//   callCustomerLoanApi() async {
//     setState(() {
//       isLoading = true;
//     });
//     try {
//       var res = await _apiController.customerLoanDetailsApi(id: widget.userId.toString());
//       if (res.customer!.isNotEmpty) {
//         setCustomDetails(customer: res.customer!);
//       }
//       if (res.report!.isNotEmpty) {
//         setCustomerReport(report: res.report!);
//       }
//       if (res.reportMajorSuppliers!.isNotEmpty) {
//         setCustomerReportMajorCustomer(report: res.reportMajorSuppliers!);
//       }
//     } finally {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }
//
//   setCustomDetails({required List<Customer> customer}) {
//     var item = customer.first;
//     setState(() {
//       los.text = item.losNo!;
//       contactPersonName.text = item.name!;
//       los.text = item.losNo!;
//       loanAmount.text = item.requestedLoanAmount!;
//       selectedTypeOfLoan = item.loanType!;
//       contactPersonPhone.text = item.contactNo1!;
//       officeAddress.text = item.address!;
//     });
//   }
//
//   setCustomerReport({required List<Report> report}) {
//     var item = report[0];
//     if (item.isSmartPhone == "0") {
//       assetOwned.add(AssetsOwned(name: 'Smartphone', status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: 'Smartphone', status: true.obs));
//     }
//     if (item.isWashingMachine == "0") {
//       assetOwned.add(AssetsOwned(name: "Washing Machine", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Washing Machine", status: true.obs));
//     }
//     if (item.isCar == "0") {
//       assetOwned.add(AssetsOwned(name: "Car RC No:", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Car RC No:", status: true.obs));
//     }
//     if (item.isTwoWheeler == "0") {
//       assetOwned.add(AssetsOwned(name: "Two-Wheeler", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Two-Wheeler", status: true.obs));
//     }
//     if (item.isComputer == "0") {
//       assetOwned.add(AssetsOwned(name: "Computer/Laptop", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Computer/Laptop", status: true.obs));
//     }
//     if (item.isAc == "0") {
//       assetOwned.add(AssetsOwned(name: "AC", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "AC", status: true.obs));
//     }
//     if (item.isFridge == "0") {
//       assetOwned.add(AssetsOwned(name: "Fridge", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Fridge", status: true.obs));
//     }
//     if (item.isInduction == "0") {
//       assetOwned.add(AssetsOwned(name: "Induction", status: false.obs));
//     } else {
//       assetOwned.add(AssetsOwned(name: "Induction", status: true.obs));
//     }
//     if (item.isSeenEmpAttendanceReg == "0") {
//       setState(() {
//         employeeAttendence = "No";
//       });
//     } else {
//       setState(() {
//         employeeAttendence = "Yes";
//       });
//     }
//     if (item.isSeenElecBill == "0") {
//       setState(() {
//         electricBill = "No";
//       });
//     } else {
//       setState(() {
//         electricBill = "Yes";
//       });
//     }
//     if (item.isSeenRentAgreement == "0") {
//       setState(() {
//         rentAgreement = "No";
//       });
//     } else {
//       setState(() {
//         rentAgreement = "Yes";
//       });
//     }
//     if (item.isSeenSalarySlip == "0") {
//       setState(() {
//         salarySlip = "No";
//       });
//     } else {
//       setState(() {
//         salarySlip = "Yes";
//       });
//     }
//     if (item.isSeenIdCard == "0") {
//       setState(() {
//         idCard = "No";
//       });
//     } else {
//       setState(() {
//         idCard = "Yes";
//       });
//     }
//
//     setState(() {
//       bankName = item.bankNbfcName!.toString();
//       idNo.text = item.idNo!;
//       selectedTypeOfLoan = item.typeOfLoan!;
//       entityTypeSelectedValue = item.entityType!;
//       companyName.text = item.companyName!;
//       gstIn.text = item.gstinNo!;
//       pan.text = item.panNo!;
//       aadharCard.text = item.aadharNo!;
//       caCsIcwa.text = item.membershipNo!;
//       mcrNo.text = item.mcrNo!;
//       mcNo.text = item.mcNo!;
//       barCouncilNo.text = item.bcNo!;
//       hospitalRegNo.text = item.hospitalRegNo!;
//       noOfYearInBusiness.text = item.businessStabilityYears!;
//       detailsOfBusiness.text = item.typeOfOffceDescription!;
//       selectBranch = item.branch!;
//       propertyCtrl.text = item.invProperty!;
//       lic.text = item.invInsurance!;
//       fd.text = item.invFd!;
//       chitFunds.text = item.invChitFund!;
//       postOfficeSaving.text = item.invPoSaving!;
//       mutualFund.text = item.invMf!;
//       manufacturingProcess.text = item.manufacturingProcess!;
//       officeAreaInSqyd.text = item.officePhysicalDescription!;
//       monthlySalesWithMargin.text = item.monthlySaleWithMargin!;
//       anyOtherSourceOfIncome.text = item.otherSourceOfIncome!;
//       selectBranch = item.branch!;
//       selectedPdStatus = item.pdStatus!;
//     });
//   }
//
//   setCustomerReportMajorCustomer({required List<ReportMajorCustomers> report}) {
//     for (int i = 0; i <= report.length; i++) {
//       setState(() {
//         // majorSuppliers.insert(
//         //   i,
//         //   MajorCustomerAndSupplier(
//         //     contDetail: report[i].phone!,
//         //     relation: report[i].relationshipYear!,
//         //     loc: report[i].location!,
//         //   ),
//         // );
//       });
//     }
//   }
//
//   setFinanceDetails({required List<ReportFinanceDetails> financeDetails}) {
//     var finDetails = financeDetails[0];
//     setState(() {
//       yearlyTurnOver.text = finDetails.yearlyTurnover!;
//       totalTurnOver.text = finDetails.fyTurnover!;
//       currentlyTurnOver.text = finDetails.currentTurnover!;
//       avgMonthlyTurnOver.text = finDetails.avgMonthlyPurchase!;
//       conveyanceExpenses.text = finDetails.conveyanceExpenses!;
//       monthlyInsurancePremium.text = finDetails.monthlyInsurancePremium!;
//       yearlyProfitInPercentage.text = finDetails.yearlyProfit!;
//       debtorsCollectionPeriod.text = finDetails.debtorsCollectionPeriod!;
//       creditorsPaymentsPeriod.text = finDetails.creaditorsPaymentsPeriod!;
//       currentCreditorsOutStanding.text = finDetails.currentCreditorsOutstandigng!;
//       currentDebtorsOutStanding.text = finDetails.currentDebtorsOutstanding!;
//       monthlyExpanses.text = finDetails.monthlyExpenses!;
//       netMargins.text = finDetails.netMargins!;
//       gstPercentageApplicable.text = finDetails.gstPercentag!;
//       latestQuarterGstReturnPaidDetails.text = finDetails.latestGstReturn!;
//       noOfStaff.text = finDetails.noOfStaff!;
//     });
//   }
//
//   String bankName = "Bank Name";
//   String bankLogo = "";
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(titleSpacing: 0.0, elevation: 0.0, title: Text(widget.userName.toString())),
//       body: SizedBox(
//         height: MediaQuery.of(context).size.height,
//         width: MediaQuery.of(context).size.width,
//         child: isLoading == false
//             ? SingleChildScrollView(
//                 padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         bankLogo.isNotEmpty
//                             ? Image.network(bankLogo, height: 50, width: 50)
//                             : Image.asset('assets/logo.png', height: 50, width: 50),
//                         SizedBox(width: 10),
//                         Expanded(child: Text(bankName))
//                       ],
//                     ),
//                     // dropdown(title: "Select Bank"),
//                     numericalTextField(title: "LOS", controller: los, maxLength: 20),
//                     // textField(title: "Reference"),
//                     // textField(title: "Case ID"),
//                     // textField(title: "Application No."),
//                     titleText(title: "Name of the Applicant"),
//                     numericalTextField(title: "Loan Amount", controller: loanAmount, maxLength: 20),
//                     // dropdown(title: "Select Loan type", itemList: typeOfLoan),
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           selectedTypeOfLoan.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: typeOfLoan.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             selectedTypeOfLoan = value!;
//                           });
//                         },
//                       ),
//                     ),
//
//                     // SizedBox(
//                     //   width: MediaQuery.of(context).size.width,
//                     //   child: Row(
//                     //     mainAxisAlignment: MainAxisAlignment.end,
//                     //     children: [
//                     //       InkWell(
//                     //           onTap: () {
//                     //             // if (typeOfLoan.length < 6) {
//                     //             //   setState(() {
//                     //             //     typeOfLoan.add(2);
//                     //             //   });
//                     //             // }
//                     //           },
//                     //           child: Container(
//                     //             margin: EdgeInsets.symmetric(vertical: 4),
//                     //             padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
//                     //             decoration: BoxDecoration(
//                     //               color: Colors.blueAccent,
//                     //               borderRadius: BorderRadius.circular(8),
//                     //             ),
//                     //             child: Center(
//                     //               child: Text("Add more"),
//                     //             ),
//                     //           ))
//                     //     ],
//                     //   ),
//                     // ),
//                     textField(
//                       title: "Contact Person Name",
//                       controller: contactPersonName,
//                       keyBoard: TextInputType.text,
//                     ),
//                     numericalTextField(
//                       title: "Contact Person Phone",
//                       controller: contactPersonPhone,
//                       maxLength: 10,
//                     ),
//                     textArea(title: "Office Address", controller: officeAddress, maxLine: 5),
//
//                     // textField(title: "PD Conducted"),
//                     // textField(title: "Business board seen"),
//
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           entityTypeSelectedValue.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: entityType.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             entityTypeSelectedValue = value!;
//                           });
//                         },
//                       ),
//                     ),
//                     textField(
//                         title: "Name of Company",
//                         controller: companyName,
//                         keyBoard: TextInputType.text),
//                     Row(
//                       children: [
//                         Expanded(child: Text('Any other firm')),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: isAnyFrim,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 isAnyFrim = value;
//                                 print('click on $isAnyFrim');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: isAnyFrim,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 isAnyFrim = value!;
//                                 print('click on $isAnyFrim');
//                               });
//                             })
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Share Holding'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: isShareHolding,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 isShareHolding = value!;
//                                 print('click on $isShareHolding');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: isShareHolding,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 isShareHolding = value!;
//                                 print('click on $isShareHolding');
//                               });
//                             }),
//                       ],
//                     ),
//                     titleText(title: "Firm Registered certificate/ GST No/ shop act"),
//                     textField(
//                       title: "GST IN",
//                       controller: gstIn,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "PAN",
//                       controller: pan,
//                       keyBoard: TextInputType.text,
//                     ),
//                     numericalTextField(
//                       title: "Aadhaar",
//                       controller: aadharCard,
//                       maxLength: 12,
//                     ),
//                     textField(
//                       title: "CA/CS/ICWA Membership No:",
//                       controller: caCsIcwa,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Medical Council Registration No:",
//                       controller: mcrNo,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Mandi Council No:",
//                       controller: mcNo,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Bar Council No:",
//                       controller: barCouncilNo,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "ID No:",
//                       controller: idNo,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Hospital Registration No:",
//                       controller: hospitalRegNo,
//                       keyBoard: TextInputType.text,
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Employee attendance register'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: employeeAttendence,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 employeeAttendence = value!;
//                                 print('click on $employeeAttendence');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: employeeAttendence,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 employeeAttendence = value!;
//                                 print('click on $employeeAttendence');
//                               });
//                             }),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Electricity bill '),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: electricBill,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 electricBill = value!;
//                                 print('click on $electricBill');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: electricBill,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 electricBill = value!;
//                                 print('click on $electricBill');
//                               });
//                             }),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Rent agreement'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: rentAgreement,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 rentAgreement = value!;
//                                 print('click on $rentAgreement');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: rentAgreement,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 rentAgreement = value!;
//                                 print('click on $rentAgreement');
//                               });
//                             }),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Salary slip'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: salarySlip,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 salarySlip = value!;
//                                 print('click on $salarySlip');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: salarySlip,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 salarySlip = value!;
//                                 print('click on $salarySlip');
//                               });
//                             }),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('ID card'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: idCard,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 idCard = value!;
//                                 print('click on $idCard');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: idCard,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 idCard = value!;
//                                 print('click on $idCard');
//                               });
//                             }),
//                       ],
//                     ),
//
//                     numericalTextField(
//                       title: "No. of years in business",
//                       controller: noOfYearInBusiness,
//                       maxLength: 3,
//                     ),
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           typeOfOffice.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: typeOfOfficeList.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             typeOfOffice = value!;
//                           });
//                         },
//                       ),
//                     ),
//
//                     textArea(
//                         title: "Details of Business", controller: detailsOfBusiness, maxLine: 5),
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           selectBranch.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: branchList.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             selectBranch = value!;
//                           });
//                         },
//                       ),
//                     ),
//                     titleText(title: "Assets Owned"),
//                     // Obx(() {
//                     //   if (assetOwned.isNotEmpty) {
//                     //     return
//                     //
//                     //     CheckboxListTile(
//                     //         title: Text(e.name),
//                     //         value: e.status,
//                     //         onChanged: (bool? val) {
//                     //           e.status = !e.status;
//                     //           print("${e.name} and ${e.status}");
//                     //         });
//                     //   } else {
//                     //     return SizedBox();
//                     //   }
//                     // }),
//                     ...assetOwned.map(
//                       (e) => Obx(
//                         () => CheckboxListTile(
//                           title: Text(e.name),
//                           value: e.status.value,
//                           onChanged: (bool? val) {
//                             e.status.value = !e.status.value;
//                             print("${e.name} and ${e.status}");
//                           },
//                         ),
//                       ),
//                     ),
//                     titleText(title: "Investment"),
//                     textField(
//                       title: "Property",
//                       controller: propertyCtrl,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Insurance (LIC)",
//                       controller: lic,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Fixed Deposit",
//                       controller: fd,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Chit Funds",
//                       controller: chitFunds,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Post Office Saving",
//                       controller: postOfficeSaving,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Mutual Fund",
//                       controller: mutualFund,
//                       keyBoard: TextInputType.text,
//                     ),
//                     SizedBox(height: 10),
//                     textField(
//                       title: "Manufacturing Process",
//                       controller: manufacturingProcess,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Office Area (in sq/yd)",
//                       controller: officeAreaInSqyd,
//                       keyBoard: TextInputType.text,
//                     ),
//                     numericalTextField(
//                       title: "Monthly Sales with margin",
//                       controller: monthlySalesWithMargin,
//                       maxLength: 15,
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text('Property Mortgaged'),
//                         ),
//                         Text('Yes'),
//                         Radio(
//                             value: "Yes",
//                             groupValue: propertyMortgaged,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 propertyMortgaged = value;
//                                 print('click on $propertyMortgaged');
//                               });
//                             }),
//                         SizedBox(width: 10),
//                         Text('No'),
//                         Radio(
//                             value: "No",
//                             groupValue: propertyMortgaged,
//                             onChanged: (String? value) {
//                               setState(() {
//                                 propertyMortgaged = value;
//                               });
//                             }),
//                       ],
//                     ),
//                     titleText(title: "Major Customers"),
//                     ...majorCustomer.asMap().entries.map((e) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text("Customer: ${e.key + 1}")),
//                           textField(
//                             title: 'Contact Details',
//                             controller: e.value.contDetail,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Relationship',
//                             controller: e.value.relation,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Location',
//                             controller: e.value.loc,
//                             keyBoard: TextInputType.text,
//                           ),
//                           addAndRemoveButton(
//                             itemList: majorCustomer,
//                             index: e.key,
//                           ),
//                         ],
//                       );
//                     }),
//
//                     titleText(title: "Major Suppliers"),
//                     ...majorSuppliers.asMap().entries.map((e) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text("Supplier: ${e.key + 1}")),
//                           textField(
//                             title: 'Contact Details',
//                             controller: e.value.contDetail,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Relationship',
//                             controller: e.value.relation,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Location',
//                             controller: e.value.loc,
//                             keyBoard: TextInputType.text,
//                           ),
//                           addAndRemoveButton(
//                             itemList: majorSuppliers,
//                             index: e.key,
//                           ),
//                         ],
//                       );
//                     }),
//
//                     titleText(title: "References"),
//                     ...references.asMap().entries.map((e) {
//                       return Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Padding(
//                               padding: EdgeInsets.only(top: 5),
//                               child: Text("Reference: ${e.key + 1}")),
//                           textField(
//                             title: 'Contact Details',
//                             controller: e.value.contDetail,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Relationship',
//                             controller: e.value.relation,
//                             keyBoard: TextInputType.text,
//                           ),
//                           textField(
//                             title: 'Location',
//                             controller: e.value.loc,
//                             keyBoard: TextInputType.text,
//                           ),
//                           addAndRemoveButton(
//                             itemList: references,
//                             index: e.key,
//                           ),
//                         ],
//                       );
//                     }),
//                     SizedBox(height: 10),
//                     textField(
//                       title: 'Office/factory surrounding/locality details',
//                       controller: officeLocality,
//                       keyBoard: TextInputType.text,
//                     ),
//                     titleText(title: "Financial Details"),
//                     numericalTextField(
//                       title: "Yearly Turnover (Actual Vs declared",
//                       controller: yearlyTurnOver,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Total Turnover',
//                       controller: totalTurnOver,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                         title: 'Currently turnover (Till Now)',
//                         controller: currentlyTurnOver,
//                         maxLength: 10),
//                     numericalTextField(
//                       title: 'Average monthly purchase (raw/required material)',
//                       controller: avgMonthlyTurnOver,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Conveyance expenses',
//                       controller: conveyanceExpenses,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Monthly insurance premium',
//                       controller: monthlyInsurancePremium,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Yearly Profit (in percentage)',
//                       controller: yearlyProfitInPercentage,
//                       maxLength: 2,
//                     ),
//                     numericalTextField(
//                       title: 'Debtors collection period',
//                       controller: debtorsCollectionPeriod,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Creditors payments period',
//                       controller: creditorsPaymentsPeriod,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Current debtors Outstanding',
//                       controller: currentDebtorsOutStanding,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Current Creditors Outstanding',
//                       controller: currentCreditorsOutStanding,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'How many sales done on credit/cash',
//                       controller: salesDoneOnCreditCash,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Monthly expenses',
//                       controller: monthlyExpanses,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Net Margins',
//                       controller: netMargins,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'GST % applicable',
//                       controller: gstPercentageApplicable,
//                       maxLength: 3,
//                     ),
//                     numericalTextField(
//                       title: 'Latest Quarter GST return paid details',
//                       controller: latestQuarterGstReturnPaidDetails,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Average level of stock was seen at the time of visit',
//                       controller: avgLevelOfStock,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'No. of staff',
//                       controller: noOfStaff,
//                       maxLength: 10,
//                     ),
//                     numericalTextField(
//                       title: 'Actual staff seen during PD',
//                       controller: actualStaffSeenDuringPD,
//                       maxLength: 10,
//                     ),
//                     titleText(title: "Any Other Source of Income"),
//                     textArea(
//                         title: "Any Other Source of Income",
//                         controller: anyOtherSourceOfIncome,
//                         maxLine: 5),
//
//                     titleText(title: "End Use of the loan funds"),
//                     textField(
//                       title:
//                           "Applicant wants this loan for purchasing property, details are below mentioned.",
//                       controller: applicantWantThisLoanForPurchasing,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Address",
//                       controller: address,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Property Ownership or Rented:",
//                       controller: propertyOwnershipOrRented,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Area and MV of the property",
//                       controller: areaAndMVofTheProperty,
//                       keyBoard: TextInputType.text,
//                     ),
//                     textField(
//                       title: "Property Type",
//                       controller: propertyType,
//                       keyBoard: TextInputType.text,
//                     ),
//                     titleText(title: "Other Observation"),
//                     textArea(title: "Other Observation", controller: otherObservation, maxLine: 5),
//
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           selectBranch.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: branchList.map((String value) {
//                           return DropdownMenuItem<String>(
//                             value: value,
//                             child: Text(value),
//                           );
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             selectBranch = value!;
//                           });
//                         },
//                       ),
//                     ),
//                     Container(
//                       margin: EdgeInsets.symmetric(vertical: 8),
//                       padding: EdgeInsets.symmetric(horizontal: 8),
//                       decoration: BoxDecoration(
//                           border: Border.all(color: Colors.grey),
//                           borderRadius: BorderRadius.circular(4)),
//                       child: DropdownButton<String>(
//                         isExpanded: true,
//                         hint: Text(
//                           selectedPdStatus.toString(),
//                           style: TextStyle(
//                             fontWeight: FontWeight.w500,
//                             color: Colors.black,
//                           ),
//                         ),
//                         items: pdStatus.map((String value) {
//                           return DropdownMenuItem<String>(
//                               value: value,
//                               child: Text(
//                                 value,
//                               ));
//                         }).toList(),
//                         underline: SizedBox(),
//                         onChanged: (String? value) {
//                           setState(() {
//                             selectedPdStatus = value!;
//                           });
//                         },
//                       ),
//                     ),
//
//                     textArea(title: "Specify Reason", controller: specifyReason, maxLine: 5),
//
//                     titleText(title: "KYC Documents"),
//                     Padding(
//                       padding: EdgeInsets.symmetric(vertical: 8),
//                       child: Text("Aadhar Card",
//                           style: TextStyle(
//                             fontWeight: FontWeight.w700,
//                             color: Colors.black.withOpacity(0.5),
//                           )),
//                     ),
//                     Row(
//                       children: [
//                         Expanded(
//                             child: GestureDetector(
//                                 onTap: () {
//                                   cameraSelection(fileName: "front");
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
//                                   padding: EdgeInsets.only(left: 4),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(4),
//                                     color: Colors.grey.withOpacity(0.2),
//                                   ),
//                                   child: Center(
//                                       child: Text(aadharCardFrontPic != null
//                                           ? aadharCardFrontPic!.path.toString().split('/').last
//                                           : 'Upload Aadhar Card Front')),
//                                 ))),
//                         (aadharCardFrontPic != null)
//                             ? InkWell(
//                                 onTap: () {
//                                   CustomProgressIndicator.progressBar(context);
//                                   uploadDoc(
//                                       imageFile: aadharCardFrontPic!,
//                                       type: 'aadharFront',
//                                       isUpload: aadharIdFront);
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   margin: EdgeInsets.symmetric(vertical: 10),
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(4),
//                                       color: Colors.grey.withOpacity(0.5)),
//                                   child: Center(child: Text("Upload Aadhar")),
//                                 ))
//                             : SizedBox()
//                       ],
//                     ),
//                     SizedBox(height: 10),
//                     Row(
//                       children: [
//                         Expanded(
//                             child: GestureDetector(
//                                 onTap: () {
//                                   cameraSelection(fileName: "Back");
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
//                                   padding: EdgeInsets.only(left: 4),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(4),
//                                     color: Colors.grey.withOpacity(0.2),
//                                   ),
//                                   child: Center(
//                                       child: Text(aadharCardBackPic != null
//                                           ? aadharCardBackPic!.path.toString().split('/').last
//                                           : 'Upload Aadhar Card Back')),
//                                 ))),
//                         (aadharCardBackPic != null)
//                             ? InkWell(
//                                 onTap: () {
//                                   CustomProgressIndicator.progressBar(context);
//                                   uploadDoc(
//                                       imageFile: aadharCardBackPic!,
//                                       type: 'aadharBack',
//                                       isUpload: aadharIdBack);
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   margin: EdgeInsets.symmetric(vertical: 10),
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(4),
//                                       color: Colors.grey.withOpacity(0.5)),
//                                   child: Center(child: Text("Upload Aadhar")),
//                                 ))
//                             : SizedBox()
//                       ],
//                     ),
//                     Padding(
//                         padding: EdgeInsets.only(top: 15, bottom: 5),
//                         child: Text("PAN Card",
//                             style: TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 color: Colors.black.withOpacity(0.5)))),
//                     Row(
//                       children: [
//                         Expanded(
//                             child: GestureDetector(
//                                 onTap: () {
//                                   cameraSelection(fileName: "Pan");
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
//                                   padding: EdgeInsets.only(left: 4),
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(4),
//                                     color: Colors.grey.withOpacity(0.2),
//                                   ),
//                                   child: Center(
//                                       child: Text(panCardPic != null
//                                           ? panCardPic!.path.toString().split('/').last
//                                           : 'Upload Pan')),
//                                 ))),
//                         (panCardPic != null)
//                             ? InkWell(
//                                 onTap: () {
//                                   CustomProgressIndicator.progressBar(context);
//                                   uploadDoc(
//                                       imageFile: aadharCardBackPic!,
//                                       type: 'Pan',
//                                       isUpload: panCard);
//                                 },
//                                 child: Container(
//                                   height: 48,
//                                   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   margin: EdgeInsets.symmetric(vertical: 10),
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(4),
//                                       color: Colors.grey.withOpacity(0.5)),
//                                   child: Center(child: Text("Upload Pan")),
//                                 ))
//                             : SizedBox()
//                       ],
//                     ),
//
//                     titleText(title: "Disclaimer"),
//                     Padding(
//                         padding: EdgeInsets.symmetric(vertical: 12),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Checkbox(
//                                 value: true,
//                                 onChanged: (val) {
//                                   setState(() {
//                                     disclaimer = !disclaimer;
//                                   });
//                                 }),
//                             Expanded(
//                                 child: Text(
//                                     "This report (including any attachments) has been prepared on the basis of verbal information provided by the person contacted. Cent Bank will be solely responsible for any actions taken on this report and any liabilities directly or indirectly accruing from such actions."))
//                           ],
//                         )),
//
//                     SizedBox(
//                       width: MediaQuery.of(context).size.width,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               registerLoan();
//                               // validate() == true ? registerLoan() : SizedBox();
//                             },
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(8),
//                                 color: Color(0xffED232A),
//                               ),
//                               padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
//                               margin: EdgeInsets.symmetric(vertical: 8),
//                               child: Center(
//                                 child: Text(
//                                   'Submit',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.w700,
//                                     fontSize: 18.0,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               )
//             : Center(child: CustomProgressIndicator.cardProgressIndicator()),
//       ),
//     );
//   }
//
//   String? dropdownValue;
//
//   addAndRemoveButton({required List itemList, required int index}) {
//     return SizedBox(
//       width: MediaQuery.of(context).size.width,
//       child: Row(
//         mainAxisAlignment:
//             itemList.length - 1 == index ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
//         children: [
//           (index == itemList.length - 1 && itemList.length != 1)
//               ? GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       if (itemList.isNotEmpty) {
//                         itemList.removeAt(itemList.length - 1);
//                       }
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//                     margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(8),
//                       color: Colors.red,
//                     ),
//                     child: Center(
//                       child: Text(
//                         "Remove",
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: MyColors.colorWhite,
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//               : SizedBox(),
//           (index == itemList.length - 1 || itemList.length == 1)
//               ? GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       itemList.add(
//                         MajorCustomerAndSupplier(
//                             contDetail: TextEditingController(),
//                             relation: TextEditingController(),
//                             loc: TextEditingController()),
//                       );
//                     });
//                   },
//                   child: Container(
//                     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//                     margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
//                     decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(8),
//                         color: Colors.blueAccent.withOpacity(0.9)),
//                     child: Center(
//                       child: Text(
//                         "Add",
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w600,
//                           color: MyColors.colorWhite,
//                         ),
//                       ),
//                     ),
//                   ),
//                 )
//               : SizedBox(),
//         ],
//       ),
//     );
//   }
//
//   uploadDoc({required File? imageFile, required String type, required bool isUpload}) async {
//     CustomProgressIndicator.progressBar(context);
//     var request = http.MultipartRequest(
//         "POST", Uri.parse(APIConstants.getBaseUrl() + APIConstants.customerLoanUploadDoc));
//     request.headers.addAll(APIConstants.multiPartUserHeader()!);
//     request.fields["customer_id"] = widget.userId.toString();
//     request.fields["type"] = type.toString();
//     // request.files.add(http.MultipartFile.fromBytes("image", imageFile!.readAsBytesSync()));
//     request.files.add(http.MultipartFile.fromBytes('image', imageFile!.readAsBytesSync(),
//         filename: File(imageFile.path).path.split("/").last));
//     // request.files.add(http.MultipartFile.fromBytes(
//     //     'image', e.readAsBytesSync(),
//     //     filename: File(e.path).path.split("/").last)
//     // );
//
//     // imageFile.map((e) => request.files.add(http.MultipartFile.fromBytes(
//     //     'image', e.readAsBytesSync(),
//     //     filename: File(e.path).path.split("/").last)
//     // )
//     try {
//       debugPrint("Request Fields:==>${request.fields}");
//       debugPrint("Request Files:==>${request.files.toString()}");
//
//       debugPrint("Request header:==>${request.headers}");
//       print(jsonEncode(request.toString()));
//       http.Response response = await http.Response.fromStream(await request.send());
//       print("************************************************************\n\n\n");
//       print("\t\t\t\t Status Code:--> ${response.statusCode}");
//       print("\t\t\t\t Response Body:--> ${response.body}");
//       print("************************************************************\n\n\n");
//       if (response.statusCode == 200) {
//         setState(() {
//           isUpload = true;
//         });
//         Navigator.pop(context);
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text("${response.statusCode}")));
//       } else {
//         setState(() {
//           isUpload = false;
//         });
//         ScaffoldMessenger.of(context)
//             .showSnackBar(SnackBar(content: Text("${response.statusCode}")));
//       }
//     } catch (exception) {
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Something went wrong!")));
//       return "null";
//     }
//   }
//
//   registerLoan() async {
//     // CustomProgressIndicator.progressBar(context);
//     Map reqData = {
//       "customer_id": widget.userId.toString(),
//       "los_no": los.text.toString(),
//       "loan_amount": loanAmount.text.toString(),
//       "type_of_loan": selectedTypeOfLoan,
//       "person_contacted": contactPersonName.text.toString(),
//       "pc_contact_no": contactPersonPhone.text.toString(),
//       "pd_address": selectedPdStatus.toString(),
//       "is_business_board_seen": true,
//       "entity_type": entityTypeSelectedValue.toString(),
//       // "assets": assetsListString.toString(),
//       // "firm_type":,
//       // "is_applicants_other_firm":
//       "company_name": companyName.text.toString(),
//       "share_holdin_pattern": isShareHolding.toString(),
//       "gstin_no": gstIn.text.toString(),
//       "pan_no": pan.text.toString(),
//       "aadhar_no": aadharCard.text.toString(),
//       "membership_no": caCsIcwa.text.toString(),
//       "mcr_no": mcrNo.text.toString(),
//       "mc_no": mcNo.text.toString(),
//       "bc_no": barCouncilNo.text.toString(),
//       "id_no": idNo.text.toString(),
//       "hospital_reg_no": hospitalRegNo.text.toString(),
//       "is_seen_emp_attendance_reg": employeeAttendence.toString(),
//       "is_seen_elec_bill": electricBill.toString(),
//       "is_seen_rent_agreement": rentAgreement.toString(),
//       "is_seen_salary_slip": salarySlip.toString(),
//       "is_seen_id_card": idCard.toString(),
//       "business_stability_years": noOfYearInBusiness.text.toString(),
//       // "is_parental_started":"No",
//       // "applicant_bussine_experience":
//       // "type_of_offce_description":
//       // "nature_of_business":
//       "branch": selectBranch,
//       "is_smart_phone": assetOwned[0].status.toString(),
//       "is_washing_machine": assetOwned[1].status.toString(),
//       "car_rac_no": assetOwned[2].status.toString(),
//       "is_two_wheeler": assetOwned[3].status.toString(),
//       "is_computer": assetOwned[4].status.toString(),
//       "is_ac": assetOwned[5].status.toString(),
//       "is_fridge": assetOwned[6].status.toString(),
//       "is_induction": assetOwned[7].status.toString(),
//       "inv_property": propertyCtrl.text.toString(),
//       "inv_insurance": lic.text.toString(),
//       "inv_fd": fd.text.toString(),
//       "inv_chit_fund": chitFunds.text.toString(),
//       "inv_po_saving": postOfficeSaving.text.toString(),
//       "inv_mf": mutualFund.text.toString(),
//       "manufacturing_process": manufacturingProcess.text.toString(),
//       // "office_physical_description":
//       // "activity_observation":
//       "monthly_sale_with_margin": monthlySalesWithMargin.text.toString(),
//       "property_mortgaged_details": propertyMortgaged,
//       // "main_product_end_user_same":
//       // "site_landmark":
//       "pd_status": selectedPdStatus.toString(),
//       "other_source_of_income": anyOtherSourceOfIncome.text.toString(),
//       // "end_use_of_loan_fund":
//       // "other_observations":
//       // "verified_by":
//     };
//     debugPrint("Registration Data:==>$reqData", wrapWidth: 1024);
//     var res = await _apiController.registerShop(reqBody: reqData);
//     if (res.status == true && res.message == "report updated successfully") {
//       Navigator.pop(context);
//       Navigator.pop(context);
//       Fluttertoast.showToast(msg: res.message!);
//     } else {
//       Fluttertoast.showToast(msg: "Please enter username");
//     }
//   }
//
//   bool validate() {
//     if (contactPersonName.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter contact person name");
//       return false;
//     }
//     if (contactPersonPhone.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter contact person phone");
//       return false;
//     }
//     if (address.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter address");
//       return false;
//     }
//     if (contactPersonName.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter contact person name");
//       return false;
//     }
//     // if (bankName == "Bank Name") {
//     //   Fluttertoast.showToast(msg: "Please enter bank name");
//     //   return false;
//     // }
//     if (selectedTypeOfLoan.isEmpty) {
//       Fluttertoast.showToast(msg: "Please select type of loan");
//       return false;
//     }
//     if (aadharCard.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter aadhar number");
//       return false;
//     }
//     if (pan.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter Pan Card number");
//       return false;
//     }
//     if (anyOtherSourceOfIncome.text.isEmpty) {
//       Fluttertoast.showToast(msg: "Please enter source of income");
//       return false;
//     }
//     if (aadharIdFront == false) {
//       Fluttertoast.showToast(msg: "Please upload aadhar front");
//       return false;
//     }
//     if (aadharIdBack == false) {
//       Fluttertoast.showToast(msg: "Please upload aadhar back");
//       return false;
//     }
//     if (panCard == false) {
//       Fluttertoast.showToast(msg: "Please upload Pan");
//       return false;
//     }
//     if (disclaimer == false) {
//       Fluttertoast.showToast(msg: "Please accept disclaimer");
//       return false;
//     }
//     return true;
//   }
//
//   cameraSelection({required String? fileName}) {
//     return showGeneralDialog(
//       barrierLabel: "Camera Selection",
//       barrierDismissible: true,
//       barrierColor: Colors.black.withOpacity(0.5),
//       transitionDuration: const Duration(milliseconds: 700),
//       context: context,
//       pageBuilder: (context, anim1, anim2) {
//         return Align(
//           alignment: Alignment.bottomCenter,
//           child: Material(
//             type: MaterialType.transparency,
//             child: Container(
//               height: 150,
//               width: MediaQuery.of(context).size.width * 0.8,
//               padding: EdgeInsets.symmetric(horizontal: 8),
//               margin: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).size.width * 0.7,
//                 // left: 10,
//                 // right: 10,
//               ),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(
//                   10,
//                 ),
//               ),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Column(
//                         children: [
//                           CircleAvatar(
//                             radius: 30,
//                             backgroundColor: Color(0xffB4464A),
//                             child: IconButton(
//                               icon: Icon(
//                                 Icons.image,
//                                 color: Colors.white,
//                               ),
//                               onPressed: () {
//                                 getImage(selectFrom: ImageSource.gallery, fileName: fileName);
//                                 Navigator.pop(context);
//                               },
//                             ),
//                           ),
//                           Container(padding: EdgeInsets.only(top: 8), child: Text("Gallery")),
//                         ],
//                       ),
//                       Column(
//                         children: [
//                           CircleAvatar(
//                             radius: 30,
//                             backgroundColor: Color(0xffB4464A),
//                             child: IconButton(
//                               icon: Icon(
//                                 Icons.camera_alt,
//                                 color: Colors.white,
//                               ),
//                               onPressed: () {
//                                 getImage(selectFrom: ImageSource.camera, fileName: fileName);
//                                 Navigator.pop(context);
//                               },
//                             ),
//                           ),
//                           Container(padding: EdgeInsets.only(top: 8), child: Text("Camera")),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//       transitionBuilder: (context, anim1, anim2, child) {
//         return SlideTransition(
//           position: Tween(begin: Offset(0, 1), end: Offset(0, 0)).animate(anim1),
//           child: child,
//         );
//       },
//     );
//   }
//
//   getImage({required ImageSource selectFrom, required String? fileName}) async {
//     var kycFilePicker = await _picker.pickImage(
//       source: selectFrom,
//     );
//     if (kycFilePicker != null) {
//       _clientImage = File(kycFilePicker.path);
//       // var st = await _ocr(_clientImage);
//       fileLocation = _clientImage!.path.split("/").last;
//       print("Filename is : $fileLocation");
//       String dir = path.dirname(_clientImage!.path);
//       String newPath = path.join(dir,
//           '${widget.userName.toString().removeAllWhitespace}_${widget.userId}_${fileName}_${DateTime.now().microsecond}.${_clientImage!.path.split('.').last}');
//       File f = await File(_clientImage!.path).copy(newPath);
//       print("New Path:==> $f");
//
//       setState(() {
//         switch (fileName) {
//           case "front":
//             aadharCardFrontPic = _clientImage;
//             break;
//           case "Back":
//             aadharCardBackPic = _clientImage;
//             break;
//           case "Pan":
//             panCardPic = _clientImage;
//             break;
//           default:
//             break;
//         }
//
//         // if (idType == "Front") {
//         //   aadharCardFrontPic = _clientImage;
//         //   btnIdFront = true;
//         // } else {
//         //   aadharCardBackPic = _clientImage;
//         //   btnIdBack = true;
//         // }
//       });
//     }
//
//     // if (kycFilePicker != null) {
//     //   _clientImage = File(kycFilePicker.path);
//     //   File? cropped = await ImageCropper.cropImage(
//     //     sourcePath: _clientImage!.path,
//     //     aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
//     //     compressQuality: 90,
//     //     maxWidth: 700,
//     //     maxHeight: 700,
//     //     compressFormat: ImageCompressFormat.jpg,
//     //     androidUiSettings: AndroidUiSettings(
//     //       toolbarTitle: "Truffle",
//     //       statusBarColor: themeColor.mainColorB24549,
//     //       backgroundColor: Colors.white,
//     //     ),
//     //   );
//     //   setState(() {
//     //     if (idType == "Front") {
//     //       aadharCardFrontPic = cropped;
//     //     } else {
//     //       aadharCardBackPic = cropped;
//     //     }
//     //     selectedFile = cropped;
//     //     print("Selected :$selectedFile");
//     //   });
//     //   selectedImageSize = ((File(cropped!.path)).lengthSync() / 1024 / 1024)
//     //           .toStringAsFixed(2) +
//     //       " Mb";
//     //   fileLocation = selectedFile.toString();
//     //   print("File name: ${selectedFile!.path.split("/").last}");
//     //
//     //   print('Selected File Size is : $selectedImageSize');
//     // } else {
//     //   print('No image selected.');
//     // }
//   }
// }
