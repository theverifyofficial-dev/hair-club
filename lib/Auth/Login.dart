import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hair_club/Auth/Signup.dart';
import 'package:hair_club/Custom_widget/TextField.dart';
import 'package:hair_club/Custom_widget/button.dart';
import 'package:hair_club/Service/Auth_service.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final mobileController =
  TextEditingController();

  final passwordController =
  TextEditingController();

  bool isLoading = false;

  /// =========================
  /// LOGIN
  /// =========================

  Future<void> login() async {

    if(mobileController.text.isEmpty ||
        passwordController.text.isEmpty){

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Please fill all fields",
          ),
        ),
      );

      return;
    }

    if(mobileController.text.length != 10){

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            "Enter valid mobile number",
          ),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    final result =
    await AuthService.login(

      context: context,

      mobile:
      mobileController.text.trim(),

      password:
      passwordController.text.trim(),
    );

    setState(() {
      isLoading = false;
    });

    if(context.mounted){

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(result),
        ),
      );
    }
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

      body: SafeArea(

        child: SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 40),

              /// LOGO

              Center(

                child: Container(

                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(

                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withOpacity(0.12),

                    shape: BoxShape.circle,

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

                        fontSize: 36,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              /// TITLE

              Text(

                'Welcome Back',

                style: TextStyle(

                  color: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.color,

                  fontSize: 34,

                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              /// SUBTITLE

              Text(

                'Login to continue your grooming journey',

                style: TextStyle(

                  color: isDark
                      ? Colors.grey
                      : Colors.black54,

                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 45),

              /// MOBILE FIELD

              CustomTextField(

                controller:
                mobileController,

                hint: 'Mobile Number',

                keyboardType:
                TextInputType.phone,

                inputFormatters: [

                  FilteringTextInputFormatter
                      .digitsOnly,

                  LengthLimitingTextInputFormatter(10),
                ],
              ),

              const SizedBox(height: 20),

              /// PASSWORD FIELD

              CustomTextField(

                controller:
                passwordController,

                hint: 'Password',

                obscure: true,
              ),

              const SizedBox(height: 35),

              /// LOGIN BUTTON

              isLoading

                  ? Center(

                child:
                CircularProgressIndicator(

                  color:
                  Theme.of(context)
                      .colorScheme
                      .primary,
                ),
              )

                  : CustomButton(

                text: 'Login',

                onTap: login,
              ),

              const SizedBox(height: 30),

              /// SIGNUP

              Row(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Text(

                    "Don't have an account?",

                    style: TextStyle(

                      color: isDark
                          ? Colors.grey
                          : Colors.black54,
                    ),
                  ),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) =>
                          const SignupScreen(),
                        ),
                      );
                    },

                    child: Text(

                      'Create Account',

                      style: TextStyle(

                        color: Theme.of(context)
                            .colorScheme
                            .primary,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}