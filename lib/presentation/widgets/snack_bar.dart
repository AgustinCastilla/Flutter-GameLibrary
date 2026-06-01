
import 'package:flutter/material.dart';

void showSnackBar(BuildContext context, String text, int millis)
{
  ScaffoldMessenger.of(context).clearSnackBars();
  final SnackBar snackBar = SnackBar(
    content: Text(text),
    persist: false,
    duration: Duration(milliseconds: millis),
    action: SnackBarAction(
      label: 'Esconder',
      onPressed: () {
      },
    ),
  );
  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}