import 'package:flutter/material.dart';
import 'diccionarioempleado.dart';
import 'claseempleado.dart';

class VerEmpleadosScreen extends StatefulWidget {
  const VerEmpleadosScreen({super.key});

  @override
  State<VerEmpleadosScreen> createState() => _VerEmpleadosScreenState();
}

class _VerEmpleadosScreenState extends State<VerEmpleadosScreen> {
  // A palette of nice pastel tones for the avatars
  final List<Color> _avatarColors = [
    const Color(0xFFFFB7B2), // Pastel pink
    const Color(0xFFA2E1E1), // Pastel mint
    const Color(0xFFE2D5F8), // Pastel purple
    const Color(0xFFD4E157).withOpacity(0.6), // Soft pastel green
    const Color(0xFFFFDAC1), // Pastel orange/peach
  ];

  @override
  Widget build(BuildContext context) {
    final empleados = datosEmpleado.values.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFDFBF7),
      appBar: AppBar(
        title: const Text('Directorio'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: empleados.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              padding: const EdgeInsets.only(top: 10, left: 24, right: 24, bottom: 40),
              physics: const BouncingScrollPhysics(),
              itemCount: empleados.length,
              itemBuilder: (context, index) {
                final empleado = empleados[index];
                final avatarColor = _avatarColors[index % _avatarColors.length];

                return _buildEmployeeCard(empleado, avatarColor);
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(35),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: const Icon(
              Icons.inbox_rounded,
              size: 80,
              color: Color(0xFFE5E5E5),
            ),
          ),
          const SizedBox(height: 35),
          const Text(
            'Directorio Vacío',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Color(0xFF6D597A),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Todavía no has registrado a nadie.\nAnímate a usar tus opciones.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmployeeCard(Empleado empleado, Color avatarColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: avatarColor,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: avatarColor.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),
            child: Center(
              child: Text(
                '#${empleado.id}',
                style: const TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w900,
                  fontSize: 22,
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  empleado.nombre,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                    color: Color(0xFF4A4A4A),
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0EDF5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.work_rounded, size: 14, color: Color(0xFF8A79AF)),
                      const SizedBox(width: 6),
                      Text(
                        empleado.puesto,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF8A79AF),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Icon(Icons.account_balance_wallet_rounded, size: 18, color: Color(0xFFB5A1C9)),
                    const SizedBox(width: 8),
                    Text(
                      '\$ ${empleado.salario.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF6D597A), // matching main brand color text
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
