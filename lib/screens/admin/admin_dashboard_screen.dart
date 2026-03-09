import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/grievance_provider.dart';
import '../../widgets/status_badge.dart';
import '../../utils/app_colors.dart';
import 'admin_grievance_detail_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GrievanceProvider>().fetchGrievances();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GrievanceProvider>();

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'All Grievances Overview',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : Card(
                    color: AppColors.card,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: SingleChildScrollView(
                          child: DataTable(
                            headingTextStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                            dataRowMinHeight: 60,
                            dataRowMaxHeight: 60,
                            columns: const [
                              DataColumn(label: Text('ID')),
                              DataColumn(label: Text('Title')),
                              DataColumn(label: Text('Department')),
                              DataColumn(label: Text('Status')),
                              DataColumn(label: Text('Date Submitted')),
                              DataColumn(label: Text('Action')),
                            ],
                            rows: provider.grievances.map((g) {
                              return DataRow(
                                cells: [
                                  DataCell(Text(g.id.substring(0, 3))),
                                  DataCell(
                                    SizedBox(
                                      width: 200,
                                      child: Text(
                                        g.title,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  DataCell(Text(g.department)),
                                  DataCell(StatusBadge(status: g.status)),
                                  DataCell(Text(DateFormat('dd MMM yyyy').format(g.createdAt))),
                                  DataCell(
                                    TextButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) => AdminGrievanceDetailScreen(grievance: g),
                                          ),
                                        );
                                      },
                                      child: const Text('View Details'),
                                    ),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
