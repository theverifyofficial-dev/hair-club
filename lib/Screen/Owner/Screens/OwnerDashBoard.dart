import 'package:flutter/material.dart';
import 'package:hair_club/Model/Shop_model.dart';
import '../../../Custom_widget/Owner/OwnerHeroCard.dart';
import '../../../Custom_widget/Owner/OwnerQuickAction.dart';
import '../../../Custom_widget/Owner/OwnerServiceTile.dart';
import '../../../Custom_widget/Owner/OwnerStaffCard.dart';
import '../../../Custom_widget/Owner/OwnerStatCard.dart';

class OwnerDashboard extends StatefulWidget {

  final ShopModel shop;

  const OwnerDashboard({
    super.key,
    required this.shop,
  });

  @override
  State<OwnerDashboard> createState() => _OwnerDashboardState();
}

class _OwnerDashboardState extends State<OwnerDashboard> {

  int bookings = 0;
  int revenue = 0;
  int staff = 0;
  int services = 0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 300), () {

      if (!mounted) return;

      setState(() {

        bookings = widget.shop.totalBookingCount;

        revenue = widget.shop.totalRevenue;

        staff = widget.shop.barbers.length;

        services = widget.shop.categoryDetails.length;
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              OwnerHeroCard(shop: widget.shop),

              const SizedBox(height: 28),

              Text(

                "Today's Overview",

                style: TextStyle(

                  color: theme.textTheme.bodyLarge?.color,

                  fontSize: 24,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              GridView.count(

                crossAxisCount: 2,

                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 15,

                mainAxisSpacing: 15,

                childAspectRatio: 1.1,

                children: [

                  OwnerStatCard(

                    title: "Total\nBookings",

                    value: bookings,

                    icon: Icons.calendar_month,
                  ),

                  OwnerStatCard(

                    title: "Monthly\nRevenue",

                    value: revenue,

                    isCurrency: true,

                    icon: Icons.payments,
                  ),

                  OwnerStatCard(

                    title: "Staff",

                    value: staff,
                    icon: Icons.people,
                  ),

                  OwnerStatCard(

                    title: "Services",

                    value: services,

                    icon: Icons.content_cut,
                  ),
                ],
              ),


              const SizedBox(height: 35),

              Text(

                "Quick Actions",

                style: TextStyle(

                  color:
                  theme.textTheme.bodyLarge?.color,

                  fontSize: 24,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 18),

              GridView.count(

                crossAxisCount: 2,

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                crossAxisSpacing: 15,

                mainAxisSpacing: 15,

                childAspectRatio: 1.6,

                children: const [

                  OwnerQuickAction(

                    icon: Icons.calendar_month,

                    title: "Bookings",
                  ),

                  OwnerQuickAction(

                    icon: Icons.people,

                    title: "Customers",
                  ),

                  OwnerQuickAction(

                    icon: Icons.content_cut,

                    title: "Services",
                  ),

                  OwnerQuickAction(

                    icon: Icons.edit,

                    title: "Edit Salon",
                  ),
                ],
              ),

              const SizedBox(height: 35),

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  Text(

                    "Salon Staff",

                    style: TextStyle(

                      color: theme
                          .textTheme
                          .bodyLarge
                          ?.color,

                      fontSize: 24,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  TextButton(

                    onPressed: () {},

                    child: const Text("View All"),
                  )
                ],
              ),

              const SizedBox(height: 15),

              SizedBox(

                height: 185,

                child: ListView.separated(

                  scrollDirection: Axis.horizontal,

                  itemCount: widget.shop.barbers.length,

                  separatorBuilder: (_, __) =>
                  const SizedBox(width: 15),

                  itemBuilder: (_, index) {

                    return OwnerStaffCard(

                      barber:
                      widget.shop.barbers[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              Row(

                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,

                children: [

                  Text(

                    "Available Services",

                    style: TextStyle(

                      color: theme
                          .textTheme
                          .bodyLarge
                          ?.color,

                      fontSize: 24,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  TextButton(

                    onPressed: () {},

                    child: const Text("View All"),
                  )
                ],
              ),

              const SizedBox(height: 15),

              ListView.separated(

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                itemCount:
                widget.shop.categoryDetails.length > 3
                    ? 3
                    : widget.shop.categoryDetails.length,

                separatorBuilder: (_, __) =>
                const SizedBox(height: 12),

                itemBuilder: (_, index) {

                  return OwnerServiceTile(

                    service:
                    widget.shop.categoryDetails[index],
                  );
                },
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}