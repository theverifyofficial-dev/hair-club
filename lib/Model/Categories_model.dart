import 'package:flutter/material.dart';

class CategoryModel {
  final int id;
  final String name;
  final String image;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['service_name'],
      image:
      "https://verifyrealestateandservices.in/saloon/${json['service_image']}",
    );
  }
}

class CategoryCard extends StatelessWidget {

  final CategoryModel category;

  const CategoryCard({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      width: 150,

      margin: const EdgeInsets.only(right: 15),

      child: ClipRRect(

        borderRadius: BorderRadius.circular(22),

        child: Stack(

          fit: StackFit.expand,

          children: [

            Image.network(
              category.image,
              fit: BoxFit.cover,
            ),

            Container(

              decoration: BoxDecoration(

                gradient: LinearGradient(

                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [

                    Colors.transparent,

                    Colors.black.withOpacity(.85),
                  ],
                ),
              ),
            ),

            Positioned(

              left: 12,
              right: 12,
              bottom: 12,

              child: Text(

                category.name,

                maxLines: 2,

                overflow: TextOverflow.ellipsis,

                style: const TextStyle(

                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}