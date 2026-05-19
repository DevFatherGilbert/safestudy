// lib/features/tutor/presentation/widgets/dashboard_header.dart
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class DashboardHeader extends StatelessWidget {
  final String name;
  final String? imageUrl;
  final double rating;
  final double hourlyRate;
  final VoidCallback onEditProfile;

  const DashboardHeader({
    super.key,
    required this.name,
    this.imageUrl,
    required this.rating,
    required this.hourlyRate,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 20, right: 20, top: 24, bottom: 28),
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A), // Deep Slate/Navy premium interface background
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile Avatar Container Frame
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF334155), width: 2.5),
                  ),
                  child: CircleAvatar(
                    radius: 36,
                    backgroundColor: const Color(0xFF1E293B),
                    child: imageUrl != null && imageUrl!.isNotEmpty
                        ? ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: imageUrl!,
                              width: 72,
                              height: 72,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => const Padding(
                                padding: EdgeInsets.all(20),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF38BDF8)),
                                ),
                              ),
                              errorWidget: (context, url, error) => const Icon(
                                Icons.person_outline_rounded,
                                size: 36,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.person_outline_rounded,
                            size: 36,
                            color: Color(0xFF94A3B8),
                          ),
                  ),
                ),
                const SizedBox(width: 16),

                // Name and Statistics Column block
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          // Rating Badge Section
                          const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 18),
                          const SizedBox(width: 4),
                          Text(
                            rating.toStringAsFixed(1),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 12),
                          
                          // Divider Element
                          Container(
                            width: 1,
                            height: 12,
                            color: const Color(0xFF334155),
                          ),
                          const SizedBox(width: 12),

                          // Localized Currency Rate Layer
                          Text(
                            '${hourlyRate.toStringAsFixed(0)} RWF/hr',
                            style: const TextStyle(
                              color: Color(0xFF38BDF8), // Bright tailored accent color
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Minimalistic Action Pill Button
                Material(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    onTap: onEditProfile,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF334155), width: 1),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.edit_square, color: Colors.white, size: 14),
                          SizedBox(width: 6),
                          Text(
                            'Edit',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}