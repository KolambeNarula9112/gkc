import 'package:get/get.dart';

class AssetsOwned {
  String name;
  var status = false.obs;
  AssetsOwned({required this.name, required this.status});
  @override
  String toString() {
    return '{"name": "$name", "status": $status}';
  }

  Map toJson() => {'name': name, 'status': status};
}
