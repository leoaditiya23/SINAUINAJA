import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'dart:math';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES ---
const Color primaryBlue = Color(0xFF0033A0);
const Color accentLime = Color(0xFFACFF00);
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
// Warna Tambahan (Success/Warning)
const Color successGreen = Color(0xFF10B981);
const Color warningYellow = Color(0xFFF59E0B);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late AnimationController _staggerController;
  late List<Animation<double>> _staggerAnimations;

  // Variabel menuColors dan Random tidak lagi diperlukan
  final Random random = Random();

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _staggerAnimations = List.generate(6, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _staggerController,
          curve: Interval(index * 0.1, 1.0, curve: Curves.easeOut),
        ),
      );
    });

    _animationController.forward();
    Future.delayed(const Duration(milliseconds: 600), () {
      _staggerController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final name = args != null && args['name'] != null
        ? args['name'] as String
        : 'Siswa';

    // Warna yang digunakan kini adalah konstanta global di bagian atas file.
    const Color blackColor = darkText;
    const Color primaryColor = primaryBlue;
    const Color accentColor = accentLime;
    const Color backgroundColor = background;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 4, // Tambah elevasi untuk tampilan clean
        shadowColor: primaryBlue.withOpacity(0.1),
        title: const Text(
          'Sinauin Aja',
          style: TextStyle(
            color: primaryBlue, // Biru Gelap
            fontWeight: FontWeight.w800,
            fontFamily: 'Poppins',
          ),
        ),
        iconTheme: const IconThemeData(color: primaryBlue),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Notifikasi akan segera tersedia!'),
                  backgroundColor: primaryBlue,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  margin: const EdgeInsets.all(16),
                ),
              );
            },
          ),
          // Ikon Profil
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // Navigasi ke Profile
              Navigator.pushNamed(context, '/profile');
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Salam ---
              Text(
                'Halo, $name 👋',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: darkText, // Teks Gelap
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Siap belajar hari ini?',
                style: TextStyle(
                  fontSize: 16,
                  color: darkText.withOpacity(0.6),
                  fontFamily: 'Poppins',
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 32),

              // --- 🔹 Banner Pelajaran Hari Ini (MENGGUNAKAN assets/banner.png) ---
              Container(
                width: double.infinity,
                height: 220,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  // Warna dihapus dari sini, akan di handle oleh Stack overlay
                  boxShadow: [
                    BoxShadow(
                      color: primaryBlue.withOpacity(0.4),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // 1. Image Asset (DIPERTAHANKAN)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/banner.png', // ASSET ANDA
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(color: primaryBlue), // Fallback
                      ),
                    ),
                    // 2. Color Overlay (Biru Gelap untuk legibilitas teks)
                    Container(
                      decoration: BoxDecoration(
                        color: primaryBlue.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    // 3. Content (Text dan Tombol)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Judul & Deskripsi
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pelajaran Hari Ini',
                                style: TextStyle(
                                  color: accentLime, // Aksen Hijau Neon
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Dasar-Dasar Flutter State Management',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Pelajari cara mengelola state aplikasi Anda dengan baik.',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                          // Tombol CTA
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.play_arrow_rounded,
                              color: primaryBlue,
                            ),
                            label: const Text(
                              'Mulai Sekarang',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: primaryBlue,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentLime, // Tombol Hijau Neon
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // --- 🔹 Statistik Cepat (Rata Tengah, Warna Brand) ---
              const Text(
                'Statistik Cepat',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: darkText,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),

              // Menggunakan Center untuk memastikan Wrap rata tengah
              Center(
                child: Wrap(
                  alignment: WrapAlignment.center, // Ratakan di tengah
                  spacing: 16,
                  runSpacing: 16,
                  children: const [
                    // Stat Card 1: Biru
                    _StatCard(
                      icon: Icons.check_circle,
                      label: 'Presensi',
                      value: '95%',
                      color: primaryBlue,
                    ),
                    // Stat Card 2: Hijau Neon
                    _StatCard(
                      icon: Icons.book,
                      label: 'Materi',
                      value: '12',
                      color: accentLime,
                    ),
                    // Stat Card 3: Biru
                    _StatCard(
                      icon: Icons.star,
                      label: 'Nilai Rata',
                      value: 'A',
                      color: primaryBlue,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // --- 🔹 Menu Utama (Grid Kecil, Warna Brand) ---
              const Text(
                'Menu Utama',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: darkText,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),

              // Menggunakan StaggeredGrid 3 kolom untuk menu kecil
              StaggeredGrid.count(
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: List.generate(6, (index) {
                  final menuItems = [
                    {
                      'icon': Icons.person,
                      'label': 'Profil',
                      'route': '/profile',
                    },
                    {
                      'icon': Icons.calendar_today,
                      'label': 'Presensi',
                      'route': '/presensi',
                    },
                    {'icon': Icons.school, 'label': 'Mapel', 'route': '/mapel'},
                    {
                      'icon': Icons.schedule,
                      'label': 'Jadwal',
                      'route': '/jadwal',
                    },
                    {'icon': Icons.grade, 'label': 'Nilai', 'route': '/nilai'},
                    {
                      'icon': Icons.settings,
                      'label': 'Pengaturan',
                      'route': '/settings',
                    },
                  ];

                  final item = menuItems[index];

                  // Warna tetap: Biru, Hijau, Biru, Hijau, dst.
                  final Color bgColor = index.isEven ? primaryBlue : accentLime;
                  final Color iconColor = index.isEven
                      ? accentLime
                      : primaryBlue;

                  return FadeTransition(
                    opacity: _staggerAnimations[index],
                    child: ScaleTransition(
                      scale: _staggerAnimations[index],
                      child: GestureDetector(
                        onTap: () {
                          // Navigasi ke rute yang sesuai
                          Navigator.pushNamed(context, item['route'] as String);
                        },
                        // Container Menu Kecil (Box Kecil)
                        child: Container(
                          height: 100, // Ukuran kecil dan konsisten
                          decoration: BoxDecoration(
                            color: bgColor, // Warna utama Biru/Hijau Neon
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: bgColor.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                item['icon'] as IconData,
                                color: iconColor, // Kontras icon
                                size: 32,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item['label'] as String,
                                style: TextStyle(
                                  fontSize: 12, // Sedikit diperbesar
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                  fontFamily: 'Poppins',
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),

              // --- 🔹 Aktivitas Terbaru ---
              const Text(
                'Aktivitas Terbaru',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: darkText,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),

              Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 8, // Tambah elevasi untuk tampilan clean
                shadowColor: primaryBlue.withOpacity(0.1),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Aktivitas 1: Presensi (Success Green)
                      const _ActivityItem(
                        icon: Icons.check_circle,
                        title: 'Presensi Hari Ini',
                        subtitle: 'Berhasil absen pukul 08:00',
                        color: successGreen,
                      ),
                      const Divider(
                        height: 30,
                        color: neutralGrey,
                      ), // Divider lebih tebal
                      // Aktivitas 2: Materi (Primary Blue)
                      const _ActivityItem(
                        icon: Icons.book,
                        title: 'Materi Baru: Flutter Basics',
                        subtitle: 'Dipelajari kemarin',
                        color: primaryBlue,
                      ),
                      const Divider(height: 30, color: neutralGrey),
                      // Aktivitas 3: Nilai (Warning/Accent Lime)
                      const _ActivityItem(
                        icon: Icons.grade,
                        title: 'Nilai Ujian Matematika',
                        subtitle: 'Nilai: 85',
                        color:
                            accentLime, // Pakai accentLime sebagai warna high-priority
                      ),
                    ],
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

// 🔹 Statistik Cepat (ukuran kecil & rapi, background berwarna)
class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Tentukan warna konten (ikon/teks) berdasarkan warna background kartu
    final Color contentColor = (color == accentLime)
        ? primaryBlue
        : Colors.white;

    return Container(
      width: 100, // Ukuran yang konsisten
      constraints: const BoxConstraints(minHeight: 110),
      decoration: BoxDecoration(
        color: color, // Background menggunakan warna Biru/Hijau
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: contentColor, size: 30),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: contentColor,
              fontFamily: 'Poppins',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: contentColor.withOpacity(0.8),
              fontFamily: 'Poppins',
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// 🔹 Aktivitas Terbaru
class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Jika warna kartu accentLime, gunakan primaryBlue untuk teks agar kontras
    final Color effectiveTextColor = (color == accentLime)
        ? primaryBlue
        : darkText;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: effectiveTextColor,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 13,
                  color: effectiveTextColor.withOpacity(0.6),
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
