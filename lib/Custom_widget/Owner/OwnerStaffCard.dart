import 'package:flutter/material.dart';
import 'package:hair_club/Model/Barber_model.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class OwnerStaffCard extends StatelessWidget {

  final BarberModel barber;

  const OwnerStaffCard({

    super.key,

    required this.barber,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Container(

      width: 140,

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(.05),

            blurRadius: 10,
          )
        ],
      ),

      child: Padding(

        padding: const EdgeInsets.all(14),

        child: Column(

          children: [

            CircleAvatar(

              radius: 32,

              backgroundColor: AppColors.primary,

              backgroundImage: NetworkImage(

                "https://verifyrealestateandservices.in/saloon/${barber.image}",
              ),
            ),

            const SizedBox(height: 12),

            Text(

              barber.name,

              maxLines: 1,

              overflow: TextOverflow.ellipsis,

              textAlign: TextAlign.center,

              style: const TextStyle(

                fontWeight: FontWeight.bold,

                fontSize: 16,
              ),
            ),

            const SizedBox(height: 6),

            Text(

              "Salon Staff",

              style: TextStyle(

                color: theme.hintColor,

                fontSize: 12,
              ),
            ),

            const Spacer(),

            Container(

              padding: const EdgeInsets.symmetric(

                horizontal: 10,

                vertical: 4,
              ),

              decoration: BoxDecoration(

                color: Colors.green.withOpacity(.12),

                borderRadius: BorderRadius.circular(20),
              ),

              child: const Text(

                "Available",

                style: TextStyle(

                  color: Colors.green,

                  fontWeight: FontWeight.bold,

                  fontSize: 11,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}