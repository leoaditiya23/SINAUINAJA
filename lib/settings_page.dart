import 'package:flutter/material.dart';

// --- DEFINISI WARNA BERDASARKAN BRAND GUIDELINES ---
const Color primaryBlue = Color(0xFF0033A0);
const Color accentLime = Color(0xFFACFF00);
const Color darkText = Color(0xFF333333);
const Color background = Color(0xFFF9FAFB);
const Color neutralGrey = Color(0xFFE6E6E6);
const Color errorRed = Color(0xFFE53935);

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedLanguage = 'Bahasa Indonesia';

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
          'Pengaturan Aplikasi',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontFamily: 'Poppins',
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
        children: [
          // 1. Section: Akun
          _buildSectionHeader('Akun', Icons.account_circle),
          _buildSettingsCard(
            context,
            children: [
              _buildListTile(
                icon: Icons.person_outline,
                title: 'Profil Saya',
                subtitle: const Text(
                  'Kelola informasi akun Anda',
                ), // Diperbaiki: subtitle menjadi widget Text
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  // Navigasi ke halaman profil
                  Navigator.pushNamed(context, '/profile');
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 2. Section: Notifikasi
          _buildSectionHeader('Notifikasi', Icons.notifications),
          _buildSettingsCard(
            context,
            children: [
              SwitchListTile(
                title: const Text('Aktifkan Notifikasi'),
                subtitle: const Text(
                  'Terima pemberitahuan untuk presensi dan nilai',
                ),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
                activeColor: accentLime, // Switch ON menggunakan Neon Lime
                activeTrackColor: primaryBlue.withOpacity(
                  0.5,
                ), // Track Biru Gelap
                inactiveThumbColor: neutralGrey,
                inactiveTrackColor: neutralGrey.withOpacity(0.5),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 3. Section: Tampilan
          _buildSectionHeader('Tampilan', Icons.palette),
          _buildSettingsCard(
            context,
            children: [
              SwitchListTile(
                title: const Text('Mode Gelap'),
                subtitle: const Text(
                  'Aktifkan tema gelap untuk pengalaman malam',
                ),
                value: _darkModeEnabled,
                onChanged: (value) {
                  setState(() {
                    _darkModeEnabled = value;
                  });
                  // Implementasi toggle tema
                },
                activeColor: accentLime,
                activeTrackColor: primaryBlue.withOpacity(0.5),
                inactiveThumbColor: neutralGrey,
                inactiveTrackColor: neutralGrey.withOpacity(0.5),
              ),
              const Divider(
                height: 1,
                color: neutralGrey,
                indent: 16,
                endIndent: 16,
              ),
              _buildListTile(
                icon: Icons.language,
                title: 'Bahasa Aplikasi',
                subtitle: Text(_selectedLanguage),
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  _showLanguageDialog(context);
                },
              ),
            ],
          ),
          const SizedBox(height: 24),

          // 4. Section: Lainnya
          _buildSectionHeader('Lainnya', Icons.more_horiz),
          _buildSettingsCard(
            context,
            children: [
              _buildListTile(
                icon: Icons.info_outline,
                title: 'Tentang Aplikasi',
                subtitle: const Text('Versi 1.0.0 - Sinauin Aja'),
                trailingIcon: Icons.arrow_forward_ios,
                onTap: () {
                  _showAboutDialog(context);
                },
              ),
            ],
          ),
          const SizedBox(height: 32),

          // 5. Logout Button
          ElevatedButton.icon(
            onPressed: () {
              // Aksi Logout
              _showLogoutDialog(context);
            },
            icon: const Icon(Icons.logout),
            label: const Text('Keluar'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor:
                  errorRed, // Menggunakan Merah untuk tombol Logout
              foregroundColor: Colors.white,
              elevation: 8,
              shadowColor: errorRed.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk Header Section yang Keren
  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(icon, color: primaryBlue, size: 28),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              color: primaryBlue,
              fontWeight: FontWeight.w800,
              fontSize: 20,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }

  // Helper: Card Wrapper
  Widget _buildSettingsCard(
    BuildContext context, {
    required List<Widget> children,
  }) {
    return Card(
      elevation: 6,
      shadowColor: primaryBlue.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: neutralGrey, width: 1), // Border abu-abu tipis
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }

  // Helper: Custom ListTile
  Widget _buildListTile({
    required IconData icon,
    required String title,
    required Widget subtitle,
    required IconData trailingIcon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: primaryBlue, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: darkText,
          fontWeight: FontWeight.w600,
          fontFamily: 'Poppins',
        ),
      ),
      subtitle: DefaultTextStyle(
        style: TextStyle(
          color: darkText.withOpacity(0.7),
          fontFamily: 'Poppins',
        ),
        child: subtitle,
      ),
      trailing: Icon(trailingIcon, color: darkText.withOpacity(0.5), size: 18),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final languages = ['Bahasa Indonesia', 'English'];
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Pilih Bahasa'),
        titleTextStyle: const TextStyle(
          color: primaryBlue,
          fontWeight: FontWeight.w700,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages.map((lang) {
            return ListTile(
              title: Text(lang),
              tileColor: _selectedLanguage == lang
                  ? neutralGrey.withOpacity(0.5)
                  : null,
              onTap: () {
                setState(() {
                  _selectedLanguage = lang;
                });
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Tentang Sinauin Aja'),
        titleTextStyle: const TextStyle(
          color: primaryBlue,
          fontWeight: FontWeight.w700,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
        content: const Text(
          'Aplikasi Sinauin Aja adalah platform untuk mengelola presensi, jadwal, nilai, dan mata pelajaran siswa dengan mudah dan modern.\n\nDirancang dengan semangat Biru Gelap (trust & profesionalisme) dan Hijau Neon Limau (energi & kemajuan).',
          style: TextStyle(color: darkText, fontFamily: 'Poppins'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup', style: TextStyle(color: primaryBlue)),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Konfirmasi Keluar'),
        titleTextStyle: const TextStyle(
          color: errorRed,
          fontWeight: FontWeight.w700,
          fontSize: 20,
          fontFamily: 'Poppins',
        ),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari akun Anda?',
          style: TextStyle(color: darkText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal', style: TextStyle(color: primaryBlue)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              // Navigasi ke halaman Login (route '/')
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: errorRed, // Tombol Merah
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
