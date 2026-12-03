import 'package:flutter/material.dart';
import '../models/baon_entry.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  // Week 16: State variables holding the dorm student's allowance and logged entries.
  double _dormBudget = 300.0;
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
    double get _totalSpent => _entries
        .where((e) => e.isCompleted)
        .fold(0.0, (sum, item) => sum + item.amount);

    double get _remainingBudget => _dormBudget - _totalSpent;

    double get _mealTotal => _entries
        .where((e) => e.isCompleted && e.category == 'Meal')
        .fold(0.0, (sum, item) => sum + item.amount);

    double get _projectTotal => _entries
        .where((e) => e.isCompleted && e.category == 'Project')
       .fold(0.0, (sum, item) => sum + item.amount);

    double get _commuteTotal => _entries
       .where((e) => e.isCompleted && e.category == 'Commute')
       .fold(0.0, (sum, item) => sum + item.amount);

    double get _otherTotal => _entries
        .where((e) => e.isCompleted && e.category == 'Others')
        .fold(0.0, (sum, item) => sum + item.amount);

  String _categoryRatio(String category) {
  final list = category == 'All'
      ? _entries
      : _entries.where((e) => e.category == category).toList();
  final done = list.where((e) => e.isCompleted).length;
  return '$done/${list.length}';
}

void _handleCategoryAction(String category, String action) {
  setState(() {
    bool matches(BaonEntry e) => category == 'All' || e.category == category;
    if (action == 'check_all') {
      for (var e in _entries.where(matches)) {
        e.isCompleted = true;
      }
    } else if (action == 'uncheck_all') {
      for (var e in _entries.where(matches)) {
        e.isCompleted = false;
      }
    } else if (action == 'delete_all') {
      _entries.removeWhere(matches);
    }
  });
}

  List<BaonEntry> get _filteredEntries {
    if (_selectedFilter == 'All') return _entries;
    return _entries.where((e) => e.category == _selectedFilter).toList();
  }

void _showTopUpDialog() {
  final controller = TextEditingController();
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Set Dorm Allowance'),
      content: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          prefixText: '₱ ',
          hintText: 'Enter new budget amount',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            setState(() => _dormBudget = 0.0);
            Navigator.pop(context);
          },
          child: const Text('Clear', style: TextStyle(color: Colors.red)),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            final amount = double.tryParse(controller.text);
            if (amount != null && amount >= 0) {
              setState(() => _dormBudget = amount);
            }
            Navigator.pop(context);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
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
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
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
                          ? [const Color(0xFFDC3545), const Color(0xFFB02A37)]
                          : [const Color(0xFF059669), const Color(0xFF10B981)],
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
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '₱${_remainingBudget.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.white, size: 28),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          onPressed: _showTopUpDialog,
                        ),
                      ],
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
                            color: isPeligro ? const Color(0xFFFFC107) : const Color.fromARGB(255, 10, 206, 124),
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
                      color: isPeligro ? const Color(0xFFFFC107) : const Color(0xFF038A52),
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
                    label: 'Meals (${_categoryRatio('Meal')})',
                    amount: _mealTotal,
                    icon: Icons.restaurant_menu,
                    color: const Color(0xFFFFA000),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Projects (${_categoryRatio('Project')})',
                    amount: _projectTotal,
                    icon: Icons.folder_special,
                    color: const Color(0xFF3B82F6),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Commute (${_categoryRatio('Commute')})',
                    amount: _commuteTotal,
                    icon: Icons.directions_bus,
                    color: const Color(0xFFF8716C),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SummaryMiniCard(
                    label: 'Others (${_categoryRatio('Others')})',
                    amount: _otherTotal,
                    icon: Icons.shopping_cart,
                    color: const Color(0xFF8B5CF6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Week 16: GestureDetector + AnimatedContainer interactive category filter chips.
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: ['All', 'Meal', 'Project', 'Commute', 'Others'].map((category) {
                        final isSelected = _selectedFilter == category;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedFilter = category),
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
                                '$category (${_categoryRatio(category)})',
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.black87,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Color(0xFF0F172A)),
                  onSelected: (action) => _handleCategoryAction(_selectedFilter, action),
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'check_all', child: Text('Check All')),
                    PopupMenuItem(value: 'uncheck_all', child: Text('Uncheck All')),
                    PopupMenuItem(value: 'delete_all', child: Text('Delete All', style: TextStyle(color: Colors.red))),
                  ],
                ),
              ],
            ),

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
                              color: const Color(0xFF9CA3AF),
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
                            style: TextStyle(color: const Color(0xFF9CA3AF)),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredEntries.length,
                      itemBuilder: (context, index) {
                        final item = _filteredEntries[index];
                        final Color badgeColor = item.category == 'Meal'
                            ? const Color(0xFFFFA000)
                            : item.category == 'Project'
                                ? const Color(0xFF3B82F6)
                                : item.category == 'Commute'
                                    ? const Color(0xFFF8716C)
                                    : const Color(0xFF8B5CF6);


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
                                        : item.category == 'Commute'
                                            ? Icons.directions_transit
                                            : Icons.shopping_bag,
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
