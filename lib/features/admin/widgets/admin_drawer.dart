import 'package:flutter/material.dart';

import '../screens/admin_dashboard_page.dart';
import '../screens/admin_login_page.dart';
import '../screens/admin_messages_page.dart';
import '../screens/admin_tentor_verification_page.dart';
import '../screens/admin_testimonials_page.dart';
import '../screens/admin_users_page.dart';

class AdminDrawer extends StatelessWidget {
  const AdminDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            decoration: BoxDecoration(color: Colors.teal),
            accountName: Text("Administrator"),
            accountEmail: Text("admin@gakumon.com"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.admin_panel_settings, color: Colors.teal, size: 30),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard), 
            title: const Text('Dashboard'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminDashboardPage()))
          ),
          ListTile(
            leading: const Icon(Icons.people), 
            title: const Text('Kelola User'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminUsersPage()))
          ),
          ListTile(
            leading: const Icon(Icons.message), 
            title: const Text('Pesan Customer Service'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminMessagesPage()))
          ),
          ListTile(
            leading: const Icon(Icons.verified), 
            title: const Text('Verifikasi Tentor'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminTentorPage()))
          ),
          ListTile(
            leading: const Icon(Icons.verified), 
            title: const Text('Data Testimoni'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminTestimonialsPage()))
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red), 
            title: const Text('Keluar'), 
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const AdminLoginPage()))
          ),
        ],
      ),
    );
  }
}
