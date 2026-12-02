import 'package:flutter/material.dart';
import '../models/baon_entry.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  // Week 16: State variables holding the dorm student's allowance and logged entries.
  final double _dormBudget = 300.0;
  String _selectedFilter = 'All';

  final List<BaonEntry> _entries = [
    BaonEntry(
      id: '1',
      title: 'Dorm Canteen Tapsilog',
      amount: 75.0,
      category: 'Meal',
      isCompleted: true,
    ),
    BaonEntry(
      id: '2',
      title: 'Thesis Binding & Printing',
      amount: 60.0,
      category: 'Project',
      isCompleted: false,
    ),
    BaonEntry(
      id: '3',
      title: 'Jeepney Fare (Dorm - Campus)',
      amount: 15.0,
      category: 'Commute',
      isCompleted: true,
    ),
  ];

  // Helper getters to compute totals dynamically across Meals, Projects, and Commute.
  double get _totalSpent =>
      _entries.fold(0.0, (sum, item) => sum + item.amount);

  double get _remainingBudget => _dormBudget - _totalSpent;

  double get _mealTotal => _entries
      .where((e) => e.category == 'Meal')
      .fold(0.0, (sum, item) => sum + item.amount);

  double get _projectTotal => _entries
      .where((e) => e.category == 'Project')
      .fold(0.0, (sum, item) => sum + item.amount);

  double get _commuteTotal => _entries
      .where((e) => e.category == 'Commute')
      .fold(0.0, (sum, item) => sum + item.amount);

  List<BaonEntry> get _filteredEntries {
    if (_selectedFilter == 'All') return _entries;
    return _entries.where((e) => e.category == _selectedFilter).toList();
  }

  /// Week 15 & 16: Navigates to '/add-entry' using pushNamed and updates state
  /// when the new BaonEntry object is returned via Navigator.pop().
  Future<void> _navigateToAddEntry() async {
    final newEntry = await Navigator.pushNamed(context, '/add-entry');

    if (newEntry != null && newEntry is BaonEntry) {
      setState(() {
        _entries.insert(0, newEntry);
      });

      if (!mounted) return;
      // Week 17: Graceful feedback alert when adding an item or entering Petsa De Peligro.
      final isOverBudget = _remainingBudget < 0;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isOverBudget
                ? 'PELIGRO ALERT: Over dorm budget by ₱${_remainingBudget.abs().toStringAsFixed(2)}!'
                : 'Added "${newEntry.title}" (₱${newEntry.amount.toStringAsFixed(2)})',
          ),
          backgroundColor: isOverBudget ? Colors.red.shade900 : Colors.green.shade700,
        ),
      );
    }
  }

  /// Week 15: Passes the selected BaonEntry via Route Arguments to '/detail'.
  Future<void> _navigateToDetail(BaonEntry entry) async {
    final result = await Navigator.pushNamed(
      context,
      '/detail',
      arguments: entry,
    );

    if (result == 'delete') {
      setState(() {
        _entries.removeWhere((item) => item.id == entry.id);
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Removed "${entry.title}"')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isPeligro = _remainingBudget <= 50;
    final double spendRatio = (_totalSpent / _dormBudget).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Week 14: Displaying a local asset declared in pubspec.yaml (with fallback icon).
            Image.asset(
              'assets/images/logo.png',
              height: 28,
              width: 28,
              errorBuilder: (_, __, ___) => const Icon(Icons.warning_amber_rounded),
            ),
            const SizedBox(width: 8),
            const Text('PDP: Petsa De Peligro'),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Week 14: Stack + Positioned layers a status badge cleanly over the wallet card.
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isPeligro
                          ? [const Color(0xFF8E0000), const Color(0xFFD32F2F)]
                          : [const Color(0xFF1B5E20), const Color(0xFF388E3C)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Remaining Dorm Allowance',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '₱${_remainingBudget.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Week 16: Simple Animated Widget smoothly animates the budget bar width.
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          height: 10,
                          width: double.infinity,
                          color: Colors.white24,
                          alignment: Alignment.centerLeft,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 400),
                            curve: Curves.easeOut,
                            width: (MediaQuery.of(context).size.width - 72) * spendRatio,
                            color: isPeligro ? Colors.amberAccent : Colors.lightGreenAccent,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Dorm Budget: ₱${_dormBudget.toStringAsFixed(2)} • Spent: ₱${_totalSpent.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                // Week 14: Positioned widget anchors the status pill to the top-right corner.
                Positioned(
                  top: 14,
                  right: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isPeligro ? Colors.amber.shade800 : Colors.teal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPeligro ? 'PELIGRO MODE!' : 'Safe Mode',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Week 13 & 14: 3-way Row split comparing Meals, Projects, and Commute spend.
            Row(
              children: [
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Meals',
                    amount: _mealTotal,
                    icon: Icons.restaurant,
                    color: Colors.orange.shade800,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Projects',
                    amount: _projectTotal,
                    icon: Icons.folder_special,
                    color: Colors.blue.shade800,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Commute',
                    amount: _commuteTotal,
                    icon: Icons.directions_bus,
                    color: Colors.red.shade800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Week 16: GestureDetector + AnimatedContainer interactive category filter chips.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['All', 'Meal', 'Project', 'Commute'].map((category) {
                final isSelected = _selectedFilter == category;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilter = category;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      category,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),

            // Week 17: Handling Empty States gracefully when no entries match or exist.
            Expanded(
              child: _filteredEntries.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/empty_wallet.png',
                            height: 80,
                            errorBuilder: (_, __, ___) => Icon(
                              Icons.savings_outlined,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Walang gastos yet—tipid mode!',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap "+ Log Entry" below to split your dorm budget.',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredEntries.length,
                      itemBuilder: (context, index) {
                        final item = _filteredEntries[index];
                        final Color badgeColor = item.category == 'Meal'
                            ? Colors.orange.shade800
                            : item.category == 'Project'
                                ? Colors.blue.shade800
                                : Colors.red.shade800;

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            onTap: () => _navigateToDetail(item),
                            leading: CircleAvatar(
                              backgroundColor: badgeColor.withOpacity(0.15),
                              child: Icon(
                                item.category == 'Meal'
                                    ? Icons.fastfood
                                    : item.category == 'Project'
                                        ? Icons.menu_book
                                        : Icons.directions_transit,
                                color: badgeColor,
                              ),
                            ),
                            title: Text(
                              item.title,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                decoration: item.isCompleted
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: Text(
                                '${item.category} • ${item.isCompleted ? "Paid/Done" : "Planned"}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '₱${item.amount.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                Checkbox(
                                  value: item.isCompleted,
                                  onChanged: (val) {
                                    setState(() {
                                      item.isCompleted = val ?? false;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddEntry,
        icon: const Icon(Icons.add),
        label: const Text('Log Entry'),
      ),
    );
  }
}

/// Week 13: Reusable StatelessWidget for the three dorm budget split cards.
class _SummaryMiniCard extends StatelessWidget {
  final String label;
  final double amount;
  final IconData icon;
  final Color color;

  const _SummaryMiniCard({
    required this.label,
    required this.amount,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 18),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '₱${amount.toStringAsFixed(2)}',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color),
          ),
        ],
      ),
    );
  }
}
