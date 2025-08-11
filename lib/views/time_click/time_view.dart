import 'package:bibibubu/views/time_click/cards/count_down_card.dart';
import 'package:bibibubu/views/time_click/cards/count_up_card.dart';

import 'package:bibibubu/views/time_click/models/count_down_model.dart';
import 'package:bibibubu/views/time_click/models/count_up_model.dart';

import 'package:flutter/material.dart';

// A custom Timer model that uses ChangeNotifier to notify listeners about updates.
// This separates the business logic from the UI.

// The main application widget.

// The main page that holds the timers.
class TimerPage extends StatefulWidget {
  const TimerPage({super.key});

  @override
  State<TimerPage> createState() => _TimerPageState();
}

class _TimerPageState extends State<TimerPage> {
  // FIX: Initialize models directly as final fields to prevent LateInitializationError.
  // This is a robust pattern for state objects tied to the State's lifecycle.
  final CountUpModel _countUpModel = CountUpModel();
  final CountDownModel _countDownModel = CountDownModel(
    initialDuration: const Duration(minutes: 5),
  );

  @override
  void initState() {
    super.initState();
    // Models are already initialized at declaration.
  }

  @override
  void dispose() {
    _countUpModel.dispose();
    _countDownModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder to create a responsive layout.
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          return SafeArea(
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: CountUpCard(model: _countUpModel)),
                      Expanded(child: CountDownCard(model: _countDownModel)),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16.0),
                    children: [
                      CountUpCard(model: _countUpModel),
                      const SizedBox(height: 24),
                      CountDownCard(model: _countDownModel),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
