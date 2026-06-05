import 'package:flutter/material.dart';
import 'package:tubesngawi/features/admin/database/database_helper.dart';
import '../../widgets/student_common_appbar.dart';
import '../../widgets/student_footer.dart';
import '../../widgets/student_text_field.dart';
import '../../services/student_session.dart';
import '../student_home_page.dart';
import 'student_register_page.dart';

class StudentLoginPage extends StatefulWidget {
  const StudentLoginPage({super.key});

  @override
  State<StudentLoginPage> createState() => _StudentLoginPageState();
}

class _StudentLoginPageState extends State<StudentLoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showSnackbar('Email dan kata sandi wajib diisi!');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final user = await DatabaseHelper.instance.getUserByEmailAndPassword(email, password);

      if (user != null) {
        if (user['role'] != 'Siswa') {
          _showSnackbar('Silakan login menggunakan portal yang sesuai.');
          setState(() {
            isLoading = false;
          });
          return;
        }

        if (user['aktif'] != 1) {
          _showSnackbar('Akun Anda dinonaktifkan oleh Admin.');
          setState(() {
            isLoading = false;
          });
          return;
        }

        // Save session using SharedPreferences
        await StudentSession.login(
          user['id'] as int,
          user['nama'] as String,
          user['email'] as String,
        );

        if (mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const StudentHomePage()),
          );
        }
      } else {
        _showSnackbar('Email atau kata sandi salah!');
      }
    } catch (e) {
      _showSnackbar('Terjadi kesalahan: $e');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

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
              const SizedBox(height: 40),
              const Text(
                'Selamat Datang\nKembali',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Masuk untuk melanjutkan pembelajaran Anda',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 40),

              const StudentInputLabel(text: 'Email'),
              StudentCustomTextField(
                controller: emailController,
                hintText: 'Masukkan email Anda',
                icon: Icons.email_outlined,
              ),
              const SizedBox(height: 20),

              const StudentInputLabel(text: 'Kata Sandi'),
              StudentCustomTextField(
                controller: passwordController,
                hintText: 'Masukkan kata sandi Anda',
                icon: Icons.lock_outline,
                obscureText: true,
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _login,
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
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Masuk'),
                ),
              ),
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const StudentRegisterPage()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF028A94),
                    side: const BorderSide(color: Color(0xFF028A94), width: 2),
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