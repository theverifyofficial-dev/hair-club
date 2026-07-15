import 'package:flutter/material.dart';
import 'package:hair_club/Model/Shop_model.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class OwnerHeroCard extends StatelessWidget {

  final ShopModel shop;

  const OwnerHeroCard({
    super.key,
    required this.shop,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 230,

      decoration: BoxDecoration(

        borderRadius: BorderRadius.circular(28),

        image: DecorationImage(

          image: NetworkImage(

            "https://verifyrealestateandservices.in/saloon/${shop.shopImage}",
          ),

          fit: BoxFit.cover,
        ),
      ),

      child: Container(

        decoration: BoxDecoration(

          borderRadius: BorderRadius.circular(28),

          gradient: LinearGradient(

            begin: Alignment.topCenter,

            end: Alignment.bottomCenter,

            colors: [

              Colors.black.withOpacity(.15),

              Colors.black.withOpacity(.85),
            ],
          ),
        ),

        padding: const EdgeInsets.all(22),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(

              children: [

                const Icon(
                  Icons.verified,
                  color: AppColors.primary,
                ),

                const SizedBox(width: 8),

                const Text(

                  "Hair Club Partner",

                  style: TextStyle(

                    color: Colors.white,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Container(

                  padding: const EdgeInsets.symmetric(

                    horizontal: 14,

                    vertical: 6,
                  ),

                  decoration: BoxDecoration(

                    color: Colors.green,

                    borderRadius:
                    BorderRadius.circular(20),
                  ),

                  child: const Text(

                    "OPEN",

                    style: TextStyle(

                      color: Colors.white,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),

            const Spacer(),

            Text(

              shop.shopName,

              style: const TextStyle(

                color: Colors.white,

                fontSize: 30,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(

              children: [

                const Icon(

                  Icons.location_on,

                  color: Colors.white70,

                  size: 18,
                ),

                const SizedBox(width: 6),

                Expanded(

                  child: Text(

                    shop.address,

                    style: const TextStyle(

                      color: Colors.white70,
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height: 12),

            Row(

              children: [

                infoChip(

                  Icons.man,

                  shop.gender,
                ),

                const SizedBox(width: 10),

                infoChip(

                  Icons.chair,

                  "${shop.totalSeats} Seats",
                ),

                const SizedBox(width: 10),

                infoChip(

                  Icons.people,

                  "${shop.totalBarbers} Staff",
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget infoChip(
      IconData icon,
      String text,
      ) {

    return Container(

      padding: const EdgeInsets.symmetric(

        horizontal: 12,

        vertical: 6,
      ),

      decoration: BoxDecoration(

        color: Colors.white12,

        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Row(

        mainAxisSize: MainAxisSize.min,

        children: [

          Icon(
            icon,
            size: 15,
            color: AppColors.primary,
          ),

          const SizedBox(width: 5),

          Text(

            text,

            style: const TextStyle(

              color: Colors.white,
            ),
          )
        ],
      ),
    );
  }
}