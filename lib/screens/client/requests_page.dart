import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../data/demo_store.dart';

/// Mostra as solicitações registradas pelo cliente durante a sessão.
class RequestsPage extends StatelessWidget {
  const RequestsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      section('Meus pedidos'),
      if (requests.isEmpty) panel(const Text('Você ainda não enviou solicitações.')),
      ...requests.map((r) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: panel(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(r.professional, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(r.service),
          Text(r.description),
          Text('Data do atendimento: ${r.date}'),
          Text('Endereço: ${r.address}'),
          Text('Status: ${r.status}', style: const TextStyle(color: blue)),
        ])),
      )),
    ],
  );
}
