import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ✨ ADD: Responsive font size helper function.
// This can be a top-level function in the file since the widgets are stateless.
double _getResponsiveFontSize(double screenWidth, {required double baseSize}) {
  const double referenceWidth = 400.0; // A common mobile width
  // We use a wider reference for the bottom bar since it exists on desktop too.
  const double desktopReferenceWidth = 1200.0;

  // Use a different reference width for desktop for more subtle scaling.
  final refWidth = screenWidth < 1000 ? referenceWidth : desktopReferenceWidth;

  final scaleFactor = screenWidth / refWidth;

  // Clamp the font size to prevent it from getting too small or large.
  return (baseSize * scaleFactor).clamp(baseSize * 0.85, baseSize * 1.5);
}

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 1000;

    return Container(
      margin: const EdgeInsets.only(top: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(isMobile ? 24 : 100),
      ),
      child: isMobile
          ? Column(
              children: [
                const _AvatarAndText(),
                const SizedBox(height: 4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  // ✨ MODIFIED: Pass screen width to the button builder.
                  children: _buildButtons(width, isMobile: true),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const _AvatarAndText(),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  alignment: WrapAlignment.end,
                  // ✨ MODIFIED: Pass screen width to the button builder.
                  children: _buildButtons(width),
                ),
              ],
            ),
    );
  }

  // ✨ MODIFIED: Accept screen width to calculate responsive styles.
  List<Widget> _buildButtons(double screenWidth, {bool isMobile = false}) {
    // ✨ ADD: Create a responsive text style for buttons.
    final responsiveTextStyle = TextStyle(
      fontSize: _getResponsiveFontSize(screenWidth, baseSize: 11),
    );

    // ✨ MODIFIED: Apply the responsive text style to the button theme.
    final buttonStyle = TextButton.styleFrom(
      foregroundColor: Colors.white,
      textStyle: responsiveTextStyle, // Apply style here
    );
    final labels = ['Services', 'Case studies', 'About me', 'Contact us'];

    final buttons = labels.map((label) {
      return TextButton(
        onPressed: () {},
        style: buttonStyle,
        child: Text(label),
      );
    }).toList();

    final talkButton = ElevatedButton(
      onPressed: () {},
      // ✨ MODIFIED: Apply the responsive text style to this button as well.
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        textStyle: responsiveTextStyle, // Apply style here
      ),
      child: const Text('Talk with me'),
    );

    if (isMobile) {
      return [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: buttons,
        ),
        const SizedBox(height: 8),
        SizedBox(width: double.infinity, child: talkButton),
      ];
    }

    return [...buttons, talkButton];
  }
}

class _AvatarAndText extends StatelessWidget {
  const _AvatarAndText();

  @override
  Widget build(BuildContext context) {
    // ✨ ADD: Get screen width here as well.
    final screenWidth = MediaQuery.of(context).size.width;

    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage('assets/images/catai.jpg'),
        ),
        const SizedBox(width: 16),
        RichText(
          textAlign: TextAlign.start,
          text: TextSpan(
            children: [
              TextSpan(
                text: 'I’m Cyber Kitty Head\n',
                style: GoogleFonts.orbitron(
                  textStyle: TextStyle(
                    color: Colors.white,
                    // ✨ MODIFIED: Use responsive font size.
                    fontSize: _getResponsiveFontSize(screenWidth, baseSize: 20),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              TextSpan(
                text: 'Digital Product Designer',
                style: GoogleFonts.openSans(
                  textStyle: TextStyle(
                    color: Colors.white70,
                    // ✨ MODIFIED: Use responsive font size.
                    fontSize: _getResponsiveFontSize(screenWidth, baseSize: 13),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
