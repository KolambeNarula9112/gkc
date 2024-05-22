class LoginModel {
  String? token;
  bool? status;
  String? message;
  Agent? agent;

  LoginModel({this.token, this.status, this.message, this.agent});

  LoginModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    status = json['status'];
    message = json['message'];
    agent = json['agent'] != null ? Agent.fromJson(json['agent']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    data['status'] = status;
    data['message'] = message;
    if (agent != null) {
      data['agent'] = agent!.toJson();
    }
    return data;
  }
}

class Agent {
  int? id;
  String? name;
  String? phone;
  String? contactNo2;
  String? email;
  String? dob;
  String? gender;
  String? image;
  String? password;
  String? createdAt;
  String? updatedAt;
  var status;
  var deletedAt;

  Agent(
      {this.id,
      this.name,
      this.phone,
      this.contactNo2,
      this.email,
      this.dob,
      this.gender,
      this.image,
      this.password,
      this.createdAt,
      this.updatedAt,
      this.status,
      this.deletedAt});

  Agent.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? "";
    name = json['name'] ?? "";
    phone = json['phone'] ?? "";
    contactNo2 = json['contact_no2'] ?? "";
    email = json['email'] ?? "";
    dob = json['dob'] ?? "";
    gender = json['gender'] ?? "";
    image = json['image'] ?? "";
    password = json['password'] ?? "";
    createdAt = json['created_at'] ?? "";
    updatedAt = json['updated_at'] ?? "";
    status = json['status'] ?? "";
    deletedAt = json['deleted_at'] ?? "";
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['phone'] = phone;
    data['contact_no2'] = contactNo2;
    data['email'] = email;
    data['dob'] = dob;
    data['gender'] = gender;
    data['image'] = image;
    data['password'] = password;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['status'] = status;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
