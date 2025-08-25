import 'package:flutter/material.dart';
import 'package:meetingmate/utils/color.dart';

Widget buildInfoMessage(String message, bool isDark) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: isDark
            ? [Colors.grey.shade900, Colors.grey.shade800]
            : [ Colors.white,AppColors.darkyellow.withOpacity(0.9)],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: isDark ? Colors.black54 : Colors.grey,
          blurRadius: 8,
          offset: const Offset(2, 4),
        ),
      ],
    ),
    child: Row(
      children: [
        Icon(Icons.info_outline, color: isDark ? AppColors.mor2 : AppColors.black, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            message,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.secondwhite : AppColors.black,
            ),
          ),
        ),
      ],
    ),
  );
}