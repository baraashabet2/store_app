
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Widgets/myText.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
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
          SafeArea( // لضمان عدم تداخل العناصر مع الحواف العلوية والسفلية
            child: Column(
              children: [
                SizedBox(height: 10.h),
                // Header
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context); // العودة للخلف بطريقة أبسط
                        },
                        icon: Icon(Icons.arrow_back, size: 24.sp),
                      ),
                    ),
                    SizedBox(width: 18.w),
                    myText(
                      text: "Edit Profile",
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                // Profile Image with Camera Icon
                Center(
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4.w),
                        ),
                        child: CircleAvatar(
                          radius: 65.r,
                          backgroundColor: Colors.white,
                          backgroundImage: AssetImage("images/edit.png"),
                        ),
                      ),
                      Positioned(
                        bottom: 5.h,
                        right: 5.w,
                        child: CircleAvatar(
                          radius: 20.r,
                          backgroundColor: Color(0xFFF37A20),
                          child: Icon(
                            Icons.camera_alt_outlined,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 40.h),

                // Full Name Container (Height reduced to 60)
                _buildEditField(
                  icon: Icons.person_4_outlined,
                  label: "Full Name",
                  value: "Robert Miles",
                ),

                SizedBox(height: 15.h),

                // Password Container
                _buildEditField(
                  icon: Icons.lock_outline,
                  label: "Password",
                  value: "* * * * * *",
                  trailingIcon: Icons.visibility_off_outlined,
                ),

                SizedBox(height: 15.h),

                // Phone Number Container
                _buildEditField(
                  icon: Icons.phone_outlined,
                  label: "Phone Number",
                  value: "01XXXXXXXXXX",
                ),

                Spacer(), // دفع الزر للأسفل

                // Save Button (Professional Style)
                Padding(
                  padding: EdgeInsets.only(bottom: 25.h),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(9.r),
                    child: Container(
                      width: 325.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Color(0xFF87DD39),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        children: [
                          SizedBox(width: 45.w), // موازنة لمساحة الأيقونة
                          Expanded(
                            child: Center(
                              child: myText(
                                text: "Save",
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 17.sp,
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.save_outlined,
                              color: Colors.white,
                              size: 24.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // دالة لبناء الحقول لتقليل تكرار الكود (الارتفاع 60.h)
  Widget _buildEditField({required IconData icon, required String label, required String value, IconData? trailingIcon}) {
    return Center(
      child: Container(
        width: 325.w,
        height: 60.h, // تقليل الطول كما طلبت
        decoration: BoxDecoration(
          color: Color(0x10000000),
          borderRadius: BorderRadius.circular(9.r),
        ),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: Icon(icon, color: Color(0xFF37474F), size: 22.sp),
            ),
            SizedBox(width: 20.w),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                myText(
                  text: label,
                  color: Color(0xFF757575),
                  fontWeight: FontWeight.w400,
                  fontSize: 11.sp,
                ),
                myText(
                  text: value,
                  color: Color(0xFF37474F),
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                ),
              ],
            ),
            if (trailingIcon != null) Spacer(),
            if (trailingIcon != null)
              Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: Icon(trailingIcon, color: Color(0xFF37474F), size: 18.sp),
              ),
          ],
        ),
      ),
    );
  }
}

/*
حسن التصميم قلل طول الكونتينرز شوي وزبط مكان الزر import 'package:first_flutter_project/Store/home_page.dart';
import 'package:first_flutter_project/Store/more_page.dart';
import 'package:first_flutter_project/Widgets/myText.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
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
                            builder: (context) => MorePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_back, size: 24.sp),
                    ),
                  ),
                  SizedBox(width: 18.w),
                  myText(
                    text: "Edit Profile",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ],
              ),

              SizedBox(height: 45.h),

              Center(
                child: Stack(
                  children: [
                    Image.asset(
                      "images/edit.png",
                      width: 150.w,
                      height: 150.h,
                      fit: BoxFit.contain,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 110.w, top: 100.h),
                      child: CircleAvatar(
                        radius: 22.r,
                        backgroundColor: Color(0xFFF37A20),
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              Center(
                child: Container(
                  width: 325.w,
                  height: 75.h,
                  decoration: BoxDecoration(
                    color: Color(0x10000000),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: Icon(
                          Icons.person_4_outlined,
                          color: Colors.black,
                          size: 25.sp,
                        ),
                      ),

                      SizedBox(width: 20.w),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            text: "Full Name",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                          ),
                          SizedBox(height: 2.h),
                          myText(
                            text: "Robert Miles",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 17.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15.h),
              Center(
                child: Container(
                  width: 325.w,
                  height: 75.h,
                  decoration: BoxDecoration(
                    color: Color(0x10000000),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: Icon(
                          Icons.lock_outline,
                          color: Colors.black,
                          size: 25.sp,
                        ),
                      ),

                      SizedBox(width: 20.w),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            text: "Password",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                          ),
                          SizedBox(height: 2.h),
                          myText(
                            text: "* * * * * *",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 17.sp,
                          ),
                        ],
                      ),
                      Spacer(),
                      Padding(
                        padding: EdgeInsets.only(right: 20.w),
                        child: Icon(
                          Icons.password,
                          color: Color(0xFF37474F),
                          size: 20.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 15.h),

              Center(
                child: Container(
                  width: 325.w,
                  height: 75.h,
                  decoration: BoxDecoration(
                    color: Color(0x10000000),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20.w),
                        child: Icon(
                          Icons.phone_outlined,
                          color: Color(0xFF37474F),
                          size: 25.sp,
                        ),
                      ),

                      SizedBox(width: 20.w),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            text: "Phone Number",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 13.sp,
                          ),
                          SizedBox(height: 2.h),
                          myText(
                            text: "01XXXXXXXXXX",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 17.sp,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              Spacer(),

              InkWell(
                onTap: () {},
                child: Container(
                  margin: EdgeInsets.only(bottom: 25.h),
                  width: 325.w,
                  height: 50.h,
                  decoration: BoxDecoration(
                    color: Color(0xFF87DD39),
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Center(
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 140.w),
                          child: myText(
                            text: "Save",
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 17.sp,
                          ),
                        ),

                        Spacer(),
                        Padding(
                          padding: EdgeInsets.only(right: 20.w),
                          child: Icon(
                            Icons.save_outlined,
                            color: Colors.white,
                            size: 25.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
 */