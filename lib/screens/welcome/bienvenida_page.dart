import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../models/user_session.dart';
import '../auth/login_page.dart';

class BienvenidaPage extends StatelessWidget {
  const BienvenidaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const Spacer(flex: 2),
              // Logo
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.accent, width: 2),
                ),
                child: const Center(child: Text('🗺️', style: TextStyle(fontSize: 36))),
              ),
              const SizedBox(height: 20),
              Text('MUNDO', style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.w900,
                color: AppColors.accentLight, letterSpacing: -1,
              , fontFamily: 'Fredoka')),
              Text('PLANO', style: TextStyle(
                fontSize: 32, fontWeight: FontWeight.w900,
                color: AppColors.accentLight, letterSpacing: -1,
              , fontFamily: 'Fredoka')),
              const SizedBox(height: 10),
              Text(
                'Arte urbano en tu ciudad',
                style: TextStyle(fontSize: 14, color: AppColors.textMuted),
              ),
              const Spacer(flex: 2),
              // Selección de tipo
              Text('¿Cómo quieres explorar?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary, fontFamily: 'Fredoka'),
              ),
              const SizedBox(height: 16),
              _TypeCard(
                emoji: '🧳',
                title: 'Soy Turista',
                subtitle: 'Descubre arte urbano, murales y lugares secretos',
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const LoginPage(userType: UserType.turista),
                )),
              ),
              const SizedBox(height: 12),
              _TypeCard(
                emoji: '🎨',
                title: 'Soy Artista',
                subtitle: 'Registra tus obras y comparte tu arte con el mundo',
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => const LoginPage(userType: UserType.artista),
                )),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  const _TypeCard({required this.emoji, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.bg3, width: 1),
        ),
        child: Row(
          children: [
            Container(
              width: 52, height: 52,
              decoration: BoxDecoration(color: AppColors.bg3, borderRadius: BorderRadius.circular(12)),
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
                  , fontFamily: 'Fredoka')),
                  const SizedBox(height: 3),
                  Text(subtitle, style: TextStyle(
                    fontSize: 11, color: AppColors.textMuted, height: 1.4,
                  , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: AppColors.accentLight, size: 14),
          ],
        ),
      ),
    );
  }
}
