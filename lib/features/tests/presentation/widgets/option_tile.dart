import 'package:flutter/material.dart';

enum OptionAnswerState {
  normal,
  selectedCorrect,
  selectedIncorrect,
  correct,
  remaining,
}

class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.optionKey,
    required this.optionText,
    required this.state,
    required this.onTap,
  });

  final String optionKey;
  final String optionText;
  final OptionAnswerState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = _colorsForState(context, state);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.indicator,
                    border: Border.all(color: colors.indicatorBorder, width: 2),
                  ),
                  child: Text(
                    optionKey,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: colors.indicatorText,
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    optionText,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colors.text,
                          fontWeight: FontWeight.w700,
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

  _OptionColors _colorsForState(
    BuildContext context,
    OptionAnswerState state,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return switch (state) {
      OptionAnswerState.selectedCorrect => const _OptionColors(
          background: Color(0xFF16A76A),
          border: Color(0xFF16A76A),
          text: Colors.white,
          indicator: Colors.white,
          indicatorBorder: Colors.white,
          indicatorText: Color(0xFF16A76A),
        ),
      OptionAnswerState.selectedIncorrect => const _OptionColors(
          background: Color(0xFFFF8A5B),
          border: Color(0xFFFF8A5B),
          text: Colors.white,
          indicator: Colors.white,
          indicatorBorder: Colors.white,
          indicatorText: Color(0xFFFF6A35),
        ),
      OptionAnswerState.correct => const _OptionColors(
          background: Color(0xFF16A76A),
          border: Color(0xFF16A76A),
          text: Colors.white,
          indicator: Colors.white,
          indicatorBorder: Colors.white,
          indicatorText: Color(0xFF16A76A),
        ),
      OptionAnswerState.remaining => _OptionColors(
          background: colorScheme.primary.withValues(alpha: 0.72),
          border: colorScheme.primary.withValues(alpha: 0.72),
          text: Colors.white,
          indicator: Colors.white.withValues(alpha: 0.12),
          indicatorBorder: Colors.white,
          indicatorText: Colors.white,
        ),
      OptionAnswerState.normal => _OptionColors(
          background: colorScheme.primary.withValues(alpha: 0.10),
          border: colorScheme.primary.withValues(alpha: 0.14),
          text: colorScheme.onSurface,
          indicator: Colors.transparent,
          indicatorBorder: colorScheme.primary.withValues(alpha: 0.55),
          indicatorText: colorScheme.primary,
        ),
    };
  }
}

class _OptionColors {
  const _OptionColors({
    required this.background,
    required this.border,
    required this.text,
    required this.indicator,
    required this.indicatorBorder,
    required this.indicatorText,
  });

  final Color background;
  final Color border;
  final Color text;
  final Color indicator;
  final Color indicatorBorder;
  final Color indicatorText;
}
