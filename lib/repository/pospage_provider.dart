import 'package:flutter/widgets.dart';
import 'package:zestics/models/item.dart';
import 'package:flutter/material.dart';

class PosPageItemProvider extends ChangeNotifier {
  List<Item> availableItem = [];
  List<Item> addedItems = [];

  void loadAvailableItems(List<Category> categoryList) {
    availableItem.clear();
    for (var category in categoryList) {
      for (var subcategory in category.subcategories ?? []) {
        for (var item in subcategory.items ?? []) {
          if (!addedItems.contains(item)) {
            availableItem.add(item);
          }
        }
      }
    }
    notifyListeners();
  }


  void addItem(Item item) {
    availableItem.remove(item);
    addedItems.add(item);
    notifyListeners();
  }

  void removeItem(Item item) {
    addedItems.remove(item);
    availableItem.add(item);
    notifyListeners();
  }
}
