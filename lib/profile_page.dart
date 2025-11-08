import 'package:flutter/material.dart';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES (SAMA DENGAN main.dart) ---
// Warna Primary: Biru Gelap (Tone Corporate)
const Color primaryBlue = Color(0xFF0033A0);
// Warna Accent: Hijau Neon/Limau (Tone Electric)
const Color accentLime = Color(0xFFACFF00);
// Warna Netral
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
// Warna Tambahan: Merah untuk Error/Warning
const Color errorRed = Color(0xFFE53935);
// Warna Netral Sekunder (untuk background card/divider)
const Color neutralGrey = Color(0xFFE6E6E6);

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  bool _isEditing = false; // State untuk mode edit

  // Data dummy (bisa diganti dengan data dari API)
  String name = 'Leo Aditiya Hardani';
  String email = 'leoaditiya23@gmail.com';
  String npm = '23670103';
  String phone = '+62 856-4186-2863';
  String bio = 'Mahasiswa Informatika Semester 5 UPGRIS.';

  // Controller untuk mode edit
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _npmController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;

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
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _animationController.forward();

    // Inisialisasi controller
    _nameController = TextEditingController(text: name);
    _emailController = TextEditingController(text: email);
    _npmController = TextEditingController(text: npm);
    _phoneController = TextEditingController(text: phone);
    _bioController = TextEditingController(text: bio);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _npmController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() => _isEditing = !_isEditing);
  }

  void _saveChanges() {
    // Memperbarui data dummy dari controller
    name = _nameController.text;
    email = _emailController.text;
    npm = _npmController.text;
    phone = _phoneController.text;
    bio = _bioController.text;

    // Simulasi save
    setState(() => _isEditing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profil berhasil diperbarui!'),
        backgroundColor: primaryBlue, // Menggunakan Biru Primary
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  // Helper Widget untuk menampilkan data atau TextField
  Widget _editableField({
    required String label,
    required String value,
    required TextEditingController controller,
    int maxLines = 1,
    bool isCenter = false,
  }) {
    return Column(
      crossAxisAlignment: isCenter
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: primaryBlue,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 4),
        _isEditing
            ? TextField(
                controller: controller,
                maxLines: maxLines,
                keyboardType: label.contains('Email')
                    ? TextInputType.emailAddress
                    : TextInputType.text,
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: primaryBlue.withOpacity(0.3)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: primaryBlue, width: 2),
                  ),
                ),
                style: const TextStyle(fontFamily: 'Poppins', color: darkText),
              )
            : Text(
                value,
                textAlign: isCenter ? TextAlign.center : TextAlign.left,
                style: const TextStyle(
                  fontSize: 16,
                  color: darkText,
                  fontFamily: 'Poppins',
                ),
              ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Path asset lokal yang Anda minta
    const String profileAssetPath = 'assets/profile.jpg';

    // Widget untuk menampilkan gambar dari asset
    final Widget profileImageWidget = Image.asset(
      profileAssetPath,
      fit: BoxFit.cover,
      width: 112,
      height: 112,
      // Gunakan errorBuilder sebagai fallback jika file asset tidak ditemukan
      errorBuilder: (context, error, stackTrace) {
        // Fallback ke Icon jika gambar asset gagal dimuat
        return Container(
          color: neutralGrey,
          child: const Icon(Icons.person_pin, size: 80, color: primaryBlue),
        );
      },
    );

    return Scaffold(
      backgroundColor: background, // Background Abu-abu Terang
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 4,
        shadowColor: primaryBlue.withOpacity(0.1),
        title: Text(
          'Profil Saya',
          style: TextStyle(
            color: primaryBlue, // Biru Gelap
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              _isEditing ? Icons.save : Icons.edit,
              color: _isEditing
                  ? accentLime
                  : primaryBlue, // Aksen Hijau saat mode Edit/Save
            ),
            onPressed: _isEditing ? _saveChanges : _toggleEdit,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.stretch, // Agar children bisa full width
              children: [
                // 1. Profile Header (Avatar & Info Utama) - CENTERED
                Center(
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: primaryBlue,
                                width: 4,
                              ), // Border Biru Gelap
                              boxShadow: [
                                BoxShadow(
                                  color: accentLime.withOpacity(
                                    0.3,
                                  ), // Shadow Hijau Neon
                                  blurRadius: 16,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                            // Menggunakan Asset Image
                            child: ClipOval(
                              child:
                                  profileImageWidget, // Menggunakan widget Image.asset
                            ),
                          ),
                          if (_isEditing)
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: const Text(
                                        'Fitur ganti foto akan segera tersedia!',
                                      ),
                                      backgroundColor: accentLime,
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color:
                                        accentLime, // Tombol edit foto Hijau Neon
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    color: primaryBlue, // Ikon Biru Gelap
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: primaryBlue,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Mahasiswa Informatika | NPM: $npm',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: darkText.withOpacity(0.7),
                          fontFamily: 'Poppins',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Text(
                          bio,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: darkText.withOpacity(0.8),
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // 2. Stats Section (Ringkasan Prestasi)
                Text(
                  'Ringkasan Prestasi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: primaryBlue,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Stat Card 1: Biru
                    _StatCard(
                      icon: Icons.check_circle,
                      label: 'Presensi',
                      value: '95%',
                      color: primaryBlue, // Biru Gelap
                    ),
                    // Stat Card 2: Hijau Neon
                    _StatCard(
                      icon: Icons.grade,
                      label: 'IPK',
                      value: '3.8',
                      color: accentLime, // Hijau Neon
                    ),
                    // Stat Card 3: Biru
                    _StatCard(
                      icon: Icons.book,
                      label: 'Materi',
                      value: '24',
                      color: primaryBlue, // Biru Gelap
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // 3. Personal Info Section (Editable)
                Text(
                  'Informasi Kontak',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: primaryBlue,
                    fontFamily: 'Poppins',
                  ),
                ),
                const SizedBox(height: 12),
                Card(
                  elevation: 6,
                  shadowColor: primaryBlue.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // Nama (Pusat)
                        _editableField(
                          label: 'Nama Lengkap',
                          value: name,
                          controller: _nameController,
                          isCenter: true,
                        ),
                        const Divider(height: 20, color: neutralGrey),
                        // Email
                        _editableField(
                          label: 'Email',
                          value: email,
                          controller: _emailController,
                          isCenter: true,
                        ),
                        const Divider(height: 20, color: neutralGrey),
                        // NPM (diasumsikan tidak bisa diubah)
                        _editableField(
                          label: 'NPM (Tidak Dapat Diubah)',
                          value: npm,
                          controller: _npmController,
                          isCenter: true,
                        ),
                        const Divider(height: 20, color: neutralGrey),
                        // No. Telepon
                        _editableField(
                          label: 'No. Telepon',
                          value: phone,
                          controller: _phoneController,
                          isCenter: true,
                        ),
                        const Divider(height: 20, color: neutralGrey),
                        // Bio (Multi-line)
                        _editableField(
                          label: 'Bio Singkat',
                          value: bio,
                          controller: _bioController,
                          maxLines: 3,
                          isCenter: true,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // 4. Action Buttons (Logout)
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Placeholder: Logout
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: Text(
                            'Logout',
                            style: TextStyle(
                              color: primaryBlue,
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          content: const Text(
                            'Apakah Anda yakin ingin logout dari Sinauin Aja?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text(
                                'Batal',
                                style: TextStyle(color: darkText),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                                // Simulasi kembali ke halaman Login (route '/')
                                Navigator.pushReplacementNamed(context, '/');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    errorRed, // Menggunakan Merah untuk tombol Logout/Danger
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('Logout'),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Logout'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 8,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget untuk Stat Card (Diperbarui dengan warna brand)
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
    // Menyesuaikan warna teks/ikon agar kontras pada Hijau Neon
    Color contentColor = (color == accentLime) ? primaryBlue : Colors.white;

    // Untuk Stat Card Neon Lime, gunakan warna Biru Gelap sebagai latar belakang teks
    Color cardBgColor = (color == accentLime) ? accentLime : primaryBlue;

    // Jika bukan Neon Lime, gunakan Biru Gelap dengan bayangan Biru Gelap
    Color shadowColor = (color == accentLime)
        ? accentLime.withOpacity(0.4)
        : primaryBlue.withOpacity(0.3);

    return Expanded(
      child: Card(
        color: cardBgColor,
        elevation: 6,
        shadowColor: shadowColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: contentColor, size: 32),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
