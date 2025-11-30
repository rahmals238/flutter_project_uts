import 'package:flutter/material.dart';


class GridPage extends StatelessWidget {
const GridPage({super.key});


@override
Widget build(BuildContext context) {
final List<String> images = [
'item1.jpg', 'item2.jpg', 'item3.jpg', 'item4.jpg', 'item5.jpg',
'item6.jpg', 'item7.jpg', 'item8.jpg', 'item9.jpg', 'item10.jpg',
];

final List<String> titles = [
      "Klub Burger Baru",
      "Kelola Sampah dengan 3R",
      "Posyandu Siklus Hidup",
      "Class Meeting",
      "Dampak Sosial Informatika",
      "Lomba Poster Hari Pahlawan",
      "Lawan Hoax Jelang Pemilu",
      "Manfaat Membaca Buku Bagi Otak",
      "Sayembara Design",
      "Tips Sukses Pubertas",
    ];

 return Scaffold(
      appBar: AppBar(title: const Text('Grid Page')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.85,
          ),
          itemCount: images.length,
          itemBuilder: (_, index) {
            return Column(
              children: [
                Expanded(
                  child: Image.asset(
                    "assets/images/${images[index]}",
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  titles[index],                       //  otomatis ganti nama
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}