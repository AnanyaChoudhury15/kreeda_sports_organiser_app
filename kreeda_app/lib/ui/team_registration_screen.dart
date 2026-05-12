import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../state/auth_state.dart';

class TeamRegistrationScreen extends StatefulWidget {
  const TeamRegistrationScreen({super.key});

  @override
  State<TeamRegistrationScreen> createState() => _TeamRegistrationScreenState();
}

class _TeamRegistrationScreenState extends State<TeamRegistrationScreen> {
  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _villageController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  String _selectedSport = 'Cricket';
  bool _isLoading = false;

  @override
  void dispose() {
    _teamNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _villageController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final teamName = _teamNameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (teamName.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all required fields')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      await context.read<AuthState>().registerTeam(email, password, teamName);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful! Please check your email to verify your account.')),
        );
        context.go('/login');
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
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surfaceContainerLowest,
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      'assets/images/registration_football.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: const BoxDecoration(
                        color: AppTheme.primary,
                        border: Border(
                          top: BorderSide(color: AppTheme.onBackground, width: 2),
                          right: BorderSide(color: AppTheme.onBackground, width: 2),
                        ),
                      ),
                      child: Text(
                        'JOIN THE LEAGUE',
                        style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.onPrimary),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            Text(
              'TEAM REGISTRATION',
              style: theme.textTheme.displayMedium?.copyWith(color: AppTheme.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Build your legacy. Register your squad for the upcoming season.',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
            ),
            const SizedBox(height: 24),
            
            // Team Name
            _buildInputLabel(theme, 'TEAM NAME *'),
            TextField(
              controller: _teamNameController,
              decoration: const InputDecoration(hintText: 'ENTER SQUAD NAME'),
              style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
            ),
            const SizedBox(height: 16),

            // Email
            _buildInputLabel(theme, 'EMAIL *'),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                hintText: 'TEAM EMAIL ADDRESS',
                prefixIcon: Icon(Icons.email, color: AppTheme.onSurfaceVariant),
              ),
              style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
            ),
            const SizedBox(height: 16),

            // Password
            _buildInputLabel(theme, 'ACCESS CODE (PASSWORD) *'),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'CREATE A PASSWORD',
                prefixIcon: Icon(Icons.lock, color: AppTheme.onSurfaceVariant),
              ),
              style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
            ),
            const SizedBox(height: 16),
            
            // Primary Sport
            _buildInputLabel(theme, 'PRIMARY SPORT'),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surfaceContainer,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedSport,
                  isExpanded: true,
                  dropdownColor: AppTheme.surfaceContainer,
                  icon: const Icon(Icons.expand_more, color: AppTheme.onBackground),
                  style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedSport = newValue!;
                    });
                  },
                  items: <String>['Cricket', 'Volleyball', 'Kabaddi', 'Kho-Kho']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            
            // Village Name
            _buildInputLabel(theme, 'VILLAGE NAME'),
            TextField(
              controller: _villageController,
              decoration: const InputDecoration(
                hintText: 'VILLAGE OR DISTRICT',
                prefixIcon: Icon(Icons.location_on, color: AppTheme.onSurfaceVariant),
              ),
              style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
            ),
            const SizedBox(height: 16),
            
            // Contact Number
            _buildInputLabel(theme, 'CONTACT NUMBER'),
            TextField(
              controller: _contactController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                hintText: '+91 00000-00000',
                prefixIcon: Icon(Icons.call, color: AppTheme.onSurfaceVariant),
              ),
              style: theme.textTheme.bodyLarge?.copyWith(color: AppTheme.onSurface),
            ),
            const SizedBox(height: 24),
            
            // Terms Notice
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: AppTheme.onBackground, width: 2),
                color: AppTheme.surfaceContainerLowest,
              ),
              child: Row(
                children: [
                  Icon(Icons.verified_user, color: theme.colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'By completing registration, you agree to the village sports council\'s fair-play guidelines and safety regulations.',
                      style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            
            // Action Primary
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
                onPressed: _isLoading ? null : _handleRegister,
                child: _isLoading 
                    ? const CircularProgressIndicator(color: AppTheme.onBackground)
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text('COMPLETE REGISTRATION'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(ThemeData theme, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(color: const Color(0xFF6bff8f)),
      ),
    );
  }
}
