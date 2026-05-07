class Artwork {
  final int id;
  final String title;
  final String imagePath; // imagen1.jpg, imagen2.jpg, etc
  final String type; // Mural, Graffiti, Stencil, etc
  final String location;
  final bool isCompleted; // Si hiciste el reto (foto tomada)
  final int visits;
  final double rating;

  const Artwork({
    required this.id,
    required this.title,
    required this.imagePath,
    required this.type,
    required this.location,
    required this.isCompleted,
    required this.visits,
    required this.rating,
  });
}