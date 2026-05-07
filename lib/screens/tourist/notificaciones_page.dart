import 'package:flutter/material.dart';
import '../../config/colors.dart';

class NotificacionesPage extends StatelessWidget {
  const NotificacionesPage({super.key});

  static const _notifs = [
    _NotifData('Te recomendamos un nuevo tour por varios lugares artísticos', false),
    _NotifData('Te recomendamos un nuevo tour por varios lugares artísticos', true),
    _NotifData('Nueva obra registrada en la ciudad', null),
    _NotifData('Te recomendamos un nuevo tour por varios lugares artísticos', false),
    _NotifData('Te recomendamos un nuevo tour por varios lugares artísticos', true),
    _NotifData('Nueva obra registrada en la ciudad', null),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 14, 16, 10),
              child: Text('NOTIFICACIONES', style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.w600,
                color: AppColors.textPrimary, letterSpacing: 0.5,
                fontFamily: 'Fredoka',
              )),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                itemCount: _notifs.length,
                itemBuilder: (ctx, i) => _NotifBubble(data: _notifs[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotifData {
  final String text;
  final bool? right;
  const _NotifData(this.text, this.right);
}

class _NotifBubble extends StatelessWidget {
  final _NotifData data;
  const _NotifBubble({required this.data});

  @override
  Widget build(BuildContext context) {
    CrossAxisAlignment align;
    if (data.right == null) {
      align = CrossAxisAlignment.center;
    } else if (data.right!) {
      align = CrossAxisAlignment.end;
    } else {
      align = CrossAxisAlignment.start;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: align,
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 240),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
            child: Text(data.text, style: const TextStyle(
              fontSize: 12, color: AppColors.bg, height: 1.4,
              fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
            )),
          ),
        ],
      ),
    );
  }
}
