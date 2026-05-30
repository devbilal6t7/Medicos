import 'dart:async';

import 'package:flutter/material.dart';

import '../../data/models/question_model.dart';
import '../widgets/countdown_timer.dart';
import '../widgets/question_card.dart';
import '../widgets/test_progress_bar.dart';
import 'result_screen.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({
    super.key,
    required this.test,
  });

  final TestModel test;

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  static const Duration _correctAnswerDelay = Duration(milliseconds: 800);
  static const Duration _incorrectAnswerDelay = Duration(milliseconds: 1500);

  Timer? _timer;
  int _remainingSeconds = 0;
  int _currentQuestionIndex = 0;
  int _correctAnswers = 0;
  int _incorrectAnswers = 0;
  String? _selectedAnswer;
  bool _isAnswerLocked = false;
  bool _hasFinished = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.test.durationMinutes * 60;
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.test.questions[_currentQuestionIndex];
    final currentQuestionNumber = _currentQuestionIndex + 1;
    final totalQuestions = widget.test.questions.length;

    return PopScope(
      canPop: !_isAnswerLocked,
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.test.subject),
          centerTitle: true,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TestProgressBar(
                        currentQuestion: currentQuestionNumber,
                        totalQuestions: totalQuestions,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Text(
                      '$currentQuestionNumber / $totalQuestions',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Center(
                  child: CountdownTimer(remainingSeconds: _remainingSeconds),
                ),
                const SizedBox(height: 20),
                Text(
                  'Question $currentQuestionNumber of $totalQuestions',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 20),
                QuestionCard(
                  question: currentQuestion,
                  selectedAnswer: _selectedAnswer,
                  isAnswerLocked: _isAnswerLocked,
                  onOptionSelected: _handleAnswerSelected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _hasFinished) {
        return;
      }

      if (_remainingSeconds <= 1) {
        setState(() => _remainingSeconds = 0);
        _finishTest();
        return;
      }

      setState(() => _remainingSeconds--);
    });
  }

  void _handleAnswerSelected(String answer) {
    if (_isAnswerLocked || _hasFinished) {
      return;
    }

    final currentQuestion = widget.test.questions[_currentQuestionIndex];
    final isCorrect = answer == currentQuestion.correctAnswer;

    setState(() {
      _selectedAnswer = answer;
      _isAnswerLocked = true;

      if (isCorrect) {
        _correctAnswers++;
      } else {
        _incorrectAnswers++;
      }
    });

    Future<void>.delayed(
      isCorrect ? _correctAnswerDelay : _incorrectAnswerDelay,
      _goToNextQuestion,
    );
  }

  void _goToNextQuestion() {
    if (!mounted || _hasFinished) {
      return;
    }

    final hasNextQuestion =
        _currentQuestionIndex < widget.test.questions.length - 1;

    if (!hasNextQuestion) {
      _finishTest();
      return;
    }

    setState(() {
      _currentQuestionIndex++;
      _selectedAnswer = null;
      _isAnswerLocked = false;
    });
  }

  void _finishTest() {
    if (_hasFinished || !mounted) {
      return;
    }

    _hasFinished = true;
    _timer?.cancel();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => ResultScreen(
          test: widget.test,
          correctAnswers: _correctAnswers,
          incorrectAnswers: _incorrectAnswers,
          remainingSeconds: _remainingSeconds,
        ),
      ),
    );
  }
}
