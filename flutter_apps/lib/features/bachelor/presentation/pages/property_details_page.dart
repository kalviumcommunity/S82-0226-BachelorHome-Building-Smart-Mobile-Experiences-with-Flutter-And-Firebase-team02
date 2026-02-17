import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/mock_data.dart';

class PropertyDetailsPage extends StatefulWidget {
  final String propertyId;

  const PropertyDetailsPage({super.key, required this.propertyId});

  @override
  State<PropertyDetailsPage> createState() => _PropertyDetailsPageState();
}

class _PropertyDetailsPageState extends State<PropertyDetailsPage> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isLiked ? "Added to Favorites ❤️" : "Removed from Favorites"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _shareProperty() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sharing property link... 🔗")),
    );
  }

  void _showScheduleVisitModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text("Schedule a Visit", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("Pick a date and time to tour this property.", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            
            // Date Picker Placeholder
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Select Date",
                prefixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
              onTap: () {
                 // Date picker logic would go here
              },
            ),
            const SizedBox(height: 16),
            // Time Picker Placeholder
            TextField(
              readOnly: true,
              decoration: InputDecoration(
                labelText: "Select Time",
                prefixIcon: const Icon(Icons.access_time),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                suffixIcon: const Icon(Icons.arrow_drop_down),
              ),
               onTap: () {
                 // Time picker logic
              },
            ),
            
            const Spacer(),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Visit Scheduled Successfully! ✅")),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text("Confirm Visit", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showContactOwnerModal(BuildContext context) {
     showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const CircleAvatar(radius: 40, backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=68")),
            const SizedBox(height: 16),
            Text("Contact Suresh Kumar", style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const Text("Property Owner", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildContactOption(Icons.phone, "Call", Colors.green),
                _buildContactOption(Icons.message, "Message", Colors.blue),
                _buildContactOption(Icons.email, "Email", Colors.red),
              ],
            ),
             const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildContactOption(IconData icon, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final property = mockProperties.firstWhere((p) => p.id == widget.propertyId,
        orElse: () => mockProperties[0]);

    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 320,
                pinned: true,
                backgroundColor: Colors.white,
                leading: Container(
                  margin: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2), // Frosted glass effect
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => context.pop(),
                  ),
                ),
                leadingWidth: 72,
                actions: [
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(_isLiked ? Icons.favorite : Icons.favorite_border, color: _isLiked ? Colors.red : Colors.white),
                      onPressed: _toggleLike,
                    ),
                  ),
                   Container(
                    margin: const EdgeInsets.only(right: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.share, color: Colors.white),
                      onPressed: _shareProperty,
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      PageView.builder(
                        itemCount: property.galleryImages.length,
                        itemBuilder: (context, index) {
                          return Image.network(
                            property.galleryImages[index],
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                      // Gradient Overlay for better readability
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.black45, Colors.transparent, Colors.transparent],
                            stops: [0.0, 0.3, 1.0],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32)), // More curve
                    boxShadow: [
                           BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))
                    ],
                  ),
                  transform: Matrix4.translationValues(0, -24, 0),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Center Pill Indicator
                        Center(
                          child: Container(
                             width: 40,
                             height: 4,
                             margin: const EdgeInsets.only(bottom: 20),
                             decoration: BoxDecoration(
                               color: Colors.grey[200],
                               borderRadius: BorderRadius.circular(2),
                             ),
                          ),
                        ),

                        // Title & Rent
                         Row(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Expanded(
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Text(
                                     property.title,
                                     style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                       fontWeight: FontWeight.w800,
                                       height: 1.2,
                                     ),
                                   ),
                                   const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on, size: 18, color: Theme.of(context).primaryColor),
                                        const SizedBox(width: 4),
                                        Expanded(child: Text(property.location, style: const TextStyle(color: Colors.grey, fontSize: 14))),
                                      ],
                                    ),
                                 ],
                               ),
                             ),
                             const SizedBox(width: 16),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.end,
                               children: [
                                 Text(
                                   "₹${property.rent.toInt()}",
                                   style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22, color: Theme.of(context).primaryColor),
                                 ),
                                 const Text("/ month", style: TextStyle(fontSize: 12, color: Colors.grey)),
                               ],
                             ),
                           ],
                         ),
                        
                        const Padding(
                           padding: EdgeInsets.symmetric(vertical: 24),
                           child: Divider(),
                        ),
                        
                        // Owner Section
                        Row(
                          children: [
                             const CircleAvatar(radius: 24, backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=68")),
                             const SizedBox(width: 12),
                             Column(
                               crossAxisAlignment: CrossAxisAlignment.start,
                               children: [
                                 const Text("Suresh Kumar", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                 const Text("Property Owner", style: TextStyle(color: Colors.grey, fontSize: 12)),
                               ],
                             ),
                             const Spacer(),
                             Container(
                               padding: const EdgeInsets.all(8),
                               decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.blue[50]),
                               child: const Icon(Icons.message, color: Colors.blue, size: 20),
                             ),
                          ],
                        ),

                        const SizedBox(height: 24),

                        // Description
                        Text("Description", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Text(
                          property.description,
                          style: TextStyle(color: Colors.grey[700], height: 1.6, fontSize: 14),
                        ),

                        // Amenities
                        const SizedBox(height: 24),
                        Text("Amenities", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: property.amenities.map((amenity) => _buildAmenityChip(context, amenity)).toList(),
                        ),

                        // Map Placeholder
                         const SizedBox(height: 32),
                         Text("Location", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                         const SizedBox(height: 16),
                         Container(
                           height: 150,
                           width: double.infinity,
                           decoration: BoxDecoration(
                             color: Colors.grey[200],
                             borderRadius: BorderRadius.circular(20),
                             image: const DecorationImage(
                               image: NetworkImage("https://www.mapquestapi.com/staticmap/v5/map?key=KEY&center=12.9716,77.5946&zoom=13&size=600,300"), // Basic static map idea
                               fit: BoxFit.cover,
                             ),
                           ),
                           child: Center(
                             child: CircleAvatar(
                               backgroundColor: Colors.white,
                               child: Icon(Icons.location_on, color: Theme.of(context).primaryColor),
                             ),
                           ),
                         ),

                        // House Rules
                        const SizedBox(height: 32),
                        Text("House Rules", style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF4F4), // Light red bg
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: const Color(0xFFFFE0E0)),
                          ),
                          child: Column(
                            children: property.houseRules.map((rule) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Row(
                                children: [
                                  const Icon(Icons.rule, size: 18, color: Colors.redAccent),
                                  const SizedBox(width: 12),
                                  Expanded(child: Text(rule, style: TextStyle(color: Colors.grey[800], fontWeight: FontWeight.w500))),
                                ],
                              ),
                            )).toList(),
                          ),
                        ),

                         const SizedBox(height: 120), // Bottom padding
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          
          // Bottom Action Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 20, bottom: 32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _showContactOwnerModal(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        side: BorderSide(color: Theme.of(context).primaryColor, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      ),
                      child: Text("Contact Info", style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _showScheduleVisitModal(context),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        shadowColor: Theme.of(context).primaryColor.withValues(alpha: 0.5),
                      ),
                      child: const Text("Schedule Visit", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAmenityChip(BuildContext context, String label) {
    IconData icon;
    switch (label.toLowerCase()) {
      case 'wifi': icon = Icons.wifi; break;
      case 'ac': icon = Icons.ac_unit; break;
      case 'food included': icon = Icons.restaurant; break;
      case 'gym': icon = Icons.fitness_center; break;
      case 'parking': icon = Icons.directions_car; break;
      default: icon = Icons.check_circle_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
           Icon(icon, size: 18, color: Colors.grey[600]),
           const SizedBox(width: 8),
           Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black87)),
        ],
      ),
    );
  }
}
