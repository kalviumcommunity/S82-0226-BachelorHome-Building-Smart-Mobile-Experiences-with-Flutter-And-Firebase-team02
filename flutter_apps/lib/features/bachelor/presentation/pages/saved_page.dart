import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../widgets/property_card.dart';

class SavedPage extends StatelessWidget {
  const SavedPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mocking an empty state check or data
    // Mocking an empty state check or data
    final hasData = mockProperties.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Saved Properties"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: hasData 
        ? ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mockProperties.length, // Mock data re-use
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: PropertyCard(property: mockProperties[index]),
              );
            },
          )
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.favorite_border, size: 60, color: Colors.grey[400]),
                ),
                const SizedBox(height: 24),
                Text(
                  "No saved properties yet",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Start exploring and save your favorite homes.",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
