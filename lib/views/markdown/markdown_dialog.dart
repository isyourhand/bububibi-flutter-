import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:google_fonts/google_fonts.dart';
import 'package:markdown_widget/markdown_widget.dart';

class MarkdownDialogContent extends StatefulWidget {
  // Pass the initial language from the parent widget.
  final String initialLanguage;
  final String filename;

  const MarkdownDialogContent({
    super.key,
    required this.initialLanguage,
    required this.filename,
  });

  @override
  State<MarkdownDialogContent> createState() => _MarkdownDialogContentState();
}

class _MarkdownDialogContentState extends State<MarkdownDialogContent> {
  // ✨ REFACTOR: State is now fully encapsulated in this widget.
  late String _currentLanguage;
  late String _currentFilename;
  late Future<String> _contentFuture;
  final ScrollController _scrollController =
      ScrollController(); // ✨ FIX: Create controller here.

  @override
  void initState() {
    super.initState();
    _currentLanguage = widget.initialLanguage;
    _currentFilename = widget.filename;
    _contentFuture = _loadContent(_currentLanguage);
  }

  @override
  void dispose() {
    _scrollController.dispose(); // ✨ FIX: Dispose the controller.
    super.dispose();
  }

  Future<String> _loadContent(String lang) {
    // This logic is now in one place.
    final path = lang == 'zh'
        ? 'assets/texts/${_currentFilename}_cn.txt'
        : 'assets/texts/${_currentFilename}_en.txt';
    return rootBundle.loadString(path);
  }

  void _switchLanguage(String lang) {
    if (_currentLanguage == lang) return; // Avoid unnecessary rebuilds.
    setState(() {
      _currentLanguage = lang;
      _contentFuture = _loadContent(lang);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✨ FIX: Make scaffold background transparent, the GestureDetector will handle color.
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        // ✨ ADD: This detects taps on the background.
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          // ✨ ADD: Move the background color here.
          color: Colors.black.withOpacity(0.3),
          child: Center(
            child: FutureBuilder<String>(
              future: _contentFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError || !snapshot.hasData) {
                  return _buildErrorWidget(snapshot.error.toString());
                }

                // ✨ ADD: Wrap the content in a GestureDetector to prevent dismissal when tapped.
                return GestureDetector(
                  onTap: () {}, // Swallow the tap.
                  child: _buildMarkdownContainer(snapshot.data!),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMarkdownContainer(String content) {
    // ✨ WRAP with a Stack to layer the close button on top.
    return Stack(
      clipBehavior: Clip.none, // Allow button to slightly overlap if needed.
      children: [
        // This is your original content container.
        LayoutBuilder(
          builder: (context, constraints) {
            final maxW = constraints.maxWidth * 0.9;
            final maxH = constraints.maxHeight * 0.85;

            return Container(
              constraints: BoxConstraints(
                maxWidth: maxW,
                maxHeight: maxH,
                minWidth: 300,
              ),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 16,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: Scrollbar(
                thumbVisibility: true,
                controller: _scrollController,
                child: SingleChildScrollView(
                  controller: _scrollController,
                  physics: const BouncingScrollPhysics(),
                  child: MarkdownWidget(
                    data: content,
                    config: _buildMarkdownConfig(Theme.of(context)),
                    shrinkWrap: true,
                  ),
                ),
              ),
            );
          },
        ),

        // ✨ ADD the close button here.
        Positioned(
          top: -2, // Adjust position for best aesthetics
          right: -2, // Adjust position for best aesthetics
          child: Material(
            color: Colors.transparent, // Use Material for ink splash effect.
            child: IconButton(
              splashRadius: 20,
              icon: const Icon(Icons.close, color: Colors.black54),
              tooltip: 'Close',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
      ],
    );
  }

  PopupMenuItem<String> _buildMenuItem(String value, String label) {
    final bool isSelected = _currentLanguage == value;
    final color = isSelected ? Colors.blue : Colors.black;
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(
            value == 'en' ? Icons.language : Icons.translate,
            color: isSelected ? Colors.blue : Colors.grey,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // Helper for displaying errors consistently.
  Widget _buildErrorWidget(String error) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Failed to load content: $error',
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.error,
        ),
      ),
    );
  }

  /// Calculates a responsive font size based on the screen width.
  double _getResponsiveFontSize(
    double screenWidth, {
    required double baseSize,
  }) {
    // Define a reference width for scaling. A common phone width like 400 is a good choice.
    const double referenceWidth = 400.0;

    // Calculate the scale factor.
    final double scaleFactor = screenWidth / referenceWidth;

    // Calculate the responsive size.
    final double responsiveSize = baseSize * scaleFactor;

    // Clamp the font size to a reasonable range to avoid it being too small or too large.
    // Here, we're allowing it to be 85% of the base size at minimum and 150% at maximum.
    return responsiveSize.clamp(baseSize * 0.85, baseSize * 1.5);
  }

  // ✨ REFACTOR: This config builder is now a private method within the state.
  // ... inside the _MarkdownDialogContentState class ...

  // ✅ FIX: Use the full, original configuration to restore all styles.
  MarkdownConfig _buildMarkdownConfig(ThemeData theme) {
    // ✨ ADD: Get the screen width to make fonts responsive.
    final screenWidth = MediaQuery.of(context).size.width;

    return MarkdownConfig(
      configs: [
        H1Config(
          style: GoogleFonts.merriweather(
            // ✨ MODIFIED: Use the responsive helper.
            fontSize: _getResponsiveFontSize(screenWidth, baseSize: 28.0),
            fontWeight: FontWeight.bold,
          ),
        ),
        H2Config(
          style: GoogleFonts.merriweather(
            // ✨ MODIFIED: Use the responsive helper.
            fontSize: _getResponsiveFontSize(screenWidth, baseSize: 22.0),
            fontWeight: FontWeight.bold,
          ),
        ),
        PConfig(
          textStyle: GoogleFonts.roboto(
            // ✨ MODIFIED: Use the responsive helper.
            fontSize: _getResponsiveFontSize(screenWidth, baseSize: 16.0),
            height: 1.6,
          ),
        ),
        ListConfig(marginBottom: 1.0),
        ImgConfig(
          builder: (context, attributes) {
            // ... (rest of the ImgConfig builder remains the same)
            final src = attributes['src'] ?? '';
            final alt = attributes['alt'] ?? ''; // For the caption
            final widthStr = attributes['width'];
            final width = widthStr != null ? double.tryParse(widthStr) : 570.0;

            final errorWidget = Container(
              width: width,
              height: 150,
              color: theme.colorScheme.errorContainer.withOpacity(0.3),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.broken_image,
                    color: theme.colorScheme.error,
                    size: 40,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      'Failed to load: $src',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                ],
              ),
            );

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Center(
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Image.asset(
                        src,
                        fit: BoxFit.cover,
                        width: width,
                        cacheWidth: width?.toInt() ?? 800,
                        errorBuilder: (context, error, stackTrace) =>
                            errorWidget,
                      ),
                    ),
                  ),
                ),
                if (alt.isNotEmpty)
                  Text(
                    alt,
                    style: GoogleFonts.openSans(
                      // ✨ MODIFIED: Use the responsive helper for the caption, too.
                      fontSize: _getResponsiveFontSize(
                        screenWidth,
                        baseSize: 12.0,
                      ),
                      fontStyle: FontStyle.italic,
                      color: theme.colorScheme.onSurface.withOpacity(0.8),
                    ),
                    textAlign: TextAlign.center,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
