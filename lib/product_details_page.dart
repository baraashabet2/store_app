import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'my_bag_page.dart';

class ProductDetailsPage extends StatefulWidget {
  const ProductDetailsPage({super.key});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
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
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: IconButton(onPressed: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyBagPage(),
                          ),
                        );
                      }, icon: Icon(Icons.arrow_back, size: 24.sp,)),
                    ),
                    SizedBox(width: 18.w),
                    myText(
                      text: "Product Details",
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20.sp,
                    ),
                  ],
                ),
                SizedBox(height: 19.h),
                Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 10.h),
                    child: Container(
                      width: 294.w,
                      height: 308.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                      child: Image.asset("images/dano.png", fit: BoxFit.fill),
                    ),
                  ),
                ),
                SizedBox(height: 50.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: Container(
                        width: 66.w,
                        height: 66.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(9.r),
                          border: Border.all(
                            color: Color(0xFF87DD39),
                            width: 3,
                          ),
                        ),
                        child: Image.asset(
                          "images/remove2.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 26.w),
                    Container(
                      width: 66.w,
                      height: 66.h,
                      child: Image.asset(
                        "images/remove.png",
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 36.h),
                Padding(
                  padding: EdgeInsets.only(left: 16.w),
                  child: myText(
                    text: "Aria DANO Full Cream Milk Powder\ninstant",
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 20.sp,
                  ),
                ),

                SizedBox(height: 16.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 16.w),
                      child: myText(
                        text: "1 KG",
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 29.sp,
                      ),
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(right: 16.w),
                      child: myText(
                        text: "৳182",
                        color: Color(0xFF87DD39),
                        fontWeight: FontWeight.w900,
                        fontSize: 29.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.w),
                      child: Image.asset(
                        "images/icon1.png",
                        width: 20.w,
                        height: 20.h,
                      ),
                    ),
                    SizedBox(width: 9.w),

                    myText(
                      text: "Dairy Products",
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ],
                ),
                SizedBox(height: 30.h),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.w, bottom: 65.h),
                      child: Icon(Icons.menu, size: 24.sp),
                    ),
                    SizedBox(width: 9.w),

                    myText(
                      text:
                          "Et quidem faciunt, ut summum\nborum sit extemum at rationibus\nconquisitis do volptato Sed uy\nsummum bonum sit id.",
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ],
                ),
                SizedBox(height: 40.h),

                Padding(
                  padding: EdgeInsets.only(left: 17.w),
                  child: myText(
                    text: "You can also check this items",
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                  ),
                ),

                SizedBox(height: 45.h),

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
                        padding: EdgeInsets.only(left: 20.w),
                        child: Container(
                          padding: EdgeInsets.all(10),
                          width: 115.w,
                          height: 121.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.r),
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
                            borderRadius: BorderRadius.circular(10.r),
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

                SizedBox(height: 40.h),

                InkWell(
                  onTap: () {},
                  child: Center(
                    child: Container(
                      width: 325.w,
                      height: 50.h,
                      decoration: BoxDecoration(
                        color: Color(0xFF87DD39),
                        borderRadius: BorderRadius.circular(9.r),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 115.w),
                            child: myText(
                              text: "Add to Bag",
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 17.sp,
                            ),
                          ),
                          // SizedBox(width: 20.w,),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(right: 20.w),
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                              size: 25.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 50.w),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
