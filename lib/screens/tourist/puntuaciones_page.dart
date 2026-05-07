import 'package:flutter/material.dart';
import '../../config/colors.dart';

class PuntuacionesPage extends StatefulWidget {
  const PuntuacionesPage({super.key});

  @override
  State<PuntuacionesPage> createState() => _PuntuacionesPageState();
}

class _PuntuacionesPageState extends State<PuntuacionesPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.18,
              child: Image.asset('assets/images/imagen2.png', fit: BoxFit.cover),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: AnimatedBuilder(
                    animation: _animation,
                    builder: (context, _) => _buildPodium(_animation.value),
                  ),
                ),
                _buildMyRow(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFF3A0D6E),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.maybePop(context),
            child: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 18),
          ),
          const SizedBox(width: 8),
          const Text('PUNTUACIONES', style: TextStyle(
            fontSize: 20, fontWeight: FontWeight.w600,
            color: AppColors.textPrimary, letterSpacing: 0.5,
            fontFamily: 'Fredoka',
          )),
          const Spacer(),
          const Icon(Icons.search, color: AppColors.accentLight, size: 22),
        ],
      ),
    );
  }

  Widget _buildPodium(double progress) {
    const double h1st = 380.0;
    const double h2nd = 240.0;
    const double h3rd = 180.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _AnimatedBar(progress: progress, barHeight: h2nd, score: '246',
            label: 'Lugares\ndescubiertos', barColor: const Color(0xFF3A1A6B),
            borderColor: AppColors.accentLight, avatarColor: const Color(0xFFAAAAAA),
            crownEmoji: '🥈', rank: 2),
          const SizedBox(width: 12),
          _AnimatedBar(progress: progress, barHeight: h1st, score: '316',
            label: 'Lugares\ndescubiertos', barColor: AppColors.magenta,
            borderColor: AppColors.magenta, avatarColor: Colors.white,
            crownEmoji: '🥇', rank: 1),
          const SizedBox(width: 12),
          _AnimatedBar(progress: progress, barHeight: h3rd, score: '189',
            label: 'Lugares\ndescubiertos', barColor: const Color(0xFF3A1A6B),
            borderColor: const Color(0xFFCD7F32), avatarColor: const Color(0xFFCD7F32),
            crownEmoji: '🥉', rank: 3),
        ],
      ),
    );
  }

  Widget _buildMyRow() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: const BoxDecoration(color: Color(0xFFCCCCCC), shape: BoxShape.circle),
            child: const Icon(Icons.person, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('115', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.bg)),
              Text('MANU (Yo)', style: TextStyle(fontSize: 12, color: Color(0xFF555555), fontWeight: FontWeight.w500, fontFamily: 'BaloTammudu2')),
            ],
          ),
          const Spacer(),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('316', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.bg)),
              Text('Lugares\ndescubiertos', textAlign: TextAlign.right,
                style: TextStyle(fontSize: 10, color: Color(0xFF777777), fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
            ],
          ),
        ],
      ),
    );
  }
}

class _AnimatedBar extends StatelessWidget {
  final double progress;
  final double barHeight;
  final String score;
  final String label;
  final Color barColor;
  final Color borderColor;
  final Color avatarColor;
  final String crownEmoji;
  final int rank;

  const _AnimatedBar({
    required this.progress, required this.barHeight, required this.score,
    required this.label, required this.barColor, required this.borderColor,
    required this.avatarColor, required this.crownEmoji, required this.rank,
  });

  @override
  Widget build(BuildContext context) {
    final animatedHeight = barHeight * progress;
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Opacity(
            opacity: progress,
            child: Column(
              children: [
                Text(crownEmoji, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 6),
                Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    color: avatarColor.withOpacity(0.2),
                    shape: BoxShape.circle,
                    border: Border.all(color: borderColor, width: 2.5),
                  ),
                  child: Icon(Icons.person, color: avatarColor, size: 24),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Container(
            height: animatedHeight,
            decoration: BoxDecoration(
              color: barColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10), topRight: Radius.circular(10),
              ),
              border: Border.all(color: borderColor.withOpacity(0.4), width: 1),
            ),
            child: progress > 0.7
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(score, style: TextStyle(
                        fontSize: rank == 1 ? 26 : 20,
                        fontWeight: FontWeight.w800, color: Colors.white,
                      )),
                      Text(label, textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 9, color: Colors.white70, height: 1.3, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
