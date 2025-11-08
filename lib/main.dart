import 'package:flutter/material.dart';
import 'login_page.dart';
import 'dashboard_page.dart';
import 'profile_page.dart';
import 'settings_page.dart'; // Tambahan halaman baru
import 'presensi_page.dart'; // Tambahan halaman baru
import 'mapel_page.dart'; // Tambahan halaman baru
import 'jadwal_page.dart'; // Tambahan halaman baru
import 'nilai_page.dart'; // Tambahan halaman baru

void main() {
  runApp(const SinauinAjaApp());
}

class SinauinAjaApp extends StatelessWidget {
  const SinauinAjaApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 Palet warna terkunci Sinauin Aja
    const Color primaryColor = Color(
      0xFF1E40FF,
    ); // 💙 Electric Blue — warna utama
    const Color accentColor = Color(
      0xFFD6FF00,
    ); // 💚 Neon Lime — aksen khas Gen Z
    const Color backgroundColor = Color(0xFFF9FAFB); // ⚪ Background bersih
    const Color surfaceColor = Colors.white; // Putih untuk card/surface

    return MaterialApp(
      title: 'Sinauin Aja',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          secondary: accentColor,
          background: backgroundColor,
          surface: surfaceColor,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onBackground: Colors.black87,
          onSurface: Colors.black87,
        ),
        scaffoldBackgroundColor: backgroundColor,
        fontFamily: 'Poppins', // Font modern dan clean untuk Gen Z
        appBarTheme: AppBarTheme(
          backgroundColor: surfaceColor,
          elevation: 2,
          shadowColor: primaryColor.withOpacity(0.1),
          iconTheme: const IconThemeData(color: primaryColor),
          titleTextStyle: const TextStyle(
            color: primaryColor,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceColor,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: primaryColor.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: primaryColor, width: 2),
          ),
          labelStyle: const TextStyle(color: primaryColor),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ButtonStyle(
            padding: MaterialStateProperty.all(
              const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            ),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
            backgroundColor: MaterialStateProperty.resolveWith((states) {
              if (states.contains(MaterialState.pressed)) {
                return primaryColor.withOpacity(0.85);
              }
              return primaryColor;
            }),
            foregroundColor: MaterialStateProperty.all(Colors.white),
            elevation: MaterialStateProperty.all(4),
            shadowColor: MaterialStateProperty.all(
              primaryColor.withOpacity(0.3),
            ),
          ),
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black54),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const LoginPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/profile': (_) => const ProfilePage(),
        '/settings': (_) => const SettingsPage(),
        '/presensi': (_) => const PresensiPage(),
        '/mapel': (_) => const MapelPage(),
        '/jadwal': (_) => const JadwalPage(),
        '/nilai': (_) => const NilaiPage(),
      },
    );
  }
}
