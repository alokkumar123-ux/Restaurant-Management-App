import 'package:flutter/material.dart';
import 'package:zestics/Ui/screens/mainscreens/Dashboard/dashboard.dart';
import 'package:zestics/Ui/screens/mainscreens/POS/pospage.dart';
import 'package:zestics/Ui/screens/mainscreens/item_management/item_management.dart';
import 'package:zestics/Ui/screens/mainscreens/orderpage/orderpage.dart';

class MainnavigationProvider extends ChangeNotifier {
  int selectedIndex = 0;

   List<Widget> pages = [
    Dashboard(),
    Pospage(),
    ItemManagement(),
    OrderPage(),
  ];

  void onItemTapped(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
