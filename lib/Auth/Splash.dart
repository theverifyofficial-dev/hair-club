import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hair_club/Auth/Welcome.dart';
import 'package:hair_club/Screen/Customer/Botton_nav.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  late Animation<double> _fadeAnimation;

  late Animation<double> _scaleAnimation;

  @override
  void initState() {

    super.initState();

    SystemChrome.setSystemUIOverlayStyle(

      const SystemUiOverlayStyle(

        statusBarColor: Colors.transparent,

        statusBarIconBrightness:
        Brightness.light,
      ),
    );

    _controller = AnimationController(

      vsync: this,

      duration:
      const Duration(milliseconds: 1800),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(

      CurvedAnimation(

        parent: _controller,

        curve: Curves.easeIn,
      ),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.85,
      end: 1.0,
    ).animate(

      CurvedAnimation(

        parent: _controller,

        curve: Curves.easeOutBack,
      ),
    );

    _controller.forward();

    _navigateUser();
  }

  /// =========================
  /// NAVIGATION
  /// =========================

  Future<void> _navigateUser() async {

    await Future.delayed(
      const Duration(seconds: 3),
    );

    final prefs = await SharedPreferences.getInstance();

    bool isLoggedIn =
        prefs.getBool("isLoggedIn") ?? false;

    String role =
        prefs.getString("role") ?? "";

    print("Splash isLoggedIn = $isLoggedIn");
    print("Splash role = $role");


    if (!mounted) return;

    /// NOT LOGGED IN

    if (!isLoggedIn) {

      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          const WelcomeScreen(),
        ),
      );
    }
    else {
      Navigator.pushReplacement(

        context,

        MaterialPageRoute(

          builder: (_) =>
          const BottomNavigation(),
        ),
      );

    }
  }

  @override
  void dispose() {

    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final isDark =
        Theme.of(context).brightness
            == Brightness.dark;

    return Scaffold(

      backgroundColor:
      Theme.of(context)
          .scaffoldBackgroundColor,

      body: Center(

        child: FadeTransition(

          opacity: _fadeAnimation,

          child: ScaleTransition(

            scale: _scaleAnimation,

            child: Column(

              mainAxisAlignment:
              MainAxisAlignment.center,

              children: [

                /// LOGO

                Container(

                  height: 120,
                  width: 120,

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withOpacity(0.12),

                    border: Border.all(

                      color: Theme.of(context)
                          .colorScheme
                          .primary,

                      width: 2,
                    ),
                  ),

                  child: Center(

                    child: Text(

                      "HC",

                      style: TextStyle(

                        color: Theme.of(context)
                            .colorScheme
                            .primary,

                        fontSize: 42,

                        fontWeight:
                        FontWeight.bold,

                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                /// TITLE

                Text(

                  "Hair Club",

                  style: TextStyle(

                    color: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.color,

                    fontSize: 30,

                    fontWeight: FontWeight.w700,

                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 10),

                /// SUBTITLE

                Text(

                  "Premium Grooming Experience",

                  style: TextStyle(

                    color: isDark
                        ? Colors.grey
                        : Colors.black54,

                    fontSize: 14,

                    letterSpacing: 1,
                  ),
                ),

                const SizedBox(height: 60),

                /// LOADER

                SizedBox(

                  width: 28,
                  height: 28,

                  child: CircularProgressIndicator(

                    strokeWidth: 2.2,

                    color: Theme.of(context)
                        .colorScheme
                        .primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}