import 'package:flutter/material.dart';
import 'package:zestics/models/item.dart';

class CatagoryitemListprovider extends ChangeNotifier {
  List<Category> categoryList = [
    Category(
      name: 'Indian',
      subcategories: [
        Subcategory(
          name: 'Rice Dishes',
          items: [
            Item(
              name: 'Veg Biryani',
              price: 180,
              image: 'assets/image/biryani.png',
            ),
            Item(
              name: 'Jeera Rice',
              price: 120,
              image: 'assets/image/jeerarice.png',
            ),
          ],
        ),
        Subcategory(
          name: 'Breads',
          items: [
            Item(
              name: 'Butter Naan',
              price: 40,
              image: 'assets/image/naan.png',
            ),
            Item(
              name: 'Tandoori Roti',
              price: 30,
              image: 'assets/image/roti.png',
            ),
          ],
        ),
      ],
    ),
    Category(
      name: 'Chinese',
      subcategories: [
        Subcategory(
          name: 'Noodles',
          items: [
            Item(
              name: 'Veg Hakka Noodles',
              price: 150,
              image: 'assets/image/noodles.png',
            ),
            Item(
              name: 'Chicken Chowmein',
              price: 180,
              image: 'assets/image/chowmein.png',
            ),
          ],
        ),
        Subcategory(
          name: 'Starters',
          items: [
            Item(
              name: 'Spring Roll',
              price: 90,
              image: 'assets/image/springroll.png',
            ),
            Item(
              name: 'Chilli Paneer',
              price: 160,
              image: 'assets/image/chillipaneer.png',
            ),
          ],
        ),
      ],
    ),
    Category(name: 'American'),
    Category(name: 'South indian'),
    Category(name: 'Fast Food'),
  ];
  void addcatergory(value) {
    categoryList.add(value);
    notifyListeners();
  }

  void addsubcaterogy({
    required int categoryIndex,
    required String subcategoryName,
  }) {
    if (categoryIndex < 0 || categoryIndex >= categoryList.length) return;

    final category = categoryList[categoryIndex];
    final newSubcategory = Subcategory(name: subcategoryName, items: []);
    // If subcategories is null, initialize it
    category.subcategories!.add(newSubcategory);
    notifyListeners();
  }
}
