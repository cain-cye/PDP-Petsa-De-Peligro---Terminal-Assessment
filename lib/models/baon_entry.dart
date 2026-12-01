/// Data model representing a dormitory student's Meal, Project, or Commute expense.
/// Keeping this in its own file makes passing data via Route Arguments clean and type-safe.
class BaonEntry {
  final String id;
  final String title;
  final double amount;
  final String category; // 'Meal', 'Project', or 'Commute'
  bool isCompleted; // Tracks if a meal is eaten or an expense is paid/done

  BaonEntry({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    this.isCompleted = false,
  });
}

