// lib/widgets/package_card.dart
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../data/trips.dart';

class PackageCard extends StatelessWidget {
  final TravelPackage pack;
  final VoidCallback? onTap;

  const PackageCard({super.key, required this.pack, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0,4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with bottom gradient overlay
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: Stack(
                children: [
                  Image.asset(
                    pack.images.first,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 70,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Colors.transparent, Colors.black26, Colors.black45],
                        ),
                      ),
                    ),
                  ),
                  // small "LIVE" badge
                  if (pack.isLive)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('LIVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                      ),
                    ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(pack.title,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  SizedBox(height: 6),
                  Text('${pack.place} • ${pack.type}',
                      style: TextStyle(color: AppColors.textLight)),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.orangeAccent),
                      SizedBox(width: 6),
                      Text('${pack.rating}', style: TextStyle(fontWeight: FontWeight.w600)),
                      Spacer(),
                      Text('₹${pack.price}', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
                      SizedBox(width: 8),
                      Text('• ${pack.durationDays}d', style: TextStyle(color: AppColors.textLight)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
