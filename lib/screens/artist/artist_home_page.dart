import 'package:flutter/material.dart';
import '../../config/colors.dart';

class ArtistHomePage extends StatelessWidget {
  const ArtistHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              _buildStatsRow(),
              _buildSectionTitle('Mis obras publicadas'),
              _buildMyWorks(),
              _buildSectionTitle('Estadísticas'),
              _buildStatsCard(),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hola, Artista 👋', style: TextStyle(
                fontSize: 13, color: AppColors.textMuted,
              )),
              Text('MI ESTUDIO', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800,
                color: AppColors.accentLight, letterSpacing: -0.5,
              , fontFamily: 'Fredoka')),
            ],
          ),
          Container(
            width: 36, height: 36,
            decoration: const BoxDecoration(color: AppColors.bg3, shape: BoxShape.circle),
            child: const Icon(Icons.notifications_outlined, color: AppColors.accentLight, size: 20),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card, borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          _StatChip(value: '8', label: 'Obras\npublicadas'),
          _divider(),
          _StatChip(value: '1.2k', label: 'Visitas\ntotales'),
          _divider(),
          _StatChip(value: '4.8⭐', label: 'Calificación\npromedio'),
        ],
      ),
    );
  }

  Widget _divider() => Container(
    width: 1, height: 36, margin: const EdgeInsets.symmetric(horizontal: 8),
    color: AppColors.bg3,
  );

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(title, style: TextStyle(
        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
      , fontFamily: 'Fredoka')),
    );
  }

  Widget _buildMyWorks() {
    final works = [
      _WorkData('🏙️', 'Mural Calle 60', 'Mural', '324 visitas', true),
      _WorkData('🌺', 'Serie Yucatán', 'Stencil', '188 visitas', true),
      _WorkData('👁️', 'El Observador', 'Graffiti', '97 visitas', false),
    ];
    return Column(
      children: works.map((w) => _WorkCard(data: w)).toList(),
    );
  }

  Widget _buildStatsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card, borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Visitas esta semana', style: TextStyle(
            fontSize: 12, color: AppColors.textMuted,
          , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Bar('L', 0.3),
              _Bar('M', 0.6),
              _Bar('M', 0.4),
              _Bar('J', 0.8),
              _Bar('V', 1.0),
              _Bar('S', 0.7),
              _Bar('D', 0.5),
            ],
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final String day;
  final double value;
  const _Bar(this.day, this.value);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 24,
          height: 80 * value,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.accent, AppColors.magenta],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 6),
        Text(day, style: TextStyle(fontSize: 10, color: AppColors.textMuted, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final String value;
  final String label;
  const _StatChip({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value, style: TextStyle(
            fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.accentLight,
          , fontFamily: 'Fredoka')),
          const SizedBox(height: 2),
          Text(label, textAlign: TextAlign.center, style: TextStyle(
            fontSize: 9, color: AppColors.textMuted, height: 1.3,
          , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

class _WorkData {
  final String emoji;
  final String title;
  final String type;
  final String visits;
  final bool visible;
  const _WorkData(this.emoji, this.title, this.type, this.visits, this.visible);
}

class _WorkCard extends StatelessWidget {
  final _WorkData data;
  const _WorkCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.card, borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(color: AppColors.bg3, borderRadius: BorderRadius.circular(10)),
            child: Center(child: Text(data.emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title, style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
                , fontFamily: 'BaloTammudu2')),
                Text('${data.type} · ${data.visits}', style: TextStyle(
                  fontSize: 11, color: AppColors.textMuted,
                , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: data.visible ? AppColors.accent.withOpacity(0.2) : AppColors.bg3,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              data.visible ? 'Visible' : 'Borrador',
              style: TextStyle(
                fontSize: 10,
                color: data.visible ? AppColors.accentLight : AppColors.textMuted,
                fontWeight: FontWeight.w600,
              , fontFamily: 'BaloTammudu2'),
            ),
          ),
        ],
      ),
    );
  }
}
