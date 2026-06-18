import 'package:flutter/material.dart';

class SelectedService {

  int serviceId;

  String serviceName;

  TextEditingController priceController;

  SelectedService({

    required this.serviceId,

    required this.serviceName,

    required this.priceController,
  });
}
