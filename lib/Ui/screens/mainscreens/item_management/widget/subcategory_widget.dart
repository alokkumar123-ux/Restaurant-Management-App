import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/models/item.dart';
import 'item_list_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubcategoryWidget extends StatefulWidget {
  final Subcategory subcategory;
  final Function(Item) onEdit;
  final Function(Item) onDelete;
  final Function(Item) onToggleAvailability;

  const SubcategoryWidget({
    super.key,
    required this.subcategory,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleAvailability,
  });

  @override
  State<SubcategoryWidget> createState() => _SubcategoryWidgetState();
}

class _SubcategoryWidgetState extends State<SubcategoryWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1.w,
            blurRadius: 4.r,
            offset: Offset(0, 2.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // Subcategory Header
          ListTile(
            onTap: _toggleExpanded,
            contentPadding: EdgeInsets.all(16.w),
            title: Text(
              widget.subcategory.name,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: textblackcolor,
              ),
            ),
            subtitle: Text(
              '${widget.subcategory.items?.length ?? 0} items',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
            ),
            trailing: AnimatedRotation(
              turns: _isExpanded ? 0.25 : 0,
              duration: const Duration(milliseconds: 300),
              child: Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey[600],
                size: 16.sp,
              ),
            ),
          ),
          // Items List
          SizeTransition(
            sizeFactor: _animation,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(12.r),
                  bottomRight: Radius.circular(12.r),
                ),
              ),
              child:
                  widget.subcategory.items != null &&
                      widget.subcategory.items!.isNotEmpty
                  ? ItemListWidget(
                      items: widget.subcategory.items!,
                      onEdit: widget.onEdit,
                      onDelete: widget.onDelete,
                      onToggleAvailability: widget.onToggleAvailability,
                    )
                  : Container(
                      padding: EdgeInsets.all(20.w),
                      child: Center(
                        child: Text(
                          'No items in this subcategory',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
