import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ---------------- APP ----------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Language App',
      theme: ThemeData(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

/// COMMON BACKGROUND
Widget appBackground({required Widget child}) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [Color(0xff667eea), Color(0xff764ba2)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
    ),
    child: SafeArea(child: child),
  );
}

/// ---------------- DATA ----------------
class Lesson {
  final String title;
  final int progress;
  final List<Map<String, String>> words;

  Lesson(this.title, this.progress, this.words);
}

List<Lesson> lessons = [
  Lesson("Basics", 80, [
    {"Hello": "नमस्ते"},
    {"Thank you": "धन्यवाद"},
    {"Sorry": "माफ कीजिए"},
  ]),
  Lesson("Greetings", 40, [
    {"Good Morning": "सुप्रभात"},
    {"Good Night": "शुभ रात्रि"},
  ]),
];

/// ---------------- HOME ----------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: const Color(0xff667eea),
          child: Column(
            children: [
              const UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Color(0xff764ba2),
                ),
                accountName: Text("Student"),
                accountEmail: Text("student@email.com"),
                currentAccountPicture: CircleAvatar(
                  child: Icon(Icons.person, size: 30),
                ),
              ),

              ListTile(
                leading: const Icon(Icons.person, color: Colors.white),
                title: const Text("Profile",
                    style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context); // close drawer
                },
              ),

              ListTile(
                leading: const Icon(Icons.settings, color: Colors.white),
                title: const Text("Settings",
                    style: TextStyle(color: Colors.white)),
                onTap: () {},
              ),

              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text("Logout",
                    style: TextStyle(color: Colors.white)),
                onTap: () {},
              ),
            ],
          ),
        ),
      ),

      body: appBackground(
        child: Column(
          children: [
            /// TOP BAR
            Row(
              children: [
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu, color: Colors.white),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "Learn Language",
                      style:
                          TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),

            const SizedBox(height: 20),

            /// LESSON LIST
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: lessons.length,
                itemBuilder: (context, i) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              LessonScreen(lesson: lessons[i]),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(lessons[i].title,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 20)),
                          const SizedBox(height: 10),
                         ClipRRect(
  borderRadius: BorderRadius.circular(10),
  child: LinearProgressIndicator(
    value: lessons[i].progress / 100,
    minHeight: 8,
    backgroundColor: Colors.white24,
    color: Colors.greenAccent,
  ),
)
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------- LESSON ----------------
class LessonScreen extends StatelessWidget {
  final Lesson lesson;
  const LessonScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: appBackground(
        child: Column(
          children: [
            /// APP BAR
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                Expanded(
                  child: Center(
                    child: Text(lesson.title,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 20)),
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: lesson.words.length,
                itemBuilder: (context, i) {
                  var entry = lesson.words[i].entries.first;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(entry.key),
                        Text(entry.value,
                            style: const TextStyle(
                                color: Colors.indigo)),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
               onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QuizScreen(lessonTitle: lesson.title),
    ),
  );
},
                child: const Text("Start Quiz"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// ---------------- QUIZ ----------------
class QuizScreen extends StatefulWidget {
  final String lessonTitle;   // 👈 IMPORTANT

  const QuizScreen({super.key, required this.lessonTitle});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int current = 0;
  int score = 0;
  String? selected;
  bool answered = false;

  /// 🔹 QUESTION LISTS
  List<Map<String, Object>> basicsQuestions = [
    {
      "question": "Hello in Hindi?",
      "options": ["नमस्ते", "धन्यवाद", "कृपया", "माफ कीजिए"],
      "answer": "नमस्ते"
    },
    {
      "question": "Thank you in Hindi?",
      "options": ["नमस्ते", "धन्यवाद", "अलविदा", "कृपया"],
      "answer": "धन्यवाद"
    },
    {
      "question": "Sorry in Hindi?",
      "options": ["कृपया", "माफ कीजिए", "धन्यवाद", "नमस्ते"],
      "answer": "माफ कीजिए"
    },
    {
      "question": "Please in Hindi?",
      "options": ["धन्यवाद", "कृपया", "नमस्ते", "माफ कीजिए"],
      "answer": "कृपया"
    },
    {
      "question": "Yes in Hindi?",
      "options": ["नहीं", "हाँ", "कृपया", "धन्यवाद"],
      "answer": "हाँ"
    }
  ];

  List<Map<String, Object>> greetingsQuestions = [
    {
      "question": "Good Morning in Hindi?",
      "options": ["शुभ रात्रि", "सुप्रभात", "नमस्ते", "धन्यवाद"],
      "answer": "सुप्रभात"
    },
    {
      "question": "Good Night in Hindi?",
      "options": ["सुप्रभात", "शुभ रात्रि", "नमस्ते", "धन्यवाद"],
      "answer": "शुभ रात्रि"
    },
    {
      "question": "Good Evening in Hindi?",
      "options": ["शुभ संध्या", "शुभ रात्रि", "सुप्रभात", "नमस्ते"],
      "answer": "शुभ संध्या"
    },
    {
      "question": "How are you in Hindi?",
      "options": [
        "आप कौन हैं?",
        "आप कैसे हैं?",
        "आप कहाँ हैं?",
        "आप क्या करते हैं?"
      ],
      "answer": "आप कैसे हैं?"
    },
    {
      "question": "Nice to meet you in Hindi?",
      "options": [
        "आपसे मिलकर खुशी हुई",
        "धन्यवाद",
        "नमस्ते",
        "कृपया"
      ],
      "answer": "आपसे मिलकर खुशी हुई"
    }
  ];

  /// 🔹 MAIN QUESTIONS (IMPORTANT)
  late List<Map<String, Object>> questions;

  @override
  void initState() {
    super.initState();

    if (widget.lessonTitle == "Basics") {
      questions = basicsQuestions;
    } else {
      questions = greetingsQuestions;
    }
  }

  /// 🔹 SELECT ANSWER
  void select(String option) {
    if (answered) return;

    setState(() {
      selected = option;
      answered = true;

      if (option == questions[current]["answer"]) {
        score++;
      }
    });
  }

  /// 🔹 NEXT QUESTION
  void next() {
    if (current < questions.length - 1) {
      setState(() {
        current++;
        selected = null;
        answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              ResultScreen(score: score, total: questions.length),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[current];

    return Scaffold(
      body: appBackground(
        child: Column(
          children: [
            /// PROGRESS
            LinearProgressIndicator(
              value: (current + 1) / questions.length,
            ),

            const SizedBox(height: 30),

            /// QUESTION
            Text(
              q["question"].toString(),
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),

            const SizedBox(height: 20),

            /// OPTIONS
           ...(q["options"] as List<String>).map((option) {
  bool isCorrect = option == q["answer"];
  bool isSelected = option == selected;

  Color color = Colors.white;

  if (answered) {
    if (isSelected && isCorrect) {
      color = Colors.green;
    } else if (isSelected && !isCorrect) {
      color = Colors.red;
    } else if (isCorrect) {
      color = Colors.green;
    }
  }

  return GestureDetector(
    onTap: () => select(option),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Center(
        child: Text(
          option,
          style: TextStyle(
            color: answered ? Colors.white : Colors.black,
          ),
        ),
      ),
    ),
  );
}).toList(),

            const Spacer(),

            /// NEXT BUTTON
            ElevatedButton(
              onPressed: answered ? next : null,
              child: const Text("Next"),
            ),
          ],
        ),
      ),
    );
  }
}
/// ---------------- RESULT ----------------
class ResultScreen extends StatelessWidget {
  final int score;
  final int total;

  const ResultScreen(
      {super.key, required this.score, required this.total});

  @override
Widget build(BuildContext context) {
  double progress = score / total;

  return Scaffold(
    body: appBackground(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Your Score",
              style: TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 10),

            Text(
              "$score / $total",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 30,
              ),
            ),

            const SizedBox(height: 20),

            /// ✅ PROGRESS BA
           /// 🔥 CIRCULAR PROGRESS
Stack(
  alignment: Alignment.center,
  children: [
    SizedBox(
      height: 120,
      width: 120,
      child: CircularProgressIndicator(
        value: progress,
        strokeWidth: 10,
        backgroundColor: Colors.white24,
        valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
      ),
    ),

    /// 🔢 PERCENTAGE INSIDE
    Text(
      "${(progress * 100).toInt()}%",
      style: const TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

            const SizedBox(height: 10),

            /// ✅ PERCENTAGE
            Text(
              "${(progress * 100).toInt()}% Completed",
              style: const TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    ),
  );
}
}

/// ---------------- PROFILE ----------------
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: appBackground(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CircleAvatar(radius: 40),
              SizedBox(height: 10),
              Text("Student",
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}