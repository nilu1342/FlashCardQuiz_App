import 'package:flutter/material.dart';

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GK Flashcard Quiz',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        fontFamily: 'Roboto',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 14,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
      ),
      home: const FlashcardHomePage(),
    );
  }
}

class Flashcard {
  String question;
  String answer;

  Flashcard({
    required this.question,
    required this.answer,
  });
}

class FlashcardHomePage extends StatefulWidget {
  const FlashcardHomePage({super.key});

  @override
  State<FlashcardHomePage> createState() => _FlashcardHomePageState();
}

class _FlashcardHomePageState extends State<FlashcardHomePage> {
  List<Flashcard> flashcards = [
    Flashcard(
      question: "Which bird can sleep while flying?",
      answer: "The common swift",
    ),
    Flashcard(
      question: "Who was the founder of Maurya Empire?",
      answer: "Chandragupta Maurya",
    ),
    Flashcard(
      question: "Which planet is called the Red Planet?",
      answer: "Mars",
    ),
    Flashcard(
      question: "Who invented the telephone?",
      answer: "Alexander Graham Bell",
    ),
    Flashcard(
      question: "Which vegetable was once considered poisonous in Europe?",
      answer: "Tomato",
    ),
    Flashcard(
      question: "Which country invented french fries?",
      answer: "Belgium",
    ),
    Flashcard(
      question: "Who discovered that the Earth revolves around the Sun?",
      answer: "Nicolaus Copernicus",
    ),
    Flashcard(
      question: "Who was awarded the Padma Bhusan for sports in 2026?",
      answer: "Vijay Amritraj",
    ),
    Flashcard(
      question: "Who wrote the Indian National Anthem?",
      answer: "Rabindranath Tagore",
    ),
    Flashcard(
      question: "What was the theme for World Water Day(March 22) in 2026?",
      answer: "Sustainable Water Management",
    ),
  ];

  int currentIndex = 0;
  bool showAnswer = false;

  void nextCard() {
    if (currentIndex < flashcards.length - 1) {
      setState(() {
        currentIndex++;
        showAnswer = false;
      });
    }
  }

  void previousCard() {
    if (currentIndex > 0) {
      setState(() {
        currentIndex--;
        showAnswer = false;
      });
    }
  }

  void addFlashcard(String question, String answer) {
    setState(() {
      flashcards.add(
        Flashcard(
          question: question,
          answer: answer,
        ),
      );
    });
  }

  void editFlashcard(int index, String question, String answer) {
    setState(() {
      flashcards[index].question = question;
      flashcards[index].answer = answer;
    });
  }

  void deleteFlashcard(int index) {
    setState(() {
      flashcards.removeAt(index);

      if (currentIndex >= flashcards.length) {
        currentIndex = flashcards.length - 1;
      }

      if (flashcards.isEmpty) {
        currentIndex = 0;
      }

      showAnswer = false;
    });
  }

  void showFlashcardDialog({bool isEdit = false}) {
    final questionController = TextEditingController(
      text: isEdit ? flashcards[currentIndex].question : '',
    );

    final answerController = TextEditingController(
      text: isEdit ? flashcards[currentIndex].answer : '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            isEdit ? "Edit Flashcard" : "Add Flashcard",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: questionController,
                  decoration: InputDecoration(
                    labelText: "Question",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    labelText: "Answer",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                String question =
                    questionController.text.trim();

                String answer =
                    answerController.text.trim();

                if (question.isNotEmpty &&
                    answer.isNotEmpty) {
                  if (isEdit) {
                    editFlashcard(
                      currentIndex,
                      question,
                      answer,
                    );
                  } else {
                    addFlashcard(question, answer);
                  }

                  Navigator.pop(context);
                }
              },
              child: Text(isEdit ? "Update" : "Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    bool hasCards = flashcards.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "GK Flashcard Quiz",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () {
          showFlashcardDialog();
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: hasCards
            ? Column(
                children: [
                  const SizedBox(height: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.indigo,
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                    child: Text(
                      "Card ${currentIndex + 1} of ${flashcards.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),

                  Expanded(
                    child: AnimatedContainer(
                      duration:
                          const Duration(milliseconds: 400),
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF5C6BC0),
                            Color(0xFF3949AB),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius:
                            BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color:
                                Colors.black.withOpacity(0.15),
                            blurRadius: 12,
                            spreadRadius: 3,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            showAnswer
                                ? Icons.lightbulb
                                : Icons.quiz,
                            color: Colors.white,
                            size: 60,
                          ),

                          const SizedBox(height: 30),

                          Text(
                            showAnswer
                                ? flashcards[currentIndex]
                                    .answer
                                : flashcards[currentIndex]
                                    .question,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              height: 1.4,
                            ),
                          ),

                          const SizedBox(height: 40),

                          ElevatedButton(
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  Colors.white,
                              foregroundColor:
                                  Colors.indigo,
                            ),
                            onPressed: () {
                              setState(() {
                                showAnswer = !showAnswer;
                              });
                            },
                            child: Text(
                              showAnswer
                                  ? "Hide Answer"
                                  : "Show Answer",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton.icon(
                        onPressed:
                            currentIndex > 0
                                ? previousCard
                                : null,
                        icon:
                            const Icon(Icons.arrow_back),
                        label:
                            const Text("Previous"),
                      ),

                      ElevatedButton.icon(
                        onPressed: () {
                          showFlashcardDialog(
                            isEdit: true,
                          );
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text("Edit"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton.icon(
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {
                          deleteFlashcard(currentIndex);
                        },
                        icon: const Icon(Icons.delete),
                        label: const Text("Delete"),
                      ),

                      ElevatedButton.icon(
                        onPressed:
                            currentIndex <
                                    flashcards.length - 1
                                ? nextCard
                                : null,
                        icon: const Icon(
                          Icons.arrow_forward,
                        ),
                        label: const Text("Next"),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              )
            : const Center(
                child: Text(
                  "No Flashcards Available",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
      ),
    );
  }
}