import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../widgets/admin_confirm_button.dart';
import '../widgets/admin_drawer.dart';

class AdminTestimonialsPage extends StatefulWidget {
  const AdminTestimonialsPage({super.key});

  @override
  State<AdminTestimonialsPage> createState() => _AdminTestimonialsPageState();
}

class _AdminTestimonialsPageState extends State<AdminTestimonialsPage> {
  List<Map<String, dynamic>> testimonials = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadTestimonials();
  }

  Future<void> loadTestimonials() async {
    setState(() {
      isLoading = true;
    });

    List<Map<String, dynamic>> list = await DatabaseHelper.instance.getAllTestimonials();

    // If database testimonials table is empty, insert default dummy testimonials for preview
    if (list.isEmpty) {
      await DatabaseHelper.instance.insertTestimonial({
        'student_id': 1,
        'student_name': 'Wenny Puteri',
        'comment': 'UI di web ini perlu perbaikan sedikit agar lebih ramah pengguna.',
        'rating': 3,
        'status': 'Pending',
      });
      await DatabaseHelper.instance.insertTestimonial({
        'student_id': 2,
        'student_name': 'Nindy',
        'comment': 'Materinya sangat bagus dan mudah dipahami! Terima kasih.',
        'rating': 5,
        'status': 'Approved',
      });
      await DatabaseHelper.instance.insertTestimonial({
        'student_id': 3,
        'student_name': 'Fara',
        'comment': 'Respon admin cepat, tapi videonya kadang buffering.',
        'rating': 4,
        'status': 'Rejected',
      });

      list = await DatabaseHelper.instance.getAllTestimonials();
    }

    setState(() {
      testimonials = list;
      isLoading = false;
    });
  }

  Future<void> _updateStatus(int id, String newStatus) async {
    final t = testimonials.firstWhere((element) => element['id'] == id);
    await DatabaseHelper.instance.updateTestimonial({
      'id': id,
      'student_id': t['student_id'],
      'student_name': t['student_name'],
      'comment': t['comment'],
      'rating': t['rating'],
      'status': newStatus,
    });
    loadTestimonials();
  }

  Future<void> _deleteTestimonial(int id) async {
    await DatabaseHelper.instance.deleteTestimonial(id);
    loadTestimonials();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AdminDrawer(),
      appBar: AppBar(
        title: const Text('Data Testimoni'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadTestimonials,
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : testimonials.isEmpty
              ? const Center(child: Text('Belum ada testimoni.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: testimonials.length,
                  itemBuilder: (context, index) {
                    final t = testimonials[index];
                    final int id = t['id'];
                    final String name = t['student_name'];
                    final String comment = t['comment'];
                    final int rating = t['rating'];
                    final String status = t['status'];

                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Section: Review Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(0xFF102A43),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    comment,
                                    style: TextStyle(
                                      color: Colors.grey.shade800,
                                      fontSize: 14,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  // Rating Stars
                                  Row(
                                    children: List.generate(
                                      5,
                                      (i) => Icon(
                                        Icons.star,
                                        size: 16,
                                        color: i < rating
                                            ? Colors.amber
                                            : Colors.grey.shade300,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  // Status Badge
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: _getStatusBgColor(status),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      "Status: $status",
                                      style: TextStyle(
                                        color: _getStatusTextColor(status),
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Right Section: Custom Long Press Confirm Buttons
                            Column(
                              children: [
                                if (status != 'Approved') ...[
                                  AdminConfirmLongPressButton(
                                    label: 'Setujui',
                                    icon: Icons.check_circle_outline,
                                    color: Colors.green,
                                    onConfirmed: () => _updateStatus(id, 'Approved'),
                                  ),
                                  const SizedBox(height: 8),
                                ],
                                if (status != 'Rejected') ...[
                                  AdminConfirmLongPressButton(
                                    label: 'Tolak',
                                    icon: Icons.highlight_off,
                                    color: Colors.orange,
                                    onConfirmed: () => _updateStatus(id, 'Rejected'),
                                  ),
                                  const SizedBox(height: 8),
                                ],
                                OutlinedButton.icon(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: const Text('Hapus Testimoni'),
                                        content: const Text('Apakah Anda yakin ingin menghapus testimoni ini secara permanen?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(context),
                                            child: const Text('Batal'),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                              _deleteTestimonial(id);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                              foregroundColor: Colors.white,
                                            ),
                                            child: const Text('Hapus'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.delete_outline, size: 14),
                                  label: const Text('Hapus', style: TextStyle(fontSize: 11)),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.red,
                                    side: const BorderSide(color: Colors.red),
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    minimumSize: const Size(80, 30),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'Approved':
        return Colors.green.shade100;
      case 'Rejected':
        return Colors.red.shade100;
      default:
        return Colors.orange.shade100;
    }
  }

  Color _getStatusTextColor(String status) {
    switch (status) {
      case 'Approved':
        return Colors.green.shade800;
      case 'Rejected':
        return Colors.red.shade800;
      default:
        return Colors.orange.shade800;
    }
  }
}
