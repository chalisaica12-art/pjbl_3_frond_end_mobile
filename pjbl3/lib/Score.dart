import 'package:flutter/material.dart';
import 'package:pjbl3/Splash2loading.dart';

class Score extends StatelessWidget {
  // Parameter untuk menerima data dari quiz
  final int totalMinutes;
  final int totalSeconds;
  final int correctAnswers;
  final int totalQuestions;
  
  const Score({
    super.key,
    this.totalMinutes = 0,
    this.totalSeconds = 0,
    this.correctAnswers = 0,
    this.totalQuestions = 5,
  });

  // Hitung skor (100 untuk semua benar, 20 per soal)
  int getScore() {
    return (correctAnswers * 100 ~/ totalQuestions);
  }

  // Hitung accuracy dalam persen
  int getAccuracy() {
    if (totalQuestions == 0) return 0;
    return (correctAnswers * 100 ~/ totalQuestions);
  }

  // Format waktu ke MM:SS
  String getDuration() {
    String minutesStr = totalMinutes.toString().padLeft(2, '0');
    String secondsStr = totalSeconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDE7E4), // Background pink sesuai Figma
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 15),
              
              // Header Congrats
              const Text(
                "CONGRATS !",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: Colors.black87,
                  
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "Result Of Your Practice Quizz",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                  fontWeight: FontWeight.w500,
                ),
              ),
              
              const SizedBox(height: 25),
              
              // GAMBAR PIALA (Ukuran diperkecil sesuai Figma)
              Center(
                child: Image.asset(
                  'assets/gambar/piala2.png', 
                  height: 310,
                  width: 310,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback icon jika gambar tidak ditemukan
                    return Container(
                      height: 140,
                      width: 140,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.emoji_events,
                        size: 90,
                        color: Color(0xFFFFD700),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 25),

              // KOTAK SCORE MERAH
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF73090D), // Merah tua
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // BAGIAN PROFIL
                    Row(
                      children: [
                        // GAMBAR PROFILE BULAT (dari export Figma)
                        Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(30),
                            child: Image.asset(
                              'assets/gambar/profile.png',
                              width: 55,
                              height: 55,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.person,
                                  size: 35,
                                  color: Color(0xFF73090D),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        
                        // Nama dan Level
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Michelle",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                "Level 1",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 5),
                              
                              // Baris Bintang (dinamis berdasarkan skor)
                              Row(
                                children: List.generate(5, (index) {
                                  int stars = (correctAnswers * 5 ~/ totalQuestions);
                                  return Icon(
                                    index < stars ? Icons.star : Icons.star_border,
                                    color: const Color(0xFFFFD700),
                                    size: 18,
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // BARIS STATISTIK (Score, Accuracy, Duration)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _kotakStatistik(getScore().toString(), "Score"),
                        _kotakStatistik("${getAccuracy()}%", "Accuracy"),
                        _kotakStatistik(getDuration(), "Duration"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // TOMBOL BAWAH (dipindahkan lebih ke atas)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Kembali ke loading screen untuk mulai ulang quiz
                        Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const Splash2loading()),
      (route) => false,
    );
  },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF73090D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Try Again",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // Kembali ke home
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          '/Home',
                          (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF73090D),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Complete",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget kotak putih statistik
  Widget _kotakStatistik(String nilai, String label) {
    return Column(
      children: [
        Container(
          width: 85,
          height: 70,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            nilai,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              color: Colors.black87,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}