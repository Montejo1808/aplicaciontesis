import 'package:flutter/material.dart';
import '../../widgets/mapa_widget.dart';

class MapaPageArtista extends StatelessWidget {
  const MapaPageArtista({super.key});

  @override
  Widget build(BuildContext context) {
    return const MapaWidget(modoArtista: true);
  }
}