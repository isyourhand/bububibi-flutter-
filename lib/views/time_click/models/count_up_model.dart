//
// FILE: count_up_model.dart
//

import 'dart:async';
import 'dart:io'; // Required for File and Directory operations
import 'package:path_provider/path_provider.dart'; // Required to find the documents directory

import 'package:bibibubu/views/time_click/models/timer_model.dart';
import '../controllers/time_calulate.dart';

// Model for the Count-Up timer.
class CountUpModel extends TimerModel {
  DateTime? startTime;
  DateTime? endTime;

  String get totalDuration {
    if (startTime != null && endTime != null) {
      return formatDuration(endTime!.difference(startTime!));
    }
    return 'N/A';
  }

  void startTimer() {
    if (isRunning) return;

    startTime = DateTime.now();
    endTime = null;
    resetDuration();
    setRunning(true);

    setTimer(Timer.periodic(const Duration(seconds: 1), _onTick));
    notifyListeners();
  }

  @override
  void _onTick(Timer timer) {
    setCurrentDuration(currentDuration + const Duration(seconds: 1));
  }

  /// MODIFIED: This method is now async to handle file operations.
  @override
  Future<void> stopTimer() async {
    if (!isRunning) return;
    endTime = DateTime.now();

    // NEW: Write the data to a file before stopping.
    await _writeDataToFile();

    // The original logic from the parent class to stop the timer.
    super.stopTimer();
  }

  /// NEW: This method handles all the file writing logic.
  /// NEW: This method handles all the file writing logic.
  Future<void> _writeDataToFile() async {
    // Ensure we have the necessary data.
    if (startTime == null || endTime == null) return;

    // The current time is August 9, 2025.
    // We'll use this for the filename, but the code correctly uses the timer's startTime.
    final DateTime dateForFilename = startTime!;

    try {
      // 1. Format the data string (this part doesn't change).
      final String start =
          "${startTime!.hour.toString().padLeft(2, '0')}:${startTime!.minute.toString().padLeft(2, '0')}";
      final String end =
          "${endTime!.hour.toString().padLeft(2, '0')}:${endTime!.minute.toString().padLeft(2, '0')}";
      final String dataLine = '$start - $end  $totalDuration\n';

      // 2. Get the path to the app's documents directory.
      final directory = await getApplicationDocumentsDirectory();

      // 3. MODIFIED: Define a 'timer' subdirectory path.
      final String dirPath = '${directory.path}/timer';

      // 4. MODIFIED: Create the new YYYYMMDD.txt filename.
      final String year = dateForFilename.year.toString();
      final String month = dateForFilename.month.toString().padLeft(2, '0');
      final String day = (dateForFilename.day).toString().padLeft(
        2,
        '0',
      ); // Simulating for Aug 10
      final String fileName = '$year$month$day.txt'; // e.g., "20250810.txt"

      // 5. MODIFIED: Combine the new path and filename.
      final String filePath = '$dirPath/$fileName';
      print('✅ App data is being saved in: ${filePath}');
      // 6. Ensure the 'timer' directory exists.
      await Directory(dirPath).create(recursive: true);

      // 7. Create a File object and append the data.
      final file = File(filePath);
      await file.writeAsString(dataLine, mode: FileMode.append, flush: true);
    } catch (e) {
      // If something goes wrong, print an error.
      print('Error writing timer data to file: $e');
    }
  }
}
