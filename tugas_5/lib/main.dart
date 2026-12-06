import 'package:flutter/material.dart';
import 'package:tugas_5/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Produk',
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> products = [
      {
        'nama': 'Laptop',
        'harga': '25.000.000',
        'deskripsi': 'Laptop tipis dan ringan dengan performa kencang untuk kerja kantoran, kuliah, hingga editing ringan. Layar jernih nyaman di mata, baterai tahan lama untuk mobilitas harian, dan bodi ringkas yang gampang masuk tas.',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTPsIvDFbVeo6bMcr5p4Vgc5fAiwftp3gfCC_sfuAgPQg&s=10',
      },
      {
        'nama': 'Vacuum Cleaner',
        'harga': '1.500.000',
        'deskripsi': 'Vacuum Cleaner Praktis untuk Kebersihan Maksimal Sehari-Hari Dirancang untuk membantu membersihkan debu halus, kotoran kering, dan serpihan kecil di berbagai permukaan',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfVlhF7TuMhpsyaO9qhT-RRPHj3I0U0Er7AdMpvjRLIQ&s=10',
      },
      {
        'nama': 'PlayStation 5',
        'harga': '15.500.000',
        'deskripsi': 'konsol game generasi kesembilan buatan Sony Interactive Entertainment yang dirilis secara global pada akhir 2020 dan masuk ke Indonesia pada Januari 2021.',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSxuMlk-aN_nG_EuGFCDcy8JVJvT7WpZLs1aSBp1usNfA&s=10',
      },
      {
        'nama': 'Television',
        'harga': '5.000.000',
        'deskripsi': 'Televisi layar datar untuk menonton film, berita, dan acara favorit keluarga.',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcST02ShLHpLFwuJEXiONn96Q0MuqtSy3aH4p3ufmqNn8g&s=10',
      },
      {
        'nama': 'Samsung Galaxy Z Fold Ultra',
        'harga': '32.500.000',
        'deskripsi': 'ponsel lipat bergaya lebih lebar dan ringkas dengan bobot 201 gram serta ketebalan 4,5 mm saat dibuka (dan 9,7 mm saat dilipat).',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9GT6fM4O16a_3n13AKMI5cfNOBxGtXU4B4a0GdCSgOQ&s=10',
      },
      {
        'nama': 'iPhone Duo',
        'harga': '46.500.000',
        'deskripsi': 'ponsel pintar lipat pertama dari Apple yang dibuka seperti buku, dengan layar lipat dalam 7,6 inci dan layar luar sekitar 5,4 inci.',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQZnfCYvYnsW2Wm2KOKQYTPhExqs8TnmVLwadOTnmU7KQ&s=10',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRODUK - PRODUK ELEKTRONIK',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        leading: const Icon(Icons.shopping_cart, color: Colors.white, size: 30),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: SizedBox(
              width: 56,
              height: 56,
              child: Image.network(
                product['image'],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image_not_supported),
              ),
            ),
            title: Text(product['nama']),
            subtitle: Text('Harga : ${product['harga']}'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(
                    itemTitle: product['nama'],
                    itemPrice: product['harga'],
                    itemImage: product['image'],
                    itemDescription: product['deskripsi'],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}