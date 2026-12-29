import "../widgets/screen_style.dart";
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("sandis2026")),
      body: ScreenBody(
        children: [
          DisplayPanel(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white,
                  backgroundImage: AssetImage("assets/images/apple.png"),
                ),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 24,
                  runSpacing: 16,
                  children: [
                    for (final entry in const {
                      'Posts': '174',
                      'Followers': '700k',
                      'Following': '700',
                    }.entries)
                      Column(
                        children: [
                          Text(
                            entry.value,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(entry.key, style: const TextStyle(color: mint)),
                        ],
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, child: const Text('Follow')),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              OutlinedButton(onPressed: () {}, child: const Text('Message')),
              OutlinedButton(onPressed: () {}, child: const Text('Email')),
              OutlinedButton(
                onPressed: () {},
                child: const Icon(Icons.keyboard_arrow_down),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
