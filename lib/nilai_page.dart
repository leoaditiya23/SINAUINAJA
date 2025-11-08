import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // <<< DIPASTIKAN ADA

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES ---
const Color primaryBlue = Color(0xFF0033A0);
const Color accentLime = Color(0xFFACFF00);
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
const Color errorRed = Color(0xFFE53935);

// --- WARNA UNTUK GRADE (Disesuaikan dengan status yang lebih formal) ---
const Color gradeA = Color(0xFF10B981); // Hijau (Success)
const Color gradeB = Color(0xFF1E88E5); // Biru Sedang (Good)
const Color gradeC = Color(0xFFF59E0B); // Kuning/Orange (Average)
const Color gradeD = Color(0xFFE53935); // Merah (Poor)

class NilaiPage extends StatefulWidget {
  const NilaiPage({super.key});

  @override
  State<NilaiPage> createState() => _NilaiPageState();
}

class _NilaiPageState extends State<NilaiPage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  String _selectedSemester = 'Semester 1';

  // Data dummy nilai per semester
  final Map<String, List<Map<String, dynamic>>> _nilaiPerSemester = {
    'Semester 1': [
      {
        'mapel': 'Pemrograman Mobile',
        'nilai': 85,
        'grade': 'A',
        'kategori': 'UTS',
        'tanggal': '2023-10-15',
        'color': gradeA,
      },
      {
        'mapel': 'Struktur Data',
        'nilai': 78,
        'grade': 'B+',
        'kategori': 'UAS',
        'tanggal': '2023-12-10',
        'color': gradeB,
      },
      {
        'mapel': 'Basis Data',
        'nilai': 92,
        'grade': 'A+',
        'kategori': 'Tugas Akhir',
        'tanggal': '2023-11-20',
        'color': gradeA,
      },
    ],
    'Semester 2': [
      {
        'mapel': 'Jaringan Komputer',
        'nilai': 88,
        'grade': 'A',
        'kategori': 'Project',
        'tanggal': '2024-04-15',
        'color': gradeA,
      },
      {
        'mapel': 'Manajemen Proyek',
        'nilai': 76,
        'grade': 'B',
        'kategori': 'UAS',
        'tanggal': '2024-06-10',
        'color': gradeC,
      },
    ],
    'Semester 3': [
      {
        'mapel': 'Kalkulus Lanjut',
        'nilai': 90,
        'grade': 'A+',
        'kategori': 'UTS',
        'tanggal': '2024-10-15',
        'color': gradeA,
      },
      {
        'mapel': 'Etika Profesi IT',
        'nilai': 82,
        'grade': 'A-',
        'kategori': 'Kuis',
        'tanggal': '2024-12-10',
        'color': gradeB,
      },
    ],
  };

  List<Map<String, dynamic>> get _currentNilai =>
      _nilaiPerSemester[_selectedSemester] ?? [];

  double get _ipkRataRata {
    if (_currentNilai.isEmpty) return 0.0;
    double total = _currentNilai.fold(0.0, (sum, item) => sum + item['nilai']);
    return total / _currentNilai.length;
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A+':
      case 'A':
        return gradeA;
      case 'A-':
      case 'B+':
        return gradeB;
      case 'B':
        return gradeC;
      case 'B-':
      case 'C+':
        return gradeC;
      default:
        return gradeD;
    }
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Menghitung IPK saat ini (menggunakan skala 4.0 untuk tampilan)
    // 90-100 = 4.0, 80-89 = 3.0, 70-79 = 2.0, <70 = 1.0
    double ipk = 0.0;
    if (_currentNilai.isNotEmpty) {
      double totalGradePoints = 0;
      for (var item in _currentNilai) {
        if (item['nilai'] >= 90)
          totalGradePoints += 4.0;
        else if (item['nilai'] >= 80)
          totalGradePoints += 3.0;
        else if (item['nilai'] >= 70)
          totalGradePoints += 2.0;
        else
          totalGradePoints += 1.0;
      }
      ipk = totalGradePoints / _currentNilai.length;
    }

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primaryBlue, // App Bar Biru Gelap
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Nilai Akademik',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.download,
              color: accentLime,
            ), // Ikon Neon Lime
            onPressed: () {
              // Placeholder: Download transkrip
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Download transkrip nilai akan segera tersedia!',
                  ),
                  backgroundColor: primaryBlue,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // 1. Header IPK dan Dropdown Semester
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryBlue.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'IPK Semester Saat Ini',
                    style: TextStyle(
                      fontSize: 16,
                      color: neutralGrey, // Abu-abu terang
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    ipk.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: accentLime, // IPK Menonjol dengan Neon Lime
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Dropdown Semester yang Rapi
                  Container(
                    width: 180, // Ukuran tetap
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15), // Transparan Putih
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: accentLime.withOpacity(0.5)),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedSemester,
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          color: accentLime, // Ikon Neon Lime
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                        dropdownColor:
                            primaryBlue, // Background Dropdown Biru Gelap
                        items: _nilaiPerSemester.keys.map((semester) {
                          return DropdownMenuItem<String>(
                            value: semester,
                            child: Text(
                              semester,
                              style: const TextStyle(
                                color: Colors.white,
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedSemester = value!;
                          });
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // 2. List Nilai
            Expanded(
              child: _currentNilai.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_turned_in,
                            size: 80,
                            color: primaryBlue.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada nilai untuk semester ini',
                            style: TextStyle(
                              fontSize: 16,
                              color: darkText.withOpacity(0.7),
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: _currentNilai.length,
                      itemBuilder: (context, index) {
                        final nilai = _currentNilai[index];
                        return _NilaiCard(
                          mapel: nilai['mapel'],
                          nilai: nilai['nilai'],
                          grade: nilai['grade'],
                          kategori: nilai['kategori'],
                          tanggal: nilai['tanggal'],
                          color: _getGradeColor(
                            nilai['grade'],
                          ), // Warna berdasarkan Grade
                          onTap: () {
                            // Detail nilai
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                title: Text(
                                  'Detail Nilai: ${nilai['mapel']}',
                                  style: const TextStyle(
                                    color: primaryBlue,
                                    fontFamily: 'Poppins',
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildDetailRow(
                                      Icons.score,
                                      'Nilai Angka',
                                      nilai['nilai'].toString(),
                                    ),
                                    _buildDetailRow(
                                      Icons.star,
                                      'Grade Huruf',
                                      nilai['grade'],
                                    ),
                                    _buildDetailRow(
                                      Icons.category,
                                      'Kategori Ujian',
                                      nilai['kategori'],
                                    ),
                                    _buildDetailRow(
                                      Icons.calendar_today,
                                      'Tanggal Ujian',
                                      nilai['tanggal'],
                                    ),
                                  ],
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.of(context).pop(),
                                    child: const Text(
                                      'Tutup',
                                      style: TextStyle(color: primaryBlue),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper untuk baris detail di Dialog
Widget _buildDetailRow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [
        Icon(icon, size: 18, color: primaryBlue),
        const SizedBox(width: 8),
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600, color: darkText),
        ),
        Text(value, style: const TextStyle(color: darkText)),
      ],
    ),
  );
}

// Widget untuk Card Nilai (UI/UX Keren)
class _NilaiCard extends StatelessWidget {
  final String mapel;
  final int nilai;
  final String grade;
  final String kategori;
  final String tanggal;
  final Color color; // Warna berdasarkan grade
  final VoidCallback onTap;

  const _NilaiCard({
    required this.mapel,
    required this.nilai,
    required this.grade,
    required this.kategori,
    required this.tanggal,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Konversi tanggal string ke format yang lebih rapi (mis. 15 Okt 2023)
    String formattedDate = '';
    try {
      final date = DateTime.parse(tanggal);
      formattedDate = DateFormat('dd MMM yyyy').format(date);
    } catch (_) {
      formattedDate = tanggal;
    }

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 8,
        shadowColor: color.withOpacity(0.2), // Shadow sesuai warna grade
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: neutralGrey, width: 1),
        ),
        color: Colors.white,
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. GRADE CIRCLE
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color, // Background Solid sesuai Grade
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    grade,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      color: Colors.white, // Grade selalu Putih
                      fontFamily: 'Poppins',
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // 2. INFO MATA KULIAH & NILAI
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      mapel,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: primaryBlue, // Judul Biru Gelap
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Kategori & Nilai Angka
                    Row(
                      children: [
                        Icon(
                          Icons.category,
                          size: 14,
                          color: darkText.withOpacity(0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$kategori • Nilai: $nilai',
                          style: TextStyle(
                            fontSize: 14,
                            color: darkText.withOpacity(0.8),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),

                    // Tanggal
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 14,
                          color: darkText.withOpacity(0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          formattedDate,
                          style: TextStyle(
                            fontSize: 13,
                            color: darkText.withOpacity(0.6),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 3. Arrow
              Icon(Icons.arrow_forward_ios, color: primaryBlue, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
