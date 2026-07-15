import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;

class AdminBookingScreen extends StatefulWidget {
  const AdminBookingScreen({super.key});

  @override
  State<AdminBookingScreen> createState() =>
      _AdminBookingScreenState();
}

class _AdminBookingScreenState
    extends State<AdminBookingScreen> {

  List bookings = [];

  List filteredBookings = [];

  bool isLoading = true;

  final searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    loadBookings();

    searchController.addListener(searchBooking);
  }

  Future<void> loadBookings() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_booking.php",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        bookings = data["data"];



        filteredBookings =
            List.from(bookings);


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

  void searchBooking() {

    final query =
    searchController.text
        .toLowerCase();

    setState(() {

      filteredBookings =
          bookings.where((booking) {

            return booking["id"]
                .toString()
                .contains(query)

                ||

                booking["customer_id"]
                    .toString()
                    .contains(query)

                ||

                booking["shop_id"]
                    .toString()
                    .contains(query);

          }).toList();
    });
  }

  Color statusColor(String status) {

    switch (status.toLowerCase()) {

      case "accepted":
        return Colors.blue;

      case "completed":
        return Colors.green;

      case "cancelled":
        return Colors.red;

      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);



    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        centerTitle: true,

        title: const Text(
          "Bookings",
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadBookings,

        child: Column(

          children: [

            Padding(

              padding:
              const EdgeInsets.all(20),

              child: Column(

                children: [

                  TextField(

                    controller:
                    searchController,

                    decoration:
                    InputDecoration(

                      hintText:
                      "Search Booking",

                      prefixIcon:
                      const Icon(
                        Icons.search,
                      ),

                      filled: true,

                      fillColor:
                      theme.cardColor,

                      border:
                      OutlineInputBorder(

                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),

                        borderSide:
                        BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(

                    children: [

                      Text(

                        "${filteredBookings.length}",

                        style:
                        const TextStyle(

                          fontSize: 26,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(

                        "Bookings",

                        style: TextStyle(
                          color: theme.hintColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Expanded(

              child:

              isLoading

                  ? const Padding(

                padding:
                EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                child:
                AppShimmerList(

                  itemCount: 6,

                  height: 180,
                ),
              )

                  : filteredBookings.isEmpty

                  ? const Center(

                child: Text(
                  "No Bookings Found",
                ),
              )

                  : ListView.builder(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                itemCount:
                filteredBookings.length,

                itemBuilder:
                    (_, index) {

                  final booking =
                  filteredBookings[index];

                  final customer = booking["customer_details"];

                  final shop = booking["shop_details"];

                  final barber = booking["barber_details"];

                  final services =
                      booking["service_details"] as List? ?? [];

                  final serviceNames = services
                      .map((e) => e["service_name"])
                      .join(", ");

                  final customerImage =
                  customer["profile_image"];

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 18,
                    ),

                    padding:
                    const EdgeInsets.all(
                      18,
                    ),

                    decoration:
                    BoxDecoration(

                      color:
                      theme.cardColor,

                      borderRadius:
                      BorderRadius.circular(
                        22,
                      ),

                      boxShadow: [

                        BoxShadow(

                          color:
                          Colors.black
                              .withOpacity(
                            .05,
                          ),

                          blurRadius:
                          10,
                        ),
                      ],
                    ),

                    child: Column(

                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Row(

                          children: [

                            Expanded(

                              child: Text(

                                "Booking #${booking["id"]}",

                                style:
                                const TextStyle(

                                  fontSize:
                                  18,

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

                                vertical: 6,
                              ),

                              decoration:
                              BoxDecoration(

                                color:

                                statusColor(
                                  booking[
                                  "booking_status"],
                                ).withOpacity(
                                  .12,
                                ),

                                borderRadius:
                                BorderRadius.circular(
                                  30,
                                ),
                              ),

                              child: Text(

                                booking[
                                "booking_status"],

                                style:
                                TextStyle(

                                  fontWeight:
                                  FontWeight.bold,

                                  color:
                                  statusColor(
                                    booking[
                                    "booking_status"],
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),

                        const SizedBox(height: 15),
                        Row(

                          children: [

                            CircleAvatar(

                              radius: 22,

                              backgroundColor: AppColors.primary,

                              backgroundImage:

                              customerImage != null

                                  ? NetworkImage(
                                "https://verifyrealestateandservices.in/saloon/$customerImage",
                              )

                                  : null,

                              child:

                              customerImage == null

                                  ? Text(

                                customer["FullName"][0],

                                style: const TextStyle(

                                  color: Colors.black,

                                  fontWeight: FontWeight.bold,
                                ),
                              )

                                  : null,
                            ),

                            const SizedBox(width: 12),

                            Expanded(

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(

                                    customer["FullName"],

                                    style: const TextStyle(

                                      fontSize: 17,

                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 3),

                                  Text(

                                    customer["Mobile"],

                                    style: TextStyle(
                                      color: theme.hintColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        Row(

                          children: [

                            const Icon(

                              Icons.store,

                              size: 18,

                              color: AppColors.primary,
                            ),

                            const SizedBox(width: 8),

                            Expanded(

                              child: Text(

                                shop["shop_name"],

                                style: const TextStyle(

                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Row(

                          children: [

                            const Icon(

                              Icons.content_cut,

                              size: 18,

                              color: AppColors.primary,
                            ),

                            const SizedBox(width: 8),

                            Expanded(

                              child: Text(

                                barber["barbar_name"],

                                style: const TextStyle(

                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(

                          children: [

                            const Icon(
                              Icons.store,
                              size: 18,
                              color:
                              AppColors.primary,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              "Shop : ${booking["shop_id"]}",
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        Row(

                          children: [

                            const Icon(
                              Icons.content_cut,
                              size: 18,
                              color:
                              AppColors.primary,
                            ),

                            const SizedBox(width: 8),

                            Text(
                              "Barber : ${booking["barber_id"]}",
                            ),
                          ],
                        ),

                        const Divider(
                          height: 28,
                        ),

                        Row(

                          children: [

                            const Icon(
                              Icons.calendar_month,
                              color:
                              AppColors.primary,
                            ),

                            const SizedBox(width: 8),

                            Expanded(

                              child: Text(

                                  "${booking["booking_date"]} • ${booking["booking_time"]}",                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(

                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,

                          children: [

                            Expanded(

                              child: Text(

                                serviceNames,

                                maxLines: 2,

                                overflow: TextOverflow.ellipsis,

                                style: const TextStyle(

                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            Text(

                              "₹${booking["total_amount"]}",

                              style:
                              const TextStyle(

                                color:
                                AppColors.primary,

                                fontSize:
                                20,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}