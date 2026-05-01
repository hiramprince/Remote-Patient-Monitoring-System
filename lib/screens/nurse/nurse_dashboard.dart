import 'package:flutter/material.dart';
import '../../models/user_model.dart';

class NurseDashboard extends StatefulWidget {
  final User user;           // The logged-in nurse
  final VoidCallback onLogout;  // Callback to log out

  const NurseDashboard({
    Key? key,
    required this.user,
    required this.onLogout,
  }) : super(key: key);

  @override
  State<NurseDashboard> createState() => _NurseDashboardState();
}

class _NurseDashboardState extends State<NurseDashboard> {
  // ═══════════════════════════════════════════════════════════════════════════
  // DUMMY PATIENT DATA
  // ═══════════════════════════════════════════════════════════════════════════

  /// This is dummy data - in Phase 4, we'll fetch this from Firebase
  /// For now, we're just hardcoding 7 patients to show the structure

  final List<Map<String, dynamic>> _patients = [
    {
      'id': 'patient1',
      'name': 'John Doe',
      'age': 65,
      'room': 101,
      'condition': 'Post-operative monitoring',
      'status': 'Stable',
      'heartRate': 72,
      'temperature': 37.5,
      'breathingRate': 16,
    },
    {
      'id': 'patient2',
      'name': 'Jane Smith',
      'age': 45,
      'room': 102,
      'condition': 'Cardiac arrhythmia',
      'status': 'Critical',
      'heartRate': 98,
      'temperature': 38.2,
      'breathingRate': 20,
    },
    {
      'id': 'patient3',
      'name': 'Michael Johnson',
      'age': 72,
      'room': 103,
      'condition': 'Diabetes management',
      'status': 'Stable',
      'heartRate': 68,
      'temperature': 37.0,
      'breathingRate': 15,
    },
    {
      'id': 'patient4',
      'name': 'Sarah Williams',
      'age': 55,
      'room': 104,
      'condition': 'Hypertension',
      'status': 'Stable',
      'heartRate': 75,
      'temperature': 37.3,
      'breathingRate': 17,
    },
    {
      'id': 'patient5',
      'name': 'Robert Brown',
      'age': 68,
      'room': 105,
      'condition': 'Pneumonia treatment',
      'status': 'Improving',
      'heartRate': 82,
      'temperature': 38.5,
      'breathingRate': 22,
    },
    {
      'id': 'patient6',
      'name': 'Emily Davis',
      'age': 52,
      'room': 106,
      'condition': 'Post-surgery recovery',
      'status': 'Stable',
      'heartRate': 70,
      'temperature': 37.1,
      'breathingRate': 16,
    },
    {
      'id': 'patient7',
      'name': 'David Martinez',
      'age': 78,
      'room': 107,
      'condition': 'Chronic pain management',
      'status': 'Stable',
      'heartRate': 65,
      'temperature': 36.8,
      'breathingRate': 14,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ═══════════════════════════════════════════════════════════════════════
      // APP BAR - Top of the screen
      // ═══════════════════════════════════════════════════════════════════════
      appBar: AppBar(
        title: const Text('Nurse Dashboard'),
        elevation: 2,
        actions: [
          // Logout button in the top right
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Show confirmation dialog before logging out
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to log out?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);  // Close dialog
                        widget.onLogout();       // Call logout function
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),

      // ═══════════════════════════════════════════════════════════════════════
      // BODY - Main content
      // ═══════════════════════════════════════════════════════════════════════
      body: Column(
        children: [
          // Welcome section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.deepPurple[50],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome, ${widget.user.name}!',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  'Email: ${widget.user.email}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'You have ${_patients.length} assigned patients',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),

          // This message explains what the user is looking at
          // This is Component D in action - showing content based on role
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(Icons.info, color: Colors.blue),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'This dashboard shows your 7 assigned patients. In Phase 4, vital signs will update in real-time.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Patient list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: _patients.length,
              itemBuilder: (context, index) {
                final patient = _patients[index];

                // Status color - red for critical, green for stable
                Color statusColor = patient['status'] == 'Critical'
                    ? Colors.red
                    : patient['status'] == 'Improving'
                        ? Colors.orange
                        : Colors.green;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    // Left: Patient number/icon
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Text(
                        '${index + 1}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Center: Patient info
                    title: Text(
                      patient['name'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Room: ${patient['room']} | Age: ${patient['age']}'),
                        Text(patient['condition'],
                            style: const TextStyle(fontSize: 12)),
                        Text('HR: ${patient['heartRate']} bpm | Temp: ${patient['temperature']}°C',
                            style: const TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),

                    // Right: Status badge
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        patient['status'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Tap to see details
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Patient details for ${patient['name']} - Coming in Phase 4',
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
