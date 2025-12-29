import 'package:flutter/material.dart';

import '../../widgets/student_common_appbar.dart';
// import '../../widgets/student_course_card.dart';
import '../../widgets/student_footer.dart';
import '../../widgets/student_text_field.dart';
import '../student_home_page.dart';

class StudentRegisterPage extends StatelessWidget {
  const StudentRegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const StudentCommonAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              const Text(
                'Buat Akun Baru Anda\nSekarang',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Masuk untuk melanjutkan pembelajaran Anda',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 30),

              const StudentInputLabel(text: 'Nama Lengkap'),
              const StudentCustomTextField(
                hintText: 'Masukkan Nama Lengkap Anda',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Email'),
              const StudentCustomTextField(
                hintText: 'Masukkan email Anda',
                icon: Icons.email_outlined,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Kata Sandi'),
              const StudentCustomTextField(
                hintText: 'Masukkan kata sandi Anda',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Konfirmasi Kata Sandi'),
              const StudentCustomTextField(
                hintText: 'Konfirmasi kata sandi Anda',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const StudentHomePage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF028A94),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    textStyle: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Daftar'),
                ),
              ),

              const SizedBox(height: 24),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const StudentFooter(),
    );
  }
}
