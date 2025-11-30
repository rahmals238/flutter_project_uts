import 'package:flutter/material.dart';
import 'package:dashboard_app/widgets/custom_header.dart';
import 'package:dashboard_app/widgets/info_card.dart';
import 'detail_page.dart';
import 'grid_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // DATA
    final List<String> palingBanyakDilihat = ['Item 1', 'Item 4', 'Item 7'];
    final List<String> jarangDilihat = ['Item 2', 'Item 3'];

    // DATA POSTER
    final Map<String, String> posterPaths = {
      'Item 1': 'assets/images/item1.jpg',
      'Item 4': 'assets/images/item4.jpg',
      'Item 7': 'assets/images/item7.jpg',
      'Item 2': 'assets/images/item2.jpg',
      'Item 3': 'assets/images/item3.jpg',
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(223, 31, 34, 179),
        title: const Row(
          children: [
            Icon(Icons.dashboard, color: Colors.white),
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dashboard Informasi',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
                Text(
                  'Pojok Membaca',
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
              ],
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              /// HEADER
              const CustomHeader(),
              const SizedBox(height: 20),

              // CARD INFORMASI
              Row(
                children: [
                  Expanded(
                    child: _infoCard(
                      title: 'Paling Banyak Dilihat',
                      value: palingBanyakDilihat.length.toString(),
                      onTap: () {
                        _showPosterDialog(
                          context,
                          'Paling Banyak Dilihat',
                          palingBanyakDilihat,
                          posterPaths,
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _infoCard(
                      title: 'Jarang Dilihat',
                      value: jarangDilihat.length.toString(),
                      onTap: () {
                        _showPosterDialog(
                          context,
                          'Jarang Dilihat',
                          jarangDilihat,
                          posterPaths,
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // BUTTON DETAIL PAGE
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DetailPage()),
                  );
                },
                child: const Text("Pergi ke Detail Page"),
              ),

              const SizedBox(height: 12),

              // BUTTON GRID PAGE
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const GridPage()),
                  );
                },
                child: const Text("Pergi ke Grid Page"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==== INFO CARD (KONSISTEN) ====
  static Widget _infoCard({
    required String title,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color.fromARGB(204, 68, 127, 236),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // ==== POPUP POSTER ====
  void _showPosterDialog(
    BuildContext context,
    String title,
    List<String> items,
    Map<String, String> posters,
  ) {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  ...items.map((item) {
                    return Column(
                      children: [
                        Text("- $item"),
                        const SizedBox(height: 6),
                        if (posters[item] != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              posters[item]!,
                              width: 220,
                              height: 150,
                              fit: BoxFit.cover,
                            ),
                          ),
                        const SizedBox(height: 16),
                      ],
                    );
                  }).toList(),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Tutup"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
