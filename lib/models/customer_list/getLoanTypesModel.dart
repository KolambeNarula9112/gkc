class GetLoanTypesModel {
  bool? status;
  String? message;
  List<LoanTypes>? loanTypes;

  GetLoanTypesModel({this.status, this.message, this.loanTypes});

  GetLoanTypesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['loan_types'] != null) {
      loanTypes = <LoanTypes>[];
      json['loan_types'].forEach((v) {
        loanTypes!.add(new LoanTypes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.loanTypes != null) {
      data['loan_types'] = this.loanTypes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LoanTypes {
  int? id;
  String? name;
  String? slug;
  int? status;
  String? createdAt;
  String? updatedAt;

  LoanTypes({this.id, this.name, this.slug, this.status, this.createdAt, this.updatedAt});

  LoanTypes.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    slug = json['slug'];
    status = json['status'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['slug'] = this.slug;
    data['status'] = this.status;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
