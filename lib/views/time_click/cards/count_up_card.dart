import 'package:bibibubu/views/time_click/info_row.dart';
import 'package:bibibubu/views/time_click/models/count_up_model.dart';
import 'package:bibibubu/views/time_click/time_controls.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../controllers/time_calulate.dart';
import 'package:google_fonts/google_fonts.dart';

// A beautifully designed card for the Count-Up timer.
class CountUpCard extends StatelessWidget {
  final CountUpModel model;

  const CountUpCard({super.key, required this.model});

  String _formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return 'N/A';
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: model,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.all(8.0),
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1E1E),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.grey[800]!),
          ),
          child: Column(
            children: [
              const Text(
                'Stopwatch',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                formatDuration(model.currentDuration),
                style: GoogleFonts.robotoMono(
                  fontSize: 48,
                  fontWeight: FontWeight.w500,
                  color: Colors.tealAccent,
                ),
              ),
              const SizedBox(height: 24),
              TimerControls(
                isRunning: model.isRunning,
                onStart: model.startTimer,
                onStop: model.stopTimer,
              ),
              const SizedBox(height: 24),
              _buildTimeDetails(context),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTimeDetails(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: Colors.grey),
        const SizedBox(height: 12),
        InfoRow(label: 'Started:', value: _formatDateTime(model.startTime)),
        const SizedBox(height: 8),
        InfoRow(label: 'Ended:', value: _formatDateTime(model.endTime)),
        const SizedBox(height: 8),
        InfoRow(label: 'Total:', value: model.totalDuration),
      ],
    );
  }
}
