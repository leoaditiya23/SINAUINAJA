import 'package:flutter/material.dart';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES (SAMA DENGAN main.dart) ---
const Color primaryBlue = Color(0xFF0033A0);
const Color accentLime = Color(0xFFACFF00);
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
const Color errorRed = Color(0xFFE53935);

class MapelPage extends StatefulWidget {
  const MapelPage({super.key});

  @override
  State<MapelPage> createState() => _MapelPageState();
}

class _MapelPageState extends State<MapelPage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  String _searchQuery = '';
  String _selectedCategory = 'Semua';

  // Data dummy mata pelajaran (warna di sini tetap acak/standar, tapi digunakan
  // sebagai warna sekunder untuk progress bar agar informatif)
  final List<Map<String, dynamic>> _allMapel = [
    {
      'nama': 'Pemrograman Mobile',
      'deskripsi': 'Membuat aplikasi mobile dengan Flutter/Dart.',
      'progress': 0.85,
      'kategori': 'Sains',
      'color': Colors.blue.shade700,
      'materi': 12,
      'tugas': 3,
    },
    {
      'nama': 'Struktur Data',
      'deskripsi': 'Eksplorasi algoritma dan struktur data fundamental.',
      'progress': 0.62,
      'kategori': 'Sains',
      'color': Colors.green.shade700,
      'materi': 10,
      'tugas': 2,
    },
    {
      'nama': 'Jaringan Komputer',
      'deskripsi': 'Belajar topologi jaringan, protokol, dan keamanan.',
      'progress': 0.75,
      'kategori': 'Sains',
      'color': Colors.orange.shade700,
      'materi': 8,
      'tugas': 1,
    },
    {
      'nama': 'Bahasa Inggris (Teknik)',
      'deskripsi': 'Tingkatkan keterampilan bahasa Inggris untuk domain IT.',
      'progress': 0.90,
      'kategori': 'Bahasa',
      'color': Colors.red.shade700,
      'materi': 15,
      'tugas': 4,
    },
    {
      'nama': 'Etika Profesi IT',
      'deskripsi': 'Pelajari etika kerja dan tanggung jawab profesional.',
      'progress': 0.50,
      'kategori': 'Sosial',
      'color': Colors.teal.shade700,
      'materi': 9,
      'tugas': 2,
    },
    {
      'nama': 'Matematika Diskret',
      'deskripsi': 'Memahami prinsip logika, himpunan, dan relasi.',
      'progress': 0.45,
      'kategori': 'Sains',
      'color': Colors.indigo.shade700,
      'materi': 7,
      'tugas': 1,
    },
  ];

  List<Map<String, dynamic>> get _filteredMapel {
    return _allMapel.where((mapel) {
      final matchesSearch = mapel['nama'].toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      final matchesCategory =
          _selectedCategory == 'Semua' ||
          mapel['kategori'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  final List<String> _categories = ['Semua', 'Sains', 'Bahasa', 'Sosial'];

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

  // Fungsi untuk update query dari Search Delegate
  void _setSearchQuery(String query) {
    setState(() {
      _searchQuery = query;
    });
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
          'Mata Pelajaran',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: accentLime), // Ikon Neon Lime
            onPressed: () async {
              // Menggunakan custom delegate yang disesuaikan
              final selectedMapel = await showSearch(
                context: context,
                delegate: _MapelSearchDelegate(_allMapel, _setSearchQuery),
              );
              // Anda bisa melakukan sesuatu dengan selectedMapel jika perlu
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          children: [
            // Filter Kategori di Header
            Container(
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 12,
                bottom: 20,
              ),
              decoration: BoxDecoration(
                color: primaryBlue, // Background Biru Gelap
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pilih Kategori:',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: neutralGrey, // Teks Abu-abu terang
                      fontFamily: 'Poppins',
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 40,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedCategory = category),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: _selectedCategory == category
                                  ? accentLime // Terpilih: Hijau Neon
                                  : Colors.white.withOpacity(
                                      0.2,
                                    ), // Tidak terpilih: Biru Transparan
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: neutralGrey.withOpacity(
                                  0.5,
                                ), // Border abu-abu
                              ),
                            ),
                            child: Center(
                              child: Text(
                                category,
                                style: TextStyle(
                                  color: _selectedCategory == category
                                      ? primaryBlue // Teks Biru Gelap jika terpilih
                                      : Colors
                                            .white, // Teks Putih jika tidak terpilih
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // List Mata Pelajaran
            Expanded(
              child: _filteredMapel.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.library_books,
                            size: 80,
                            color: primaryBlue.withOpacity(0.3),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada mata pelajaran ditemukan',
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
                      itemCount: _filteredMapel.length,
                      itemBuilder: (context, index) {
                        final mapel = _filteredMapel[index];
                        return _MapelCard(
                          nama: mapel['nama'],
                          deskripsi: mapel['deskripsi'],
                          progress: mapel['progress'],
                          kategori: mapel['kategori'],
                          color: mapel['color'],
                          materi: mapel['materi'],
                          tugas: mapel['tugas'],
                          onTap: () {
                            // Navigasi ke detail mapel
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    MapelDetailPage(mapel: mapel),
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

// Widget untuk Card Mata Pelajaran (Diubah total)
class _MapelCard extends StatelessWidget {
  final String nama;
  final String deskripsi;
  final double progress;
  final String kategori;
  final Color color; // Warna ini digunakan untuk progress bar
  final int materi;
  final int tugas;
  final VoidCallback onTap;

  const _MapelCard({
    required this.nama,
    required this.deskripsi,
    required this.progress,
    required this.kategori,
    required this.color,
    required this.materi,
    required this.tugas,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final String progressText = '${(progress * 100).toInt()}% Selesai';

    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 8, // Shadow yang jelas
        shadowColor: primaryBlue.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: neutralGrey, width: 1),
        ),
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER: Nama Mapel & Kategori
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nama,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: primaryBlue, // Judul Biru Gelap
                            fontFamily: 'Poppins',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: accentLime, // Badge Hijau Neon
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            kategori,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: primaryBlue, // Teks Biru Gelap di badge
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, color: primaryBlue, size: 18),
                ],
              ),
              const SizedBox(height: 12),

              // DESKRIPSI
              Text(
                deskripsi,
                style: TextStyle(
                  fontSize: 14,
                  color: darkText.withOpacity(0.8),
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 20),

              // PROGRESS BAR
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 12,
                        backgroundColor: neutralGrey, // Background abu-abu
                        valueColor: AlwaysStoppedAnimation<Color>(
                          color,
                        ), // Warna Progress
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    progressText,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: primaryBlue,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // STATS (Materi & Tugas)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _StatChip(
                    icon: Icons.article_outlined,
                    label: '$materi Materi',
                    color: primaryBlue,
                  ),
                  _StatChip(
                    icon: Icons.assignment_turned_in_outlined,
                    label: '$tugas Tugas',
                    color: accentLime,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget untuk menampilkan Stat Materi/Tugas
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Teks di chip Biru Gelap
    final Color textColor = (color == accentLime) ? primaryBlue : Colors.white;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: textColor,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}

// Search Delegate untuk pencarian (Diperbarui warnanya)
class _MapelSearchDelegate extends SearchDelegate {
  final List<Map<String, dynamic>> mapelList;
  final Function(String) onQueryChanged;

  _MapelSearchDelegate(this.mapelList, this.onQueryChanged)
    : super(
        searchFieldLabel: 'Cari Mata Pelajaran...',
        textInputAction: TextInputAction.search,
      );

  @override
  ThemeData appBarTheme(BuildContext context) {
    assert(context != null);
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(backgroundColor: primaryBlue, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: neutralGrey),
        focusedBorder: InputBorder.none,
        border: InputBorder.none,
      ),
      iconTheme: IconThemeData(
        color: accentLime,
      ), // Icon clear dan back Neon Lime
      textTheme: TextTheme(
        titleLarge: TextStyle(
          color: Colors.white,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
          onQueryChanged('');
        },
      ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    onQueryChanged(query); // Update query di state utama saat hasil ditampilkan
    final results = mapelList
        .where(
          (mapel) => mapel['nama'].toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    return Container(
      color: background,
      child: ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, index) {
          final mapel = results[index];
          return ListTile(
            tileColor: Colors.white,
            title: Text(
              mapel['nama'],
              style: TextStyle(fontWeight: FontWeight.w700, color: primaryBlue),
            ),
            subtitle: Text(
              mapel['deskripsi'],
              style: TextStyle(color: darkText.withOpacity(0.7)),
            ),
            onTap: () {
              close(context, mapel);
              // Langsung navigasi ke detail (meskipun biasanya dilakukan dari list utama)
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MapelDetailPage(mapel: mapel),
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = mapelList
        .where(
          (mapel) => mapel['nama'].toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
    return Container(
      color: background,
      child: ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          final mapel = suggestions[index];
          return ListTile(
            title: Text(mapel['nama'], style: TextStyle(color: darkText)),
            subtitle: Text(
              mapel['deskripsi'],
              style: TextStyle(color: darkText.withOpacity(0.6)),
            ),
            onTap: () {
              query = mapel['nama'];
              showResults(context);
            },
          );
        },
      ),
    );
  }
}

// Placeholder untuk halaman detail mapel (Diperbarui warnanya)
class MapelDetailPage extends StatelessWidget {
  final Map<String, dynamic> mapel;

  const MapelDetailPage({super.key, required this.mapel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          mapel['nama'],
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.category, size: 80, color: accentLime),
              const SizedBox(height: 20),
              Text(
                'Anda berada di halaman detail mata pelajaran "${mapel['nama']}"',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Konten terperinci, materi, dan tugas akan ditampilkan di sini.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: darkText.withOpacity(0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
