import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:zestics/models/restaurant_profile.dart';
import 'package:zestics/repository/restaurant_profile_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    // Load restaurant profile data when page initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RestaurantProfileProvider>().loadRestaurantProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RestaurantProfileProvider>(
      builder: (context, profileProvider, child) {
        final restaurantData = profileProvider.restaurantProfile;
        final isEditing = profileProvider.isEditing;
        final isLoading = profileProvider.isLoading;

        if (isLoading) {
          return Scaffold(
            backgroundColor: const Color.fromARGB(255, 226, 242, 250),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: primaryButtonColor),
                  SizedBox(height: 16.h),
                  Text(
                    'Loading profile...',
                    style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 226, 242, 250),
          body: SafeArea(
            child: CustomPaint(
              painter: ProfileBackgroundPainter(),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildHeader(isEditing, profileProvider),
                    _buildProfileSection(restaurantData),
                    _buildContactSection(restaurantData, isEditing),
                    _buildSettingsSection(),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader(
    bool isEditing,
    RestaurantProfileProvider profileProvider,
  ) {
    return Container(
      padding: EdgeInsets.all(20.w),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.arrow_back, color: Colors.black87),
          ),
          Expanded(
            child: Text(
              profileProvider.restaurantProfile.name,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            onPressed: () {
              if (isEditing) {
                profileProvider.saveRestaurantProfile();
              } else {
                profileProvider.toggleEditing();
              }
            },
            icon: Icon(
              isEditing ? Icons.save : Icons.edit,
              color: isEditing ? primaryButtonColor : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(RestaurantProfile restaurantData) {
    return Container(
      width: MediaQuery.of(context).size.width,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo and Restaurant Name
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [primaryButtonColor, whitebackgroundbuttoncolor],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(Icons.restaurant, size: 60.sp, color: Colors.white),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 5.r,
                        offset: Offset(0, 2.h),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 20.sp,
                    color: primaryButtonColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Text(
            restaurantData.name,
            style: TextStyle(
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            restaurantData.tagline,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.grey[600],
              fontStyle: FontStyle.italic,
            ),
          ),
          SizedBox(height: 20.h),
        ],
      ),
    );
  }

  Widget _buildContactSection(
    RestaurantProfile restaurantData,
    bool isEditing,
  ) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Contact Information', Icons.contact_phone),
          SizedBox(height: 15.h),
          _buildInfoRow(
            Icons.email,
            'Email',
            restaurantData.email,
            isEditing: isEditing,
          ),
          _buildInfoRow(
            Icons.location_on,
            'Address',
            restaurantData.address,
            isEditing: isEditing,
          ),
          _buildInfoRow(
            Icons.access_time,
            'Opening Hours',
            restaurantData.openingHours,
            isEditing: isEditing,
          ),
          _buildInfoRow(
            Icons.person,
            'Owner',
            restaurantData.owername,
            isEditing: isEditing,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10.r,
            offset: Offset(0, 5.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('Settings & Actions', Icons.settings),
          SizedBox(height: 15.h),
          _buildActionTile(Icons.settings, 'Settings', 'Update Settings'),

          _buildActionTile(
            Icons.security,
            'Privacy & Security',
            'Update security settings',
          ),
          _buildActionTile(
            Icons.help,
            'Help & Support',
            'Get help and contact support',
          ),
          _buildActionTile(Icons.info, 'About', 'App version and information'),
          _buildActionTile(
            Icons.logout,
            'Logout',
            'Sign out of your account',
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.w),
          decoration: BoxDecoration(
            color: primaryButtonColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(icon, color: primaryButtonColor, size: 20.sp),
        ),
        SizedBox(width: 12.w),
        Text(
          title,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    bool isEditing = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(icon, color: Colors.grey[600], size: 16.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (isEditing)
            Icon(Icons.edit, color: primaryButtonColor, size: 16.sp),
        ],
      ),
    );
  }

  Widget _buildActionTile(
    IconData icon,
    String title,
    String subtitle, {
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withOpacity(0.1)
              : primaryButtonColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : primaryButtonColor,
          size: 20.sp,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDestructive ? Colors.red : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.grey[400],
        size: 16.sp,
      ),
      onTap: () {
        // Handle different actions
        if (title == 'Logout') {
          _showLogoutDialog();
        }
      },
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Row(
            children: [
              Icon(Icons.logout, color: Colors.red),
              SizedBox(width: 8.w),
              Text('Logout'),
            ],
          ),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Handle logout logic here
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}

class ProfileBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = primaryButtonColor.withOpacity(0.05)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.quadraticBezierTo(size.width * 0.5, size.height * 0.1, size.width, 0);
    path.lineTo(size.width, size.height * 0.3);
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.4,
      size.width * 0.5,
      size.height * 0.3,
    );
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.2,
      0,
      size.height * 0.3,
    );
    path.close();

    canvas.drawPath(path, paint);

    // Add some decorative circles
    final circlePaint = Paint()
      ..color = whitebackgroundbuttoncolor.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.1),
      30,
      circlePaint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.15),
      20,
      circlePaint,
    );

    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.25),
      15,
      circlePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
