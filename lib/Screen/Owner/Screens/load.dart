import 'package:flutter/material.dart';
import 'package:hair_club/Custom_widget/App_shimmer.dart';

class OwnerHomeShimmer extends StatelessWidget {

  const OwnerHomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            children: const [

              AppShimmer(height: 170),

              SizedBox(height: 20),

              AppShimmer(height: 120),

              SizedBox(height: 20),

              AppShimmer(height: 120),

              SizedBox(height: 20),

              AppShimmer(height: 80),

              SizedBox(height: 15),

              AppShimmer(height: 80),
            ],
          ),
        ),
      ),
    );
  }
}