import 'package:flutter/material.dart';
import '../../config/colors.dart';
import 'artist_home_page.dart';
import 'subir_obra_page.dart';
import 'mapa_page.dart';
import 'perfil_artista_page.dart';

class ArtistShell extends StatefulWidget {
  const ArtistShell({super.key});

  @override
  State<ArtistShell> createState() => _ArtistShellState();
}

class _ArtistShellState extends State<ArtistShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ArtistHomePage(),
    SubirObraPage(),
    MapaPageArtista(),
    PerfilArtistaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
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
          _navItem(0, Icons.dashboard_outlined, Icons.dashboard, 'Inicio'),
          _navItem(1, Icons.add_circle_outline, Icons.add_circle, 'Subir'),
          _navItem(2, Icons.location_on_outlined, Icons.location_on, 'Mapa'),
          _navItem(3, Icons.person_outline, Icons.person, 'Perfil'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, IconData activeIcon, String label) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(isActive ? activeIcon : icon,
            color: isActive ? AppColors.accentLight : AppColors.textMuted, size: 22),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(
            fontSize: 9,
            color: isActive ? AppColors.accentLight : AppColors.textMuted,
          , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
