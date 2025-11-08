import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES (SAMA DENGAN file lainnya) ---
const Color primaryBlue = Color(0xFF0033A0);
const Color accentLime = Color(0xFFACFF00);
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
const Color errorRed = Color(0xFFE53935);

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  DateTime _selectedDate = DateTime.now();
  List<Map<String, dynamic>> _jadwalHariIni = [];

  // Data dummy jadwal (Warna diubah menjadi warna kontras untuk card)
  final Map<String, List<Map<String, dynamic>>> _jadwalMingguan = {
    'Monday': [
      {
        'waktu': '08:00 - 09:30',
        'mapel': 'Pemrograman Mobile',
        'ruangan': 'Ruang 101',
        'dosen': 'Dr. Ahmad',
        'color': const Color(0xFF1E88E5), // Blue Light
      },
      {
        'waktu': '10:00 - 11:30',
        'mapel': 'Basis Data',
        'ruangan': 'Ruang 102',
        'dosen': 'Prof. Budi',
        'color': const Color(0xFF2E7D32), // Green Dark
      },
      {
        'waktu': '13:00 - 14:30',
        'mapel': 'Struktur Data',
        'ruangan': 'Lab 201',
        'dosen': 'Dr. Citra',
        'color': const Color(0xFFFBC02D), // Amber
      },
    ],
    'Tuesday': [
      {
        'waktu': '08:00 - 09:30',
        'mapel': 'Jaringan Komputer',
        'ruangan': 'Lab 202',
        'dosen': 'Dr. Diana',
        'color': const Color(0xFF8E24AA), // Purple
      },
      {
        'waktu': '10:00 - 11:30',
        'mapel': 'Manajemen Proyek',
        'ruangan': 'Ruang 103',
        'dosen': 'Ms. Eva',
        'color': const Color(0xFFC62828), // Red Dark
      },
    ],
    'Wednesday': [
      {
        'waktu': '08:00 - 09:30',
        'mapel': 'Etika Profesi',
        'ruangan': 'Ruang 104',
        'dosen': 'Dr. Fajar',
        'color': const Color(0xFF00897B), // Teal
      },
      {
        'waktu': '13:00 - 14:30',
        'mapel': 'Kalkulus Lanjut',
        'ruangan': 'Ruang 105',
        'dosen': 'Prof. Gina',
        'color': const Color(0xFF3F51B5), // Indigo
      },
    ],
    'Thursday': [
      {
        'waktu': '08:00 - 09:30',
        'mapel': 'Pemrograman Web',
        'ruangan': 'Ruang 106',
        'dosen': 'Dr. Hendra',
        'color': const Color(0xFFD81B60), // Pink
      },
      {
        'waktu': '10:00 - 11:30',
        'mapel': 'Statistik',
        'ruangan': 'Studio 301',
        'dosen': 'Ms. Ika',
        'color': const Color(0xFFFFB300), // Amber Light
      },
    ],
    'Friday': [
      {
        'waktu': '08:00 - 09:30',
        'mapel': 'Interaksi Manusia-Komputer',
        'ruangan': 'Lapangan',
        'dosen': 'Mr. Joko',
        'color': const Color(0xFF00ACC1), // Cyan Dark
      },
      {
        'waktu': '10:00 - 11:30',
        'mapel': 'Keamanan Jaringan',
        'ruangan': 'Lab Komputer',
        'dosen': 'Dr. Kartika',
        'color': const Color(0xFFCDDC39), // Lime
      },
    ],
    'Saturday': [
      {
        'waktu': '09:00 - 10:30',
        'mapel': 'Praktikum Basis Data',
        'ruangan': 'Lab 203',
        'dosen': 'Prof. Budi',
        'color': const Color(0xFF2E7D32),
      },
    ],
    'Sunday': [], // Kosong untuk hari libur
  };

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
    _loadJadwalHariIni();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _loadJadwalHariIni() {
    String hari = DateFormat('EEEE').format(_selectedDate);
    setState(() {
      // Mengubah hari menjadi bahasa Inggris karena key map menggunakan EEEE (e.g. 'Monday')
      _jadwalHariIni = _jadwalMingguan[hari] ?? [];
    });
  }

  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2025),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              onSurface: darkText,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: primaryBlue),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _loadJadwalHariIni();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primaryBlue, // App Bar Biru Gelap
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Kembali ke Dashboard
        ),
        title: const Text(
          'Jadwal Kelas',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.calendar_today,
              color: accentLime,
            ), // Ikon Neon Lime
            onPressed: _selectDate,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // 1. Header Tanggal dan Summary
            Container(
              padding: const EdgeInsets.only(
                top: 20,
                bottom: 24,
                left: 24,
                right: 24,
              ),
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
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('EEEE, dd MMMM yyyy').format(_selectedDate),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: accentLime, // Tanggal dengan Hijau Neon
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _jadwalHariIni.isEmpty
                        ? 'Tidak ada jadwal hari ini. Selamat beristirahat!'
                        : 'Anda memiliki ${_jadwalHariIni.length} mata kuliah hari ini.',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      fontFamily: 'Poppins',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            // 2. List Jadwal
            Expanded(
              child: _jadwalHariIni.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_note,
                            size: 80,
                            color: primaryBlue.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada jadwal untuk ${_selectedDate.day == DateTime.now().day ? "hari ini" : "tanggal ini"}',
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
                      itemCount: _jadwalHariIni.length,
                      itemBuilder: (context, index) {
                        final jadwal = _jadwalHariIni[index];
                        return _JadwalCard(
                          waktu: jadwal['waktu'],
                          mapel: jadwal['mapel'],
                          ruangan: jadwal['ruangan'],
                          dosen: jadwal['dosen'],
                          color: jadwal['color'],
                          onTap: () {
                            // Detail jadwal
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                title: Text(
                                  jadwal['mapel'],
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
                                      Icons.schedule,
                                      'Waktu',
                                      jadwal['waktu'],
                                    ),
                                    _buildDetailRow(
                                      Icons.person,
                                      'Dosen',
                                      jadwal['dosen'],
                                    ),
                                    _buildDetailRow(
                                      Icons.location_on,
                                      'Ruangan',
                                      jadwal['ruangan'],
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

// Widget untuk Card Jadwal (Diubah total)
class _JadwalCard extends StatelessWidget {
  final String waktu;
  final String mapel;
  final String ruangan;
  final String dosen;
  final Color color; // Warna sekunder untuk aksen card
  final VoidCallback onTap;

  const _JadwalCard({
    required this.waktu,
    required this.mapel,
    required this.ruangan,
    required this.dosen,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Warna untuk detail info (dosen/ruangan)
    final Color secondaryDetailColor = darkText.withOpacity(0.7);

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 8,
        shadowColor: primaryBlue.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: neutralGrey, width: 1),
        ),
        color: Colors.white,
        margin: const EdgeInsets.only(bottom: 16),
        child: Stack(
          children: [
            // Line waktu di sisi kiri (Aksen Neon Lime)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 10,
                decoration: BoxDecoration(
                  color: accentLime,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Badge Waktu (di sebelah Line Neon Lime)
                  Container(
                    width: 70,
                    padding: const EdgeInsets.symmetric(
                      vertical: 8,
                      horizontal: 4,
                    ),
                    decoration: BoxDecoration(
                      color: neutralGrey, // Background abu-abu
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Text(
                          waktu.split(' - ')[0], // Jam Mulai
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: primaryBlue,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '—', // Separator
                          style: TextStyle(
                            fontSize: 8,
                            color: primaryBlue.withOpacity(0.5),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          waktu.split(' - ')[1], // Jam Selesai
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: primaryBlue,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),

                  // 2. Info Mata Kuliah
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mapel,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: primaryBlue, // Judul Biru Gelap
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Ruangan
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: color,
                            ), // Ikon sesuai warna mapel
                            const SizedBox(width: 6),
                            Text(
                              ruangan,
                              style: TextStyle(
                                fontSize: 14,
                                color: secondaryDetailColor,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Dosen
                        Row(
                          children: [
                            Icon(Icons.person_pin, size: 16, color: color),
                            const SizedBox(width: 6),
                            Text(
                              dosen,
                              style: TextStyle(
                                fontSize: 14,
                                color: secondaryDetailColor,
                                fontFamily: 'Poppins',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // 3. Arrow
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: primaryBlue,
                      size: 18,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
