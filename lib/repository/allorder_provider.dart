import 'package:flutter/material.dart';
import 'package:zestics/models/order.dart';

class AllorderProvider extends ChangeNotifier {
  List<Order> orders = [
    Order(
      ordernumber: 'ORD-001',
      orderstatus: 'Pending',
      orderTime: DateTime.now().subtract(Duration(minutes: 15)),
      paymentMethod: 'Credit Card',
      specialInstructions: 'Extra spicy, no onions',
      items: [
        {
          'name': 'Veg Biryani',
          'image': 'assets/image/biriani.png',
          'price': 180,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Paneer Butter Masala',
          'image': 'assets/image/biriani.png',
          'price': 220,
          'quantity': 2,
          'half_or_full': 'full',
        },
        {
          'name': 'Butter Naan',
          'image': 'assets/image/biriani.png',
          'price': 40,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Gulab Jamun',
          'image': 'assets/image/biriani.png',
          'price': 60,
          'quantity': 4,
          'half_or_full': 'half',
        },
      ],
      customerName: 'John Doe',
      customerMobile: 9876543210,
      customerEmail: 'john@example.com',
    ),
    Order(
      ordernumber: 'ORD-002',
      orderTime: DateTime.now().subtract(Duration(minutes: 15)),
      paymentMethod: 'Credit Card',
      orderstatus: 'Delivered',
      specialInstructions: 'Extra spicy, no onions',
      items: [
        {
          'name': 'Veg Biryani',
          'image': 'assets/image/biriani.png',
          'price': 180,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Paneer Butter Masala',
          'image': 'assets/image/biriani.png',
          'price': 220,
          'quantity': 2,
          'half_or_full': 'full',
        },
        {
          'name': 'Butter Naan',
          'image': 'assets/image/biriani.png',
          'price': 40,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Gulab Jamun',
          'image': 'assets/image/biriani.png',
          'price': 60,
          'quantity': 4,
          'half_or_full': 'half',
        },
      ],
      customerName: 'Jane Smith',
      customerMobile: 1234567890,
      customerEmail: 'jane@example.com',
    ),
    Order(
      ordernumber: 'ORD-003',
      orderTime: DateTime.now().subtract(Duration(minutes: 15)),
      paymentMethod: 'Credit Card',
      orderstatus: 'Delivered',
      specialInstructions: 'Extra spicy, no onions',
      items: [
        {
          'name': 'Veg Biryani',
          'image': 'assets/image/biriani.png',
          'price': 180,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Paneer Butter Masala',
          'image': 'assets/image/biriani.png',
          'price': 220,
          'quantity': 2,
          'half_or_full': 'full',
        },
        {
          'name': 'Butter Naan',
          'image': 'assets/image/biriani.png',
          'price': 40,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Gulab Jamun',
          'image': 'assets/image/biriani.png',
          'price': 60,
          'quantity': 4,
          'half_or_full': 'half',
        },
      ],
      customerName: 'Peter Jones',
      customerMobile: 0987654321,
      customerEmail: null,
    ),
    Order(
      ordernumber: 'ORD-004',
      orderTime: DateTime.now().subtract(Duration(minutes: 15)),
      orderstatus: 'Pending',
      paymentMethod: 'Credit Card',
      specialInstructions: 'Extra spicy, no onions',
      items: [
        {
          'name': 'Veg Biryani',
          'image': 'assets/image/biriani.png',
          'price': 180,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Paneer Butter Masala',
          'image': 'assets/image/biriani.png',
          'price': 220,
          'quantity': 2,
          'half_or_full': 'full',
        },
        {
          'name': 'Butter Naan',
          'image': 'assets/image/biriani.png',
          'price': 40,
          'quantity': 1,
          'half_or_full': 'half',
        },
        {
          'name': 'Gulab Jamun',
          'image': 'assets/image/biriani.png',
          'price': 60,
          'quantity': 4,
          'half_or_full': 'half',
        },
      ],
      customerName: 'Mary Brown',
      customerMobile: 1122334455,
      customerEmail: 'mary@example.com',
    ),
  ];
  void notifiy() {
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String newStatus) {
    // Go through the list of orders
    for (int i = 0; i < orders.length; i++) {
      // If we find the order with the matching ID
      if (orders[i].ordernumber == orderId) {
        // Update only the orderstatus field
        orders[i] = Order(
          ordernumber: orders[i].ordernumber,
          items: orders[i].items,
          orderstatus: newStatus, // ✅ This is what we are updating
          orderTime: orders[i].orderTime,
          paymentMethod: orders[i].paymentMethod,
          specialInstructions: orders[i].specialInstructions,
          customerMobile: orders[i].customerMobile,
          customerName: orders[i].customerName,
          customerEmail: orders[i].customerEmail,
        );

        break; // Stop the loop once we've found and updated the order
      }
    }
    notifyListeners();
  }

  String selectedFilter = 'All';
  final List<String> filterOptions = [
    'All',
    'Pending',
    'Delivered',
    'Cancelled',
  ];
  List<Order> get filteredOrders {
    if (selectedFilter == 'All') {
      return orders;
    }
    return orders
        .where((order) => order.orderstatus == selectedFilter)
        .toList();
  }
}
