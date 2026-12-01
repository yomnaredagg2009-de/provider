import 'package:flutter/material.dart';

class Productmodel {
  IconData customIcon;
  int quantity;
  String productName;
  int price;

  Productmodel({
    required this.customIcon,
    required this.price,
    required this.productName,
    this.quantity = 0,
  });
}
