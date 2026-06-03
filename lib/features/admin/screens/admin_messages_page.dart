import 'package:flutter/material.dart';

import '../widgets/admin_drawer.dart';

class AdminMessagesPage extends StatelessWidget {
  const AdminMessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Pesan Customer Service'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Item Pesan 1 (Static Layout)
         Dismissible(
  key: UniqueKey(),
  direction: DismissDirection.endToStart,
  background: Container(
    alignment: Alignment.centerRight,
    padding: const EdgeInsets.only(right: 20),
    color: Colors.red,
    child: const Icon(Icons.delete, color: Colors.white),
  ),
  onDismissed: (_) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pesan dihapus")),
    );
  },
  child: MessageCard(
    sender: "Dewi (Mahasiswa)",
    email: "dewi@example.com",
    message: "Apakah ada voucher diskon untuk pendaftaran bulan ini?",
    time: "10:30 AM",
  ),
), 
          SizedBox(height: 10),
          // Item Pesan 2
         Dismissible(
  key: UniqueKey(),
  direction: DismissDirection.endToStart,
  background: Container(
    alignment: Alignment.centerRight,
    padding: const EdgeInsets.only(right: 20),
    color: Colors.red,
    child: const Icon(Icons.delete, color: Colors.white),
  ),
  onDismissed: (_) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pesan dihapus")),
    );
  },
  child: MessageCard(
    sender: "Budi Santoso",
    email: "budi@example.com",
    message: "Saya mengalami kendala saat login di aplikasi siswa.",
    time: "Yesterday",
  ),
),
          SizedBox(height: 10),
          // Item Pesan 3
          Dismissible(
  key: UniqueKey(),
  direction: DismissDirection.endToStart,
  background: Container(
    alignment: Alignment.centerRight,
    padding: const EdgeInsets.only(right: 20),
    color: Colors.red,
    child: const Icon(Icons.delete, color: Colors.white),
  ),
  onDismissed: (_) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Pesan dihapus")),
    );
  },
  child: MessageCard(
    sender: "Siti Aminah",
            email: "siti@example.com",
            message: "Bagaimana cara mendaftar menjadi tentor?",
            time: "2 Days ago",
  ),
),
        ],
      ),
    );
  }
}


class MessageCard extends StatelessWidget {
  final String sender;
  final String email;
  final String message;
  final String time;

  const MessageCard({
    super.key, 
    required this.sender, 
    required this.email, 
    required this.message, 
    required this.time
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(sender, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            Text(email, style: TextStyle(color: Colors.teal.shade700, fontSize: 13)),
            const Divider(height: 24),
            Text(message),
            const SizedBox(height: 16),
            // Tombol Aksi Layout
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                  onPressed: () {}, 
                  icon: const Icon(Icons.reply, size: 16), 
                  label: const Text("Balas")
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
