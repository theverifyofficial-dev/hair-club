import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';

class OwnerQuickAction extends StatelessWidget {

  final String title;

  final IconData icon;

  final VoidCallback? onTap;

  const OwnerQuickAction({

    super.key,

    required this.title,

    required this.icon,

    this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    return InkWell(

      borderRadius:
      BorderRadius.circular(22),

      onTap: onTap,

      child: Container(

        decoration: BoxDecoration(

          color: theme.cardColor,

          borderRadius:
          BorderRadius.circular(22),
        ),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(

              padding:
              const EdgeInsets.all(12),

              decoration: BoxDecoration(

                color:
                AppColors.primary.withOpacity(.15),

                shape: BoxShape.circle,
              ),

              child: Icon(

                icon,

                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 10),

            Text(

              title,

              style: const TextStyle(

                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }
}