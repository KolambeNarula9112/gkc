// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:bank_form/models/customer_list/loan_detail_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/colors.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/registration_form/financialDetails.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class InvestmentAndReferences extends StatefulWidget {
  final String userName;
  final String userId;

  InvestmentAndReferences({Key? key, required this.userName, required this.userId})
      : super(key: key);

  @override
  State<InvestmentAndReferences> createState() => _InvestmentAndReferencesState();
}

class _InvestmentAndReferencesState extends State<InvestmentAndReferences> {
  TextEditingController propertyCtrl = TextEditingController();
  TextEditingController insuranceCtrl = TextEditingController();
  TextEditingController fdCtrl = TextEditingController();
  TextEditingController chitFundsCtrl = TextEditingController();
  TextEditingController postOfficeSavingCtrl = TextEditingController();
  TextEditingController mutualFundCtrl = TextEditingController();
  TextEditingController manufacturingProcessCtrl = TextEditingController();
  TextEditingController officeAreaInSqYdCtrl = TextEditingController();
  TextEditingController monthlySalesWithMarginCtrl = TextEditingController();
  TextEditingController officeLocalityCtrl = TextEditingController();

  TextEditingController TPCCheckCtrl = TextEditingController();
  TextEditingController netWortDetailsCtnl = TextEditingController();
  TextEditingController verifiedDuringPDCntl = TextEditingController();
  String? propertymortgaged = "No";
  List<MajorCustomerAndSupplier> majorCustomer = [];
  List<MajorCustomerAndSupplier> majorSuppliers = [];
  List<MajorCustomerAndSupplier> references = [];

  List<BankingDetails> bankingDetails = [];
  List<CapitalFacility> capitalFacility = [];

  @override
  void initState() {
    bankingDetails.add(BankingDetails(
        bankName: TextEditingController(),
        accountType: TextEditingController(),
        branch: TextEditingController(),
        accountNo: TextEditingController(),
        nameHolder: TextEditingController()));

    capitalFacility.add(CapitalFacility(
        sNo: TextEditingController(),
        nameOfBank: TextEditingController(),
        monthlyEMI: TextEditingController(),
        typeOfLoan: TextEditingController(),
        eMILeft: TextEditingController()));

    majorCustomer.add(MajorCustomerAndSupplier(
        contDetail: TextEditingController(),
        relation: TextEditingController(),
        name: TextEditingController(),
        loc: TextEditingController()));

    majorSuppliers.add(MajorCustomerAndSupplier(
        contDetail: TextEditingController(),
        relation: TextEditingController(),
        name: TextEditingController(),
        loc: TextEditingController()));
    references.add(MajorCustomerAndSupplier(
        contDetail: TextEditingController(),
        relation: TextEditingController(),
        name: TextEditingController(),
        loc: TextEditingController()));
    getLoanDetails();
    super.initState();
  }

  setData() {
    var customerData = loanDetailData[0];
    var reportDetails = loanDetailDataReport[0];
    propertyCtrl.text = customerData.invProperty!;
    insuranceCtrl.text = customerData.invInsurance!;
    fdCtrl.text = customerData.invFd!;
    chitFundsCtrl.text = customerData.invChitFund!;
    postOfficeSavingCtrl.text = customerData.invPoSaving!;
    mutualFundCtrl.text = customerData.invMf!;
    manufacturingProcessCtrl.text = customerData.manufacturingProcess!.toString();
    officeAreaInSqYdCtrl.text = customerData.officePhysicalDescription!;
    monthlySalesWithMarginCtrl.text = customerData.monthlySaleWithMargin!.toString();
    officeLocalityCtrl.text = customerData.officePhysicalDescription!;
    propertymortgaged = customerData.propertyMortgagedDetails!;

    TPCCheckCtrl.text = reportDetails.tPCCheckCtrl!;
    netWortDetailsCtnl.text = reportDetails.netWortDetailsCtnl!;
    verifiedDuringPDCntl.text = reportDetails.verifiedDuringPDCntl!;

    bankingDetails.first.bankName.text = bankDetailDataReport.value.toString();

    // if(customerData.reportMajorCustomers!.isNotEmpty){
    //   customerData.reportMajorCustomers!.asMap().entries.map((e) =>
    // majorCustomer.add()
    //   );
    // }
    // majorSuppliers = [];
    // references = [];
  }

  bool isLoading = false;
  var loanDetailData = <InvestmentDetails>[].obs;
  var majorCustomerDetails = <ReportMajorCustomers>[].obs;
  var majorSuppliersDetails = <ReportMajorCustomers>[].obs;
  var majorReferencesDetails = <ReportMajorCustomers>[].obs;
  var loanDetailDataReport = <ReportDetails>[].obs;

  /// new
  var bankDetailDataReport = <BankingDetails>[].obs;
  final ApiController _apiController = ApiController();
  getLoanDetails() async {
    var res = await _apiController.customerLoanDetailsApi(id: widget.userId.toString());
    if (res.reportDetails!.isNotEmpty) {
      loanDetailData.value = res.investmentDetails!;
      majorCustomerDetails.value = res.reportMajorCustomers!;
      majorSuppliersDetails.value = res.reportMajorSuppliers!;
      majorReferencesDetails.value = res.reportReferences!;
      loanDetailDataReport.value = res.reportDetails!;
      bankDetailDataReport.value = loanDetailDataReport.value.first.bankingDetails!.first.bankName;
      print("Investment Page response:==>${res.investmentDetails![0]}");
      setData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(titleSpacing: 0.0, elevation: 0.0, title: Text("Investment")),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField.titleText(title: "Investment"),
              SizedBox(height: 10),
              CustomFormField(
                controller: propertyCtrl,
                label: "Property",
              ),
              // CustomTextField.textField(
              //   title: "Property",
              //   controller: propertyCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invProperty!.isNotEmpty ? details.invProperty! : "Property",
              // ),
              CustomFormField(
                controller: insuranceCtrl,
                label: "Insurance (LIC)",
              ),
              // CustomTextField.textField(
              //   title: "Insurance (LIC)",
              //   controller: insuranceCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invInsurance!.isNotEmpty
              //       ? details.invInsurance!
              //       : "Insurance (LIC)",
              // ),
              CustomFormField(
                controller: fdCtrl,
                label: "Fixed Deposit",
              ),
              // CustomTextField.textField(
              //   title: "Fixed Deposit",
              //   controller: fdCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invFd!.isNotEmpty ? details.invFd! : "Fixed Deposit",
              // ),
              CustomFormField(
                controller: chitFundsCtrl,
                label: "Chit Funds",
              ),
              // CustomTextField.textField(
              //   title: "Chit Funds",
              //   controller: chitFundsCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invChitFund!.isNotEmpty ? details.invChitFund! : "Chit Funds",
              // ),
              CustomFormField(
                controller: postOfficeSavingCtrl,
                label: "Post Office Saving",
              ),
              // CustomTextField.textField(
              //   title: "Post Office Saving",
              //   controller: postOfficeSavingCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invPoSaving!.isNotEmpty
              //       ? details.invPoSaving!
              //       : "Post Office Saving",
              // ),
              CustomFormField(
                controller: mutualFundCtrl,
                label: "Mutual Fund",
              ),
              // CustomTextField.textField(
              //   title: "Mutual Fund",
              //   controller: mutualFundCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.invMf!.isNotEmpty ? details.invMf! : "Mutual Fund",
              // ),
              SizedBox(height: 10),
              CustomFormField(
                controller: manufacturingProcessCtrl,
                label: "Manufacturing Process",
              ),
              // CustomTextField.textField(
              //   title: "Manufacturing Process",
              //   controller: manufacturingProcessCtrl,
              //   keyBoard: TextInputType.text,
              //   hint: details.manufacturingProcess!.isNotEmpty
              //       ? details.manufacturingProcess!
              //       : "Manufacturing Process",
              // ),
              CustomFormField(
                controller: officeAreaInSqYdCtrl,
                label: "Office Area (in sq/yd)",
              ),

              // CustomTextField.numericalTextField(
              //   title: "Office Area (in sq/yd)",
              //   controller: officeAreaInSqYdCtrl,
              //   maxLength: 10,
              //   hint: details.officePhysicalDescription!.isNotEmpty
              //       ? details.officePhysicalDescription!
              //       : "Office Area (in sq/yd)",
              // ),

              CustomFormField(
                controller: monthlySalesWithMarginCtrl,
                label: "Monthly Sales with margin",
              ),
              // CustomTextField.numericalTextField(
              //   title: "Monthly Sales with margin",
              //   controller: monthlySalesWithMarginCtrl,
              //   maxLength: 15,
              //   hint: details.monthlySaleWithMargin!.toString() != "0"
              //       ? details.monthlySaleWithMargin.toString()
              //       : "Monthly Sales with margin",
              // ),
              Row(
                children: [
                  Expanded(
                    child: Text('Property Mortgaged'),
                  ),
                  Text('Yes'),
                  Radio(
                      value: "Yes",
                      groupValue: propertymortgaged,
                      onChanged: (String? value) {
                        setState(() {
                          propertymortgaged = value;
                          print('click on $propertymortgaged');
                        });
                      }),
                  SizedBox(width: 10),
                  Text('No'),
                  Radio(
                      value: "No",
                      groupValue: propertymortgaged,
                      onChanged: (String? value) {
                        setState(() {
                          propertymortgaged = value;
                        });
                      }),
                ],
              ),

              CustomTextField.titleText(title: "Banking Details"),
              ...bankingDetails.asMap().entries.map((e) {
                print('checkBank------------------>${e.value.bankName.text}');
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 5), child: Text("Bank: ${e.key + 1}")),
                    CustomTextField.textField(
                      title: 'Bank Name',
                      controller: e.value.bankName,
                      keyBoard: TextInputType.text,
                      hint: e.value.bankName.text.toString().isNotEmpty
                          ? e.value.bankName.text.toString()
                          : 'Bank Name',
                    ),
                    CustomTextField.textField(
                      title: 'Account Type',
                      controller: e.value.accountType,
                      keyBoard: TextInputType.text,
                      hint: e.value.accountType.text.toString().isNotEmpty
                          ? e.value.accountType.text.toString()
                          : 'Account Type',
                    ),
                    CustomTextField.textField(
                      title: 'Account No.',
                      controller: e.value.accountNo,
                      keyBoard: TextInputType.text,
                      hint: e.value.accountNo.text.toString().isNotEmpty
                          ? e.value.accountNo.text.toString()
                          : 'Account No.',
                    ),
                    CustomTextField.textField(
                      title: 'Branch',
                      controller: e.value.branch,
                      keyBoard: TextInputType.text,
                      hint: e.value.branch.text.toString().isNotEmpty
                          ? e.value.branch.text.toString()
                          : 'Branch',
                    ),
                    CustomTextField.textField(
                      title: 'Name of A/c. Holder',
                      controller: e.value.nameHolder,
                      keyBoard: TextInputType.text,
                      hint: e.value.nameHolder.text.toString().isNotEmpty
                          ? e.value.nameHolder.text.toString()
                          : 'Name of A/c. Holder',
                    ),
                    addAndRemoveBankDetailButton(itemList: bankingDetails, index: e.key)
                  ],
                );
              }),

              CustomTextField.titleText(title: "Obligation Details with working capital facility"),
              ...capitalFacility.asMap().entries.map((e) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(padding: EdgeInsets.only(top: 5), child: Text("Capital: ${e.key + 1}")),
                    CustomTextField.textField(
                      title: 'S.no',
                      controller: e.value.sNo,
                      keyBoard: TextInputType.text,
                      hint: e.value.sNo.text.toString().isNotEmpty
                          ? e.value.sNo.text.toString()
                          : 'S.no',
                    ),
                    CustomTextField.textField(
                      title: 'Name of bank',
                      controller: e.value.nameOfBank,
                      keyBoard: TextInputType.text,
                      hint: e.value.nameOfBank.text.toString().isNotEmpty
                          ? e.value.nameOfBank.text.toString()
                          : 'Name of bank',
                    ),
                    CustomTextField.textField(
                      title: 'Monthly EMI',
                      controller: e.value.monthlyEMI,
                      keyBoard: TextInputType.text,
                      hint: e.value.monthlyEMI.text.toString().isNotEmpty
                          ? e.value.monthlyEMI.text.toString()
                          : 'Monthly EMI',
                    ),
                    CustomTextField.textField(
                      title: 'Type of Loan',
                      controller: e.value.typeOfLoan,
                      keyBoard: TextInputType.text,
                      hint: e.value.typeOfLoan.text.toString().isNotEmpty
                          ? e.value.typeOfLoan.text.toString()
                          : 'Type of Loan',
                    ),
                    CustomTextField.textField(
                      title: 'EMI Left',
                      controller: e.value.eMILeft,
                      keyBoard: TextInputType.text,
                      hint: e.value.eMILeft.text.toString().isNotEmpty
                          ? e.value.eMILeft.text.toString()
                          : 'EMI Left',
                    ),
                    addAndRemoveCapitalButton(itemList: capitalFacility, index: e.key)
                  ],
                );
              }),

              CustomTextField.titleText(title: "Major Customers"),
              ...majorCustomer.asMap().entries.map((e) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 5), child: Text("Customer: ${e.key + 1}")),
                    CustomTextField.textField(
                      title: 'Name',
                      controller: e.value.name,
                      keyBoard: TextInputType.text,
                      hint: e.value.name.text.toString().isNotEmpty
                          ? e.value.name.text.toString()
                          : 'Name',
                    ),
                    CustomTextField.textField(
                      title: 'Contact Details',
                      controller: e.value.contDetail,
                      keyBoard: TextInputType.text,
                      hint: e.value.contDetail.text.toString().isNotEmpty
                          ? e.value.contDetail.text.toString()
                          : 'Contact Details',
                    ),
                    CustomTextField.textField(
                      title: 'Relationship',
                      controller: e.value.relation,
                      keyBoard: TextInputType.text,
                      hint: e.value.relation.text.toString().isNotEmpty
                          ? e.value.relation.text.toString()
                          : 'Relationship',
                    ),
                    CustomTextField.textField(
                      title: 'Location',
                      controller: e.value.loc,
                      keyBoard: TextInputType.text,
                      hint: e.value.loc.text.toString().isNotEmpty
                          ? e.value.loc.text.toString()
                          : 'Location',
                    ),
                    addAndRemoveButton(itemList: majorCustomer, index: e.key)
                  ],
                );
              }),

              CustomTextField.titleText(title: "Major Suppliers"),
              ...majorSuppliers.asMap().entries.map((e) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 5), child: Text("Supplier: ${e.key + 1}")),
                    CustomTextField.textField(
                      title: 'Name',
                      controller: e.value.name,
                      keyBoard: TextInputType.text,
                      hint: 'Name',
                    ),
                    CustomTextField.textField(
                      title: 'Contact Details',
                      controller: e.value.contDetail,
                      keyBoard: TextInputType.text,
                      hint: e.value.contDetail.text.toString().isNotEmpty
                          ? e.value.contDetail.text.toString()
                          : 'Contact Details',
                    ),
                    CustomTextField.textField(
                      title: 'Relationship',
                      controller: e.value.relation,
                      keyBoard: TextInputType.text,
                      hint: e.value.relation.text.toString().isNotEmpty
                          ? e.value.relation.text.toString()
                          : 'Relationship',
                    ),
                    CustomTextField.textField(
                      title: 'Location',
                      controller: e.value.loc,
                      keyBoard: TextInputType.text,
                      hint: e.value.loc.text.toString().isNotEmpty
                          ? e.value.loc.text.toString()
                          : 'Location',
                    ),
                    addAndRemoveButton(
                      itemList: majorSuppliers,
                      index: e.key,
                    ),
                  ],
                );
              }),
              CustomTextField.titleText(title: "References"),
              ...references.asMap().entries.map((e) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: EdgeInsets.only(top: 5), child: Text("Reference: ${e.key + 1}")),
                    CustomTextField.textField(
                      title: 'Name',
                      controller: e.value.name,
                      keyBoard: TextInputType.text,
                      hint: e.value.name.text.toString().isNotEmpty
                          ? e.value.name.text.toString()
                          : 'Name',
                    ),
                    CustomTextField.textField(
                      title: 'Contact Details',
                      controller: e.value.contDetail,
                      keyBoard: TextInputType.text,
                      hint: e.value.contDetail.text.toString().isNotEmpty
                          ? e.value.contDetail.text.toString()
                          : 'Contact Details',
                    ),
                    CustomTextField.textField(
                      title: 'Relationship',
                      controller: e.value.relation,
                      keyBoard: TextInputType.text,
                      hint: e.value.relation.text.toString().isNotEmpty
                          ? e.value.relation.text.toString()
                          : 'Relationship',
                    ),
                    CustomTextField.textField(
                      title: 'Location',
                      controller: e.value.loc,
                      keyBoard: TextInputType.text,
                      hint: e.value.loc.text.toString().isNotEmpty
                          ? e.value.loc.text.toString()
                          : 'Location',
                    ),
                    addAndRemoveButton(
                      itemList: references,
                      index: e.key,
                    ),
                  ],
                );
              }),
              SizedBox(height: 10),

              CustomFormField(
                controller: officeLocalityCtrl,
                label: 'Office/factory surrounding/locality details',
              ),

              CustomFormField(
                controller: TPCCheckCtrl,
                label: 'TPC Check (minimum 2)',
              ),

              CustomFormField(
                controller: netWortDetailsCtnl,
                label: "Net wort details /Assets owned",
              ),

              CustomFormField(
                controller: verifiedDuringPDCntl,
                label:
                    "Documents seen/verified during PD- KYC/ Sales Bill, Purchase Bill, Invoice. Verification of Original ITRs along with P&L and Balance sheets etc.",
              ),

              // CustomTextField.textField(
              //     title: 'Office/factory surrounding/locality details',
              //     controller: officeLocalityCtrl,
              //     keyBoard: TextInputType.text,
              //     hint: details.officeAddress!.isNotEmpty
              //         ? details.officeAddress!
              //         : 'Office/factory surrounding/locality details'),
              CustomTextField.btn(
                  context: context,
                  title: "Save & Next",
                  onClick: () {
                    FocusManager.instance.primaryFocus?.unfocus();
                    print("Major BusinessList JSON:==>${majorCustomer.toString()}");
                    registerDetails();
                  })
            ],
          ),
        ));
  }

  addAndRemoveButton({required List itemList, required int index}) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment:
            itemList.length - 1 == index ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
        children: [
          (index == itemList.length - 1 && itemList.length != 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      if (itemList.isNotEmpty) {
                        itemList.removeAt(itemList.length - 1);
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.red,
                    ),
                    child: Center(
                      child: Text(
                        "Remove",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
          (index == itemList.length - 1 || itemList.length == 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      itemList.add(
                        MajorCustomerAndSupplier(
                            contDetail: TextEditingController(),
                            relation: TextEditingController(),
                            name: TextEditingController(),
                            loc: TextEditingController()),
                      );
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.blueAccent.withOpacity(0.9)),
                    child: Center(
                      child: Text(
                        "Add",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }

  addAndRemoveBankDetailButton({required List itemList, required int index}) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment:
            itemList.length - 1 == index ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
        children: [
          (index == itemList.length - 1 && itemList.length != 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      if (itemList.isNotEmpty) {
                        itemList.removeAt(itemList.length - 1);
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.red,
                    ),
                    child: Center(
                      child: Text(
                        "Remove",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
          (index == itemList.length - 1 || itemList.length == 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      itemList.add(
                        BankingDetails(
                          bankName: TextEditingController(),
                          accountType: TextEditingController(),
                          accountNo: TextEditingController(),
                          branch: TextEditingController(),
                          nameHolder: TextEditingController(),
                        ),
                      );
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.blueAccent.withOpacity(0.9)),
                    child: Center(
                      child: Text(
                        "Add",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }

  addAndRemoveCapitalButton({required List itemList, required int index}) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        mainAxisAlignment:
            itemList.length - 1 == index ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
        children: [
          (index == itemList.length - 1 && itemList.length != 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      if (itemList.isNotEmpty) {
                        itemList.removeAt(itemList.length - 1);
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.red,
                    ),
                    child: Center(
                      child: Text(
                        "Remove",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
          (index == itemList.length - 1 || itemList.length == 1)
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      itemList.add(
                        CapitalFacility(
                          sNo: TextEditingController(),
                          nameOfBank: TextEditingController(),
                          monthlyEMI: TextEditingController(),
                          typeOfLoan: TextEditingController(),
                          eMILeft: TextEditingController(),
                        ),
                      );
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    margin: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.blueAccent.withOpacity(0.9)),
                    child: Center(
                      child: Text(
                        "Add",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: MyColors.colorWhite,
                        ),
                      ),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }

  registerDetails() async {
    CustomProgressIndicator.progressBar(context);
    Map reqData = {
      "form_name": "form3",
      "customer_id": widget.userId.toString(),
      "inv_property": propertyCtrl.text.toString(),
      "inv_insurance": insuranceCtrl.text.toString(),
      "inv_fd": fdCtrl.text.toString(),
      "inv_chit_fund": chitFundsCtrl.text.toString(),
      "inv_po_saving": postOfficeSavingCtrl.text.toString(),
      "inv_mf": mutualFundCtrl.text.toString(),
      "manufacturing_process": manufacturingProcessCtrl.text.toString(),
      "TPCCheckCtrl": TPCCheckCtrl.text.toString(),
      "netWortDetailsCtnl": netWortDetailsCtnl.text.toString(),
      "verifiedDuringPDCntl": verifiedDuringPDCntl.text.toString(),
      "office_physical_description": officeAreaInSqYdCtrl.text.toString(),
      "monthly_sale_with_margin": monthlySalesWithMarginCtrl.text.toString(),
      "site_landmark": officeLocalityCtrl.text.toString(),
      "property_mortgaged_details": propertymortgaged.toString(),
      "majorCustomers": majorCustomer.toString(),
      "majorSuppliers": majorSuppliers.toString(),
      "references": references.toString(),
      "bankingDetails": bankingDetails.toString(),
      "capitalFacility": capitalFacility.toString(),
    };

    debugPrint("Registration Data:==>$reqData", wrapWidth: 1024);
    var res = await _apiController.registerShop(reqBody: reqData);
    if (res.status == true && res.message == "report updated successfully") {
      Navigator.pop(context);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => FinanceDetails(userId: widget.userId, userName: widget.userName)));
      Fluttertoast.showToast(msg: res.message!.toUpperCase());
    } else {
      Fluttertoast.showToast(msg: "Please enter username");
    }
  }
}

class MajorCustomerAndSupplier {
  TextEditingController contDetail;
  TextEditingController relation;
  TextEditingController loc;
  TextEditingController name;

  MajorCustomerAndSupplier(
      {required this.name, required this.contDetail, required this.relation, required this.loc});

  @override
  String toString() {
    return '{"ContactDetails":"${contDetail.text.toString()}","relationShip":"${relation.text.toString()}","location":"${loc.text.toString()}","name":"${name.text.toString()}"}';
  }
}

class BankingDetails {
  TextEditingController bankName;
  TextEditingController accountType;
  TextEditingController accountNo;
  TextEditingController branch;
  TextEditingController nameHolder;

  BankingDetails(
      {required this.bankName,
      required this.accountType,
      required this.accountNo,
      required this.branch,
      required this.nameHolder});

  @override
  String toString() {
    return '{"bankName": "${bankName.text.toString()}", "accountType": "${accountType.text.toString()}", "accountNo": "${accountNo.text.toString()}", "branch": "${branch.text.toString()}", "nameHolder": "${nameHolder.text.toString()}"}';
  }
}

class CapitalFacility {
  TextEditingController sNo;
  TextEditingController nameOfBank;
  TextEditingController monthlyEMI;
  TextEditingController typeOfLoan;
  TextEditingController eMILeft;

  CapitalFacility(
      {required this.sNo,
      required this.nameOfBank,
      required this.monthlyEMI,
      required this.typeOfLoan,
      required this.eMILeft});

  @override
  String toString() {
    return '{"sNo": "${sNo.text.toString()}", "nameOfBank": "${nameOfBank.text.toString()}", "monthlyEMI": "${monthlyEMI.text.toString()}", "typeOfLoan": "${typeOfLoan.text}", "eMILeft": "${eMILeft.text.toString()}"}';
  }
}
