import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;

import '../Shop_form.dart';

class AdminSalonScreen extends StatefulWidget {

  const AdminSalonScreen({super.key});

  @override
  State<AdminSalonScreen> createState() =>
      _AdminSalonScreenState();
}

class _AdminSalonScreenState
    extends State<AdminSalonScreen> {

  List salons = [];

  List filteredSalons = [];

  bool isLoading = true;

  final searchController =
  TextEditingController();

  @override
  void initState() {

    super.initState();

    loadSalons();

    searchController.addListener(searchSalon);
  }

  Future<void> loadSalons() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_shops.php",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        salons = data["data"];

        filteredSalons =
            List.from(salons);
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

  void searchSalon() {

    final query =
    searchController.text
        .toLowerCase();

    setState(() {

      filteredSalons =
          salons.where((salon) {

            return salon["shop_name"]

                .toString()

                .toLowerCase()

                .contains(query)

                ||

                salon["address"]

                    .toString()

                    .toLowerCase()

                    .contains(query)

                ||

                salon["shop_owner_name"]

                    .toString()

                    .toLowerCase()

                    .contains(query);

          }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        title: const Text(
          "Salons",
        ),

        centerTitle: true,
      ),

      floatingActionButton:

      FloatingActionButton(

        backgroundColor:
        AppColors.primary,

        onPressed: () {

          Navigator.push(

            context,

            MaterialPageRoute(
              builder: (_) => const AddShopScreen(),
            ),
          );     },

        child: const Icon(
          Icons.add,
          color: Colors.black,
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadSalons,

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
                      "Search Salon",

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

                        "${filteredSalons.length}",

                        style:
                        const TextStyle(

                          fontSize: 26,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(

                        "Salons",

                        style: TextStyle(

                          color:
                          theme.hintColor,
                        ),
                      ),
                    ],
                  )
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

                  itemCount: 5,

                  height: 360,
                ),
              )

                  : filteredSalons.isEmpty

                  ? const Center(

                child: Text(
                  "No Salons Found",
                ),
              )

                  : ListView.builder(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                itemCount:
                filteredSalons.length,

                itemBuilder:
                    (_, index) {

                  final salon =
                  filteredSalons[index];

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 22,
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

                            "https://verifyrealestateandservices.in/saloon/${salon["shop_image"]}",

                            height: 200,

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

                                children: [

                                  Expanded(

                                    child: Text(

                                      salon["shop_name"],

                                      style:
                                      const TextStyle(

                                        fontSize:
                                        20,

                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  Text(

                                    "₹${salon["starting_price"]}",

                                    style:
                                    const TextStyle(

                                      color:
                                      AppColors.primary,

                                      fontSize:
                                      22,

                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  )
                                ],
                              ),

                              const SizedBox(height: 10),

                              Row(

                                children: [

                                  const Icon(
                                    Icons.location_on,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),

                                  const SizedBox(width: 8),

                                  Expanded(
                                    child: Text(
                                      salon["address"],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              Row(

                                children: [

                                  const Icon(
                                    Icons.person,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),

                                  const SizedBox(width: 8),

                                  Expanded(
                                    child: Text(
                                      salon["shop_owner_name"],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 10),

                              Row(

                                children: [

                                  const Icon(
                                    Icons.phone,
                                    size: 18,
                                    color: AppColors.primary,
                                  ),

                                  const SizedBox(width: 8),

                                  Text(
                                    salon["shop_owner_number"],
                                  ),
                                ],
                              ),

                              const SizedBox(height: 18),

                              Row(

                                children: [

                                  Expanded(

                                    child: Container(

                                      padding:
                                      const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),

                                      decoration:
                                      BoxDecoration(

                                        color:
                                        AppColors.primary
                                            .withOpacity(.08),

                                        borderRadius:
                                        BorderRadius.circular(16),
                                      ),

                                      child: Column(

                                        children: [

                                          const Icon(
                                            Icons.event_seat,
                                            color: AppColors.primary,
                                          ),

                                          const SizedBox(height: 5),

                                          Text(

                                            "${salon["total_numer_of_seat"]} Seats",

                                            style:
                                            const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 15),

                                  Expanded(

                                    child: Container(

                                      padding:
                                      const EdgeInsets.symmetric(
                                        vertical: 14,
                                      ),

                                      decoration:
                                      BoxDecoration(

                                        color:
                                        AppColors.primary
                                            .withOpacity(.08),

                                        borderRadius:
                                        BorderRadius.circular(16),
                                      ),

                                      child: Column(

                                        children: [

                                          const Icon(
                                            Icons.content_cut,
                                            color: AppColors.primary,
                                          ),

                                          const SizedBox(height: 5),

                                          Text(

                                            "${salon["total_number_of_barbar"]} Barbers",

                                            style:
                                            const TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 18),

                              Row(

                                children: [

                                  Expanded(

                                    child:
                                    OutlinedButton.icon(

                                      onPressed: () {

                                        /// Edit
                                      },

                                      icon:
                                      const Icon(Icons.edit),

                                      label:
                                      const Text("Edit"),
                                    ),
                                  ),

                                  const SizedBox(width: 15),

                                  Expanded(

                                    child:
                                    ElevatedButton.icon(

                                      style:
                                      ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                      ),

                                      onPressed: () {

                                        /// Delete
                                      },

                                      icon:
                                      const Icon(
                                        Icons.delete,
                                        color: Colors.white,
                                      ),

                                      label:
                                      const Text(

                                        "Delete",

                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}