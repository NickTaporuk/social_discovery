import 'package:flutter/material.dart';

import 'flutter_flow/flutter_flow_theme.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';

import 'pages/home_widget.dart';
import 'pages/login_page_widget.dart';
import 'pages/register_page_widget.dart';

import 'auth/auth_repository.dart';
import 'auth/token_store.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  runApp(const SocialDiscoveryApp());
}

class SocialDiscoveryApp extends StatelessWidget {
  const SocialDiscoveryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Discovery',
      debugShowCheckedModeBanner: false,
      theme: FlutterFlowTheme.theme,
      // home: const AuthGate(),
      home: const HomeWidget(),
      routes: {
        HomeWidget.routePath: (_) => const HomeWidget(),
        LoginPageWidget.routePath: (_) => const LoginPageWidget(),
        RegisterPageWidget.routePath: (_) => const RegisterPageWidget(),
      },
    );
  }
}

/// Gate, который решает: Home или Login.
/// На шаге с gRPC здесь будет tryValidateSession() через GetMe().
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final TokenStore _tokenStore;
  late final AuthRepository _auth;

  @override
  void initState() {
    super.initState();
    _tokenStore = TokenStore();
    _auth = AuthRepository(tokenStore: _tokenStore);
  }

  Future<String> _resolveStartRoute() async {
    final tokens = await _tokenStore.load();
    if (tokens == null) return LoginPageWidget.routePath;

    final ok = await _auth.tryValidateSession(); // пока stub
    if (!ok) {
      await _tokenStore.clear();
      return LoginPageWidget.routePath;
    }

    return HomeWidget.routePath;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String>(
      future: _resolveStartRoute(),
      builder: (context, snap) {
        if (!snap.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Redirect without back stack
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.of(context).pushNamedAndRemoveUntil(
            snap.data!,
                (_) => false,
          );
        });

        return const Scaffold(body: SizedBox.shrink());
      },
    );
  }
}
