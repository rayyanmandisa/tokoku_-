import 'package:flutter/material.dart';
import 'profile_screen.dart';

// Menggunakan StatelessWidget karena tampilan halaman ini statis
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        // actions digunakan untuk menaruh tombol di AppBar sebelah kanan
        actions: [
          // Tombol ikon yang bisa diklik
          IconButton(
            icon: const Icon(Icons.person), // Menampilkan ikon profil/orang
            onPressed: () {
              // Jika diklik, aplikasi akan pindah (push) ke halaman ProfileScreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      // Body menampilkan tulisan sederhana di tengah layar
      body: const Center(
        child: Text(
          'Selamat Datang di Tokoku!',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}