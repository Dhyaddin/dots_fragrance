import 'fragrance.dart';

class FragranceCollection {
  const FragranceCollection({
    required this.name,
    required this.description,
    required this.image,
    required this.fragrances,
  });

  final String name;
  final String description;
  final String image;
  final List<Fragrance> fragrances;
}
