import 'package:bibibubu/views/home/controllers/show_markdown_dialog.dart';
import 'package:bibibubu/views/home/widgets/bottom_bar.dart';
import 'package:bibibubu/views/home/widgets/experience_tile.dart';
import 'package:bibibubu/views/home/widgets/project_preview.dart';
import 'package:bibibubu/views/home/widgets/section_tile.dart';
import 'package:bibibubu/views/home/widgets/skills_dashboard.dart';
import 'package:bibibubu/views/markdown/markdown_dialog.dart';

import 'package:flutter/material.dart';
import 'text/translation_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String _language = 'zh'; // Default language

  PopupMenuItem<String> _buildMenuItem(
    String value,
    String label,
    String currentLang,
  ) {
    final bool selected = value == currentLang;
    // Using a smaller, fixed size for icons in a menu is generally okay for consistency.
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(
            value == 'en' ? Icons.language : Icons.translate,
            size: 20,
            color: selected ? Colors.blueAccent : Colors.grey,
          ),
          const SizedBox(width: 10), // A small, fixed gap is fine here.
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                color: selected ? Colors.black : Colors.grey[800],
              ),
            ),
          ),
          if (selected)
            const Icon(Icons.check, size: 16, color: Colors.blueAccent),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsive calculations
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 700;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            // Responsive: Padding is now a percentage of screen width and height
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? screenWidth * 0.04 : screenWidth * 0.03,
              vertical: screenHeight * 0.03,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                isMobile
                    ? _buildSingleColumnLayout(context)
                    : Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: 1,
                            child: _buildProfileSection(context),
                          ),
                          // Responsive: Gap is 4% of screen width
                          SizedBox(width: screenWidth * 0.04),
                          Expanded(
                            flex: 2,
                            child: _buildMainContentSection(context),
                          ),
                        ],
                      ),
                // Responsive: Vertical space is 3% of screen height
                SizedBox(height: screenHeight * 0.03),
                const Divider(),
                const BottomBar(),
              ],
            ),
          ),
          // Positioned FAB
          Positioned(
            // Responsive: Position is 3% of screen width from the edge
            bottom: screenWidth * 0.03,
            right: screenWidth * 0.03,
            child: Material(
              elevation: 6,
              shape: const CircleBorder(),
              color: Colors.black,
              child: PopupMenuButton<String>(
                icon: Padding(
                  // Responsive: Padding is 1.5% of screen width, ensuring tap area scales
                  padding: EdgeInsets.all(screenWidth * 0.010),
                  child: const Icon(Icons.language, color: Colors.white),
                ),
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  // Responsive: Border radius scales with screen size
                  borderRadius: BorderRadius.circular(screenWidth * 0.02),
                ),
                onSelected: (String newValue) {
                  setState(() {
                    _language = newValue;
                  });
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  _buildMenuItem('en', 'English', _language),
                  _buildMenuItem('zh', '中文', _language),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isMobile = screenWidth < 700;

    // Responsive: Avatar size adapts to the screen
    final double avatarSize = isMobile ? screenWidth * 0.35 : screenWidth * 0.1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            // Responsive: Corner radius scales with avatar size
            borderRadius: BorderRadius.circular(avatarSize * 0.12),
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage('assets/images/catai.jpg'),
            ),
          ),
        ),
        // Responsive: Space is 2% of screen height
        SizedBox(height: screenHeight * 0.02),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Translation.text('profile_name', _language),
              style: GoogleFonts.orbitron(
                textStyle: const TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // Responsive: Space is 1% of screen height
            SizedBox(height: screenHeight * 0.01),
            Text(
              Translation.text('profile_desc2', _language),
              style: const TextStyle(fontStyle: FontStyle.normal, fontSize: 18),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainContentSection(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          Translation.text('main_title', _language),
          style: GoogleFonts.bebasNeue(
            fontSize: 40,
            fontWeight: FontWeight.w500,
            color: Colors.black,
            letterSpacing: 0.3,
            wordSpacing: 0.2,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.1),
                offset: const Offset(1, 1),
                blurRadius: 2,
              ),
            ],
          ),
        ),
        // Responsive: Space is 1.5% of screen height
        SizedBox(height: screenHeight * 0.015),
        Row(
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
              ),
              child: Text(Translation.text('talk_with_me', _language)),
            ),
            // Responsive: Gap is 1.5% of screen width
            SizedBox(width: screenWidth * 0.015),
            OutlinedButton(
              onPressed: () async {
                Uri url = Uri.parse('https://github.com/isyourhand');
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  throw 'Could not launch $url';
                }
              },
              style: ElevatedButton.styleFrom(foregroundColor: Colors.black),
              child: Text(Translation.text('see_my_work', _language)),
            ),
          ],
        ),
        sectionTitle(Translation.text('working_experience', _language)),
        experienceTile(
          Translation.text('work_experience', _language),
          Translation.text('amazon_store_operations', _language),
          'Jun. 2024 - Jun. 2025',
          'amazon',
        ),
        sectionTitle(Translation.text('awards_recognition', _language)),
        experienceTile(
          Translation.text('award_1', _language),
          Translation.text('amazon_store_operations', _language),
          'Apr 2025',
          'medal-1',
        ),
        experienceTile(
          Translation.text('award_2', _language),
          Translation.text('amazon_store_operations', _language),
          'Dec 2024',
          'medal-1',
        ),
        experienceTile(
          Translation.text('CET-4', _language),
          Translation.text('CET-4_desc', _language),
          '2021',
          'certificate',
        ),
        sectionTitle(Translation.text('what_i_do', _language)),
        SkillsDashboard(
          titles: [
            Translation.text('skill_1_label', _language),
            Translation.text('skill_2_label', _language),
            Translation.text('skill_3_label', _language),
          ],
          descriptions: [
            Translation.text('skill_1_desc', _language),
            Translation.text('skill_2_desc', _language),
            Translation.text('skill_3_desc', _language),
          ],
        ),
        sectionTitle(Translation.text('selected_works', _language)),
        ProjectPreview(
          name: Translation.text('amazon_store_operations', _language),
          desc: Translation.text('amazon_summary', _language),
          imgPath: 'amazon-software',
          onTap: () => showMarkdownDialog(
            context: context,
            language: _language,
            filename: 'amazon',
          ),
        ),
        ProjectPreview(
          name: Translation.text('stable_diffusion_usage', _language),
          desc: Translation.text('stable_diffusion_desc', _language),
          imgPath: '1',
          onTap: () => showMarkdownDialog(
            context: context,
            language: _language,
            filename: 'amazon',
          ),
        ),
      ],
    );
  }

  Widget _buildSingleColumnLayout(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProfileSection(context),
        // Responsive: Space is 3% of screen height
        SizedBox(height: screenHeight * 0.03),
        _buildMainContentSection(context),
      ],
    );
  }
}
