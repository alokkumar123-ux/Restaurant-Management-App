import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/models/item.dart';
import 'package:zestics/repository/catagoryitem_list.dart';
import 'subcategory_widget.dart';
import 'category_segmented_control.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemManagementContent extends StatefulWidget {
  final VoidCallback onAddItem;

  const ItemManagementContent({super.key, required this.onAddItem});

  @override
  State<ItemManagementContent> createState() => _ItemManagementContentState();
}

class _ItemManagementContentState extends State<ItemManagementContent> {
  int _selectedCategoryIndex = 0;

  void _onEditItem(Item item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Edit ${item.name}'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _onDeleteItem(Item item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Item'),
        content: Text('Are you sure you want to delete "${item.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${item.name} deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _onToggleAvailability(Item item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} availability toggled'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CatagoryitemListprovider>(
      builder: (context, CatagoryitemListprovider, child) {
        final categoryList = CatagoryitemListprovider.categoryList;
        final selectedCategory =
            categoryList.isNotEmpty &&
                _selectedCategoryIndex < categoryList.length
            ? categoryList[_selectedCategoryIndex]
            : null;
        final categoryNames = categoryList.map((c) => c.name).toList();

        return Column(
          children: [
            SizedBox(height: 20.h),
            // Custom Segmented Control for Categories
            CategorySegmentedControl(
              categories: categoryNames,
              selectedIndex: _selectedCategoryIndex,
              onChanged: (index) {
                setState(() {
                  _selectedCategoryIndex = index;
                });
              },
            ),
            SizedBox(height: 20.h),
            // Content
            Expanded(
              child: selectedCategory != null
                  ? _buildCategoryContent(selectedCategory)
                  : Center(child: Text('No categories available.')),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCategoryContent(Category category) {
    if (category.subcategories == null || category.subcategories!.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1.w,
                    blurRadius: 10.r,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.restaurant, size: 80.sp, color: Colors.grey[400]),
                  SizedBox(height: 16.h),
                  Text(
                    'No subcategories in ${category.name}',
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'Add some subcategories to get started',
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.only(bottom: 100.h), // Space for FAB
      itemCount: category.subcategories!.length,
      itemBuilder: (context, index) {
        final subcategory = category.subcategories![index];
        return SubcategoryWidget(
          subcategory: subcategory,
          onEdit: _onEditItem,
          onDelete: _onDeleteItem,
          onToggleAvailability: _onToggleAvailability,
        );
      },
    );
  }
}
