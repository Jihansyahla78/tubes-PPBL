import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/tentor_preferences.dart';
import 'tentor_home_page.dart';

class TentorLandingPage extends StatelessWidget {
  const TentorLandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    const Color darkPurple = Color(0xFF5E35B1);
    const Color lightPurple = Color(0xFFF3E5F5);

    return Scaffold(
      backgroundColor: lightPurple,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.school, size: 84, color: darkPurple),
              const SizedBox(height: 20),
              Text(
                "Selamat Datang, Tentor!",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: darkPurple,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Kelola pelajaran, jadwal, modul, dan siswa secara terpusat.",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]),
              ),
              const SizedBox(height: 36),
              FutureBuilder<String>(
                future: TentorPreferences.getLastVisitLabel(),
                builder: (context, snapshot) {
                  final label = snapshot.data ?? 'Memuat informasi terakhir...';
                  return Text(
                    'Terakhir dibuka: $label',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
                  );
                },
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 250,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () async {
                    await TentorPreferences.setLastSection('Dashboard');
                    await TentorPreferences.setFavoriteSubject('Matematika Dasar');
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
                child: Text(
                  "Kembali",
                  style: GoogleFonts.poppins(fontSize: 14, color: darkPurple),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
