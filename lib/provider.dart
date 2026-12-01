import 'package:flutter/material.dart';
import 'package:provider/productmodel.dart';

class ShoppingProvider extends ChangeNotifier {
  List<Productmodel> products = [
    Productmodel(
      customIcon: Icons.phone_android,
      price: 15000,
      productName: "iPhone 15",
    ),
    Productmodel(
      customIcon: Icons.laptop,
      price: 25000,
      productName: "MacBook Air",
    ),
    Productmodel(
      customIcon: Icons.headphones,
      price: 3000,
      productName: "AirPods Pro",
    ),
    Productmodel(
      customIcon: Icons.watch,
      price: 5000,
      productName: "Apple Watch",
    ),
    Productmodel(customIcon: Icons.tablet, price: 12000, productName: "iPad"),
  ];

  List<Productmodel> cartList = [];

  void addToCard(Productmodel product) {
    if (!cartList.contains(product)) {
      cartList.add(product);
    }
    product.quantity++;
    notifyListeners();
  }

  void removeFormCard(Productmodel product) {
    if (product.quantity == 1) {
      cartList.remove(product);
      product.quantity = 0;
    } else {
      product.quantity--;
    }
    notifyListeners();
  }

  double calcTotal(Productmodel product) {
    double total = 0;
    for (Productmodel product in cartList) {
      total += product.quantity * product.price;
    }
    return total;
  }
}
