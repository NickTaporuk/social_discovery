import 'package:flutter/material.dart';

class FFButtonOptions {
  final double width;
  final double height;
  final EdgeInsetsGeometry padding;
  final Color color;
  final TextStyle textStyle;
  final BorderSide borderSide;
  final BorderRadius borderRadius;
  final double elevation;
  final Color? iconColor;
  final EdgeInsetsGeometry iconPadding;

  const FFButtonOptions({
    this.width = double.infinity,
    this.height = 50,
    this.padding = const EdgeInsets.all(0),
    this.color = Colors.blue,
    this.textStyle = const TextStyle(),
    this.borderSide = BorderSide.none,
    this.borderRadius = BorderRadius.zero,
    this.elevation = 0,
    this.iconColor,
    this.iconPadding = EdgeInsets.zero,
  });
}

class FFButtonWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final Widget? icon;
  final FFButtonOptions options;

  const FFButtonWidget({
    super.key,
    required this.onPressed,
    required this.text,
    required this.options,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: options.width,
      height: options.height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: options.color,
          padding: options.padding,
          elevation: options.elevation,
          shape: RoundedRectangleBorder(
            borderRadius: options.borderRadius,
            side: options.borderSide,
          ),
        ),
        onPressed: onPressed,
        child: icon != null
            ? Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon!,
            const SizedBox(width: 8),
            Text(text, style: options.textStyle),
          ],
        )
            : Text(text, style: options.textStyle),
      ),
    );
  }
}
