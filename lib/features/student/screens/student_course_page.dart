import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tubesngawi/features/admin/database/database_helper.dart';
import '../services/student_session.dart';
import '../widgets/student_course_card.dart';
import 'auth/student_login_page.dart';

class StudentCoursePage extends StatefulWidget {
  const StudentCoursePage({super.key});

  @override
  State<StudentCoursePage> createState() => _StudentCoursePageState();
}

class _StudentCoursePageState extends State<StudentCoursePage> {
  final Color darkBlue = const Color(0xFF13304A);
  final Color tealColor = const Color(0xFF028A94);
  final Color greenColor = const Color(0xFF5EA84D);
  final Color lightGreenBg = const Color(0xFFF4FAF4);

  bool _isLoggedIn = false;
  int _studentId = 0;

  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    final loggedIn = await StudentSession.isLogin();
    final id = await StudentSession.getId() ?? 0;
    setState(() {
      _isLoggedIn = loggedIn;
      _studentId = id;
    });
  }

  Future<void> _enrollInCourse(String courseName) async {
    if (!_isLoggedIn) {
      // Not logged in, redirect to login page
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const StudentLoginPage()),
      ).then((_) => _checkLogin()); // recheck when returning
      return;
    }

    try {
      // Check if already enrolled
      final list = await DatabaseHelper.instance.getEnrollmentsByStudent(_studentId);
      final isAlreadyEnrolled = list.any((item) => item['course_name'] == courseName);

      if (isAlreadyEnrolled) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Anda sudah terdaftar di kelas "$courseName"!'),
              backgroundColor: Colors.orange,
            ),
          );
        }
        return;
      }

      // CRUD Create Enrollment
      await DatabaseHelper.instance.insertEnrollment({
        'student_id': _studentId,
        'course_name': courseName,
        'notes': 'Target: Menyelesaikan kelas dengan pemahaman mendalam.',
        'progress': 0.0,
        'enrollment_date': DateTime.now().toIso8601String(),
      });

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Pendaftaran Berhasil!'),
            content: Text('Selamat! Anda telah terdaftar di kelas "$courseName". Silakan cek tab "Kelas Saya" untuk mulai belajar.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // close dialog
                  Navigator.pop(context); // go back to dashboard/home page
                },
                child: const Text('Ke Dashboard'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal melakukan pendaftaran: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: darkBlue,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.menu_book, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text(
              'GakumonHub',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Popular Courses & Features',
                style: GoogleFonts.outfit(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 16),
            StudentCourseCard(
              imageUrl: 'https://images.unsplash.com/photo-1587620962725-abab7fe55159?q=80&w=600&auto=format&fit=crop',
              title: 'Advanced Web Development',
              description: 'Dive deep into modern web frameworks and build scalable applications with hands-on projects.',
              buttonText: _isLoggedIn ? 'Enroll Now' : 'Explore Course',
              buttonColor: tealColor,
              onPressed: () => _enrollInCourse('Advanced Web Development'),
            ),
            StudentCourseCard(
              imageUrl: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?q=80&w=600&auto=format&fit=crop',
              title: 'Data Science with Python',
              description: 'Learn data analysis, machine learning, and visualization techniques using Python libraries.',
              buttonText: _isLoggedIn ? 'Enroll Now' : 'View Details',
              buttonColor: tealColor,
              onPressed: () => _enrollInCourse('Data Science with Python'),
            ),
            StudentCourseCard(
              imageUrl: 'https://images.unsplash.com/photo-1557838923-2985c318be48?q=80&w=600&auto=format&fit=crop',
              title: 'Digital Marketing Fundamentals',
              description: 'Master SEO, social media marketing, email campaigns, and content strategy for business growth.',
              buttonText: 'Enroll Now',
              buttonColor: tealColor,
              onPressed: () => _enrollInCourse('Digital Marketing Fundamentals'),
            ),
            const SizedBox(height: 20),
            if (!_isLoggedIn) ...[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: lightGreenBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Icon(Icons.check_circle_outline, color: greenColor, size: 48),
                    const SizedBox(height: 12),
                    const Text(
                      'Ready to Get Started?',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Join thousands of learners today and begin your free trial!',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const StudentLoginPage()),
                          ).then((_) => _checkLogin());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: greenColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Sign Up for Free',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              color: darkBlue,
              child: const Text(
                '© 2024 Gakumonhub. Semua Hak Dilindungi.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
