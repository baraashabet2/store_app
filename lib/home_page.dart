
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'Widgets/myText.dart';
import 'category_page.dart';
import 'my_bag_page.dart';
import 'more_page.dart';
import 'notifications_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Map<String, String>> categories = [
    {"title": "Fruits & Vegetables", "image": "images/gv1.png"},
    {"title": "Breakfast", "image": "images/gv2.png"},
    {"title": "Beverages", "image": "images/gv3.png"},
    {"title": "Meat & Fish", "image": "images/gv4.png"},
    {"title": "Snacks", "image": "images/gv5.png"},
    {"title": "Dairy", "image": "images/gv6.png"},
  ];

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      _buildHomeContent(),
      const CategoryPage(),
      const MyBagPage(),
      const MorePage(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: ClipRRect(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.white,
            elevation: 0,
            currentIndex: _currentIndex,
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: false,
            showUnselectedLabels: false,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: [
              _buildNavItem(Icons.home_outlined, 0),
              _buildNavItem(Icons.dashboard_outlined, 1),
              _buildNavItem(Icons.shopping_bag_outlined, 2),
              _buildNavItem(Icons.menu, 3),
            ],
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem _buildNavItem(IconData icon, int index) {
    return BottomNavigationBarItem(
      label: "",
      icon: Container(
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _currentIndex == index
              ? Color(0xFF5EC401)
              : Colors.transparent,
        ),
        child: Icon(
          icon,
          size: 25.sp,
          color: _currentIndex == index ? Colors.white : Color(0xFF37474F),
        ),
      ),
    );
  }

  Widget _buildHomeContent() {
    return Stack(
      children: [
        Image.asset(
          "images/bakg.png",
          fit: BoxFit.cover,
          height: double.infinity,
          width: double.infinity,
        ),
        SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 51.h),

              Row(
                children: [
                  SizedBox(width: 18.w),
                  myText(
                    text: "Grocery Plus",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(right: 15.5.w),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const NotificationsPage(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.notifications_none_outlined,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 9.sp),

              Padding(
                padding: EdgeInsets.only(top: 15.5.h),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.h),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 25.r,
                        backgroundColor: Color(0xFF87DD39),
                        child: Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(width: 11.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            text: "Your Location",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w400,
                            fontSize: 11.sp,
                          ),
                          SizedBox(height: 1.h),
                          myText(
                            text: "32 Llanberis Close, Tonteg, CF38 1HR",
                            color: Color(0xFF37474F),
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                          ),
                        ],
                      ),
                      Spacer(),
                      Icon(Icons.arrow_forward_ios, size: 20.sp),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24.h),

              SizedBox(
                width: 335.w,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: "Search Anything",
                    hintStyle: TextStyle(fontSize: 16.sp, color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Colors.black),
                    filled: true,
                    fillColor: Color(0xFFF0F1F2),
                    contentPadding: EdgeInsets.symmetric(vertical: 18.h),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15.r),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 34.h),

              GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.w, // مسافة أفقية متناسقة
                  mainAxisSpacing: 16.h, // مسافة رأسية متناسقة
                  childAspectRatio:
                      0.85, // زيادة الطول قليلاً لاستيعاب الصورة الكبيرة
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final item = categories[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.r), // زوايا أنعم
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.04), // ظل أخف وأرقى
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // تكبير الصورة باستخدام Expanded لتأخذ المساحة المتاحة
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: EdgeInsets.all(
                              12.w,
                            ), // مسافة داخلية للصورة
                            child: Image.asset(
                              item["image"]!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        // اسم القسم في الأسفل
                        Expanded(
                          flex: 1,
                          child: Container(
                            alignment: Alignment.topCenter,
                            padding: EdgeInsets.symmetric(horizontal: 8.w),
                            child: Text(
                              item["title"]!,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.sp, // تكبير الخط قليلاً
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF37474F),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ],
    );
  }
}

