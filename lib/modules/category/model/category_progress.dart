class CategoryProgress {
  final double percentage;
  final double remaining;
  final bool exceeded;

  CategoryProgress({
    required this.exceeded,
    required this.percentage,
    required this.remaining,
  });

  factory CategoryProgress.fromJson(Map<String, dynamic> json) {
    return CategoryProgress(
      exceeded: json['exceeded'] as bool,
      percentage: (json['percentage'] as num).toDouble(),
      remaining: (json['remaining'] as num).toDouble(),
    );
  }
}
