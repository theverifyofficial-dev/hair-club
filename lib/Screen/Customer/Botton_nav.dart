import 'package:flutter/material.dart';
import 'package:hair_club/Screen/Admin/Dashboard.dart';
import 'package:hair_club/Screen/Customer/HomeScreen.dart';
import 'package:hair_club/Screen/Owner/Owner_home.dart';
import 'package:hair_club/Screen/profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {

  int currentIndex = 0;

  String role = "customer";

  @override
  void initState() {
    super.initState();
    loadRole();
  }

  Future<void> loadRole() async {

    final prefs =
    await SharedPreferences.getInstance();

    setState(() {
      role = prefs.getString("role") ?? "customer";
    });
  }

  List<Widget> get screens {

    Widget homeScreen;

    switch(role){

      case "owner":
        homeScreen = const OwnerHomeScreen();
        break;

      case "admin":
        homeScreen = const Dashboard();
        break;

      default:
        homeScreen = const HomeScreen();
    }

    return [

      homeScreen,

      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      body: AnimatedSwitcher(

        duration: const Duration(milliseconds: 250),

        child: screens[currentIndex],
      ),

      bottomNavigationBar: Container(

        decoration: BoxDecoration(

          color: theme.bottomNavigationBarTheme.backgroundColor ??
              theme.cardColor,

          boxShadow: [

            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),

        child: BottomNavigationBar(

          currentIndex: currentIndex,

          elevation: 0,

          backgroundColor:
          theme.bottomNavigationBarTheme.backgroundColor ??
              theme.cardColor,

          selectedItemColor: const Color(0xFFD4A537),

          unselectedItemColor: theme.hintColor,

          type: BottomNavigationBarType.fixed,

          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),

          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),

          onTap: (index){

            setState(() {
              currentIndex = index;
            });
          },

          items: const [

            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              activeIcon: Icon(
                Icons.home_rounded,
                size: 28,
              ),
              label: 'Home',
            ),

            // BottomNavigationBarItem(
            //   icon: Icon(Icons.calendar_month_rounded),
            //   activeIcon: Icon(
            //     Icons.calendar_month_rounded,
            //     size: 28,
            //   ),
            //   label: 'Bookings',
            // ),

            // BottomNavigationBarItem(
            //   icon: Icon(Icons.favorite_rounded),
            //   activeIcon: Icon(
            //     Icons.favorite_rounded,
            //     size: 28,
            //   ),
            //   label: 'Favorites',
            // ),

            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              activeIcon: Icon(
                Icons.person_rounded,
                size: 28,
              ),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}