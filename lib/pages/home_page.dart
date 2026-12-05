import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.softLilac,
              AppTheme.canvasWhite,
              Colors.white,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Editorial Purple Brand Hero Card
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 36,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.deepIndigo,
                            AppTheme.primaryViolet,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color:
                                AppTheme.primaryViolet.withValues(alpha: 0.28),
                            blurRadius: 24,
                            offset: const Offset(0, 12),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 78,
                            height: 78,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.3),
                                width: 1.5,
                              ),
                            ),
                            child: const Icon(
                              Icons.shopping_bag_outlined,
                              color: Colors.white,
                              size: 38,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'SOLINÉ',
                            style: GoogleFonts.cormorantGaramond(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 6,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'BOUTIQUE BAG ATELIER',
                            style: GoogleFonts.plusJakartaSans(
                              color: AppTheme.softLilac,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 2.6,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Curated bag styling, bespoke personalization, and signature care services crafted for unique statements.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.plusJakartaSans(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Chic Atelier Highlights
                    const Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _FeatureChip(
                          icon: Icons.auto_awesome_outlined,
                          label: 'Custom Charms',
                        ),
                        _FeatureChip(
                          icon: Icons.cleaning_services_outlined,
                          label: 'Bag Spa',
                        ),
                        _FeatureChip(
                          icon: Icons.diamond_outlined,
                          label: 'VIP Drops',
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // Welcome prompt
                    Text(
                      'Welcome to Your Atelier',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.deepIndigo,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Sign in or create an account to manage Soliné boutique services.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.mutedMauve,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Required Button 1: New User Account
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      icon: const Icon(Icons.person_add_alt_1_outlined),
                      label: const Text('New User Account'),
                    ),

                    const SizedBox(height: 14),

                    // Required Button 2: Login
                    OutlinedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/login');
                      },
                      icon: const Icon(Icons.login_rounded),
                      label: const Text('Login'),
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

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppTheme.softLilac,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.lilacBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppTheme.primaryViolet),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.deepIndigo,
            ),
          ),
        ],
      ),
    );
  }
}
