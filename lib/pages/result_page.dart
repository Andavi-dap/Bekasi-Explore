import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'main_page.dart';
import 'quiz_page.dart';

class ResultPage extends StatefulWidget {
  final int score;
  final int total;

  const ResultPage({super.key, required this.score, required this.total});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  @override
  void initState() {
    super.initState();
    savePoints();

    Future.delayed(Duration.zero, () {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: const Color(0xFF0F6E4F),
          content: Text("Selamat! Kamu dapat +${widget.score * 100} Points 🎉"),
        ),
      );
    });
  }

  Future<void> savePoints() async {
    final prefs = await SharedPreferences.getInstance();
    int currentPoints = prefs.getInt('points') ?? 0;
    int earnedPoints = widget.score * 100;
    await prefs.setInt('points', currentPoints + earnedPoints);
  }

  @override
  Widget build(BuildContext context) {
    double percent = widget.score / widget.total;
    String message;
    String subMessage;

    if (percent == 1) {
      message = "Lo Anak Bekasi Banget! 🔥";
      subMessage = "Pengetahuan lo soal Bekasi ngeri bener bos!";
    } else if (percent >= 0.7) {
      message = "Lumayan Bekasi 👏";
      subMessage = "Dikit lagi jadi warga teladan nih!";
    } else {
      message = "Kurang Bekasi Nih 💪";
      subMessage = "Mainnya kurang jauh, pulangnya kurang malem!";
    }

    final int earnedPoints = widget.score * 100;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [const Color(0xFF0F6E4F).withOpacity(0.05), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // TROPHY ANIMATION STYLE
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.emoji_events_rounded,
                    size: 80,
                    color: Colors.orange,
                  ),
                ),

                const SizedBox(height: 40),

                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 10),

                Text(
                  subMessage,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 40),

                // SCORE DISPLAY
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: const Color(0xFF0F6E4F).withOpacity(0.1),
                    ),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "SKOR KAMU",
                        style: TextStyle(color: Colors.grey, letterSpacing: 2),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "${widget.score} / ${widget.total}",
                        style: const TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F6E4F),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "+$earnedPoints Points",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0F6E4F),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),

                // RETRY & HOME BUTTONS
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F6E4F),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => const MainPage()),
                        (route) => false,
                      );
                    },
                    child: const Text(
                      "Kembali ke Home",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                TextButton(
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const QuizPage()),
                  ),
                  child: const Text(
                    "Coba Lagi",
                    style: TextStyle(
                      color: Color(0xFF0F6E4F),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
