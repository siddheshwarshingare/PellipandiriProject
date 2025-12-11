import 'package:flutter/material.dart';
import 'package:pellipandiri/constants/appconstants.dart';
import 'package:pellipandiri/viewcomponents/pellipandiriappbar.dart';

class UnlockedContactDetailsScreen extends StatelessWidget {
  const UnlockedContactDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PellipandiriAppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                'Unlocked Numbers',
                style: TextStyle(
                  color: appThemeMerunColor,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              _buildEventSection("Brahmin Parichaya Vedika 07-01-2025"),
              const SizedBox(height: 16),
              const ProfileCardRow(),
              const SizedBox(height: 16),
              _buildEventSection("Brahmin Parichaya Vedika 07-01-2025"),
              const SizedBox(height: 16),
              const ProfileCardRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEventSection(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: appThemeMerunColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// ProfileCardRow with horizontal scrolling
class ProfileCardRow extends StatelessWidget {
  const ProfileCardRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300, // Adjust height to fit the profile cards properly
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          ProfileCard(),
          SizedBox(width: 16),
          ProfileCard(),
          SizedBox(width: 16),
          ProfileCard(),
        ],
      ),
    );
  }
}

// ProfileCard with rounded rectangular image and details
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 170,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black26),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          // Rounded Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/backgroundimg0.png',
              width: 170,
              height: 180,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          const ProfileDetailRow(label: 'Caste', value: 'Brahmin'),
          const ProfileDetailRow(label: 'Age', value: '28 years'),
          const ProfileDetailRow(label: 'Job', value: 'Manager'),
        ],
      ),
    );
  }
}

// Individual profile detail row
class ProfileDetailRow extends StatelessWidget {
  final String label;
  final String value;
  const ProfileDetailRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$label  :',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }
}
