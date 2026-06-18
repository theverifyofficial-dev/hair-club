import 'package:flutter/material.dart';
import 'package:hair_club/Auth/Splash.dart';
import 'package:hair_club/Provider/Theme.dart';
import 'package:hair_club/Utilites/App_theme.dart';
import 'package:provider/provider.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  final themeProvider = ThemeProvider();

  await themeProvider.loadTheme();

  runApp(

    ChangeNotifierProvider(

      create: (_) => themeProvider,

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final themeProvider =
    Provider.of<ThemeProvider>(context);

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: themeProvider.themeMode,

      home: const SplashScreen(),
    );
  }
}