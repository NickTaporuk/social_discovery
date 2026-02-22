import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:social_discovery/flutter_flow/flutter_flow_theme.dart';
import 'package:social_discovery/flutter_flow/flutter_flow_widgets.dart';

import '../auth/auth_repository.dart';
import '../auth/token_store.dart';
import 'home_widget.dart';
import 'register_page_widget.dart';

class LoginPageWidget extends StatefulWidget {
  const LoginPageWidget({super.key});

  static const routePath = '/login';

  @override
  State<LoginPageWidget> createState() => _LoginPageWidgetState();
}

class _LoginPageWidgetState extends State<LoginPageWidget> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  late final TokenStore _tokenStore;
  late final AuthRepository _auth;

  bool _loading = false;
  bool _rememberMe = false;
  bool _passwordVisible = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _tokenStore = TokenStore();
    _auth = AuthRepository(tokenStore: _tokenStore);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _errorText = null;
    });

    try {
      final tokens = await _auth.loginWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        deviceId: 'flutter-device',
        deviceName: 'Social Discovery',
        platform: 'macos',
      );

      // Если "Remember Me" = false, можно хранить в памяти или сделать shorter TTL.
      // Сейчас просто сохраняем в TokenStore (secure storage).
      await _tokenStore.save(tokens);

      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(
        HomeWidget.routePath,
            (_) => false,
      );
    } catch (e) {
      setState(() {
        _errorText = 'Login failed. Check email/password.';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _onForgotPassword() {
    // TODO: сделаем ResetPasswordPageWidget и добавим в routes.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Forgot password: TODO')),
    );
  }

  void _onGoogle() {
    // TODO: Google Sign-In -> ExchangeOAuthToken (gRPC)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google login: TODO')),
    );
  }

  void _onFacebook() {
    // TODO: Facebook OAuth -> ExchangeOAuthToken (gRPC)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Facebook login: TODO')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Scaffold(
      backgroundColor: theme.primaryBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 24),

                  // Title
                  Text(
                    'Welcome Back to\nSocial Discovery!',
                    style: theme.displayMedium.copyWith(
                      color: theme.primaryText,
                      height: 1.05,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Sign in your account',
                    style: theme.bodyMedium.copyWith(
                      color: theme.secondaryText,
                    ),
                  ),

                  const SizedBox(height: 28),

                  Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Email label
                        Text(
                          'Your Email',
                          style: theme.bodyMedium.copyWith(color: theme.primaryText),
                        ),
                        const SizedBox(height: 10),

                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            hintText: 'Your Email',
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: theme.neutral500, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: theme.neutral900, width: 1),
                            ),
                          ),
                          validator: (v) {
                            final s = (v ?? '').trim();
                            if (s.isEmpty) return 'Enter email';
                            if (!s.contains('@')) return 'Invalid email';
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        // Password label
                        Text(
                          'Password',
                          style: theme.bodyMedium.copyWith(color: theme.primaryText),
                        ),
                        const SizedBox(height: 10),

                        TextFormField(
                          controller: _passwordController,
                          obscureText: !_passwordVisible,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: theme.neutral500, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: theme.neutral900, width: 1),
                            ),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                              icon: Icon(
                                _passwordVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                size: 18,
                                color: theme.neutral500,
                              ),
                            ),
                          ),
                          validator: (v) {
                            if ((v ?? '').isEmpty) return 'Enter password';
                            return null;
                          },
                        ),

                        const SizedBox(height: 14),

                        // Remember + forgot row
                        Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              onChanged: (v) => setState(() => _rememberMe = v ?? false),
                            ),
                            Text(
                              'Remember Me',
                              style: theme.bodyMedium.copyWith(color: theme.primaryText),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: _onForgotPassword,
                              child: Text(
                                'Forgot Password?',
                                style: theme.bodyMedium.copyWith(color: theme.secondaryText),
                              ),
                            ),
                          ],
                        ),

                        if (_errorText != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            _errorText!,
                            style: theme.bodyMedium.copyWith(color: theme.error),
                          ),
                        ],

                        const SizedBox(height: 16),

                        // Login button (blue big)
                        FFButtonWidget(
                          onPressed: _loading ? null : _onLogin,
                          text: _loading ? 'Loading...' : 'Login',
                          options: FFButtonOptions(
                            height: 54,
                            color: theme.primary,
                            textStyle: theme.titleLarge.copyWith(
                              color: theme.primaryBackground, // white on blue
                            ),
                            borderRadius: BorderRadius.circular(10),
                            elevation: 0,
                            borderSide: BorderSide(color: Colors.transparent, width: 1),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Divider "Instant Login"
                        Row(
                          children: [
                            Expanded(child: Divider(color: theme.neutral100, thickness: 1)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                'Instant Login',
                                style: theme.bodyMedium.copyWith(color: theme.secondaryText),
                              ),
                            ),
                            Expanded(child: Divider(color: theme.neutral100, thickness: 1)),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Social buttons row
                        Row(
                          children: [
                            Expanded(
                              child: _SocialOutlineButton(
                                text: 'Continue with...',
                                icon: const FaIcon(FontAwesomeIcons.google, size: 16),
                                onTap: _onGoogle,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _SocialOutlineButton(
                                text: 'Continue with...',
                                icon: const FaIcon(FontAwesomeIcons.facebookF, size: 16),
                                onTap: _onFacebook,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 26),

                        // Register link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don’t have any account? ",
                              style: theme.bodyMedium.copyWith(color: theme.secondaryText),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.pushNamed(context, RegisterPageWidget.routePath);
                              },
                              child: Text(
                                'Register',
                                style: theme.bodyMedium.copyWith(color: theme.primary),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialOutlineButton extends StatelessWidget {
  final String text;
  final Widget icon;
  final VoidCallback onTap;

  const _SocialOutlineButton({
    required this.text,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: theme.primaryBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.neutral100, width: 1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconTheme(
              data: IconThemeData(color: theme.secondaryText),
              child: icon,
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: theme.bodyMedium.copyWith(color: theme.secondaryText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
