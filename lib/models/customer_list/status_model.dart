class UpdateCustomerStatus {
  String? message;
  bool? status;

  UpdateCustomerStatus({this.message, this.status});

  UpdateCustomerStatus.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['status'] = status;
    return data;
  }
}
