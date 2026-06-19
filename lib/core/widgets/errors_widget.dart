import 'package:flutter/material.dart';
import 'package:test_clean_architecture/core/theme/app_colors.dart';

class ErrorsWidget extends StatelessWidget {
  final String errorMessage;
  final IconData icon;
  const ErrorsWidget({
    super.key,
    required this.icon,
    required this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 50, color: AppColors.red),
          SizedBox(height: 16),
          Text(errorMessage, style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}
