import 'package:flutter/material.dart';

class ProceedButton extends StatefulWidget {
  const ProceedButton({super.key});

  @override
  State<ProceedButton> createState() => _ProceedButtonState();
}

class _ProceedButtonState extends State<ProceedButton> {
  bool loading = false;
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() {
          loading = true;
          
        });
      },
      style: TextButton.styleFrom(
        backgroundColor: Colors.blue.shade400,
      ),
      child: Center(
        child: loading
            ? CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
                constraints: BoxConstraints(minWidth: 12, minHeight: 12),
              )
            : Text(
                'Proceed',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
      ),
    );
  }
}
