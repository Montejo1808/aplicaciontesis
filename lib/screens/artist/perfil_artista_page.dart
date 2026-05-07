import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../welcome/bienvenida_page.dart';

class PerfilArtistaPage extends StatelessWidget {
  const PerfilArtistaPage({super.key});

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
              _buildHero(),
              _buildBio(),
              const Divider(color: AppColors.bg3),
              _buildRedes(),
              const Divider(color: AppColors.bg3),
              _buildSectionTitle('Especialidades'),
              _buildTags(),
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
          const Text('MI PERFIL', style: TextStyle(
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
            child: const Text('Salir', style: TextStyle(
              fontSize: 13, color: AppColors.accentLight,
              fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildHero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Row(
        children: [
          Container(
            width: 60, height: 60,
            decoration: const BoxDecoration(color: AppColors.bg3, shape: BoxShape.circle),
            child: const Center(child: Text('🎨', style: TextStyle(fontSize: 28))),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Artista', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary,
              )),
              Text('Muralista · Mérida, Yucatán', style: TextStyle(
                fontSize: 12, color: AppColors.accentLight,
                fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
              )),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBio() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Text(
        'Artista visual especializado en arte urbano y murales. Mi trabajo explora la identidad cultural de Yucatán a través del espacio público.',
        style: TextStyle(fontSize: 12, color: AppColors.textMuted, height: 1.6,
          fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildRedes() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Redes y portafolio', style: TextStyle(
            fontSize: 12, fontWeight: FontWeight.w600,
            color: AppColors.accentLight, letterSpacing: 0.5,
            fontFamily: 'Fredoka',
          )),
          const SizedBox(height: 10),
          _RedRow(icon: Icons.language, label: 'artista.com'),
          _RedRow(icon: Icons.camera_alt_outlined, label: '@artista_mx'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Text(title, style: const TextStyle(
        fontSize: 12, fontWeight: FontWeight.w600,
        color: AppColors.accentLight, letterSpacing: 0.5,
        fontFamily: 'Fredoka',
      )),
    );
  }

  Widget _buildTags() {
    final tags = ['Mural', 'Stencil', 'Graffiti'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8, runSpacing: 8,
        children: tags.map((t) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.accent.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.accent, width: 1),
          ),
          child: Text(t, style: const TextStyle(
            fontSize: 12, color: AppColors.accentLight, fontWeight: FontWeight.w500,
            fontFamily: 'BaloTammudu2',
          )),
        )).toList(),
      ),
    );
  }
}

class _RedRow extends StatelessWidget {
  final IconData icon;
  final String label;
  const _RedRow({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textMuted, size: 16),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(
            fontSize: 13, color: AppColors.textMuted,
            fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
          )),
        ],
      ),
    );
  }
}
