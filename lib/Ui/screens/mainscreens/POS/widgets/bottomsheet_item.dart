import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/repository/pospage_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// Order Details Modal Widget
class OrderDetailsModal extends StatefulWidget {
  const OrderDetailsModal({Key? key}) : super(key: key);

  @override
  State<OrderDetailsModal> createState() => _OrderDetailsModalState();
}

class _OrderDetailsModalState extends State<OrderDetailsModal> {
  @override
  Widget build(BuildContext context) {
    return Consumer<PosPageItemProvider>(
      builder: (context, pospageitemprovider, child) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
        child: Padding(
          padding: EdgeInsets.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(width: MediaQuery.of(context).size.width * 0.4),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    width: 50.w,
                    height: 10.h,
                  ),
                ],
              ),
              Text(
                "Items",
                style: TextStyle(fontSize: 27.sp, fontWeight: FontWeight.bold),
              ),
              // Order Items List
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 15.h,
                  ),
                  itemCount: pospageitemprovider.availableItem.length,
                  itemBuilder: (context, index) {
                    final item = pospageitemprovider.availableItem[index];

                    return Container(
                      margin: EdgeInsets.only(bottom: 16.h),
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.amberAccent.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 2.w,
                            blurRadius: 5.r,
                            offset: Offset(0, 3.h),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              // Food Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Container(
                                  width: 85.w,
                                  height: 70.h,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[300],
                                    borderRadius: BorderRadius.circular(12.r),
                                  ),
                                  child: Icon(
                                    Icons.restaurant,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.w),
                              // Food Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.name,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      '₹${item.price}',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          
                          // Quantity Row
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    if (item.quantity > 1) item.quantity--;
                                  });
                                },
                                child: CircleAvatar(
                                  radius: 15.r,
                                  child: Icon(Icons.remove),
                                  backgroundColor: Colors.red,
                                  foregroundColor: Colors.black,
                                ),
                              ),
                              SizedBox(width: 10.w),
                              Text(item.quantity.toString()),
                              SizedBox(width: 10.w),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    item.quantity++;
                                  });
                                },
                                child: CircleAvatar(
                                  child: Icon(Icons.add),
                                  backgroundColor: const Color.fromARGB(
                                    255,
                                    1,
                                    233,
                                    9,
                                  ),
                                  foregroundColor: Colors.black,
                                ),
                              ),
                               Spacer(),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.amber,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(24.r),
                                  ),
                                ),
                                onPressed: () {
                                  pospageitemprovider.addItem(item);
                                },
                                child: Text(
                                  'Add',
                                  style: TextStyle(color: Colors.black),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
