// lib/data/trips.dart
class TravelPackage {
  final String id;
  final String title;
  final String place;
  final String type; // e.g., "Beach","Adventure"
  final int durationDays;
  final String month; // 1..12
  final int price;
  final double rating;
  final List<String> images;
  final String description;
  final bool isLive;

  TravelPackage({
    required this.id,
    required this.title,
    required this.place,
    required this.type,
    required this.durationDays,
    required this.month,
    required this.price,
    required this.rating,
    required this.images,
    required this.description,
    required this.isLive,
  });
}

// Static mock data (Goa & Manali)
final List<TravelPackage> mockPackages = [
  TravelPackage(
    id: 'g1',
    title: 'Goa Beach Getaway',
    place: 'Goa',
    type: 'Beach',
    durationDays: 3,
    month: 'November',
    price: 8999,
    rating: 4.6,
    images: ['assets/sample1.png', 'assets/images/goa2.jpg'],
    description: 'Perfect weekend with beaches, parties and chill vibes.',
    isLive: true,
  ),
  TravelPackage(
    id: 'g2',
    title: 'South Goa Relaxation',
    place: 'Goa',
    type: 'Relax',
    durationDays: 4,
    month: 'December',
    price: 11999,
    rating: 4.4,
    images: ['assets/images/goa2.jpg', 'assets/images/goa3.jpg'],
    description: 'Calm beaches, yoga sessions and seaside stays.',
    isLive: true,
  ),
  TravelPackage(
    id: 'g3',
    title: 'Goa Water Sports Weekend',
    place: 'Goa',
    type: 'Adventure',
    durationDays: 2,
    month: 'November',
    price: 5999,
    rating: 4.3,
    images: ['assets/images/goa3.jpg'],
    description: 'Jet-skiing, parasailing and beach activities.',
    isLive: true,
  ),
  TravelPackage(
    id: 'm1',
    title: 'Manali Snow Trek',
    place: 'Manali',
    type: 'Trek',
    durationDays: 5,
    month: 'January',
    price: 12999,
    rating: 4.8,
    images: ['assets/images/manali1.jpg', 'assets/images/manali2.jpg'],
    description: 'Snow, trekking and beautiful mountain camps.',
    isLive: true,
  ),
  TravelPackage(
    id: 'm2',
    title: 'Manali Family Escape',
    place: 'Manali',
    type: 'Family',
    durationDays: 4,
    month: 'February',
    price: 9999,
    rating: 4.5,
    images: ['assets/images/manali2.jpg'],
    description: 'Comfortable family-friendly itinerary with local sights.',
    isLive: false,
  ),
];
