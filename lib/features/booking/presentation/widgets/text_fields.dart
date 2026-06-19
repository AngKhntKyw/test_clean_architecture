import 'package:flutter/material.dart';

class TextFields extends StatelessWidget {
  final String hintText;
  const TextFields({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextField(decoration: InputDecoration(labelText: hintText));
  }
}
