import 'package:start_hub/domain/models/user_model.dart';

abstract class IAuthRepository {
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String name,
    required String university,
    required int graduationYear,
    required String major,
  });

  Future<UserModel> signIn({
    required String email,
    required String password,
  });

  Future<void> signOut();

  Future<UserModel?> getCurrentUser();

  Future<bool> isUserSignedIn();

  Future<void> sendPasswordResetEmail(String email);

  Future<void> verifyEmail();

  Future<bool> isEmailVerified();

  Future<UserModel> updateUserProfile(UserModel user);

  Future<String> generateHandle(String name);

  Future<bool> isUniversityEmail(String email);

  Future<void> addUniversity(String university, String domain);
}