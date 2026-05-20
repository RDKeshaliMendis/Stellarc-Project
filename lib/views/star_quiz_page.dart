import 'package:flutter/material.dart';
import '../models/quiz_question.dart';
import '../services/quiz_service.dart';

class StarQuizPage extends StatefulWidget {
  const StarQuizPage({super.key});

  @override
  State<StarQuizPage> createState() => _StarQuizPageState();
}

class _StarQuizPageState extends State<StarQuizPage>
    with SingleTickerProviderStateMixin {
  final QuizService _quizService = QuizService();

  List<QuizQuestion> questions = [];
  int currentIndex = 0;
  int score = 0;
  bool answered = false;
  int? selectedIndex;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    setState(() => isLoading = true);

    final quiz = await _quizService.generateQuiz();

    setState(() {
      questions = quiz;
      currentIndex = 0;
      score = 0;
      answered = false;
      selectedIndex = null;
      isLoading = false;
    });
  }

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      answered = true;
      selectedIndex = index;

      if (index == questions[currentIndex].correctIndex) {
        score++;
      }
    });

    Future.delayed(const Duration(milliseconds: 900), () {
      if (currentIndex < 4) {
        setState(() {
          currentIndex++;
          answered = false;
          selectedIndex = null;
        });
      } else {
        finishQuiz();
      }
    });
  }

  void finishQuiz() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: const Color.fromARGB(255, 17, 5, 88),
        title: const Text(
          "Quiz Completed 🚀",
          style: TextStyle(color: Colors.white),
        ),
        content: Text(
          "Your Score: $score / 5",
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              loadQuiz(); // play again
            },
            child: const Text("Play Again"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // back to home
            },
            child: const Text("Back to Home"),
          ),
        ],
      ),
    );
  }

  Color getOptionColor(int index) {
    if (!answered) return Colors.grey.shade800;

    if (index == questions[currentIndex].correctIndex) {
      return Colors.green;
    }

    if (index == selectedIndex) {
      return Colors.red;
    }

    return Colors.grey.shade800;
  }

  @override
Widget build(BuildContext context) {
  if (isLoading) {
    return const Scaffold(
      backgroundColor: Color.fromARGB(255, 207, 202, 202),
      body: Center(child: CircularProgressIndicator()),
    );
  }

  final question = questions[currentIndex];
  double progress = (currentIndex + 1) / 5;

  return Scaffold(
    // remove backgroundColor here and use the image instead
    appBar: AppBar(
      backgroundColor: Colors.black,
      iconTheme: const IconThemeData(color: Colors.white),
      title: Text(
        "Question ${currentIndex + 1} of 5",
        style: const TextStyle(color: Colors.white),
      ),
    ),

    body: Stack(
      children: [
        
        SizedBox.expand(
          child: Image.asset(
            "assets/backgroundImage.png",
            fit: BoxFit.cover,
          ),
        ),

        // foreground content
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // progress bar
              LinearProgressIndicator(
                value: progress,
                backgroundColor: Colors.grey.shade800,
                color: Colors.blueAccent,
                minHeight: 8,
              ),
              const SizedBox(height: 20),

              // image (if exists)
              if (question.imageUrl != null)
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: ClipRRect(
                    key: ValueKey(question.imageUrl),
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      question.imageUrl!,
                      height: 200,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // question
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Text(
                  question.question,
                  key: ValueKey(question.question),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 25),

              // options
              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: getOptionColor(index),
                          padding: const EdgeInsets.symmetric(
                              vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => selectAnswer(index),
                        child: Text(
                          question.options[index],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 25, 7, 80),
                            fontWeight: FontWeight.bold,
                          
                            ),
                            
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
    }