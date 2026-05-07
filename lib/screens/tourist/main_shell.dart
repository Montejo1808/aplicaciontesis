import 'package:flutter/material.dart';
import '../../config/colors.dart';
import 'home_page.dart';
import 'perfil_page.dart';
import 'puntuaciones_page.dart';
import 'notificaciones_page.dart';
import 'mapa_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 1;

  final List<Widget> _pages = const [
    PuntuacionesPage(),
    HomePage(),
    MapaPage(),
    NotificacionesPage(),
    PerfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildNavBar(),
    );
  }

  Widget _buildNavBar() {
    return Container(
      height: 64,
      decoration: const BoxDecoration(
        color: AppColors.bg2,
        border: Border(top: BorderSide(color: AppColors.navBorder, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(0, Icons.emoji_events_outlined, Icons.emoji_events),
          _navItem(1, Icons.home_outlined, Icons.home),
          _navItem(2, Icons.location_on_outlined, Icons.location_on),
          _navItem(3, Icons.notifications_outlined, Icons.notifications),
          _navItem(4, Icons.info_outline, Icons.info),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, IconData activeIcon) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Icon(
          isActive ? activeIcon : icon,
          color: isActive ? AppColors.accentLight : AppColors.textMuted,
          size: 24,
        ),
      ),
    );
  }
}
