import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final double? borderRadius;
  final TextStyle? style;

  const SubmitButton({
    Key? key,
    required this.onPressed,
    required this.text,
    this.borderRadius,
    this.style,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
          ),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: style ?? Theme.of(context).primaryTextTheme.button,
      ),
    );
  }
}
