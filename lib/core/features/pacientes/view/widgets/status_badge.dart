import 'package:flutter/material.dart';
import '../../../../../core/theme/reception_theme.dart';

enum EstadoReserva { confirmada, entrada, provisional, prereserva, salida }

class StatusBadge extends StatelessWidget {
  final EstadoReserva estado;
  const StatusBadge({super.key, required this.estado});

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (estado) {
      EstadoReserva.confirmada => ('Confirmada', RxColors.ok),
      EstadoReserva.entrada => ('Entrada', RxColors.inBlue),
      EstadoReserva.provisional => ('Provisional', RxColors.warn),
      EstadoReserva.prereserva => ('Pre-reserva', RxColors.hold),
      EstadoReserva.salida => ('Salida', RxColors.out),
    };

    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
    );
  }
}
