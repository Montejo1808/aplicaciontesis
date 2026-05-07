class Challenge {
  final int id;
  final String title;
  final String description;
  final String imagePath;
  final String location;
  final int rewardPoints;
  final bool isCompleted;
  final double progress; // 0.0 a 1.0

  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.location,
    required this.rewardPoints,
    required this.isCompleted,
    required this.progress,
  });
}