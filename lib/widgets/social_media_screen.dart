import 'package:flutter/material.dart';

class SocialMediaCard extends StatelessWidget {
  final String? image;
  final String label;

  const SocialMediaCard({super.key, this.image, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 54,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                image ?? "assets/images/placeholder.jpg",
                height: 24,
                width: 24,
              ),
              const SizedBox(width: 10),
              Text(label),
            ],
          ),
        ),
      ),
    );
  }
}
