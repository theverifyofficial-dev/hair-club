import 'package:flutter/material.dart';
import 'package:hair_club/Screen/Admin/Shop_form.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:animated_flip_counter/animated_flip_counter.dart';
import '../../Custom_widget/App_shimmer.dart';
import '../../Utilites/App_Color.dart';
import 'Data/Customer.dart';
import 'Data/Service.dart';
import 'Data/Shop.dart';
import 'Data/bookings.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  Map<String, dynamic> dashboardData = {};

  bool isLoading = true;

  List bookings = [];

  List todayBookings = [];

  int monthlyBookings = 0;

  List services = [];

  bool isLoadingServices = true;

  @override
  void initState() {

    super.initState();

    getDashboardCount();
    loadBookings();
    loadServices();


  }

  Future<void> getDashboardCount() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/count_api_for_Saloon.php",
        ),
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true) {

        dashboardData = data["data"];
      }

    } catch (e) {

      debugPrint(e.toString());

    } finally {

      if (mounted) {

        setState(() {

          isLoading = false;
        });
      }
    }
  }

  Future<void> loadBookings() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_booking.php",
        ),
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true) {

        bookings = data["data"];

        final now = DateTime.now();

        todayBookings = bookings.where((booking) {

          final bookingDate = DateTime.parse(
            booking["booking_date"],
          );

          return bookingDate.year == now.year &&
              bookingDate.month == now.month &&
              bookingDate.day == now.day;

        }).toList();

        monthlyBookings = bookings.where((booking) {

          final bookingDate = DateTime.parse(
            booking["booking_date"],
          );

          return bookingDate.year == now.year &&
              bookingDate.month == now.month;

        }).length;
      }

    } catch (e) {

      debugPrint(e.toString());
    }

    if (mounted) {

      setState(() {});
    }
  }

  Future<void> loadServices() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_services.php",
        ),
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true) {

        services = data["data"];
      }

    } catch (e) {

      debugPrint(e.toString());

    } finally {

      if (mounted) {

        setState(() {

          isLoadingServices = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final screenWidth =
        MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      body: RefreshIndicator(

        onRefresh: () async {

          await Future.wait([

            getDashboardCount(),

            loadBookings(),

            loadServices(),
          ]);
        },
        child: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              /// HEADER

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(

                        "Hello Admin 👋",

                        style: TextStyle(

                          color: theme
                              .textTheme
                              .bodyLarge
                              ?.color,

                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(

                        "Manage Hair Club Business",

                        style: TextStyle(
                          color: theme.hintColor,
                        ),
                      ),
                    ],
                  ),

                  Container(

                    height: 55,
                    width: 55,

                    decoration: BoxDecoration(

                      color: const Color(0xFFD4A537),

                      borderRadius:
                      BorderRadius.circular(18),
                    ),

                    child: const Icon(
                      Icons.person,
                      color: Colors.black,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 30),

              /// REVENUE CARD

              Container(

                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color: Theme.of(context).cardColor,

                  borderRadius: BorderRadius.circular(24),
                ),

                child: Row(

                  children: [

                    Container(

                      padding: const EdgeInsets.all(14),

                      decoration: BoxDecoration(

                        color: AppColors.primary.withOpacity(.15),

                        shape: BoxShape.circle,
                      ),

                      child: const Icon(

                        Icons.calendar_month,

                        color: AppColors.primary,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          const Text(

                            "This Month",

                            style: TextStyle(

                              fontWeight: FontWeight.bold,

                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(

                            "$monthlyBookings Bookings",

                            style: TextStyle(

                              color:
                              Theme.of(context).hintColor,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text(

                      monthlyBookings.toString(),

                      style: const TextStyle(

                        fontSize: 34,

                        fontWeight: FontWeight.bold,

                        color: AppColors.primary,
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// STATS



              GridView.count(

                crossAxisCount: 2,

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 15,

                mainAxisSpacing: 15,

                childAspectRatio:
                screenWidth < 360
                    ? 1.15
                    : screenWidth < 420
                    ? 1.25
                    : 1.5,

                children: [

                  DashboardCard(

                    title: "Customers",

                    value: dashboardData["total_customer"] ?? 0,

                    icon: Icons.people,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminCustomerScreen(),
                        ),
                      );
                    },
                  ),

                  DashboardCard(

                    title: "Bookings",

                    value: dashboardData["total_booking"] ?? 0,

                    icon: Icons.calendar_month,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminBookingScreen(),
                        ),
                      );
                    },
                  ),

                  DashboardCard(

                    title: "Services",

                    value: dashboardData["total_service"] ?? 0,

                    icon: Icons.content_cut,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminServiceScreen(),
                        ),
                      );
                    },
                  ),

                  DashboardCard(

                    title: "Salons",

                    value: dashboardData["total_shop"] ?? 0,

                    icon: Icons.storefront,

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminSalonScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),

              /// QUICK ACTIONS

              Text(

                "Quick Actions",

                style: TextStyle(

                  color:
                  theme.textTheme.bodyLarge?.color,

                  fontSize: 22,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  /// Add Shop

                  GestureDetector(

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AddShopScreen(),
                        ),
                      );
                    },

                    child: const ActionCard(

                      title: "Add Shop",

                      icon: Icons.storefront,
                    ),
                  ),

                  /// Services

                  GestureDetector(

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminServiceScreen(),
                        ),
                      );
                    },

                    child: const ActionCard(

                      title: "Services",

                      icon: Icons.content_cut,
                    ),
                  ),

                  /// Salons

                  GestureDetector(

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminSalonScreen(),
                        ),
                      );
                    },

                    child: const ActionCard(

                      title: "Salons",

                      icon: Icons.store,
                    ),
                  ),

                  /// Customers

                  GestureDetector(

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminCustomerScreen(),
                        ),
                      );
                    },

                    child: const ActionCard(

                      title: "Customers",

                      icon: Icons.people,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// TODAY BOOKINGS

              sectionTitle(
                context,
                "Today's Bookings",
              ),

              const SizedBox(height: 15),

              todayBookings.isEmpty

                  ? Container(

                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(

                  color: Theme.of(context).cardColor,

                  borderRadius: BorderRadius.circular(22),
                ),

                child: const Center(

                  child: Column(

                    children: [

                      Icon(
                        Icons.event_busy,
                        size: 60,
                        color: AppColors.primary,
                      ),

                      SizedBox(height: 15),

                      Text(

                        "No Bookings Today",

                        style: TextStyle(

                          fontSize: 18,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              )

                  : ListView.separated(

                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                itemCount: todayBookings.length,

                separatorBuilder: (_, __) =>
                const SizedBox(height: 15),

                itemBuilder: (_, index) {

                  final booking = todayBookings[index];

                  final customer =
                  booking["customer_details"];

                  final shop =
                  booking["shop_details"];

                  final services =
                  booking["service_details"] as List;

                  final serviceNames =
                  services
                      .map((e) => e["service_name"])
                      .join(", ");

                  return BookingCard(

                    name:
                    customer["FullName"],

                    service:
                    serviceNames,

                    time:
                    booking["booking_time"],

                    salon:
                    shop["shop_name"],

                    amount:
                    booking["total_amount"],

                    status:
                    booking["booking_status"],
                  );
                },
              ),

              const SizedBox(height: 30),

              /// TOP SERVICES

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  sectionTitle(
                    context,
                    "Available Services",
                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const AdminServiceScreen(),
                        ),
                      );
                    },

                    child: const Text("View All"),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              isLoadingServices

                  ? const AppShimmerList(

                itemCount: 4,

                height: 70,
              )

                  : ListView.separated(

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                itemCount: services.length > 3
                    ? 3
                    : services.length,
                separatorBuilder: (_, __) =>
                const SizedBox(height: 10),

                itemBuilder: (_, index) {

                  return ServiceTile(

                    service: services[index],
                  );
                },
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget sectionTitle(
      BuildContext context,
      String title,
      ) {

    return Text(

      title,

      style: TextStyle(

        color:
        Theme.of(context).textTheme.bodyLarge?.color,

        fontSize: 22,

        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class DashboardCard extends StatelessWidget {

  final String title;
  final int value;
  final IconData icon;
  final VoidCallback? onTap;


  const DashboardCard({

    super.key,

    required this.title,

    required this.value,

    required this.icon,
    this.onTap,

  });

  @override
  Widget build(BuildContext context) {

    final width =
        MediaQuery.of(context).size.width;

    final isSmall =
        width < 360;

    return InkWell(

        borderRadius: BorderRadius.circular(22),

        onTap: onTap,

        child: Container(

          padding: EdgeInsets.all(
            isSmall ? 14 : 18,
          ),

          decoration: BoxDecoration(

            color: Theme.of(context).cardColor,

            borderRadius:
            BorderRadius.circular(22),
          ),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Icon(

                icon,

                size: isSmall ? 22 : 28,

                color:
                const Color(0xFFD4A537),
              ),

              FittedBox(

                fit: BoxFit.scaleDown,

                child: AnimatedFlipCounter(

                  value: value,

                  duration: const Duration(milliseconds: 800),

                  textStyle: TextStyle(

                    fontSize: isSmall ? 22 : 28,

                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(

                title,

                maxLines: 2,

                overflow:
                TextOverflow.ellipsis,

                style: TextStyle(

                  fontSize:
                  isSmall ? 12 : 14,
                ),
              ),
            ],
          ),
        ));
  }
}

class ActionCard extends StatelessWidget {

  final String title;
  final IconData icon;

  const ActionCard({

    super.key,

    required this.title,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 78,

      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(

        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(

        children: [

          Icon(
            icon,
            color: const Color(0xFFD4A537),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class BookingCard extends StatelessWidget {

  final String name;
  final String service;
  final String salon;
  final String time;
  final String amount;
  final String status;

  const BookingCard({

    super.key,

    required this.name,

    required this.service,

    required this.salon,

    required this.time,

    required this.amount,

    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);


    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius:
        BorderRadius.circular(22),
      ),

      child: Row(

        children: [

          CircleAvatar(

            radius: 26,

            backgroundColor:
            AppColors.primary,

            child: Text(

              name[0],

              style: const TextStyle(

                color: Colors.black,

                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  name,

                  style: const TextStyle(

                    fontWeight: FontWeight.bold,

                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 4),

                Text(

                  salon,

                  style: TextStyle(

                    color: theme.hintColor,
                  ),
                ),

                const SizedBox(height: 6),

                Text(

                  service,

                  maxLines: 1,

                  overflow:
                  TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.end,

            children: [

              Text(

                time,

                style: const TextStyle(

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(

                "₹$amount",

                style: const TextStyle(

                  color: AppColors.primary,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Container(

                padding:
                const EdgeInsets.symmetric(

                  horizontal: 10,

                  vertical: 4,
                ),

                decoration: BoxDecoration(

                  color: Colors.orange
                      .withOpacity(.15),

                  borderRadius:
                  BorderRadius.circular(30),
                ),

                child: Text(

                  status,

                  style: const TextStyle(

                    color: Colors.orange,

                    fontWeight: FontWeight.bold,

                    fontSize: 12,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {

  final Map service;

  const ServiceTile({

    super.key,

    required this.service,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final isMen = service["gender"]
        .toString()
        .toLowerCase() ==
        "men";

    return Container(

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius:
        BorderRadius.circular(18),
      ),

      child: Row(

        children: [

          ClipRRect(

            borderRadius:
            BorderRadius.circular(12),

            child: Image.network(

              "https://verifyrealestateandservices.in/saloon/${service["service_image"]}",

              width: 55,

              height: 55,

              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  service["service_name"],

                  style: const TextStyle(

                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(

                  "Service #${service["id"]}",

                  style: TextStyle(

                    color: theme.hintColor,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Container(

            padding:
            const EdgeInsets.symmetric(

              horizontal: 12,

              vertical: 6,
            ),

            decoration: BoxDecoration(

              color: isMen

                  ? Colors.blue.withOpacity(.12)

                  : Colors.pink.withOpacity(.12),

              borderRadius:
              BorderRadius.circular(20),
            ),

            child: Text(

              service["gender"],

              style: TextStyle(

                color: isMen

                    ? Colors.blue

                    : Colors.pink,

                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}