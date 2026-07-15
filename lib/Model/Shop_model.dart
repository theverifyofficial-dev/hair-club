import 'package:hair_club/Model/Barber_model.dart';

class ShopModel {

  final String id;
  final String shopName;
  final String shopImage;
  final String startingPrice;
  final String address;
  final String ownerName;
  final String ownerNumber;
  final String totalSeats;
  final String totalBarbers;
  final String gender;
  final int totalBookingCount;
  final int monthlyBookingCount;
  final int totalRevenue;

  final List<BarberModel> barbers;

  final List<CategoryDetailModel> categoryDetails;


  ShopModel({

    required this.id,
    required this.shopName,
    required this.shopImage,
    required this.startingPrice,
    required this.address,
    required this.ownerName,
    required this.ownerNumber,
    required this.totalSeats,
    required this.totalBarbers,
    required this.gender,
    required this.barbers,
    required this.categoryDetails,
    required this.totalBookingCount,
    required this.monthlyBookingCount,
    required this.totalRevenue,

  });

  factory ShopModel.fromJson(
      Map<String,dynamic> json) {

    return ShopModel(

      id: json["id"].toString(),

      shopName:
      json["shop_name"] ?? "",

      shopImage:
      json["shop_image"] ?? "",

      startingPrice:
      json["starting_price"]
          .toString(),

      address:
      json["address"] ?? "",

      ownerName:
      json["shop_owner_name"] ?? "",

      ownerNumber:
      json["shop_owner_number"] ?? "",

      totalSeats:
      json["total_numer_of_seat"]
          .toString(),

      totalBarbers:
      json["total_number_of_barbar"]
          .toString(),

      gender:
      json["gender"] ?? "Unisex",

      totalBookingCount:
      int.tryParse(
        json["total_booking_count"].toString(),
      ) ??
          0,

      monthlyBookingCount:
      int.tryParse(
        json["monthly_booking_count"].toString(),
      ) ??
          0,

      totalRevenue:
      int.tryParse(
        json["total_revenue"].toString(),
      ) ??
          0,

      barbers:
      (json["barbers"] as List)

          .map(
            (e) =>
            BarberModel.fromJson(e),
      )

          .toList(),

      categoryDetails:

      (json["category_details"] as List?)

          ?.map(

            (e) =>

            CategoryDetailModel.fromJson(
              e,
            ),
      )

          .toList()

          ?? [],
    );
  }
}


class CategoryDetailModel {

  final String id;
  final String serviceName;
  final String serviceImage;
  final String gender;
  final String price;

  CategoryDetailModel({

    required this.id,
    required this.serviceName,
    required this.serviceImage,
    required this.gender,
    required this.price,
  });

  factory CategoryDetailModel.fromJson(
      Map<String, dynamic> json) {

    return CategoryDetailModel(

      id: json["id"].toString(),

      serviceName:
      json["service_name"] ?? "",

      serviceImage:
      json["service_image"] ?? "",

      gender:
      json["gender"] ?? "",

      price:
      json["price"]?.toString() ?? "0",
    );
  }
}