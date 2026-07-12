
import 'package:flutter/material.dart';

class CustomIncDecListTile extends StatefulWidget {
  final Widget? title;
  final VoidCallback? onMinusPressed;
  final VoidCallback? onPlusPressed;

  const CustomIncDecListTile({
    super.key, 
    this.title,
    this.onMinusPressed,
    this.onPlusPressed,
  });

  @override
  State<CustomIncDecListTile> createState() => _CustomIncDecListTile();
}

class _CustomIncDecListTile extends State<CustomIncDecListTile> {

  bool hiddenText = true;


  @override
  Widget build(BuildContext context) {

    return ListTile(
      title: widget.title,
      trailing: Wrap(children: [
        IconButton.outlined(
          icon: const Icon(Icons.remove),
          style: IconButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
          onPressed: widget.onMinusPressed,
        ),
        IconButton.outlined(
          icon: const Icon(Icons.add),
          style: IconButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
          onPressed: widget.onPlusPressed,
        )
      ]),
    );

  }
}
