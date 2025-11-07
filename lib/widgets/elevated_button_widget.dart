import 'package:flutter/material.dart';

import '../utils/colors/colors.dart';

class ElevatedButtonWidget extends StatefulWidget {
  final String? text;
  final Function()? onPressed;

  const ElevatedButtonWidget({
    super.key,
    this.text,
    this.onPressed,
  });

  @override
  State<ElevatedButtonWidget> createState() => _ElevatedButtonWidgetState();
}

class _ElevatedButtonWidgetState extends State<ElevatedButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: UtilsColors.orange,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      onPressed: widget.onPressed,
      child: Text(
        widget.text!,
        style: const TextStyle(
            fontWeight: FontWeight.w700, color: Colors.black, fontSize: 16),
      ),
    );
  }
}
