import 'package:flutter/material.dart';
import '../../widgets/common_widgets.dart';
import '../auth/login_page.dart';
import '../provider/provider_page.dart';

/// Exibe as opções de perfil e a navegação para outros modos de acesso.
class AccountPage extends StatelessWidget{const AccountPage({super.key});@override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(20),children:[section('Meu perfil'),panel(const Text('Modo demonstração — sem conta persistida.')),const SizedBox(height:15),primaryButton('Entrar como prestador',()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const ProviderPage()))),const SizedBox(height:10),TextButton(onPressed:()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const LoginPage())),child:const Text('Voltar ao login'))]);}
