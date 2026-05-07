import 'package:flutter/material.dart';
import '../../config/colors.dart';
import '../../models/user_session.dart';
import '../../widgets/buttons.dart';
import '../../widgets/text_fields.dart';
import '../tourist/main_shell.dart';
import '../artist/artist_shell.dart';
import 'registro_turista_page.dart';
import 'registro_artista_page.dart';

class LoginPage extends StatelessWidget {
  final UserType userType;
  const LoginPage({super.key, required this.userType});

  String get _label => userType == UserType.artista ? 'Artista' : 'Turista';
  String get _emoji => userType == UserType.artista ? '🎨' : '🧳';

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
              const SizedBox(height: 8),
              Text('$_emoji  Acceso $_label', style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.textPrimary,
              , fontFamily: 'Fredoka')),
              const SizedBox(height: 6),
              Text('Ingresa tu correo y contraseña', style: TextStyle(
                fontSize: 13, color: AppColors.textMuted,
              , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
              const SizedBox(height: 28),
              buildTextField('Correo electrónico'),
              buildTextField('Contraseña', obscure: true),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: Text('¿Olvidaste tu contraseña?', style: TextStyle(
                  fontSize: 12, color: AppColors.accentLight,
                , fontFamily: 'BaloTammudu2', fontWeight: FontWeight.w500)),
              ),
              const SizedBox(height: 24),
              buildPrimaryButton('Iniciar sesión', () {
                UserSession.userType = userType;
                UserSession.userName = 'Usuario';
                if (userType == UserType.artista) {
                  Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (_) => const ArtistShell()),
                    (_) => false,
                  );
                } else {
                  Navigator.pushAndRemoveUntil(context,
                    MaterialPageRoute(builder: (_) => const MainShell()),
                    (_) => false,
                  );
                }
              }),
              const SizedBox(height: 28),
              Row(children: [
                Expanded(child: Divider(color: AppColors.bg3)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Text('¿No tienes cuenta?', style: TextStyle(fontSize: 12, color: AppColors.textMuted)),
                ),
                Expanded(child: Divider(color: AppColors.bg3)),
              ]),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(
                  builder: (_) => userType == UserType.artista
                      ? const RegistroArtistaPage()
                      : const RegistroTuristaPage(),
                )),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.accent, width: 1.5),
                  ),
                  child: Text('Registrarme como $_label',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.accentLight,
                    , fontFamily: 'Fredoka'),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
