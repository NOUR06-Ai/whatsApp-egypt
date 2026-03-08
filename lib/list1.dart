import 'package:flutter/material.dart';

class CustCont extends StatelessWidget {
  final String text;
  final Color color;
  CustCont({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color,
      ),
      child: Text(text),
    );
  }
}
