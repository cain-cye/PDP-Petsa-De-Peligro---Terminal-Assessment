import 'package:flutter/material.dart';
import '../models/baon_entry.dart';

class EntryDetailScreen extends StatelessWidget {
  const EntryDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Week 15: Receiving Route Arguments passed from HomeDashboardScreen.
    final entry = ModalRoute.of(context)!.settings.arguments as BaonEntry;

    return Scaffold(
      appBar: AppBar(title: const Text('Entry Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      entry.category == 'Meal'
                          ? Icons.local_dining
                          : entry.category == 'Project'
                              ? Icons.folder_special
                              : entry.category == 'Commute'
                                ? Icons.directions_bus
                                : Icons.shopping_cart,
                      size: 56,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      entry.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Chip(label: Text(entry.category)),
                    const Divider(height: 32),
                    Text(
                      '₱${entry.amount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      entry.isCompleted ? 'Status: Paid / Done' : 'Status: Planned',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            // Week 15: Pops back to HomeDashboardScreen with 'delete' signal.
            OutlinedButton.icon(
              onPressed: () => Navigator.pop(context, 'delete'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete Entry'),
            ),
          ],
        ),
      ),
    );
  }
}

