import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/product_details_page.dart';

import '../Widgets/myText.dart';

class MyBagPage extends StatefulWidget {
  const MyBagPage({super.key});

  @override
  State<MyBagPage> createState() => _MyBagPageState();
}

class _MyBagPageState extends State<MyBagPage> {
  // متغيرات العدادات للمنتجات
  int countProduct1 = 1;
  int countProduct2 = 1;

  // متغير لتخزين الوقت المختار (تفاعلي)
  String selectedTime = "11 AM - 12 AM";

  // قائمة الأوقات المتوفرة
  final List<String> timeSlots = [
    "8 AM - 11 AM",
    "11 AM - 12 AM",
    "12 PM - 2 PM",
    "2 PM - 4 PM",
    "4 PM - 6 PM",
    "6 PM - 8 PM",
  ];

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

                Row(
                  children: [
                    SizedBox(width: 18.w),
                    myText(
                      text: "My Bag",
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.w, top: 25.h),
                  child: myText(
                    text: "Products",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 17.sp,
                  ),
                ),
                SizedBox(height: 20.h),

                // المنتج الأول مع العداد التفاعلي
                Container(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0x10000000), width: 2.w),
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailsPage(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 16.w),
                          child: Stack(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                width: 115.w,
                                height: 121.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Image.asset(
                                  "images/dano_sc.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  right: 10.w,
                                  bottom: 20.h,
                                ),
                                child: CircleAvatar(
                                  radius: 23.r,
                                  backgroundColor: Color(0xFFF37A20),
                                  child: myText(
                                    text: "20%\n Off",
                                    color: Colors.white,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            myText(
                              text: "Area Dano Full Cream\nMilk Powder Instant",
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 16.sp,
                            ),
                            SizedBox(height: 8.h),
                            myText(
                              text: "৳200",
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp,
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 10.h),
                                  child: myText(
                                    text: "৳182",
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 20.sp,
                                  ),
                                ),
                                SizedBox(width: 30.w),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (countProduct1 > 1) countProduct1--;
                                    });
                                  },
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Colors.redAccent,
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                myText(
                                  text: "$countProduct1",
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.sp,
                                ),
                                SizedBox(width: 20.w),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      countProduct1++;
                                    });
                                  },
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF7ECC35),
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // المنتج الثاني مع العداد التفاعلي
                Container(
                  padding: EdgeInsets.symmetric(vertical: 15.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Color(0x10000000), width: 2.w),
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
                          child: Image.asset("images/nedo.png"),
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
                          Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Row(
                              children: [
                                myText(
                                  text: "৳270",
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20.sp,
                                ),
                                SizedBox(width: 30.w),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      if (countProduct2 > 1) countProduct2--;
                                    });
                                  },
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Colors.redAccent,
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                myText(
                                  text: "$countProduct2",
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.sp,
                                ),
                                SizedBox(width: 20.w),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      countProduct2++;
                                    });
                                  },
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF7ECC35),
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30.h),
                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 343.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Color(0x4A95D7A5),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Center(
                        child: myText(
                          text: "Add More Product",
                          color: Color(0xFF70B72E),
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                Padding(
                  padding: EdgeInsets.only(left: 17.w),
                  child: myText(
                    text: "Expect Data & Time",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 20.h),
                Center(
                  child: Container(
                    width: 343.w,
                    height: 52.h,
                    decoration: BoxDecoration(
                      color: Color(0x10000000),
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Icon(
                            Icons.date_range_outlined,
                            color: Colors.black,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 25),
                          child: myText(
                            text: "Select Date",
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.only(right: 20),
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 15.h),

                // القريد فيو لاختيار الوقت (بشكل تفاعلي)
                GridView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: timeSlots.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 2, // جعل الودجت تأخذ شكل مستطيل
                  ),
                  itemBuilder: (context, index) {
                    bool isSelected = selectedTime == timeSlots[index];
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedTime = timeSlots[index];
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                          border: isSelected
                              ? Border.all(color: Color(0xFF87DD39), width: 3.w)
                              : null,
                        ),
                        child: Center(
                          child: myText(
                            text: timeSlots[index],
                            color: isSelected ? Color(0xFF87DD39) : Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 40.h),

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.w),
                      child: myText(
                        text: "Delivery Location",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 18.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 20.w),
                      child: myText(
                        text: "Change",
                        color: Color(0xFF87DD39),
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15.w),
                      child: CircleAvatar(
                        radius: 20.r,
                        backgroundColor: Color(0xFFE3EAFF),
                        child: Icon(
                          Icons.location_on_outlined,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    myText(
                      text:
                          "Floor 4, Wakil Tower, Ta 131 Gulshan\nBadda Link Road",
                      color: Color(0xFF37474F),
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ],
                ),

                SizedBox(height: 40.h),
                _buildPriceRow("Subtotal", "BDT362"),
                SizedBox(height: 20.h),
                _buildPriceRow("Delivery Charge", "BDT50"),
                SizedBox(height: 20.h),
                _buildPriceRow("Total", "BDT412"),

                SizedBox(height: 40.h),

                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: myText(
                    text: "Payment Method",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                  ),
                ),

                SizedBox(height: 15.h),

                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 342.w,
                      height: 85.h,
                      decoration: BoxDecoration(
                        color: Color(0x4A95D7A5),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20.w),
                            child: CircleAvatar(
                              radius: 22.r,
                              backgroundColor: Color(0xFF5EC401),
                              child: Icon(
                                Icons.attach_money,
                                color: Colors.white,
                                size: 25.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 15.w),
                          myText(
                            text: "Tap Here to select your\nPayment Method",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                          ),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 25.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 27.h),

                Center(
                  child: SizedBox(
                    width: 343.w,
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: () {
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF5EC401),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        elevation: 0,
                        padding: EdgeInsets.zero, // لإلغاء الحواف الافتراضية وضمان التوسيط
                      ),
                      child: Row(
                        children: [
                          // 1. مسافة فارغة موازنة للأيقونة لضمان بقاء النص في السنتر الحقيقي
                          SizedBox(width: 45.w),

                          // 2. النص (المنتصف)
                          Expanded(
                            child: Center(
                              child: myText(
                                text: "Place Order",
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 17.sp,
                              ),
                            ),
                          ),

                          // 3. الأيقونة في الطرف اليمين
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 25.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25.w),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ودجت مخصصة لعرض صفوف السعر للحفاظ على نظافة الكود
  Widget _buildPriceRow(String title, String price) {
    return Row(
      children: [
        Padding(
          padding: EdgeInsets.only(left: 16.w),
          child: myText(
            text: title,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 16.sp,
          ),
        ),
        Spacer(),
        Padding(
          padding: EdgeInsets.only(right: 16.w),
          child: myText(
            text: price,
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}

/*
'package:first_flutter_project/Store/product_details_page.dart';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';



import '../Widgets/myText.dart';



class MyBagPage extends StatefulWidget {

const MyBagPage({super.key});



@override

State<MyBagPage> createState() => _MyBagPageState();

}



class _MyBagPageState extends State<MyBagPage> {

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



Row(

children: [

SizedBox(width: 18.w),

myText(

text: "My Bag",

color: Colors.black,

fontWeight: FontWeight.bold,

fontSize: 20.sp,

),

],

),

Padding(

padding: EdgeInsets.only(left: 20.w, top: 25.h),

child: myText(

text: "Products",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 17.sp,

),

),

SizedBox(height: 20.h),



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

child: InkWell(

onTap: () {

Navigator.push(

context,

MaterialPageRoute(

builder: (context) => const ProductDetailsPage(),

),

);

},

child: Row(

children: [

Padding(

padding: EdgeInsets.only(left: 16.w),

child: Stack(

children: [

Container(

padding: EdgeInsets.all(10),

width: 115.w,

height: 121.h,

decoration: BoxDecoration(

color: Colors.white,

borderRadius: BorderRadius.circular(10.r),

),

child: Image.asset(

"images/dano_sc.png",

fit: BoxFit.contain,

),

),

Padding(

padding: EdgeInsets.only(right: 10.w, bottom: 20.h),

child: CircleAvatar(

radius: 23.r,

backgroundColor: Color(0xFFF37A20),

child: myText(

text: "20%\n Off",

color: Colors.white,

fontWeight: FontWeight.w400,

fontSize: 12.sp,

)

),

),

],

),

),

SizedBox(width: 15.w),

Column(

crossAxisAlignment: CrossAxisAlignment.start,

children: [

myText(

text: "Area Dano Full Cream\nMilk Powder Instant",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

SizedBox(height: 8.h),

myText(

text: "৳200",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 15.sp,

),

SizedBox(height: 8.h),

Row(

children: [

Padding(

padding: EdgeInsets.only(top: 10.h),

child: myText(

text: "৳182",

color: Colors.orange,

fontWeight: FontWeight.w900,

fontSize: 20.sp,

),

),

SizedBox(width: 30.w),

InkWell(

onTap: () {},

child: Container(

width: 35.w,

height: 35.h,

decoration: BoxDecoration(

color: Colors.redAccent,

borderRadius: BorderRadius.circular(9.r),

),

child: Icon(

Icons.remove,

color: Colors.white,

size: 20.sp,

),

),

),

SizedBox(width: 20.w),

myText(

text: "1",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 17.sp,

),

SizedBox(width: 20.w),

InkWell(

onTap: () {},

child: Container(

width: 35.w,

height: 35.h,

decoration: BoxDecoration(

color: Color(0xFF7ECC35),

borderRadius: BorderRadius.circular(9.r),

),

child: Icon(

Icons.add,

color: Colors.white,

size: 20.sp,

),

),

),

],

),

],

),

],

),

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



child: Image.asset("images/nedo.png"),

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

Padding(

padding: EdgeInsets.only(top: 10.h),

child: Row(

children: [

myText(

text: "৳270",

color: Colors.orange,

fontWeight: FontWeight.w900,

fontSize: 20.sp,

),

SizedBox(width: 30.w),

InkWell(

onTap: () {},

child: Container(

width: 35.w,

height: 35.h,

decoration: BoxDecoration(

color: Colors.redAccent,

borderRadius: BorderRadius.circular(9.r),

),

child: Icon(

Icons.remove,

color: Colors.white,

size: 20.sp,

),

),

),

SizedBox(width: 20.w),

myText(

text: "1",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 17.sp,

),

SizedBox(width: 20.w),

InkWell(

onTap: () {},

child: Container(

width: 35.w,

height: 35.h,

decoration: BoxDecoration(

color: Color(0xFF7ECC35),

borderRadius: BorderRadius.circular(9.r),

),

child: Icon(

Icons.add,

color: Colors.white,

size: 20.sp,

),

),

),

],

),

)



],

),

],

),

),



// Row(

// children: [

// Padding(

// padding: EdgeInsets.only(left: 17.w),

// child: Container(

// width: 115.w,

// height: 121.h,

// decoration: BoxDecoration(

// color: Colors.white,

// borderRadius: BorderRadius.circular(10.r),

// ),

//

// child: Stack(

// children: [

// Container(

// padding: EdgeInsets.all(10),

// width: 115.w,

// height: 121.h,

// decoration: BoxDecoration(

// color: Colors.white,

// borderRadius: BorderRadius.circular(10.r),

// ),

// child: Image.asset(

// "images/dano_sc.png",

// fit: BoxFit.contain,

// ),

// ),

// Padding(

// padding: EdgeInsets.only(right: 10.w, bottom: 20.h),

// child: CircleAvatar(

// radius: 23.r,

// backgroundColor: Color(0xFFF37A20),

// child: myText(

// text: "20%\n Off",

// color: Colors.white,

// fontWeight: FontWeight.w400,

// fontSize: 12.sp,

// )

// ),

// ),

// ],

// ),

// ),

// ),

// SizedBox(width: 17.w),

// Column(

// crossAxisAlignment: CrossAxisAlignment.start,

// children: [

// myText(

// text: "Area Dano Full Cream\nMilk Powder Instant",

// color: Colors.black,

// fontWeight: FontWeight.w500,

// fontSize: 16.sp,

// ),

// SizedBox(height: 8.h),

// myText(

// text: "৳200",

// color: Colors.grey,

// fontWeight: FontWeight.w600,

// fontSize: 15.sp,

// ),

// Row(

// children: [

// Padding(

// padding: EdgeInsets.only(top: 10.h),

// child: myText(

// text: "৳182",

// color: Colors.orange,

// fontWeight: FontWeight.w900,

// fontSize: 20.sp,

// ),

// ),

// SizedBox(width: 30.w),

// InkWell(

// onTap: () {},

// child: Container(

// width: 35.w,

// height: 35.h,

// decoration: BoxDecoration(

// color: Colors.redAccent,

// borderRadius: BorderRadius.circular(9.r),

// ),

// child: Icon(

// Icons.remove,

// color: Colors.white,

// size: 20.sp,

// ),

// ),

// ),

// SizedBox(width: 20.w),

// myText(

// text: "1",

// color: Colors.black,

// fontWeight: FontWeight.w500,

// fontSize: 17.sp,

// ),

// SizedBox(width: 20.w),

// InkWell(

// onTap: () {},

// child: Container(

// width: 35.w,

// height: 35.h,

// decoration: BoxDecoration(

// color: Color(0xFF7ECC35),

// borderRadius: BorderRadius.circular(9.r),

// ),

// child: Icon(

// Icons.add,

// color: Colors.white,

// size: 20.sp,

// ),

// ),

// ),

// ],

// ),

// ],

// ),

// ],

// ),

// SizedBox(height: 30.h),

// Row(

// children: [

// Padding(

// padding: EdgeInsets.only(left: 17.w),

// child: Container(

// padding: EdgeInsets.all(10),

// width: 115.w,

// height: 121.h,

// decoration: BoxDecoration(

// color: Colors.white,

// borderRadius: BorderRadius.circular(10.r),

// ),

//

// child: Image.asset("images/nedo.png"),

// ),

// ),

// SizedBox(width: 15.w),

// Column(

// crossAxisAlignment: CrossAxisAlignment.start,

// children: [

// myText(

// text: "Nestie Nido Full Cream\nMilk Power Instant",

// color: Colors.black,

// fontWeight: FontWeight.w500,

// fontSize: 16.sp,

// ),

// SizedBox(height: 8.h),

// myText(

// text: "৳200",

// color: Colors.grey,

// fontWeight: FontWeight.w600,

// fontSize: 15.sp,

// ),

// Row(

// children: [

// Padding(

// padding: EdgeInsets.only(top: 10.h),

// child: myText(

// text: "৳342",

// color: Colors.orange,

// fontWeight: FontWeight.w900,

// fontSize: 20.sp,

// ),

// ),

// SizedBox(width: 30.w),

// InkWell(

// onTap: () {},

// child: Container(

// width: 35.w,

// height: 35.h,

// decoration: BoxDecoration(

// color: Colors.redAccent,

// borderRadius: BorderRadius.circular(9.r),

// ),

// child: Icon(

// Icons.remove,

// color: Colors.white,

// size: 20.sp,

// ),

// ),

// ),

// SizedBox(width: 20.w),

// myText(

// text: "1",

// color: Colors.black,

// fontWeight: FontWeight.w500,

// fontSize: 17.sp,

// ),

// SizedBox(width: 20.w),

// InkWell(

// onTap: () {},

// child: Container(

// width: 35.w,

// height: 35.h,

// decoration: BoxDecoration(

// color: Color(0xFF7ECC35),

// borderRadius: BorderRadius.circular(9.r),

// ),

// child: Icon(

// Icons.add,

// color: Colors.white,

// size: 20.sp,

// ),

// ),

// ),

// ],

// ),

// ],

// ),

// ],

// ),



SizedBox(height: 30.h),

Center(

child: InkWell(

onTap: () {},

child: Container(

width: 343.w,

height: 48.h,

decoration: BoxDecoration(

color: Color(0x4A95D7A5),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "Add More Product",

color: Color(0xFF70B72E),

fontWeight: FontWeight.w500,

fontSize: 18.sp,

),

),

),

),

),

SizedBox(height: 40.h),

Padding(

padding: EdgeInsets.only(left: 17.w),

child: myText(

text: "Expect Data & Time",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 18.sp,

),

),

SizedBox(height: 20.h),

Center(

child: Container(

width: 343.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Row(

children: [

Padding(

padding: EdgeInsets.only(left: 20),

child: Icon(

Icons.date_range_outlined,

color: Colors.black,

),

),

Padding(

padding: EdgeInsets.only(left: 25),

child: myText(

text: "Select Date",

color: Colors.grey,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 20),

child: Icon(

Icons.keyboard_arrow_down,

color: Colors.black,

size: 30,

),

),

],

),

),

),



SizedBox(height: 15.h),



Row(

mainAxisAlignment: MainAxisAlignment.center,

children: [

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "8 AM - 11 AM",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

SizedBox(width: 15.w),

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

border: Border.all(color: Color(0xFF87DD39), width: 3.w),

),

child: Center(

child: myText(

text: "11 AM - 12 AM",

color: Color(0xFF87DD39),

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

SizedBox(width: 15),

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "12 PM - 2 PM",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

],

),

SizedBox(height: 10.h),

Row(

mainAxisAlignment: MainAxisAlignment.center,

children: [

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "2 PM - 4 PM",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

SizedBox(width: 15.w),

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "4 PM - 6 PM",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

SizedBox(width: 15.w),

InkWell(

onTap: () {},

child: Container(

width: 103.w,

height: 52.h,

decoration: BoxDecoration(

color: Color(0x10000000),

borderRadius: BorderRadius.circular(9.r),

),

child: Center(

child: myText(

text: "6 PM - 8 PM",

color: Colors.grey,

fontWeight: FontWeight.w600,

fontSize: 11.sp,

),

),

),

),

],

),

SizedBox(height: 40.h),



Row(

children: [

Padding(

padding: EdgeInsets.only(left: 20.w),

child: myText(

text: "Delivery Location",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 18.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 20.w),

child: myText(

text: "Change",

color: Color(0xFF87DD39),

fontWeight: FontWeight.bold,

fontSize: 18.sp,

),

),

],

),

SizedBox(height: 20.h),



Row(

children: [

Padding(

padding: EdgeInsets.only(left: 15.w),

child: CircleAvatar(

radius: 20.r,

backgroundColor: Color(0xFFE3EAFF),

child: Icon(

Icons.location_on_outlined,

color: Colors.black,

),

),

),

SizedBox(width: 15.w),

myText(

text: "Floor 4, Wakil Tower, Ta 131 Gulshan\nBadda Link Road",

color: Color(0xFF37474F),

fontWeight: FontWeight.w500,

fontSize: 14.sp,

),

],

),



SizedBox(height: 40.h),

Row(

children: [

Padding(

padding: EdgeInsets.only(left: 16.w),

child: myText(

text: "Subtotal",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 16.w),

child: myText(

text: "BDT362",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

],

),

SizedBox(height: 20.h),

Row(

children: [

Padding(

padding: EdgeInsets.only(left: 16.w),

child: myText(

text: "Delivery Charge",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 16.w),

child: myText(

text: "BDT50",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

],

),

SizedBox(height: 20.h),

Row(

children: [

Padding(

padding: EdgeInsets.only(left: 16.w),

child: myText(

text: "Total",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 16.w),

child: myText(

text: "BDT412",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 16.sp,

),

),

],

),



SizedBox(height: 40.h),



Padding(

padding: EdgeInsets.only(left: 20.w),

child: myText(

text: "Payment Method",

color: Colors.black,

fontWeight: FontWeight.w500,

fontSize: 18.sp,

),

),



SizedBox(height: 15.h),



Center(

child: InkWell(

onTap: () {},

child: Container(

width: 342.w,

height: 85.h,

decoration: BoxDecoration(

color: Color(0x4A95D7A5),

borderRadius: BorderRadius.circular(9.r),

),

child: Row(

children: [

Padding(

padding: EdgeInsets.only(left: 20.w),

child: CircleAvatar(

radius: 22.r,

backgroundColor: Color(0xFF5EC401),

child: Icon(

Icons.attach_money,

color: Colors.white,

size: 25.sp,

),

),

),

SizedBox(width: 15.w),

myText(

text: "Tap Here to select your\nPayment Method",

color: Color(0xFF37474F),

fontWeight: FontWeight.w500,

fontSize: 15.sp,

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 20.w),

child: Icon(

Icons.arrow_forward_ios,

color: Colors.black,

size: 25.sp,

),

),

],

),

),

),

),



SizedBox(height: 27.h),



Center(

child: InkWell(

onTap: () {},

child: Container(

width: 343.w,

height: 48.h,

decoration: BoxDecoration(

color: Color(0xFF5EC401),

borderRadius: BorderRadius.circular(9.r),

),

child: Row(

children: [

Padding(

padding: EdgeInsets.only(left: 115.w),

child: myText(

text: "Place Order",

color: Colors.white,

fontWeight: FontWeight.w700,

fontSize: 17.sp,

),

),

Spacer(),

Padding(

padding: EdgeInsets.only(right: 20.w),

child: Icon(

Icons.arrow_forward,

color: Colors.white,

size: 25.sp,

),

),

],

),

),

),

),



SizedBox(height: 25.w),

],

),

),

],

)

);

}

}
 */

/*
هي خليها متناسقة اكتر وخليها تفاعلية import 'package:first_flutter_project/Store/product_details_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';

class MyBagPage extends StatefulWidget {
  const MyBagPage({super.key});

  @override
  State<MyBagPage> createState() => _MyBagPageState();
}

class _MyBagPageState extends State<MyBagPage> {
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

                Row(
                  children: [
                    SizedBox(width: 18.w),
                    myText(
                      text: "My Bag",
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.w, top: 25.h),
                  child: myText(
                    text: "Products",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 17.sp,
                  ),
                ),
                SizedBox(height: 20.h),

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
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ProductDetailsPage(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 16.w),
                          child: Stack(
                            children: [
                              Container(
                                padding: EdgeInsets.all(10),
                                width: 115.w,
                                height: 121.h,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: Image.asset(
                                  "images/dano_sc.png",
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 10.w, bottom: 20.h),
                                child: CircleAvatar(
                                    radius: 23.r,
                                    backgroundColor: Color(0xFFF37A20),
                                    child: myText(
                                      text: "20%\n Off",
                                      color: Colors.white,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12.sp,
                                    )
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 15.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            myText(
                              text: "Area Dano Full Cream\nMilk Powder Instant",
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 16.sp,
                            ),
                            SizedBox(height: 8.h),
                            myText(
                              text: "৳200",
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                              fontSize: 15.sp,
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 10.h),
                                  child: myText(
                                    text: "৳182",
                                    color: Colors.orange,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 20.sp,
                                  ),
                                ),
                                SizedBox(width: 30.w),
                                InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Colors.redAccent,
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                myText(
                                  text: "1",
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.sp,
                                ),
                                SizedBox(width: 20.w),
                                InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF7ECC35),
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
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

                          child: Image.asset("images/nedo.png"),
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
                          Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Row(
                              children: [
                                myText(
                                  text: "৳270",
                                  color: Colors.orange,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 20.sp,
                                ),
                                SizedBox(width: 30.w),
                                InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Colors.redAccent,
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.remove,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 20.w),
                                myText(
                                  text: "1",
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 17.sp,
                                ),
                                SizedBox(width: 20.w),
                                InkWell(
                                  onTap: () {},
                                  child: Container(
                                    width: 35.w,
                                    height: 35.h,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF7ECC35),
                                      borderRadius: BorderRadius.circular(9.r),
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: Colors.white,
                                      size: 20.sp,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )

                        ],
                      ),
                    ],
                  ),
                ),

                // Row(
                //   children: [
                //     Padding(
                //       padding: EdgeInsets.only(left: 17.w),
                //       child: Container(
                //         width: 115.w,
                //         height: 121.h,
                //         decoration: BoxDecoration(
                //           color: Colors.white,
                //           borderRadius: BorderRadius.circular(10.r),
                //         ),
                //
                //         child: Stack(
                //           children: [
                //             Container(
                //               padding: EdgeInsets.all(10),
                //               width: 115.w,
                //               height: 121.h,
                //               decoration: BoxDecoration(
                //                 color: Colors.white,
                //                 borderRadius: BorderRadius.circular(10.r),
                //               ),
                //               child: Image.asset(
                //                 "images/dano_sc.png",
                //                 fit: BoxFit.contain,
                //               ),
                //             ),
                //             Padding(
                //               padding: EdgeInsets.only(right: 10.w, bottom: 20.h),
                //               child: CircleAvatar(
                //                   radius: 23.r,
                //                   backgroundColor: Color(0xFFF37A20),
                //                   child: myText(
                //                     text: "20%\n Off",
                //                     color: Colors.white,
                //                     fontWeight: FontWeight.w400,
                //                     fontSize: 12.sp,
                //                   )
                //               ),
                //             ),
                //           ],
                //         ),
                //       ),
                //     ),
                //     SizedBox(width: 17.w),
                //     Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         myText(
                //           text: "Area Dano Full Cream\nMilk Powder Instant",
                //           color: Colors.black,
                //           fontWeight: FontWeight.w500,
                //           fontSize: 16.sp,
                //         ),
                //         SizedBox(height: 8.h),
                //         myText(
                //           text: "৳200",
                //           color: Colors.grey,
                //           fontWeight: FontWeight.w600,
                //           fontSize: 15.sp,
                //         ),
                //         Row(
                //           children: [
                //             Padding(
                //               padding: EdgeInsets.only(top: 10.h),
                //               child: myText(
                //                 text: "৳182",
                //                 color: Colors.orange,
                //                 fontWeight: FontWeight.w900,
                //                 fontSize: 20.sp,
                //               ),
                //             ),
                //             SizedBox(width: 30.w),
                //             InkWell(
                //               onTap: () {},
                //               child: Container(
                //                 width: 35.w,
                //                 height: 35.h,
                //                 decoration: BoxDecoration(
                //                   color: Colors.redAccent,
                //                   borderRadius: BorderRadius.circular(9.r),
                //                 ),
                //                 child: Icon(
                //                   Icons.remove,
                //                   color: Colors.white,
                //                   size: 20.sp,
                //                 ),
                //               ),
                //             ),
                //             SizedBox(width: 20.w),
                //             myText(
                //               text: "1",
                //               color: Colors.black,
                //               fontWeight: FontWeight.w500,
                //               fontSize: 17.sp,
                //             ),
                //             SizedBox(width: 20.w),
                //             InkWell(
                //               onTap: () {},
                //               child: Container(
                //                 width: 35.w,
                //                 height: 35.h,
                //                 decoration: BoxDecoration(
                //                   color: Color(0xFF7ECC35),
                //                   borderRadius: BorderRadius.circular(9.r),
                //                 ),
                //                 child: Icon(
                //                   Icons.add,
                //                   color: Colors.white,
                //                   size: 20.sp,
                //                 ),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
                // SizedBox(height: 30.h),
                // Row(
                //   children: [
                //     Padding(
                //       padding: EdgeInsets.only(left: 17.w),
                //       child: Container(
                //         padding: EdgeInsets.all(10),
                //         width: 115.w,
                //         height: 121.h,
                //         decoration: BoxDecoration(
                //           color: Colors.white,
                //           borderRadius: BorderRadius.circular(10.r),
                //         ),
                //
                //         child: Image.asset("images/nedo.png"),
                //       ),
                //     ),
                //     SizedBox(width: 15.w),
                //     Column(
                //       crossAxisAlignment: CrossAxisAlignment.start,
                //       children: [
                //         myText(
                //           text: "Nestie Nido Full Cream\nMilk Power Instant",
                //           color: Colors.black,
                //           fontWeight: FontWeight.w500,
                //           fontSize: 16.sp,
                //         ),
                //         SizedBox(height: 8.h),
                //         myText(
                //           text: "৳200",
                //           color: Colors.grey,
                //           fontWeight: FontWeight.w600,
                //           fontSize: 15.sp,
                //         ),
                //         Row(
                //           children: [
                //             Padding(
                //               padding: EdgeInsets.only(top: 10.h),
                //               child: myText(
                //                 text: "৳342",
                //                 color: Colors.orange,
                //                 fontWeight: FontWeight.w900,
                //                 fontSize: 20.sp,
                //               ),
                //             ),
                //             SizedBox(width: 30.w),
                //             InkWell(
                //               onTap: () {},
                //               child: Container(
                //                 width: 35.w,
                //                 height: 35.h,
                //                 decoration: BoxDecoration(
                //                   color: Colors.redAccent,
                //                   borderRadius: BorderRadius.circular(9.r),
                //                 ),
                //                 child: Icon(
                //                   Icons.remove,
                //                   color: Colors.white,
                //                   size: 20.sp,
                //                 ),
                //               ),
                //             ),
                //             SizedBox(width: 20.w),
                //             myText(
                //               text: "1",
                //               color: Colors.black,
                //               fontWeight: FontWeight.w500,
                //               fontSize: 17.sp,
                //             ),
                //             SizedBox(width: 20.w),
                //             InkWell(
                //               onTap: () {},
                //               child: Container(
                //                 width: 35.w,
                //                 height: 35.h,
                //                 decoration: BoxDecoration(
                //                   color: Color(0xFF7ECC35),
                //                   borderRadius: BorderRadius.circular(9.r),
                //                 ),
                //                 child: Icon(
                //                   Icons.add,
                //                   color: Colors.white,
                //                   size: 20.sp,
                //                 ),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //   ],
                // ),

                SizedBox(height: 30.h),
                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 343.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Color(0x4A95D7A5),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Center(
                        child: myText(
                          text: "Add More Product",
                          color: Color(0xFF70B72E),
                          fontWeight: FontWeight.w500,
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                Padding(
                  padding: EdgeInsets.only(left: 17.w),
                  child: myText(
                    text: "Expect Data & Time",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                  ),
                ),
                SizedBox(height: 20.h),
                Center(
                  child: Container(
                    width: 343.w,
                    height: 52.h,
                    decoration: BoxDecoration(
                      color: Color(0x10000000),
                      borderRadius: BorderRadius.circular(9.r),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 20),
                          child: Icon(
                            Icons.date_range_outlined,
                            color: Colors.black,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 25),
                          child: myText(
                            text: "Select Date",
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                            fontSize: 16.sp,
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: EdgeInsets.only(right: 20),
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            color: Colors.black,
                            size: 30,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 15.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Center(
                          child: myText(
                            text: "8 AM - 11 AM",
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                          border: Border.all(color: Color(0xFF87DD39), width: 3.w),
                        ),
                        child: Center(
                          child: myText(
                            text: "11 AM - 12 AM",
                            color: Color(0xFF87DD39),
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Center(
                          child: myText(
                            text: "12 PM - 2 PM",
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Center(
                          child: myText(
                            text: "2 PM - 4 PM",
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Center(
                          child: myText(
                            text: "4 PM - 6 PM",
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    InkWell(
                      onTap: () {},
                      child: Container(
                        width: 103.w,
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: Color(0x10000000),
                          borderRadius: BorderRadius.circular(9.r),
                        ),
                        child: Center(
                          child: myText(
                            text: "6 PM - 8 PM",
                            color: Colors.grey,
                            fontWeight: FontWeight.w600,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 40.h),

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.w),
                      child: myText(
                        text: "Delivery Location",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 18.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 20.w),
                      child: myText(
                        text: "Change",
                        color: Color(0xFF87DD39),
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 15.w),
                      child: CircleAvatar(
                        radius: 20.r,
                        backgroundColor: Color(0xFFE3EAFF),
                        child: Icon(
                          Icons.location_on_outlined,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    myText(
                      text: "Floor 4, Wakil Tower, Ta 131 Gulshan\nBadda Link Road",
                      color: Color(0xFF37474F),
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ],
                ),

                SizedBox(height: 40.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: myText(
                        text: "Subtotal",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: myText(
                        text: "BDT362",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: myText(
                        text: "Delivery Charge",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: myText(
                        text: "BDT50",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: myText(
                        text: "Total",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: myText(
                        text: "BDT412",
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40.h),

                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: myText(
                    text: "Payment Method",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 18.sp,
                  ),
                ),

                SizedBox(height: 15.h),

                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 342.w,
                      height: 85.h,
                      decoration: BoxDecoration(
                        color: Color(0x4A95D7A5),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 20.w),
                            child: CircleAvatar(
                              radius: 22.r,
                              backgroundColor: Color(0xFF5EC401),
                              child: Icon(
                                Icons.attach_money,
                                color: Colors.white,
                                size: 25.sp,
                              ),
                            ),
                          ),
                          SizedBox(width: 15.w),
                          myText(
                            text: "Tap Here to select your\nPayment Method",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w500,
                            fontSize: 15.sp,
                          ),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.black,
                              size: 25.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 27.h),

                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      width: 343.w,
                      height: 48.h,
                      decoration: BoxDecoration(
                        color: Color(0xFF5EC401),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 115.w),
                            child: myText(
                              text: "Place Order",
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 17.sp,
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 25.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 25.w),
              ],
            ),
          ),
        ],
      )
    );
  }
}
 */