import 'package:flutter/material.dart';
import 'package:hair_club/Model/Shop_model.dart';
import 'package:hair_club/Screen/Customer/Salon_detailpage.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class SalonCard extends StatelessWidget {

  final ShopModel shop;

  const SalonCard({

    super.key,

    required this.shop,
  })  ;

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Container(

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(28),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(

        children: [

          /// IMAGE

          ClipRRect(

            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(28),
              topRight: Radius.circular(28),
            ),

            child: Image.network(

              "https://verifyrealestateandservices.in/saloon/${shop.shopImage}",

              width: double.infinity,

              fit: BoxFit.cover,

              errorBuilder: (_, __, ___) {

                return Center(

                  child: Icon(
                    Icons.storefront,
                    size: 70,
                    color: theme.hintColor,
                  ),
                );
              },
            ),
          ),

          Padding(

            padding: const EdgeInsets.all(18),

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                /// NAME

                Row(

                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      shop.shopName,
                      style: TextStyle(
                        color: theme.textTheme.bodyLarge?.color,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(

                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(

                        color: AppColors.primary,

                        borderRadius:
                        BorderRadius.circular(20),
                      ),

                      child: Text(

                        shop.gender.isEmpty
                            ? "Unisex"
                            : shop.gender,

                        style: const TextStyle(

                          color: Colors.black,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    Container(

                      padding: const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        shape: BoxShape.circle,
                      ),

                      child: const Icon(
                        Icons.favorite_border,
                        color: AppColors.primary,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 12),

                /// LOCATION

                Row(

                  children: [

                    const Icon(
                      Icons.location_on,
                      color: AppColors.primary,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      shop.address,
                      style: TextStyle(
                        color: theme.hintColor,
                      ),
                    ),

                    const SizedBox(width: 18),

                    const Icon(
                      Icons.content_cut,
                      color: AppColors.primary,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      "${shop.totalBarbers} Barbers",
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                /// SERVICES

                Wrap(

                  spacing: 10,
                  runSpacing: 10,

                  children: [

                    serviceChip(
                      context,
                      "${shop.totalSeats} Seats",
                    ),

                    serviceChip(
                      context,
                      "${shop.totalBarbers} Barbers",
                    ),

                    serviceChip(
                      context,
                      shop.gender.isEmpty
                          ? "Unisex"
                          : shop.gender,
                    ),

                  ],
                ),

                const SizedBox(height: 20),

                /// PRICE + BUTTON

                Row(

                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [

                    Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Starts From",

                          style: TextStyle(
                            color: theme.hintColor,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "₹${shop.startingPrice}",
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    GestureDetector(
                      onTap: (){
                        Navigator.push(

                          context,

                          MaterialPageRoute(

                            builder: (_) =>

                                SalonDetailpage(
                                  shopId: shop.id,
                                ),
                          ),
                        );
                    },
                      child: Container(

                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 14,
                          ),

                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(16),
                          ),

                          child: const Text(

                            "View Salon",

                            style: TextStyle(

                              color: Colors.black,

                              fontWeight: FontWeight.bold,
                            ),
                          )
                      ),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget serviceChip(BuildContext context, String title){

    final theme = Theme.of(context);

    return Container(

      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),

      decoration: BoxDecoration(

        color: theme.brightness == Brightness.dark
            ? Colors.white10
            : Colors.black.withOpacity(0.05),

        borderRadius: BorderRadius.circular(12),
      ),

      child: Text(

        title,

        style: TextStyle(
          color: theme.textTheme.bodyLarge?.color,
          fontSize: 13,
        ),
      ),
    );
  }
}
