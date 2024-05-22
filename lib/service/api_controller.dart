// ignore_for_file: unused_field

import 'package:bank_form/models/cms/cmsModel.dart';
import 'package:bank_form/models/customer_list/customer_details_model.dart';
import 'package:bank_form/service/api_constant.dart';
import 'package:bank_form/service/api_service.dart';

import '../models/customer_list/active_custom_list_model.dart';
import '../models/customer_list/getLoanTypesModel.dart';
import '../models/customer_list/loan_detail_model.dart';
import '../models/customer_list/status_model.dart';
import '../models/loginModel.dart';

class ApiController {
  final ApiService _apiService = ApiService();

  Future<LoginModel> login(
      {required String email, required String password}) async {
    Map reqBody = {"email": email.toString(), "password": password.toString()};
    var res = await _apiService.post(
      APIConstants.login,
      reqBody,
    );
    print("hsdhcbjhb$res");

    return LoginModel.fromJson(res);
  }

  Future<CustomerStatusModel> activeCustomerApi() async {
    var res = await _apiService.get(APIConstants.activeCustomerList);
    return CustomerStatusModel.fromJson(res);
  }

  Future<GetLoanTypesModel> getloanTypesApi() async {
    var res = await _apiService.get(APIConstants.getloanTypes);
    return GetLoanTypesModel.fromJson(res);
  }

  Future<CustomerStatusModel> holdCustomerApi() async {
    var res = await _apiService.get(APIConstants.holdCustomerList);
    return CustomerStatusModel.fromJson(res);
  }

  Future<CustomerStatusModel> verifiedCustomerApi() async {
    var res = await _apiService.get(APIConstants.historyCustomerList);
    return CustomerStatusModel.fromJson(res);
  }

  Future<CustomerDetailsModel> customerDetailsApi({required String id}) async {
    Map reqBody = {"customer_id": id.toString()};
    var res = await _apiService.post(APIConstants.customerDetailsList, reqBody);
    return CustomerDetailsModel.fromJson(res);
  }

  Future<LoanDetailModel> customerLoanDetailsApi({required String id}) async {
    Map reqBody = {"customer_id": id.toString()};
    var res = await _apiService.post(APIConstants.customerLoanDetails, reqBody);
    return LoanDetailModel.fromJson(res);
  }

  Future<BankParametersAll> customerBankDetailsApi({required String id}) async {
    Map reqBody = {"bank_id": id.toString()};
    // Map reqBody = {"bank_id": "137/"};
    var res = await _apiService.post(APIConstants.getBankParameters, reqBody);
    print("RES: $res $id");
    return BankParametersAll.fromJson(res);
  }

  Future<UpdateCustomerStatus> registerShop({required Map reqBody}) async {
    var res = await _apiService.post(APIConstants.customerUpdate, reqBody);
    print("Registration response :==>$res");
    return UpdateCustomerStatus.fromJson(res);
  }

  Future<dynamic> reportSave({required Map reqBody}) async {
    var res = await _apiService.post(APIConstants.saveReportNew, reqBody);
    print("Registration response :==>$res");
    return res;
  }

  Future<CmsModel> getCms({required Map reqBody}) async {
    var res = await _apiService.post(APIConstants.cmsReport, reqBody);
    return CmsModel.fromJson(res);
  }

  Future<UpdateCustomerStatus> updateCustomerStatus({
    required String customerId,
    required String status,
  }) async {
    Map reqBody = {
      "customer_id": customerId.toString(),
      "status": status.toString()
    };
    var res = await _apiService.post(APIConstants.updateStatusApi, reqBody);
    return UpdateCustomerStatus.fromJson(res);
  }
}
