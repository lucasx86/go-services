import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../data/demo_store.dart';
import '../auth/login_page.dart';
import '../client/home_page.dart';

/// Permite ao prestador consultar e atualizar o estado das solicitações demonstrativas.
class ProviderPage extends StatefulWidget{const ProviderPage({super.key});@override State<ProviderPage> createState()=>_ProviderPageState();}
class _ProviderPageState extends State<ProviderPage> {
  String status = 'Pendentes';
  bool available = true;
  @override
  Widget build(BuildContext context) {
    final list = requests.where((r) => status == 'Pendentes'
        ? r.status == 'Pendente'
        : status == 'Em andamento' ? r.status == 'Aceito' : r.status == 'Concluído').toList();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Área do profissional'),
        backgroundColor: navy,
        foregroundColor: Colors.white,
        actions: [IconButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomePage())), icon: const Icon(Icons.swap_horiz))],
      ),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Olá, profissional!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: navy)),
        SwitchListTile(title: Text(available ? 'Disponível' : 'Indisponível'), value: available, onChanged: (v) => setState(() => available = v)),
        const SizedBox(height: 15),
        panel(Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          Text('Pendentes\n${requests.where((r) => r.status == 'Pendente').length}', textAlign: TextAlign.center),
          Text('Aceitos\n${requests.where((r) => r.status == 'Aceito').length}', textAlign: TextAlign.center),
          Text('Concluídos\n${requests.where((r) => r.status == 'Concluído').length}', textAlign: TextAlign.center),
        ])),
        section('Solicitações recebidas'),
        Wrap(spacing: 7, children: ['Pendentes', 'Em andamento', 'Concluídos'].map((s) => ChoiceChip(label: Text(s), selected: status == s, onSelected: (_) => setState(() => status = s))).toList()),
        const SizedBox(height: 12),
        if (list.isEmpty) panel(const Text('Nenhuma solicitação nesta etapa.')),
        ...list.map((r) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: panel(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(r.service, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(r.description),
            Text('Local: ${r.address}'),
            const SizedBox(height: 10),
            if (r.status == 'Pendente') Row(children: [
              Expanded(child: OutlinedButton(onPressed: () => setState(() => r.status = 'Recusado'), child: const Text('Recusar'))),
              const SizedBox(width: 10),
              Expanded(child: FilledButton(onPressed: () => setState(() => r.status = 'Aceito'), child: const Text('Aceitar'))),
            ]),
            if (r.status == 'Aceito') primaryButton('Concluir atendimento', () => setState(() => r.status = 'Concluído')),
          ])),
        )),
      ]),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15),
        child: TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), child: const Text('Sair')),
      ),
    );
  }
}
