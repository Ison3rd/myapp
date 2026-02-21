import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/theme_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.8, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
  }

  void _toggleSideButton() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (_isExpanded) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isDark = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.oswald(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              _buildSectionHeader(context, 'Appearance'),
              Card(
                elevation: 0,
                color: colorScheme.surfaceContainerHighest.withAlpha(77),
                child: SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: Text('Dark Mode', style: GoogleFonts.roboto(fontWeight: FontWeight.w500)),
                  subtitle: const Text('Toggle the app theme'),
                  value: isDark,
                  onChanged: (bool value) => themeProvider.toggleTheme(),
                ),
              ),
              const SizedBox(height: 24),
              _buildSectionHeader(context, 'Account'),
              _buildListTile(Icons.person_outline, 'Profile Settings', 'Manage your personal info'),
              _buildListTile(Icons.notifications_none_outlined, 'Notifications', 'Alerts and updates'),
              _buildListTile(Icons.security_outlined, 'Security', 'Password and 2FA'),
              const SizedBox(height: 24),
              _buildSectionHeader(context, 'About'),
              _buildListTile(Icons.info_outline, 'Help & Support', 'Get assistance'),
              _buildListTile(Icons.policy_outlined, 'Privacy Policy', 'Data usage details'),
            ],
          ),
          
          // Animated Side Button
          Positioned(
            right: 0,
            top: MediaQuery.of(context).size.height * 0.3,
            child: Row(
              children: [
                GestureDetector(
                  onTap: _toggleSideButton,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12),
                      ),
                    ),
                    child: Icon(
                      _isExpanded ? Icons.chevron_right : Icons.chevron_left,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
                SlideTransition(
                  position: _slideAnimation,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: _isExpanded ? 120 : 0,
                    height: 50,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(26),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Center(
                      child: _isExpanded ? Text(
                        'Quick Action',
                        style: GoogleFonts.roboto(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ) : const SizedBox.shrink(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.roboto(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildListTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: GoogleFonts.roboto(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: GoogleFonts.roboto(fontSize: 12)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}