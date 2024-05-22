import 'package:bank_form/models/customer_list/customer_details_model.dart';
import 'package:bank_form/service/api_controller.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class UserProfileWidget extends StatefulWidget {
  String userId;
  UserProfileWidget({Key? key, required this.userId}) : super(key: key);

  @override
  State<UserProfileWidget> createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  final ApiController _apiController = ApiController();
  CustomerDetailsModel? customerDetailsModel;
  bool isLoading = true;

  callApiForDetails() async {
    var res = await _apiController.customerDetailsApi(id: widget.userId.toString());
    if (res.customer!.id.toString().isNotEmpty) {
      setState(() {
        customerDetailsModel = res;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  initState() {
    callApiForDetails();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading == false
          ? SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(top: 50, left: 8, right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                        radius: 60,
                        backgroundImage: NetworkImage(customerDetailsModel!.customer!.image!)),
                    Text(customerDetailsModel!.customer!.name!),
                    Text(DateFormat('dd/MM/yyyy')
                        .format(customerDetailsModel!.customer!.dob!)
                        .toString()),
                    Text(customerDetailsModel!.customer!.contactNo1.toString()),
                    Text(customerDetailsModel!.customer!.city.toString()),
                    Text(customerDetailsModel!.customer!.state.toString()),
                    Text(customerDetailsModel!.customer!.pin.toString()),
                  ],
                ),
              ))
          : SizedBox(child: Center(child: CircularProgressIndicator())),
    );
  }
}
