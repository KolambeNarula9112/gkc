// ignore_for_file: must_be_immutable

import 'package:bank_form/controller/customer_list_controller.dart';
import 'package:bank_form/models/customer_list/active_custom_list_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:bank_form/util/custom_ui.dart';
import 'package:bank_form/view/registration_form/userDetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActiveUserList extends StatefulWidget {
  CustomerData datum;
  String txt;

  ActiveUserList({Key? key, required this.datum, required this.txt})
      : super(key: key);

  @override
  State<ActiveUserList> createState() => _ActiveUserListState();
}

class _ActiveUserListState extends State<ActiveUserList> {
  List<UserStatus> userStatus = [];

  @override
  void initState() {
    addValue();
    super.initState();
  }

  addValue() {
    userStatus.add(UserStatus(title: "Completed", status: false.obs, id: 1));
    userStatus.add(UserStatus(title: "Hold", status: false.obs, id: 2));
    userStatus.add(UserStatus(title: "Cancel", status: false.obs, id: 3));
  }

  @override
  Widget build(BuildContext context) {
    print("Image url :==>${widget.datum.image!}");
    return SizedBox(
      child: Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///Image*/
                  Container(
                    height: MediaQuery.of(context).size.width * 0.25,
                    width: MediaQuery.of(context).size.width * 0.25,
                    margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      image: widget.datum.image! != ""
                          ? DecorationImage(
                              image: NetworkImage(widget.datum.image!),
                              fit: BoxFit.fill)
                          : DecorationImage(
                              image: AssetImage("assets/logo.png"),
                              fit: BoxFit.fill),
                    ),
                  ),

                  ///Details*/
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                      
                        if (widget.datum.los!.isNotEmpty) ...[
                          textView(title: "LOS No", text: widget.datum.los!),
                        
                        ],
                        textView(title: "Name", text: widget.datum.name!),
                        if (widget.datum.address!.isNotEmpty) ...[
                          textView(
                              title: "Address",
                              text:
                                  "${widget.datum.address!} ${widget.datum.city!} ${widget.datum.state!} ${widget.datum.pin!}"),
                        ],
                        if (widget.datum.contactNo1!.isNotEmpty) ...[
                          textView(
                              title: "Mobile", text: widget.datum.contactNo1!),
                        ],
                        if (widget.datum.contactNo2!.isNotEmpty) ...[
                          textView(
                              title: "Mobile 2",
                              text: widget.datum.contactNo2!),
                        ],
                        if (widget.datum.requestedLoanAmount
                            .toString()
                            .isNotEmpty) ...[
                          textView(
                              title: "Loan Amount",
                              text:
                                  widget.datum.requestedLoanAmount!.toString()),
                        ],
                        if (widget.datum.loanType!.isNotEmpty) ...[
                          textView(
                              title: "Loan Type", text: widget.datum.loanType!),
                        ],
                        if (widget.datum.bankName!.isNotEmpty) ...[
                          textView(
                              title: 'Bank name', text: widget.datum.bankName!),
                        ],
                        if (widget.txt != "History") ...[
                          textView(
                              title: 'Remark', text: widget.datum.remark1!),
                        ],
                        if (widget.txt == "History") ...[
                          textView(
                              title: 'Last Update',
                              text: widget.datum.lastUpdatedAt!),
                        ]
                      ],
                    ),
                  ),
                ],
              ),

              ///Buttons*/
              (widget.txt == "Active" || widget.txt == "Hold")
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: GestureDetector(
                              onTap: () {
                                updateStatusPopUp();
                              },
                              child: Container(
                                height: 30,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 0),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Text("Update Status"),
                                ),
                              )),
                        ),
                        Expanded(
                          child: GestureDetector(
                              onTap: () {
                                CustomUI.getCallOnNumber(
                                    widget.datum.contactNo1!);
                              },
                              child: Container(
                                height: 30,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 5),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Text("Call Now"),
                                ),
                              )),
                        ),
                        Expanded(
                          child: GestureDetector(
                              onTap: () {
                                print(
                                    "Customer Id:==>${widget.datum.id.toString()},${widget.datum.name!},${widget.datum.los!},${widget.datum.requestedLoanAmount.toString()}");
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => UserDetails(
                                        userId: widget.datum.id.toString(),
                                        userName: widget.datum.name!,
                                        loanNo:widget.datum.los!,
                                        loanAmount:widget.datum.requestedLoanAmount.toString()),
                                  ),
                                );
                              },
                              child: Container(
                                height: 30,
                                margin: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 5),
                                padding: EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Center(
                                  child: Text("Edit Form"),
                                ),
                              )),
                        ),
                      ],
                    )
                  : SizedBox(height: 5)
            ],
          )),
    );
  }

  Widget textView({required String title, required String text}) {
    return Padding(
        padding: EdgeInsets.only(right: 5),
        child: RichText(
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.start,
          maxLines: 2,
          text: TextSpan(
            text: "$title : ",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w700,
              fontSize: 14,
              letterSpacing: 0.5,
              fontFamily: "AbhayaLibre",
            ),
            children: [
              TextSpan(
                text: text,
                style: TextStyle(
                  // fontFamily: "AbhayaLibre",
                  color: Colors.black,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ));
  }

  var selectStatus = 0.obs;

  updateStatusPopUp() {
    return showModalBottomSheet(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        )),
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setStates) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.36,
              padding: EdgeInsets.only(top: 15, left: 20, right: 20),
              child: Column(
                children: [
                  Text(
                    "Update Status for ${widget.datum.name!}",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  ...userStatus.asMap().entries.map((e) => Obx(
                        () => GestureDetector(
                          onTap: () {
                            selectStatus.value = e.value.id;
                            print("Id:==>${selectStatus.value}");
                          },
                          child: Container(
                              margin: EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                children: [
                                  Image.asset(
                                    (selectStatus.value == e.value.id)
                                        ? "assets/selected.png"
                                        : "assets/un_selected.png",
                                    height: 20,
                                    width: 20,
                                  ),
                                  SizedBox(width: 10),
                                  Text(e.value.title),
                                ],
                              )),
                        ),
                      )),
                  GestureDetector(
                      onTap: () {
                        updateStatusApi(
                            customerId: widget.datum.id.toString(),
                            status: selectStatus.value.toString());
                      },
                      child: Container(
                        width: 150,
                        margin: EdgeInsets.symmetric(vertical: 10),
                        padding: EdgeInsets.symmetric(vertical: 15),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Update Status",
                            style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15,
                                color: Colors.white),
                          ),
                        ),
                      ))
                ],
              ),
            );
          });
        });
  }

  updateStatusApi({required String customerId, required String status}) async {
    var res = await ApiController().updateCustomerStatus(
        customerId: customerId, status: status.toString());
    if (res.message == "report submit successfully!") {
      Get.put(CustomerListController()).recall();
      Navigator.pop(context);
    }
  }
}

class UserStatus {
  String title;
  int id;
  var status = false.obs;

  UserStatus({
    required this.title,
    required this.id,
    required this.status,
  });
}
