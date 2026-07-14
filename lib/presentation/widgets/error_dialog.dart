
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void showErrorDialog(BuildContext context, String title, String content) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(title),
      content: Text(content),
      actions: <Widget>[
        OutlinedButton(
            onPressed: () {
              context.pop();
            },
          child: const Text('Aceptar'),
        ),
      ],
    ),
  );
}