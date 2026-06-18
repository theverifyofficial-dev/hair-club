import 'dart:convert';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Model/Shop_model.dart';
import 'package:hair_club/Screen/Customer/Booking/Salon_book.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;

class SalonDetailpage extends StatefulWidget {
  final String shopId;


  const SalonDetailpage({super.key,required this.shopId,});

  @override
  State<SalonDetailpage> createState() => _SalonDetailpageState();
}

class _SalonDetailpageState extends State<SalonDetailpage> {

  bool isLoading = true;

  ShopModel? shop;

  @override
  void initState() {
    super.initState();

    loadSalonDetail();
  }

  Future<void> loadSalonDetail() async {
    try {
      final response =
      await http.get(

        Uri.parse(

          "https://verifyrealestateandservices.in/saloon/show_api_for_all_shops.php?id=${widget
              .shopId}",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true &&
          data["data"] != null &&
          data["data"].isNotEmpty) {
        shop = ShopModel.fromJson(
          data["data"][0],
        );
      }
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      body: isLoading

          ? const AppShimmer(
        height: double.infinity,
      )

          : shop == null

          ? const Center(
        child: Text(
          "Salon not found",
        ),
      )

          : SingleChildScrollView(

        child: Column(

          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// HERO IMAGE

            Stack(

              children: [

                CachedNetworkImage(

                  imageUrl:

                  "https://verifyrealestateandservices.in/saloon/${shop!
                      .shopImage}",

                  height: 320,

                  width: double.infinity,

                  fit: BoxFit.cover,

                  placeholder:
                      (_, __) {
                    return const AppShimmer(
                      height: 320,
                    );
                  },

                  errorWidget:
                      (_, __, ___) {
                    return Container(

                      height: 320,

                      color: Colors.grey,

                      child: const Icon(
                        Icons.store,
                        size: 80,
                      ),
                    );
                  },
                ),

                Container(

                  height: 320,

                  decoration: BoxDecoration(

                    gradient:
                    LinearGradient(

                      begin:
                      Alignment.topCenter,

                      end:
                      Alignment.bottomCenter,

                      colors: [

                        Colors.black
                            .withOpacity(
                          .35,
                        ),

                        Colors.black
                            .withOpacity(
                          .05,
                        ),
                      ],
                    ),
                  ),
                ),

                Positioned(

                  top: 55,

                  left: 20,

                  child: CircleAvatar(

                    backgroundColor:
                    Colors.white,

                    child: IconButton(

                      onPressed: () {
                        Navigator.pop(
                          context,
                        );
                      },

                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                Positioned(

                  top: 55,

                  right: 20,

                  child: CircleAvatar(

                    backgroundColor:
                    Colors.white,

                    child: IconButton(

                      onPressed: () {},

                      icon: const Icon(

                        Icons.favorite_border,

                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(

              padding:
              const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// SHOP NAME

                  Text(

                    shop!.shopName,

                    style: TextStyle(

                      color: theme
                          .textTheme
                          .bodyLarge
                          ?.color,

                      fontSize: 30,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// GENDER CHIP

                  Container(

                    padding:
                    const EdgeInsets.symmetric(

                      horizontal: 14,

                      vertical: 8,
                    ),

                    decoration: BoxDecoration(

                      color:
                      AppColors.primary,

                      borderRadius:
                      BorderRadius.circular(
                        25,
                      ),
                    ),

                    child: Text(

                      shop!.gender,

                      style:
                      const TextStyle(

                        color: Colors.black,

                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// ADDRESS

                  Row(

                    children: [

                      const Icon(

                        Icons.location_on,

                        color:
                        AppColors.primary,
                      ),

                      const SizedBox(width: 8),

                      Expanded(

                        child: Text(

                          shop!.address,

                          style: TextStyle(

                            color: theme
                                .hintColor,

                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Text(

                    "Available Services",

                    style: TextStyle(

                      color:
                      theme.textTheme.bodyLarge?.color,

                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),


                  Wrap(

                    spacing: 10,

                    runSpacing: 10,

                    children:

                    shop!.categoryDetails.map(

                          (service) {

                        return Container(

                          padding:
                          const EdgeInsets.symmetric(

                            horizontal: 14,

                            vertical: 10,
                          ),

                          decoration: BoxDecoration(

                            color:
                            AppColors.primary
                                .withOpacity(.15),

                            borderRadius:
                            BorderRadius.circular(
                              30,
                            ),
                          ),

                          child: Row(

                            mainAxisSize:
                            MainAxisSize.min,

                            children: [

                              const Icon(

                                Icons.check_circle,

                                size: 16,

                                color:
                                AppColors.primary,
                              ),

                              const SizedBox(width: 6),

                              Text(

                                service.serviceName,

                                style: const TextStyle(

                                  color:
                                  AppColors.primary,

                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ).toList(),
                  ),

                  const SizedBox(height: 15),

                  /// PREMIUM CARD

                  Container(

                    width: double.infinity,

                    padding:
                    const EdgeInsets.all(
                      18,
                    ),

                    decoration: BoxDecoration(

                      color:
                      theme.cardColor,

                      borderRadius:
                      BorderRadius.circular(
                        22,
                      ),
                    ),

                    child: Row(

                      children: [

                        Container(

                          padding:
                          const EdgeInsets
                              .all(12),

                          decoration:
                          BoxDecoration(

                            color:
                            AppColors.primary,

                            borderRadius:
                            BorderRadius
                                .circular(
                              14,
                            ),
                          ),

                          child: const Icon(

                            Icons.star,

                            color:
                            Colors.black,
                          ),
                        ),

                        const SizedBox(
                          width: 15,
                        ),

                        Expanded(

                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                            children: [

                              Text(

                                "Premium Grooming Experience",

                                style:
                                TextStyle(

                                  color: theme
                                      .textTheme
                                      .bodyLarge
                                      ?.color,

                                  fontWeight:
                                  FontWeight
                                      .bold,
                                ),
                              ),

                              const SizedBox(
                                height: 4,
                              ),

                              Text(

                                "Professional services with expert barbers",

                                style:
                                TextStyle(

                                  color: theme
                                      .hintColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(

                    children: [

                      Expanded(

                        child: statCard(

                          context,

                          "Starts From",

                          "₹${shop!.startingPrice}",

                          Icons.currency_rupee,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(

                        child: statCard(

                          context,

                          "Seats",

                          shop!.totalSeats,

                          Icons.event_seat,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(

                        child: statCard(

                          context,

                          "Barbers",

                          shop!.totalBarbers,

                          Icons.content_cut,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  Text(

                    "Our Experts",

                    style: TextStyle(

                      color:
                      theme.textTheme.bodyLarge?.color,

                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(

                    height: 140,

                    child: ListView.builder(

                      scrollDirection: Axis.horizontal,

                      itemCount:
                      shop!.barbers.length,

                      itemBuilder:
                          (context, index) {
                        final barber =
                        shop!.barbers[index];

                        return Container(

                          width: 110,

                          margin:
                          const EdgeInsets.only(
                            right: 15,
                          ),

                          child: Column(

                            children: [

                              CircleAvatar(

                                radius: 40,

                                backgroundColor:
                                AppColors.primary,

                                backgroundImage:

                                NetworkImage(

                                  "https://verifyrealestateandservices.in/saloon/${barber
                                      .image}",
                                ),
                              ),

                              const SizedBox(height: 10),

                              Text(

                                barber.name,

                                textAlign:
                                TextAlign.center,

                                maxLines: 1,

                                overflow:
                                TextOverflow.ellipsis,

                                style: TextStyle(

                                  color: theme
                                      .textTheme
                                      .bodyLarge
                                      ?.color,

                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),

                  Text(

                    "Owner Information",

                    style: TextStyle(

                      color:
                      theme.textTheme.bodyLarge?.color,

                      fontSize: 22,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  Container(

                    width: double.infinity,

                    padding:
                    const EdgeInsets.all(18),

                    decoration: BoxDecoration(

                      color: theme.cardColor,

                      borderRadius:
                      BorderRadius.circular(22),
                    ),

                    child: Column(

                      children: [

                        Row(

                          children: [

                            Container(

                              padding:
                              const EdgeInsets.all(12),

                              decoration: BoxDecoration(

                                color:
                                AppColors.primary,

                                borderRadius:
                                BorderRadius.circular(
                                  14,
                                ),
                              ),

                              child: const Icon(

                                Icons.person,

                                color: Colors.black,
                              ),
                            ),

                            const SizedBox(width: 15),

                            Expanded(

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(

                                    shop!.ownerName,

                                    style: TextStyle(

                                      color: theme
                                          .textTheme
                                          .bodyLarge
                                          ?.color,

                                      fontWeight:
                                      FontWeight.bold,

                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Text(

                                    "Salon Owner",

                                    style: TextStyle(
                                      color: theme.hintColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const Divider(height: 30),

                        Row(

                          children: [

                            const Icon(

                              Icons.phone,

                              color: AppColors.primary,
                            ),

                            const SizedBox(width: 10),

                            Text(

                              shop!.ownerNumber,

                              style: TextStyle(

                                color: theme
                                    .textTheme
                                    .bodyLarge
                                    ?.color,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 100),

                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar:

      shop == null

          ? const SizedBox()

          : SafeArea(

        top: false,

        child: Container(

        padding:
        const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color:
          theme.scaffoldBackgroundColor,

          boxShadow: [

            BoxShadow(

              color:
              Colors.black.withOpacity(
                .05,
              ),

              blurRadius: 10,
            ),
          ],
        ),

        child: SizedBox(

          height: 58,

          child: ElevatedButton(

            style:
            ElevatedButton.styleFrom(

              backgroundColor:
              AppColors.primary,

              shape:
              RoundedRectangleBorder(

                borderRadius:
                BorderRadius.circular(
                  18,
                ),
              ),
            ),


              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>

                        BookingScreen(

                          shop: shop!,
                        ),
                  ),
                );
              },

            child: const Text(

              "Book Appointment",

              style: TextStyle(

                color: Colors.black,

                fontSize: 16,

                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
      ),
    );
  }

  Widget statCard(

      BuildContext context,

      String title,

      String value,

      IconData icon,
      ) {

    final theme =
    Theme.of(context);

    return Container(

      padding:
      const EdgeInsets.all(16),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(

        children: [

          Icon(

            icon,

            color:
            AppColors.primary,
          ),

          const SizedBox(height: 10),

          Text(

            value,

            style: TextStyle(

              color: theme
                  .textTheme
                  .bodyLarge
                  ?.color,

              fontSize: 18,

              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(

            title,

            style: TextStyle(
              color: theme.hintColor,
            ),
          ),
        ],
      ),
    );
  }

}

