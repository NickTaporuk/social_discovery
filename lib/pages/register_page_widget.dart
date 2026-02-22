import 'package:flutter/material.dart';

import 'package:social_discovery/flutter_flow/flutter_flow_theme.dart';
import 'package:social_discovery/flutter_flow/flutter_flow_widgets.dart';

import '../auth/auth_repository.dart';
import '../auth/token_store.dart';
import 'home_widget.dart';
import 'login_page_widget.dart';

class RegisterPageWidget extends StatefulWidget {
  const RegisterPageWidget({super.key});

  static const routePath = '/register';

  @override
  State<RegisterPageWidget> createState() => _RegisterPageWidgetState();
}

class _RegisterPageWidgetState extends State<RegisterPageWidget> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController(text: 'Nick');
  final _emailController = TextEditingController(text: 'demo@email.com');
  final _passwordController = TextEditingController(text: '111111');

  late final TokenStore _tokenStore;
  late final AuthRepository _auth;

  bool _loading = false;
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
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _errorText = null;
    });

    try {
      final tokens = await _auth.registerWithEmail(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        displayName: _nameController.text.trim(),
        deviceId: 'flutter-device',
        deviceName: 'Social Discovery',
        platform: 'macos',
      );

      await _tokenStore.save(tokens);

      if (!mounted) return;
      Navigator.of(context).pushNamedAndRemoveUntil(
        HomeWidget.routePath,
            (_) => false,
      );
    } catch (e) {
      setState(() {
        _errorText = 'Registration failed. Try another email.';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _onGoogle() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Google signup: TODO')),
    );
  }

  void _onFacebook() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Facebook signup: TODO')),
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
                  Text(
                    'Create your account',
                    style: theme.displayMedium.copyWith(
                      color: theme.primaryText,
                      height: 1.05,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Join Social Discovery',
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
                        // Name
                        Text('Display name', style: theme.bodyMedium.copyWith(color: theme.primaryText)),
                        const SizedBox(height: 10),
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            hintText: 'Your name',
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
                            if (s.isEmpty) return 'Enter your name';
                            if (s.length < 2) return 'Too short';
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        // Email
                        Text('Your Email', style: theme.bodyMedium.copyWith(color: theme.primaryText)),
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

                        // Password
                        Text('Password', style: theme.bodyMedium.copyWith(color: theme.primaryText)),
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
                            final s = (v ?? '');
                            if (s.isEmpty) return 'Enter password';
                            if (s.length < 6) return 'Min 6 characters';
                            return null;
                          },
                        ),

                        if (_errorText != null) ...[
                          const SizedBox(height: 10),
                          Text(_errorText!, style: theme.bodyMedium.copyWith(color: theme.error)),
                        ],

                        const SizedBox(height: 18),

                        // Register button
                        FFButtonWidget(
                          onPressed: _loading ? null : _onRegister,
                          text: _loading ? 'Loading...' : 'Create account',
                          options: FFButtonOptions(
                            height: 54,
                            color: theme.primary,
                            textStyle: theme.titleLarge.copyWith(
                              color: theme.primaryBackground,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            elevation: 0,
                            borderSide: const BorderSide(color: Colors.transparent, width: 1),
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

                        Row(
                          children: [
                            Expanded(
                              child: _SocialOutlineButton(
                                text: 'Continue with...',
                                icon: const Icon(Icons.g_mobiledata, size: 22),
                                onTap: _onGoogle,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _SocialOutlineButton(
                                text: 'Continue with...',
                                icon: const Icon(Icons.facebook, size: 18),
                                onTap: _onFacebook,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 26),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Already have an account? ",
                              style: theme.bodyMedium.copyWith(color: theme.secondaryText),
                            ),
                            InkWell(
                              onTap: () {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                  LoginPageWidget.routePath,
                                      (_) => false,
                                );
                              },
                              child: Text(
                                'Login',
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
