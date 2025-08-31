import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/models/order.dart';
import 'package:zestics/repository/allorder_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ManualOrderEntryPage extends StatefulWidget {
  const ManualOrderEntryPage({Key? key}) : super(key: key);

  @override
  State<ManualOrderEntryPage> createState() => _ManualOrderEntryPageState();
}

class _ManualOrderEntryPageState extends State<ManualOrderEntryPage> {
  TextEditingController customername = TextEditingController();
  TextEditingController phonenumber = TextEditingController();
  TextEditingController email = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _paymentMethod = 'Cash';
  List<Map<String, dynamic>> _items = [
    {'name': '', 'quantity': 0, 'price': 0.0, 'half_or_full': 'full'},
  ];

  String generateOrderNumber() {
    final now = DateTime.now();
    return 'ORD-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}-${now.millisecondsSinceEpoch}';
  }

  void _addItem() {
    setState(() {
      _items.add({
        'name': '',
        'quantity': 1,
        'price': 0.0,
        'half_or_full': 'full',
      });
    });
  }

  void _removeItem(int index) {
    setState(() {
      if (_items.length > 1) _items.removeAt(index);
    });
  }

  void _saveOrder() {
    if (_formKey.currentState!.validate()) {
      final order = Order(
        customerMobile: int.parse(phonenumber.text.trim()),
        customerName: customername.text.trim(),
        customerEmail: email.text.trim(),
        ordernumber: generateOrderNumber(),
        items: _items.map((item) => Map<String, dynamic>.from(item)).toList(),
        orderstatus: 'Delivered',
        orderTime: DateTime.now(),
        paymentMethod: _paymentMethod,
      );
      final allOrderProvider = Provider.of<AllorderProvider>(
        context,
        listen: false,
      );
      allOrderProvider.orders.add(order);
      allOrderProvider.notifiy();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Order created and marked as Delivered!'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Manual Order Entry', style: TextStyle(fontSize: 20.sp)),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Party Details',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
              ),
              SizedBox(height: 8.h),
              Card(
                margin: EdgeInsets.only(bottom: 12.h),
                child: Padding(
                  padding: EdgeInsets.all(12.w),
                  child: Column(
                    children: [
                      TextField(
                        controller: customername,
                        decoration: InputDecoration(hintText: 'Customer Name'),
                        keyboardType: TextInputType.name,
                      ),
                      TextField(
                        controller: phonenumber,
                        decoration: InputDecoration(hintText: 'Phone Number'),
                        keyboardType: TextInputType.phone,
                      ),
                      TextField(
                        controller: email,
                        decoration: InputDecoration(hintText: 'Email'),
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Text(
                'Order Items',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
              ),
              SizedBox(height: 8.h),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.only(bottom: 12.h),
                    child: Padding(
                      padding: EdgeInsets.all(12.w),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: _items[index]['name'],
                                  decoration: InputDecoration(
                                    labelText: 'Item Name',
                                  ),
                                  validator: (val) =>
                                      (val == null || val.trim().isEmpty)
                                      ? 'Required'
                                      : null,
                                  onChanged: (val) =>
                                      _items[index]['name'] = val,
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () => _removeItem(index),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: _items[index]['quantity']
                                      .toString(),
                                  decoration: InputDecoration(
                                    labelText: 'Quantity',
                                  ),
                                  keyboardType: TextInputType.number,
                                  validator: (val) {
                                    if (val == null || val.isEmpty)
                                      return 'Required';
                                    final n = int.tryParse(val);
                                    if (n == null || n < 1) return 'Invalid';
                                    return null;
                                  },
                                  onChanged: (val) =>
                                      _items[index]['quantity'] =
                                          int.tryParse(val) ?? 1,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: TextFormField(
                                  initialValue: _items[index]['price']
                                      .toString(),
                                  decoration: InputDecoration(
                                    labelText: 'Price',
                                  ),
                                  keyboardType: TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  validator: (val) {
                                    if (val == null || val.isEmpty)
                                      return 'Required';
                                    final n = double.tryParse(val);
                                    if (n == null || n < 0) return 'Invalid';
                                    return null;
                                  },
                                  onChanged: (val) => _items[index]['price'] =
                                      double.tryParse(val) ?? 0.0,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  value: _items[index]['half_or_full'],
                                  decoration: InputDecoration(
                                    labelText: 'Half/Full',
                                  ),
                                  items: ['half', 'full']
                                      .map(
                                        (v) => DropdownMenuItem(
                                          value: v,
                                          child: Text(v),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (val) => setState(
                                    () => _items[index]['half_or_full'] =
                                        val ?? 'full',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: _addItem,
                  icon: Icon(Icons.add),
                  label: Text('Add Item'),
                ),
              ),
              SizedBox(height: 16.h),
              DropdownButtonFormField<String>(
                value: _paymentMethod,
                decoration: InputDecoration(labelText: 'Payment Method'),
                items: ['Cash', 'Credit Card', 'Online Payment']
                    .map(
                      (method) =>
                          DropdownMenuItem(value: method, child: Text(method)),
                    )
                    .toList(),
                onChanged: (val) =>
                    setState(() => _paymentMethod = val ?? 'Cash'),
              ),
              SizedBox(height: 8.h),

              SizedBox(height: 24.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                  ),
                  child: Text('Save Order', style: TextStyle(fontSize: 18.sp)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
