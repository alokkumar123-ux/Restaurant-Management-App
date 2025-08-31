import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/screens/mainscreens/item_management/widget/add_subcategory.dart';
import 'package:zestics/Ui/screens/mainscreens/item_management/widget/categoryadd.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/models/item.dart';
import 'package:zestics/repository/catagoryitem_list.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import your animated background if available
// import 'custom_background_painter.dart';

class Additem extends StatefulWidget {
  const Additem({super.key});

  @override
  State<Additem> createState() => _AdditemState();
}

class _AdditemState extends State<Additem> {
  final _formKey = GlobalKey<FormState>();
  String? name;
  String? price;
  int? _selectedCategoryIndex;
  int? _selectedSubcategoryIndex;

  @override
  Widget build(BuildContext context) {
    return Consumer<CatagoryitemListprovider>(
      builder: (context, provider, child) {
        final categories = provider.categoryList;
        final categoryNames = categories.map((c) => c.name).toList();
        // Get subcategory names for selected category
        final subcategories =
            (_selectedCategoryIndex != null &&
                categories[_selectedCategoryIndex!].subcategories != null)
            ? categories[_selectedCategoryIndex!].subcategories!
            : [];
        final subcategoryNames = subcategories.map((s) => s.name).toList();

        return Scaffold(
          appBar: AppBar(
            title: Text(
              'Add Items',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22.sp),
            ),
            backgroundColor: appbarColor,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(24.w),
              children: [
                SizedBox(height: 16.h),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Item Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter item name'
                      : null,
                  onSaved: (value) => name = value,
                ),
                SizedBox(height: 20.h),
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Price (₹)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty)
                      return 'Enter price';
                    final n = num.tryParse(value);
                    if (n == null) return 'Enter a valid number';
                    if (n < 0) return 'Price cannot be negative';
                    return null;
                  },
                  onSaved: (value) => price = value,
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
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
                            _selectedSubcategoryIndex = null;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Select a category' : null,
                      ),
                    ),
                    InkWell(
                      child: Padding(
                        padding: EdgeInsets.all(5),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color.fromARGB(255, 238, 238, 238),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(5),
                            child: Icon(Icons.add),
                          ),
                        ),
                      ),
                      onTap: () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return Categoryadd();
                          },
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        decoration: InputDecoration(
                          labelText: 'Subcategory',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                        value: _selectedSubcategoryIndex,
                        items: List.generate(
                          subcategoryNames.length,
                          (i) => DropdownMenuItem(
                            value: i,
                            child: Text(subcategoryNames[i]),
                          ),
                        ),
                        onChanged: (i) =>
                            setState(() => _selectedSubcategoryIndex = i),
                        validator: (value) =>
                            subcategoryNames.isNotEmpty && value == null
                            ? 'Select a subcategory'
                            : null,
                        disabledHint: Text('Select category first'),
                      ),
                    ),
                    InkWell(
                      child: Padding(
                        padding: EdgeInsets.all(5),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color.fromARGB(255, 238, 238, 238),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(5),
                            child: Icon(Icons.add),
                          ),
                        ),
                      ),
                      onTap: () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                          context: context,
                          builder: (context) {
                            return AddSubcategory();
                          },
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(height: 32.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                            final newItem = Item(
                              name: name!.trim(),
                              price: double.parse(price!),
                              image: '', // No image, as per your requirements
                            );

                            // Add to the selected category and subcategory
                            if (_selectedCategoryIndex != null &&
                                _selectedSubcategoryIndex != null) {
                              final category = provider
                                  .categoryList[_selectedCategoryIndex!];
                              final subcategory = category
                                  .subcategories![_selectedSubcategoryIndex!];
                              subcategory.items?.add(newItem);
                            }

                            // Here you would add the item to your data source
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Item added successfully!'),
                                backgroundColor: Colors.green,
                              ),
                            );
                            _formKey.currentState!.reset();
                            setState(() {
                              name = null;
                              price = null;
                              _selectedCategoryIndex = null;
                              _selectedSubcategoryIndex = null;
                            });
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
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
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
    );
  }
}
