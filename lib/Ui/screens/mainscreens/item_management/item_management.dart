import 'package:flutter/material.dart';
import 'package:zestics/Ui/screens/mainscreens/item_management/widget/additem.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'widget/item_management_content.dart';

class ItemManagement extends StatefulWidget {
  const ItemManagement({super.key});

  @override
  State<ItemManagement> createState() => _ItemManagementState();
}

class _ItemManagementState extends State<ItemManagement> {
  void _onAddItem() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Additem()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 226, 242, 250),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _onAddItem,
        backgroundColor: yellowcolor,
        label: Text(
          'Add items',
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
      appBar: AppBar(
        title: Text(
          'Item management',
          style: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: yellowcolor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Custom Background
          // Main Content
          ItemManagementContent(onAddItem: _onAddItem),
        ],
      ),
    );
  }
}
