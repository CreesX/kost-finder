class KostRoom {
  final int id;
  final String name;
  final String location;
  final String type; // Putra / Putri / Campur
  final int price; // per bulan
  final double rating;
  final String imageUrl;
  final List<String> facilities;

  const KostRoom({
    required this.id,
    required this.name,
    required this.location,
    required this.type,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.facilities,
  });
}