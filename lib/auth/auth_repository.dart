import 'token_store.dart';

class AuthRepository {
  final TokenStore tokenStore;

  AuthRepository({required this.tokenStore});

  /// Сейчас: просто “успех” если токен есть.
  /// Потом: gRPC GetMe() и проверка UNAUTHENTICATED.
  Future<bool> tryValidateSession() async {
    final t = await tokenStore.load();
    return t != null && t.accessToken.isNotEmpty;
  }

  /// Сейчас: имитируем login (чтобы flow работал).
  /// Потом: gRPC LoginWithEmail().
  Future<TokenPair> loginWithEmail({
    required String email,
    required String password,
    required String deviceId,
    required String deviceName,
    required String platform,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    // TODO: заменить на реальные токены с backend
    return TokenPair(
      accessToken: 'access_demo_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'refresh_demo_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  /// Logout best-effort: позже дернем gRPC Logout(refresh_token)
  Future<void> logoutBestEffort() async {
    // no-op пока
  }
  Future<TokenPair> registerWithEmail({
    required String email,
    required String password,
    required String displayName,
    required String deviceId,
    required String deviceName,
    required String platform,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    // TODO: заменить на gRPC RegisterWithEmail
    return TokenPair(
      accessToken: 'access_demo_${DateTime.now().millisecondsSinceEpoch}',
      refreshToken: 'refresh_demo_${DateTime.now().millisecondsSinceEpoch}',
    );
  }
}
