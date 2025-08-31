import 'package:flutter/material.dart';
import 'package:zestics/Ui/style/colors.dart';
import 'package:provider/provider.dart';
import 'package:zestics/Ui/widgets/show_partysheet.dart';
import 'package:zestics/models/item.dart';
import 'package:zestics/models/party.dart';
import 'package:zestics/repository/allorder_provider.dart';
import 'package:zestics/repository/party_provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Partypage extends StatefulWidget {
  const Partypage({super.key});

  @override
  State<Partypage> createState() => _PartypageState();
}

class _PartypageState extends State<Partypage> {
  @override
  void initState() {
    super.initState();
    // Rebuild parties from orders when this page is opened
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PartyProvider>(
        context,
        listen: false,
      ).rebuildPartiesFromOrders(
        Provider.of<AllorderProvider>(context, listen: false).orders,
      );
    });
  }

  double _getTotalPrice(List<Item> items) {
    double total = 0;
    for (var item in items) {
      total += item.price;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          showPartyBottomSheet(
            context,
            'Add party',
            Icon(Icons.group_add, color: Colors.black),
            (name, phone, email) {
              final partyProvider = Provider.of<PartyProvider>(
                context,
                listen: false,
              );
              final phoneNum = int.tryParse(phone);
              if (phoneNum == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Invalid mobile number.')),
                );
                return;
              }
              final exists = partyProvider.parties.any(
                (p) => p.partynumber == phoneNum,
              );
              if (exists) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Party already exists.')),
                );
                return;
              }
              partyProvider.notifiy();
              partyProvider.parties.add(
                Party(
                  partyname: name,
                  partynumber: phoneNum,
                  email: email.isNotEmpty ? email : null,
                  partyaddress: null,
                  partyordereditems: [],
                ),
              );
              partyProvider.notifiy();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Party added successfully!')),
              );
            },
          );
        },
        backgroundColor: yellowcolor,
        label: Text(
          'Add Party',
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
        title: Text('Parties'),
        backgroundColor: yellowcolor,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Consumer<PartyProvider>(
        builder: (context, partyProvider, child) {
          final parties = partyProvider.parties;
          if (parties.isEmpty) {
            return Center(
              child: Text(
                'No parties added yet.',
                style: TextStyle(fontSize: 18.sp, color: Colors.grey),
              ),
            );
          }
          return ListView.separated(
            padding: EdgeInsets.all(16.w),
            itemCount: parties.length,
            separatorBuilder: (_, __) => SizedBox(height: 10.h),
            itemBuilder: (context, index) {
              final party = parties[index];
              final totalPrice = _getTotalPrice(party.partyordereditems ?? []);
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                elevation: 3,
                child: ExpansionTile(
                  tilePadding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        party.partyname,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      Text(
                        '₹ ${totalPrice.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: Colors.green[700],
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.phone,
                                size: 18.sp,
                                color: Colors.grey[700],
                              ),
                              SizedBox(width: 8.w),
                              Text('Mobile: ${party.partynumber}'),
                            ],
                          ),
                          if (party.email != null &&
                              (party.email?.isNotEmpty ?? false)) ...[
                            SizedBox(height: 4.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.email,
                                  size: 18.sp,
                                  color: Colors.grey[700],
                                ),
                                SizedBox(width: 8.w),
                                Text('Email: ${party.email}'),
                              ],
                            ),
                          ],
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Icon(
                                Icons.location_on,
                                size: 18.sp,
                                color: Colors.grey[700],
                              ),
                              SizedBox(width: 8.w),
                              Text('Address: ${party.partyaddress}'),
                            ],
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            'Ordered Items:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15.sp,
                            ),
                          ),
                          ...(party.partyordereditems ?? []).map(
                            (item) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 2.0.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(item.name),
                                  Text('₹ ${item.price.toStringAsFixed(2)}'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
