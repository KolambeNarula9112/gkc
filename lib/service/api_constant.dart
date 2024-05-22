import 'package:bank_form/util/shared_pref.dart';
import 'package:get_storage/get_storage.dart';

class APIConstants {
  // https://teknikoglobal.in/gks.appmantra.live/api
  static String devBaseUrl =
      'https://gks.teknikoglobal.com/'; //development Base Url
  static String prodBaseUrl =
      'http://3.7.8.237/index.php/'; //Production Base Url

  static String devUrlPath = 'api/';
  static String prodUrlPath = 'api/';

  static bool isDev = false; //is Development going on

  static bool isModeDevelopment() {
    return isDev;
  }

  static String getBaseUrl() {
    if (isModeDevelopment()) {
      return devBaseUrl + devUrlPath;
    } else {
      return prodBaseUrl + prodUrlPath;
    }
  }

  static Map<String, String>? defaultUserHeader() {
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'Authorization': 'Bearer ${GetStorage().read(SharePref.token)}'
    };
  }

  static Map<String, String>? multiPartUserHeader() {
    return {
      'Content-Type': 'multipart/form-data',
      'Authorization': 'Bearer ${GetStorage().read(SharePref.token)}',
    };
  }

  ///Auth*/
  static String login = "login";

  ///Customs List*/
  static String activeCustomerList = "active-customers-list";
  static String holdCustomerList = "hold-customers-list";
  static String historyCustomerList = "verified-customers-list";
  static String customerDetailsList = "customer_details";
  static String getloanTypes = "getloan_types";

  ///CMS*/
  static String cmsReport = "cms";

  ///Customer Update*/
  static String customerUpdate = "customer/update_report_tmp";
  static String customerLoanDetails = "get_report";
  static String customerLoanUploadDoc = "customer/upload_docs";
  static String updateStatusApi = "submit_report";
  static String getBankParameters = "get_bank_parameters";
  static String saveReportNew = "save_report_new";
}
