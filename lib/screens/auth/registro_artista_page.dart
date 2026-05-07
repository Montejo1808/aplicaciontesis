import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../models/user_session.dart';
import '../../widgets/buttons.dart';
import '../../widgets/text_fields.dart';
import '../artist/artist_shell.dart';

class RegistroArtistaPage extends StatelessWidget {
  const RegistroArtistaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.accentLight, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('🎨  Crear perfil artista', style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary,
              , fontFamily: 'Fredoka')),
              const SizedBox(height: 6),
              Text('Muestra tu arte al mundo', style: TextStyle(
                fontSize: 13, color: AppColors.textMuted,
              , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
              const SizedBox(height: 24),

              // Sección datos básicos
              _SectionLabel(label: 'Datos de acceso'),
              buildTextField('Nombre artístico'),
              buildTextField('Correo electrónico'),
              buildTextField('Contraseña', obscure: true),
              buildTextField('Confirmar contraseña', obscure: true),

              // Sección portafolio
              _SectionLabel(label: 'Portafolio y redes'),
              buildTextField('Sitio web o portafolio (opcional)'),
              buildTextField('Instagram (opcional)'),
              buildTextField('Facebook (opcional)'),

              // Especialidad
              _SectionLabel(label: 'Especialidad artística'),
              const SizedBox(height: 6),
              _SpecialtyGrid(),

              const SizedBox(height: 20),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 20, height: 20,
                    margin: const EdgeInsets.only(top: 1),
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Icon(Icons.check, color: Colors.white, size: 14),
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Acepto los términos y condiciones de Mundo Plano',
                      style: TextStyle(fontSize: 12, color: AppColors.textMuted, height: 1.4, fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              buildPrimaryButton('Crear perfil artista', () {
                UserSession.userType = UserType.artista;
                UserSession.userName = 'Artista';
                Navigator.pushAndRemoveUntil(context,
                  MaterialPageRoute(builder: (_) => const ArtistShell()),
                  (_) => false,
                );
              }),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 6),
      child: Text(label, style: TextStyle(
        fontSize: 12, fontWeight: FontWeight.w700,
        color: AppColors.accentLight, letterSpacing: 0.5,
      , fontFamily: 'BaloTammudu2')),
    );
  }
}

class _SpecialtyGrid extends StatefulWidget {
  @override
  State<_SpecialtyGrid> createState() => _SpecialtyGridState();
}

class _SpecialtyGridState extends State<_SpecialtyGrid> {
  final _options = ['Mural', 'Graffiti', 'Stencil', 'Instalación', 'Sticker', 'Escultura'];
  final _selected = <String>{};

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8, runSpacing: 8,
      children: _options.map((opt) {
        final isSelected = _selected.contains(opt);
        return GestureDetector(
          onTap: () => setState(() {
            if (isSelected) _selected.remove(opt); else _selected.add(opt);
          }),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.accent : AppColors.card,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? AppColors.magenta : AppColors.bg3,
                width: 1.5,
              ),
            ),
            child: Text(opt, style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.white : AppColors.textMuted,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
          ),
        );
      }).toList(),
    );
  }
}
