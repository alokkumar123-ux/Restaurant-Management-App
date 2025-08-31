import 'package:zestics/models/item.dart';

class Party {
  final String partyname;
  final int partynumber;
  String? email;
  String? partyaddress;
  List<Item>? partyordereditems;

  Party({
    required this.partyname,
    required this.partynumber,
    this.email,
    this.partyaddress,
    this.partyordereditems,
  });
}
