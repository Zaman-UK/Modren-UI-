import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/colors/colors.dart';


class TextFieldWidget extends StatefulWidget {
  final String? labelText;
  final String? value;
  final int? maxLength;
  final Function(String)? onChanged;
  final String? Function(String?)? validate;
  final List<TextInputFormatter>? inputFormatters;
  final bool? obscureText;
  final bool? readOnly;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  const TextFieldWidget({
    super.key,
    this.labelText,
    this.value,
    this.onChanged,
    this.maxLength,
    this.readOnly,
    this.validate,
    this.inputFormatters,
    this.obscureText,
    this.suffixIcon,
    this.keyboardType,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: const TextStyle(color: Colors.black, fontSize: 16),
      keyboardType: widget.keyboardType,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderSide: (const BorderSide(color: Colors.cyan)),
          borderRadius: BorderRadius.circular(10,),
        ),
        labelStyle: const TextStyle(color: Colors.black, fontSize: 16),
        suffixIcon: widget.suffixIcon,
        labelText: widget.labelText,
        contentPadding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:  BorderSide(
            color: Colors.cyanAccent.shade400,
            width: 1.0,
          ),
        ),
      ),
      cursorColor: Colors.white,
      onChanged: widget.onChanged,
      readOnly: widget.readOnly!,
      validator: widget.validate,
      obscureText: widget.obscureText!,
      inputFormatters: widget.inputFormatters,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: widget.maxLength,
      controller: TextEditingController(text: widget.value),
    );
  }
}
