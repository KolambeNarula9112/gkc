// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:bank_form/controller/loan_details_controller.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/registration_form/othersDetails.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../models/customer_list/loan_detail_model.dart';

class FinanceDetails extends StatefulWidget {
  final String userName;
  final String userId;

  FinanceDetails({Key? key, required this.userName, required this.userId}) : super(key: key);

  @override
  State<FinanceDetails> createState() => _FinanceDetailsState();
}

class _FinanceDetailsState extends State<FinanceDetails> {
  TextEditingController yearlyTurnOverCtrl = TextEditingController();
  TextEditingController totalTurnOverCtrl = TextEditingController();
  TextEditingController currentlyTurnOverCtrl = TextEditingController();
  TextEditingController avgMonthlyTurnOverCtrl = TextEditingController();
  TextEditingController conveyanceExpensesCtrl = TextEditingController();
  TextEditingController monthlyInsurancePremiumCtrl = TextEditingController();
  TextEditingController yearlyProfitInPercentageCtrl = TextEditingController();
  TextEditingController debtorsCollectionPeriodCtrl = TextEditingController();
  TextEditingController creditorsPaymentsPeriodCtrl = TextEditingController();
  TextEditingController currentDebtorsOutStandingCtrl = TextEditingController();
  TextEditingController currentCreditorsOutStandingCtrl = TextEditingController();
  TextEditingController salesDoneOnCreditCashCtrl = TextEditingController();
  TextEditingController monthlyExpansesCtrl = TextEditingController();
  TextEditingController netMarginsCtrl = TextEditingController();
  TextEditingController gstPercentageApplicableCtrl = TextEditingController();
  TextEditingController latestQuarterGstReturnPaidDetailsCtrl = TextEditingController();
  TextEditingController avgLevelOfStockCtrl = TextEditingController();
  TextEditingController noOfStaffCtrl = TextEditingController();
  TextEditingController actualStaffSeenDuringPDCtrl = TextEditingController();
  TextEditingController anyOtherSourceOfIncomeCtrl = TextEditingController();

  TextEditingController networtDetailsAssetsOwnedCtrl = TextEditingController();
  TextEditingController salesCntl = TextEditingController();
  TextEditingController receiptsCntl = TextEditingController();
  TextEditingController totalMonthlyRevenueCntl = TextEditingController();
  TextEditingController PurchasesCntl = TextEditingController();
  TextEditingController RentCntl = TextEditingController();
  TextEditingController employeesSalaryCntl = TextEditingController();
  TextEditingController utilityExpensesCntl = TextEditingController();
  TextEditingController conveyancePetrolCntl = TextEditingController();
  TextEditingController otherExpensesCntl = TextEditingController();
  TextEditingController totalMonthlyExpensesCntl = TextEditingController();
  TextEditingController finalExpensesCntl = TextEditingController();
  double sumReveue = 0;
  double sumExpenditure = 0;
  double finalRevanue = 0;
  bool isLoading = false;

  LoanDetailController? loanDetailController;

  @override
  void initState() {
    getLoanDetails();
    super.initState();
  }

  setData() {
    var customerData = loanDetailData[0];
    var reportDetails = loanDetailDataReport[0];
    yearlyTurnOverCtrl.text = customerData.yearlyTurnover!;
    totalTurnOverCtrl.text = customerData.fyTurnover!;
    currentlyTurnOverCtrl.text = customerData.currentTurnover!;
    avgMonthlyTurnOverCtrl.text = customerData.avgMonthlyPurchase!;
    conveyanceExpensesCtrl.text = customerData.conveyanceExpenses!;
    monthlyInsurancePremiumCtrl.text = customerData.monthlyInsurancePremium!;
    yearlyProfitInPercentageCtrl.text = customerData.yearlyProfit!;
    debtorsCollectionPeriodCtrl.text = customerData.debtorsCollectionPeriod!;
    creditorsPaymentsPeriodCtrl.text = customerData.creaditorsPaymentsPeriod!;
    currentDebtorsOutStandingCtrl.text = customerData.currentDebtorsOutstanding!;
    currentCreditorsOutStandingCtrl.text = customerData.currentCreditorsOutstandigng!;
    salesDoneOnCreditCashCtrl.text = customerData.salesDone!;
    monthlyExpansesCtrl.text = customerData.monthlyExpenses!;
    netMarginsCtrl.text = customerData.netMargins!;
    gstPercentageApplicableCtrl.text = customerData.gstPercentag!;
    latestQuarterGstReturnPaidDetailsCtrl.text = customerData.latestGstReturn!;
    avgLevelOfStockCtrl.text = customerData.avgMonthlyPurchase!;
    noOfStaffCtrl.text = customerData.noOfStaff!;
    actualStaffSeenDuringPDCtrl.text = customerData.actualStaffSeen!;
    anyOtherSourceOfIncomeCtrl.text = customerData.otherSourceOfIncome!;

    networtDetailsAssetsOwnedCtrl.text = reportDetails.networtDetailsAssetsOwnedCtrl!;
    salesCntl.text = reportDetails.salesCntl!;
    receiptsCntl.text = reportDetails.receiptsCntl!;
    totalMonthlyRevenueCntl.text = reportDetails.totalMonthlyRevenueCntl!;
    PurchasesCntl.text = reportDetails.purchasesCntl!;
    RentCntl.text = reportDetails.rentCntl!;
    employeesSalaryCntl.text = reportDetails.employeesSalaryCntl!;
    utilityExpensesCntl.text = reportDetails.utilityExpensesCntl!;
    conveyancePetrolCntl.text = reportDetails.conveyancePetrolCntl!;
    otherExpensesCntl.text = reportDetails.otherExpensesCntl!;
    totalMonthlyExpensesCntl.text = reportDetails.totalMonthlyExpensesCntl!;
    finalExpensesCntl.text = reportDetails.finalExpensesCntl!;
  }

  var loanDetailData = <FinancialDetails>[].obs;
  var loanDetailDataReport = <ReportDetails>[].obs;
  final ApiController _apiController = ApiController();
  getLoanDetails() async {
    var res = await _apiController.customerLoanDetailsApi(id: widget.userId.toString());
    if (res.reportDetails!.isNotEmpty) {
      loanDetailData.value = res.financialDetails!;
      loanDetailDataReport.value = res.reportDetails!;
      setData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(titleSpacing: 0.0, elevation: 0.0, title: Text("Financial Details")),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              // CustomTextField.titleText(title: "Financial Details"),
              CustomFormField(
                controller: yearlyTurnOverCtrl,
                label: "Yearly Turnover (Actual Vs declared)",
              ),
              // CustomTextField.numericalTextField(
              //   title:
              //   controller: yearlyTurnOverCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.yearlyTurnover!.isNotEmpty
              //       ? fanDetails.yearlyTurnover!.toString()
              //       : "Yearly Turnover (Actual Vs declared)",
              // ),
              // CustomTextField.numericalTextField(
              //   title: 'Total Turnover',
              //   controller: totalTurnOverCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.fyTurnover!.isNotEmpty
              //       ? fanDetails.fyTurnover!
              //       : 'Total Turnover',
              // ),
              CustomFormField(
                controller: totalTurnOverCtrl,
                label: 'Total Turnover',
              ),
              CustomFormField(
                controller: currentlyTurnOverCtrl,
                label: 'Currently turnover (Till Now)',
              ),
              // CustomTextField.numericalTextField(
              //   title:
              //   controller: currentlyTurnOverCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.currentTurnover!.isNotEmpty
              //       ? fanDetails.currentTurnover!
              //       : 'Currently turnover (Till Now)',
              // ),
              CustomFormField(
                controller: avgMonthlyTurnOverCtrl,
                label: 'Average monthly purchase (raw/required material)',
              ),

              // CustomTextField.numericalTextField(
              //   title: 'Average monthly purchase (raw/required material)',
              //   controller: avgMonthlyTurnOverCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.avgMonthlyPurchase!.isNotEmpty
              //       ? fanDetails.avgMonthlyPurchase!
              //       : 'Average monthly purchase (raw/required material)',
              // ),
              CustomFormField(
                controller: conveyanceExpensesCtrl,
                label: 'Conveyance expenses',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Conveyance expenses',
              //   controller: conveyanceExpensesCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.conveyanceExpenses!.isNotEmpty
              //       ? fanDetails.conveyanceExpenses!
              //       : 'Conveyance expenses',
              // ),
              CustomFormField(
                controller: monthlyInsurancePremiumCtrl,
                label: 'Monthly insurance premium',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Monthly insurance premium',
              //   controller: monthlyInsurancePremiumCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.monthlyInsurancePremium!.isNotEmpty
              //       ? fanDetails.monthlyInsurancePremium!
              //       : 'Monthly insurance premium',
              // ),
              CustomFormField(
                controller: yearlyProfitInPercentageCtrl,
                label: 'Yearly Profit (in percentage)',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Yearly Profit (in percentage)',
              //   controller: yearlyProfitInPercentageCtrl,
              //   maxLength: 2,
              //   hint: fanDetails.yearlyProfit!.isNotEmpty
              //       ? fanDetails.yearlyProfit!
              //       : 'Yearly Profit (in percentage)',
              // ),
              CustomFormField(
                controller: debtorsCollectionPeriodCtrl,
                label: 'Debtors collection period',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Debtors collection period',
              //   controller: debtorsCollectionPeriodCtrl,
              //   maxLength: 10,
              //   hint: 'Debtors collection period',
              // ),
              CustomFormField(
                controller: creditorsPaymentsPeriodCtrl,
                label: 'Creditors payments period',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Creditors payments period',
              //   hint: 'Creditors payments period',
              //   controller: creditorsPaymentsPeriodCtrl,
              //   maxLength: 10,
              // ),
              CustomFormField(
                controller: currentDebtorsOutStandingCtrl,
                label: 'Current debtors Outstanding',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Current debtors Outstanding',
              //   controller: currentDebtorsOutStandingCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.currentDebtorsOutstanding!.isNotEmpty
              //       ? fanDetails.currentDebtorsOutstanding!
              //       : 'Current debtors Outstanding',
              // ),
              CustomFormField(
                controller: currentCreditorsOutStandingCtrl,
                label: 'Current Creditors Outstanding',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Current Creditors Outstanding',
              //   controller: currentCreditorsOutStandingCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.currentCreditorsOutstandigng!.isNotEmpty
              //       ? fanDetails.currentCreditorsOutstandigng!
              //       : 'Current debtors Outstanding',
              // ),
              CustomFormField(
                controller: salesDoneOnCreditCashCtrl,
                label: 'How many sales done on credit/cash',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'How many sales done on credit/cash',
              //   controller: salesDoneOnCreditCashCtrl,
              //   hint: 'How many sales done on credit/cash',
              //   maxLength: 5,
              // ),
              CustomFormField(
                controller: monthlyExpansesCtrl,
                label: 'Monthly expenses',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Monthly expenses',
              //   controller: monthlyExpansesCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.monthlyExpenses!.isNotEmpty
              //       ? fanDetails.monthlyExpenses!
              //       : 'Monthly expenses',
              // ),
              CustomFormField(
                controller: netMarginsCtrl,
                label: 'Net Margins',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'GST % applicable',
              //   controller: gstPercentageApplicableCtrl,
              //   maxLength: 3,
              //   hint: fanDetails.gstPercentag!.isNotEmpty
              //       ? fanDetails.gstPercentag!
              //       : 'GST % applicable',
              // ),
              CustomFormField(
                controller: gstPercentageApplicableCtrl,
                label: 'GST % applicable',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Latest Quarter GST return paid details',
              //   controller: latestQuarterGstReturnPaidDetailsCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.latestGstReturn!.isNotEmpty
              //       ? fanDetails.latestGstReturn!
              //       : 'Latest Quarter GST return paid details',
              // ),
              CustomFormField(
                controller: latestQuarterGstReturnPaidDetailsCtrl,
                label: 'Latest Quarter GST return paid details',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Average level of stock was seen at the time of visit',
              //   controller: avgLevelOfStockCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.levelOfStockSeen!.isNotEmpty
              //       ? fanDetails.levelOfStockSeen!
              //       : 'Average level of stock was seen at the time of visit',
              // ),
              CustomFormField(
                controller: avgLevelOfStockCtrl,
                label: 'Value Of Stock Seen',
                keyboardType: TextInputType.text,
                // inputFormatters: [
                //   LengthLimitingTextInputFormatter(10),
                //   FilteringTextInputFormatter.digitsOnly,
                // ],
              ),
              // CustomTextField.numericalTextField(
              //   title: 'No. of staff',
              //   controller: noOfStaffCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.noOfStaff!.isNotEmpty ? fanDetails.noOfStaff! : 'No. of staff',
              // ),
              CustomFormField(
                controller: noOfStaffCtrl,
                label: 'No. of staff',
              ),
              // CustomTextField.numericalTextField(
              //   title: 'Actual staff seen during PD',
              //   controller: actualStaffSeenDuringPDCtrl,
              //   maxLength: 10,
              //   hint: fanDetails.actualStaffSeen!.isNotEmpty
              //       ? fanDetails.actualStaffSeen!
              //       : 'Actual staff seen during PD',
              // ),
              CustomFormField(
                controller: actualStaffSeenDuringPDCtrl,
                label: 'Actual staff seen during PD',
              ),
              CustomTextField.titleText(title: "Any Other Source of Income"),
              SizedBox(height: 5),
              // CustomTextField.textArea(
              //   title: "Any Other Source of Income",
              //   controller: anyOtherSourceOfIncomeCtrl,
              //   maxLine: 5,
              //   hint: fanDetails.otherSourceOfIncome!.isNotEmpty
              //       ? fanDetails.otherSourceOfIncome!
              //       : "Any Other Source of Income",
              // ),
              CustomFormField(
                controller: anyOtherSourceOfIncomeCtrl,
                label: "Any Other Source of Income",
              ),

              CustomFormField(
                controller: networtDetailsAssetsOwnedCtrl,
                label: "Net wort details /Assets owned",
              ),

              CustomTextField.titleText(title: "Business Income Computation"),

              CustomTextField.titleText(title: "Revenue"),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: salesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(salesCntl.text);
                    double? num2 = double.tryParse(receiptsCntl.text);
                    sumReveue = (num1 ?? 0) + (num2 ?? 0);
                    totalMonthlyRevenueCntl.text = sumReveue.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Sales",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: receiptsCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(salesCntl.text);
                    double? num2 = double.tryParse(receiptsCntl.text);
                    sumReveue = (num1 ?? 0) + (num2 ?? 0);
                    totalMonthlyRevenueCntl.text = sumReveue.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Receipts",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  readOnly: true,
                  controller: totalMonthlyRevenueCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Total Monthly Revenue",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              CustomTextField.titleText(title: "Expenditure"),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: PurchasesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Purchases",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: RentCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Rent",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: employeesSalaryCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Employees salary",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: utilityExpensesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Utility Expenses (Electricity/Gas)",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: conveyancePetrolCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Conveyance/Petrol",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  controller: otherExpensesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num1 = double.tryParse(PurchasesCntl.text);
                    double? num2 = double.tryParse(RentCntl.text);
                    double? num3 = double.tryParse(employeesSalaryCntl.text);
                    double? num4 = double.tryParse(utilityExpensesCntl.text);
                    double? num5 = double.tryParse(conveyancePetrolCntl.text);
                    double? num6 = double.tryParse(otherExpensesCntl.text);
                    sumExpenditure = (num1 ?? 0) +
                        (num2 ?? 0) +
                        (num3 ?? 0) +
                        (num4 ?? 0) +
                        (num5 ?? 0) +
                        (num6 ?? 0);
                    totalMonthlyExpensesCntl.text = sumExpenditure.toString();

                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Other expenses",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  readOnly: true,
                  controller: totalMonthlyExpensesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  onChanged: (String value) {
                    double? num111 = double.tryParse(totalMonthlyRevenueCntl.text);
                    double? num211 = double.tryParse(totalMonthlyExpensesCntl.text);
                    finalRevanue = (num111 ?? 0) - (num211 ?? 0);
                    finalExpensesCntl.text = finalRevanue.toString();
                  },
                  decoration: InputDecoration(
                    labelText: "Total Monthly Expenses ",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                child: TextFormField(
                  readOnly: true,
                  controller: finalExpensesCntl,
                  keyboardType: TextInputType.number,
                  maxLines: 1,
                  decoration: InputDecoration(
                    labelText: "Total Profit ",
                    contentPadding: EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),

              CustomTextField.btn(
                  context: context,
                  title: "Save & Next",
                  onClick: () {
                    registerDetails();
                  })
            ],
          ),
        )

        // isLoading ==
        //
        //
        // false
        //     ? SingleChildScrollView(
        //         padding: EdgeInsets.symmetric(horizontal: 12),
        //         child: Column(
        //           crossAxisAlignment: CrossAxisAlignment.start,
        //           children: [
        //             SizedBox(height: 10),
        //             // CustomTextField.titleText(title: "Financial Details"),
        //             CustomTextField.numericalTextField(
        //               title: "Yearly Turnover (Actual Vs declared",
        //               controller: yearlyTurnOverCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Total Turnover',
        //               controller: totalTurnOverCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //                 title: 'Currently turnover (Till Now)',
        //                 controller: currentlyTurnOverCtrl,
        //                 maxLength: 10),
        //             CustomTextField.numericalTextField(
        //               title: 'Average monthly purchase (raw/required material)',
        //               controller: avgMonthlyTurnOverCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Conveyance expenses',
        //               controller: conveyanceExpensesCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Monthly insurance premium',
        //               controller: monthlyInsurancePremiumCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Yearly Profit (in percentage)',
        //               controller: yearlyProfitInPercentageCtrl,
        //               maxLength: 2,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Debtors collection period',
        //               controller: debtorsCollectionPeriodCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Creditors payments period',
        //               controller: creditorsPaymentsPeriodCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Current debtors Outstanding',
        //               controller: currentDebtorsOutStandingCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Current Creditors Outstanding',
        //               controller: currentCreditorsOutStandingCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'How many sales done on credit/cash',
        //               controller: salesDoneOnCreditCashCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Monthly expenses',
        //               controller: monthlyExpansesCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Net Margins',
        //               controller: netMarginsCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'GST % applicable',
        //               controller: gstPercentageApplicableCtrl,
        //               maxLength: 3,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Latest Quarter GST return paid details',
        //               controller: latestQuarterGstReturnPaidDetailsCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Average level of stock was seen at the time of visit',
        //               controller: avgLevelOfStockCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'No. of staff',
        //               controller: noOfStaffCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.numericalTextField(
        //               title: 'Actual staff seen during PD',
        //               controller: actualStaffSeenDuringPDCtrl,
        //               maxLength: 10,
        //             ),
        //             CustomTextField.titleText(title: "Any Other Source of Income"),
        //             CustomTextField.textArea(
        //                 title: "Any Other Source of Income",
        //                 controller: anyOtherSourceOfIncomeCtrl,
        //                 maxLine: 5),
        //             CustomTextField.btn(
        //                 context: context,
        //                 title: "Save & Next",
        //                 onClick: () {
        //                   registerDetails();
        //                 }),
        //           ],
        //         ),
        //       )
        //     : SizedBox(child: Center(child: CustomProgressIndicator.cardProgressIndicator()))

        );
  }

  registerDetails() async {
    CustomProgressIndicator.progressBar(context);
    Map reqData = {
      "customer_id": widget.userId.toString(),
      "form_name": "form4",
      "yearly_turnover": yearlyTurnOverCtrl.text.toString(),
      "fy_turnover": totalTurnOverCtrl.text.toString(),
      "current_turnover": currentlyTurnOverCtrl.text.toString(),
      "avg_monthly_purchase": avgMonthlyTurnOverCtrl.text.toString(),
      "conveyance_expenses": conveyanceExpensesCtrl.text.toString(),
      "monthly_insurance_premium": monthlyInsurancePremiumCtrl.text.toString(),
      "yearly_profit": yearlyProfitInPercentageCtrl.text.toString(),
      "debtors_collection_period": debtorsCollectionPeriodCtrl.text.toString(),
      "creaditors_payments_period": creditorsPaymentsPeriodCtrl.text.toString(),
      "current_debtors_outstanding": currentDebtorsOutStandingCtrl.text.toString(),
      "current_creditors_outstandigng": currentCreditorsOutStandingCtrl.text.toString(),
      "sales_done": salesDoneOnCreditCashCtrl.text.toString(),
      "monthly_expenses": monthlyExpansesCtrl.text.toString(),
      "net_margins": netMarginsCtrl.text.toString(),
      "gst_percentag": gstPercentageApplicableCtrl.text.toString(),
      "latest_gst_return": latestQuarterGstReturnPaidDetailsCtrl.text.toString(),
      "level_of_stock_seen": avgLevelOfStockCtrl.text.toString(),
      "no_of_staff": noOfStaffCtrl.text.toString(),
      "actual_staff_seen": actualStaffSeenDuringPDCtrl.text.toString(),
      "other_source_of_income": anyOtherSourceOfIncomeCtrl.text.toString(),
      "networtDetailsAssetsOwnedCtrl": networtDetailsAssetsOwnedCtrl.text.toString(),
      "salesCntl": salesCntl.text.toString(),
      "receiptsCntl": receiptsCntl.text.toString(),
      "totalMonthlyRevenueCntl": totalMonthlyRevenueCntl.text.toString(),
      "PurchasesCntl": PurchasesCntl.text.toString(),
      "RentCntl": RentCntl.text.toString(),
      "employeesSalaryCntl": employeesSalaryCntl.text.toString(),
      "utilityExpensesCntl": utilityExpensesCntl.text.toString(),
      "conveyancePetrolCntl": conveyancePetrolCntl.text.toString(),
      "otherExpensesCntl": otherExpensesCntl.text.toString(),
      "totalMonthlyExpensesCntl": totalMonthlyExpensesCntl.text.toString(),
      "finalExpensesCntl": finalExpensesCntl.text.toString(),
    };
    var res = await _apiController.registerShop(reqBody: reqData);
    if (res.status == true && res.message == "report updated successfully") {
      Navigator.pop(context);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => OtherDetailsView(userId: widget.userId, userName: widget.userName)));
      Fluttertoast.showToast(msg: res.message!.toUpperCase());
    } else {
      Fluttertoast.showToast(msg: "Please enter username");
    }
  }
}
