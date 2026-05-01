import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'services/auth_service.dart';
import 'models/user_model.dart';
import 'screens/auth/login_screen.dart';
import 'screens/nurse/nurse_dashboard.dart';
import 'screens/admin/admin_dashboard.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RPM Nurse App',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const AuthGate(),
    );
  }
}

class AuthGate extends StatefulWidget {
  const AuthGate({Key? key}) : super(key: key);

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final AuthService _authService = AuthService();

  User? _currentUser;
  bool _isCheckingAuth = true;

  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    try {
      bool isLoggedIn = _authService.isLoggedIn();

      if (isLoggedIn) {
        User user = await _authService.getFullUserData();

        setState(() {
          _currentUser = user;
        });
      }
    } catch (e) {
      print('Error checking auth status: $e');
    } finally {
      setState(() {
        _isCheckingAuth = false;
      });
    }
  }

  Future<void> _handleLogout() async {
    try {
      await _authService.logout();
      setState(() {
        _currentUser = null;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Logout failed: $e')));
    }
  }

  Future<void> _showLoginScreen() async {
    final User? result = await Navigator.push<User?>(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );

    if (result != null) {
      setState(() {
        _currentUser = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isCheckingAuth) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading...'),
            ],
          ),
        ),
      );
    }

    if (_currentUser == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Please log in to continue'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _showLoginScreen,
                child: const Text('Go to Login'),
              ),
            ],
          ),
        ),
      );
    }

    if (_currentUser!.role == 'nurse') {
      print('User is a nurse - showing Nurse Dashboard');
      return NurseDashboard(user: _currentUser!, onLogout: _handleLogout);
    }

    if (_currentUser!.role == 'admin') {
      print('User is an admin - showing Admin Dashboard');
      return AdminDashboard(user: _currentUser!, onLogout: _handleLogout);
    }

    return Scaffold(
      body: Center(child: Text('Unknown user role: ${_currentUser!.role}')),
    );
  }
}
