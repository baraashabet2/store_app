
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/wishlist_page.dart';

import '../Widgets/myText.dart';
import 'edit_profile_page.dart';
import 'my_addresses_page.dart';
import 'orders_history_page.dart';

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "images/bakg.png",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 51.h),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: myText(
                    text: "More",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 22.sp,
                  ),
                ),
                SizedBox(height: 30.h),

                // Profile Header
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2.w),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: CircleAvatar(
                          radius: 35.r,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: AssetImage("images/edit.png"),
                        ),
                      ),
                      SizedBox(width: 15.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            text: "Robert Miles",
                            color: Color(0xFF3F3F3F),
                            fontWeight: FontWeight.bold,
                            fontSize: 18.sp,
                          ),
                          SizedBox(height: 4.h),
                          myText(
                            text: "+880 1XXXXXXXXX",
                            color: Color(0xFF777777),
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 35.h),

                // عناصر القائمة بنفس طول تصميمك الأصلي (60.h)
                _buildListTile(
                  icon: Icons.edit_outlined,
                  iconColor: Colors.blue,
                  title: "Edit Profile",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => EditProfilePage()),
                  ),
                ),
                _buildListTile(
                  icon: Icons.location_on_outlined,
                  iconColor: Colors.green,
                  title: "My Address",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyAddressesPage()),
                  ),
                ),
                _buildListTile(
                  icon: Icons.shopping_bag_outlined,
                  iconColor: Colors.orange,
                  title: "My Orders",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => OrdersHistoryPage(),
                    ),
                  ),
                ),
                _buildListTile(
                  icon: Icons.favorite_border_rounded,
                  iconColor: Colors.redAccent,
                  title: "My Wishlist",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WishlistPage()),
                  ),
                ),

                Padding(
                  padding: EdgeInsets.only(left: 20.w, top: 20.h, bottom: 10.h),
                  child: myText(
                    text: "Support",
                    color: Colors.grey,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                _buildListTile(
                  icon: Icons.chat_bubble_outline,
                  iconColor: Colors.teal,
                  title: "Chat with us",
                  onTap: () {},
                ),
                _buildListTile(
                  icon: Icons.call_outlined,
                  iconColor: Colors.deepOrangeAccent,
                  title: "Talk to our Support",
                  onTap: () {},
                ),
                _buildListTile(
                  icon: Icons.facebook,
                  iconColor: Color(0xFF1877F2),
                  title: "Facebook Page",
                  onTap: () {},
                ),
                _buildListTile(
                  icon: Icons.logout_outlined,
                  iconColor: Colors.red,
                  title: "Log out",
                  showArrow: false,
                  onTap: () {},
                ),

                SizedBox(height: 30.h),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // دالة بناء العنصر لضمان ثبات الطول 60.h
  Widget _buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
    bool showArrow = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 60.h, // الطول الأصلي لتصميمك
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.black.withOpacity(0.05),
              width: 1.w,
            ),
          ),
        ),
        child: Row(
          children: [
            SizedBox(width: 20.w),
            Icon(icon, color: iconColor, size: 24.sp),
            SizedBox(width: 15.w),
            myText(
              text: title,
              color: Color(0xFF3F3F3F),
              fontWeight: FontWeight.w500,
              fontSize: 15.sp,
            ),
            Spacer(),
            if (showArrow)
              Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.grey[400],
                  size: 14.sp,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/*
حسن التصميم import 'package:first_flutter_project/Store/my_addresses_page.dart';
import 'package:first_flutter_project/Store/orders_history_page.dart';
import 'package:first_flutter_project/Store/wishlist_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'edit_profile_page.dart';

class MorePage extends StatefulWidget {
  const MorePage({super.key});

  @override
  State<MorePage> createState() => _MorePageState();
}

class _MorePageState extends State<MorePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            "images/bakg.png",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 51.h),
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: myText(
                    text: "More",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
                SizedBox(height: 34.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 17.w),
                      child: Image.asset("images/edit.png", width: 55.w, height: 55.h,),
                    ),
                    SizedBox(width: 17.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        myText(
                          text: "Robert Miles",
                          color: Color(0xFF3F3F3F),
                          fontWeight: FontWeight.w600,
                          fontSize: 18.sp,
                        ),

                        myText(
                          text: "01XXXXXXXXXXXX",
                          color: Color(0xFF555555),
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 45.h),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const EditProfilePage(),
                      ),
                    );
                  },
                  child: MorePageItem(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: Colors.blue,
                      size: 25.sp,
                    ),
                    title: "Edit Profile",
                  ),
                ),
                SizedBox(height: 15.h),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyAddressesPage(),
                      ),
                    );
                  },
                  child: MorePageItem(
                    icon: Icon(Icons.location_on_outlined, size: 25.sp),
                    title: "My Address",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OrdersHistoryPage(),
                      ),
                    );
                  },
                  child: MorePageItem(
                    icon: Icon(Icons.shopping_bag_outlined, size: 25.sp),
                    title: "My Orders",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WishlistPage(),
                      ),
                    );
                  },
                  child: MorePageItem(
                    icon: Icon(
                      Icons.electric_bolt_outlined,
                      color: Colors.blue,
                      size: 25.sp,
                    ),
                    title: "My Wishlist",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {},
                  child: MorePageItem(
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      color: Colors.green,
                      size: 25.sp,
                    ),
                    title: "Chat with us",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {},
                  child: MorePageItem(
                    icon: Icon(
                      Icons.call_outlined,
                      color: Colors.deepOrangeAccent,
                      size: 25.sp,
                    ),
                    title: "Talk to our Support",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {},
                  child: MorePageItem(
                    icon: Icon(
                      Icons.email_outlined,
                      color: Colors.black,
                      size: 25.sp,
                    ),
                    title: "Mail to us",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {},
                  child: MorePageItem(
                    icon: Icon(
                      Icons.facebook,
                      color: Colors.blue,
                      size: 25.sp,
                    ),
                    title: "Message to facebook page",
                  ),
                ),
                SizedBox(height: 15.h),

                InkWell(
                  onTap: () {},
                  child: MorePageItem(
                    icon: Icon(
                      Icons.logout_outlined,
                      color: Colors.red,
                      size: 25.sp,
                    ),
                    title: "Log out",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MorePageItem extends StatelessWidget {
  final Widget icon;
  final String title;

  const MorePageItem({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(bottom: 15.h),
      width: double.infinity,
      height: 60.h,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: const Color(0xF000000), width: 2.w),
        ),
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 20.w),
            child: icon,
          ),
          SizedBox(width: 20.w),
          myText(
            text: title,
            color: const Color(0xFF3F3F3F),
            fontWeight: FontWeight.w500,
            fontSize: 15.sp,
          ),
        ],
      ),
    );
  }
}
 */
