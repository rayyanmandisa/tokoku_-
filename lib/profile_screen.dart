import 'package:flutter/material.dart';

// Halaman profil statis
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Screen'),
        // Secara otomatis Flutter akan menambahkan tombol "Back" di sebelah kiri judul 
        // karena kita menggunakan Navigator.push dari HomeScreen.
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.account_circle, size: 100, color: Colors.blue),
            SizedBox(height: 16),
            Text(
              'Akun: Admin',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}