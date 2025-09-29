import 'package:flutter/material.dart';
import 'core/theme/reception_theme.dart';
import 'core/features/pacientes/view/pacientes_list_view.dart';

class SGCMApp extends StatelessWidget {
  const SGCMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SGCM Clínicas',
      debugShowCheckedModeBanner: false,
      theme: receptionTheme(),
      home: const _Shell(child: PacientesListView()),
    );
  }
}

class _Shell extends StatelessWidget {
  final Widget child;
  const _Shell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            const SizedBox(width: 12),
            const Icon(Icons.local_hospital, color: Colors.white),
            const SizedBox(width: 8),
            const Text('Recepción'),
            const SizedBox(width: 6),
            Text('| Listado de pacientes',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.white.withOpacity(.9),
                    )),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.search),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.add),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6),
            child: Icon(Icons.settings),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: child,
    );
  }
}
