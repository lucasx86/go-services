import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/common_widgets.dart';
import '../client/home_page.dart';
import '../provider/provider_page.dart';

/// Exibe o acesso demonstrativo de clientes e prestadores; não autentica em servidor.
class LoginPage extends StatefulWidget { const LoginPage({super.key}); @override State<LoginPage> createState()=>_LoginPageState(); }
class _LoginPageState extends State<LoginPage> {
  final email=TextEditingController(),password=TextEditingController(); bool register=false, provider=false;
  @override void dispose(){email.dispose();password.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:Center(child:SingleChildScrollView(padding: const EdgeInsets.all(28),child:ConstrainedBox(constraints: const BoxConstraints(maxWidth:420),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const Text('A AJUDA CHEGOU.',style:TextStyle(color:blue,fontWeight:FontWeight.w800,letterSpacing:1)),
    const SizedBox(height:20), Image.asset('assets/logo.jpeg',height:185),
    const SizedBox(height:12),const Text('Entre e encontre quem resolve.',style:TextStyle(fontSize:26,fontWeight:FontWeight.w900,color:navy)),
    const Text('Profissionais por perto, quando você precisa.',style:TextStyle(color:Colors.black54)),
    const SizedBox(height:25),TextField(controller:email,keyboardType:TextInputType.emailAddress,decoration:const InputDecoration(hintText:'Seu e-mail')),
    const SizedBox(height:10),TextField(controller:password,obscureText:true,decoration:const InputDecoration(hintText:'Sua senha')),
    if(register) ...[const SizedBox(height:15),const Text('Tipo de conta',style:TextStyle(fontWeight:FontWeight.bold)),SwitchListTile(contentPadding:EdgeInsets.zero,title:Text(provider?'Prestador de serviços':'Cliente'),value:provider,onChanged:(v)=>setState(()=>provider=v))],
    const SizedBox(height:18),primaryButton(register?'Cadastrar':'Entrar',(){
      if(email.text.trim().isEmpty || password.text.isEmpty){message(context,'Preencha o e-mail e a senha.');return;}
      Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>provider?const ProviderPage():const HomePage()));
    }),const SizedBox(height:15),TextButton(onPressed:()=>setState(()=>register=!register),child:Text(register?'Já tem uma conta? Entrar':'Ainda não tem uma conta? Cadastre-se')),
    TextButton(onPressed:()=>Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const HomePage())),child:const Text('Explorar demonstração sem conta')),
    const Text('Protótipo demonstrativo: autenticação ainda não conectada a servidor.',textAlign:TextAlign.center,style:TextStyle(fontSize:11,color:Colors.black45)),
  ]))))));
}
