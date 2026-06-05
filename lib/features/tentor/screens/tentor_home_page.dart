import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../database/tentor_database.dart';
import '../services/tentor_preferences.dart';
import '../widgets/tentor_menu_card.dart';
import '../widgets/tentor_notification_card.dart';
import '../widgets/tentor_progress_ring.dart';
import '../widgets/tentor_section_header.dart';
import '../widgets/tentor_stat_card.dart';
import '../widgets/tentor_summary_chart.dart';
import 'absensi_page.dart';
import 'jadwal_page.dart';
import 'matakuliah_page.dart';
import 'modul_page.dart';
import 'siswa_list_page.dart';
import 'tugas_page.dart';

class TentorHomePage extends StatefulWidget {
  const TentorHomePage({super.key});

  @override
  State<TentorHomePage> createState() => _TentorHomePageState();
}

class _TentorHomePageState extends State<TentorHomePage> {
  int matakuliahCount = 0;
  int modulCount = 0;
  int jadwalCount = 0;
  int siswaCount = 0;
  int tugasCount = 0;
  int absensiCount = 0;
  String lastSection = 'Belum ada aktivitas';
  String lastVisit = 'Memuat...';
  bool notifyEnabled = true;
  double progress = 0.45;

  @override
  void initState() {
    super.initState();
    _initializeTentor();
  }

  Future<void> _initializeTentor() async {
    await _ensureInitialData();
    await _refreshCounts();
    final lastSectionValue = await TentorPreferences.getLastSection();
    final lastVisitValue = await TentorPreferences.getLastVisitLabel();

    setState(() {
      lastSection = lastSectionValue;
      lastVisit = lastVisitValue;
    });
  }

  Future<void> _ensureInitialData() async {
    final db = TentorDatabase.instance;
    final matakuliah = await db.getMatakuliah();
    final modul = await db.getModul();
    final jadwal = await db.getJadwal();
    final siswa = await db.getSiswa();

    if (matakuliah.isEmpty) {
      await db.insertMatakuliah({'name': 'Matematika Dasar', 'code': 'MTK101', 'students': 12});
      await db.insertMatakuliah({'name': 'Bahasa Indonesia', 'code': 'BIN201', 'students': 18});
    }
    if (modul.isEmpty) {
      await db.insertModul({'title': 'BAB 1: Pengenalan', 'matakuliah': 'Matematika Dasar', 'lessons': 5});
      await db.insertModul({'title': 'BAB 2: Operasi Dasar', 'matakuliah': 'Matematika Dasar', 'lessons': 8});
    }
    if (jadwal.isEmpty) {
      await db.insertJadwal({'hari': 'Senin', 'jam': '10:00 - 11:30', 'matakuliah': 'Matematika Dasar'});
      await db.insertJadwal({'hari': 'Rabu', 'jam': '13:00 - 14:30', 'matakuliah': 'Bahasa Indonesia'});
    }
    if (siswa.isEmpty) {
      await db.insertSiswa({'name': 'Andi Wijaya', 'nim': '2024001', 'status': 'Aktif', 'matakuliah': 'Matematika Dasar'});
      await db.insertSiswa({'name': 'Budi Santoso', 'nim': '2024002', 'status': 'Aktif', 'matakuliah': 'Bahasa Indonesia'});
    }

    final tugas = await db.getTugas();
    if (tugas.isEmpty) {
      await db.insertTugas({'title': 'Latihan Soal 1', 'deadline': '2026-06-20', 'matakuliah': 'Matematika Dasar', 'status': 'Pending'});
      await db.insertTugas({'title': 'Presentasi Kelompok', 'deadline': '2026-06-25', 'matakuliah': 'Bahasa Indonesia', 'status': 'Pending'});
    }

    final absensi = await db.getAbsensi();
    if (absensi.isEmpty) {
      await db.insertAbsensi({'date': '2026-06-03', 'status': 'Hadir', 'siswa_id': 1});
      await db.insertAbsensi({'date': '2026-06-04', 'status': 'Tidak Hadir', 'siswa_id': 2});
    }
  }

  Future<void> _refreshCounts() async {
    final db = TentorDatabase.instance;
    final matakuliah = await db.getMatakuliah();
    final modul = await db.getModul();
    final jadwal = await db.getJadwal();
    final siswa = await db.getSiswa();
    final tugas = await db.getTugas();
    final absensi = await db.getAbsensi();
    final notifyValue = await TentorPreferences.getNotifyEnabled();

    setState(() {
      matakuliahCount = matakuliah.length;
      modulCount = modul.length;
      jadwalCount = jadwal.length;
      siswaCount = siswa.length;
      tugasCount = tugas.length;
      absensiCount = absensi.length;
      notifyEnabled = notifyValue;
    });
  }

  void _onMenuTap(String section, Widget page) async {
    await TentorPreferences.setLastSection(section);
    await TentorPreferences.setFavoriteSubject(section == 'Matakuliah' ? 'Matematika Dasar' : 'Bahasa Indonesia');
    if (!mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => page)).then((_) => _refreshCounts());
  }

  void _toggleProgress() {
    setState(() {
      progress += 0.15;
      if (progress > 1) progress = 0.15;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF5E35B1),
        title: Text(
          "Dashboard Tentor",
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: const Icon(Icons.person, color: Color(0xFF5E35B1)),
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF5E35B1).withOpacity(0.12),
              Colors.white,
            ],
          ),
        ),
        child: RefreshIndicator(
          onRefresh: _refreshCounts,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF5E35B1), Color(0xFF7E57C2)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Halo Tentor! 👋",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Terakhir membuka: $lastSection",
                          style: GoogleFonts.poppins(color: Colors.white70),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          lastVisit,
                          style: GoogleFonts.poppins(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.book,
                          title: 'Matakuliah',
                          value: matakuliahCount.toString(),
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.menu_book,
                          title: 'Modul',
                          value: modulCount.toString(),
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.schedule,
                          title: 'Jadwal',
                          value: jadwalCount.toString(),
                          color: Colors.teal,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.person,
                          title: 'Siswa',
                          value: siswaCount.toString(),
                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.task,
                          title: 'Tugas',
                          value: tugasCount.toString(),
                          color: Colors.amber,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TentorStatCard(
                          icon: Icons.checklist,
                          title: 'Absensi',
                          value: absensiCount.toString(),
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const TentorSectionHeader(
                    title: 'Kelola Konten',
                    subtitle: 'Pilih fitur untuk mengubah data tentor Anda.',
                  ),
                  const SizedBox(height: 18),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1,
                    children: [
                      TentorMenuCard(
                        icon: Icons.book_outlined,
                        title: 'Matakuliah',
                        subtitle: 'Kelola kursus dan kode',
                        color: Colors.purple,
                        onPressed: () => _onMenuTap('Matakuliah', const MatakuliahPage()),
                      ),
                      TentorMenuCard(
                        icon: Icons.description,
                        title: 'Modul',
                        subtitle: 'Kelola materi pelajaran',
                        color: Colors.deepOrange,
                        onPressed: () => _onMenuTap('Modul', const ModulPage()),
                      ),
                      TentorMenuCard(
                        icon: Icons.schedule,
                        title: 'Jadwal',
                        subtitle: 'Atur sesi pertemuan',
                        color: Colors.teal,
                        onPressed: () => _onMenuTap('Jadwal', const JadwalPage()),
                      ),
                      TentorMenuCard(
                        icon: Icons.group,
                        title: 'Siswa',
                        subtitle: 'Lihat dan edit peserta',
                        color: Colors.indigo,
                        onPressed: () => _onMenuTap('Siswa', const SiswaPage()),
                      ),
                      TentorMenuCard(
                        icon: Icons.task,
                        title: 'Tugas',
                        subtitle: 'Kelola penugasan',
                        color: Colors.amber,
                        onPressed: () => _onMenuTap('Tugas', const TugasPage()),
                      ),
                      TentorMenuCard(
                        icon: Icons.checklist,
                        title: 'Absensi',
                        subtitle: 'Catat kehadiran siswa',
                        color: Colors.green,
                        onPressed: () => _onMenuTap('Absensi', const AbsensiPage()),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  TentorSummaryChart(progress: progress, completionRate: 0.68),
                  const SizedBox(height: 20),
                  TentorNotificationCard(
                    title: 'Notifikasi Materi',
                    message: notifyEnabled ? 'Pemberitahuan aktif untuk tugas dan absensi' : 'Notifikasi nonaktif. Hidupkan kembali di setting.',
                    enabled: notifyEnabled,
                    onToggle: (value) async {
                      await TentorPreferences.setNotifyEnabled(value);
                      setState(() {
                        notifyEnabled = value;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TentorProgressRing(
                      progress: progress,
                      label: 'Tekan lama untuk memperbarui progres materi',
                      onLongPress: _toggleProgress,
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
