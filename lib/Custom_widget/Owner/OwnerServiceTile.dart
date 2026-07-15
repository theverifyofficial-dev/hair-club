import 'package:flutter/material.dart';
import 'package:hair_club/Utilites/App_Color.dart';

import '../../Model/Shop_model.dart';

class OwnerServiceTile extends StatelessWidget {

  final CategoryDetailModel service;

  const OwnerServiceTile({

    super.key,

    required this.service,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);

    final isMen =
        service.gender.toLowerCase() == "men";

    return Container(

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(

        color: theme.cardColor,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(.04),

            blurRadius: 8,
          )
        ],
      ),

      child: Row(

        children: [

          ClipRRect(

            borderRadius:
            BorderRadius.circular(14),

            child: Image.network(

              "https://verifyrealestateandservices.in/saloon/${service.serviceImage}",

              width: 60,

              height: 60,

              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(

                  service.serviceName,

                  style: const TextStyle(

                    fontWeight: FontWeight.bold,

                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 8),

                Row(

                  children: [

                    Container(

                      padding:
                      const EdgeInsets.symmetric(

                        horizontal: 10,

                        vertical: 4,
                      ),

                      decoration: BoxDecoration(

                        color:

                        isMen

                            ? Colors.blue.withOpacity(.12)

                            : Colors.pink.withOpacity(.12),

                        borderRadius:
                        BorderRadius.circular(20),
                      ),

                      child: Text(

                        service.gender,

                        style: TextStyle(

                          color:

                          isMen

                              ? Colors.blue

                              : Colors.pink,

                          fontWeight: FontWeight.bold,

                          fontSize: 12,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Text(

                      "#${service.id}",

                      style: TextStyle(

                        color: theme.hintColor,

                        fontSize: 12,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),

          Column(

            crossAxisAlignment:
            CrossAxisAlignment.end,

            children: [

              const Text(

                "Price",

                style: TextStyle(

                  color: Colors.grey,

                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 4),

              Text(

                "₹${service.price}",

                style: const TextStyle(

                  color: AppColors.primary,

                  fontWeight: FontWeight.bold,

                  fontSize: 20,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}