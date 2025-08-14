
import 'package:flutter/material.dart';

class ChartWidget extends StatelessWidget {
  final String data;
  const ChartWidget({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.show_chart, size: 72),
          const SizedBox(height: 20),
          Text(
            data,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 32),
          ),
          const SizedBox(height: 32),
          const Text('(Chart rendering placeholder)',
              style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
