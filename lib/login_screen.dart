import 'package:flutter/material.dart';
import 'home_screen.dart';

// Menggunakan StatefulWidget karena kita butuh mengontrol state dari inputan user
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Menyiapkan controller sebagai penampung data inputan dari form/TextField
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Variabel boolean untuk fitur show/hide password
  bool isPasswordVisible = false;

  // Fungsi khusus untuk menjalankan logika simulasi login
  void login() {
    // Memasukkan data dari form ke dalam variabel string
    String username = usernameController.text;
    String password = passwordController.text;

    // Simulasi login: mengecek apakah username dan password sesuai dengan dummy data
    // (Perbaikan: Menggunakan '==' untuk perbandingan, bukan '=' assignment)
    if (username == 'admin' && password == '12345') {
      // Apabila sesuai, ganti ke halaman home 
      // pushReplacement digunakan agar user tidak bisa kembali ke halaman login dengan tombol 'back'
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      // Apabila tidak sesuai, tampilkan pesan notifikasi error di bagian bawah layar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username atau password salah!')),
      );
    }
  }

  // Dispose digunakan untuk membersihkan memori (menghindari memory leak) 
  // ketika halaman ini sudah tidak dipakai lagi
  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold memberikan kerangka visual dasar seperti AppBar dan Body
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      // Padding memberikan jarak antara elemen dengan tepi layar
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // Column digunakan untuk menyusun elemen UI secara vertikal (atas ke bawah)
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Posisi elemen di tengah layar
          children: [
            // TextField untuk tempat user mengetikkan username
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16), // Memberi jarak kosong antar elemen
            // TextField untuk password
            TextField(
              controller: passwordController,
              obscureText: !isPasswordVisible, // Menyembunyikan teks ketikan password
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            // Tombol untuk memicu eksekusi fungsi login()
            ElevatedButton(
              onPressed: login,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.infinity, // Membuat tombol memanjang secara horizontal
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}