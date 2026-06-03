import 'package:flutter/material.dart';

void showCustomAlert(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text("Peringatan"),
      content: Text(message),
      actions: [
        TextButton(
          child: Text("OK"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    ),
  );
}
