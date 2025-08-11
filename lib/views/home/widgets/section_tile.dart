import 'package:flutter/material.dart';

Widget sectionTitle(String text) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 16.0),
  child: Text(
    text,
    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
  ),
);
