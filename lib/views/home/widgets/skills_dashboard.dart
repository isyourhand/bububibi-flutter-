import 'package:flutter/material.dart';
import 'dart:math'; // Imported for the 'min' function

class SkillsDashboard extends StatelessWidget {
  final List<String> titles;
  final List<String> descriptions;

  const SkillsDashboard({
    super.key,
    required this.titles,
    required this.descriptions,
  });

  @override
  Widget build(BuildContext context) {
    // ✨ Reverted to SizedBox(width: double.infinity) to ensure the Card
    // always fills the full available horizontal space, as requested.
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize:
                MainAxisSize.min, // Ensure column only takes needed space
            children: List<Widget>.generate(titles.length, (index) {
              return _SkillItem(
                title: titles[index],
                description: descriptions[index],
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _SkillItem extends StatelessWidget {
  final String title;
  final String description;

  const _SkillItem({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    // ✨ Makes fonts and spacing responsive to screen width for better readability.
    final screenWidth = MediaQuery.of(context).size.width;

    // Define a base size and a scaling factor. We use 'min' to prevent text
    // from becoming too large on very wide screens (e.g., desktop).
    final responsiveScale = min(screenWidth / 400, 1.2);

    return Padding(
      // ✨ Adaptive bottom padding
      padding: EdgeInsets.only(bottom: 12 * responsiveScale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "- $title",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              // ✨ Adaptive font size
              fontSize: 13 * responsiveScale,
            ),
          ),
          // ✨ Adaptive spacing
          SizedBox(height: 6 * responsiveScale),
          Text(
            description,
            style: TextStyle(
              fontSize: 11 * responsiveScale,
              color: Colors.black,
              height: 1.3, // Improves line spacing for readability
            ),
          ),
        ],
      ),
    );
  }
}
