import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/screens/mainscreens/Dashboard/widgets/containers.dart';
import 'package:zestics/Ui/screens/mainscreens/partypage/partypage.dart';
import 'package:zestics/Ui/screens/mainscreens/profilepage/profilepage.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/Ui/widgets/neworder_cart.dart';
import 'package:zestics/models/order.dart';
import 'package:zestics/repository/mainnavigation_provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  // Mock data
  bool isOn = true;

  final String username = '';
  final stats = [
    {
      'icon': Icons.shopping_cart,
      'label': 'Total Orders',
      'value': '4',
      'color': Color.fromARGB(255, 3, 206, 251),
    },
    {
      'icon': Icons.group,
      'label': 'Party',
      'value': '5',
      'color': Colors.blueAccent,
    },
    {
      'icon': Icons.category,
      'label': 'Total Items',
      'value': '4',
      'color': Colors.redAccent,
    },
    {
      'icon': Icons.contact_page,
      'label': 'Staffs ',
      'value': '1',
      'color': yellowcolor,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 226, 242, 250),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Row(
                    children: [
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProfilePage(),
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 25.r,
                          backgroundColor: const Color.fromARGB(255, 1, 223, 8),
                          child: Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 30.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.46),
                      GestureDetector(
                        onTap: () => setState(() => isOn = !isOn),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 200),
                          width: 57.w,
                          height: 28.h,
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: Colors.black54, width: 2),
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                          child: AnimatedAlign(
                            alignment: isOn
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            duration: Duration(milliseconds: 200),
                            child: Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                color: isOn
                                    ? whitebackgroundbuttoncolor
                                    : Colors.grey,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: whitebackgroundbuttoncolor,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          'Active',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 18.h),
              Text(
                'Welcome back, $username!',
                style: TextStyle(
                  fontSize: 30.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 18.h),
              // Stats Grid
              Consumer<MainnavigationProvider>(
                builder: (context, MainnavigationProvider, child) {
                  return GridView(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 14.h,
                      crossAxisSpacing: 14.w,
                      childAspectRatio: 1.6,
                    ),
                    children: [
                      InkWell(
                        onTap: () {
                          MainnavigationProvider.onItemTapped(3);
                        },
                        child: Containers(
                          color: Color.fromARGB(255, 3, 206, 251),
                          logo: Icons.shopping_cart,
                          text: 'Total Orders',
                          value: '12',
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Partypage(),
                            ),
                          );
                        },
                        child: Containers(
                          color: Colors.blueAccent,
                          logo: Icons.group,
                          text: 'Party',
                          value: '9',
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          MainnavigationProvider.onItemTapped(2);
                        },
                        child: Containers(
                          color: Colors.redAccent,
                          logo: Icons.receipt_long,
                          text: 'Total Items',
                          value: '16',
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Scaffold()),
                          );
                        },
                        child: Containers(
                          color: yellowcolor,
                          logo: Icons.contact_page,
                          text: 'Staffs',
                          value: '7',
                        ),
                      ),
                    ],
                  );
                },
              ),
              SizedBox(height: 18.h),
              Text(
                'Recent Orders',
                style: TextStyle(fontSize: 28.sp, fontWeight: FontWeight.w900),
              ),
              NeworderCart(
                order: Order(
                  ordernumber: 'ORD-001',
                  orderstatus: 'Pending',
                  orderTime: DateTime.now().subtract(Duration(minutes: 15)),
                  paymentMethod: 'Credit Card',
                  specialInstructions: 'Extra spicy, no onions',
                  items: [
                    {
                      'name': 'Veg Biryani',
                      'image': 'assets/image/biriani.png',
                      'price': 180,
                      'quantity': 1,
                      'half_or_full': 'half',
                    },
                    {
                      'name': 'Paneer Butter Masala',
                      'image': 'assets/image/biriani.png',
                      'price': 220,
                      'quantity': 2,
                      'half_or_full': 'full',
                    },
                    {
                      'name': 'Butter Naan',
                      'image': 'assets/image/biriani.png',
                      'price': 40,
                      'quantity': 1,
                      'half_or_full': 'half',
                    },
                    {
                      'name': 'Gulab Jamun',
                      'image': 'assets/image/biriani.png',
                      'price': 60,
                      'quantity': 4,
                      'half_or_full': 'half',
                    },
                  ],
                  customerName: 'John Doe',
                  customerMobile: 9876543210,
                  customerEmail: 'john@example.com',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
