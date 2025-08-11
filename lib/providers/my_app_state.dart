import 'package:flutter/material.dart';

class MyAppState extends ChangeNotifier {
  var form_value = '';

  void changeFormValue(value) {
    form_value = value;
    notifyListeners();
  }
}
