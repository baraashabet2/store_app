import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../Widgets/myText.dart';
import 'more_page.dart';

class OrdersHistoryPage extends StatefulWidget {
  const OrdersHistoryPage({super.key});

  @override
  State<OrdersHistoryPage> createState() => _OrdersHistoryPageState();
}

class _OrdersHistoryPageState extends State<OrdersHistoryPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> orders = [
    {
      "id": "#345",
      "status": "Delivered",
      "statusColor": Color(0xFF5EC401),
      "date": "October 26, 2014",
      "price": "৳700",
    },
    {
      "id": "#345",
      "status": "Cancelled",
      "statusColor": Colors.red,
      "date": "October 14, 2016",
      "price": "৳452",
    },
    {
      "id": "#345",
      "status": "Delivered",
      "statusColor": Color(0xFF5EC401),
      "date": "July 26, 2017",
      "price": "৳281",
    },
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
                    text: "Orders",
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ],
              ),
              SizedBox(height: 28.h),

              TabBar(
                controller: tabController,
                labelColor: Color(0xFF5EC401),
                unselectedLabelColor: Colors.grey,
                indicator: UnderlineTabIndicator(
                  borderSide: BorderSide(color: Color(0xFF5EC401), width: 4.w),
                  insets: EdgeInsets.symmetric(horizontal: 80.w),
                ),
                labelStyle: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500,
                ),
                tabs: const [
                  Tab(text: "Ongoing"),
                  Tab(text: "History"),
                ],
              ),

              Expanded(
                child: TabBarView(
                  controller: tabController,
                  children: [
                    Center(child: Text("Ongoing")),

                    ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      itemCount: orders.length,
                      itemBuilder: (context, index) {
                        var order = orders[index];
                        return Container(
                          height: 100.h,
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: Color(0xF000000),
                                width: 2.w,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 25.r,
                                backgroundColor: Color(0xFFF37A20),
                                child: Image.asset(
                                  "images/bagg.png",
                                  fit: BoxFit.fill,
                                  width: 25.w,
                                  height: 25.w,
                                ),
                              ),
                              SizedBox(width: 19.w),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  myText(
                                    text: "Order ${order["id"]}",
                                    color: Color(0xFF37474F),
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16.sp,
                                  ),
                                  SizedBox(height: 2.h),
                                  myText(
                                    text: order["status"],
                                    color: order["statusColor"],
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.sp,
                                  ),
                                  SizedBox(height: 2.h),
                                  myText(
                                    text: order["date"],
                                    color: Color(0xF537474F),
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12.sp,
                                  ),
                                ],
                              ),
                              Spacer(),
                              myText(
                                text: order["price"],
                                color: Color(0xFFF37A20),
                                fontWeight: FontWeight.w600,
                                fontSize: 20.sp,
                              ),
                            ],
                          ),
                        );
                      },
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
