import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:tubesngawi/features/admin/database/database_helper.dart';
import '../services/student_session.dart';
import '../widgets/student_progress_slider.dart';
import 'student_course_page.dart';

class StudentHomePage extends StatefulWidget {
  const StudentHomePage({super.key});

  @override
  State<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  int _currentIndex = 0;
  String _studentName = "";
  int _studentId = 0;

  @override
  void initState() {
    super.initState();
    _loadSession();
  }

  Future<void> _loadSession() async {
    final name = await StudentSession.getName();
    final id = await StudentSession.getId() ?? 0;

    setState(() {
      _studentName = name;
      _studentId = id;
    });
  }

  void _logout() async {
    await StudentSession.logout();
    if (mounted) {
      // Clear navigation stack and go back to role selection
      Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> tabs = [
      _buildHomeTab(),
      _buildClassesTab(),
      _buildTestimonialsTab(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GakumonHub Student Portal',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF102A43),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: () {
              // Confirm logout dialog
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Keluar Aplikasi'),
                  content: const Text('Apakah Anda yakin ingin keluar dari portal siswa?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Batal'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _logout();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('Keluar'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: _studentId == 0 
          ? const Center(child: CircularProgressIndicator()) 
          : tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: const Color(0xFF0097A7),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.class_outlined),
            activeIcon: Icon(Icons.class_),
            label: 'Kelas Saya',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.rate_review_outlined),
            activeIcon: Icon(Icons.rate_review),
            label: 'Testimoni',
          ),
        ],
      ),
    );
  }

  // ======================
  // TAB 1: BERANDA
  // ======================
  Widget _buildHomeTab() {
    const Color darkNavy = Color(0xFF102A43);
    const Color greyText = Color(0xFF627D98);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Section
            Text(
              "Selamat Datang,\n$_studentName!",
              style: GoogleFonts.outfit(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: darkNavy,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Tempat terbaik untuk meningkatkan\npengetahuan dan keterampilan Anda.",
              style: GoogleFonts.inter(
                fontSize: 16,
                color: greyText,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 30),

            // Promo Banner
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0097A7), Color(0xFF028A94)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0097A7).withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Tingkatkan Skill Coding Anda",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Temukan kelas baru, pelajari web development, data science, dan dapatkan bimbingan langsung dari tentor ahli.",
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const StudentCoursePage()),
                      ).then((_) {
                        // Refresh state if returned
                        setState(() {});
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF028A94),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Cari Kelas Baru"),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            Text(
              "Mengapa Belajar Bersama Kami?",
              style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: darkNavy,
              ),
            ),
            const SizedBox(height: 12),
            _buildFeatureTile(Icons.verified_user, "Tentor Terverifikasi", "Semua tentor kami melewati proses verifikasi ketat oleh admin."),
            _buildFeatureTile(Icons.lock_clock, "Waktu Belajar Fleksibel", "Sesuaikan jadwal belajar harian Anda dengan mudah."),
            _buildFeatureTile(Icons.insights, "Pantau Progress Belajar", "Gunakan slider progress khusus kami untuk mencatat pencapaian belajar Anda."),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureTile(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFE0F2F1),
            child: Icon(icon, color: const Color(0xFF0097A7)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ======================
  // TAB 2: KELAS SAYA (CRUD 1)
  // ======================
  Widget _buildClassesTab() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: DatabaseHelper.instance.getEnrollmentsByStudent(_studentId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final enrollments = snapshot.data ?? [];

        if (enrollments.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.class_outlined, size: 64, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text(
                    'Anda Belum Terdaftar di Kelas Apapun',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Temukan kelas bimbingan yang Anda sukai dan mulailah belajar.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const StudentCoursePage()),
                      ).then((_) {
                        setState(() {});
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF028A94),
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Cari Kelas'),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: enrollments.length,
          itemBuilder: (context, index) {
            final classData = enrollments[index];
            final int id = classData['id'];
            final String courseName = classData['course_name'];
            final String notes = classData['notes'] ?? '';
            final double progress = classData['progress'] ?? 0.0;
            final String dateStr = classData['enrollment_date'];

            return Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            courseName,
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: const Color(0xFF102A43),
                            ),
                          ),
                        ),
                        // Date formatted using intl
                        Text(
                          DateFormat.yMMMd().format(DateTime.parse(dateStr)),
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (notes.isNotEmpty) ...[
                      Text(
                        'Target & Catatan:',
                        style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.teal.shade800),
                      ),
                      Text(
                        notes,
                        style: GoogleFonts.inter(color: Colors.grey.shade700, fontSize: 13),
                      ),
                      const SizedBox(height: 12),
                    ],
                    
                    // Custom slider with Gestures and Custom Drawing (onHorizontalDragUpdate)
                    const Text(
                      'Tarik Slider untuk Update Progress:',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey),
                    ),
                    StudentCustomProgressSlider(
                      progress: progress,
                      onChanged: (newProgress) async {
                        // DB UPDATE (CRUD Update progress)
                        await DatabaseHelper.instance.updateEnrollment({
                          'id': id,
                          'student_id': _studentId,
                          'course_name': courseName,
                          'notes': notes,
                          'progress': newProgress,
                          'enrollment_date': dateStr,
                        });
                      },
                    ),
                    
                    const Divider(height: 24),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Edit Note Button (CRUD Update notes)
                        TextButton.icon(
                          onPressed: () => _showEditNotesDialog(id, courseName, notes, progress, dateStr),
                          icon: const Icon(Icons.edit_note, size: 20),
                          label: const Text('Edit Catatan'),
                          style: TextButton.styleFrom(foregroundColor: const Color(0xFF028A94)),
                        ),
                        const SizedBox(width: 8),
                        // Unenroll Button (CRUD Delete)
                        TextButton.icon(
                          onPressed: () => _confirmUnenroll(id, courseName),
                          icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                          label: const Text('Batal Kelas', style: TextStyle(color: Colors.red)),
                          style: TextButton.styleFrom(foregroundColor: Colors.red),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditNotesDialog(int id, String courseName, String currentNotes, double progress, String dateStr) {
    final TextEditingController noteController = TextEditingController(text: currentNotes);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Edit Catatan: $courseName'),
        content: TextField(
          controller: noteController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Tulis target belajar Anda atau catatan progress...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              // CRUD Update Notes
              await DatabaseHelper.instance.updateEnrollment({
                'id': id,
                'student_id': _studentId,
                'course_name': courseName,
                'notes': noteController.text.trim(),
                'progress': progress,
                'enrollment_date': dateStr,
              });
              if (mounted) {
                Navigator.pop(context);
                setState(() {});
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF028A94), foregroundColor: Colors.white),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _confirmUnenroll(int id, String courseName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan Pendaftaran'),
        content: Text('Apakah Anda yakin ingin membatalkan pendaftaran kelas "$courseName"? Data progress Anda akan terhapus.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              // CRUD Delete Enrollment
              await DatabaseHelper.instance.deleteEnrollment(id);
              if (mounted) {
                Navigator.pop(context);
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Pendaftaran kelas berhasil dibatalkan.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );
  }

  // ======================
  // TAB 3: TESTIMONI (CRUD 2)
  // ======================
  Widget _buildTestimonialsTab() {
    return Column(
      children: [
        // Submit Testimonial Form (CRUD Create)
        _buildTestimonialForm(),
        const Divider(height: 1),
        // List of Current Student Testimonials (CRUD Read & Update/Delete)
        Expanded(child: _buildStudentTestimonialList()),
      ],
    );
  }

  final TextEditingController _commentController = TextEditingController();
  int _selectedRating = 5;
  bool _isSubmitting = false;

  Widget _buildTestimonialForm() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Bagikan Pengalaman Belajar Anda!',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Rating: ', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: List.generate(5, (index) {
                  int starVal = index + 1;
                  return IconButton(
                    icon: Icon(
                      Icons.star,
                      color: starVal <= _selectedRating ? Colors.amber : Colors.grey.shade300,
                    ),
                    onPressed: () {
                      setState(() {
                        _selectedRating = starVal;
                      });
                    },
                  );
                }),
              ),
            ],
          ),
          TextField(
            controller: _commentController,
            maxLines: 2,
            decoration: InputDecoration(
              hintText: 'Tulis komentar atau testimoni Anda tentang GakumonHub...',
              hintStyle: const TextStyle(fontSize: 13),
              border: const OutlineInputBorder(),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              suffixIcon: IconButton(
                icon: _isSubmitting
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.send, color: Color(0xFF028A94)),
                onPressed: _isSubmitting ? null : _submitTestimonial,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submitTestimonial() async {
    final comment = _commentController.text.trim();
    if (comment.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Testimoni tidak boleh kosong!')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      // CRUD Create Testimonial
      await DatabaseHelper.instance.insertTestimonial({
        'student_id': _studentId,
        'student_name': _studentName,
        'comment': comment,
        'rating': _selectedRating,
        'status': 'Pending', // requires Admin approval
      });

      _commentController.clear();
      setState(() {
        _selectedRating = 5;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Testimoni berhasil dikirim dan menunggu verifikasi Admin.')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengirim testimoni: $e')),
      );
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  Widget _buildStudentTestimonialList() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: DatabaseHelper.instance.getTestimonialsByStudent(_studentId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final testimonials = snapshot.data ?? [];

        if (testimonials.isEmpty) {
          return const Center(
            child: Text(
              'Belum ada testimoni yang Anda tulis.',
              style: TextStyle(color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: testimonials.length,
          itemBuilder: (context, index) {
            final t = testimonials[index];
            final int id = t['id'];
            final String comment = t['comment'];
            final int rating = t['rating'];
            final String status = t['status'];

            Color statusColor = Colors.orange;
            if (status == 'Approved') statusColor = Colors.green;
            if (status == 'Rejected') statusColor = Colors.red;

            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(5, (i) {
                            return Icon(
                              Icons.star,
                              size: 16,
                              color: i < rating ? Colors.amber : Colors.grey.shade300,
                            );
                          }),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: statusColor),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(comment, style: const TextStyle(fontSize: 14)),
                    const Divider(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Edit Testimonial Button (CRUD Update)
                        TextButton.icon(
                          onPressed: () => _showEditTestimonialDialog(id, comment, rating, status),
                          icon: const Icon(Icons.edit, size: 16),
                          label: const Text('Edit', style: TextStyle(fontSize: 12)),
                          style: TextButton.styleFrom(foregroundColor: const Color(0xFF028A94)),
                        ),
                        // Delete Testimonial Button (CRUD Delete)
                        TextButton.icon(
                          onPressed: () => _confirmDeleteTestimonial(id),
                          icon: const Icon(Icons.delete_outline, size: 16, color: Colors.red),
                          label: const Text('Hapus', style: TextStyle(color: Colors.red, fontSize: 12)),
                          style: TextButton.styleFrom(foregroundColor: Colors.red),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showEditTestimonialDialog(int id, String currentComment, int currentRating, String status) {
    final TextEditingController editController = TextEditingController(text: currentComment);
    int editRating = currentRating;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Edit Testimoni'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    const Text('Rating: '),
                    Row(
                      children: List.generate(5, (index) {
                        int starVal = index + 1;
                        return GestureDetector(
                          onTap: () {
                            setDialogState(() {
                              editRating = starVal;
                            });
                          },
                          child: Icon(
                            Icons.star,
                            size: 28,
                            color: starVal <= editRating ? Colors.amber : Colors.grey.shade300,
                          ),
                        );
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: editController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Edit testimoni Anda...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
              ElevatedButton(
                onPressed: () async {
                  final newComment = editController.text.trim();
                  if (newComment.isEmpty) return;

                  // CRUD Update Testimonial (status resets to Pending when edited)
                  await DatabaseHelper.instance.updateTestimonial({
                    'id': id,
                    'student_id': _studentId,
                    'student_name': _studentName,
                    'comment': newComment,
                    'rating': editRating,
                    'status': 'Pending',
                  });

                  if (mounted) {
                    Navigator.pop(context);
                    setState(() {});
                  }
                },
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF028A94), foregroundColor: Colors.white),
                child: const Text('Simpan'),
              ),
            ],
          );
        }
      ),
    );
  }

  void _confirmDeleteTestimonial(int id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Testimoni'),
        content: const Text('Apakah Anda yakin ingin menghapus testimoni ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () async {
              // CRUD Delete Testimonial
              await DatabaseHelper.instance.deleteTestimonial(id);
              if (mounted) {
                Navigator.pop(context);
                setState(() {});
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Testimoni berhasil dihapus.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
