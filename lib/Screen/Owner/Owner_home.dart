import 'package:flutter/material.dart';
import 'package:hair_club/Service/Auth_service.dart';

class OwnerHomeScreen extends StatelessWidget {
  const OwnerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        centerTitle: true,

        title: Text(
          "Salon Dashboard",

          style: TextStyle(
            color: theme.textTheme.bodyLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(

            onPressed: (){
              AuthService.logout(context);
            },

            icon: const Icon(
              Icons.logout,
              color: Colors.red,
            ),
          )
        ],
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// HEADER CARD

            Container(

              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(

                color: theme.cardColor,

                borderRadius: BorderRadius.circular(26),

                boxShadow: [

                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),

              child: Row(

                children: [

                  Container(

                    height: 72,
                    width: 72,

                    decoration: BoxDecoration(

                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFD4A537),
                          Color(0xFFE6C15A),
                        ],
                      ),

                      shape: BoxShape.circle,

                      boxShadow: [

                        BoxShadow(
                          color: const Color(0xFFD4A537)
                              .withOpacity(0.25),

                          blurRadius: 15,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.store,
                      color: Colors.black,
                      size: 36,
                    ),
                  ),

                  const SizedBox(width: 18),

                  Expanded(

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Royal Hair Studio",

                          style: TextStyle(
                            color: theme.textTheme.bodyLarge?.color,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "Salon Owner Dashboard",

                          style: TextStyle(
                            color: theme.hintColor,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// STATS

            Row(

              children: [

                Expanded(
                  child: dashboardCard(
                    context: context,
                    title: "Today's Booking",
                    value: "24",
                    icon: Icons.calendar_month,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: dashboardCard(
                    context: context,
                    title: "Revenue",
                    value: "₹12k",
                    icon: Icons.currency_rupee,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(

              children: [

                Expanded(
                  child: dashboardCard(
                    context: context,
                    title: "Customers",
                    value: "180",
                    icon: Icons.people,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: dashboardCard(
                    context: context,
                    title: "Rating",
                    value: "4.9",
                    icon: Icons.star,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 35),

            /// QUICK ACTIONS TITLE

            Text(
              "Quick Actions",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            actionTile(
              context: context,
              icon: Icons.add,
              title: "Add Services",
            ),

            actionTile(
              context: context,
              icon: Icons.people,
              title: "Manage Staff",
            ),

            actionTile(
              context: context,
              icon: Icons.history,
              title: "Booking History",
            ),

            actionTile(
              context: context,
              icon: Icons.analytics,
              title: "Analytics",
            ),

            const SizedBox(height: 30),

            /// RECENT BOOKINGS TITLE

            Text(
              "Recent Bookings",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            bookingCard(
              context: context,
              customer: "Rahul Sharma",
              service: "Haircut + Beard",
              time: "4:30 PM",
            ),

            bookingCard(
              context: context,
              customer: "Aman Gupta",
              service: "Facial",
              time: "6:00 PM",
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard({
    required BuildContext context,
    required String title,
    required String value,
    required IconData icon,
  }) {

    final theme = Theme.of(context);

    return Container(

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        crossAxisAlignment: CrossAxisAlignment.start,

        children: [

          Container(

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color: const Color(0xFFD4A537)
                  .withOpacity(0.12),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(
              icon,
              color: const Color(0xFFD4A537),
              size: 28,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            value,

            style: TextStyle(
              color: theme.textTheme.bodyLarge?.color,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,

            style: TextStyle(
              color: theme.hintColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget actionTile({
    required BuildContext context,
    required IconData icon,
    required String title,
  }) {

    final theme = Theme.of(context);

    return Padding(

      padding: const EdgeInsets.only(bottom: 16),

      child: Container(

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(

          color: theme.cardColor,

          borderRadius: BorderRadius.circular(20),

          boxShadow: [

            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Row(

          children: [

            Container(

              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(

                color: const Color(0xFFD4A537)
                    .withOpacity(0.1),

                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(
                icon,
                color: const Color(0xFFD4A537),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(

              child: Text(

                title,

                style: TextStyle(
                  color: theme.textTheme.bodyLarge?.color,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Icon(
              Icons.arrow_forward_ios,
              color: theme.hintColor,
              size: 18,
            )
          ],
        ),
      ),
    );
  }

  Widget bookingCard({
    required BuildContext context,
    required String customer,
    required String service,
    required String time,
  }) {

    final theme = Theme.of(context);

    return Container(

      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(

        children: [

          Container(

            height: 56,
            width: 56,

            decoration: const BoxDecoration(
              color: Color(0xFFD4A537),
              shape: BoxShape.circle,
            ),

            child: const Icon(
              Icons.person,
              color: Colors.black,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  customer,

                  style: TextStyle(
                    color: theme.textTheme.bodyLarge?.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  service,

                  style: TextStyle(
                    color: theme.hintColor,
                  ),
                ),
              ],
            ),
          ),

          Text(
            time,

            style: const TextStyle(
              color: Color(0xFFD4A537),
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }
}