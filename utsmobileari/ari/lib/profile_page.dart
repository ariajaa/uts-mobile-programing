import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B2A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B0036),
        title: const Text(
          "Profil ",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 🔹 Avatar dengan efek glow
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.cyanAccent.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage("assets/avatar.jpg"),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Nama dan email
            const Text(
              "Ari ",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "ari@gaming.com",
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),

            // 🔹 Data info
            _buildInfoRow("NPM", "24670082"),
            _buildInfoRow("Kampus", "Universitas pgri semarang"),
            _buildInfoRow("Kelas", "5D"),
            _buildInfoRow("Prodi", "Informatika"),
          ],
        ),
      ),
    );
  }

  // 🔹 Widget reusable untuk baris info
  Widget _buildInfoRow(String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B0036),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black54, blurRadius: 4, offset: Offset(0, 2)),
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
