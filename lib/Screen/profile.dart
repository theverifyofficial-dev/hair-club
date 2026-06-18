import 'package:flutter/material.dart';
import 'package:hair_club/Screen/Customer/Booking/Booked_salon.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/Welcome.dart';
import 'package:provider/provider.dart';
import '../Provider/Theme.dart';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  String name = "";
  String email = "";
  String mobile = "";
  String profileImage = "";
  File? selectedImage;


  @override
  void initState() {
    super.initState();
    loadUserData();
    getProfile();
  }

  bool isUploading = false;

  Future<void> pickImage() async {

    final picker = ImagePicker();

    final image = await picker.pickImage(

      source: ImageSource.gallery,

      imageQuality: 80,
    );

    if (image != null) {

      setState(() {

        selectedImage = File(image.path);
      });

      uploadProfileImage();
    }
  }

  Future<void> uploadProfileImage() async {

    if (selectedImage == null) return;

    try {

      final prefs = await SharedPreferences.getInstance();

      final id = prefs.getString("user_id") ?? "";

      var request = http.MultipartRequest(

        "POST",

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/profile_image_update.php",
        ),
      );

      request.fields["id"] = id;

      request.files.add(

        await http.MultipartFile.fromPath(

          "profile_image",

          selectedImage!.path,
        ),
      );

      final response = await request.send();

      final responseBody =
      await response.stream.bytesToString();

      print(responseBody);

      final data = jsonDecode(responseBody);

      if (data["status"] == true) {

        await getProfile();

        if (mounted) {

          ScaffoldMessenger.of(context).showSnackBar(

            const SnackBar(
              content: Text(
                "Profile image updated successfully",
              ),
            ),
          );
        }

      } else {

        if (mounted) {

          ScaffoldMessenger.of(context).showSnackBar(

            SnackBar(
              content: Text(
                data["message"] ?? "Upload failed",
              ),
            ),
          );
        }
      }

    } catch (e) {

      print(e);

      if (mounted) {

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(
            content: Text(e.toString()),
          ),
        );
      }
    }
  }

  Future<void> getProfile() async {

    try {

      final prefs = await SharedPreferences.getInstance();

      final id = prefs.getString("user_id") ?? "";

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/show_api_for_profile.php?id=$id",
        ),
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true &&
          data["data"] != null &&
          data["data"].isNotEmpty) {

        final user = data["data"][0];

        final imageUrl =

        user["profile_image"] != null &&
            user["profile_image"].toString().isNotEmpty

            ? "https://verifyrealestateandservices.in/saloon/${user["profile_image"]}"

            : "";

        await prefs.setString(
          "profile_image_url",
          imageUrl,
        );

        setState(() {

          name = user["FullName"] ?? "";

          email = user["Email"] ?? "";

          mobile = user["Mobile"] ?? "";

          profileImage = imageUrl;
        });
      }

    } catch (e) {

      debugPrint(e.toString());
    }
  }

  Future<void> loadUserData() async {

    final prefs = await SharedPreferences.getInstance();

    setState(() {

      name = prefs.getString('name') ?? '';

      email = prefs.getString('email') ?? '';

      mobile = prefs.getString('number') ?? '';

      profileImage =
          prefs.getString('profile_image_url') ?? '';
    });
  }

  logout(BuildContext context) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(
        builder: (_) => const WelcomeScreen(),
      ),

          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final isDark =
        Provider.of<ThemeProvider>(context).isDark;

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        centerTitle: true,

        title: Text(

          "Profile",

          style: TextStyle(
            color: theme.textTheme.bodyLarge?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            const SizedBox(height: 10),

            /// PROFILE CARD

            Container(

              width: double.infinity,

              decoration: BoxDecoration(

                borderRadius: BorderRadius.circular(30),

                gradient: const LinearGradient(

                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,

                  colors: [
                    Color(0xFFD4A537),
                    Color(0xFFE6C15A),
                  ],
                ),

                boxShadow: [

                  BoxShadow(
                    color: const Color(0xFFD4A537).withOpacity(.25),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),

              child: Padding(

                padding: const EdgeInsets.all(24),

                child: Column(

                  children: [

                    /// PROFILE IMAGE

                    Stack(

                      alignment: Alignment.center,

                      children: [

                        Container(
                          height: 120,
                          width: 120,

                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white,
                              width: 4,
                            ),
                          ),
                        ),

                        CircleAvatar(

                          radius: 56,

                          backgroundColor: Colors.white,

                          backgroundImage:

                          selectedImage != null

                              ? FileImage(selectedImage!)

                              : profileImage.isNotEmpty

                              ? NetworkImage(profileImage)
                              : null,
                        ),

                        Positioned(

                          left: 0,
                          bottom: 0,

                          child: GestureDetector(

                            onTap: pickImage,

                            child: Container(

                              height: 36,
                              width: 36,

                              decoration: BoxDecoration(

                                color: Colors.black,

                                shape: BoxShape.circle,

                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),

                              child: const Icon(
                                Icons.add,
                                color: Color(0xFFD4A537),
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    Text(

                      name,

                      textAlign: TextAlign.center,

                      style: const TextStyle(

                        color: Colors.black,

                        fontSize: 26,

                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(

                      email,

                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(

                      mobile,

                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Row(

                      children: [

                        Expanded(

                          child: Container(

                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),

                            decoration: BoxDecoration(

                              color: Colors.black,

                              borderRadius:
                              BorderRadius.circular(16),
                            ),

                            child: const Center(

                              child: Text(

                                "Edit Profile",

                                style: TextStyle(

                                  color: Color(0xFFD4A537),

                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            /// MENU ITEMS

            profileTile(

              context: context,

              icon: Icons.history,

              title: "Booking History",

              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
                    const MyBookingsScreen(),
                  ),
                );
              },
            ),

            profileTile(
              context: context,
              icon: Icons.favorite,
              title: "Favorite Salons",
            ),

            profileTile(
              context: context,
              icon: Icons.location_on,
              title: "Saved Addresses",
            ),

            profileTile(
              context: context,
              icon: Icons.settings,
              title: "Settings",
            ),

            profileTile(
              context: context,
              icon: Icons.help,
              title: "Help & Support",
            ),

            const SizedBox(height: 8),

            /// THEME CARD

            Container(

              padding: const EdgeInsets.all(18),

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

              child: Row(

                children: [

                  Container(

                    padding: const EdgeInsets.all(13),

                    decoration: BoxDecoration(

                      color: const Color(0xFFD4A537)
                          .withOpacity(0.12),

                      borderRadius:
                      BorderRadius.circular(15),
                    ),

                    child: Icon(

                      isDark
                          ? Icons.dark_mode
                          : Icons.light_mode,

                      color: const Color(0xFFD4A537),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(

                          isDark
                              ? "Dark Mode"
                              : "Light Mode",

                          style: TextStyle(

                            color: theme.textTheme
                                .bodyLarge
                                ?.color,

                            fontSize: 16,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(

                          isDark
                              ? "Elegant dark appearance"
                              : "Clean bright appearance",

                          style: TextStyle(
                            color: theme.hintColor,
                            fontSize: 13,
                          ),
                        )
                      ],
                    ),
                  ),

                  Transform.scale(

                    scale: 0.9,

                    child: Switch(

                      value: isDark,

                      activeColor:
                      const Color(0xFFD4A537),

                      onChanged: (value){

                        Provider.of<ThemeProvider>(
                          context,
                          listen: false,
                        ).toggleTheme();
                      },
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 22),

            /// LOGOUT BUTTON

            GestureDetector(

              onTap: (){
                logout(context);
              },

              child: Container(

                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                ),

                decoration: BoxDecoration(

                  color: Colors.red.withOpacity(0.1),

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(
                    color: Colors.red.withOpacity(0.15),
                  ),
                ),

                child: const Center(

                  child: Text(

                    "Logout",

                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget profileTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    VoidCallback? onTap,

  }) {

    final theme = Theme.of(context);

    return Padding(

      padding: const EdgeInsets.only(bottom: 18),

      child: InkWell(

        borderRadius: BorderRadius.circular(20),

        onTap: onTap,

        child:Container(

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

              padding: const EdgeInsets.all(11),

              decoration: BoxDecoration(

                color: const Color(0xFFD4A537)
                    .withOpacity(0.12),

                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(
                icon,
                color: const Color(0xFFD4A537),
              ),
            ),

            const SizedBox(width: 15),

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

            Container(

              padding: const EdgeInsets.all(8),

              decoration: BoxDecoration(

                color:
                AppColors.primary
                    .withOpacity(.12),

                shape: BoxShape.circle,
              ),

              child: const Icon(

                Icons.arrow_forward_ios,

                size: 14,

                color: AppColors.primary,
              ),
            )
          ],
        ),
      ),
      ),
    );
  }
}