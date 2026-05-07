import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../models/user_session.dart';
import '../../widgets/buttons.dart';
import '../../widgets/text_fields.dart';
import '../tourist/main_shell.dart';

class RegistroTuristaPage extends StatelessWidget {
  const RegistroTuristaPage({super.key});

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
              Text('🧳  Crear cuenta', style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary,
              , fontFamily: 'Fredoka')),
              const SizedBox(height: 6),
              Text('Regístrate para explorar el arte urbano', style: TextStyle(
                fontSize: 13, color: AppColors.textMuted,
              , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
              const SizedBox(height: 28),
              buildTextField('Nombre de usuario'),
              buildTextField('Correo electrónico'),
              buildTextField('Contraseña', obscure: true),
              buildTextField('Confirmar contraseña', obscure: true),
              const SizedBox(height: 8),
              // Términos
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
              buildPrimaryButton('Crear cuenta', () {
                UserSession.userType = UserType.turista;
                UserSession.userName = 'Nuevo Usuario';
                Navigator.pushAndRemoveUntil(context,
                  MaterialPageRoute(builder: (_) => const MainShell()),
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
