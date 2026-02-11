import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CalcButton extends StatelessWidget {
  final String text;
  final Color color;
  final VoidCallback onTap;

  const CalcButton({super.key, required this.text, required this.onTap, this.color = Colors.blueGrey});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            onTap();
          },
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.black26, offset: Offset(2,2), blurRadius:4)],
            ),
            child: Center(
              child: Text(
                text,
                style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
