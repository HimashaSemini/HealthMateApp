import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/health_record_model.dart';

class RecordTile extends StatelessWidget {
  final HealthRecord record;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const RecordTile({
    super.key,
    required this.record,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Format date nicely (e.g., Nov 25, 2025)
    final formattedDate = DateFormat.yMMMd().format(DateTime.parse(record.date));

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        leading: const Icon(Icons.calendar_today, color: Colors.teal, size: 32),
        title: Text(
          formattedDate,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Wrap(
          spacing: 16,
          runSpacing: 4,
          children: [
            _buildInfoItem(Icons.directions_walk, Colors.green, '${record.steps} steps'),
            _buildInfoItem(Icons.local_fire_department, Colors.red, '${record.calories} cal'),
            _buildInfoItem(Icons.water_drop, Colors.blue, '${record.water} ml'),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              padding: const EdgeInsets.all(3),
              icon: const Icon(Icons.edit, color: Colors.orange),
              onPressed: onEdit,
              tooltip: 'Edit record',
            ),
            IconButton(
              padding: const EdgeInsets.all(4),
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: onDelete,
              tooltip: 'Delete record',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, Color color, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }
}
