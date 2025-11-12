import 'package:flutter/material.dart';
import 'package:pertemuan5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Katalog Barang',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> products = [
      'Laptop MacBook',
      'Iphone 17 ProMax',
      'Vision Pro',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('Daftar Barang'), centerTitle: true, backgroundColor: Colors.blueAccent,),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product),
            trailing: Icon(Icons.arrow_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(itemTitle: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
