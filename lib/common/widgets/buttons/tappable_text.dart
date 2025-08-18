import 'package:flutter/material.dart';

class TappableTextButton extends StatefulWidget {
  final String text;
  final double fontSize;
  final VoidCallback onTap;
  final FontWeight fontWeight;
  final Color? textColor;
  final Color? fadedColor;
  const TappableTextButton({
    super.key,
    required this.text,
    this.fontSize = 12,
    required this.onTap,
    this.fontWeight = FontWeight.w700,
    this.textColor,
    this.fadedColor,
  });

  @override
  State<TappableTextButton> createState() => TappableTextButtonState();
}

class TappableTextButtonState extends State<TappableTextButton> {
  bool _isPressed = false;
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: TextStyle(
            color: _isPressed
                ? (widget.fadedColor ?? widget.textColor?.withValues(alpha: 0.7))
                : _isHovered
                    ? (widget.textColor?.withValues(alpha: 0.8) ?? Colors.black.withValues(alpha: 0.8))
                    : (widget.textColor ?? Colors.black),
            fontSize: widget.fontSize,
            fontWeight: widget.fontWeight,
            fontFamily: 'SFProDisplay',
            letterSpacing: -0.5,
          ),
          child: Text(widget.text),
        ),
      ),
    );
  }
}
