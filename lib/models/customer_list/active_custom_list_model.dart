class CustomerStatusModel {
  int? currentPage;
  List<CustomerData>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  CustomerStatusModel(
      {this.currentPage,
      this.data,
      this.firstPageUrl,
      this.from,
      this.lastPage,
      this.lastPageUrl,
      this.links,
      this.nextPageUrl,
      this.path,
      this.perPage,
      this.prevPageUrl,
      this.to,
      this.total});

  CustomerStatusModel.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <CustomerData>[];
      json['data'].forEach((v) {
        data!.add(CustomerData.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['current_page'] = currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = firstPageUrl;
    data['from'] = from;
    data['last_page'] = lastPage;
    data['last_page_url'] = lastPageUrl;
    if (links != null) {
      data['links'] = links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = nextPageUrl;
    data['path'] = path;
    data['per_page'] = perPage;
    data['prev_page_url'] = prevPageUrl;
    data['to'] = to;
    data['total'] = total;
    return data;
  }
}

class CustomerData {
  int? id;
  String? name;
  String? dob;
  var requestedLoanAmount;
  String? loanType;
  String? bankName;
  String? image;
  String? contactNo1;
  String? contactNo2;
  String? city;
  String? state;
  String? address;
  String? town;
  String? pin;
  String? landmark;
  String? los;
  String? remark1;
  String? lastUpdatedAt;

  CustomerData({
    this.id,
    this.name,
    this.dob,
    this.requestedLoanAmount,
    this.loanType,
    this.bankName,
    this.image,
    this.contactNo1,
    this.contactNo2,
    this.city,
    this.state,
    this.address,
    this.town,
    this.pin,
    this.landmark,
    this.los,
    this.remark1,
    this.lastUpdatedAt,
  });

  CustomerData.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? "";
    name = json['name'] ?? "";
    dob = json['dob'] ?? "";
    requestedLoanAmount = json['requested_loan_amount'] ?? "";
    loanType = json['loan_type'] ?? "";
    bankName = json['bank_name'] ?? "";
    image = json['image'] ?? "";
    contactNo1 = json['contact_no1'] ?? "";
    contactNo2 = json['contact_no2'] ?? "";
    city = json['city'] ?? "";
    state = json['state'] ?? "";
    address = json['address'] ?? "";
    town = json['town'] ?? "";
    pin = json['pin'] ?? "";
    landmark = json['landmark'] ?? "";
    los = json['los'] ?? "";
    remark1 = json['remark1'] ?? "";
    lastUpdatedAt = json['last_updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['dob'] = dob;
    data['requested_loan_amount'] = requestedLoanAmount;
    data['loan_type'] = loanType;
    data['bank_name'] = bankName;
    data['image'] = image;
    data['contact_no1'] = contactNo1;
    data['contact_no2'] = contactNo2;
    data['city'] = city;
    data['state'] = state;
    data['address'] = address;
    data['town'] = town;
    data['pin'] = pin;
    data['landmark'] = landmark;
    data['los'] = los;
    data['remark1'] = remark1;
    data['last_updated_at'] = lastUpdatedAt;
    return data;
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['url'] = url;
    data['label'] = label;
    data['active'] = active;
    return data;
  }
}
