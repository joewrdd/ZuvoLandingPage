import 'package:flutter/material.dart';

/// Simple sidebar placeholder for template compatibility
/// Can be customized per app or removed if not needed
class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      color: Colors.grey[100],
      child: const Center(
        child: Text(
          'Sidebar\n(Optional)',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
