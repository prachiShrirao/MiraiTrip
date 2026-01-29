import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/category_item.dart';
import '../widgets/event_card.dart';
import '../widgets/build_app_drawer.dart';
import 'package:tours_and_travels/screens/package_details.dart';



class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.3),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: AppColors.textDark),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        title: InkWell(
          onTap: () {
            Navigator.pushNamed(context, '/search');
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: AppColors.textDark),
                SizedBox(width: 10),
                Text(
                  "Where to?",
                  style: TextStyle(
                    color: AppColors.textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
              ],
            ),
          ),
        ),
      ),
      drawer: const AppDrawer(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // CATEGORIES (slightly softer UI)
            SizedBox(
              height: 95,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  const SizedBox(width: 10),

                  buildCategory(icon: Icons.landscape, label: "Treks"),
                  const SizedBox(width: 20),

                  buildCategory(icon: Icons.beach_access, label: "Beach"),
                  const SizedBox(width: 20),

                  buildCategory(icon: Icons.terrain, label: "Hills"),
                  const SizedBox(width: 20),

                  buildCategory(icon: Icons.nightlife, label: "Events"),
                  const SizedBox(width: 20),

                  buildCategory(icon: Icons.route, label: "Road Trips"),
                ],

              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Popular Trips",
              style: TextStyle(
                color: AppColors.textDark,
                fontSize: 26,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 20),

            EventCard(
              image: "assets/sample1.png",
              title: "Goa Beach Festival",
              organizer: "WanderCrew",
              price: 4999,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PackageDetailsScreen(
                      title: "Goa Beach Festival",
                      image: "assets/sample1.png",
                      place: "Goa",
                      price: 4999,
                      type: "Beach",
                      durationDays: 3,
                      month: "November",
                      rating: 4.6,
                      description:
                      "Perfect weekend with beaches, parties and chill vibes.",
                    ),
                  ),
                );
              },
            ),
            EventCard(
              image: "assets/sample2.png",
              title: "Manali Adventure Trip",
              organizer: "Manali",
              price: 3499,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PackageDetailsScreen(
                      title: "Manali Adventure Trip",
                      image: "assets/sample2.png",
                      place: "Manali",
                      price: 3499,
                      type: "Adventure",
                      durationDays: 4,
                      month: "January",
                      rating: 4.8,
                      description:
                      "Snow, trekking and beautiful mountain views.",
                    ),
                  ),
                );
              },
            ),

          ],
        ),
      ),

    );
  }

  Widget buildCategory({required IconData icon, required String label}) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.25),
                blurRadius: 8,
                offset: const Offset(0, 4), // x, y
              ),
            ],
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textDark,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

}
