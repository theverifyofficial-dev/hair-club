import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;

class AdminServiceScreen extends StatefulWidget {

  const AdminServiceScreen({super.key});

  @override
  State<AdminServiceScreen> createState() =>
      _AdminServiceScreenState();
}

class _AdminServiceScreenState
    extends State<AdminServiceScreen> {

  List services = [];

  List filteredServices = [];

  bool isLoading = true;

  final searchController =
  TextEditingController();

  @override
  void initState() {

    super.initState();

    loadServices();

    searchController.addListener(searchService);
  }

  Future<void> loadServices() async {

    try {

      final response = await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_services.php",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        services = data["data"];

        filteredServices =
            List.from(services);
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

  void searchService() {

    final query =
    searchController.text
        .toLowerCase();

    setState(() {

      filteredServices =
          services.where((service) {

            return service["service_name"]

                .toString()

                .toLowerCase()

                .contains(query)

                ||

                service["gender"]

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

        centerTitle: true,

        title: const Text(
          "Services",
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadServices,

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
                      "Search Service",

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

                  itemCount: 8,

                  height: 110,
                ),
              )

                  : filteredServices.isEmpty

                  ? Column(

                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  Icon(

                    Icons.content_cut,

                    size: 80,

                    color:
                    AppColors.primary
                        .withOpacity(.6),
                  ),

                  const SizedBox(height: 20),

                  const Text(

                    "No Services Available",

                    style: TextStyle(

                      fontSize: 20,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              )

                  : ListView.builder(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                itemCount:
                filteredServices.length,

                itemBuilder:
                    (_, index) {

                  final service =
                  filteredServices[index];

                  final image =

                      "https://verifyrealestateandservices.in/saloon/${service["service_image"]}";

                  final isMen =

                      service["gender"]
                          .toString()
                          .toLowerCase() ==

                          "men";

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 20,
                    ),

                    decoration: BoxDecoration(

                      color: theme.cardColor,

                      borderRadius:
                      BorderRadius.circular(22),
                    ),

                    child: InkWell(

                      borderRadius:
                      BorderRadius.circular(22),

                      onTap: () {},

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          /// IMAGE

                          ClipRRect(

                            borderRadius:
                            const BorderRadius.vertical(

                              top: Radius.circular(22),
                            ),

                            child: Image.network(

                              image,

                              height: 180,

                              width: double.infinity,

                              fit: BoxFit.cover,
                            ),
                          ),

                          Padding(

                            padding:
                            const EdgeInsets.all(18),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [

                                Text(

                                  service["service_name"],

                                  style: const TextStyle(

                                    fontSize: 20,

                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(

                                  isMen

                                      ? "Men's Grooming"

                                      : "Women's Grooming",

                                  style: TextStyle(

                                    color: theme.hintColor,
                                  ),
                                ),

                                const SizedBox(height: 16),

                                Row(

                                  children: [

                                    Container(

                                      padding:
                                      const EdgeInsets.symmetric(

                                        horizontal: 14,

                                        vertical: 7,
                                      ),

                                      decoration:
                                      BoxDecoration(

                                        color: AppColors.primary
                                            .withOpacity(.12),

                                        borderRadius:
                                        BorderRadius.circular(30),
                                      ),

                                      child: Row(

                                        children: [

                                          Icon(

                                            isMen

                                                ? Icons.man

                                                : Icons.woman,

                                            size: 18,

                                            color:
                                            AppColors.primary,
                                          ),

                                          const SizedBox(width: 5),

                                          Text(

                                            service["gender"],

                                            style:
                                            const TextStyle(

                                              fontWeight:
                                              FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const Spacer(),

                                    Text(

                                      "#${service["id"]}",

                                      style: TextStyle(

                                        color:
                                        theme.hintColor,
                                      ),
                                    ),

                                    const SizedBox(width: 10),

                                    const Icon(

                                      Icons.arrow_forward_ios,

                                      size: 16,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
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