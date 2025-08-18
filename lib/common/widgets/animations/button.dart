import 'package:flutter/material.dart';

class AnimatedExploreButton extends StatefulWidget {
  final VoidCallback onTap;

  const AnimatedExploreButton({
    super.key,
    required this.onTap,
  });

  @override
  State<AnimatedExploreButton> createState() => _AnimatedExploreButtonState();
}

class _AnimatedExploreButtonState extends State<AnimatedExploreButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          constraints: const BoxConstraints(maxWidth: 200),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF7042F8), Colors.purple],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Center(
            child: Text(
              'Explore Now',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
