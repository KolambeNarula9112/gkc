import 'dart:convert';
import 'dart:io';

import 'package:bank_form/controller/loan_details_controller.dart';
import 'package:bank_form/models/assets_model.dart';
import 'package:bank_form/models/customer_list/loan_detail_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/customTextField.dart';
import 'package:bank_form/util/custom_progress_indicator.dart';
import 'package:bank_form/view/registration_form/firmRegistration.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../../controller/ListController.dart';
import '../../models/customer_list/getLoanTypesModel.dart';
import '../../service/api_constant.dart';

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
  var aadharFront = File("").obs;
  var aadharBack = File("").obs;
  var pan = File("").obs;
  var other = File("").obs;
  var isAadharUpload = false.obs;
  var isPanUpload = false.obs;
  List<Docs> documentList = [];

  addDocumentList() {
    documentList.add(Docs("Aadhar Card Front", aadharFront));
    documentList.add(Docs("Aadhar Card Back", aadharBack));
    documentList.add(Docs("Pan", pan));
    documentList.add(Docs("Add More Images", other));
  }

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
    addDocumentList();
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

  Future<void> showPickerDialog(BuildContext context,
      {required String? fileName}) async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Gallery'),
                onTap: () {
                  getImage(context,
                      source: ImageSource.gallery, fileName: fileName);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Camera'),
                onTap: () {
                  getImage(context,
                      source: ImageSource.camera, fileName: fileName);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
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
                                // getImage(fileName: doc.docTitle);
                                showPickerDialog(context,
                                    fileName: doc.docTitle);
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

  final picker = ImagePicker();

// getImage({required String? fileName}) async {
//     try {
//       var kycFilePicker = await picker.getImage(
//         source: ImageSource.gallery, /* imageQuality: 80*/
//       );
//       if (kycFilePicker != null) {
//         print("Selected File:==>${kycFilePicker.path}");
//         File compressedFile = File(kycFilePicker.path);
//         // await FlutterNativeImage.compressImage(kycFilePicker.path, quality: 80, percentage: 80);
//         setState(() {
//           switch (fileName) {
//             case "Aadhar Card Front":
//               aadharFront.value = compressedFile;
//               uploadDoc(type: "Aadhar Card", imageList: [aadharFront.value]);
//               break;
//             case "Aadhar Card Back":
//               aadharBack.value = compressedFile;
//               uploadDoc(type: "Aadhar Card", imageList: [aadharBack.value]);
//               break;
//             case "Pan":
//               pan.value = compressedFile;
//               uploadDoc(type: "Pan", imageList: [pan.value]);
//               break;
//             case "Add More Images":
//               other.value = compressedFile;
//               uploadDoc(type: "other", imageList: [other.value]);
//               break;
//             default:
//               break;
//           }
//         });
//       }
//     } catch (e) {
//       print("=+++++++++++++++++++++++++++?>" + e.toString());
//     }
//   }
  Future<void> getImage(BuildContext context,
      {required ImageSource source, required String? fileName}) async {
    try {
      final pickedFile = await picker.pickImage (source: source);
      if (pickedFile != null) {
        print("Selected File:==>${pickedFile.path}");
        File compressedFile = File(pickedFile.path);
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
      print("Error picking image: $e");
    }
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
