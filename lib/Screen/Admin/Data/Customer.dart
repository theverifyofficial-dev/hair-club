import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:http/http.dart' as http;

class AdminCustomerScreen extends StatefulWidget {

  const AdminCustomerScreen({super.key});

  @override
  State<AdminCustomerScreen> createState() =>
      _AdminCustomerScreenState();
}

class _AdminCustomerScreenState
    extends State<AdminCustomerScreen> {

  List customers = [];

  List filteredCustomers = [];

  bool isLoading = true;

  final searchController =
  TextEditingController();

  @override
  void initState() {

    super.initState();

    loadCustomers();

    searchController.addListener(searchCustomer);
  }

  Future<void> loadCustomers() async {

    try {

      final response =
      await http.get(

        Uri.parse(
          "https://verifyrealestateandservices.in/saloon/get_customers.php",
        ),
      );

      final data =
      jsonDecode(response.body);

      if (data["status"] == true) {

        customers =
        data["data"];

        filteredCustomers =
            List.from(customers);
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

  void searchCustomer() {

    final query =
    searchController.text
        .toLowerCase();

    setState(() {

      filteredCustomers =
          customers.where((customer) {

            return customer["FullName"]

                .toString()

                .toLowerCase()

                .contains(query)

                ||

                customer["Mobile"]

                    .toString()

                    .contains(query)

                ||

                customer["Email"]

                    .toString()

                    .toLowerCase()

                    .contains(query);

          }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {

    final theme =
    Theme.of(context);

    return Scaffold(

      backgroundColor:
      theme.scaffoldBackgroundColor,

      appBar: AppBar(

        centerTitle: true,

        title: const Text(
          "Customers",
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadCustomers,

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
                      "Search customer",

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

                        "${filteredCustomers.length}",

                        style:
                        const TextStyle(

                          fontSize: 26,

                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(width: 8),

                      Text(

                        "Customers",

                        style: TextStyle(

                          color:
                          theme.hintColor,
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

                child: AppShimmerList(

                  itemCount: 8,

                  height: 100,
                ),
              )

                  : filteredCustomers.isEmpty

                  ? const Center(

                child: Text(

                  "No Customers Found",
                ),
              )

                  : ListView.builder(

                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),

                itemCount:
                filteredCustomers.length,

                itemBuilder:
                    (context,index){

                  final customer =
                  filteredCustomers[index];

                  final image =

                  customer["profile_image"];

                  return Container(

                    margin:
                    const EdgeInsets.only(
                      bottom: 16,
                    ),

                    padding:
                    const EdgeInsets.all(
                      16,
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
                            .04,
                          ),

                          blurRadius:
                          10,
                        )
                      ],
                    ),

                    child: Row(

                      children: [

                        CircleAvatar(

                          radius: 32,

                          backgroundColor:
                          AppColors.primary,

                          backgroundImage:

                          image != null

                              ? NetworkImage(

                            "https://verifyrealestateandservices.in/saloon/$image",
                          )

                              : null,

                          child:

                          image == null

                              ? Text(

                            customer[
                            "FullName"][0],

                            style:
                            const TextStyle(

                              color:
                              Colors.black,

                              fontWeight:
                              FontWeight.bold,
                            ),
                          )

                              : null,
                        ),

                        const SizedBox(
                          width: 15,
                        ),

                        Expanded(

                          child: Column(

                            crossAxisAlignment:
                            CrossAxisAlignment.start,

                            children: [

                              Text(

                                customer[
                                "FullName"],

                                style:
                                const TextStyle(

                                  fontWeight:
                                  FontWeight.bold,

                                  fontSize:
                                  17,
                                ),
                              ),

                              const SizedBox(
                                height: 6,
                              ),

                              Row(

                                children: [

                                  Icon(

                                    Icons.email,

                                    size: 17,

                                    color:
                                    theme.hintColor,
                                  ),

                                  const SizedBox(
                                    width: 5,
                                  ),

                                  Expanded(

                                    child: Text(

                                      customer[
                                      "Email"],

                                      overflow:
                                      TextOverflow
                                          .ellipsis,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                height: 6,
                              ),

                              Row(

                                children: [

                                  Icon(

                                    Icons.phone,

                                    size: 17,

                                    color:
                                    theme.hintColor,
                                  ),

                                  const SizedBox(
                                    width: 5,
                                  ),

                                  Text(

                                    customer[
                                    "Mobile"],
                                  ),
                                ],
                              ),
                            ],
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

                            customer["Gender"]
                                .toString()
                                .toLowerCase() ==

                                "men"

                                ?

                            Colors.blue
                                .withOpacity(
                              .12,
                            )

                                :

                            Colors.pink
                                .withOpacity(
                              .12,
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              30,
                            ),
                          ),

                          child: Text(

                            customer["Gender"],

                            style:
                            TextStyle(

                              fontWeight:
                              FontWeight.bold,

                              color:

                              customer["Gender"]
                                  .toString()
                                  .toLowerCase() ==

                                  "men"

                                  ?

                              Colors.blue

                                  :

                              Colors.pink,
                            ),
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