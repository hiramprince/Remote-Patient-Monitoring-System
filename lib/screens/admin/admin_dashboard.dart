import 'package:flutter/material.dart';
import '../../models/user_model.dart';


class AdminDashboard extends StatefulWidget {
  final User user;           // The logged-in admin
  final VoidCallback onLogout;  // Callback to log out

  const AdminDashboard({
    Key? key,
    required this.user,
    required this.onLogout,
  }) : super(key: key);

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}


class _AdminDashboardState extends State<AdminDashboard> {
  // ═══════════════════════════════════════════════════════════════════════════
  // DUMMY DATA FOR ADMIN STATS
  // ═══════════════════════════════════════════════════════════════════════════

  final List<Map<String, dynamic>> _nurses = [
    {'id': 'nurse1', 'name': 'Sarah Johnson', 'patients': 7, 'status': 'Active'},
    {'id': 'nurse2', 'name': 'Tom Baker', 'patients': 7, 'status': 'Active'},
    {'id': 'nurse3', 'name': 'Lisa Anderson', 'patients': 5, 'status': 'On Break'},
  ];

  final List<Map<String, dynamic>> _allPatients = [
    {'id': 'p1', 'name': 'John Doe', 'room': 101, 'status': 'Stable', 'nurse': 'Sarah Johnson'},
    {'id': 'p2', 'name': 'Jane Smith', 'room': 102, 'status': 'Critical', 'nurse': 'Sarah Johnson'},
    {'id': 'p3', 'name': 'Michael Johnson', 'room': 103, 'status': 'Stable', 'nurse': 'Sarah Johnson'},
    {'id': 'p4', 'name': 'Sarah Williams', 'room': 104, 'status': 'Stable', 'nurse': 'Tom Baker'},
    {'id': 'p5', 'name': 'Robert Brown', 'room': 105, 'status': 'Improving', 'nurse': 'Tom Baker'},
    {'id': 'p6', 'name': 'Emily Davis', 'room': 106, 'status': 'Stable', 'nurse': 'Lisa Anderson'},
    {'id': 'p7', 'name': 'David Martinez', 'room': 107, 'status': 'Stable', 'nurse': 'Lisa Anderson'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ═══════════════════════════════════════════════════════════════════════
      // APP BAR - Top of the screen
      // ═══════════════════════════════════════════════════════════════════════
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        elevation: 2,
        backgroundColor: Colors.red[700],
        actions: [
          // Logout button in the top right
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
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
                        Navigator.pop(context);
                        widget.onLogout();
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
      // BODY - Main content (scrollable)
      // ═══════════════════════════════════════════════════════════════════════
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Welcome section
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.red[50],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome, Admin ${widget.user.name}!',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Email: ${widget.user.email}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Read the system information below. You have access to all nurses and patients.',
                  ),
                ],
              ),
            ),

            // System statistics section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  // Total Nurses card
                  Expanded(
                    child: Card(
                      color: Colors.blue[50],
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total Nurses',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${_nurses.length}',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Total Patients card
                  Expanded(
                    child: Card(
                      color: Colors.green[50],
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Total Patients',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${_allPatients.length}',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // NURSES SECTION
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nurses in System',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ..._nurses.map((nurse) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(Icons.person, color: Colors.blue),
                        title: Text(nurse['name']),
                        subtitle: Text('${nurse['patients']} patients assigned'),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: nurse['status'] == 'Active'
                                ? Colors.green
                                : Colors.orange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            nurse['status'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            // PATIENTS SECTION
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'All Patients in System',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ..._allPatients.map((patient) {
                    Color statusColor = patient['status'] == 'Critical'
                        ? Colors.red
                        : patient['status'] == 'Improving'
                            ? Colors.orange
                            : Colors.green;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(Icons.sick, color: Colors.purple),
                        title: Text(patient['name']),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Room: ${patient['room']} | Nurse: ${patient['nurse']}'),
                          ],
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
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
                      ),
                    );
                  }).toList(),
                ],
              ),
            ),

            // Footer note explaining this is Component D
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                color: Colors.amber[50],
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.info, color: Colors.orange),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'This is the Admin Dashboard. You see all nurses and patients because your role is "admin". Regular nurses only see their assigned patients (Component D - Role-Based Navigation in action!)',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
