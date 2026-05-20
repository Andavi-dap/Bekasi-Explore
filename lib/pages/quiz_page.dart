import 'package:bekasi_explore/models/quiz_question.dart';
import 'package:bekasi_explore/pages/main_page.dart';
import 'package:flutter/material.dart';
import 'result_page.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestion = 0;
  int score = 0;
  int selectedIndex = -1;
  late final List<QuizQuestion> questions;

  final List<QuizQuestion> allQuestions = [
    QuizQuestion(
      question: "Curug mana di Bekasi yang dijuluki sebagai Mini Niagara?",
      image: "assets/images/parigi.jpg",
      options: [
        "Curug Cigamea",
        "Curug Parigi",
        "Curug Cilember",
        "Curug Bidadari",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Pantai di Bekasi yang terkenal dengan ekosistem mangrove adalah?",
      image: "assets/images/beting.jpg",
      options: [
        "Pantai Kuta",
        "Pantai Muara Beting",
        "Pantai Ancol",
        "Pantai Parangtritis",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question: "Danau buatan yang populer untuk rekreasi di Bekasi adalah?",
      image: "assets/images/marakash.jpg",
      options: [
        "Danau Toba",
        "Danau Marakas",
        "Danau Kelimutu",
        "Danau Sentani",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Situ yang sering dijadikan tempat memancing oleh warga Bekasi adalah?",
      image: "assets/images/situ.jpg",
      options: [
        "Situ Patenggang",
        "Situ Cibeureum",
        "Situ Bagendit",
        "Situ Rawa Pening",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question: "Tempat wisata air populer di Cikarang adalah?",
      image: "assets/images/cikarang.jpg",
      options: [
        "Dufan",
        "Waterboom Lippo Cikarang",
        "Atlantis Ancol",
        "Jatim Park",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Apa nama taman kota besar di Bekasi yang populer untuk joging dan keluarga?",
      image: "assets/images/hutan.jpg",
      options: [
        "Taman Mini Indonesia Indah",
        "Taman Kota Bekasi",
        "Taman Impian Jaya Ancol",
        "Taman Safari",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Rumah adat Betawi yang bisa dikunjungi di Cikarang Bekasi adalah?",
      image: "assets/images/rumah.jpg",
      options: [
        "Saung Ranggon",
        "Rumah Joglo",
        "Rumah Gadang",
        "Museum Fatahillah",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Masjid agung modern di Bekasi yang sering dikunjungi wisatawan adalah?",
      image: "assets/images/masjid.jpg",
      options: [
        "Masjid Al Barkah",
        "Masjid Istiqlal",
        "Masjid Agung Jawa Barat",
        "Masjid Raya Bandung",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Sate khas Bekasi yang terkenal dengan rasa empuk dan bumbu kacang adalah?",
      image: "assets/images/sate.jpeg",
      options: [
        "Sate Sapi Tambun",
        "Sate Madura",
        "Sate Kambing",
        "Sate Lilit",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Kuliner roti bakar favorit di Bekasi yang populer untuk nongkrong adalah?",
      image: "assets/images/roti.jpg",
      options: [
        "Roti Bakar Eddy",
        "Roti Bakar Yadu",
        "Roti Bakar Bandung",
        "Roti Bakar Sidoarjo",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Stasiun kereta utama yang melayani commuter line di Bekasi adalah?",
      image: "assets/images/st.jpeg",
      options: [
        "Stasiun Jakarta Kota",
        "Stasiun Bekasi",
        "Stasiun Cikampek",
        "Stasiun Manggarai",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Akses tol utama yang menghubungkan Bekasi dengan Jakarta adalah ruas?",
      image: "assets/images/tol.jpg",
      options: [
        "Tol Jagorawi",
        "Tol Cipularang",
        "Tol Jakarta-Cikampek",
        "Tol Trans Sumatra",
      ],
      answer: 2,
    ),
    QuizQuestion(
      question:
          "Pasar tua yang terkenal sebagai pusat kuliner dan cinderamata di Bekasi adalah?",
      image: "assets/images/pasar.jpeg",
      options: [
        "Pasar Lama Bekasi",
        "Pasar Senen",
        "Pasar Baru",
        "Pasar Tanah Abang",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Sungai besar yang melintasi wilayah Bekasi dan sekitarnya dikenal sebagai?",
      image: "assets/images/kali.jpg",
      options: [
        "Sungai Musi",
        "Sungai Bekasi",
        "Sungai Kapuas",
        "Sungai Bengawan Solo",
      ],
      answer: 1,
    ),
    QuizQuestion(
      question:
          "Destinasi wisata religi modern di Bekasi yang populer dikunjungi adalah?",
      image: "assets/images/masjid.jpg",
      options: [
        "Masjid Al Barkah",
        "Masjid Istiqlal",
        "Gereja Katedral",
        "Vihara Dharma Bakti",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Kawasan wisata agro yang terkenal dengan kebun buah dan arena keluarga dekat Bekasi adalah?",
      image: "assets/images/buah.png",
      options: [
        "Kebun Buah Mekarsari",
        "Kebun Raya Cibodas",
        "Taman Safari",
        "Kebun Teh Rancabali",
      ],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Olahan dodol yang menjadi oleh-oleh khas Bekasi biasanya dikenal sebagai?",
      image: "assets/images/dodol.jpg",
      options: ["Dodol Garut", "Dodol Betawi", "Dodol Tambun", "Dodol Bogor"],
      answer: 2,
    ),
    QuizQuestion(
      question: "Olahan sate khas Bekasi yang terkenal berasal dari daerah?",
      image: "assets/images/sate_lembut_1200.jpg",
      options: ["Tambun", "Cirebon", "Malang", "Solo"],
      answer: 0,
    ),
    QuizQuestion(
      question:
          "Kawasan taman yang dikenal dengan area jogging, kuliner, dan playground di Bekasi adalah?",
      image: "assets/images/CFD-1.jpg",
      options: [
        "Taman Kota Bekasi",
        "Monas",
        "Lapangan Banteng",
        "Taman Impian Jaya Ancol",
      ],
      answer: 0,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _prepareQuiz();
  }

  void _prepareQuiz() {
    final availableQuestions = List<QuizQuestion>.from(allQuestions);
    availableQuestions.shuffle();
    questions = availableQuestions.take(5).toList();
    currentQuestion = 0;
    score = 0;
    selectedIndex = -1;
  }

  void nextQuestion() {
    if (selectedIndex == questions[currentQuestion].answer) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedIndex = -1;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultPage(score: score, total: questions.length),
        ),
      );
    }
  }

  void exitToHome() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final double progress = (currentQuestion + 1) / questions.length;
    final bool isAnswered = selectedIndex != -1;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // IMMERSIVE HEADER
            Stack(
              children: [
                Container(
                  height: 320,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(question.image),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(40),
                    ),
                  ),
                ),
                Container(
                  height: 320,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        const Color.fromRGBO(0, 0, 0, 0.2),
                        const Color.fromRGBO(0, 0, 0, 0.8),
                      ],
                    ),
                    borderRadius: const BorderRadius.vertical(
                      bottom: Radius.circular(40),
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                              ),
                              onPressed: exitToHome,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromRGBO(255, 255, 255, 0.2),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                "Skor: $score",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),
                        const Text(
                          "BEKASI CHALLENGE",
                          style: TextStyle(
                            color: Color(0xFF6DD5A3),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          question.question,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // PROGRESS BAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 8,
                        backgroundColor: Colors.grey[200],
                        color: const Color(0xFF0F6E4F),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Text(
                    "${(progress * 100).toInt()}%",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F6E4F),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // OPTIONS
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: List.generate(
                  question.options.length,
                  (index) => _buildModernOption(index, question),
                ),
              ),
            ),

            if (isAnswered)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Text(
                  selectedIndex == question.answer
                      ? "Jawabanmu benar!"
                      : "Jawaban benar: ${question.options[question.answer]}",
                  style: TextStyle(
                    fontSize: 16,
                    color: selectedIndex == question.answer
                        ? Colors.green[800]
                        : Colors.red[700],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

            const SizedBox(height: 10),

            // NEXT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F6E4F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                  onPressed: selectedIndex == -1 ? null : nextQuestion,
                  child: Text(
                    currentQuestion == questions.length - 1
                        ? "LIHAT HASIL"
                        : "LANJUT",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildModernOption(int index, QuizQuestion question) {
    final bool isSelected = selectedIndex == index;
    final bool isAnswered = selectedIndex != -1;
    final bool isCorrect = index == question.answer;

    Color cardColor = Colors.white;
    Color borderColor = Colors.transparent;
    Color iconColor = Colors.grey[400]!;

    if (isAnswered) {
      if (isCorrect) {
        cardColor = const Color(0xFFE8F5E9);
        borderColor = Colors.green;
        iconColor = Colors.green;
      } else if (isSelected) {
        cardColor = const Color(0xFFFFEBEE);
        borderColor = Colors.red;
        iconColor = Colors.red;
      }
    } else if (isSelected) {
      borderColor = const Color(0xFF0F6E4F);
      cardColor = const Color.fromRGBO(232, 245, 233, 0.5);
      iconColor = const Color(0xFF0F6E4F);
    }

    return GestureDetector(
      onTap: isAnswered ? null : () => setState(() => selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            if (!isAnswered)
              BoxShadow(
                color: const Color.fromRGBO(0, 0, 0, 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: isSelected || (isAnswered && isCorrect)
                    ? iconColor
                    : Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Center(
                child: isAnswered && isCorrect
                    ? const Icon(Icons.check, size: 20, color: Colors.white)
                    : isAnswered && isSelected
                        ? const Icon(Icons.close, size: 20, color: Colors.white)
                        : Text(
                            String.fromCharCode(65 + index),
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.grey[600],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                question.options[index],
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isAnswered && isCorrect
                      ? Colors.green[900]
                      : Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
