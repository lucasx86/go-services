import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../../data/demo_store.dart';
import 'professional_page.dart';
import 'requests_page.dart';
import 'favorites_page.dart';
import 'account_page.dart';
import '../../core/utils/text_search.dart';
import '../../widgets/location_picker.dart';

/// Reúne a pesquisa de profissionais, os filtros por categoria e a navegação do cliente.
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override State<HomePage> createState() => _HomePageState();
}

// Filtra os profissionais pelo texto pesquisado e pela categoria escolhida.
class _HomePageState extends State<HomePage> {
  int tab = 0;
  String query = '';
  String category = 'Todos';
  final categories = ['Todos', 'Elétrica', 'Mecânica', 'Hidráulica', 'Limpeza', 'Reparos'];
  @override
  Widget build(BuildContext context) {
    final filtered = pros.where((p) {
      final matchesCategory = category == 'Todos' ||
          (category == 'Elétrica' && contemSemAcento(p.job, 'eletric')) ||
          (category == 'Hidráulica' && (contemSemAcento(p.job, 'encanador') || contemSemAcento(p.job, 'hidraulic'))) ||
          (category == 'Mecânica' && contemSemAcento(p.job, 'mecanic')) ||
          (category == 'Reparos' && contemSemAcento(p.about, 'reparo')) ||
          (category == 'Limpeza' && contemSemAcento(p.job, 'limpeza'));
      final matchesQuery = contemSemAcento(p.name, query) ||
          contemSemAcento(p.job, query);
      return matchesCategory && matchesQuery;
    }).toList();
    return Scaffold(
      body: SafeArea(
        child: tab == 0
            ? ListView(children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
                  decoration: const BoxDecoration(color: navy, borderRadius: BorderRadius.vertical(bottom: Radius.circular(25))),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    const Text('LOCALIZAÇÃO ATUAL', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    const Text('Defina abaixo o local de atendimento', style: TextStyle(color: Colors.white)),
                    const SizedBox(height: 20),
                    const Text('Encontre ajuda\nperto de você.', style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900, color: Colors.white)),
                    const SizedBox(height: 18),
                    TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(prefixIcon: Icon(Icons.search, color: blue), hintText: 'Qual serviço você procura?')),
                  ]),
                ),
                Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    section('Local do atendimento'),
                    const SeletorLocalAtendimento(),
                    section('Categorias de serviços'),
                    Wrap(spacing: 8, runSpacing: 8, children: categories.map((c) => ChoiceChip(label: Text(c), selected: category == c, onSelected: (_) => setState(() => category = c))).toList()),
                    section('Profissionais disponíveis (exemplo)'),
                    if (filtered.isEmpty) panel(const Text('Nenhum profissional nesta categoria no modo demonstração.')),
                    ...filtered.map((p) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProfessionalPage(pro: p))),
                        child: panel(Row(children: [
                          CircleAvatar(backgroundColor: const Color(0xFFE8F5FF), child: Text(p.initials, style: const TextStyle(color: blue, fontWeight: FontWeight.bold))),
                          const SizedBox(width: 12),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text(p.job, style: const TextStyle(fontSize: 12)),
                            Text('★ ${p.rating}  •  ${p.distance.toStringAsFixed(1)} km (ilustrativo)', style: const TextStyle(color: blue, fontSize: 12)),
                          ])),
                          const Icon(Icons.chevron_right),
                        ])),
                      ),
                    )),
                  ]),
                ),
              ])
            : tab == 1 ? const RequestsPage() : tab == 2 ? const FavoritesPage() : const AccountPage(),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Início'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Pedidos'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favoritos'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}
