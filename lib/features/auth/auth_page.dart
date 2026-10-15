import 'package:flutter/material.dart';
import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../theme/verse_palette.dart';

/// Unified login and registration page. All new signups receive the 'player' role.
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  // Controls form state and prevents duplicate submissions.
  bool _isLogin = true;
  bool _obscurePassword = true;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || !_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;
    setState(() => _isSubmitting = true);

    try {
      if (_isLogin) {
        await ProgressBox.logIn(email: email, password: password);
      } else {
        // Standard signup: automatically assigns 'player' role
        await ProgressBox.signUp(
          name: _nameController.text.trim(),
          email: email,
          password: password,
        );
      }
    } on AuthException catch (error) {
      _showError(error.message);
    } catch (error, stackTrace) {
      debugPrint('Authentication failed: $error\n$stackTrace');
      _showError('Could not complete authentication. Please try again.');
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _selectSavedAccount(PlayerModel player) {
    setState(() {
      _isLogin = true;
      _emailController.text = player.email;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected ${player.name}. Enter password to log in.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: VersePalette.panel,
      labelStyle: const TextStyle(color: VersePalette.mutedInk),
      prefixIconColor: VersePalette.cyan,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: VersePalette.cyan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final savedAccounts = ProgressBox.allSavedPlayers;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        color: VersePalette.red,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.bolt,
                        color: VersePalette.ink,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'ByteQuest Zambia',
                      style: TextStyle(
                        color: VersePalette.ink,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _isLogin
                          ? 'Welcome back, Player.'
                          : 'Create your player profile.',
                      style: const TextStyle(
                        color: VersePalette.mutedInk,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (savedAccounts.isNotEmpty) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Row(
                          children: const [
                            Icon(Icons.people_alt_outlined,
                                size: 18, color: VersePalette.cyan),
                            SizedBox(width: 6),
                            Text(
                              'Saved Accounts on Device',
                              style: TextStyle(
                                color: VersePalette.ink,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 76,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: savedAccounts.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final player = savedAccounts[index];
                            final isSelected =
                                _emailController.text.trim().toLowerCase() ==
                                    player.email.trim().toLowerCase();
                            return InkWell(
                              onTap: () => _selectSavedAccount(player),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? VersePalette.panelHighlight
                                      : VersePalette.panel,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? VersePalette.cyan
                                        : VersePalette.violet.withValues(alpha: 0.4),
                                    width: isSelected ? 2 : 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: VersePalette.navy,
                                      foregroundColor: VersePalette.cyan,
                                      child: Text(
                                        player.name.isEmpty
                                            ? '?'
                                            : player.name[0].toUpperCase(),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              player.name,
                                              style: const TextStyle(
                                                color: VersePalette.ink,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 13,
                                              ),
                                            ),
                                            if (player.isAdmin) ...[
                                              const SizedBox(width: 4),
                                              const Icon(
                                                Icons.admin_panel_settings,
                                                size: 14,
                                                color: VersePalette.gold,
                                              ),
                                            ],
                                          ],
                                        ),
                                        Text(
                                          player.isAdmin
                                              ? 'Teacher/Admin'
                                              : 'Lvl ${player.level} • ${player.xp} XP',
                                          style: TextStyle(
                                            color: player.isAdmin
                                                ? VersePalette.gold
                                                : VersePalette.mutedInk,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 20),
                    ],

                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: VersePalette.navy,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          _AuthTab(
                            label: 'Log in',
                            selected: _isLogin,
                            onTap: () => setState(() => _isLogin = true),
                          ),
                          _AuthTab(
                            label: 'Sign up',
                            selected: !_isLogin,
                            onTap: () => setState(() => _isLogin = false),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!_isLogin) ...[
                      TextFormField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        style: const TextStyle(color: VersePalette.ink),
                        decoration: _fieldDecoration(
                          label: 'Full Name',
                          icon: Icons.person_outline,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Enter your full name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      style: const TextStyle(color: VersePalette.ink),
                      decoration: _fieldDecoration(
                        label: 'Email address',
                        icon: Icons.mail_outline,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Enter your email address';
                        }
                        if (!RegExp(
                          r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                        ).hasMatch(value.trim())) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _submit(),
                      style: const TextStyle(color: VersePalette.ink),
                      decoration: _fieldDecoration(
                        label: 'Password',
                        icon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          tooltip: _obscurePassword
                              ? 'Show password'
                              : 'Hide password',
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Enter your password';
                        }
                        if (value.length < 6) {
                          return 'Use at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    if (_isLogin)
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {},
                          child: const Text('Forgot password?'),
                        ),
                      )
                    else
                      const SizedBox(height: 18),
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _isSubmitting ? null : _submit,
                        icon: Icon(
                          _isLogin ? Icons.login : Icons.person_add_alt_1,
                        ),
                        label: Text(
                          _isSubmitting
                              ? 'Please wait...'
                              : _isLogin
                              ? 'Log in to ByteQuest'
                              : 'Create account',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: VersePalette.red,
                          foregroundColor: VersePalette.ink,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Offline storage active • Player progress saved on device.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: VersePalette.mutedInk,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthTab extends StatelessWidget {
  // A small animated tab lets the player switch between login and signup.
  const _AuthTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? VersePalette.violet : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? VersePalette.ink : VersePalette.mutedInk,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
