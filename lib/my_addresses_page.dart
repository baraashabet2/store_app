
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'more_page.dart';

class MyAddressesPage extends StatefulWidget {
  const MyAddressesPage({super.key});

  @override
  State<MyAddressesPage> createState() => _MyAddressesPageState();
}

class _MyAddressesPageState extends State<MyAddressesPage> {
  List<Map<String, dynamic>> addresses = [
    {"title": "Home", "subTitle": "51/5A, Rood: 7, Pallabi, Dhaka"},
    {"title": "Work", "subTitle": "Dingi Technologies Ltd, Wakeil T"},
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
                            builder: (context) => const MorePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_back, size: 24.sp),
                    ),
                  ),
                  SizedBox(width: 18.w),
                  myText(
                    text: "My Addresses",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ],
              ),

              SizedBox(height: 25.h),

              ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                itemCount: addresses.length,
                itemBuilder: (context, index) {
                  var address = addresses[index];
                  return Container(
                    height: 69.h,
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Color(0xF000000), width: 2.w),
                      ),
                    ),
                    child: Row(
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            myText(
                              text: address["title"],
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 18.sp,
                            ),
                            SizedBox(height: 5.h),
                            myText(
                              text: address["subTitle"],
                              color: Color(0xF537474F),
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                            ),
                          ],
                        ),

                        Spacer(),
                        CircleAvatar(
                          radius: 17.r,
                          backgroundColor: Color(0xFFF37A20),
                          child: Icon(
                            Icons.edit_outlined,
                            color: Colors.white,
                            size: 17.sp,
                          ),
                        ),
                        SizedBox(width: 20.w),
                        CircleAvatar(
                          radius: 17.r,
                          backgroundColor: Colors.red,
                          child: Icon(
                            Icons.delete_outline,
                            color: Colors.white,
                            size: 17.sp,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              Spacer(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 25.h),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF87DD39),
                    minimumSize: Size(325.w, 50.w),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10.r),
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 67.w),
                        child: myText(
                          text: "Add New Address",
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 17.sp,
                        ),
                      ),

                      Spacer(),
                      Padding(
                        padding: EdgeInsets.only(left: 20),
                        child: Icon(
                          Icons.add,
                          color: Colors.white,
                          size: 25.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // InkWell(
              //   onTap: () {},
              //   child: Container(
              //     margin: EdgeInsets.only(bottom: 25.h),
              //     width: 325.w,
              //     height: 50.h,
              //     decoration: BoxDecoration(
              //       color: Color(0xFF87DD39),
              //       borderRadius: BorderRadius.circular(9.r),
              //     ),
              //     child: Row(
              //       children: [
              //         Padding(
              //           padding: EdgeInsets.only(left: 90.w),
              //           child: myText(
              //             text: "Add New Address",
              //             color: Colors.white,
              //             fontWeight: FontWeight.w700,
              //             fontSize: 17.sp,
              //           ),
              //         ),
              //
              //         Spacer(),
              //         Padding(
              //           padding: EdgeInsets.only(right: 20.w),
              //           child: Icon(
              //             Icons.add,
              //             color: Colors.white,
              //             size: 25.sp,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    );
  }
}
