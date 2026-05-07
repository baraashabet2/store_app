import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/product_details_page.dart';
import 'package:store_app/wishlist_page.dart';
import 'category_page.dart';
import 'edit_profile_page.dart';
import 'home_page.dart';
import 'more_page.dart';
import 'my_addresses_page.dart';
import 'my_bag_page.dart';
import 'notifications_page.dart';
import 'orders_history_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 889),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          initialRoute: "/HomePage",
          routes: {
            "/HomePage": (context) => HomePage(),
            "/EditProfilePage": (context) => EditProfilePage(),
            "/MorePage": (context) => MorePage(),
            "/MyBagPage": (context) => MyBagPage(),
            "/WishlistPage": (context) => WishlistPage(),
            "/OrdersHistoryPage": (context) => OrdersHistoryPage(),
            "/ProductDetailsPage": (context) => ProductDetailsPage(),
            "/MyAddressesPage": (context) => MyAddressesPage(),
            "/NotificationsPage": (context) => NotificationsPage(),
            "/CategoryPage": (context) => CategoryPage(),
          },
        );
      },
    );
  }
}