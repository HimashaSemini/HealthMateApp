import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/health_record_provider.dart';
import '../widgets/summary_card.dart';
import 'detail_progress_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Load records when dashboard opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<HealthRecordProvider>(context, listen: false).loadRecords();
    });
  }

  String _formatNumber(int n) => n.toString();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HealthRecordProvider>(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80), // adjust height
        child: AppBar(
          centerTitle: true, // align title to the start
          backgroundColor: Colors.transparent,
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/background.png'), // your image path
                fit: BoxFit.cover, // cover entire AppBar
              ),
            ),
          ),
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'HealthMate Dashboard',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Color.fromARGB(255, 4, 10, 74),
                ),
              ),
            ],
          ),
        ),
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: provider.loadRecords,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailProgressScreen(
                                    title: 'Steps',
                                    dailyGoal: 10000, // your daily steps goal
                                    consumed: provider.todaySteps,
                                    unit: 'steps',
                                    color: Colors.green,
                                  ),
                                ),
                              );
                            },
                            child: SummaryCard(
                              icon: Icons.directions_walk,
                              title: 'Steps Today',
                              value: _formatNumber(provider.todaySteps),
                              color: Colors.green,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => DetailProgressScreen(
                                    title: 'Calories',
                                    dailyGoal: 2500, // your daily calories goal
                                    consumed: provider.todayCalories,
                                    unit: 'kcal',
                                    color: Colors.red,
                                  ),
                                ),
                              );
                            },
                            child: SummaryCard(
                              icon: Icons.local_fire_department,
                              title: 'Calories Today',
                              value: _formatNumber(provider.todayCalories),
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailProgressScreen(
                              title: 'Water Intake',
                              dailyGoal: 2000, // your daily water goal
                              consumed: provider.todayWater,
                              unit: 'ml',
                              color: Colors.blue,
                            ),
                          ),
                        );
                      },
                      child: SummaryCard(
                        icon: Icons.water_drop,
                        title: 'Water (ml) Today',
                        value: _formatNumber(provider.todayWater),
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Record'),
                      onPressed: () => Navigator.pushNamed(context, '/add'),
                    ),

                    const SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        title: const Text('Latest Records'),
                        subtitle: Text('Total Records: ${provider.records.length}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.list),
                          onPressed: () => Navigator.pushNamed(context, '/records'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Show latest 5 records (or less)
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: provider.records.length > 5 ? 5 : provider.records.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final r = provider.records[index];
                        return ListTile(
                          leading: const Icon(Icons.calendar_today),
                          title: Text(r.date.split('T').first),
                          subtitle: Text(
                              'Steps: ${r.steps} • Calories: ${r.calories} • Water: ${r.water}ml'),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
