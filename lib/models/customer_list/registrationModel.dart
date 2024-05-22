class SuccessModel {
  String? message;
  bool? status;

  SuccessModel({this.message, this.status});

  SuccessModel.fromJson(Map<String, dynamic> json) {
    message = json['message'] ?? "";
    status = json['status'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}
