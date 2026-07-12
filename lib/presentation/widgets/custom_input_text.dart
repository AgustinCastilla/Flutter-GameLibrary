
import 'package:flutter/material.dart';

class CustomInputText extends StatefulWidget {
  final String? label;
  final bool canBeHided;
  final int? maxLength;
  final String? hintText;
  final String? errorText;
  final bool? enabled;
  final TextEditingController? controller;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry contentPadding;

  const CustomInputText({
    super.key, 
    this.label,
    this.canBeHided = false,
    this.maxLength,
    this.hintText,
    this.errorText,
    this.enabled,
    this.controller,
    this.padding = const EdgeInsets.all(8.0),
    this.contentPadding = const EdgeInsets.all(10),
  });

  @override
  State<CustomInputText> createState() => _CustomInputTextState();
}

class _CustomInputTextState extends State<CustomInputText> {

  bool hiddenText = true;


  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: widget.padding,
      child: TextField(
        obscureText: widget.canBeHided && hiddenText,
        maxLength: widget.maxLength,
        enabled: widget.enabled,
        controller: widget.controller,
        decoration: InputDecoration(
          suffixIcon: widget.canBeHided ? IconButton(
            onPressed: () { setState( () { hiddenText = !hiddenText; }); },
            icon: hiddenText ? Icon(Icons.visibility_off) : Icon(Icons.visibility)
          ) : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: widget.contentPadding,
          labelText: widget.label,
          hintText: widget.hintText,
          errorText: widget.errorText,
        ),
      ),
    );
  }
}
