import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'more_page.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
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
                            builder: (context) => const MorePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_back, size: 24.sp),
                    ),
                  ),
                  SizedBox(width: 18.w),
                  myText(
                    text: "Wishlist",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ],
              ),

              SizedBox(height: 25.h),

              Container(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xF000000),
                      width: 2.w,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: 115.w,
                        height: 121.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Image.asset(
                          "images/nedo.png",
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        myText(
                          text: "Nestie Nido Full Cream\nMilk Powder Instant",
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                        SizedBox(height: 8.h),
                        myText(
                          text: "৳342",
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                        ),
                        SizedBox(height: 8.h),
                        myText(
                          text: "৳270",
                          color: Colors.orange,
                          fontWeight: FontWeight.w900,
                          fontSize: 20.sp,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: const Color(0xF000000),
                      width: 2.w,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: Container(
                        padding: EdgeInsets.all(10),
                        width: 115.w,
                        height: 121.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(9.r),
                        ),

                        child: Image.asset("images/dano_sc.png"),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        myText(
                          text: "Nestie Nido Full Cream\nMilk Powder Instant",
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                          fontSize: 16.sp,
                        ),
                        SizedBox(height: 8.h),
                        myText(
                          text: "৳342",
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 15.sp,
                        ),
                        SizedBox(height: 8.h),
                        myText(
                          text: "৳270",
                          color: Colors.orange,
                          fontWeight: FontWeight.w900,
                          fontSize: 20.sp,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
