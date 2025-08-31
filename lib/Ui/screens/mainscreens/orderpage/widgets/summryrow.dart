import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DashboardSummaryRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
        child: Row(
          children: [
            Summryrowcontainer(fieldname: "Total Sale", amount: '₹98798'),
            Summryrowcontainer(fieldname: 'Pending Amount', amount: '₹432'),
            Summryrowcontainer(fieldname: 'This month', amount: '36'),
          ],
        ),
      ),
    );
  }
}

class Summryrowcontainer extends StatelessWidget {
  final String fieldname;
  final String amount;
  const Summryrowcontainer({
    super.key,
    required this.fieldname,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 0),
      child: Container(
        decoration: BoxDecoration(
          color: yellowcolor,
          borderRadius: BorderRadius.circular(10.r),
        ),
        width: 150.w,
        height: 60.h,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fieldname,
                style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
              ),
              Text(
                '$amount',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
