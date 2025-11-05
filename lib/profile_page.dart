import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final name = args != null && args['name'] != null
        ? args['name'] as String
        : 'Leo Aditiya Hardani';
    final email = args != null && args['email'] != null
        ? args['email'] as String
        : 'Leoaditiya234@gmail.com';
    final nim = args != null && args['nim'] != null
        ? args['npm'] as String
        : '23670103';

    const Color primaryColor = Color(0xFF8C00FF); // Ungu neon
    const Color accentColor = Color(0xFFFF6EC7); // Pink fuchsia

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Profil', style: TextStyle(color: Colors.black87)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
          child: Column(
            children: [
              // Avatar
              CircleAvatar(
                radius: 56,
                backgroundImage: const AssetImage('assets/profile.jpg'),
              ),
              const SizedBox(height: 14),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(email, style: TextStyle(color: Colors.grey[700])),
              const SizedBox(height: 6),
              Text('NIS: $nim', style: TextStyle(color: Colors.grey[700])),

              const SizedBox(height: 18),

              // Info card with shadow
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 12,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Informasi',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: const [
                        Icon(Icons.school, size: 18, color: Color(0xFF8C00FF)),
                        SizedBox(width: 8),
                        Expanded(child: Text('Kelas: Mobile Programming')),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const [
                        Icon(
                          Icons.category,
                          size: 18,
                          color: Color(0xFF8C00FF),
                        ),
                        SizedBox(width: 8),
                        Expanded(child: Text('Jurusan: Informatika')),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const [
                        Icon(
                          Icons.calendar_today,
                          size: 18,
                          color: Color(0xFF8C00FF),
                        ),
                        SizedBox(width: 8),
                        Expanded(child: Text('Semester: 5')),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Button kembali ke dashboard dengan gradasi
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  backgroundColor: Colors.transparent,
                  padding: EdgeInsets.zero,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  shadowColor: Colors.transparent,
                ),
                child: Ink(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [primaryColor, accentColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: const Text(
                      'Kembali ke Dashboard',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
