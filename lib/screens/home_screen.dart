import 'package:flutter/material.dart';
import '../widgets/proyecto_card_mini.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ==========================================
      // Color de fondo de la pantalla
      // ==========================================
      backgroundColor: Colors.indigo.shade50,

      // ==========================================
      // Barra superior
      // ==========================================
      appBar: AppBar(
        title: const Text(
          'Mi Portafolio',
        ), // 👈 CAMBIA ESTE TEXTO

        centerTitle: true,

        // 👈 COLOR DE LA BARRA
        backgroundColor: Colors.indigo.shade800,

        // 👈 COLOR DEL TEXTO DE LA BARRA
        foregroundColor: Colors.white,

        elevation: 0,
      ),

      // ==========================================
      // Contenido principal
      // ==========================================
      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // ==========================================
            // Título principal
            // ==========================================
            Text(
              'Mis Proyectos', // 👈 CAMBIA ESTE TEXTO

              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,

                // 👈 COLOR DEL TÍTULO
                color: Colors.indigo.shade900,
              ),
            ),

            const SizedBox(height: 16),

            // ==========================================
            // Grid de proyectos
            // ==========================================
            Expanded(
              child: GridView.count(
                // 👈 2 columnas
                crossAxisCount: 2,

                // 👈 Espacio horizontal
                crossAxisSpacing: 12,

                // 👈 Espacio vertical
                mainAxisSpacing: 12,

                // 👈 Relación ancho/alto
                childAspectRatio: 0.85,

                children: const [
                  // ==========================================
                  // Proyecto 1
                  // ==========================================
                  ProyectoCardMini(
                    titulo: 'Donaciones',
                    icono: Icons.volunteer_activism,
                  ),

                  // ==========================================
                  // Proyecto 2
                  // ==========================================
                  ProyectoCardMini(
                    titulo: 'Tareas',
                    icono: Icons.phone_android,
                  ),

                  // ==========================================
                  // Proyecto 3
                  // ==========================================
                  ProyectoCardMini(
                    titulo: 'Tienda',
                    icono: Icons.shopping_cart,
                  ),

                  // ==========================================
                  // Proyecto 4
                  // ==========================================
                  ProyectoCardMini(
                    titulo: 'Videojuego',
                    icono: Icons.games,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}