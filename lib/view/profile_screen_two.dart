import "../widgets/screen_style.dart";

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';

import '../viewmodel/product_view_model.dart';

class ProfileScreenTwo extends StatelessWidget {
  const ProfileScreenTwo({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    final vm = context.watch<ProductViewModel>();

    final String name = user?.displayName?.trim().isNotEmpty == true
        ? user!.displayName!.trim()
        : "My Account";

    final String email = user?.email ?? "No email available";

    final String phone = user?.phoneNumber ?? "Not provided";

    final String initial = name != "My Account"
        ? name.substring(0, 1).toUpperCase()
        : (email.isNotEmpty && email != "No email available"
              ? email.substring(0, 1).toUpperCase()
              : "U");

    return Scaffold(
      appBar: AppBar(title: const Text('My profile')),
      body: ScreenBody(
        width: 620,
        children: [
          DisplayPanel(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: mint,
                  radius: 30,
                  child: Text(initial, style: titleStyle),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(email, style: const TextStyle(color: mint)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  title: "Total Products",
                  value: vm.allProducts.length.toString(),
                  icon: Icons.inventory_2_outlined,
                  color: ocean,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: _StatCard(
                  title: "Account Status",
                  value: user != null ? "Active" : "Guest",
                  icon: Icons.verified_user_outlined,
                  color: ink,
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // PERSONAL INFORMATION
          const Text(
            "Personal Information",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              children: [
                _ProfileInfoTile(
                  icon: Icons.person_outline,
                  title: "Full Name",
                  value: name,
                ),

                const Divider(height: 1),

                _ProfileInfoTile(
                  icon: Icons.email_outlined,
                  title: "Email Address",
                  value: email,
                ),

                const Divider(height: 1),

                _ProfileInfoTile(
                  icon: Icons.phone_outlined,
                  title: "Phone Number",
                  value: phone,
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Card(
            child: Padding(
              padding: EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About Product Manager',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Organize your products, update prices and manage photos.',
                    style: noteStyle,
                  ),
                  SizedBox(height: 12),
                  Text('Version 1.0.1', style: noteStyle),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),

          const SizedBox(height: 15),

          Text(
            value,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Text(title, style: const TextStyle(color: muted, fontSize: 12)),
        ],
      ),
    );
  }
}

// PROFILE INFORMATION TILE
class _ProfileInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ProfileInfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 14),

      child: Row(
        children: [
          Icon(icon, color: ocean, size: 23),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: muted, fontSize: 12)),

                const SizedBox(height: 4),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
