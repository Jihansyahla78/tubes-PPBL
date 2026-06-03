import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import '../widgets/alert_dialog.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login(BuildContext context) {
    String email = emailController.text;
    String password = passwordController.text;

    if(email == "siswa@gaku.com" && password == "123456") {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      showCustomAlert(context, "Username atau password salah");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Gaku! Login", style: Theme.of(context).textTheme.headline6),
            SizedBox(height: 20),
            CustomTextField(controller: emailController, hintText: "Email"),
            SizedBox(height: 12),
            CustomTextField(controller: passwordController, hintText: "Password", obscureText: true),
            SizedBox(height: 20),
            CustomButton(text: "Login", onPressed: () => login(context)),
            SizedBox(height: 12),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/register'),
              child: Text("Belum punya akun? Daftar di sini", style: TextStyle(color: Colors.indigo)),
            )
          ],
        ),
      ),
    );
  }
}
