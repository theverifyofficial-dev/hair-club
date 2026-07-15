import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';

import '../../Admin/Shop_form.dart';

class RegisterSalonScreen extends StatelessWidget {

  final VoidCallback onRefresh;

  const RegisterSalonScreen({
    super.key,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(24),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Container(

                height: 120,
                width: 120,

                decoration: BoxDecoration(

                  gradient: const LinearGradient(

                    colors: [

                      Color(0xffD4A537),

                      Color(0xffE6C15A),
                    ],
                  ),

                  shape: BoxShape.circle,
                ),

                child: const Icon(

                  Icons.storefront,

                  size: 60,

                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 35),

              Text(

                "Welcome Partner 👋",

                style: TextStyle(

                  color: theme.textTheme.bodyLarge?.color,

                  fontSize: 30,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Text(

                "Register your salon to start receiving online appointments and manage your business effortlessly.",

                textAlign: TextAlign.center,

                style: TextStyle(

                  color: theme.hintColor,

                  height: 1.5,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),

              feature(Icons.calendar_month, "Online Bookings"),

              feature(Icons.people, "Manage Customers"),

              feature(Icons.content_cut, "Manage Staff"),

              feature(Icons.analytics, "Business Dashboard"),

              const Spacer(),

              SizedBox(

                width: double.infinity,

                height: 58,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(

                    backgroundColor: AppColors.primary,

                    shape: RoundedRectangleBorder(

                      borderRadius:
                      BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder: (_) =>
                        const AddShopScreen(),
                      ),

                    ).then((_) {

                      onRefresh();
                    });
                  },

                  child: const Text(

                    "Register My Salon",

                    style: TextStyle(

                      color: Colors.black,

                      fontWeight: FontWeight.bold,

                      fontSize: 17,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget feature(
      IconData icon,
      String title,
      ) {

    return Padding(

      padding: const EdgeInsets.only(bottom: 18),

      child: Row(

        children: [

          Container(

            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(

              color: AppColors.primary.withOpacity(.15),

              borderRadius:
              BorderRadius.circular(14),
            ),

            child: Icon(

              icon,

              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 18),

          Text(

            title,

            style: const TextStyle(

              fontSize: 16,

              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }
}