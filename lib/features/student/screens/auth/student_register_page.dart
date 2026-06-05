import 'package:flutter/material.dart';
import 'package:tubesngawi/features/admin/database/database_helper.dart';
import '../../widgets/student_common_appbar.dart';
import '../../widgets/student_footer.dart';
import '../../widgets/student_text_field.dart';

class StudentRegisterPage extends StatefulWidget {
  const StudentRegisterPage({super.key});

  @override
  State<StudentRegisterPage> createState() => _StudentRegisterPageState();
}

class _StudentRegisterPageState extends State<StudentRegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      _showSnackbar('Semua field wajib diisi!');
      return;
    }

    if (password != confirmPassword) {
      _showSnackbar('Kata sandi dan konfirmasi tidak cocok!');
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final existingUser = await DatabaseHelper.instance.getUserByEmail(email);
      if (existingUser != null) {
        _showSnackbar('Email sudah terdaftar!');
        setState(() {
          isLoading = false;
        });
        return;
      }

      await DatabaseHelper.instance.insertUser({
        'nama': name,
        'role': 'Siswa',
        'aktif': 1,
        'email': email,
        'password': password,
      });

      _showSnackbar('Pendaftaran berhasil! Silakan masuk.');
      if (mounted) {
        Navigator.pop(context);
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
                'Daftar untuk memulai perjalanan pembelajaran Anda',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey[600]),
              ),
              const SizedBox(height: 30),

              const StudentInputLabel(text: 'Nama Lengkap'),
              StudentCustomTextField(
                controller: nameController,
                hintText: 'Masukkan Nama Lengkap Anda',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Email'),
              StudentCustomTextField(
                controller: emailController,
                hintText: 'Masukkan email Anda',
                icon: Icons.email_outlined,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Kata Sandi'),
              StudentCustomTextField(
                controller: passwordController,
                hintText: 'Masukkan kata sandi Anda',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 16),

              const StudentInputLabel(text: 'Konfirmasi Kata Sandi'),
              StudentCustomTextField(
                controller: confirmPasswordController,
                hintText: 'Konfirmasi kata sandi Anda',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _register,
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
                      : const Text('Daftar'),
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
