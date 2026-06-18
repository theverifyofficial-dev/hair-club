class BookingModel {

  final Map<String,dynamic> booking;
  final Map<String,dynamic> customer;
  final Map<String,dynamic> shop;
  final Map<String,dynamic> barber;
  final List<dynamic> services;

  BookingModel({

    required this.booking,
    required this.customer,
    required this.shop,
    required this.barber,
    required this.services,
  });

  factory BookingModel.fromJson(
      Map<String,dynamic> json) {

    return BookingModel(

      booking:
      json["booking_details"],

      customer:
      json["customer_details"],

      shop:
      json["shop_details"],

      barber:
      json["barber_details"],

      services:
      json["service_details"] ?? [],
    );
  }
}