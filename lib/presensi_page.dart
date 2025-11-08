import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES ---
// Warna Primary: Biru Gelap (Tone Corporate)
const Color primaryBlue = Color(0xFF0033A0);
// Warna Accent: Hijau Neon/Limau (Tone Electric)
const Color accentLime = Color(0xFFACFF00);
// Warna Netral
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
// Warna Tambahan (Status)
const Color statusHadir = Color(0xFF10B981); // Hijau untuk Hadir
const Color statusIzin = Color(0xFFF59E0B); // Kuning/Orange untuk Izin
const Color statusSakit = Color(0xFFE53935); // Merah untuk Sakit
const Color statusAlpha = Color(0xFF6B7280); // Abu-abu Gelap untuk Alpha

class PresensiPage extends StatefulWidget {
  const PresensiPage({super.key});

  @override
  State<PresensiPage> createState() => _PresensiPageState();
}

class _PresensiPageState extends State<PresensiPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  DateTime _selectedDate = DateTime.now();
  List<Map<String, dynamic>> _presensiHariIni = [];

  // Data dummy presensi mingguan (menggunakan konstanta warna brand)
  final Map<String, List<Map<String, dynamic>>> _presensiMingguan = {
    'Monday': [
      {
        'mapel': 'Pemrograman Mobile',
        'waktu': '08:00 - 09:30',
        'ruangan': 'Ruang 101',
        'status': 'Hadir',
        'color': statusHadir,
      },
      {
        'mapel': 'Basis Data',
        'waktu': '10:00 - 11:30',
        'ruangan': 'Ruang 102',
        'status': 'Hadir',
        'color': statusHadir,
      },
      {
        'mapel': 'Struktur Data',
        'waktu': '13:00 - 14:30',
        'ruangan': 'Lab 201',
        'status': 'Izin',
        'color': statusIzin,
      },
    ],
    'Tuesday': [
      {
        'mapel': 'Jaringan Komputer',
        'waktu': '08:00 - 09:30',
        'ruangan': 'Lab 202',
        'status': 'Hadir',
        'color': statusHadir,
      },
      {
        'mapel': 'Manajemen Proyek',
        'waktu': '10:00 - 11:30',
        'ruangan': 'Ruang 103',
        'status': 'Sakit',
        'color': statusSakit,
      },
    ],
    'Wednesday': [
      {
        'mapel': 'Etika Profesi',
        'waktu': '08:00 - 09:30',
        'ruangan': 'Ruang 104',
        'status': 'Hadir',
        'color': statusHadir,
      },
      {
        'mapel': 'Kalkulus Lanjut',
        'waktu': '13:00 - 14:30',
        'ruangan': 'Ruang 105',
        'status': 'Alpha',
        'color': statusAlpha,
      },
    ],
    'Thursday': [
      {
        'mapel': 'Pemrograman Web',
        'waktu': '08:00 - 09:30',
        'ruangan': 'Ruang 106',
        'status': 'Hadir',
        'color': statusHadir,
      },
      {
        'mapel': 'Statistik',
        'waktu': '10:00 - 11:30',
        'ruangan': 'Studio 301',
        'status': 'Hadir',
        'color': statusHadir,
      },
    ],
    'Friday': [
      {
        'mapel': 'Interaksi Manusia-Komputer',
        'waktu': '08:00 - 09:30',
        'ruangan': 'Lapangan',
        'status': 'Izin',
        'color': statusIzin,
      },
      {
        'mapel': 'Keamanan Jaringan',
        'waktu': '10:00 - 11:30',
        'ruangan': 'Lab Komputer',
        'status': 'Hadir',
        'color': statusHadir,
      },
    ],
    'Saturday': [
      {
        'mapel': 'Praktikum Basis Data',
        'waktu': '09:00 - 10:30',
        'ruangan': 'Lab 203',
        'status': 'Hadir',
        'color': statusHadir,
      },
    ],
    'Sunday': [], // Kosong untuk hari libur
  };

  Map<String, int> get _statsPresensi {
    int hadir = 0, izin = 0, sakit = 0, alpha = 0;
    for (var presensi in _presensiHariIni) {
      switch (presensi['status']) {
        case 'Hadir':
          hadir++;
          break;
        case 'Izin':
          izin++;
          break;
        case 'Sakit':
          sakit++;
          break;
        case 'Alpha':
          alpha++;
          break;
      }
    }
    return {'Hadir': hadir, 'Izin': izin, 'Sakit': sakit, 'Alpha': alpha};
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
    _loadPresensiHariIni();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _loadPresensiHariIni() {
    String hari = DateFormat('EEEE').format(_selectedDate); // e.g., 'Monday'
    setState(() {
      _presensiHariIni = _presensiMingguan[hari] ?? [];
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
              primary: primaryBlue, // Calendar header/selected date color
              onPrimary: Colors.white,
              onSurface: darkText,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: primaryBlue, // Warna tombol Teks
              ),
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
      _loadPresensiHariIni();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background, // Background Light Grey
      appBar: AppBar(
        backgroundColor: primaryBlue, // App Bar Biru Gelap
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Kembali ke Dashboard
        ),
        title: const Text(
          'Presensi Kelas',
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
            // 1. Header Tanggal dan Stats Presensi
            Container(
              padding: const EdgeInsets.only(
                top: 20,
                bottom: 24,
                left: 16,
                right: 16,
              ),
              decoration: BoxDecoration(
                color: primaryBlue,
                // Bentuk melengkung di bawah header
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
                  Text(
                    // Format Bahasa Indonesia jika perlu, tapi kita pakai default
                    DateFormat('EEEE, dd MMMM yyyy').format(_selectedDate),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: accentLime, // Tanggal dengan Hijau Neon
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Stat 1: Hadir (Hijau)
                      _StatCircle(
                        label: 'Hadir',
                        value: _statsPresensi['Hadir']!,
                        color: statusHadir,
                      ),
                      // Stat 2: Izin (Kuning/Orange)
                      _StatCircle(
                        label: 'Izin',
                        value: _statsPresensi['Izin']!,
                        color: statusIzin,
                      ),
                      // Stat 3: Sakit (Merah)
                      _StatCircle(
                        label: 'Sakit',
                        value: _statsPresensi['Sakit']!,
                        color: statusSakit,
                      ),
                      // Stat 4: Alpha (Abu-abu Gelap)
                      _StatCircle(
                        label: 'Alpha',
                        value: _statsPresensi['Alpha']!,
                        color: statusAlpha,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 2. List Presensi Hari Ini
            Expanded(
              child: _presensiHariIni.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_available,
                            size: 80,
                            color: primaryBlue.withOpacity(
                              0.3,
                            ), // Icon Biru Pudar
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada presensi untuk hari ini',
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
                      padding: const EdgeInsets.all(16),
                      itemCount: _presensiHariIni.length,
                      itemBuilder: (context, index) {
                        final presensi = _presensiHariIni[index];
                        return _PresensiCard(
                          mapel: presensi['mapel'],
                          waktu: presensi['waktu'],
                          ruangan: presensi['ruangan'],
                          status: presensi['status'],
                          color: presensi['color'],
                          onTap: () {
                            // Detail presensi
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                title: Text(
                                  presensi['mapel'],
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
                                    _buildDetailRow('Waktu', presensi['waktu']),
                                    _buildDetailRow(
                                      'Ruangan',
                                      presensi['ruangan'],
                                    ),
                                    _buildDetailRow(
                                      'Status',
                                      presensi['status'],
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
Widget _buildDetailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      children: [
        Text(
          '$label: ',
          style: const TextStyle(fontWeight: FontWeight.w600, color: darkText),
        ),
        Text(value, style: const TextStyle(color: darkText)),
      ],
    ),
  );
}

// Widget untuk Stat Circle (di Header)
class _StatCircle extends StatelessWidget {
  final String label;
  final int value;
  final Color color;

  const _StatCircle({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white, // Lingkaran putih di dalam Header Biru
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 3), // Border sesuai status
          ),
          child: Center(
            child: Text(
              value.toString(),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: color, // Angka sesuai status
                fontFamily: 'Poppins',
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.white, // Teks putih di Header Biru
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }
}

// Widget untuk Card Presensi
class _PresensiCard extends StatelessWidget {
  final String mapel;
  final String waktu;
  final String ruangan;
  final String status;
  final Color color;
  final VoidCallback onTap;

  const _PresensiCard({
    required this.mapel,
    required this.waktu,
    required this.ruangan,
    required this.status,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Tentukan ikon berdasarkan status
    final IconData statusIcon = status == 'Hadir'
        ? Icons.check_circle_outline
        : (status == 'Izin'
              ? Icons.info_outline
              : (status == 'Sakit'
                    ? Icons.local_hospital_outlined
                    : Icons.close_rounded));

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 8, // Tambah shadow
        shadowColor: color.withOpacity(0.2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: color.withOpacity(0.5),
            width: 1,
          ), // Border tipis sesuai warna status
        ),
        color: Colors.white,
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Ikon Status
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(statusIcon, color: color, size: 28),
              ),
              const SizedBox(width: 16),

              // 2. Info Detail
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
                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 14,
                          color: darkText.withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          waktu,
                          style: TextStyle(
                            fontSize: 13,
                            color: darkText.withOpacity(0.8),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 14,
                          color: darkText.withOpacity(0.6),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ruangan,
                          style: TextStyle(
                            fontSize: 13,
                            color: darkText.withOpacity(0.8),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 3. Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white, // Teks status selalu putih
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
