import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Details'),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Picture and ID
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Image.asset(
                  'assets/applogo.png', // Replace with actual image
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20),
                  child: Container(
                    // color: Colors.black54,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.black54,
                    ),
                    padding: const EdgeInsets.all(20),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'EPV1234568',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'South America',
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                            Text(
                              'Age 23',
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            // Basic Information Section
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                elevation: 4,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      color: Colors.green.shade100,
                      padding: const EdgeInsets.all(8),
                      child: const Center(
                        child: Text(
                          'Basic Information',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Table(
                        border: TableBorder.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                        columnWidths: const {
                          0: FlexColumnWidth(2),
                          1: FlexColumnWidth(3),
                        },
                        children: [
                          buildTableRow('Profile ID', 'EP278893', context),
                          buildTableRow('Religion', 'Hindu', context),
                          buildTableRow('Registered By', 'Offline', context),
                          buildTableRow('Email', '*******@gmail.com', context,
                              isUnlockable: true),
                          buildTableRow('Gender', 'Male', context),
                          buildTableRow('Date of Birth', '01-01-2000', context,
                              isUnlockable: true),
                          buildTableRow('Time of Birth', '12:00 PM', context,
                              isUnlockable: true),
                          buildTableRow('Mother Tongue', 'Telugu', context),
                          buildTableRow('Can Speak', 'Telugu', context),
                          buildTableRow(
                              'Place of Birth', 'Bhupalpally, Warangal', context),
                          buildTableRow('Marital Status', 'Unmarried', context),
                          buildTableRow('Height', '6ft 1in', context),
                          buildTableRow('Weight', '70kg', context),
                          buildTableRow('Complexion', 'Fair', context),
                          buildTableRow('Body Type', 'Athletic', context),
                          buildTableRow('Blood Group', 'O+', context),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  TableRow buildTableRow(String label, String value, BuildContext context,
      {bool isUnlockable = false}) {
    return TableRow(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(4.0),
          child: isUnlockable
              ? Row(
                  children: [
                    Text(
                      '*******',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    IconButton(
                      onPressed: () {
                        // Unlock action
                      },
                      icon: const Icon(Icons.lock, color: Colors.red),
                    ),
                  ],
                )
              : Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.normal,
                        color: Colors.black,
                      ),
                ),
        ),
      ],
    );
  }
}
