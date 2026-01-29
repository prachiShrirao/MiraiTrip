//screens/results_screen.dart
import 'package:flutter/material.dart';
import '../widgets/event_card.dart';
import '/data/trips.dart';
import 'package:tours_and_travels/screens/package_details.dart';
import 'package:tours_and_travels/theme/app_colors.dart';

class ResultsScreen extends StatelessWidget {
  final List<TravelPackage> results;


  const ResultsScreen({
    super.key,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Trips Found",
          style: TextStyle(color: Colors.black),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: results.isEmpty
          ? const Center(
        child: Text(
          "No trips match your filters",
          style: TextStyle(color: Colors.black),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: results.length,
        itemBuilder: (context, index) {
          final item = results[index]; // item is TravelPackage

          return EventCard(
            image: item.images.first, // ✅ List<String> → take first image
            title: item.title,
            organizer: item.place, // or change label if needed
            price: item.price,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => PackageDetailsScreen(
                    title: item.title,
                    image: item.images.first,
                    place: item.place,
                    price: item.price,
                    type: item.type,
                    durationDays: item.durationDays,
                    month: item.month,
                    rating: item.rating,
                    description: item.description,
                  ),
                ),
              );
            },
          );
        },

      ),
    );
  }
}
