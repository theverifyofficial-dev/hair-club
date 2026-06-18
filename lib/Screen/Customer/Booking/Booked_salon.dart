import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class MyBookingsScreen extends StatefulWidget {

  const MyBookingsScreen({
    super.key,
  });

  @override
  State<MyBookingsScreen> createState() =>
      _MyBookingsScreenState();
}

class _MyBookingsScreenState
    extends State<MyBookingsScreen> {

  bool isLoading = true;

  List bookings = [];

  @override
  void initState() {

    super.initState();

    loadBookings();
  }

  Future<void> loadBookings() async {

    try {

      final prefs =
      await SharedPreferences.getInstance();

      final userId =
          prefs.getString("user_id") ?? "";

      final response =
      await http.get(

        Uri.parse(

          "https://verifyrealestateandservices.in/saloon/show_api_for_saloon_booking.php?customer_id=$userId",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        bookings =
        data["data"];
      }

    } catch (e) {

      debugPrint(
        e.toString(),
      );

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

    final theme =
    Theme.of(context);

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        title: const Text(
          "My Bookings",
        ),

        centerTitle: true,
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : bookings.isEmpty

          ? const Center(

        child: Text(
          "No bookings found",
        ),
      )

          : RefreshIndicator(

        onRefresh:
        loadBookings,

        child: ListView.builder(

          padding:
          const EdgeInsets.all(20),

          itemCount:
          bookings.length,

          itemBuilder:
              (context,index) {

            final booking =
            bookings[index];

            final bookingDetails =
            booking["booking_details"];

            final shop =
            booking["shop_details"];

            final barber =
            booking["barber_details"];

            final services =
            booking["service_details"];

            return Container(

              margin:
              const EdgeInsets.only(
                bottom: 20,
              ),

              decoration:
              BoxDecoration(

                color:
                theme.cardColor,

                borderRadius:
                BorderRadius.circular(
                  24,
                ),

                boxShadow: [

                  BoxShadow(

                    color:
                    Colors.black
                        .withOpacity(
                      .05,
                    ),

                    blurRadius:
                    12,
                  ),
                ],
              ),

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  /// IMAGE

                  ClipRRect(

                    borderRadius:
                    const BorderRadius.vertical(

                      top:
                      Radius.circular(
                        24,
                      ),
                    ),

                    child:
                    Image.network(

                      "https://verifyrealestateandservices.in/saloon/${shop["shop_image"]}",

                      height: 190,

                      width:
                      double.infinity,

                      fit:
                      BoxFit.cover,
                    ),
                  ),

                  Padding(

                    padding:
                    const EdgeInsets.all(
                      18,
                    ),

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Row(

                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                          children: [

                            Expanded(

                              child: Text(

                                shop["shop_name"],

                                style:
                                const TextStyle(

                                  fontSize:
                                  20,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),

                            Container(

                              padding:
                              const EdgeInsets.symmetric(

                                horizontal:
                                12,

                                vertical:
                                6,
                              ),

                              decoration:
                              BoxDecoration(

                                color:
                                Colors.orange
                                    .withOpacity(
                                  .12,
                                ),

                                borderRadius:
                                BorderRadius.circular(
                                  30,
                                ),
                              ),

                              child: Text(

                                bookingDetails[
                                "booking_status"],

                                style:
                                const TextStyle(

                                  color:
                                  Colors.orange,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Row(

                          children: [

                            const Icon(

                              Icons.location_on,

                              size: 18,

                              color:
                              AppColors.primary,
                            ),

                            const SizedBox(
                              width: 6,
                            ),

                            Expanded(

                              child: Text(

                                shop["address"],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        /// SERVICES

                        Wrap(

                          spacing: 8,

                          runSpacing: 8,

                          children:

                          services.map<Widget>(

                                (service) {

                              return Container(

                                padding:
                                const EdgeInsets.symmetric(

                                  horizontal:
                                  12,

                                  vertical:
                                  8,
                                ),

                                decoration:
                                BoxDecoration(

                                  color:
                                  AppColors.primary
                                      .withOpacity(
                                    .12,
                                  ),

                                  borderRadius:
                                  BorderRadius.circular(
                                    30,
                                  ),
                                ),

                                child: Text(

                                  service[
                                  "service_name"],

                                  style:
                                  const TextStyle(

                                    fontWeight:
                                    FontWeight.w600,
                                  ),
                                ),
                              );
                            },
                          ).toList(),
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        Row(

                          children: [

                            const CircleAvatar(

                              radius: 18,

                              backgroundColor:
                              AppColors.primary,

                              child: Icon(

                                Icons.person,

                                color:
                                Colors.black,
                              ),
                            ),

                            const SizedBox(
                              width: 10,
                            ),

                            Text(

                              barber[
                              "barbar_name"],

                              style:
                              const TextStyle(

                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        Row(

                          children: [

                            const Icon(

                              Icons.calendar_month,

                              color:
                              AppColors.primary,
                            ),

                            const SizedBox(
                              width: 8,
                            ),

                            Text(

                              "${bookingDetails["booking_date"]} • ${bookingDetails["booking_time"]}",
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        Divider(

                          color:
                          Colors.grey
                              .withOpacity(
                            .25,
                          ),
                        ),

                        const SizedBox(
                          height: 12,
                        ),

                        Row(

                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                          children: [

                            const Text(

                              "Total Amount",

                              style:
                              TextStyle(

                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),

                            Text(

                              "₹${bookingDetails["total_amount"]}",

                              style:
                              const TextStyle(

                                fontSize: 22,

                                fontWeight:
                                FontWeight.bold,

                                color:
                                AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}