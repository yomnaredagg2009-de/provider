import 'package:flutter/material.dart';
import 'package:provider/productmodel.dart';

//edit in new brach
class CustomProduct extends StatelessWidget {
  Productmodel product;
  CustomProduct({required this.product, super.key});

  //eyadiii
  //newcommmit
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Icon(product.customIcon),
          Text(product.productName),
          Text("\$${product.price}"),
          //  Consumer<>
        ],
      ),
    );
  }
}
