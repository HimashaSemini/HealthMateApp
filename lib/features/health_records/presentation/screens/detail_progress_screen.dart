import 'package:flutter/material.dart';

class DetailProgressScreen extends StatelessWidget {
  final String title;       // "Water Intake", "Steps", "Calories"
  final int dailyGoal;      // e.g., 2000 ml / 10000 steps / 2500 cal
  final int consumed;       // current value
  final String unit;        // "ml", "steps", "kcal"
  final Color color;

  const DetailProgressScreen({
    super.key,
    required this.title,
    required this.dailyGoal,
    required this.consumed,
    required this.unit,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final int remaining = dailyGoal - consumed;
    final double progress = consumed / dailyGoal;

    return Scaffold(
      appBar: AppBar(
        title: Text('$title Details'),
        backgroundColor: color,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Daily Goal: $dailyGoal $unit', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text('Achieved: $consumed $unit', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              'Remaining: ${remaining > 0 ? remaining : 0} $unit',
              style: TextStyle(fontSize: 20, color: color),
            ),
            const SizedBox(height: 30),
            LinearProgressIndicator(
              value: progress > 1 ? 1 : progress,
              minHeight: 20,
              backgroundColor: Colors.grey[300],
              color: color,
            ),
          ],
        ),
      ),
    );
  }
}
