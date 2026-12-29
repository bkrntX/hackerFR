import "../widgets/screen_style.dart";
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBody(
        children: [
          const SizedBox(height: 10),
          const Row(
            children: [
              Icon(Icons.calculate_outlined, color: ocean, size: 32),
              SizedBox(width: 10),
              Expanded(child: Text('Calculator', style: titleStyle)),
            ],
          ),
          const SizedBox(height: 22),
          DisplayPanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'RESULT',
                  style: TextStyle(
                    color: mint,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 18),
                Semantics(
                  liveRegion: true,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    child: Text(
                      result.isEmpty ? '—' : result,
                      key: ValueKey(result),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        letterSpacing: -1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Add two whole numbers',
            style: TextStyle(
              color: ink,
              fontWeight: FontWeight.w700,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: num1,
            key: const Key("num1"),
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'First number',
              hintText: 'e.g. 10',
              prefixIcon: Icon(Icons.looks_one_outlined),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(child: Divider(color: line)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Icon(Icons.add, color: ocean, size: 20),
                ),
                Expanded(child: Divider(color: line)),
              ],
            ),
          ),
          TextFormField(
            controller: num2,
            key: const Key("num2"),
            keyboardType: const TextInputType.numberWithOptions(signed: true),
            decoration: const InputDecoration(
              labelText: 'Second number',
              hintText: 'e.g. 20',
              prefixIcon: Icon(Icons.looks_two_outlined),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            key: Key("btnAdd"),
            onPressed: () {
              int sum = int.parse(num1.text) + int.parse(num2.text);
              setState(() {
                result = "sum is $sum";
              });
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
}
