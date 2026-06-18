import 'package:flutter/material.dart';
import 'package:hair_club/Screen/Admin/Shop_form.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final screenWidth =
        MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(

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

                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(

                  borderRadius:
                  BorderRadius.circular(28),

                  gradient: const LinearGradient(

                    colors: [

                      Color(0xFFD4A537),

                      Color(0xFFE6C15A),
                    ],
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    const Text(

                      "Monthly Revenue",

                      style: TextStyle(

                        color: Colors.black87,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(

                      "₹24,850",

                      style: TextStyle(

                        color: Colors.black,

                        fontSize: 38,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(

                      padding:
                      const EdgeInsets.symmetric(

                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(

                        color: Colors.black,

                        borderRadius:
                        BorderRadius.circular(12),
                      ),

                      child: const Text(

                        "+18% This Month",

                        style: TextStyle(

                          color:
                          Color(0xFFD4A537),
                        ),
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

        children: const [

          DashboardCard(
            title: "Customers",
            value: "156",
            icon: Icons.people,
          ),

          DashboardCard(
            title: "Bookings",
            value: "48",
            icon: Icons.calendar_month,
          ),

          DashboardCard(
            title: "Services",
            value: "18",
            icon: Icons.content_cut,
          ),

          DashboardCard(
            title: "Categories",
            value: "7",
            icon: Icons.category,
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

                  GestureDetector(

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(
                          builder: (_) => const AddShopScreen(),
                        ),
                      );
                    },

                    child: const ActionCard(
                      title: "Add Shop",
                      icon: Icons.storefront,
                    ),
                  ),

                  ActionCard(
                    title: "Category",
                    icon: Icons.category,
                  ),

                  ActionCard(
                    title: "Banner",
                    icon: Icons.image,
                  ),

                  ActionCard(
                    title: "Users",
                    icon: Icons.people,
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

              const BookingCard(
                name: "Rahul Sharma",
                service: "Haircut + Beard",
                time: "10:00 AM",
              ),

              const SizedBox(height: 12),

              const BookingCard(
                name: "Aman Gupta",
                service: "Hair Color",
                time: "11:30 AM",
              ),

              const SizedBox(height: 12),

              const BookingCard(
                name: "Pawan Gupta",
                service: "Facial + Spa",
                time: "02:00 PM",
              ),

              const SizedBox(height: 30),

              /// TOP SERVICES

              sectionTitle(
                context,
                "Top Services",
              ),

              const SizedBox(height: 15),

              const ServiceTile(
                title: "Hair Cut & Style",
              ),

              const ServiceTile(
                title: "Beard & Shave",
              ),

              const ServiceTile(
                title: "Hair Color",
              ),

              const ServiceTile(
                title: "Spa Massage",
              ),

              const SizedBox(height: 100),
            ],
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
  final String value;
  final IconData icon;

  const DashboardCard({

    super.key,

    required this.title,

    required this.value,

    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    final width =
        MediaQuery.of(context).size.width;

    final isSmall =
        width < 360;

    return Container(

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

            child: Text(

              value,

              maxLines: 1,

              style: TextStyle(

                fontSize:
                isSmall ? 22 : 28,

                fontWeight:
                FontWeight.bold,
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
    );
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
  final String time;

  const BookingCard({

    super.key,

    required this.name,

    required this.service,

    required this.time,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(

        children: [

          const CircleAvatar(

            backgroundColor:
            Color(0xFFD4A537),

            child: Icon(
              Icons.person,
              color: Colors.black,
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
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                Text(service),
              ],
            ),
          ),

          Text(time),
        ],
      ),
    );
  }
}

class ServiceTile extends StatelessWidget {

  final String title;

  const ServiceTile({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return ListTile(

      contentPadding: EdgeInsets.zero,

      leading: const Icon(
        Icons.content_cut,
        color: Color(0xFFD4A537),
      ),

      title: Text(title),
    );
  }
}