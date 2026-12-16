import '../models/fragrance.dart';
import 'app_media.dart';

const violetHour = Fragrance(
  name: 'Violet Hour',
  notes: 'Violet, cedar, musk',
  image: AppMedia.violetHour,
  description: 'Soft violet meets dry cedar, with a smooth musk finish.',
  sampleCode: '001',
);
const greenTea = Fragrance(
  name: 'Green Tea',
  notes: 'Tea leaf, fig, moss',
  image: AppMedia.greenTea,
  description: 'Green tea and fig give way to a cool, mossy base.',
  sampleCode: '002',
);
const amberNight = Fragrance(
  name: 'Amber Night',
  notes: 'Amber, vanilla, wood',
  image: AppMedia.amberNight,
  description: 'Warm amber and soft vanilla settle into a woody finish.',
  sampleCode: '003',
);

const fragranceList = [violetHour, greenTea, amberNight];
