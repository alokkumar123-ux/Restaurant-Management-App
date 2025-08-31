class Item {
  final String name;
  final double price;
  final String image;
  int quantity = 1;

  Item({required this.name, required this.price, required this.image});
}

class Subcategory {
  final String name;
  final List<Item>? items;

  Subcategory({required this.name, this.items});
}

class Category {
  final String name;
  final List<Subcategory>? subcategories;

  Category({required this.name, this.subcategories});
}
