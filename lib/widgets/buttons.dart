import 'package:flutter/material.dart';
import '../config/colors.dart';

Widget buildPrimaryButton(String label, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accent, AppColors.magenta],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white,
        , fontFamily: 'Fredoka'),
      ),
    ),
  );
}
