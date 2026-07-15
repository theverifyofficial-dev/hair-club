import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../Model/Shop_model.dart';
import 'Screens/First.dart';
import 'Screens/OwnerDashBoard.dart';
import 'Screens/load.dart';

class OwnerHomeScreen extends StatefulWidget {
  const OwnerHomeScreen({super.key});

  @override
  State<OwnerHomeScreen> createState() => _OwnerHomeScreenState();
}

class _OwnerHomeScreenState extends State<OwnerHomeScreen> {
  ShopModel? shop;

  bool isLoading = true;

  bool hasSalon = false;

  @override
  void initState() {
    super.initState();

    loadOwnerSalon();
  }

  Future<void> loadOwnerSalon() async {
    try {
      final prefs =
      await SharedPreferences.getInstance();

      final ownerNumber =
          prefs.getString("number") ?? "";

      final response = await http.get(

        Uri.parse(

          "https://verifyrealestateandservices.in/saloon/show_api_shop_owner.php?shop_owner_number=$ownerNumber",
        ),
      );

      final data = jsonDecode(response.body);

      if (data["status"] == true &&
          data["data"].isNotEmpty) {
        shop = ShopModel.fromJson(
          data["data"][0],
        );

        hasSalon = true;
      } else {
        hasSalon = false;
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

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return OwnerHomeShimmer();
    }

    if (!hasSalon) {
      return RegisterSalonScreen(
        onRefresh: loadOwnerSalon,
      );
    }

    return OwnerDashboard(shop: shop!,);
  }

}