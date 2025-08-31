import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/screens/mainscreens/POS/widgets/bottomsheet_item.dart';
import 'package:zestics/Ui/screens/mainscreens/POS/widgets/bottomsheet_partydetails.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/repository/catagoryitem_list.dart';
import 'package:zestics/repository/pospage_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Pospage extends StatefulWidget {
  const Pospage({super.key});

  @override
  State<Pospage> createState() => _PospageState();
}

class _PospageState extends State<Pospage> {
  // Example data

  @override
  Widget build(BuildContext context) {
    return Consumer<PosPageItemProvider>(
      builder: (context, pospageitemprovider, child) {
        final addeditems = pospageitemprovider.addedItems;
        double subtotal = addeditems.fold(
          0,
          (sum, additem) => sum + additem.price * additem.quantity,
        );
        double tax = subtotal * 0.1;
        double total = subtotal + tax;

        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 226, 242, 250),
          body: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 20.h),
                // Header
                Row(
                  children: [
                     Text(
                      "Order",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    InkWell(
                      onTap: () {
                        final catProvider =
                            Provider.of<CatagoryitemListprovider>(
                              context,
                              listen: false,
                            );
                        final posProvider = Provider.of<PosPageItemProvider>(
                          context,
                          listen: false,
                        );
                        posProvider.loadAvailableItems(
                          catProvider.categoryList,
                        ); // <-- Add this line!
                        showBottomSheet(
                          context: context,
                          builder: (context) {
                            return OrderDetailsModal();
                          },
                        );
                      },
                      child: Container(
                        width: 90.w,
                        height: 40.h,
                        decoration: BoxDecoration(
                          color: yellowcolor,
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                        child: Center(
                          child: Text(
                            "Add items",
                            style: TextStyle(
                              color: textblackcolor,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                // Order List
                addeditems.isNotEmpty
                    ? Expanded(
                        child: ListView.separated(
                          itemCount: addeditems.length,
                          separatorBuilder: (_, __) => SizedBox(height: 12.h),
                          itemBuilder: (context, index) {
                            return Card(
                              color: yellowcolor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Padding(
                                padding:  EdgeInsets.all(12.0.w),
                                child: Row(
                                  children: [
                                    // Image placeholder
                                    Container(
                                      width: 50.w,
                                      height: 50.h,
                                      decoration: BoxDecoration(
                                        color: Colors.grey[700],
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                      ),
                                      child: Icon(
                                        Icons.fastfood,
                                        color: textblackcolor,
                                      ),
                                    ),
                                    SizedBox(width: 12.w),
                                    // Details
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            pospageitemprovider
                                                .addedItems[index]
                                                .name
                                                .toString(),
                                            style: TextStyle(
                                              color: textblackcolor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16.sp,
                                            ),
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            '₹ ${pospageitemprovider.addedItems[index].price.toString()}',
                                            style: TextStyle(
                                              color: textblackcolor,
                                              fontSize: 15.sp,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Quantity
                                    Text(
                                      '${addeditems[index].quantity} x',
                                      style: TextStyle(
                                        color: textblackcolor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18.sp,
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    //remove button
                                    InkWell(
                                      onTap: () {
                                        pospageitemprovider.removeItem(
                                          pospageitemprovider.addedItems[index],
                                        );
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: primarybackground,
                                          shape: BoxShape.circle,
                                        ),
                                        padding: EdgeInsets.all(8.w),
                                        child: Icon(
                                          Icons.delete_forever,
                                          color: Colors.red,
                                          size: 24.sp,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    : Center(
                        child: Container(
                          height: MediaQuery.of(context).size.height * 0.63,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.receipt_long,
                                size: 80.sp,
                                color: Colors.grey.shade400,
                              ),
                              SizedBox(height: 1.h),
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
                        ),
                      ),
                // Order Summary
                Card(
                  color: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Padding(
                    padding:  EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Text(
                              'Subtotal',
                              style: TextStyle(color: Colors.white),
                            ),
                            Spacer(),
                            Text(
                              subtotal.toString(),
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text('Tax', style: TextStyle(color: Colors.white)),
                            Spacer(),
                            Text(
                              tax.toString(),
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Text(
                              'Total',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 15.sp,
                              ),
                            ),
                            Spacer(),
                            Text(
                              total.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 15.sp,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // Print Bill Button
                SizedBox(
                  width: double.infinity,
                  child: BottomsheetPartydetails(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget summaryRow(String label, double value, {bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.0.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: textblackcolor,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            '₹${value.toStringAsFixed(2)}',
            style: TextStyle(
              color: textblackcolor,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
