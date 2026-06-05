import 'package:flutter/material.dart';
import '../student/screens/student_landing_page.dart';
import '../admin/screens/admin_login_page.dart';
import '../tentor/screens/tentor_landing_page.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8E9),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.school, size: 80, color: Color(0xFF102A43)),
            const SizedBox(height: 20),
            const Text(
              "GakumonHub",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Color(0xFF102A43),
              ),
            ),
            const SizedBox(height: 10),
            const Text("Pilih Akses Masuk"),
            const SizedBox(height: 40),
            
            // Tombol Siswa
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.person),
                label: const Text("Masuk Aplikasi Siswa"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0097A7),
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StudentLandingPage()),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            
            // Tombol Admin
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text("Masuk Halaman Admin"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.pinkAccent,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AdminLoginPage()),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            
            // Tombol Tentor
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.person_outline),
                label: const Text("Masuk Aplikasi Tentor"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TentorLandingPage()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}