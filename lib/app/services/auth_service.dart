/// Empty service interface for optional Google Sign-In (never forced).
abstract class AuthService {
  Future<String?> signIn();
  Future<void> signOut();
  Future<String?> currentUserEmail();
}
