import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../welcome/bienvenida_page.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              _buildProfileHero(),
              const Divider(color: AppColors.bg3, thickness: 1),
              _buildSectionTitle('Trofeos'),
              _buildTrophies(),
              const Divider(color: AppColors.bg3, thickness: 1),
              _buildSectionTitle('Arte urbano'),
              _buildStickerGrid(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        children: [
          const Text('PERFIL', style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w600,
            color: AppColors.textPrimary, letterSpacing: 0.5,
            fontFamily: 'Fredoka',
          )),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (_) => const BienvenidaPage()),
              (_) => false,
            ),
            child: const Text('Salir', style: TextStyle(fontSize: 13, color: AppColors.accentLight, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHero() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52, height: 52,
            decoration: const BoxDecoration(color: AppColors.bg3, shape: BoxShape.circle),
            child: const Center(child: Text('👤', style: TextStyle(fontSize: 22))),
          ),
          const SizedBox(height: 10),
          const Text('Manubb', style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
          )),
          const Text('Explorador empedernido', style: TextStyle(
            fontSize: 12, color: AppColors.accentLight,
            fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
      child: Text(title, style: const TextStyle(
        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
        fontFamily: 'Fredoka',
      )),
    );
  }

  Widget _buildTrophies() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _TrophyCard(number: '20', label: 'Lugares\ndescubiertos'),
          const SizedBox(width: 8),
          _TrophyCard(number: '250', label: 'Lugares\nsecretos'),
          const SizedBox(width: 8),
          _TrophyCard(number: '2', label: 'Lugares\nraros'),
        ],
      ),
    );
  }

  Widget _buildStickerGrid() {
    final stickers = ['🎭', '🧱', '✏️', '🌆'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.count(
        crossAxisCount: 2, shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 4 / 3,
        children: stickers.map((s) => Container(
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12)),
          child: Center(child: Text(s, style: const TextStyle(fontSize: 36))),
        )).toList(),
      ),
    );
  }
}

class _TrophyCard extends StatelessWidget {
  final String number;
  final String label;
  const _TrophyCard({required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Text(number, style: const TextStyle(
              fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
            )),
            const SizedBox(height: 2),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(
              fontSize: 9, color: AppColors.textMuted, height: 1.3,
              fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
            )),
          ],
        ),
      ),
    );
  }
}
