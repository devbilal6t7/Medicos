import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';
import '../../features/notes/presentation/screens/pdf_viewer_screen.dart';
import '../../features/notes/presentation/widgets/subject_note_card.dart';
import '../../features/tests/presentation/screens/test_details_screen.dart';
import '../../widgets/subject_test_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<_NoteSubject> _noteSubjects = [
    _NoteSubject('Physics', AppAssets.physicsIcon, AppAssets.physics),
    _NoteSubject('Biology', AppAssets.biologyIcon, AppAssets.biology),
    _NoteSubject('Chemistry', AppAssets.chemistryIcon, AppAssets.chemistry),
    _NoteSubject('English', AppAssets.englishIcon, AppAssets.english),
  ];

  static const List<_SubjectItem> _testSubjects = [
    _SubjectItem('Physics', AppAssets.testPhysicsIcon, AppAssets.physicsTest),
    _SubjectItem('Biology', AppAssets.testBiologyIcon, AppAssets.biologyTest),
    _SubjectItem(
      'Chemistry',
      AppAssets.testChemistryIcon,
      AppAssets.chemistryTest,
    ),
    _SubjectItem('English', AppAssets.testEnglishIcon, AppAssets.englishTest),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _HeaderCard(),
            const SizedBox(height: 20),
            Text(
              'Notes for you',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF172033),
                  ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 134,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _noteSubjects.length,
                itemBuilder: (context, index) {
                  final subject = _noteSubjects[index];

                  return Padding(
                    padding: EdgeInsets.only(
                      right: index == _noteSubjects.length - 1 ? 0 : 5,
                    ),
                    child: SubjectNoteCard(
                      title: subject.title,
                      imagePath: subject.imagePath,
                      onTap: () => _openPdfViewer(context, subject),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Test Categories',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF172033),
                  ),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              itemCount: _testSubjects.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: MediaQuery.sizeOf(context).width > 560 ? 3 : 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.98,
              ),
              itemBuilder: (context, index) {
                final subject = _testSubjects[index];

                return SubjectTestCard(
                  title: subject.title,
                  imagePath: subject.imagePath,
                  onTap: () => _openTestDetails(context, subject),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _openPdfViewer(BuildContext context, _NoteSubject subject) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PdfViewerScreen(
          subjectName: subject.title,
          pdfAssetPath: subject.pdfAssetPath,
        ),
      ),
    );
  }

  void _openTestDetails(BuildContext context, _SubjectItem subject) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TestDetailsScreen(
          subject: subject.title,
          testAssetPath: subject.testAssetPath,
          illustrationPath: subject.imagePath,
        ),
      ),
    );
  }
}

class _NoteSubject {
  const _NoteSubject(this.title, this.imagePath, this.pdfAssetPath);

  final String title;
  final String imagePath;
  final String pdfAssetPath;
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2B8CFF),
            Color(0xFF1267E8),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1267E8).withValues(alpha: 0.24),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          const _Avatar(),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.86),
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  "Let's start Preparation now!",
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.12,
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

class _Avatar extends StatelessWidget {
  const _Avatar();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82,
      height: 82,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.24),
      ),
      child: ClipOval(
        child: Image.asset(
          AppAssets.avatar,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => const ColoredBox(
            color: Colors.white,
            child: Icon(
              Icons.person,
              color: Color(0xFF2479FF),
              size: 44,
            ),
          ),
        ),
      ),
    );
  }
}

class _SubjectItem {
  const _SubjectItem(this.title, this.imagePath, this.testAssetPath);

  final String title;
  final String imagePath;
  final String testAssetPath;
}
