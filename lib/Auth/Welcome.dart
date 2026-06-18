import 'package:flutter/material.dart';
import 'package:hair_club/Auth/Login.dart';
import 'package:hair_club/Custom_widget/button.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final isDark =
        Theme.of(context).brightness
            == Brightness.dark;

    return Scaffold(

      backgroundColor:
      Theme.of(context)
          .scaffoldBackgroundColor,

      body: Stack(

        children: [

          /// BACKGROUND DESIGN

          Positioned(
            top: -120,
            right: -80,

            child: Container(

              height: 300,
              width: 300,

              decoration: BoxDecoration(

                shape: BoxShape.circle,

                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withOpacity(0.15),
              ),
            ),
          ),

          Positioned(
            bottom: -150,
            left: -120,

            child: Container(

              height: 320,
              width: 320,

              decoration: BoxDecoration(

                shape: BoxShape.circle,

                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withOpacity(0.08),
              ),
            ),
          ),

          /// CONTENT

          SafeArea(

            child: SingleChildScrollView(

              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.all(24),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  const SizedBox(height: 20),

                  /// LOGO

                  Container(

                    height: 85,
                    width: 85,

                    decoration: BoxDecoration(

                      gradient: const LinearGradient(

                        colors: [

                          Color(0xFFD4A537),

                          Color(0xFFE8C766),
                        ],
                      ),

                      shape: BoxShape.circle,

                      boxShadow: [

                        BoxShadow(

                          color: Theme.of(context)
                              .colorScheme
                              .primary
                              .withOpacity(0.35),

                          blurRadius: 25,

                          spreadRadius: 2,
                        )
                      ],
                    ),

                    child: const Center(

                      child: Text(

                        "HC",

                        style: TextStyle(

                          color: Colors.black,

                          fontSize: 34,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 80),

                  /// MINI TAG

                  Container(

                    padding:
                    const EdgeInsets.symmetric(

                      horizontal: 16,

                      vertical: 8,
                    ),

                    decoration: BoxDecoration(

                      color: isDark
                          ? Colors.white10
                          : Colors.black12,

                      borderRadius:
                      BorderRadius.circular(30),

                      border: Border.all(

                        color: isDark
                            ? Colors.white12
                            : Colors.black12,
                      ),
                    ),

                    child: Text(

                      "PREMIUM GROOMING EXPERIENCE",

                      style: TextStyle(

                        color: Theme.of(context)
                            .colorScheme
                            .primary,

                        fontSize: 11,

                        fontWeight:
                        FontWeight.bold,

                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  /// TITLE

                  Text(

                    "Find & Book\nNearby Salons",

                    style: TextStyle(

                      color: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.color,

                      fontSize: 48,

                      fontWeight: FontWeight.bold,

                      height: 1.1,
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// SUBTITLE

                  Text(

                    "Discover trusted salons, compare services, and book appointments instantly according to your style and schedule.",

                    style: TextStyle(

                      color: isDark
                          ? Colors.white70
                          : Colors.black54,

                      fontSize: 16,

                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 35),

                  /// FEATURE CARDS

                  Row(

                    children: [

                      Expanded(
                        child: featureCard(
                          context: context,
                          icon: Icons.location_on,
                          title: "Nearby",
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: featureCard(
                          context: context,
                          icon: Icons.calendar_month,
                          title: "Booking",
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: featureCard(
                          context: context,
                          icon: Icons.star,
                          title: "Top Rated",
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 45),

                  /// BUTTON

                  CustomButton(

                    text: "Get Started",

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const LoginScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 25),

                  /// FOOTER

                  Center(

                    child: Text(

                      "Your next salon appointment starts here.",

                      style: TextStyle(

                        color: isDark
                            ? Colors.grey
                            : Colors.black54,

                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget featureCard({

    required BuildContext context,

    required IconData icon,

    required String title,

  }){

    final isDark =
        Theme.of(context).brightness
            == Brightness.dark;

    return Container(

      padding: const EdgeInsets.symmetric(
        vertical: 18,
      ),

      decoration: BoxDecoration(

        color: Theme.of(context).cardColor,

        borderRadius:
        BorderRadius.circular(20),

        border: Border.all(

          color: Theme.of(context)
              .dividerColor,
        ),
      ),

      child: Column(

        children: [

          Icon(

            icon,

            color: Theme.of(context)
                .colorScheme
                .primary,

            size: 28,
          ),

          const SizedBox(height: 12),

          Text(

            title,

            style: TextStyle(

              color: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.color,

              fontWeight:
              FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }
}