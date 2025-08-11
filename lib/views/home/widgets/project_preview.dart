import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class ProjectPreview extends StatefulWidget {
  final String name;
  final String desc;
  final String imgPath;
  final VoidCallback onTap;

  const ProjectPreview({
    super.key,
    required this.name,
    required this.desc,
    required this.imgPath,
    required this.onTap,
  });

  @override
  State<ProjectPreview> createState() => _ProjectPreviewState();
}

class _ProjectPreviewState extends State<ProjectPreview> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    Color backgroundColor = _isHovering ? Colors.grey.shade100 : Colors.white;

    return MouseRegion(
      onEnter: (event) => setState(() => _isHovering = true),
      onExit: (event) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: screenWidth * 0.9,
          constraints: const BoxConstraints(maxWidth: 680),
          child: Card(
            elevation: 4,
            color: backgroundColor, // Use the dynamic background color
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 97 / 60,
                      child: Image.asset(
                        'assets/images/${widget.imgPath}.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    widget.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.desc,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
