import 'package:flutter/material.dart';
import '../../../../../core/theme/reception_theme.dart';

class SideSummary extends StatelessWidget {
  const SideSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    Widget tag(String text, Color color, {IconData? icon}) {
      return Container(
        decoration: BoxDecoration(
          color: color.withOpacity(.15),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withOpacity(.4)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            if (icon != null) Icon(icon, size: 16, color: color),
            if (icon != null) const SizedBox(width: 6),
            Expanded(child: Text(text, style: TextStyle(color: color))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
              child: const Text('4', style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Resumen de resultados', style: titleStyle),
        const SizedBox(height: 8),
        tag('Confirmada', RxColors.ok, icon: Icons.check_circle),
        const SizedBox(height: 8),
        tag('Entrada', RxColors.inBlue, icon: Icons.login),
        const SizedBox(height: 8),
        tag('Provisional', RxColors.warn, icon: Icons.pending_actions),
        const SizedBox(height: 8),
        tag('Pre-reserva', RxColors.hold, icon: Icons.event_available),
        const SizedBox(height: 8),
        tag('Salida', RxColors.out, icon: Icons.logout),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Entradas para hoy', style: titleStyle),
                const SizedBox(height: 10),
                Row(
                  children: const [
                    _MiniGauge(label: 'Res.', value: 0.6),
                    _MiniGauge(label: 'Hab.', value: 0.3),
                    _MiniGauge(label: 'PAX', value: 0.2),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MiniGauge extends StatelessWidget {
  final String label;
  final double value;
  const _MiniGauge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(children: [
        SizedBox(
          height: 64,
          width: 64,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(value: value, strokeWidth: 6),
              Text('${(value * 100).round()}%', style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(label),
      ]),
    );
  }
}
