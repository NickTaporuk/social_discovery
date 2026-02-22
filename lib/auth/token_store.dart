import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenPair {
  final String accessToken;
  final String refreshToken;

  const TokenPair({
    required this.accessToken,
    required this.refreshToken,
  });

  Map<String, dynamic> toJson() => {
    'accessToken': accessToken,
    'refreshToken': refreshToken,
  };

  static TokenPair fromJson(Map<String, dynamic> json) => TokenPair(
    accessToken: json['accessToken'] as String,
    refreshToken: json['refreshToken'] as String,
  );
}

class TokenStore {
  static const _kStorageKey = 'auth_tokens';

  // Secure storage не поддерживается на Web, поэтому fallback.
  final FlutterSecureStorage _secure = const FlutterSecureStorage();

  Future<TokenPair?> load() async {
    final raw = await _readRaw();
    if (raw == null || raw.isEmpty) return null;
    try {
      return TokenPair.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> save(TokenPair tokens) async {
    final raw = jsonEncode(tokens.toJson());
    await _writeRaw(raw);
  }

  Future<void> clear() async {
    await _deleteRaw();
  }

  Future<String?> _readRaw() async {
    if (kIsWeb) {
      final sp = await SharedPreferences.getInstance();
      return sp.getString(_kStorageKey);
    }
    return _secure.read(key: _kStorageKey);
  }

  Future<void> _writeRaw(String value) async {
    if (kIsWeb) {
      final sp = await SharedPreferences.getInstance();
      await sp.setString(_kStorageKey, value);
      return;
    }
    await _secure.write(key: _kStorageKey, value: value);
  }

  Future<void> _deleteRaw() async {
    if (kIsWeb) {
      final sp = await SharedPreferences.getInstance();
      await sp.remove(_kStorageKey);
      return;
    }
    await _secure.delete(key: _kStorageKey);
  }
}
