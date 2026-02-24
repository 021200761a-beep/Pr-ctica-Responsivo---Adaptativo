import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const AdaptableDashboardApp());
}

class AdaptableDashboardApp extends StatelessWidget {
  const AdaptableDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. LA MAGIA DE MATERIAL 3 Y THEMES
    // Aquí configuramos nuestra paleta de colores a partir de un solo color base (Seed).
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Camaleón',
      // Tema Claro
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      // Tema Oscuro
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      // Esto hace que la app escuche al sistema operativo (iOS/Android) automáticamente
      themeMode: ThemeMode.system,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. MEDIAQUERY: Obtenemos información global (orientación, tamaño total)
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      // El color de fondo se adapta solo gracias a Theme.of(context)
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          // 3. LAYOUTBUILDER: El topógrafo que mide el espacio disponible
          child: LayoutBuilder(
            builder: (context, constraints) {
              // PUNTO DE QUIEBRE (BREAKPOINT): Si la pantalla es mayor a 600px (Tablet/Web)
              if (constraints.maxWidth > 600) {
                return _buildTabletLayout(context);
              }
              // Si es menor a 600px (Móvil)
              else {
                return _buildMobileLayout(context, screenWidth);
              }
            },
          ),
        ),
      ),
    );
  }

  // =============================================================
  // DISEÑO PARA MÓVIL (Columna clásica)
  // =============================================================
  Widget _buildMobileLayout(BuildContext context, double screenWidth) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomHeader(),
          const SizedBox(height: 24),
          const BalanceCard(),
          const SizedBox(height: 24),
          const Text(
            'Acciones Rápidas',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const QuickActions(),
          const SizedBox(height: 24),
          const Text(
            'Transacciones Recientes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const TransactionsList(),
        ],
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA TABLET/WEB (Fila con dos columnas)
  // ==============================================================
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Lado Izquierdo: Header, Balance y Acciones
        Expanded(
          flex: 4, // Toma el 40% del espacio
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomHeader(),
              const SizedBox(height: 24),
              const BalanceCard(),
              const SizedBox(height: 24),
              const Text(
                'Acciones Rápidas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const QuickActions(),
            ],
          ),
        ),
        const SizedBox(width: 40),
        // Lado Derecho: Lista de Transacciones
        Expanded(
          flex: 6, // Toma el 60% del espacio
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Transacciones Recientes',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const TransactionsList(),
            ],
          ),
        ),
      ],
    );
  }
}

// =================================================================
// COMPONENTES MODULARES CON COLORES DINÁMICOS
// =================================================================

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    // Nunca "quemamos" colores. Le pedimos el color al Theme actual.
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bienvenido de nuevo,',
              style: TextStyle(color: textColor.withOpacity(0.7)),
            ),
            Text(
              'Usuario',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(
            Icons.person,
            color: Theme.of(context).colorScheme.onPrimaryContainer,
          ),
        ),
      ],
    );
  }
}

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        // Usamos colores primarios dinámicos del sistema
        gradient: LinearGradient(
          colors: [
            colorScheme.primary,
            colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Balance Total',
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\$12,345.67',
              style: TextStyle(
                color: colorScheme.onPrimary,
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.trending_up,
                  color: colorScheme.onPrimary.withOpacity(0.8),
                ),
                const SizedBox(width: 4),
                Text(
                  '+2.5% desde ayer',
                  style: TextStyle(
                    color: colorScheme.onPrimary.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return const Wrap(
      spacing: 20,
      runSpacing: 20,
      alignment: WrapAlignment.spaceEvenly,
      children: [
        ActionButton(
          iconPath: 'assets/icons/send.svg',
          label: 'Enviar',
          fallbackIcon: Icons.send,
        ),
        ActionButton(
          iconPath: 'assets/icons/receive.svg',
          label: 'Recibir',
          fallbackIcon: Icons.call_received,
        ),
        ActionButton(
          iconPath: 'assets/icons/pay.svg',
          label: 'Pagar',
          fallbackIcon: Icons.payment,
        ),
        ActionButton(
          iconPath: 'assets/icons/bills.svg',
          label: 'Facturas',
          fallbackIcon: Icons.receipt,
        ),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final IconData fallbackIcon; // Por si el estudiante no descargó los SVGs a tiempo

  const ActionButton({
    super.key,
    required this.iconPath,
    required this.label,
    required this.fallbackIcon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Icon(
            fallbackIcon,
            color: colorScheme.onPrimaryContainer,
            size: 32,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class TransactionsList extends StatelessWidget {
  const TransactionsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const TransactionItem(),
        const TransactionItem(),
        const TransactionItem(),
        const TransactionItem(),
      ],
    );
  }
}

class TransactionItem extends StatelessWidget {
  const TransactionItem({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest, // Color que se adapta a claro/oscuro
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.shopping_bag,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Compra en tienda',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Hace 2 horas',
                  style: TextStyle(
                    fontSize: 12,
                    color: colorScheme.onSurface.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '-\$ 45.00',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: colorScheme.error, // El color de error en Material 3 suele ser rojo
            ),
          ),
        ],
      ),
    );
  }
}