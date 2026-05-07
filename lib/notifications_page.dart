import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'home_page.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  List<Map<String, dynamic>> notifications = [
    {
      "sub_title": "Your Order is Confirmed. Please\ncheck everything is okay",
      "date": "3:57 PM",
      "circle_color": Color(0xFFF37A20),
      "icon": Icon(Icons.menu_rounded, color: Colors.white, size: 15.sp),
    },
    {
      "sub_title": "Your Order is Delivering to your  \nhome",
      "date": "2:33 PM",
      "circle_color": Colors.teal,
      "icon": Icon(Icons.phone_outlined, color: Colors.white, size: 15.sp),
    },
    {
      "sub_title": "Your Order is Confirmed. Please\ncheck everything is okay",
      "date": "4:12 AM",
      "circle_color": Colors.redAccent,
      "icon": Icon(Icons.menu_rounded, color: Colors.white, size: 15.sp),
    },
    {
      "sub_title": "Your Order is Completed. Please\nrate the experience",
      "date": "12:7 AM",
      "circle_color": Colors.green,
      "icon": Icon(Icons.star, color: Colors.white, size: 15.sp),
    },
    {
      "sub_title": "Your Order is Confirmed. Please\ncheck everything is okay",
      "date": "11:01 AM",
      "circle_color": Colors.redAccent,
      "icon": Icon(Icons.menu_rounded, color: Colors.white, size: 15.sp),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(height: 51.h),

          Image.asset(
            "images/bakg.png",
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),

          Column(
            children: [
              SizedBox(height: 51.h),

              Row(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.w),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_back, size: 24.sp),
                    ),


                  ),
                  SizedBox(width: 18.w),
                  myText(
                    text: "Notifications",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ],
              ),

              SizedBox(height: 20.h),

              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  var notification = notifications[index];
                  return Container(
                    height: 90.h,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xF000000), width: 2.w),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 15.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            myText(
                              text: "Order #345",
                              color: Color(0xFF37474F),
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                            ),

                            SizedBox(height: 2.h),

                            myText(
                              text: notification["sub_title"],
                              color: Color(0xFF37474F),
                              fontWeight: FontWeight.w400,
                              fontSize: 14.sp,
                            ),
                          ],
                        ),

                        Spacer(),

                        SizedBox(width: 40.w),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            myText(
                              text: notification["date"],
                              color: Color(0xF537474F),
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                            ),

                            SizedBox(height: 5.h),

                            CircleAvatar(
                              radius: 18.r,
                              backgroundColor: notification["circle_color"],
                              child: notification["icon"],
                            ),
                          ],
                        ),
                        Spacer(),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
