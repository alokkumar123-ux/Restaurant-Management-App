import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showPartyBottomSheet(
  BuildContext context,
  String text,
  Icon icon,
  void Function(String name, String phone, String email) onSubmit,
) {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String phone = '';
  String email = '';

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(25.r)),
    ),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16.w,
          right: 16.w,
          top: 24.h,
        ),
        child: StatefulBuilder(
          builder: (context, setState) {
            return Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Enter Client Details',
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                    onChanged: (value) => name = value,
                    validator: (value) =>
                        value == null || value.isEmpty ? 'Enter name' : null,
                  ),
                  SizedBox(height: 12.h),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Mobile Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                    onChanged: (value) => phone = value,
                    validator: (value) => value == null || value.isEmpty
                        ? 'Enter mobile number'
                        : null,
                  ),
                  SizedBox(height: 12.h),
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Email (optional)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    onChanged: (value) => email = value,
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          onSubmit(name, phone, email);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: yellowcolor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                      icon: icon,
                      label: Text(
                        text,
                        style: TextStyle(color: textblackcolor),
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}
