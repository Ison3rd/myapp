import 'package:flutter/material.dart';
import 'package:myapp/data/dummy_data.dart';
import 'package:myapp/models/quiz.dart';

class QuizScreen extends StatefulWidget {
  final String lessonId;

  const QuizScreen({super.key, required this.lessonId});

  @override
  QuizScreenState createState() => QuizScreenState();
}

class QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  bool _quizFinished = false;

  late Quiz _quiz;

  @override
  void initState() {
    super.initState();
    _quiz = dummyQuizzes.firstWhere((quiz) => quiz.lessonId == widget.lessonId);
  }

  void _answerQuestion(int selectedOptionIndex) {
    if (_quiz.questions[_currentQuestionIndex].correctAnswerIndex == selectedOptionIndex) {
      setState(() {
        _score++;
      });
    }

    if (_currentQuestionIndex < _quiz.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    } else {
      setState(() {
        _quizFinished = true;
      });
    }
  }

  void _resetQuiz() {
    setState(() {
      _currentQuestionIndex = 0;
      _score = 0;
      _quizFinished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Quiz'),
      ),
      body: _quizFinished
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'You scored $_score out of ${_quiz.questions.length}',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _resetQuiz,
                    child: Text('Retake Quiz'),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${_quiz.questions.length}',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 20),
                  Text(
                    _quiz.questions[_currentQuestionIndex].text,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  SizedBox(height: 20),
                  ..._quiz.questions[_currentQuestionIndex].options.asMap().entries.map((entry) {
                    int idx = entry.key;
                    String text = entry.value;
                    return ElevatedButton(
                      onPressed: () => _answerQuestion(idx),
                      child: Text(text),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}
