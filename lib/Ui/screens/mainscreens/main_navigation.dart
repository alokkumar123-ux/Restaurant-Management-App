import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/repository/mainnavigation_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  @override
  Widget build(BuildContext context) {
    return Consumer<MainnavigationProvider>(
      builder: (context, MainnavigationProvider, child) {
        return Scaffold(
          body: MainnavigationProvider
              .pages[MainnavigationProvider.selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            elevation: 20,
            currentIndex: MainnavigationProvider.selectedIndex,
            onTap: MainnavigationProvider.onItemTapped,
            selectedItemColor: const Color.fromARGB(255, 1, 138, 249),
            unselectedItemColor: Colors.black,
            showSelectedLabels: true,
            showUnselectedLabels: true,

            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard, size: 24.sp),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.print, size: 24.sp),
                label: 'POS',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.receipt_long, size: 24.sp),
                label: 'Items',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.local_shipping, size: 24.sp),
                label: 'Orders',
              ),
            ],
          ),
        );
      },
    );
  }
}
