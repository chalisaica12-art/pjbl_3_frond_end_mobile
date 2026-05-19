import 'package:flutter/material.dart';

class Detail extends StatelessWidget {
  final String title;
  final String image;
  final String rating;
  final String participants;
  final String mode;
  final String usia;

  const Detail({
    super.key,
    required this.title,
    required this.image,
    required this.rating,
    required this.participants,
    required this.mode,
    required this.usia
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            // Indikator geser (garis kecil di paling atas)
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ===== JUDUL DAN LONCENG (GAMBAR 1) =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const Icon(Icons.notifications_none_outlined, size: 28),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ===== FOTO =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(image, height: 180, width: double.infinity, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),

            // ===== INFO DENGAN PEMBATAS (GAMBAR 2) =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                // Di dalam Row info Detail.dart
children: [
  _InfoItem(title: "Rating", value: rating),
  _buildDivider(),
  _InfoItem(title: "Active", value: participants), // Ini akan nampilin apa pun yang dikirim dari Home
  _buildDivider(),
  _InfoItem(title: "Mode", value: mode),
  _buildDivider(),
  _InfoItem(title: "Usia", value: usia),
],
              ),
            ),
            const SizedBox(height: 24),

            // ===== TOMBOL MULAI =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF73090D),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {Navigator.pushNamed(context, '/Splash2loading');},
                  child: const Text(
                    "START",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20), // Jarak pendek biar nempel bawah
          ],
        ),
      ),
    );
  }

  // Fungsi pembantu buat bikin garis pembatas vertikal tipis
  Widget _buildDivider() {
    return Container(height: 30, width: 1, color: Colors.grey.shade300);
  }
}

class _InfoItem extends StatelessWidget {
  final String title;
  final String value;
  const _InfoItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),//mengubah besar huruf hitam detail
        const SizedBox(height: 4),
        Text(title, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ],//mengubah besar huruf hitam detail
    );
  }
}