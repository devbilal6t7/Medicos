import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({
    super.key,
    required this.subjectName,
    required this.pdfAssetPath,
  });

  final String subjectName;
  final String pdfAssetPath;

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  late final PdfViewerController _pdfViewerController;

  bool _isLoading = true;
  String? _errorMessage;
  int _currentPage = 0;
  int _pageCount = 0;
  int _viewerReloadKey = 0;

  @override
  void initState() {
    super.initState();
    _pdfViewerController = PdfViewerController();
  }

  @override
  void dispose() {
    _pdfViewerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(widget.subjectName),
      //   centerTitle: false,
      // ),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF2479FF),
                Color(0xFF4A90FF),
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Material(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => Navigator.pop(context),
                      child: const SizedBox(
                        width: 46,
                        height: 46,
                        child: Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.picture_as_pdf_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.subjectName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _pageCount > 0
                              ? '$_currentPage of $_pageCount pages'
                              : 'Loading notes...',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (_pageCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        '$_currentPage/$_pageCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SfPdfViewer.asset(
            widget.pdfAssetPath,
            key: ValueKey(_viewerReloadKey),
            controller: _pdfViewerController,
            canShowPaginationDialog: true,
            canShowScrollHead: true,
            enableDoubleTapZooming: true,
            pageSpacing: 8,
            onDocumentLoaded: _handleDocumentLoaded,
            onDocumentLoadFailed: _handleDocumentLoadFailed,
            onPageChanged: _handlePageChanged,
          ),
          if (_isLoading) const _LoadingOverlay(),
          if (_errorMessage != null)
            _ErrorState(
              message: _errorMessage!,
              onRetry: _resetViewer,
            ),
        ],
      ),
      bottomNavigationBar: _pageCount > 0 && _errorMessage == null
          ? _PdfPageNavigationBar(
              currentPage: _currentPage,
              pageCount: _pageCount,
              onPreviousPage: _currentPage > 1
                  ? () => _pdfViewerController.previousPage()
                  : null,
              onNextPage: _currentPage < _pageCount
                  ? () => _pdfViewerController.nextPage()
                  : null,
            )
          : null,
    );
  }

  void _handleDocumentLoaded(PdfDocumentLoadedDetails details) {
    setState(() {
      _isLoading = false;
      _errorMessage = null;
      _pageCount = details.document.pages.count;
      _currentPage = _pdfViewerController.pageNumber == 0
          ? 1
          : _pdfViewerController.pageNumber;
    });
  }

  void _handleDocumentLoadFailed(PdfDocumentLoadFailedDetails details) {
    setState(() {
      _isLoading = false;
      _errorMessage = details.description.isEmpty
          ? _PdfViewerStrings.genericError
          : details.description;
    });
  }

  void _handlePageChanged(PdfPageChangedDetails details) {
    setState(() {
      _currentPage = details.newPageNumber;
    });
  }

  void _resetViewer() {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _currentPage = 0;
      _pageCount = 0;
      _viewerReloadKey++;
    });
  }
}

class _LoadingOverlay extends StatelessWidget {
  const _LoadingOverlay();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: Color(0x66FFFFFF),
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.picture_as_pdf_outlined,
                color: Color(0xFF2479FF),
                size: 56,
              ),
              const SizedBox(height: 16),
              Text(
                _PdfViewerStrings.errorTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF172033),
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6F7A8D),
                    ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text(_PdfViewerStrings.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PdfPageNavigationBar extends StatelessWidget {
  const _PdfPageNavigationBar({
    required this.currentPage,
    required this.pageCount,
    required this.onPreviousPage,
    required this.onNextPage,
  });

  final int currentPage;
  final int pageCount;
  final VoidCallback? onPreviousPage;
  final VoidCallback? onNextPage;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            IconButton(
              tooltip: _PdfViewerStrings.previousPage,
              onPressed: onPreviousPage,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(
              child: Text(
                '${_PdfViewerStrings.page} $currentPage '
                '${_PdfViewerStrings.of} $pageCount',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF172033),
                    ),
              ),
            ),
            IconButton(
              tooltip: _PdfViewerStrings.nextPage,
              onPressed: onNextPage,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class _PdfViewerStrings {
  const _PdfViewerStrings._();

  static const String errorTitle = 'Unable to load PDF';
  static const String genericError = 'The selected PDF could not be loaded.';
  static const String retry = 'Retry';
  static const String page = 'Page';
  static const String of = 'of';
  static const String previousPage = 'Previous page';
  static const String nextPage = 'Next page';
}
