import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: Stack(
        children: [
          // Background soft shapes
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFFFD1DC).withOpacity(0.6), // Pastel pink
                    Colors.transparent
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -50,
            left: -100,
            child: Container(
              width: 350,
              height: 350,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFFD4E157).withOpacity(0.3), // Soft pastel green
                    Colors.transparent
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFB5A1C9).withOpacity(0.25),
                            blurRadius: 30,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.people_alt_rounded,
                        size: 90,
                        color: Color(0xFF8A79AF), // Soft purple
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Tu Equipo,',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                      color: Color(0xFF4A4A4A),
                    ),
                  ),
                  const Text(
                    'En Un Solo Lugar',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF6D597A),
                    ),
                  ),
                  const SizedBox(height: 60),
                  _buildPastelButton(
                    context: context,
                    title: 'Nuevo Empleado',
                    icon: Icons.person_add_rounded,
                    route: '/captura',
                    color: const Color(0xFFFFB7B2), // Pastel pink
                    shadowColor: const Color(0xFFFFB7B2).withOpacity(0.4),
                  ),
                  const SizedBox(height: 25),
                  _buildPastelButton(
                    context: context,
                    title: 'Ver Directorio',
                    icon: Icons.dashboard_rounded,
                    route: '/ver',
                    color: const Color(0xFFA2E1E1), // Pastel mint/cyan
                    shadowColor: const Color(0xFFA2E1E1).withOpacity(0.4),
                  ),
                  const Spacer(),
                  const Center(
                    child: Text(
                      'Gestión de Empleados v1.0',
                      style: TextStyle(color: Colors.black26, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPastelButton({
    required BuildContext context,
    required String title,
    required IconData icon,
    required String route,
    required Color color,
    required Color shadowColor,
  }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(24),
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 25),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.45),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: Colors.black87, size: 28),
            ),
            const SizedBox(width: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Colors.black87,
                letterSpacing: 0.5,
              ),
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.black54, size: 20),
            const SizedBox(width: 25),
          ],
        ),
      ),
    );
  }
}
