class Order {
  final String ordernumber;
  final String orderstatus;
  final DateTime orderTime;
  final String paymentMethod;
  final String? specialInstructions;
  final List<Map<String, dynamic>> items;
  final String customerName;
  final int customerMobile;
  final String? customerEmail;

  Order({
    required this.ordernumber,
    required this.orderstatus,
    required this.orderTime,
    required this.paymentMethod,
    this.specialInstructions,
    required this.items,
    required this.customerName,
    required this.customerMobile,
    this.customerEmail,
  });
}
