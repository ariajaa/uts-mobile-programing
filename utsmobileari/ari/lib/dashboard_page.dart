import 'package:flutter/material.dart';
import 'profile_page.dart'; 

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B0036),
        elevation: 4,
        title: const Text(
          'Dashboard Ari ',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_none, color: Colors.white70),
          ),
        ],
      ),

      // 🔹 Body utama
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Banner besar di atas
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                'assets/banner.png', // pastikan sudah ditambahkan di pubspec.yaml
                fit: BoxFit.cover,
                width: double.infinity,
                height: 160,
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Kartu Selamat Datang
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF9F7BFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Selamat Datang, Ari 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "inpo mabar 🚀",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 🔹 Menu utama
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _menuItem(context, Icons.person, "Profil", const ProfilPage()),
                _menuItem(context, Icons.bar_chart, "Statistik", null),
                _menuItem(context, Icons.settings, "Pengaturan", null),
              ],
            ),
            const SizedBox(height: 30),

            // 🔹 Data info user
            _infoCard("Nickname", "Ari"),
            _infoCard("Email", "ari@gmail.com"),
            _infoCard("NPM", "24670082"),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget menu item
  Widget _menuItem(
    BuildContext context,
    IconData icon,
    String label,
    Widget? page,
  ) {
    return InkWell(
      onTap: () {
        if (page != null) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => page));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1B0036),
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black45,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.cyanAccent, size: 35),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget info card
  Widget _infoCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B0036),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.cyanAccent, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
