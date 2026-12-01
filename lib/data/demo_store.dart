import '../models/pro.dart';
import '../models/service_request.dart';

/// Mantém dados fictícios e coleções temporárias usadas na demonstração.
const pros = [
  Pro('Carlos Mendes','Eletricista residencial','CM','Especialista em instalações, manutenção e reparos elétricos residenciais.',4.9,1.2,8),
  Pro('Ana Ribeiro','Encanadora e manutenção','AR','Serviços hidráulicos, instalação e reparos residenciais.',4.8,2.5,6),
  Pro('Paulo Silva','Mecânico automotivo','PS','Manutenção e diagnóstico de veículos.',4.7,3.2,10),
];

// Solicitações mantidas apenas em memória durante a execução.
final requests = <Request>[];

// Favoritos salvos temporariamente durante a sessão.
final favorites=<String>{};
