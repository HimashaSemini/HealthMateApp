import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/health_record_provider.dart';
import '../widgets/record_tile.dart';
import '../../data/health_record_model.dart';

class HealthRecordsListScreen extends StatefulWidget {
  const HealthRecordsListScreen({super.key});

  @override
  State<HealthRecordsListScreen> createState() => _HealthRecordsListScreenState();
}

class _HealthRecordsListScreenState extends State<HealthRecordsListScreen> {
  final _searchCtrl = TextEditingController();
  String _filterDate = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearch() {
    setState(() {
      _filterDate = _searchCtrl.text.trim();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthRecordProvider>(context);

    final List<HealthRecord> display = _filterDate.isEmpty
        ? provider.records
        : provider.searchByDate(_filterDate);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: provider.loadRecords,
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _searchCtrl,
                          decoration: const InputDecoration(
                            hintText: 'Search by date (YYYY-MM-DD)',
                            border: OutlineInputBorder(),
                            prefixIcon: Icon(Icons.search),
                          ),
                          onSubmitted: (_) => _onSearch(),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _onSearch,
                        child: const Text('Search'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () {
                          _searchCtrl.clear();
                          _onSearch();
                        },
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: display.isEmpty
                      ? const Center(child: Text('No records found'))
                      : ListView.separated(
                          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                          itemCount: display.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final record = display[index];
                            return RecordTile(
                              record: record,
                              onDelete: () async {
                                if (record.id != null) {
                                  await provider.deleteRecord(record.id!);
                                } else {
                                  provider.loadRecords();
                                }
                              },
                              onEdit: () {
                                Navigator.pushNamed(context, '/add', arguments: record);
                              },
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }
}
