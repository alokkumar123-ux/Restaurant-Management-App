import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/screens/auth/login.dart';
import 'package:zestics/repository/allorder_provider.dart';
import 'package:zestics/repository/catagoryitem_list.dart';
import 'package:zestics/repository/mainnavigation_provider.dart';
import 'package:zestics/repository/party_provider.dart';
import 'package:zestics/repository/pospage_provider.dart';
import 'package:zestics/repository/restaurant_profile_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  final box = GetStorage();
  bool seenOnboarding = box.read("seenOnboarding") ?? false;
  runApp(MyApp(change: seenOnboarding));
}

class MyApp extends StatelessWidget {
  final bool change;
  const MyApp({super.key, required this.change});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(400, 700),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) =>MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => PosPageItemProvider()),
        ChangeNotifierProvider(create: (context) => MainnavigationProvider()),
        ChangeNotifierProvider(create: (context) => PartyProvider()),
        ChangeNotifierProvider(create: (context) => AllorderProvider()),
        ChangeNotifierProvider(create: (context) => RestaurantProfileProvider()),
        ChangeNotifierProvider(create: (context) => CatagoryitemListprovider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(brightness: Brightness.light),
        home: Login(),
      ),
    )
    );
  }
}
