import '../models/fragrance_collection.dart';
import 'app_media.dart';
import 'fragrance_data.dart';

const collectionList = [
  FragranceCollection(
    name: 'Soft Florals',
    description: 'Violet petals softened by cedar and musk.',
    image: AppMedia.violetHour,
    fragrances: [violetHour],
  ),
  FragranceCollection(
    name: 'Fresh Greens',
    description: 'Tea leaves, fig, and moss for a fresh green scent.',
    image: AppMedia.greenTea,
    fragrances: [greenTea],
  ),
  FragranceCollection(
    name: 'Warm Woods',
    description: 'Amber and vanilla with a warm woody base.',
    image: AppMedia.amberNight,
    fragrances: [amberNight],
  ),
];
