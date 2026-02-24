import 'package:flutter/material.dart';
//import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const AdaptableDashboardApp());
}

class AdaptableDashboardApp extends StatelessWidget {
  const AdaptableDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dashboard Camaleón',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 600) {
                return _buildTabletLayout(context);
              } else {
                return _buildMobileLayout(context, screenWidth);
              }
            },
          ),
        ),
      ),
    );
  }

  // =============================================================
  // DISEÑO PARA MÓVIL
  // =============================================================
  Widget _buildMobileLayout(BuildContext context, double screenWidth) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          CustomHeader(),
          SizedBox(height: 32),
          BalanceCard(),
          SizedBox(height: 32),
          QuickActions(),
          SizedBox(height: 32),
          TransactionsList(),
        ],
      ),
    );
  }

  // ==============================================================
  // DISEÑO PARA TABLET/WEB
  // ==============================================================
  Widget _buildTabletLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            child: Column(
              children: const [
                CustomHeader(),
                SizedBox(height: 32),
                BalanceCard(),
                SizedBox(height: 32),
                QuickActions(),
              ],
            ),
          ),
        ),
        const SizedBox(width: 40),
        const Expanded(
          flex: 5,
          child: SingleChildScrollView(child: TransactionsList()),
        ),
      ],
    );
  }
}

// =================================================================
// COMPONENTES MODULARES
// =================================================================

class CustomHeader extends StatelessWidget {
  const CustomHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).colorScheme.onSurface;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hola, Developer", 
              style: TextStyle(color: textColor.withOpacity(0.7), fontSize: 16)),
            Text("Bienvenido de vuelta", 
              style: TextStyle(color: textColor, fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: Icon(Icons.person, color: Theme.of(context).colorScheme.onPrimaryContainer),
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
        gradient: LinearGradient(
          colors: [colorScheme.primary, colorScheme.tertiary],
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
            Text("Balance Total", style: TextStyle(color: colorScheme.onPrimary, fontSize: 16)),
            const SizedBox(height: 8),
            Text("\$ 12,450.00", 
              style: TextStyle(color: colorScheme.onPrimary, fontSize: 36, fontWeight: FontWeight.bold)),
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
        ActionButton(iconPath: 'send.svg', label: 'Enviar', fallbackIcon: Icons.send),
        ActionButton(iconPath: 'receive.svg', label: 'Recibir', fallbackIcon: Icons.call_received),
        ActionButton(iconPath: 'bill.svg', label: 'Pagos', fallbackIcon: Icons.receipt_long),
        ActionButton(iconPath: 'more.svg', label: 'Más', fallbackIcon: Icons.more_horiz),
      ],
    );
  }
}

class ActionButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final IconData fallbackIcon;

  const ActionButton({super.key, required this.iconPath, required this.label, required this.fallbackIcon});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.secondaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(fallbackIcon, color: colorScheme.onSecondaryContainer),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w500)),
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
      children: const [
        Text("Transacciones", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        TransactionItem(),
        TransactionItem(),
        TransactionItem(),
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
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: colorScheme.primary.withOpacity(0.1),
                child: Icon(Icons.shopping_bag, color: colorScheme.primary),
              ),
              const SizedBox(width: 16),
              const Text("Compra Online", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Text('-\$ 45.00',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: colorScheme.error,
            ),
          ),
        ],
      ),
    );
  }
}