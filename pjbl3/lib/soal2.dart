import 'package:flutter/material.dart';
import 'dart:async';

class Soal2 extends StatefulWidget {
  const Soal2({super.key});
  
  @override
  State<Soal2> createState() => _QuizScreen2State();
}

class _QuizScreen2State extends State<Soal2> {
  String? jawabanDipilih; 
  bool sudahKlikNext = false; 
  bool? isCorrect; 
  
  final String kunciJawaban = "Jalan Pegangsaan Timur No. 56 Jakarta";

  Timer? _timer;
  int _seconds = 0;
  int _minutes = 0;
  int correctAnswers = 0;
  int questionNumber = 2;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null) {
      _minutes = args['initialMinutes'] ?? 0;
      _seconds = args['initialSeconds'] ?? 0;
      correctAnswers = args['correctAnswers'] ?? 0;
      questionNumber = args['questionNumber'] ?? 2;
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _seconds++;
        if (_seconds >= 60) {
          _minutes++;
          _seconds = 0;
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatTime() {
    String minutesStr = _minutes.toString().padLeft(2, '0');
    String secondsStr = _seconds.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  void cekJawaban() {
    if (jawabanDipilih != null) {
      setState(() {
        sudahKlikNext = true;
        isCorrect = (jawabanDipilih == kunciJawaban);
        if (isCorrect == true) {
          correctAnswers++;
        }
      });

      Future.delayed(const Duration(seconds: 2), () {
        if (mounted) {
          Navigator.pushReplacementNamed(
            context,
            '/Soal3',
            arguments: {
              'initialMinutes': _minutes,
              'initialSeconds': _seconds,
              'questionNumber': 3,
              'correctAnswers': correctAnswers,
            },
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double progressValue = questionNumber / 5;

    return Scaffold(
      backgroundColor: const Color(0xffFDE7E4),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  children: [
                    const Text(
                      "Proklamasi Kemerdekaan",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progressValue,
                            backgroundColor: const Color(0xFFE0E0E0),
                            color: const Color(0xFF73090D),
                            minHeight: 8,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text("$questionNumber/5", style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _formatTime(),
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFF73090D),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(15),
                              child: Image.asset(
                                'assets/gambar/gamsoal3.png',
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Pembacaan Proklamasi Kemerdekaan Indonesia dilakukan di kediaman Soekarno yang beralamat di ...',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Spacer(),

                            Padding(
                            padding: const EdgeInsets.only(bottom: 23), // ini yang bikin pilihan naik
                            child: Column(
                            children: [
                            buildSelectionBox("Lapangan Ikada Jakarta"),
                            const SizedBox(height: 12),
                            buildSelectionBox("Jalan Pegangsaan Timur No. 56 Jakarta"),
                            const SizedBox(height: 12),
                            buildSelectionBox("Istana Merdeka Jakarta"),
                          ],
                        ),
                      ),

                            const SizedBox(height: 15),
                            OutlinedButton(
                              onPressed: jawabanDipilih == null ? null : cekJawaban,
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: Colors.white, width: 2),
                                shape: const StadiumBorder(),
                                minimumSize: const Size(double.infinity, 50),
                              ),
                              child: const Text(
                                "NEXT",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 🔥 BAR BAWAH FIX
      bottomNavigationBar: Container(
        width: double.infinity,
        height: 48,
        alignment: Alignment.center,
        color: sudahKlikNext
            ? (isCorrect == true
                ? const Color(0xff2CB57E)
                : const Color(0xffD93D3D))
            : Colors.transparent,
        child: sudahKlikNext
            ? Text(
                isCorrect == true ? "Correct" : "Incorrect",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              )
            : const SizedBox.shrink(),
      ),
    );
  }

  Widget buildSelectionBox(String text) {
    bool terpilih = (jawabanDipilih == text);

    return GestureDetector(
      onTap: () {
        if (!sudahKlikNext) {
          setState(() {
            jawabanDipilih = text;
          });
        }
      },
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: terpilih ? Colors.orange : Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: terpilih ? Colors.orangeAccent : Colors.transparent,
            width: 3,
          ),
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: terpilih ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
