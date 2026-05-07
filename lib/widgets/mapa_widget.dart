import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import '../config/colors.dart';

// ─── Modelo de obra de arte ───────────────────────────────────────────────────
class ObraUrbana {
  final String titulo;
  final String tipo;
  final String descripcion;
  final LatLng posicion;
  final String emoji;

  const ObraUrbana({
    required this.titulo,
    required this.tipo,
    required this.descripcion,
    required this.posicion,
    required this.emoji,
  });
}

// ─── Datos de ejemplo (Mérida, Yucatán) ──────────────────────────────────────
const List<ObraUrbana> obrasEjemplo = [
  ObraUrbana(
    titulo: 'Mural Calle 60',
    tipo: 'Mural',
    descripcion: 'Gran mural en el corazón del centro histórico de Mérida.',
    posicion: LatLng(20.9674, -89.6233),
    emoji: '🏙️',
  ),
  ObraUrbana(
    titulo: 'Stranger Things Mural',
    tipo: 'Mural',
    descripcion: 'Arte callejero icónico en el centro de Mérida.',
    posicion: LatLng(20.9700, -89.6210),
    emoji: '🎨',
  ),
  ObraUrbana(
    titulo: 'Serie Yucatán',
    tipo: 'Stencil',
    descripcion: 'Stencil inspirado en la cultura maya.',
    posicion: LatLng(20.9650, -89.6250),
    emoji: '🌺',
  ),
  ObraUrbana(
    titulo: 'El Observador',
    tipo: 'Graffiti',
    descripcion: 'Graffiti expresionista en barrio Santa Ana.',
    posicion: LatLng(20.9720, -89.6190),
    emoji: '👁️',
  ),
  ObraUrbana(
    titulo: 'Instalación MACAY',
    tipo: 'Instalación',
    descripcion: 'Instalación artística frente al museo.',
    posicion: LatLng(20.9690, -89.6240),
    emoji: '🖼️',
  ),
];

// ─── Widget principal del mapa (compartido entre turista y artista) ───────────
class MapaWidget extends StatefulWidget {
  /// Si es true, muestra el botón "Agregar obra" para artistas
  final bool modoArtista;

  const MapaWidget({super.key, this.modoArtista = false});

  @override
  State<MapaWidget> createState() => _MapaWidgetState();
}

class _MapaWidgetState extends State<MapaWidget> {
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();

  // Mérida centro por defecto
  LatLng _centro = const LatLng(20.9674, -89.6233);
  LatLng? _ubicacionUsuario;
  ObraUrbana? _obraSeleccionada;
  List<LatLng> _ruta = [];
  List<Map<String, dynamic>> _resultadosBusqueda = [];
  bool _buscando = false;
  bool _cargandoRuta = false;

  @override
  void initState() {
    super.initState();
    _obtenerUbicacion();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── Ubicación del usuario ──────────────────────────────────────────────────
  Future<void> _obtenerUbicacion() async {
    try {
      LocationPermission permiso = await Geolocator.checkPermission();
      if (permiso == LocationPermission.denied) {
        permiso = await Geolocator.requestPermission();
      }
      if (permiso == LocationPermission.deniedForever) return;

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
      );
      if (!mounted) return;
      setState(() {
        _ubicacionUsuario = LatLng(pos.latitude, pos.longitude);
      });
    } catch (_) {
      // Sin permisos o GPS no disponible — no pasa nada
    }
  }

  // ── Búsqueda de lugares con Nominatim ─────────────────────────────────────
  Future<void> _buscar(String query) async {
    if (query.trim().isEmpty) {
      setState(() => _resultadosBusqueda = []);
      return;
    }
    setState(() => _buscando = true);
    try {
      final uri = Uri.parse(
        'https://nominatim.openstreetmap.org/search'
        '?q=${Uri.encodeComponent("$query, Mérida, Yucatán")}'
        '&format=json&limit=5',
      );
      final res = await http.get(uri, headers: {'User-Agent': 'MundoPlanoApp/1.0'});
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body) as List;
        setState(() => _resultadosBusqueda = data.cast<Map<String, dynamic>>());
      }
    } catch (_) {} finally {
      setState(() => _buscando = false);
    }
  }

  void _irALugar(Map<String, dynamic> lugar) {
    final lat = double.parse(lugar['lat'] as String);
    final lon = double.parse(lugar['lon'] as String);
    final punto = LatLng(lat, lon);
    _mapController.move(punto, 16.0);
    setState(() {
      _resultadosBusqueda = [];
      _searchController.clear();
    });
    FocusScope.of(context).unfocus();
  }

  // ── Ruta con OSRM ─────────────────────────────────────────────────────────
  Future<void> _trazarRuta(ObraUrbana destino) async {
    final origen = _ubicacionUsuario ?? _centro;
    setState(() => _cargandoRuta = true);
    try {
      final uri = Uri.parse(
        'https://router.project-osrm.org/route/v1/foot/'
        '${origen.longitude},${origen.latitude};'
        '${destino.posicion.longitude},${destino.posicion.latitude}'
        '?overview=full&geometries=geojson',
      );
      final res = await http.get(uri);
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final coords = data['routes'][0]['geometry']['coordinates'] as List;
        final puntos = coords
            .map((c) => LatLng((c[1] as num).toDouble(), (c[0] as num).toDouble()))
            .toList();
        setState(() => _ruta = puntos);
      }
    } catch (_) {} finally {
      setState(() => _cargandoRuta = false);
    }
  }

  void _limpiarRuta() => setState(() => _ruta = []);

  // ── UI ────────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            // ── Mapa ──────────────────────────────────────────────────────
            FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _centro,
                initialZoom: 15.0,
                onTap: (_, __) {
                  setState(() {
                    _obraSeleccionada = null;
                    _resultadosBusqueda = [];
                  });
                  FocusScope.of(context).unfocus();
                },
              ),
              children: [
                // Tiles de OpenStreetMap
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.mundoplano.app',
                ),

                // Línea de ruta
                if (_ruta.isNotEmpty)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: _ruta,
                        color: AppColors.magenta,
                        strokeWidth: 4.0,
                      ),
                    ],
                  ),

                // Marcadores de obras
                MarkerLayer(
                  markers: [
                    // Ubicación del usuario
                    if (_ubicacionUsuario != null)
                      Marker(
                        point: _ubicacionUsuario!,
                        width: 40,
                        height: 40,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.accent,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: [
                              BoxShadow(color: AppColors.accent.withOpacity(0.5), blurRadius: 8),
                            ],
                          ),
                          child: const Icon(Icons.person, color: Colors.white, size: 20),
                        ),
                      ),

                    // Pins de obras
                    ...obrasEjemplo.map((obra) => Marker(
                      point: obra.posicion,
                      width: 48,
                      height: 56,
                      child: GestureDetector(
                        onTap: () => setState(() => _obraSeleccionada = obra),
                        child: Column(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: _obraSeleccionada == obra
                                    ? AppColors.magenta
                                    : AppColors.accent,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.accent.withOpacity(0.4),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(obra.emoji,
                                    style: const TextStyle(fontSize: 18)),
                              ),
                            ),
                            Container(
                              width: 2,
                              height: 8,
                              color: _obraSeleccionada == obra
                                  ? AppColors.magenta
                                  : AppColors.accent,
                            ),
                          ],
                        ),
                      ),
                    )),
                  ],
                ),
              ],
            ),

            // ── Barra superior: título + búsqueda ─────────────────────────
            Column(
              children: [
                // Título
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                  child: Row(
                    children: [
                      Text('MAPA', style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary, letterSpacing: 0.5,
                      , fontFamily: 'Fredoka')),
                      const Spacer(),
                      if (_ruta.isNotEmpty)
                        GestureDetector(
                          onTap: _limpiarRuta,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: AppColors.bg2,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.navBorder),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.close, color: AppColors.accentLight, size: 14),
                                SizedBox(width: 4),
                                Text('Cancelar ruta', style: TextStyle(
                                  fontSize: 11, color: AppColors.accentLight,
                                , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // Buscador
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.accent, width: 1.5),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.search, color: AppColors.accentLight, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            style: TextStyle(
                                color: AppColors.textPrimary, fontSize: 13, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
                            decoration: const InputDecoration(
                              hintText: 'Buscar lugar o dirección...',
                              hintStyle: TextStyle(
                                  color: AppColors.textMuted, fontSize: 13, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                            ),
                            onChanged: _buscar,
                          ),
                        ),
                        if (_buscando)
                          const SizedBox(
                            width: 16, height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.accentLight,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // Resultados de búsqueda
                if (_resultadosBusqueda.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.navBorder),
                    ),
                    child: Column(
                      children: _resultadosBusqueda.map((lugar) {
                        final nombre = lugar['display_name'] as String;
                        final partes = nombre.split(',');
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.location_on,
                              color: AppColors.accentLight, size: 18),
                          title: Text(
                            partes.first,
                            style: TextStyle(
                                color: AppColors.textPrimary, fontSize: 13, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            partes.skip(1).take(2).join(','),
                            style: TextStyle(
                                color: AppColors.textMuted, fontSize: 11, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () => _irALugar(lugar),
                        );
                      }).toList(),
                    ),
                  ),
              ],
            ),

            // ── Botón centrar en usuario ───────────────────────────────────
            Positioned(
              bottom: _obraSeleccionada != null ? 200 : 24,
              right: 16,
              child: Column(
                children: [
                  // Botón agregar obra (solo artistas)
                  if (widget.modoArtista) ...[
                    _FabButton(
                      icon: Icons.add_location_alt,
                      tooltip: 'Agregar obra',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Toca el mapa para marcar la ubicación de tu obra'),
                          backgroundColor: AppColors.accent,
                          behavior: SnackBarBehavior.floating,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  _FabButton(
                    icon: Icons.my_location,
                    tooltip: 'Mi ubicación',
                    onTap: () {
                      if (_ubicacionUsuario != null) {
                        _mapController.move(_ubicacionUsuario!, 16.0);
                      } else {
                        _obtenerUbicacion();
                      }
                    },
                  ),
                ],
              ),
            ),

            // ── Card de obra seleccionada ──────────────────────────────────
            if (_obraSeleccionada != null)
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: _ObraCard(
                  obra: _obraSeleccionada!,
                  cargandoRuta: _cargandoRuta,
                  tieneRuta: _ruta.isNotEmpty,
                  onRuta: () => _trazarRuta(_obraSeleccionada!),
                  onCerrar: () => setState(() {
                    _obraSeleccionada = null;
                    _ruta = [];
                  }),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ─── FAB reutilizable ─────────────────────────────────────────────────────────
class _FabButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _FabButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Tooltip(
        message: tooltip,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.bg2,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.navBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, color: AppColors.accentLight, size: 20),
        ),
      ),
    );
  }
}

// ─── Card de detalle de obra ──────────────────────────────────────────────────
class _ObraCard extends StatelessWidget {
  final ObraUrbana obra;
  final bool cargandoRuta;
  final bool tieneRuta;
  final VoidCallback onRuta;
  final VoidCallback onCerrar;

  const _ObraCard({
    required this.obra,
    required this.cargandoRuta,
    required this.tieneRuta,
    required this.onRuta,
    required this.onCerrar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      decoration: const BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 12)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle + botón cerrar
          Row(
            children: [
              const Spacer(),
              Container(
                width: 36, height: 4,
                decoration: BoxDecoration(
                  color: AppColors.navBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onCerrar,
                child: const Icon(Icons.close,
                    color: AppColors.textMuted, size: 18),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Thumbnail con emoji
              Container(
                width: 64, height: 56,
                decoration: BoxDecoration(
                  color: AppColors.bg3,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(obra.emoji,
                      style: const TextStyle(fontSize: 26)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(obra.tipo.toUpperCase(), style: TextStyle(
                      fontSize: 9, color: AppColors.accentLight,
                      fontWeight: FontWeight.w700, letterSpacing: 1,
                    , fontFamily: 'BaloTammudu2')),
                    Text(obra.titulo, style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    )),
                    Text(obra.descripcion, style: TextStyle(
                      fontSize: 11, color: AppColors.textMuted, height: 1.4,
                    , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Botón de ruta
          GestureDetector(
            onTap: cargandoRuta ? null : onRuta,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                gradient: tieneRuta
                    ? const LinearGradient(
                        colors: [Color(0xFF2A0D50), Color(0xFF3A1A6B)])
                    : const LinearGradient(
                        colors: [AppColors.accent, AppColors.magenta]),
                borderRadius: BorderRadius.circular(12),
                border: tieneRuta
                    ? Border.all(color: AppColors.accent, width: 1.5)
                    : null,
              ),
              child: cargandoRuta
                  ? const Center(
                      child: SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2,
                        ),
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          tieneRuta
                              ? Icons.directions_walk
                              : Icons.directions,
                          color: Colors.white, size: 16,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          tieneRuta
                              ? 'Ruta activa · Toca para actualizar'
                              : 'Cómo llegar',
                          style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}