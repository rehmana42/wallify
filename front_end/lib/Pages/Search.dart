import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  String? selectedBloodType; // currently selected blood type

  // Dummy data with Indian contact numbers
  final List<Map<String, String>> donors = [
    {'name': 'John Doe', 'blood': 'A+', 'phone': '+919876543210'},
    {'name': 'Jane Smith', 'blood': 'B+', 'phone': '+918765432109'},
    {'name': 'Alice', 'blood': 'O+', 'phone': '+917654321098'},
    {'name': 'Bob', 'blood': 'AB+', 'phone': '+916543210987'},
    {'name': 'Charlie', 'blood': 'A+', 'phone': '+915432109876'},
  ];

  // Function to launch dialer
  void _contactDonor(String phoneNumber) async {
    final Uri url = Uri.parse('tel:$phoneNumber');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch dialer for $phoneNumber')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Filter donors based on selected blood type
    List<Map<String, String>> filteredDonors =
        selectedBloodType == null
            ? []
            : donors
                .where((donor) => donor['blood'] == selectedBloodType)
                .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Search by Blood Type")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Dropdown to select blood type
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Select Blood Type",
                border: OutlineInputBorder(),
              ),
              value: selectedBloodType,
              items:
                  ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-']
                      .map(
                        (blood) =>
                            DropdownMenuItem(value: blood, child: Text(blood)),
                      )
                      .toList(),
              onChanged: (value) {
                setState(() {
                  selectedBloodType = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // Show message if nothing selected
            if (selectedBloodType == null)
              const Text("Please select a blood type to search"),

            // List of filtered donors
            if (selectedBloodType != null && filteredDonors.isEmpty)
              const Text("No donors found for this blood type"),

            if (filteredDonors.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: filteredDonors.length,
                  itemBuilder: (context, index) {
                    final donor = filteredDonors[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(donor['name']!),
                        subtitle: Text(
                          "Blood Type: ${donor['blood']} \nPhone: ${donor['phone']}",
                        ),
                        isThreeLine: true,
                        trailing: ElevatedButton.icon(
                          icon: const Icon(Icons.contact_phone),
                          label: const Text("Contact"),
                          onPressed: () {
                            _contactDonor(donor['phone']!);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
