import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hair_club/Auth/Splash.dart';
import 'package:hair_club/Screen/Customer/Botton_nav.dart';
import 'package:hair_club/Screen/Owner/Owner_home.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  static Future<String> login({

    required BuildContext context,
    required String mobile,
    required String password,

  }) async {

    try {

      const String url =
          'https://verifyrealestateandservices.in/saloon/login_api.php';

      final response = await http.post(

        Uri.parse(url),

        headers: {

          'Content-Type': 'application/json',
        },

        body: jsonEncode({

          "Mobile": mobile.trim(),

          "Passwords": password.trim(),

        }),
      );

      print(response.body);

      final data =
      jsonDecode(response.body);

      if(response.statusCode == 200 &&
          data['status'] == 'success'){

        final user = data['user'];

        final prefs =
        await SharedPreferences.getInstance();

        /// LOGIN STATUS

        await prefs.setBool(
          "isLoggedIn",
          true,
        );




        /// USER DATA
        await prefs.setString(
          'user_id',
          user['id'].toString() ?? '',
        );

        await prefs.setString(
          'name',
          user['FullName'] ?? '',
        );

        await prefs.setString(
          'email',
          user['Email'] ?? '',
        );

        await prefs.setString(
          'number',
          user['Mobile'] ?? '',
        );

        await prefs.setString(
          'gender',
          user['Gender'] ?? '',
        );
        await prefs.setString(
          'FCM',
          user['FCM'] ?? '',
        );

        await prefs.setString(
          'role',
          user['role'] ?? 'customer',
        );


        /// PROFILE IMAGE

        final String? profileImage =
        user['profile_image'];

        if(profileImage != null &&
            profileImage.isNotEmpty){

          await prefs.setString(
            'profile_image_url',
            profileImage,
          );
        }


            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) =>
                const BottomNavigation(),
              ),
            );

        }

        return data['message']
            ?? "Login Successful";
      }

    catch(e){

      print(e.toString());

      return "Something went wrong";
    }
  }

  static Future<String> signup({

    required BuildContext context,
    required String fullName,
    required String mobile,
    required String email,
    required String password,
    required String gender,
    required String role,

  }) async {

    // Name Validation
    if (fullName.trim().isEmpty) {
      return "Please enter full name";
    }

    if (fullName.trim().length < 3) {
      return "Name must be at least 3 characters";
    }

    // Email Validation
    if (email.trim().isEmpty) {
      return "Please enter email";
    }

    if (!RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(email.trim())) {
      return "Please enter a valid email";
    }

    // Mobile Validation
    if (mobile.trim().isEmpty) {
      return "Please enter mobile number";
    }

    if (!RegExp(r'^[6-9]\d{9}$')
        .hasMatch(mobile.trim())) {
      return "Enter a valid 10 digit mobile number";
    }

    // Password Validation
    if (password.isEmpty) {
      return "Please enter password";
    }

    if (password.length < 6) {
      return "Password must be at least 6 characters";
    }


    try {

      const String url =
          'https://verifyrealestateandservices.in/saloon/register_account.php';

      final response = await http.post(

        Uri.parse(url),

        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },

        body: {

          "FullName": fullName.trim(),
          "Email": email.trim(),
          "Mobile": mobile.trim(),
          "Passwords": password.trim(),
          "Gender": gender,
          "role": role,
        },
      );

      print("Signup Response: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 &&
          data['status'] == 'success') {

        final user = data['user'];

        if (user == null) {
          return "User data not found";
        }

        return data['message'] ??
            "Signup Successful";
      }

      return data['message'] ??
          "Signup Failed";

    } catch (e) {

      print("Signup Error: $e");

      return "Something went wrong";
    }
  }

  static Future<void> logout(
      BuildContext context) async {

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.clear();

    if(context.mounted){

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
          const SplashScreen(),
        ),
            (route) => false,
      );
    }
  }
}

