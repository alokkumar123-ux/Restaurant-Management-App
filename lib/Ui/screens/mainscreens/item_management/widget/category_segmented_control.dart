import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategorySegmentedControl extends StatelessWidget {
  final List<String> categories;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const CategorySegmentedControl({
    super.key,
    required this.categories,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(categories.length, (index) {
          final bool isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () => onChanged(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.symmetric(horizontal: 6.w),
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: isSelected ? yellowcolor : Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: isSelected ? yellowcolor : Colors.grey.shade300,
                  width: 1.5.w,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: yellowcolor.withOpacity(0.15),
                          blurRadius: 8.r,
                          offset: Offset(0, 2.h),
                        ),
                      ]
                    : [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isSelected) ...[
                    Icon(Icons.check, size: 20.sp, color: Colors.black),
                    SizedBox(width: 6.w),
                  ],
                  Text(
                    categories[index],
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
