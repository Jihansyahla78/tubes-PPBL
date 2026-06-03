import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../widgets/admin_drawer.dart';
import '../widgets/admin_stat_card.dart';
import '../services/admin_session.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() =>
      _AdminDashboardPageState();
}

class _AdminDashboardPageState
    extends State<AdminDashboardPage> {
  
  @override
void initState() {
  super.initState();
  checkLogin();
  loadData();
}

void checkLogin() async {
  bool login = await AdminSession.isLogin();

  if (!mounted) return;

  if (!login) {
    Navigator.pushReplacementNamed(context, "/login");
  }
}

  int totalUsers = 0;
  int totalTentors = 0;

Future<void> loadData() async {
  final users = await DatabaseHelper.instance.getUsers();
  final tentors = await DatabaseHelper.instance.getTentors();

  setState(() {
    totalUsers = users.length;
    totalTentors = tentors.length;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Drawer Navigasi
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Dashboard Overview'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: const [
           Padding(
             padding: EdgeInsets.only(right: 16.0),
             child: CircleAvatar(
               backgroundColor: Colors.white24,
               child: Icon(Icons.person, color: Colors.white),
             ),
           )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Banner (Container Layout)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.teal.shade800,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.teal.withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ]
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Selamat Datang, Admin!',
                      style: TextStyle(
                        color: Colors.white, 
                        fontSize: 22, 
                        fontWeight: FontWeight.bold
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Pantau aktivitas belajar mengajar dan kelola data pengguna di sini.',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              
              const Text(
                "Statistik Cepat",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Penggunaan Wrap untuk Layout Grid Sederhana
          Wrap(
  spacing: 16,
  runSpacing: 16,
  children: [
    AdminStatCard(
      title: "Total User",
      count: totalUsers.toString(),
      icon: Icons.people,
      color: Colors.blue,
    ),
    AdminStatCard(
      title: "Total Tentor",
      count: totalTentors.toString(),
      icon: Icons.school,
      color: Colors.orange,
    ),
    const AdminStatCard(
      title: "Kelas",
      count: "8",
      icon: Icons.class_,
      color: Colors.purple,
    ),
    const AdminStatCard(
      title: "Pesan Baru",
      count: "5",
      icon: Icons.message,
      color: Colors.red,
    ),
  ],
),
            ],
          ),
        ),
      ),
    );
  }
}
