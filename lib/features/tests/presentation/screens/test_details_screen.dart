import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../data/models/question_model.dart';
import '../../data/repositories/test_repository.dart';
import 'test_screen.dart';

class TestDetailsScreen extends StatelessWidget {
  const TestDetailsScreen({
    super.key,
    required this.subject,
    required this.testAssetPath,
    required this.illustrationPath,
  });

  final String subject;
  final String testAssetPath;
  final String illustrationPath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('$subject Test'),
        centerTitle: true,
      ),
      body: FutureBuilder<TestModel>(
        future: const TestRepository().loadTest(testAssetPath),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return _DetailsErrorState(
              onRetry: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute<void>(
                    builder: (_) => TestDetailsScreen(
                      subject: subject,
                      testAssetPath: testAssetPath,
                      illustrationPath: illustrationPath,
                    ),
                  ),
                );
              },
            );
          }

          return _DetailsContent(
            test: snapshot.data!,
            illustrationPath: illustrationPath,
          );
        },
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  const _DetailsContent({
    required this.test,
    required this.illustrationPath,
  });

  final TestModel test;
  final String illustrationPath;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          children: [
            const SizedBox(height: 8),
            Image.asset(
              illustrationPath,
              height: 190,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => Icon(
                Icons.school_rounded,
                size: 144,
                color: colorScheme.primary,
              ),
            ).animate().fadeIn(duration: 450.ms).scale(
                  begin: const Offset(0.96, 0.96),
                  end: const Offset(1, 1),
                  curve: Curves.easeOut,
                ),
            const SizedBox(height: 26),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: colorScheme.outlineVariant),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${test.subject} MDCAT Test',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: colorScheme.onSurface,
                        ),
                  ),
                  const SizedBox(height: 18),
                  _DetailRow(
                    icon: Icons.quiz_outlined,
                    label: 'Number of MCQs',
                    value: '${test.totalQuestions}',
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(
                    icon: Icons.timer_outlined,
                    label: 'Time Duration',
                    value: '${test.durationMinutes} minutes',
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: () => _startTest(context, test),
                      child: const Text('Start Test'),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 450.ms, delay: 120.ms).slideY(
                  begin: 0.06,
                  end: 0,
                  curve: Curves.easeOut,
                ),
          ],
        ),
      ),
    );
  }

  void _startTest(BuildContext context, TestModel test) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TestScreen(test: test),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, color: colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}

class _DetailsErrorState extends StatelessWidget {
  const _DetailsErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 52),
            const SizedBox(height: 12),
            const Text('Unable to load this test.'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: onRetry,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
