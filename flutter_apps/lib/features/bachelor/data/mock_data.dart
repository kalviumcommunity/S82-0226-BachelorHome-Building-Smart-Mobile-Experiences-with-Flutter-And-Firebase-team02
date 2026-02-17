class Property {
  final String id;
  final String title;
  final String location;
  final double rent;
  final String type; // PG, Flat, Room
  final String imageUrl;
  final List<String> galleryImages; // Multiple images
  final bool isBachelorFriendly;
  final double rating;
  final String description;
  final List<String> amenities;
  final List<String> houseRules; // e.g. "No Smoking", "Pets Allowed"

  Property({
    required this.id,
    required this.title,
    required this.location,
    required this.rent,
    required this.type,
    required this.imageUrl,
    required this.galleryImages,
    this.isBachelorFriendly = true,
    this.rating = 4.5,
    required this.description,
    required this.amenities,
    required this.houseRules,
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
    galleryImages: [
      'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
      'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
      'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.8,
    description: "Experience luxury living in the heart of Koramangala. This fully furnished PG offers high-speed WiFi, 3 times hygienic food, daily housekeeping, and laundry services. Perfect for working professionals looking for a hassle-free stay.",
    amenities: ["WiFi", "AC", "Food Included", "Housekeeping", "Laundry", "Power Backup"],
    houseRules: ["No Smoking inside rooms", "Guests allowed till 9 PM", "Gate closes at 11 PM"],
  ),
  Property(
    id: '2',
    title: '2BHK Flat for Bachelors',
    location: 'Indiranagar, Bangalore',
    rent: 22000,
    type: 'Flat',
    imageUrl: 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
      'https://images.unsplash.com/photo-1484154218962-a1c002085d2f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.5,
    description: "Spacious 2BHK flat in the premium locality of Indiranagar. Close to metro station and pubs. Modular kitchen, attached balconies, and dedicated parking space available.",
    amenities: ["Parking", "Lift", "Security", "24/7 Water", "Geyser"],
    houseRules: ["No loud music after 10 PM", "Keep common areas clean", "Pet Friendly"],
  ),
  Property(
    id: '3',
    title: 'Single Room in Villa',
    location: 'HSR Layout, Bangalore',
    rent: 12000,
    type: 'Room',
    imageUrl: 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
      'https://images.unsplash.com/photo-1554995207-c18c203602cb?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.2,
    description: "Private single room in a beautiful villa. Access to shared kitchen, living room, and terrace garden. Ideal for someone who values privacy and a peaceful environment.",
    amenities: ["WiFi", "Shared Kitchen", "Terrace", "Washing Machine"],
    houseRules: ["Vegetarian cooking only", "No alcohol allowed", "Maintain silence"],
  ),
  Property(
    id: '4',
    title: 'Affordable PG near Tech Park',
    location: 'Whitefield, Bangalore',
    rent: 7500,
    type: 'PG',
    imageUrl: 'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.0,
    description: "Budget-friendly PG walking distance from ITPL. Clean rooms with attached washrooms. Best suited for freshers.",
    amenities: ["WiFi", "RO Water", "CCTV", "Bike Parking"],
    houseRules: ["Rent to be paid by 5th", "1 Month Deposit"],
  ),
  Property(
    id: '5',
    title: 'Premium 3BHK Apartment',
    location: 'Jayanagar, Bangalore',
    rent: 35000,
    type: 'Flat',
    imageUrl: 'https://images.unsplash.com/photo-1502005229766-3c8ef955636f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1502005229766-3c8ef955636f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.7,
    description: "Fully furnished luxury apartment with gym and swimming pool access.",
    amenities: ["Gym", "Pool", "Club House", "Covered Parking"],
    houseRules: ["Family or Bachelors", "No subletting"],
  ),
  Property(
    id: '6',
    title: 'Co-living Space for Men',
    location: 'BTM Layout, Bangalore',
    rent: 9000,
    type: 'PG',
    imageUrl: 'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.3,
    description: "Modern co-living space with gaming zone and community events.",
    amenities: ["Gaming Zone", "WiFi", "Housekeeping", "Community Events"],
    houseRules: ["No curfews", "Responsible drinking allowed"],
  ),
  Property(
    id: '7',
    title: 'Fully Furnished Studio',
    location: 'Koramangala, Bangalore',
    rent: 18000,
    type: 'Room',
    imageUrl: 'https://images.unsplash.com/photo-1554995207-c18c203602cb?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1554995207-c18c203602cb?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.6,
    description: "Stylish studio apartment with kitchenette.",
    amenities: ["AC", "TV", "Refrigerator", "Microwave"],
    houseRules: ["Single Occupancy Only"],
  ),
  Property(
    id: '8',
    title: 'Budget 1BHK Flat',
    location: 'Marathahalli, Bangalore',
    rent: 11000,
    type: 'Flat',
    imageUrl: 'https://images.unsplash.com/photo-1484154218962-a1c002085d2f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1484154218962-a1c002085d2f?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 3.9,
    description: "Simple 1BHK close to Outer Ring Road.",
    amenities: ["Water", "Electricity"],
    houseRules: ["Keep clean"],
  ),
  Property(
    id: '9',
    title: 'Shared Room in Apartment',
    location: 'Bellandur, Bangalore',
    rent: 6500,
    type: 'PG',
    imageUrl: 'https://images.unsplash.com/photo-1524758631624-e2822e304c36?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1524758631624-e2822e304c36?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.1,
    description: "Double sharing room in 3BHK.",
    amenities: ["Cook", "Maid"],
    houseRules: ["No smoking in flat"],
  ),
  Property(
    id: '10',
    title: 'Modern Loft in CBD',
    location: 'MG Road, Bangalore',
    rent: 25000,
    type: 'Room',
    imageUrl: 'https://images.unsplash.com/photo-1505691938895-1758d7feb511?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    galleryImages: [
      'https://images.unsplash.com/photo-1505691938895-1758d7feb511?ixlib=rb-4.0.3&auto=format&fit=crop&w=2340&q=80',
    ],
    rating: 4.8,
    description: "Artistic loft space for creative professionals.",
    amenities: ["High-speed Internet", "Work Desk", "Coffee Machine"],
    houseRules: ["No parties"],
  ),
];
