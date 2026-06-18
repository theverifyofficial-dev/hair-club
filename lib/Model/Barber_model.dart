class BarberModel {

  final String id;
  final String name;
  final String image;

  BarberModel({

    required this.id,
    required this.name,
    required this.image,
  });

  factory BarberModel.fromJson(
      Map<String,dynamic> json) {

    return BarberModel(

      id: json["id"].toString(),

      name:
      json["barbar_name"] ?? "",

      image:
      json["barbar_images"] ?? "",
    );
  }
}