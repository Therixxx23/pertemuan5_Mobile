import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String itemTitle;
  const DetailPage({super.key, required this.itemTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(itemTitle)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ini Halaman Untuk detail:'),
            SizedBox(height: 20),
            Text(itemTitle),
          ],
        ),
      ),
    );
  }
}
