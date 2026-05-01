import 'package:cloud_firestore/cloud_firestore.dart';

class User {
  final String uid;
  final String email;
  final String name;
  final String role;
  final bool isLoggedIn;

  User({
    required this.uid,
    required this.email,
    required this.name,
    required this.role,
    required this.isLoggedIn,
  });

  factory User.fromFirebase({
    required String uid,
    required String email,
    required String name,
    required String role,
  }) {
    return User(
      uid: uid,
      email: email,
      name: name,
      role: role,
      isLoggedIn: true,
    );
  }

  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      role: map['role'] ?? 'nurse', //Default to nurse if not specified
      isLoggedIn: map['isLoggedIn'] ?? false,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'role': role,
      'isLoggedIn': isLoggedIn,
    };
  }

  @override
  String toString() {
    return 'User(uid: $uid, email:$email, name: $name, role: $role, isLoggedIn: $isLoggedIn)';
  }

  User copyWith({
    String? uid,
    String? email,
    String? name,
    String? role,
    bool? isLoggedIn,
  }) {
    return User(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,
      role: role ?? this.role,
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    );
  }
}
