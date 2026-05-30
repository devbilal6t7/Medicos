import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../data/models/question_model.dart';
import 'option_tile.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({
    super.key,
    required this.question,
    required this.selectedAnswer,
    required this.isAnswerLocked,
    required this.onOptionSelected,
  });

  final QuestionModel question;
  final String? selectedAnswer;
  final bool isAnswerLocked;
  final ValueChanged<String> onOptionSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: colorScheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 28,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question.question,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: colorScheme.onSurface,
                  height: 1.25,
                ),
          ),
          const SizedBox(height: 24),
          ...question.options.entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: OptionTile(
                optionKey: entry.key,
                optionText: entry.value,
                state: _stateForOption(entry.key),
                onTap: isAnswerLocked
                    ? null
                    : () => onOptionSelected(entry.key),
              ),
            ),
          ),
        ],
      ),
    )
        .animate(key: ValueKey(question.id))
        .fadeIn(duration: 280.ms, curve: Curves.easeOut)
        .slideY(begin: 0.04, end: 0, duration: 280.ms, curve: Curves.easeOut);
  }

  OptionAnswerState _stateForOption(String optionKey) {
    if (selectedAnswer == null) {
      return OptionAnswerState.normal;
    }

    final isCorrectOption = optionKey == question.correctAnswer;
    final isSelectedOption = optionKey == selectedAnswer;

    if (isSelectedOption && isCorrectOption) {
      return OptionAnswerState.selectedCorrect;
    }

    if (isSelectedOption) {
      return OptionAnswerState.selectedIncorrect;
    }

    if (isCorrectOption) {
      return OptionAnswerState.correct;
    }

    return OptionAnswerState.remaining;
  }
}
