import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../state/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _idController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final email = _idController.text.trim();
    final password = _passwordController.text.trim();
    
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<AuthState>().signInWithEmail(email, password);
      if (mounted) {
        context.go('/booking');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleGoogleLogin() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<AuthState>().signInWithGoogle();
      if (mounted && context.read<AuthState>().isAuthenticated) {
        context.go('/booking');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Google Sign-In failed: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleForgotPassword() async {
    final email = _idController.text.trim();
    if (email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email to reset password')),
      );
      return;
    }

    try {
      await context.read<AuthState>().resetPassword(email);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Password reset email sent!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sports_kabaddi, color: theme.colorScheme.primary, size: 32),
            const SizedBox(width: 8),
            Text(
              'KREEDA-ANKANA',
              style: theme.textTheme.displaySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Image
            Container(
              height: 240,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surfaceContainerLowest,
              ),
              child: Image.asset(
                'assets/images/login_kabaddi.png',
                fit: BoxFit.cover,
                color: Colors.black.withOpacity(0.2),
                colorBlendMode: BlendMode.darken,
              ),
            ),
            const SizedBox(height: 40),
            
            // Login Form
            Text(
              'TEAM LOGIN',
              style: theme.textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Enter your email and password to access your bookings and challenges.',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            
            // Email Input Field
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surface,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EMAIL',
                    style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant),
                  ),
                  TextField(
                    controller: _idController,
                    keyboardType: TextInputType.emailAddress,
                    style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.onBackground),
                    decoration: const InputDecoration(
                      hintText: 'athlete@example.com',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            // Password Input Field
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surface,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ACCESS CODE',
                    style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant),
                  ),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.onBackground),
                    decoration: const InputDecoration(
                      hintText: '••••••••',
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Primary Action
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.primary,
                    offset: const Offset(4, 4),
                  )
                ],
              ),
              child: ElevatedButton(
                onPressed: _isLoading ? null : _handleLogin,
                child: _isLoading 
                    ? const CircularProgressIndicator(color: AppTheme.onBackground)
                    : const Text('LOGIN'),
              ),
            ),
            
            const SizedBox(height: 24),
            Row(
              children: [
                const Expanded(child: Divider(color: AppTheme.onBackground, thickness: 2)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('OR CONNECT VIA', style: theme.textTheme.labelSmall),
                ),
                const Expanded(child: Divider(color: AppTheme.onBackground, thickness: 2)),
              ],
            ),
            const SizedBox(height: 24),
            
            // Social Logins
            OutlinedButton.icon(
              onPressed: _isLoading ? null : _handleGoogleLogin,
              icon: const Icon(Icons.g_mobiledata),
              label: const Text('GOOGLE'),
              style: OutlinedButton.styleFrom(
                backgroundColor: AppTheme.surfaceContainer,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
            const SizedBox(height: 40),
            
            // Footer
            const Divider(color: AppTheme.onBackground, thickness: 2),
            const SizedBox(height: 24),
            Text(
              'Representing a new squad?',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: theme.colorScheme.error,
                    offset: const Offset(4, 4),
                  )
                ],
              ),
              child: ElevatedButton(
                onPressed: () {
                  context.push('/register');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFa40217), // secondary-container
                  foregroundColor: AppTheme.onBackground,
                ),
                child: const Text('REGISTER A NEW TEAM'),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: TextButton(
                onPressed: _handleForgotPassword,
                child: Text(
                  'FORGOT ACCESS CODE?',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: const Color(0xFF6bff8f),
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
