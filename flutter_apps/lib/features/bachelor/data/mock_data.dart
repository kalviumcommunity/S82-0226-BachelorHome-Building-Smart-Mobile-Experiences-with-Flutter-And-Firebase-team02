class Property {
  final String id;
  final String title;
  final String location;
  final double rent;
  final String type; // PG, Flat, Room
  final String imageUrl;
  final bool isBachelorFriendly;
  final double rating;

  Property({
    required this.id,
    required this.title,
    required this.location,
    required this.rent,
    required this.type,
    required this.imageUrl,
    this.isBachelorFriendly = true,
    this.rating = 4.5,
  });
}

// Mock Data
final List<Property> mockProperties = [
  Property(
    id: '1',
    title: 'Luxury PG for Men',
    location: 'Koramangala, Bangalore',
    rent: 8500,
    type: 'PG',
    imageUrl: 'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    rating: 4.8,
  ),
  Property(
    id: '2',
    title: '2BHK Flat for Bachelors',
    location: 'Indiranagar, Bangalore',
    rent: 22000,
    type: 'Flat',
    imageUrl: 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    rating: 4.5,
  ),
  Property(
    id: '3',
    title: 'Single Room in Villa',
    location: 'HSR Layout, Bangalore',
    rent: 12000,
    type: 'Room',
    imageUrl: 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    rating: 4.2,
  ),
];
