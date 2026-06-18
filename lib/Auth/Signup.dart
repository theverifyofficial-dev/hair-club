import 'package:flutter/material.dart';
import 'package:hair_club/Auth/Login.dart';
import 'package:hair_club/Service/Auth_service.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String selectedRole = "customer";
  String selectedGender = "Men";

  bool isLoading = false;

  signup() async {

    if(nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields"),
        ),
      );

      return;
    }

    if(passwordController.text != confirmPasswordController.text){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Passwords do not match"),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    final result = await AuthService.signup(

      context: context,

      fullName: nameController.text.trim(),

      mobile: phoneController.text.trim(),

      email: emailController.text.trim(),

      password: passwordController.text.trim(),

      gender: selectedGender,

      role: selectedRole,
    );

    setState(() {
      isLoading = false;
    });

    if(result != null){

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Signup Successful"),
        ),
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 10),

            Text(
              "Create Account",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Join Hair Club today",

              style: TextStyle(
                color: theme.hintColor,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 40),

            buildField(
              controller: nameController,
              hint: "Full Name",
              icon: Icons.person,
            ),

            const SizedBox(height: 20),

            buildField(
              controller: emailController,
              hint: "Email Address",
              icon: Icons.email,
            ),

            const SizedBox(height: 20),

            buildField(
              controller: phoneController,
              hint: "Phone Number",
              icon: Icons.phone,
            ),

            const SizedBox(height: 20),

            buildField(
              controller: passwordController,
              hint: "Password",
              icon: Icons.lock,
              obscure: true,
            ),

            const SizedBox(height: 20),

            buildField(
              controller: confirmPasswordController,
              hint: "Confirm Password",
              icon: Icons.lock_outline,
              obscure: true,
            ),

            const SizedBox(height: 20),

            Text(
              "Select Gender",

              style: TextStyle(
                color: theme.textTheme.bodyLarge?.color,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 14),

            Row(

              children: [

                Expanded(
                  child: genderCard(
                    title: "Men",
                    icon: Icons.male,
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: genderCard(
                    title: "Women",
                    icon: Icons.female,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(

              padding: const EdgeInsets.symmetric(horizontal: 15),

              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
              ),

              child: DropdownButtonHideUnderline(

                child: DropdownButton<String>(

                  dropdownColor: theme.cardColor,

                  value: selectedRole,

                  isExpanded: true,

                  style: TextStyle(
                    color: theme.textTheme.bodyLarge?.color,
                    fontSize: 15,
                  ),

                  iconEnabledColor:
                  theme.textTheme.bodyLarge?.color,

                  items: const [

                    DropdownMenuItem(
                      value: "customer",
                      child: Text("Customer"),
                    ),

                    DropdownMenuItem(
                      value: "owner",
                      child: Text("Salon Owner"),
                    ),
                  ],

                  onChanged: (value){

                    setState(() {
                      selectedRole = value!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 35),

            GestureDetector(

              onTap: signup,

              child: Container(

                height: 58,
                width: double.infinity,

                decoration: BoxDecoration(
                  color: const Color(0xFFD4A537),
                  borderRadius: BorderRadius.circular(16),
                ),

                child: Center(

                  child: isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.black,
                  )
                      : const Text(
                    "Create Account",

                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Row(

              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                Text(
                  "Already have an account?",

                  style: TextStyle(
                    color: theme.hintColor,
                  ),
                ),

                TextButton(

                  onPressed: (){

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },

                  child: const Text(
                    "Login",

                    style: TextStyle(
                      color: Color(0xFFD4A537),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget buildField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscure = false,
  }) {

    final theme = Theme.of(context);

    return TextField(

      controller: controller,
      obscureText: obscure,

      style: TextStyle(
        color: theme.textTheme.bodyLarge?.color,
      ),

      decoration: InputDecoration(

        hintText: hint,

        hintStyle: TextStyle(
          color: theme.hintColor,
        ),

        prefixIcon: Icon(
          icon,
          color: const Color(0xFFD4A537),
        ),

        filled: true,
        fillColor: theme.cardColor,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),

          borderSide: const BorderSide(
            color: Color(0xFFD4A537),
            width: 1.2,
          ),
        ),
      ),
    );
  }

  Widget genderCard({
    required String title,
    required IconData icon,
  }) {

    final theme = Theme.of(context);

    bool isSelected = selectedGender == title;

    return GestureDetector(

      onTap: (){

        setState(() {
          selectedGender = title;
        });
      },

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 250),

        padding: const EdgeInsets.symmetric(
          vertical: 18,
        ),

        decoration: BoxDecoration(

          color: isSelected
              ? const Color(0xFFD4A537)
              : theme.cardColor,

          borderRadius: BorderRadius.circular(18),

          border: Border.all(

            color: isSelected
                ? const Color(0xFFD4A537)
                : Colors.white10,
          ),
        ),

        child: Column(

          children: [

            Icon(

              icon,

              color: isSelected
                  ? Colors.black
                  : theme.textTheme.bodyLarge?.color,

              size: 32,
            ),

            const SizedBox(height: 10),

            Text(

              title,

              style: TextStyle(

                color: isSelected
                    ? Colors.black
                    : theme.textTheme.bodyLarge?.color,

                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}