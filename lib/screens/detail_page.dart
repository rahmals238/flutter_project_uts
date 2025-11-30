import 'package:flutter/material.dart';
import 'detail_item_page.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override

  Widget build(BuildContext context) {

    final List<String> images = [

      'item1.jpg',

      'item2.jpg',

      'item3.jpg',

      'item4.jpg',

      'item5.jpg',

      'item6.jpg',

      'item7.jpg',

      'item8.jpg',

      'item9.jpg',

      'item10.jpg',

    ];

    final List<String> descriptions = [

      "Poster iklan dari Klub Burger yang mempromosikan produk Burger Sapi Panggang Baru seharga 42K. Visual burger yang besar dan menarik serta keunikan rasanya yang menggunakan sapi panggang dicelup minyak pedas dan mayo bawang putih buatan sendiri.",
      "Poster ini adalah materi edukasi tentang pengelolaan sampah dengan menerapkan prinsip 3R: Reduce, Reuse, dan Recycle. Poster ini menjelaskan apa itu 3R, memberikan tips praktis penerapannya, dan mencantumkan manfaatnya bagi lingkungan.",
      "Poster ini adalah pemberitahuan acara Posyandu Siklus Hidup yang akan diadakan pada Selasa, 3 Desember 2024, pukul 08.00–11.00 di Posyandu Mawar 03. Kegiatan utama meliputi imunisasi anak, penimbangan balita, pemeriksaan ibu hamil, dan pemeriksaan kesehatan umum (Cek Tensi dan Gula Darah GRATIS), serta pemeriksaan kolesterol/asam urat berbayar.",
      "Poster ini mengundang untuk Datang & Ramaikan Class Meeting dengan tema Bersama Meraih Prestasi, Bersatu dalam Kreasi. Acara akan berlangsung dari 15–19 Desember 2030, pukul 07.00–13.00 di Lapangan Sekolah Riberio. Kegiatan yang dilombakan meliputi Tenis Meja, Solo Vocal, Poster, Futsal, Permainan Tradisional, dan Voli.",
      "Poster edukasi yang menjelaskan mengenai Dampak Sosial Informatika yang terbagi menjadi dampak positif dan negatif. Dampak Positif yang disorot adalah mudahnya akses informasi/pendidikan, komunikasi/kolaborasi yang mudah, peluang ekonomi baru, dan peningkatan kualitas hidup. Sementara itu, Dampak Negatif meliputi ketimpangan digital, penurunan interaksi sosial, penyalahgunaan media sosial, cyberbullying, dan penyebaran hoaks. Pesan utamanya adalah memanfaatkan informatika dengan bijak.",
      "Lomba Desain Poster Hari Pahlawan (Pahlawanku Inspirasiku) yang diselenggarakan oleh Universitas Ma Chung secara GRATIS. Periode pendaftaran dan pengumpulan karya adalah 1–20 November 2023, dengan pengumuman pemenang pada 23 November 2023. Lomba ini menawarkan hadiah uang tunai untuk Juara 1 (Rp750.000), Juara 2 (Rp500.000), dan Juara 3 (Rp250.000).",
      "Infografis ini mengajak untuk Melawan Hoax Jelang Pemilu dan menjelaskan Dampak Hoax (menimbulkan ketakutan dan kegaduhan). Poster ini juga mengulas Tiga Alasan masyarakat mudah percaya hoax (kurangnya literasi, FOMO, dan algoritma media sosial).",
      "Poster edukasi ini membahas 'Manfaat Membaca Buku bagi Otak'. Disebutkan tiga manfaat utama: Mencegah Alzheimer, Menambah wawasan/pengetahuan, dan Menurunkan tingkat stres sebanyak 60%.",
      "Poster yang mengumumkan Sayembara Desain Kreatif untuk Iklan Majalah yang diselenggarakan oleh PT SHA Solo dengan Total Hadiah 10 Juta Rupiah. Poster menampilkan contoh-contoh desain iklan perusahaan dan mencantumkan informasi kontak.",
      "Poster edukasi ini memberikan Tips Sukses Pubertas yang meliputi empat poin utama: Mencari informasi tentang pubertas, Berbuat dan berpikir positif, Mendekatkan diri pada Tuhan Yang Maha Esa, dan Menjaga pergaulan dengan semua orang.",

    ];

    return Scaffold(

      appBar: AppBar(title: const Text("Detail Page")),

      body: Column(

        children: [

          // HEADER

          Container(

            width: double.infinity,

            padding: const EdgeInsets.all(24),

            color: const Color.fromARGB(255, 180, 219, 250),

            child: const Text(

              "Detail Informasi",

              textAlign: TextAlign.center,

              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),

            ),

          ),

          // LIST ITEM

          Expanded(

            child: ListView.builder(

              padding: const EdgeInsets.all(16),

              itemCount: images.length,

              itemBuilder: (context, index) {

                return Card(

                  child: ListTile(

                    leading: Image.asset(

                      'assets/images/${images[index]}',

                      width: 50,

                      height: 50,

                      fit: BoxFit.cover,

                    ),

                    title: Text("Item ke-${index + 1}"),

                    trailing: const Icon(Icons.arrow_forward_ios),

                    onTap: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(

                          builder: (_) => DetailItemPage(

                            image: images[index],

                            title: "Item ke-${index + 1}",

                            description: descriptions[index],

                          ),

                        ),

                      );

                    },

                  ),

                );

              },

            ),

          ),

        ],

      ),

    );

  }

}
