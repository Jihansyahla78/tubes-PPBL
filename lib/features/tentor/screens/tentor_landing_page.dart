import 'package:flutter/material.dart';

import 'tentor_home_page.dart';

class TentorLandingPage extends StatelessWidget {
  const TentorLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkPurple = Color(0xFF5E35B1);
    const Color lightPurple = Color(0xFFF3E5F5);

    return Scaffold(
      backgroundColor: lightPurple,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80, color: darkPurple),
            const SizedBox(height: 20),
            const Text(
              "Selamat Datang, Tentor!",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: darkPurple,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Kelola pelajaran Anda dengan mudah",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TentorHomePage()),
                  );
                },
                child: const Text("Lanjut ke Dashboard", style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Kembali", style: TextStyle(color: darkPurple)),
            ),
          ],
        ),
      ),
    );
  }
}
