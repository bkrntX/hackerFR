import "../widgets/screen_style.dart";
import 'package:flutter/material.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Card')),
      body: ScreenBody(
        children: [
          DisplayPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.layers_outlined, color: mint, size: 42),
                const SizedBox(height: 32),
                Text(
                  'Hello, world',
                  style: titleStyle.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Simple and easy to use',
                  style: TextStyle(color: mint, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
