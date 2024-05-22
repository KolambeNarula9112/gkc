// To parse this JSON data, do
//
//     final customerDetailsModel = customerDetailsModelFromJson(jsonString);

class CustomerDetailsModel {
  CustomerDetailsModel({
    this.customer,
  });

  Customer? customer;

  factory CustomerDetailsModel.fromJson(Map<String, dynamic> json) => CustomerDetailsModel(
        customer: json["customer"] == null ? null : Customer.fromJson(json["customer"]),
      );

  Map<String, dynamic> toJson() => {
        "customer": customer == null ? null : customer!.toJson(),
      };
}

class Customer {
  Customer({
    this.id,
    this.name,
    this.dob,
    this.image,
    this.contactNo1,
    this.city,
    this.state,
    this.address,
    this.town,
    this.pin,
    this.landmark,
  });

  int? id;
  String? name;
  DateTime? dob;
  String? image;
  String? contactNo1;
  String? city;
  String? state;
  String? address;
  String? town;
  String? pin;
  dynamic landmark;

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["id"] ?? null,
        name: json["name"] ?? null,
        dob: DateTime.parse(json["dob"]),
        image: json["image"] ?? null,
        contactNo1: json["contact_no1"] ?? null,
        city: json["city"] ?? null,
        state: json["state"] ?? null,
        address: json["address"] ?? null,
        town: json["town"] ?? null,
        pin: json["pin"] ?? null,
        landmark: json["landmark"],
      );

  Map<String, dynamic> toJson() => {
        "id": id ?? null,
        "name": name ?? null,
        "dob": dob == null
            ? null
            : "${dob!.year.toString().padLeft(4, '0')}-${dob!.month.toString().padLeft(2, '0')}-${dob!.day.toString().padLeft(2, '0')}",
        "image": image ?? null,
        "contact_no1": contactNo1 ?? null,
        "city": city ?? null,
        "state": state ?? null,
        "address": address ?? null,
        "town": town ?? null,
        "pin": pin ?? null,
        "landmark": landmark,
      };
}
