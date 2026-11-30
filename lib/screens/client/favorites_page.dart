import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../../data/demo_store.dart';
import 'professional_page.dart';

/// Lista os profissionais marcados como favoritos durante a sessão.
class FavoritesPage extends StatelessWidget{const FavoritesPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[section('Favoritos'),if(favorites.isEmpty)panel(const Text('Você ainda não adicionou profissionais favoritos.')),...pros.where((p)=>favorites.contains(p.name)).map((p)=>ListTile(title:Text(p.name),subtitle:Text(p.job),onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>ProfessionalPage(pro:p)))))]);}
