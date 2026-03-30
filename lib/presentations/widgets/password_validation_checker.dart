import 'package:flutter/material.dart';

class PasswordValidationChecker extends StatelessWidget {
  const PasswordValidationChecker({
    super.key,
    this.isValid = false,
    required this.validationText,
  });

  final bool isValid;
  final String validationText;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.check_circle,
          color: isValid ? Colors.green : Color.fromARGB(255, 174, 184, 193),
          size: 23.0,
        ),
        const SizedBox(width: 8.0),
        Expanded(
          child: Text(
            validationText,
            style: TextStyle(color: isValid ? Colors.black : Color(0XFF6c757d)),
          ),
        ),
      ],
    );
  }
}
