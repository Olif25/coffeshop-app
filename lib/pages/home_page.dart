import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  final List<Product> products = [
    Product(
      name: "Cappuccino",
      price: "Rp 25.000",
      image:
          "https://images.unsplash.com/photo-1509042239860-f550ce710b93",
    ),
    Product(
      name: "Latte",
      price: "Rp 28.000",
      image:
          "https://images.unsplash.com/photo-1498804103079-a6351b050096",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CoffeeShop Menu")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Padding(
            padding: const EdgeInsets.all(10),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(product: product),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.brown[100],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Image.network(
                      product.image,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                    SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product.name,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold)),
                        Text(product.price),
                      ],
                    ),
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child:
                          Icon(Icons.local_cafe, color: Colors.brown),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}