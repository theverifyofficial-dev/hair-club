import 'dart:convert';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Custom_widget/SalonCard.dart';
import 'package:hair_club/Model/Categories_model.dart';
import 'package:hair_club/Model/Shop_model.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<ShopModel> shops = [];

  bool isLoadingShops = true;

  String name = "";
  String profileImage = "";
  List<CategoryModel> categories = [];
  bool isLoadingCategories = true;
  final List<Map<String, String>> banners = [

    {
      "title": "Get 30% OFF",
      "subtitle": "On your first salon booking",
    },

    {
      "title": "Free Beard Trim",
      "subtitle": "With every premium haircut",
    },

    {
      "title": "Weekend Special",
      "subtitle": "Flat ₹200 OFF on grooming",
    },

    {
      "title": "Hair Spa Offer",
      "subtitle": "Starting from just ₹499",
    },
  ];
  int currentBanner = 0;
  String selectedGender = "men";

  @override
  void initState() {
    super.initState();
    initializeData();
  }

  Future<void> initializeData() async {

    await loadUserData();

    if (mounted) {
      setState(() {});
    }

    await Future.wait([
      loadCategories(selectedGender),
      loadShops(selectedGender),
    ]);
  }

  Future<void> changeGender(
      String gender,
      ) async {

    if (selectedGender == gender) {
      return;
    }

    final prefs =
    await SharedPreferences.getInstance();

    await prefs.setString(
      "gender",
      gender,
    );

    setState(() {

      selectedGender = gender;

      shops.clear();

      categories.clear();

      isLoadingCategories = true;

      isLoadingShops = true;
    });

    await Future.wait([

      loadCategories(gender),

      loadShops(gender),
    ]);

  }

  Future<void> loadUserData() async {

    final prefs = await SharedPreferences.getInstance();

    name = prefs.getString('name') ?? '';

    profileImage =
        prefs.getString('profile_image_url') ?? '';

    selectedGender =
        prefs.getString('gender') ?? 'men';
  }

  Future<void> loadShops(String gender) async {

    try {

      final prefs =
      await SharedPreferences.getInstance();

      final address =
          prefs.getString("address") ?? "";


      final response =
      await http.get(

        Uri.parse(

          "https://verifyrealestateandservices.in/saloon/show_api_for_all_shops.php?address=$address&gender=$gender",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        shops = (data["data"] as List)

            .map(
              (e) => ShopModel.fromJson(e),
        )
            .toList();
      }

      setState(() {

        isLoadingShops = false;
      });

    } catch (e) {

      setState(() {

        isLoadingShops = false;
      });
    }
  }

  Future<void> loadCategories(String gender) async {
    try {

      final data = await getCategories(gender);

      setState(() {

        categories = data;
        isLoadingCategories = false;
      });

    } catch (e) {

      setState(() {

        isLoadingCategories = false;
      });
    }
  }

  Future<List<CategoryModel>> getCategories(String gender) async {

    final response = await http.get(

      Uri.parse(
        "https://verifyrealestateandservices.in/saloon/show_api_cetegory.php?gender=$gender",
      ),
    );

    final data = jsonDecode(response.body);

    if (data["status"] == true) {

      return (data["data"] as List)

          .map((e) => CategoryModel.fromJson(e))

          .toList();
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final screenHeight =
        MediaQuery.of(context).size.height;

    final bannerHeight =
        screenHeight * 0.24;

    return Scaffold(

      backgroundColor: theme.scaffoldBackgroundColor,

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// HEADER

                  Row(

                    children: [

                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(

                              "Hello $name 👋",

                              style: TextStyle(

                                color: theme
                                    .textTheme
                                    .bodyLarge
                                    ?.color,

                                fontSize: 28,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(

                              "Find your perfect salon nearby",

                              style: TextStyle(

                                color: theme.hintColor,

                                fontSize: 14,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Align(

                              alignment: Alignment.centerLeft,

                              child: genderToggle(context),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        height: 55,
                        width: 55,

                        decoration: BoxDecoration(

                          color: AppColors.primary,

                          borderRadius:
                          BorderRadius.circular(18),
                        ),

                        child: ClipRRect(

                          borderRadius:
                          BorderRadius.circular(18),

                          child: profileImage.isNotEmpty

                              ? Image.network(

                            profileImage,

                            fit: BoxFit.cover,
                          )

                              : const Icon(

                            Icons.person,

                            color: Colors.black,
                          ),
                        ),
                      ),

                    ],
                  ),
                ],
              ),
              const SizedBox(height: 35),

              TextField(

                style: TextStyle(
                  color: theme.textTheme.bodyLarge?.color,
                ),

                decoration: InputDecoration(

                  hintText: "Search haircut, beard, facial...",

                  hintStyle: TextStyle(
                    color: theme.hintColor,
                  ),

                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.primary,
                  ),

                  filled: true,
                  fillColor: theme.cardColor,

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 18,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),

                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// BANNER

              CarouselSlider.builder(

                itemCount: banners.length,

                options: CarouselOptions(

                  height: bannerHeight,

                  autoPlay: true,

                  autoPlayInterval:
                  const Duration(seconds: 4),

                  autoPlayAnimationDuration:
                  const Duration(milliseconds: 800),

                  enlargeCenterPage: true,
                  enlargeFactor: 0.13,

                  viewportFraction: 0.92,

                  onPageChanged: (index, reason) {

                    setState(() {

                      currentBanner = index;
                    });
                  },
                ),

                itemBuilder: (context, index, realIndex) {

                  final banner = banners[index];

                  return Container(

                    width: double.infinity,

                    decoration: BoxDecoration(

                      borderRadius: BorderRadius.circular(28),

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
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Stack(

                      children: [

                        Positioned(

                          right: -10,
                          bottom: -10,

                          child: Icon(

                            Icons.content_cut,

                            size: 120,

                            color: Colors.black.withOpacity(.08),
                          ),
                        ),

                        Padding(

                          padding:
                          const EdgeInsets.fromLTRB(
                            21,
                            21,
                            21,
                            19,
                          ),
                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            mainAxisAlignment:
                            MainAxisAlignment.center,

                            children: [

                              Text(

                                banner["title"]!,

                                style: const TextStyle(

                                  color: Colors.black,

                                  fontSize: 32,

                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(

                                banner["subtitle"]!,

                                style: const TextStyle(

                                  color: Colors.black87,

                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 25),

                              Container(

                                padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 12,
                                ),

                                decoration: BoxDecoration(

                                  color: Colors.black,

                                  borderRadius:
                                  BorderRadius.circular(14),
                                ),

                                child: const Text(

                                  "Book Now",

                                  style: TextStyle(

                                    color: AppColors.primary,

                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),

              const SizedBox(height: 15),

              Row(

                mainAxisAlignment: MainAxisAlignment.center,

                children: List.generate(

                  banners.length,

                      (index) {

                    final isActive =
                        currentBanner == index;

                    return AnimatedContainer(

                      duration:
                      const Duration(milliseconds: 300),

                      margin:
                      const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),

                      height: 8,

                      width: isActive ? 24 : 8,

                      decoration: BoxDecoration(

                        color: isActive

                            ? AppColors.primary

                            : Colors.grey.withOpacity(.4),

                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              /// CATEGORY TITLE

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text(
                    "Categories",

                    style: TextStyle(
                      color: theme.textTheme.bodyLarge?.color,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "See All",

                    style: TextStyle(
                      color: AppColors.primary,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              /// CATEGORY LIST

              SizedBox(

                height: 180,

                child: isLoadingCategories

                    ? AppShimmerList(

                  itemCount: 5,

                  width: 140,

                  height: 180,

                  scrollDirection:
                  Axis.horizontal,
                )

                    : categories.isEmpty

                    ? const Center(
                  child: Text("No Categories Found"),
                )

                    : ListView.builder(

                  scrollDirection: Axis.horizontal,

                  itemCount: categories.length,

                  itemBuilder: (context, index) {

                    return CategoryCard(
                      category: categories[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 35),

              /// NEARBY TITLE

              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text(
                    "Nearby Salons",

                    style: TextStyle(
                      color: theme.textTheme.bodyLarge?.color,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Text(
                    "View All",

                    style: TextStyle(
                      color: AppColors.primary,
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              isLoadingShops

                  ? AppShimmerList(

                itemCount: 3,

                height: 290,
              )

                  : shops.isEmpty

                  ? const Center(
                child: Text(
                  "No salons found",
                ),
              )

                  : ListView.separated(

                shrinkWrap: true,

                physics:
                const NeverScrollableScrollPhysics(),

                itemCount: shops.length,

                separatorBuilder:
                    (_, __) =>
                const SizedBox(height: 20),

                itemBuilder:
                    (context, index) {

                  return SalonCard(
                    shop: shops[index],
                  );
                },
              ),

              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget genderToggle(BuildContext context) {

    final theme = Theme.of(context);

    return Container(

      height: 36,

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(25),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(.04),
            blurRadius: 8,
          ),
        ],
      ),

      child: Row(

        mainAxisSize: MainAxisSize.min,

        children: [

          genderItem(
            icon: Icons.man,
            title: "Men",
            value: "men",
          ),

          genderItem(
            icon: Icons.woman,
            title: "Women",
            value: "women",
          ),
        ],
      ),
    );
  }

  Widget genderItem({

    required IconData icon,
    required String title,
    required String value,
  }) {

    final isSelected =
        selectedGender == value;

    return InkWell(

      borderRadius:
      BorderRadius.circular(25),

      onTap: () {

        changeGender(value);
      },

      child: AnimatedContainer(

        duration:
        const Duration(milliseconds: 250),

        curve: Curves.easeOut,

        padding:
        const EdgeInsets.symmetric(

          horizontal: 12,
          vertical: 6,
        ),

        decoration: BoxDecoration(

          color: isSelected

              ? AppColors.primary

              : Colors.transparent,

          borderRadius:
          BorderRadius.circular(25),
        ),

        child: Row(

          children: [

            Icon(

              icon,

              size: 18,

              color: isSelected

                  ? Colors.black

                  : Colors.grey,
            ),

            const SizedBox(width: 4),

            Text(

              title,

              style: TextStyle(

                fontWeight:
                FontWeight.w600,

                color: isSelected

                    ? Colors.black

                    : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
