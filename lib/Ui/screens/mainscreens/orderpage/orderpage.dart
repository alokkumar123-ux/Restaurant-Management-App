import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/screens/mainscreens/orderpage/manual_order_entry_page.dart';
import 'package:zestics/Ui/screens/mainscreens/orderpage/widgets/summryrow.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/models/order.dart';
import 'package:zestics/repository/allorder_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AllorderProvider>(
      builder: (context, AllorderProvider, child) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.green.shade50,
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ManualOrderEntryPage()),
              );
            },
            backgroundColor: yellowcolor,
            label: Text(
              'order',
              style: TextStyle(color: Colors.black, fontSize: 20.sp),
            ),
            icon: Icon(Icons.add, color: Colors.black),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30.r),
                topRight: Radius.circular(30.r),
                bottomLeft: Radius.circular(30.r),
              ),
            ),
          ),
          body: Column(
            children: [
              // Filter Section
              Container(
                padding: EdgeInsets.all(16.w),
                color: Colors.green.shade50,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.filter_list, color: textblackcolor),
                        SizedBox(width: 8.w),
                        Text(
                          'Filter Orders:',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: textblackcolor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: AllorderProvider.filterOptions.map((filter) {
                          return Padding(
                            padding: EdgeInsets.only(right: 8.w),
                            child: FilterChip(
                              label: Text(filter),
                              selected:
                                  AllorderProvider.selectedFilter == filter,
                              onSelected: (selected) {
                                setState(() {
                                  AllorderProvider.selectedFilter = filter;
                                });
                              },
                              selectedColor: yellowcolor,
                              checkmarkColor: textblackcolor,
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
              DashboardSummaryRow(),
              // Orders List
              Expanded(
                child: AllorderProvider.filteredOrders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.receipt_long,
                              size: 80.sp,
                              color: Colors.grey.shade400,
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'No orders found',
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.grey.shade600,
                              ),
                            ),
                            Text(
                              'Orders will appear here when customers place them',
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.all(16.w),
                        itemCount: AllorderProvider.filteredOrders.length,
                        itemBuilder: (context, index) {
                          final order = AllorderProvider.filteredOrders[index];
                          return OrderCard(
                            order: order,
                            onStatusUpdate: (orderId, newStatus) {
                              AllorderProvider.updateOrderStatus(
                                orderId,
                                newStatus,
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class OrderCard extends StatelessWidget {
  final Order order;
  final Function(String, String) onStatusUpdate;

  OrderCard({super.key, required this.order, required this.onStatusUpdate});

  String getNextStatus(String currentStatus) {
    switch (currentStatus) {
      case 'Pending':
        return 'Delivered';
      default:
        return currentStatus;
    }
  }

  final int totalAmount = 34;
  Color statuscolor() {
    if (order.orderstatus == 'Pending') {
      return Colors.amber;
    } else if (order.orderstatus == 'Delivered') {
      return Colors.green;
    } else {
      return Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16.h),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: ExpansionTile(
        leading: CircleAvatar(
          backgroundColor: statuscolor(),
          child: Icon(Icons.receipt, color: Colors.white),
        ),
        title: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order #${order.ordernumber}',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                SizedBox(height: 10.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: statuscolor(),
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: statuscolor(), width: 1.w),
                  ),
                  child: Text(
                    order.orderstatus,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 8.h),
            Text(
              '${order.items.length} items • ${totalAmount}',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${order.orderTime.hour}:${order.orderTime.minute.toString().padLeft(2, '0')} • ${order.paymentMethod}',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        children: [
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Customer Details',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                Text('Customer: ${order.customerName}'),
                Text('Mobile: ${order.customerMobile}'),
                if (order.customerEmail != null &&
                    order.customerEmail!.isNotEmpty)
                  Text('Email: ${order.customerEmail}'),
                // Order Items
                Text(
                  'Order Items',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
                SizedBox(height: 8.h),
                ...order.items
                    .map(
                      (item) => Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 8.h,
                          horizontal: 12.w,
                        ),
                        margin: EdgeInsets.only(bottom: 4.h),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Center(
                                child: Text(
                                  '${item['quantity']}',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '\$${(item['price'] * item['quantity']).toStringAsFixed(2)}',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    )
                    .toList(),

                SizedBox(height: 16.h),
                // Total Amount
                Container(
                  padding: EdgeInsets.all(12.w),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Amount:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        '\$${totalAmount}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                          color: Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 16.h),

                // Action Buttons
                Row(
                  children: [
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            order.orderstatus != 'Delivered' &&
                                order.orderstatus != 'Cancelled'
                            ? () {
                                final nextStatus = getNextStatus(
                                  order.orderstatus,
                                );
                                onStatusUpdate(order.ordernumber, nextStatus);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Order status updated to $nextStatus',
                                    ),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            : null,
                        icon: Icon(Icons.update),
                        label: Text('Update Status'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                if (order.orderstatus == 'Pending') ...[
                  SizedBox(height: 12.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        onStatusUpdate(order.ordernumber, 'Cancelled');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Order cancelled'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                      icon: Icon(Icons.cancel),
                      label: Text('Cancel Order'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
