import 'package:flutter/material.dart';
import '../../widgets/mapa_widget.dart';

class MapaPage extends StatelessWidget {
  const MapaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const MapaWidget(modoArtista: false);
  }
}