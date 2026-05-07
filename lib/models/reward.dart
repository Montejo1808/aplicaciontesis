class Reward {
  final int id;
  final String title;
  final String description;
  final int pointsRequired;
  final String discount; // "20% off", "1 meal free", etc
  final String restaurant;
  final String imagePath;
  final bool isRedeemed;

  const Reward({
    required this.id,
    required this.title,
    required this.description,
    required this.pointsRequired,
    required this.discount,
    required this.restaurant,
    required this.imagePath,
    required this.isRedeemed,
  });
}