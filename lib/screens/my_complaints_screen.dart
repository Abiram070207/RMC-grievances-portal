import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/grievance_model.dart';
import '../providers/grievance_provider.dart';
import '../widgets/grievance_card.dart';
import 'grievance_detail_screen.dart';

class MyComplaintsScreen extends StatelessWidget {
  const MyComplaintsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Filter and display only completed grievances for the Archive
    final grievances = context.watch<GrievanceProvider>().grievances
        .where((g) => g.status == GrievanceStatus.completed)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Complaints', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
       // Provide back button implicitly
      ),
      body: grievances.isEmpty
          ? const Center(child: Text('You have not submitted any complaints yet.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: grievances.length,
              itemBuilder: (context, index) {
                final g = grievances[index];
                return GrievanceCard(
                  grievance: g,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GrievanceDetailScreen(grievance: g),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
