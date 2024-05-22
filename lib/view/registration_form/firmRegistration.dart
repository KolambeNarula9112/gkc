import 'dart:convert';
import 'dart:io';

import 'package:bank_form/models/customer_list/loan_detail_model.dart';
import 'package:bank_form/service/api_constant.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/registration_form/investmentMajorCustomerSupplierRefrences.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class FrimRegistration extends StatefulWidget {
  final userId;
  final userName;

  const FrimRegistration(
      {Key? key, required this.userId, required this.userName})
      : super(key: key);

  @override
  State<FrimRegistration> createState() => _FrimRegistrationState();
}

class _FrimRegistrationState extends State<FrimRegistration> {
  List<String> typeOfOfficeList = ['Owned', "Rented", 'Others'];
  var typeOfOffice = "Select Type of Office".obs;
  TextEditingController noOfYearInBusinessCtrl = TextEditingController();
  TextEditingController hospitalRegNoCtrl = TextEditingController();
  TextEditingController idNoCtrl = TextEditingController();
  TextEditingController barCouncilNoCtrl = TextEditingController();
  TextEditingController mcNoCtrl = TextEditingController();
  TextEditingController mcrNoCtrl = TextEditingController();
  TextEditingController caCsIcwaCtrl = TextEditingController();
  TextEditingController aadharCardCtrl = TextEditingController();
  TextEditingController panCtrl = TextEditingController();
  TextEditingController gstInCtrl = TextEditingController();

  TextEditingController natureOfBusinessCtrl = TextEditingController();
  TextEditingController BranchCtrl = TextEditingController();
  TextEditingController levelOfActivityCtrl = TextEditingController();

  TextEditingController businessStabilityCtnl = TextEditingController();
  TextEditingController marketValueCtnl = TextEditingController();

  var idcard = "No".obs;
  var attendence = "No".obs;
  var iselectricbill = "No".obs;
  var isrentagreement = "No".obs;
  var issalaryslip = "No".obs;
  var anyfrim = "No".obs;
  var shareholding = "No".obs;
  var aadharFront = File("").obs;
  var aadharBack = File("").obs;
  var pan = File("").obs;
  var other = File("").obs;
  List<Docs> documentList = [];
  var loanDetailData = <FirmRegistration>[].obs;
  var loanDetailDataReport = <ReportDetails>[].obs;
  var isAadharUpload = false.obs;
  var isPanUpload = false.obs;

  addDocumentList() {
    documentList.add(Docs("Aadhar Card Front", aadharFront));
    documentList.add(Docs("Aadhar Card Back", aadharBack));
    documentList.add(Docs("Pan", pan));
    documentList.add(Docs("Add More Images", other));
  }

  @override
  void initState() {
    getLoanDetails();
    addDocumentList();
    super.initState();
  }

  setData() {
    var customerData = loanDetailData[0];
    var reportDetails = loanDetailDataReport[0];
    noOfYearInBusinessCtrl.text = customerData.businessStabilityYears!;
    hospitalRegNoCtrl.text = customerData.hospitalRegNo!;
    idNoCtrl.text = customerData.idNo!;
    barCouncilNoCtrl.text = customerData.bcNo!;
    mcNoCtrl.text = customerData.mcNo!;
    mcrNoCtrl.text = customerData.mcrNo!;
    caCsIcwaCtrl.text = customerData.membershipNo!;
    aadharCardCtrl.text = customerData.aadharNo!;
    panCtrl.text = customerData.panNo!;
    gstInCtrl.text = customerData.gstinNo!;

    businessStabilityCtnl.text = reportDetails.businessStabilityCtnl!;
    marketValueCtnl.text = reportDetails.marketValueCtnl!;
    natureOfBusinessCtrl.text = reportDetails.natureOfBusinessCtrl!;
    BranchCtrl.text = reportDetails.branchCtrl!;
    levelOfActivityCtrl.text = reportDetails.levelOfActivityCtrl!;
    print('======================================' + customerData.toString());
    print(
        "Type of Description:==>${customerData.typeOfOffceDescription!.toString()}");

    if (customerData.typeOfOffceDescription!.toString() != null &&
        customerData.typeOfOffceDescription!.toString() != "") {
      typeOfOffice.value = customerData.typeOfOffceDescription!.toString();
    }
    if (customerData.isSeenIdCard.toString() == "No") {
      idcard.value = "No";
    } else {
      idcard.value = "Yes";
    }
    if (customerData.isSeenEmpAttendanceReg.toString() == "No") {
      attendence.value = "No";
    } else {
      attendence.value = "Yes";
    }
    if (customerData.isSeenElecBill.toString() == "No") {
      iselectricbill.value = "No";
    } else {
      iselectricbill.value = "Yes";
    }
    if (customerData.isSeenRentAgreement.toString() == "No") {
      isrentagreement.value = "No";
    } else {
      isrentagreement.value = "Yes";
    }
    if (customerData.isSeenSalarySlip.toString() == "No") {
      issalaryslip.value = "No";
    } else {
      issalaryslip.value = "Yes";
    }
    if (customerData.shareHoldinPattern.toString() == "No") {
      shareholding.value = "No";
    } else {
      shareholding.value = "Yes";
    }
    if (customerData.isApplicantsOtherFirm.toString() == "No") {
      anyfrim.value = "No";
    } else {
      anyfrim.value = "Yes";
    }
    //
    // attendence.value = customerData.isSeenEmpAttendanceReg!.toString();
    // iselectricbill.value = customerData.isSeenElecBill!.toString();
    // isrentagreement.value = customerData.isSeenRentAgreement!.toString();
    // issalaryslip.value = customerData.isSeenSalarySlip!.toString();
    // shareholding.value = customerData.shareHoldinPattern!.toString();
    // anyfrim.value = customerData.isApplicantsOtherFirm!.toString();
  }

  bool isLoading = false;

  final ApiController _apiController = ApiController();

  getLoanDetails() async {
    var res = await _apiController.customerLoanDetailsApi(
        id: widget.userId.toString());
    if (res.reportDetails!.isNotEmpty) {
      loanDetailData.value = res.firmRegistration!;
      loanDetailDataReport.value = res.reportDetails!;
      setData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            titleSpacing: 0.0,
            elevation: 0.0,
            title: Text("Frim Registration")),
        body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 12),
            //keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),
                CustomTextField.titleText(
                    title: "Firm Registered certificate/ GST No/ shop act"),
                SizedBox(height: 10),
                CustomFormField(controller: gstInCtrl, label: "GST IN"),
                CustomFormField(controller: panCtrl, label: "PAN"),
                SizedBox(height: 5),
                TextFormField(
                  controller: aadharCardCtrl,
                  decoration: InputDecoration(
                    labelText: "Aadhaar",
                    contentPadding:
                        EdgeInsets.only(left: 8, bottom: 8, top: 5.0),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 5),
                CustomFormField(
                    controller: caCsIcwaCtrl,
                    label: "CA/CS/ICWA Membership No:"),
                CustomFormField(
                  controller: mcrNoCtrl,
                  label: "Medical Council Registration No:",
                ),
                CustomFormField(
                  controller: mcNoCtrl,
                  label: "Mandi Council No:",
                ),
                CustomFormField(
                  controller: barCouncilNoCtrl,
                  label: "Bar Council No:",
                ),
                CustomFormField(
                  controller: idNoCtrl,
                  label: "ID No:",
                ),
                CustomFormField(
                    controller: hospitalRegNoCtrl,
                    label: "Hospital Registration No:"),

                radioButtonUI(title: 'Any other firm', groupValue: anyfrim),
                radioButtonUI(title: 'Share Holding', groupValue: shareholding),
                radioButtonUI(
                    title: 'Employee attendance register',
                    groupValue: attendence),
                radioButtonUI(
                    title: 'Electricity bill', groupValue: iselectricbill),
                radioButtonUI(
                    title: 'Rent agreement', groupValue: isrentagreement),
                radioButtonUI(title: 'Salary slip', groupValue: issalaryslip),
                radioButtonUI(title: 'ID card', groupValue: idcard),
                // radioButtonUI(
                // title: 'Employee attendance register', groupValue: employeeAttendence),
                // Row(
                //   children: [
                //     Expanded(
                //       child: Text('Employee attendance register'),
                //     ),
                //     Text('Yes'),
                //     Radio(
                //         value: "Yes",
                //         groupValue: employeeAttendence,
                //         onChanged: (var value) {
                //           setState(() {
                //             employeeAttendence = value.toString();
                //             print('click on $employeeAttendence');
                //           });
                //         }),
                //     SizedBox(width: 10),
                //     Text('No'),
                //     Radio(
                //         value: "No",
                //         groupValue: employeeAttendence,
                //         onChanged: (var value) {
                //           setState(() {
                //             employeeAttendence = value.toString();
                //             print('click on $employeeAttendence');
                //           });
                //         }),
                //   ],
                // ),
                // radioButtonUI(title: 'Electricity bill', groupValue: electricBill),
                // Row(
                //   children: [
                //     Expanded(
                //       child: Text('Electricity bill'),
                //     ),
                //     Text('Yes'),
                //     Radio(
                //         value: "Yes",
                //         groupValue: electricBill,
                //         onChanged: (var value) {
                //           setState(() {
                //             electricBill = value.toString();
                //             print('click on $electricBill');
                //           });
                //         }),
                //     SizedBox(width: 10),
                //     Text('No'),
                //     Radio(
                //         value: "No",
                //         groupValue: electricBill,
                //         onChanged: (var value) {
                //           setState(() {
                //             electricBill = value.toString();
                //             print('click on $electricBill');
                //           });
                //         }),
                //   ],
                // ),
                // radioButtonUI(title: 'Rent agreement', groupValue: rentAgreement),
                // Row(
                //   children: [
                //     Expanded(
                //       child: Text('Rent agreement'),
                //     ),
                //     Text('Yes'),
                //     Radio(
                //         value: "Yes",
                //         groupValue: rentAgreement,
                //         onChanged: (var value) {
                //           setState(() {
                //             rentAgreement = value.toString();
                //             print('click on $rentAgreement');
                //           });
                //         }),
                //     SizedBox(width: 10),
                //     Text('No'),
                //     Radio(
                //         value: "No",
                //         groupValue: rentAgreement,
                //         onChanged: (var value) {
                //           setState(() {
                //             rentAgreement = value.toString();
                //             print('click on $rentAgreement');
                //           });
                //         }),
                //   ],
                // ),
                // radioButtonUI(title: 'Salary slip', groupValue: salarySlip),
                // Row(
                //   children: [
                //     Expanded(
                //       child: Text('Salary slip'),
                //     ),
                //     Text('Yes'),
                //     Radio(
                //         value: "Yes",
                //         groupValue: salarySlip,
                //         onChanged: (var value) {
                //           setState(() {
                //             salarySlip = value.toString();
                //             print('click on $salarySlip');
                //           });
                //         }),
                //     SizedBox(width: 10),
                //     Text('No'),
                //     Radio(
                //         value: "No",
                //         groupValue: salarySlip,
                //         onChanged: (var value) {
                //           setState(() {
                //             salarySlip = value.toString();
                //             print('click on $salarySlip');
                //           });
                //         }),
                //   ],
                // ),
                // radioButtonUI(title: 'ID card', groupValue: idCard),
                // Row(
                //   children: [
                //     Expanded(child: Text('ID card')),
                //     Text('Yes'),
                //     Radio(
                //         value: "Yes",
                //         groupValue: idCard,
                //         onChanged: (var value) {
                //           setState(() {
                //             idCard = value.toString();
                //             print('click on $idCard');
                //           });
                //         }),
                //     SizedBox(width: 10),
                //     Text('No'),
                //     Radio(
                //         value: "No",
                //         groupValue: idCard,
                //         onChanged: (var value) {
                //           setState(() {
                //             idCard = value.toString();
                //             print('click on $idCard');
                //           });
                //         }),
                //   ],
                // ),
                CustomFormField(
                  controller: noOfYearInBusinessCtrl,
                  label: "No. of years in business",
                ),

                CustomFormField(
                  controller: natureOfBusinessCtrl,
                  label: "Nature of Business / Details of Business",
                ),

                CustomFormField(
                  controller: BranchCtrl,
                  label:
                      "Branch(Manufacturing unit/office/godown/retail outlet/showroom)",
                ),

                CustomFormField(
                  controller: levelOfActivityCtrl,
                  label: "Level of Activity & Stock along with Observations",
                ),

                Obx(() => Container(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xffE4E4E4),
                        ),
                        borderRadius: BorderRadius.circular(4)),
                    child: DropdownButton<String>(
                        isExpanded: true,
                        hint: Text(typeOfOffice.value.toString(),
                            style: TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.black)),
                        items: typeOfOfficeList.map((String value) {
                          return DropdownMenuItem<String>(
                              value: value, child: Text(value));
                        }).toList(),
                        underline: SizedBox(),
                        onChanged: (var value) {
                          setState(() {
                            typeOfOffice.value = value!.toString();
                          });
                        }))),

                CustomFormField(
                  controller: businessStabilityCtnl,
                  label: "Business Stability (No. of years in Business)",
                ),

                CustomFormField(
                  controller: marketValueCtnl,
                  label: "Market value",
                ),

                CustomTextField.titleText(title: "KYC Documents"),
                SizedBox(
                  // height: 360,
                  width: MediaQuery.of(context).size.width,
                  child: GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisExtent: 180,
                          crossAxisCount: 2,
                          crossAxisSpacing: 5.0),
                      itemCount: documentList.length,
                      itemBuilder: (context, index) {
                        var doc = documentList[index];
                        return Obx(() => GestureDetector(
                            onTap: () {
                              getImage(fileName: doc.docTitle);
                            },
                            child: Card(
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: (doc.doc.value.path.isNotEmpty)
                                  ? Container(
                                      padding: EdgeInsets.all(4),
                                      child: Image.file(
                                        doc.doc.value,
                                        width: double.infinity,
                                        fit: BoxFit.scaleDown,
                                      ))
                                  : Center(child: Text(doc.docTitle)),
                            )));
                      }),
                ),
                CustomTextField.btn(
                    context: context,
                    title: "Save & Next",
                    onClick: () {
                      registerDetails();
                    })
              ],
            )));
  }

  radioButtonUI({required String title, required RxString groupValue}) {
    return Obx(
      () => Row(
        children: [
          Expanded(child: Text(title)),
          Text('Yes'),
          Radio(
              value: "Yes",
              groupValue: groupValue.value,
              onChanged: (var value) {
                setState(() {
                  groupValue.value = value.toString();
                  print('click on $title and value is: $groupValue');
                });
              }),
          SizedBox(width: 10),
          Text('No'),
          Radio(
              value: "No",
              groupValue: groupValue.value,
              onChanged: (var value) {
                setState(() {
                  groupValue.value = value.toString();
                  print('click on $groupValue');
                });
              }),
        ],
      ),
    );
  }

  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition();
  }

  uploadDoc({required String type, required List<File> imageList}) async {
    var request = http.MultipartRequest(
        "POST",
        Uri.parse(
            APIConstants.getBaseUrl() + APIConstants.customerLoanUploadDoc));
    request.headers.addAll(APIConstants.multiPartUserHeader()!);
    request.fields["customer_id"] = widget.userId.toString();
    Position currentPosition = await determinePosition();
    switch (type) {
      case "Aadhar Card":
        request.fields["type"] = type.toString();
        request.fields["lat"] = currentPosition.latitude.toString();
        request.fields["lon"] = currentPosition.longitude.toString();
        request.files.add(http.MultipartFile.fromBytes(
            'image', imageList[0].readAsBytesSync(),
            filename: File(imageList[0].path).path.split("/").last));
        break;
      case "Pan":
        request.fields["type"] = type.toString();
        request.fields["lat"] = currentPosition.latitude.toString();
        request.fields["lon"] = currentPosition.longitude.toString();
        request.files.add(http.MultipartFile.fromBytes(
            'image', imageList[0].readAsBytesSync(),
            filename: File(imageList[0].path).path.split("/").last));
        break;
      case "other":
        request.fields["type"] = type.toString();
        request.fields["lat"] = currentPosition.latitude.toString();
        request.fields["lon"] = currentPosition.longitude.toString();
        request.files.add(http.MultipartFile.fromBytes(
            'image', imageList[0].readAsBytesSync(),
            filename: File(imageList[0].path).path.split("/").last));
        break;
    }
    try {
      debugPrint("Request Fields:==>${request.fields}");
      debugPrint("Request Files:==>${request.files.toString()}");
      debugPrint("Request header:==>${request.headers}");
      print(jsonEncode(request.toString()));
      http.Response? response;
      if (imageList.isNotEmpty) {
        if (type == "Aadhar Card" &&
            aadharFront.value != File("") &&
            aadharBack.value != File("")) {
          response = await http.Response.fromStream(await request.send());
        } else if (type == "Pan") {
          response = await http.Response.fromStream(await request.send());
        } else if (type == "other") {
          response = await http.Response.fromStream(await request.send());
        }
        if (response?.statusCode == 200) {
          setState(() {
            if (type == "Aadhar Card") {
              print('==========' + response!.body.toString());
              isAadharUpload.value = true;
            } else {
              isPanUpload.value = true;
            }
          });
          Fluttertoast.showToast(msg: "$type Uploaded Successfully");
          if (type == "other") {
            setState(() {
              documentList[documentList.length - 1].docTitle = "Image Added";
              other = File("").obs;
              documentList.add(Docs("Add More Images", other));
            });
          }
        } else {
          setState(() {
            if (type == "Aadhar Card") {
              isAadharUpload.value = false;
            } else {
              isPanUpload.value = false;
            }
          });
          Fluttertoast.showToast(msg: "$type Uploaded  Failed");
        }
      }
    } catch (exception) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Something went wrong!")));
      return "null";
    }
  }

  bool validate() {
    if (gstInCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter GST IN");
      return false;
    }
    if (panCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter PAN");
      return false;
    }
    if (aadharCardCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Aadhar");
      return false;
    }
    if (caCsIcwaCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter CA/CS/ICWA Membership No.");
      return false;
    }
    if (mcrNoCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Medical Council Registration No");
      return false;
    }
    if (mcNoCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Mandi Council No");
      return false;
    }
    if (barCouncilNoCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Bar Council No");
      return false;
    }
    if (idNoCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter ID No.");
      return false;
    }
    if (hospitalRegNoCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter Hospital Registration No");
      return false;
    }
    if (noOfYearInBusinessCtrl.text.isEmpty) {
      Fluttertoast.showToast(msg: "Enter No. Of Year of Business");
      return false;
    }
    if (typeOfOffice.isEmpty) {
      Fluttertoast.showToast(msg: "Select Type of Office");
      return false;
    }
    if (isAadharUpload.isFalse) {
      Fluttertoast.showToast(msg: "Please Upload Aadhar Card");
      return false;
    }
    if (isPanUpload.isFalse) {
      Fluttertoast.showToast(msg: "Please Upload Pan");
      return false;
    }
    return true;
  }

  final picker = ImagePicker();

  getImage({required String? fileName}) async {
    try {
      var kycFilePicker = await picker.getImage(
        source: ImageSource.gallery, /* imageQuality: 80*/
      );
      if (kycFilePicker != null) {
        print("Selected File:==>${kycFilePicker.path}");
        File compressedFile = File(kycFilePicker.path);
        // await FlutterNativeImage.compressImage(kycFilePicker.path, quality: 80, percentage: 80);
        setState(() {
          switch (fileName) {
            case "Aadhar Card Front":
              aadharFront.value = compressedFile;
              uploadDoc(type: "Aadhar Card", imageList: [aadharFront.value]);
              break;
            case "Aadhar Card Back":
              aadharBack.value = compressedFile;
              uploadDoc(type: "Aadhar Card", imageList: [aadharBack.value]);
              break;
            case "Pan":
              pan.value = compressedFile;
              uploadDoc(type: "Pan", imageList: [pan.value]);
              break;
            case "Add More Images":
              other.value = compressedFile;
              uploadDoc(type: "other", imageList: [other.value]);
              break;
            default:
              break;
          }
        });
      }
    } catch (e) {
      print("=+++++++++++++++++++++++++++?>" + e.toString());
    }
  }

  registerDetails() async {
    CustomProgressIndicator.progressBar(context);
    Map reqData = {
      "form_name": "form2",
      "customer_id": widget.userId.toString(),
      "is_applicants_other_firm": anyfrim.value,
      "share_holding_pattern": shareholding.value,
      "gstin_no": gstInCtrl.text.toString(),
      "pan_no": panCtrl.text.toString(),
      "aadhar_no": aadharCardCtrl.text.toString(),
      "membership_no": caCsIcwaCtrl.text.toString(),
      "mcr_no": mcrNoCtrl.text.toString(),
      "mc_no": mcNoCtrl.text.toString(),
      "bc_no": barCouncilNoCtrl.text.toString(),
      "id_no": idNoCtrl.text.toString(),
      "hospital_reg_no": hospitalRegNoCtrl.text.toString(),
      "is_seen_emp_attendance_reg": attendence.value,
      "is_seen_elec_bill": iselectricbill.value,
      "is_seen_rent_agreement": isrentagreement.value,
      "is_seen_salary_slip": issalaryslip.value,
      "is_seen_id_card": idcard.value,
      "business_stability_years": noOfYearInBusinessCtrl.text.toString(),
      "businessStabilityCtnl": businessStabilityCtnl.text.toString(),
      "marketValueCtnl": marketValueCtnl.text.toString(),
      "type_of_offce_description": typeOfOffice.toString(),
      "natureOfBusinessCtrl": natureOfBusinessCtrl.text.toString(),
      "BranchCtrl": BranchCtrl.text.toString(),
      "levelOfActivityCtrl": levelOfActivityCtrl.text.toString()
    };
    debugPrint("Registration Data:==>$reqData", wrapWidth: 1024);
    var res = await _apiController.registerShop(reqBody: reqData);
    if (res.status == true && res.message == "report updated successfully") {
      Navigator.pop(context);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => InvestmentAndReferences(
                  userId: widget.userId, userName: widget.userName)));
      Fluttertoast.showToast(msg: res.message!.toUpperCase());
    } else {
      Fluttertoast.showToast(msg: "Please enter username");
    }
  }
}

class Docs {
  String docTitle;
  var doc = File("path").obs;

  Docs(this.docTitle, this.doc);
}
