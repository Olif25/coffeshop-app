import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailPage extends StatelessWidget {
  final Product product;
  final TextEditingController controller = TextEditingController();

  DetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  product.image,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Icon(Icons.favorite,
                        color: Colors.white, size: 30),
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text(product.price,
                      style: TextStyle(
                          fontSize: 18, color: Colors.brown)),
                  SizedBox(height: 20),
                  TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      labelText: "Jumlah Pesanan",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  SizedBox(height: 20),
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          SnackBar(
                            content: Text(
                                "Pesan ${controller.text} ${product.name}"),
                          ),
                        );
                      },
                      child: Text("Pesan Sekarang"),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}