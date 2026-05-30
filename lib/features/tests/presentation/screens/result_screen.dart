import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../../data/models/question_model.dart';
import 'test_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.test,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.remainingSeconds,
  });

  final TestModel test;
  final int correctAnswers;
  final int incorrectAnswers;
  final int remainingSeconds;

  @override
  Widget build(BuildContext context) {
    final totalQuestions = test.questions.length;
    final score = correctAnswers;
    final percentage = totalQuestions == 0 ? 0.0 : score / totalQuestions;
    final percentageValue = (percentage * 100).round();
    final remark = _remarkForPercentage(percentageValue);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primary.withValues(alpha: 0.82),
                      colorScheme.primary,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.24),
                      blurRadius: 28,
                      offset: const Offset(0, 16),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      test.subject,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 18),
                    CircularPercentIndicator(
                      radius: 74,
                      lineWidth: 14,
                      percent: percentage.clamp(0, 1),
                      animation: true,
                      animationDuration: 900,
                      circularStrokeCap: CircularStrokeCap.round,
                      backgroundColor: Colors.white.withValues(alpha: 0.22),
                      progressColor: Colors.white,
                      center: Text(
                        '$percentageValue%',
                        style:
                            Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w900,
                                ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      remark,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Your Score: $score / $totalQuestions',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 450.ms).slideY(
                    begin: 0.05,
                    end: 0,
                    curve: Curves.easeOut,
                  ),
              const SizedBox(height: 22),
              _StatsGrid(
                totalQuestions: totalQuestions,
                correctAnswers: correctAnswers,
                incorrectAnswers: incorrectAnswers,
                score: score,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton.icon(
                  onPressed: () => _restartTest(context),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Restart Test'),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton.icon(
                  onPressed: () => _goBackToHome(context),
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Back to Home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _remarkForPercentage(int percentage) {
    if (percentage >= 80) {
      return 'Excellent';
    }

    if (percentage >= 60) {
      return 'Good';
    }

    return 'Needs Improvement';
  }

  void _restartTest(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => TestScreen(test: test),
      ),
    );
  }

  void _goBackToHome(BuildContext context) {
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}

class _StatsGrid extends StatelessWidget {
  const _StatsGrid({
    required this.totalQuestions,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.score,
  });

  final int totalQuestions;
  final int correctAnswers;
  final int incorrectAnswers;
  final int score;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 14,
      crossAxisSpacing: 14,
      childAspectRatio: 1.45,
      children: [
        _StatTile(label: 'Total Questions', value: '$totalQuestions'),
        _StatTile(label: 'Correct Answers', value: '$correctAnswers'),
        _StatTile(label: 'Incorrect Answers', value: '$incorrectAnswers'),
        _StatTile(label: 'Score', value: '$score'),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: colorScheme.primary,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}
