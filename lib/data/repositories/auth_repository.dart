import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:start_hub/domain/models/user_model.dart';
import 'package:start_hub/domain/repositories/i_auth_repository.dart';

class AuthRepository implements IAuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  AuthRepository({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firestore,
  })  : _firebaseAuth = firebaseAuth,
        _firestore = firestore;

  @override
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
    required String university,
    required int graduationYear,
    required String major,
  }) async {
    try {
      // Create user with email and password
      final UserCredential userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = userCredential.user;
      if (user == null) {
        throw Exception('Failed to create user');
      }

      // Generate handle
      final String handle = await generateHandle(name);

      // Create user document
      final UserModel userModel = UserModel(
        id: user.uid,
        email: email,
        handle: handle,
        name: name,
        university: university,
        graduationYear: graduationYear,
        major: major,
        bio: '',
        skills: [],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isEmailVerified: user.emailVerified,
      );

      // Save user to Firestore
      await _firestore.collection('users').doc(user.uid).set(userModel.toJson());

      return userModel;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  @override
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final User? user = userCredential.user;
      if (user == null) {
        throw Exception('Failed to sign in');
      }

      // Get user document from Firestore
      final DocumentSnapshot userDoc = await _firestore.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        throw Exception('User profile not found');
      }

      return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Sign in failed: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final User? user = _firebaseAuth.currentUser;
      if (user == null) {
        return null;
      }

      final DocumentSnapshot userDoc = await _firestore.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        return null;
      }

      return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get current user: $e');
    }
  }

  @override
  Future<bool> isUserSignedIn() async {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      throw Exception('Failed to send password reset email: $e');
    }
  }

  @override
  Future<void> verifyEmail() async {
    try {
      final User? user = _firebaseAuth.currentUser;
      if (user != null) {
        await user.sendEmailVerification();
      }
    } catch (e) {
      throw Exception('Failed to send verification email: $e');
    }
  }

  @override
  Future<bool> isEmailVerified() async {
    final User? user = _firebaseAuth.currentUser;
    return user?.emailVerified ?? false;
  }

  @override
  Future<UserModel> updateUserProfile(UserModel user) async {
    try {
      final User? firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user signed in');
      }

      // Update user document
      final updatedUser = user.copyWith(updatedAt: DateTime.now());
      await _firestore.collection('users').doc(firebaseUser.uid).update(updatedUser.toJson());

      return updatedUser;
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  @override
  Future<String> generateHandle(String name) async {
    // Simple handle generation - can be enhanced
    final normalized = name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
    return '${normalized}_${timestamp.substring(timestamp.length - 4)}';
  }

  @override
  Future<bool> isUniversityEmail(String email) async {
    final domain = email.split('@').last.toLowerCase();
    return domain.endsWith('.ac.in') || domain.endsWith('.edu.in');
  }

  @override
  Future<void> addUniversity(String university, String domain) async {
    try {
      await _firestore.collection('universities').doc().set({
        'name': university,
        'domain': domain,
        'createdAt': DateTime.now(),
        'isActive': true,
      });
    } catch (e) {
      throw Exception('Failed to add university: $e');
    }
  }
}