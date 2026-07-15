import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';
import 'package:animated_flip_counter/animated_flip_counter.dart';

class OwnerStatCard extends StatelessWidget {

  final String title;

  final num value;

  final bool isCurrency;

  final IconData icon;



  const OwnerStatCard({

    super.key,

    required this.title,

    required this.value,

    required this.icon,

    this.isCurrency = false,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return Container(

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius:
        BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(.05),

            blurRadius: 10,
          )
        ],
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Icon(

            icon,

            color: AppColors.primary,

            size: 30,
          ),

          const Spacer(),

          AnimatedFlipCounter(

            value: value,

            prefix: isCurrency ? "₹" : "",

            duration: const Duration(milliseconds: 700),

            textStyle: const TextStyle(

              fontSize: 28,

              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(

            title,

            maxLines: 2,

            overflow: TextOverflow.ellipsis,

            style: TextStyle(

              color: theme.hintColor,

              height: 1.2,

              fontSize: 13,
            ),
          )
        ],
      ),
    );
  }
}