import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zestics/Ui/screens/mainscreens/POS/printpage.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/Ui/widgets/show_partysheet.dart';

class BottomsheetPartydetails extends StatefulWidget {
  const BottomsheetPartydetails({super.key});

  @override
  State<BottomsheetPartydetails> createState() =>
      _BottomsheetPartydetailsState();
}

class _BottomsheetPartydetailsState extends State<BottomsheetPartydetails> {
  onpressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        showPartyBottomSheet(
          context,
          'Print',
          Icon(Icons.print, color: Colors.black),
          (name, phone, email) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PrinterHomePage()),
            );
          },
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: yellowcolor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(vertical: 15.h),
      ),
      icon: Icon(Icons.description, color: textblackcolor),
      label: Text('Client Details', style: TextStyle(color: textblackcolor)),
    );
  }
}
