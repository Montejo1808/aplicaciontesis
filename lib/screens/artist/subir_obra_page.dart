import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../widgets/buttons.dart';
import '../../widgets/text_fields.dart';

class SubirObraPage extends StatefulWidget {
  const SubirObraPage({super.key});

  @override
  State<SubirObraPage> createState() => _SubirObraPageState();
}

class _SubirObraPageState extends State<SubirObraPage> {
  String _selectedType = 'Mural';
  final _types = ['Mural', 'Graffiti', 'Stencil', 'Instalación', 'Sticker', 'Escultura'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(0, 14, 0, 18),
                child: Text('SUBIR OBRA', style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary, letterSpacing: 0.5,
                  fontFamily: 'Fredoka',
                )),
              ),

              GestureDetector(
                onTap: () {},
                child: Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.accent, width: 1.5, style: BorderStyle.solid),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(color: AppColors.bg3, shape: BoxShape.circle),
                        child: const Icon(Icons.add_photo_alternate_outlined,
                            color: AppColors.accentLight, size: 26),
                      ),
                      const SizedBox(height: 10),
                      const Text('Toca para agregar foto', style: TextStyle(
                        fontSize: 13, color: AppColors.accentLight, fontWeight: FontWeight.w600,
                        fontFamily: 'BaloTammudu2',
                      )),
                      const Text('JPG, PNG · Máx. 10 MB', style: TextStyle(
                        fontSize: 11, color: AppColors.textMuted,
                        fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
                      )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Text('Tipo de obra', style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600,
                color: AppColors.accentLight, letterSpacing: 0.5,
                fontFamily: 'Fredoka',
              )),
              const SizedBox(height: 8),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _types.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final isSelected = _types[i] == _selectedType;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedType = _types[i]),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected ? AppColors.accent : AppColors.card,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected ? AppColors.magenta : AppColors.bg3,
                          ),
                        ),
                        child: Center(
                          child: Text(_types[i], style: TextStyle(
                            fontSize: 12,
                            color: isSelected ? Colors.white : AppColors.textMuted,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            fontFamily: 'BaloTammudu2',
                          )),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),

              const Text('Información de la obra', style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600,
                color: AppColors.accentLight, letterSpacing: 0.5,
                fontFamily: 'Fredoka',
              )),
              const SizedBox(height: 10),
              buildTextField('Título de la obra'),
              buildTextField('Descripción'),
              buildTextField('Año de creación'),

              const Text('Ubicación', style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w600,
                color: AppColors.accentLight, letterSpacing: 0.5,
                fontFamily: 'Fredoka',
              )),
              const SizedBox(height: 10),
              buildTextField('Calle o colonia'),
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.my_location, color: AppColors.accentLight, size: 16),
                    SizedBox(width: 10),
                    Text('Usar mi ubicación actual', style: TextStyle(
                      fontSize: 13, color: AppColors.accentLight,
                      fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500,
                    )),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              buildPrimaryButton('Publicar obra', () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('¡Obra publicada con éxito! 🎉'),
                    backgroundColor: AppColors.accent,
                    behavior: SnackBarBehavior.floating,
                  ),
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
