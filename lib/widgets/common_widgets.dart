import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

/// Define componentes de interface reutilizáveis, como botões, títulos e cartões.
Widget primaryButton(String label, VoidCallback onPressed) => SizedBox(width: double.infinity, height: 49,
  child: FilledButton(style: FilledButton.styleFrom(backgroundColor: blue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11))),
    onPressed: onPressed, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold))));
Widget section(String text) => Padding(padding: const EdgeInsets.only(top: 18,bottom: 10),child: Text(text,style: const TextStyle(fontWeight: FontWeight.w800,fontSize: 17,color: navy)));
Widget panel(Widget child) => Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: Colors.white,borderRadius: BorderRadius.circular(16),border: Border.all(color: const Color(0xFFE7EDF4))),child: child);

// Exibe mensagens rápidas na parte inferior da tela.
void message(BuildContext c,String text) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(text)));
