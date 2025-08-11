import 'package:bibibubu/views/time_click/models/count_down_model.dart';
import 'package:bibibubu/views/time_click/time_controls.dart';
import 'package:flutter/material.dart';
import '../controllers/time_calulate.dart';
import 'package:google_fonts/google_fonts.dart';

// A visually appealing card for the Count-Down timer.
class CountDownCard extends StatefulWidget {
  final CountDownModel model;

  const CountDownCard({super.key, required this.model});

  @override
  State<CountDownCard> createState() => _CountDownCardState();
}

class _CountDownCardState extends State<CountDownCard> {
  final TextEditingController _minutesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _minutesController.text = widget.model.initialDuration.inMinutes.toString();
  }

  void _setCountDownTime() {
    final minutes = int.tryParse(_minutesController.text);
    if (minutes != null && minutes > 0) {
      widget.model.setInitialDuration(Duration(minutes: minutes));
      FocusScope.of(context).unfocus(); // Dismiss keyboard
    } else {
      // Show a snackbar for invalid input
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid number of minutes.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  void dispose() {
    _minutesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.model,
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
                'Countdown',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: 200,
                height: 200,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: widget.model.progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.grey.shade800,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.tealAccent,
                      ),
                    ),
                    Center(
                      child: Text(
                        formatDuration(widget.model.currentDuration),
                        style: GoogleFonts.robotoMono(
                          fontSize: 36,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (!widget.model.isRunning) _buildSetTimeRow(),
              const SizedBox(height: 16),
              TimerControls(
                isRunning: widget.model.isRunning,
                onStart: widget.model.startTimer,
                onStop: widget.model.stopTimer,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSetTimeRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 100,
          child: TextField(
            controller: _minutesController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
            decoration: InputDecoration(
              labelText: 'Minutes',
              labelStyle: TextStyle(color: Colors.grey[400]),
              filled: true,
              fillColor: Colors.grey[850],
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: _setCountDownTime,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
          child: const Text('Set'),
        ),
      ],
    );
  }
}
