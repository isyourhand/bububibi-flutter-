import 'package:flutter/material.dart';

Widget experienceTile(
  String role,
  String company,
  String date,
  String imgPath,
) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    // The `MouseRegion` widget that was here has been removed.
    child: Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      elevation: 2,
      child: InkWell(
        hoverColor: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(30),
        onTap:
            () {}, // It's good practice to keep this so the InkWell remains active.
        child: Container(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/images/$imgPath.jpg',
                  width: 40,
                  height: 40,
                  fit: BoxFit.scaleDown,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      role,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(company),
                  ],
                ),
              ),
              Text(date),
            ],
          ),
        ),
      ),
    ),
  );
}
