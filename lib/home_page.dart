import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String name;
  final String price;
  final String imgUrl;
  final String description;

  HomePage({
    required this.name,
    required this.price,
    required this.imgUrl,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: Colors.blueAccent,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            imgUrl,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),

          Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
          Text("Harga: $price"),

          ElevatedButton(
            child: Text("Lihat Detail"),
            onPressed: () {
              Navigator.pushNamed(context, '/second');
            },
          ),
        ],
      ),
    );
  }
}