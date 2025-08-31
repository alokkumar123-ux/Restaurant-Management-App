import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/repository/catagoryitem_list.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddSubcategory extends StatefulWidget {
  const AddSubcategory({super.key});

  @override
  State<AddSubcategory> createState() => _AddSubcategoryState();
}

class _AddSubcategoryState extends State<AddSubcategory> {
  final _formKey = GlobalKey<FormState>();
  int? _selectedCategoryIndex;
  String? subcategoryName;

  @override
  Widget build(BuildContext context) {
    return Consumer<CatagoryitemListprovider>(
      builder: (context, CatagoryitemListprovider, child) {
        final categories = CatagoryitemListprovider.categoryList;
        final categoryNames = categories.map((c) => c.name).toList();
        return Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Add Subcategory',
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),

              Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<int>(
                      decoration: InputDecoration(
                        labelText: 'Category',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      value: _selectedCategoryIndex,
                      items: List.generate(
                        categoryNames.length,
                        (i) => DropdownMenuItem(
                          value: i,
                          child: Text(categoryNames[i]),
                        ),
                      ),
                      onChanged: (i) {
                        setState(() {
                          _selectedCategoryIndex = i;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Select a category' : null,
                    ),

                    SizedBox(height: 24.h),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Subcategory Name',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                          ? 'Enter category name'
                          : null,
                      onSaved: (value) => subcategoryName = value,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: yellowcolor,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          _formKey.currentState!.save();
                          // Here you would add the category to your data source
                          CatagoryitemListprovider.addsubcaterogy(
                            categoryIndex: _selectedCategoryIndex!.toInt(),
                            subcategoryName: subcategoryName!.trim(),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Subcategory added!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pop(context);
                        }
                      },
                      child: Text(
                        'Save',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: BorderSide(color: yellowcolor, width: 2.w),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
