import 'package:flutter/material.dart';

class TabItem extends StatelessWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const TabItem({
    super.key,
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight:
                    isActive ? FontWeight.bold : FontWeight.normal,
                color:
                    isActive ? const Color(0xFF8D5B4C) : Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              color: isActive
                  ? const Color(0xFF8D5B4C)
                  : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}