import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class TestProgressBar extends StatelessWidget {
  const TestProgressBar({
    super.key,
    required this.currentQuestion,
    required this.totalQuestions,
  });

  final int currentQuestion;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    final percent = totalQuestions == 0 ? 0.0 : currentQuestion / totalQuestions;
    final colorScheme = Theme.of(context).colorScheme;

    return LinearPercentIndicator(
      padding: EdgeInsets.zero,
      lineHeight: 10,
      percent: percent.clamp(0, 1),
      animation: true,
      animateFromLastPercent: true,
      barRadius: const Radius.circular(99),
      backgroundColor: colorScheme.primary.withValues(alpha: 0.12),
      progressColor: colorScheme.primary,
    );
  }
}
