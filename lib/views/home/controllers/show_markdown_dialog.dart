// lib/utils/dialog_helpers.dart

import 'package:bibibubu/views/markdown/markdown_dialog.dart';
import 'package:flutter/material.dart';

// The function is now public (no `_`) and accepts all needed data as parameters.
void showMarkdownDialog({
  required BuildContext context,
  required String language, // <-- Pass the language as a parameter
  required String filename,
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'MarkdownPopup',
    barrierColor: Colors.black.withOpacity(0.3),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation1, animation2) {
      // Use the 'language' parameter that was passed in
      return MarkdownDialogContent(
        initialLanguage: language,
        filename: filename,
      );
    },
    transitionBuilder: (context, anim1, anim2, child) {
      final curvedValue = Curves.easeOutBack.transform(anim1.value);
      return Transform.scale(
        scale: curvedValue,
        child: Opacity(opacity: anim1.value, child: child),
      );
    },
  );
}
