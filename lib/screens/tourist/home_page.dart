import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../welcome/bienvenida_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const _img = 'assets/images/imagen1.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              _buildFeaturedCard(),
              _buildSectionTitle('Murales recientes'),
              _buildGrid2([
                _ArtCardData('Centro histórico', _img),
                _ArtCardData('Col. García Ginerés', _img),
              ]),
              _buildSectionTitle('Graffiti urbano'),
              _buildGrid3([
                _ArtCardData('Mercado', _img),
                _ArtCardData('Pasaje 60', _img),
                _ArtCardData('MACAY', _img),
              ]),
              _buildSectionTitle('Arte secreto'),
              _buildGrid2([
                _ArtCardData('Barrio Santa Ana', _img),
                _ArtCardData('Parque Zoológico', _img),
              ]),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MUNDO', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800,
                color: AppColors.accentLight, height: 1.1, letterSpacing: -0.5,
              , fontFamily: 'Fredoka')),
              Text('PLANO', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w800,
                color: AppColors.accentLight, height: 1.1, letterSpacing: -0.5,
              , fontFamily: 'Fredoka')),
            ],
          ),
          GestureDetector(
            onTap: () => Navigator.pushAndRemoveUntil(context,
              MaterialPageRoute(builder: (_) => const BienvenidaPage()),
              (_) => false,
            ),
            child: Container(
              width: 36, height: 36,
              decoration: const BoxDecoration(color: AppColors.bg3, shape: BoxShape.circle),
              child: const Icon(Icons.person_outline, color: AppColors.accentLight, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: Image.asset(
              _img,
              width: 130,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Arte urbano cerca de ti',
                    style: TextStyle(fontSize: 11, color: AppColors.textMuted, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
                  const SizedBox(height: 8),
                  _barRow('Murales', 0.85),
                  _barRow('Graffiti', 0.62),
                  _barRow('Instalaciones', 0.40),
                  _barRow('Stencil', 0.28),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _barRow(String label, double value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          SizedBox(
            width: 70,
            child: Text(label,
              style: TextStyle(fontSize: 9, color: AppColors.textMuted, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: LinearProgressIndicator(
                value: value,
                backgroundColor: AppColors.bg3,
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.magenta),
                minHeight: 4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      child: Text(title, style: TextStyle(
        fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary,
      , fontFamily: 'Fredoka')),
    );
  }

  Widget _buildGrid2(List<_ArtCardData> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: items.asMap().entries.map((e) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: e.key < items.length - 1 ? 10 : 0),
            child: _ArtCard(data: e.value, aspectRatio: 4 / 3),
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildGrid3(List<_ArtCardData> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: items.asMap().entries.map((e) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: e.key < items.length - 1 ? 8 : 0),
            child: _ArtCard(data: e.value, aspectRatio: 1),
          ),
        )).toList(),
      ),
    );
  }
}

class _ArtCardData {
  final String label;
  final String imageAsset;
  const _ArtCardData(this.label, this.imageAsset);
}

class _ArtCard extends StatelessWidget {
  final _ArtCardData data;
  final double aspectRatio;
  const _ArtCard({required this.data, required this.aspectRatio});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: AspectRatio(
              aspectRatio: aspectRatio,
              child: Image.asset(
                data.imageAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
            child: Text(data.label,
              style: TextStyle(fontSize: 10, color: AppColors.textMuted, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}