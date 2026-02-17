import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../services/firestore_service.dart';
import '../../data/mock_data.dart';
import '../widgets/property_card.dart';

class BachelorHomePage extends StatefulWidget {
  const BachelorHomePage({super.key});

  @override
  State<BachelorHomePage> createState() => _BachelorHomePageState();
}

class _BachelorHomePageState extends State<BachelorHomePage> {
  final FirestoreService _firestoreService = FirestoreService();
  final Set<String> _selectedFilters = {};

  List<QueryDocumentSnapshot> _filterProperties(List<QueryDocumentSnapshot> allProperties) {
    if (_selectedFilters.isEmpty) {
      return allProperties;
    }
    return allProperties.where((doc) {
      final data = doc.data() as Map<String, dynamic>;
      bool matches = true;
      final rent = data['rent'] as num? ?? 0;
      final type = data['type'] as String? ?? '';

      if (_selectedFilters.contains("Under ₹8k")) {
        matches = matches && rent < 8000;
      }
      if (_selectedFilters.contains("PG Only")) {
        matches = matches && type == 'PG';
      }
      if (_selectedFilters.contains("Single Room")) {
        matches = matches && type == 'Room';
      }
      if (_selectedFilters.contains("Flat")) {
        matches = matches && type == 'Flat';
      }
      return matches;
    }).toList();
  }

  void _toggleFilter(String filter) {
    setState(() {
      if (_selectedFilters.contains(filter)) {
        _selectedFilters.remove(filter);
      } else {
        _selectedFilters.add(filter);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<QuerySnapshot>(
          stream: _firestoreService.getAllProperties(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final allDocs = snapshot.data?.docs ?? [];
            final displayDocs = _filterProperties(allDocs);

            return Column(
              children: [
                // 1. Top App Bar & Header
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Location",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.red, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            "Bangalore, Ind",
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const Icon(Icons.keyboard_arrow_down, size: 16),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      context.go('/bachelor/profile');
                    },
                    child: CircleAvatar(
                      backgroundColor: Colors.grey[200],
                      child: const Icon(Icons.person, color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 2. Search Bar
                    TextField(
                      decoration: InputDecoration(
                        hintText: "Search rooms, PGs, flats...",
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: Container(
                            margin: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: Theme.of(context).primaryColor,
                                borderRadius: BorderRadius.circular(8)),
                            child: const Icon(Icons.tune, color: Colors.white, size: 20)),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 3. Quick Filter Chips
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip("Under ₹8k"),
                          _buildFilterChip("PG Only"),
                          _buildFilterChip("Single Room"),
                          _buildFilterChip("Flat"),
                          _buildFilterChip("Furnished"), // Mock: No visual effect logic yet, but selectable
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 4. Featured Listings
                    if (displayDocs.isEmpty)
                       Center(
                         child: Padding(
                           padding: const EdgeInsets.all(32.0),
                           child: Column(
                             children: [
                               Icon(Icons.search_off, size: 48, color: Colors.grey[400]),
                               const SizedBox(height: 16),
                               const Text("No properties match your filters."),
                             ],
                           ),
                         ),
                       )
                    else ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Bachelor Friendly",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("See All"),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Dynamic List
                      ListView.builder(
                        shrinkWrap: true, // Important for nested scroll views
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: displayDocs.take(3).length, // Show top 3
                        itemBuilder: (context, index) {
                          final doc = displayDocs[index];
                          final data = doc.data() as Map<String, dynamic>;
                          final property = Property(
                            id: doc.id,
                            title: data['title'] ?? 'No Title',
                            location: data['location'] ?? 'Unknown Location',
                            rent: (data['rent'] as num?)?.toDouble() ?? 0.0,
                            type: data['type'] ?? 'PG',
                            imageUrl: data['imageUrl'] ?? 'https://via.placeholder.com/150',
                            galleryImages: List<String>.from(data['galleryImages'] ?? []),
                            description: data['description'] ?? 'No description',
                            amenities: List<String>.from(data['amenities'] ?? []),
                            houseRules: List<String>.from(data['houseRules'] ?? []),
                            isBachelorFriendly: data['isBachelorFriendly'] ?? true,
                            rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
                          );
                          return PropertyCard(property: property);
                        },
                      ),
                    ],

                    const SizedBox(height: 24),

                    // 5. New & Trending Section (More Content)
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "New & Trending 🔥",
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 220, // Taller for vertical card feel
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: displayDocs.length,
                        itemBuilder: (context, index) {
                            final doc = displayDocs[index]; // Simple reverse not efficient on docs list directly if stream updates
                            final data = doc.data() as Map<String, dynamic>; 
                            // Using filtered list for trending too for now, or could use allDocs
                            return Container(
                                width: 160,
                                margin: const EdgeInsets.only(right: 12),
                                decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade200),
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                ),
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                        Expanded(
                                            child: ClipRRect(
                                                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                                child: Image.network(
                                                  data['imageUrl'] ?? 'https://via.placeholder.com/150',
                                                  fit: BoxFit.cover, 
                                                  width: double.infinity
                                                ),
                                            ),
                                        ),
                                        Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                    Text(data['title'] ?? 'No Title', maxLines: 2, overflow: TextOverflow.ellipsis,
                                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                                    const SizedBox(height: 4),
                                                    Text(data['location'] ?? 'Unknown', maxLines: 1, overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                                                    const SizedBox(height: 6),
                                                    Text("₹${data['rent']}",
                                                        style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold, fontSize: 13)),
                                                ],
                                            ),
                                        )
                                    ],
                                ),
                            );
                        },
                      ),
                     ),
                    
                    const SizedBox(height: 24),
                    
                    // 6. Nearby Properties Section
                     Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Near You",
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        TextButton(
                          onPressed: () {
                            context.go('/bachelor/nearby');
                          },
                          child: const Text("See All"),
                        ),
                      ],
                    ),
                     SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: displayDocs.take(5).length,
                        itemBuilder: (context, index) {
                            final doc = displayDocs[index];
                            final data = doc.data() as Map<String, dynamic>;
                            // Circular area chips
                            return Container(
                                margin: const EdgeInsets.only(right: 16),
                                child: Column(
                                    children: [
                                        CircleAvatar(
                                            radius: 30,
                                            backgroundImage: NetworkImage(data['imageUrl'] ?? 'https://via.placeholder.com/150'),
                                        ),
                                        const SizedBox(height: 4),
                                        Text("${(index+1)*0.5} km", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold))
                                    ],
                                ),
                            );
                        },
                      ),
                     ),
                     const SizedBox(height: 80), // Bottom padding for nav bar space
                  ],
                ),
              ),
            ),
          ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    final isSelected = _selectedFilters.contains(label);
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (bool selected) {
            _toggleFilter(label);
        },
        backgroundColor: Colors.white,
        selectedColor: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        labelStyle: TextStyle(
          color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        side: isSelected
            ? BorderSide(color: Theme.of(context).primaryColor)
            : BorderSide(color: Colors.grey.shade300),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        showCheckmark: false,
      ),
    );
  }
}
