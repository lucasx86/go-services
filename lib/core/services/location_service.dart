import 'dart:convert';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

/// Dados escolhidos pelo cliente para o endereço do atendimento.
class LocalAtendimento {
  const LocalAtendimento({required this.endereco, this.cep, this.latitude, this.longitude});

  final String endereco;
  final String? cep;
  final double? latitude;
  final double? longitude;
}

/// Mantém o último local escolhido durante a sessão do aplicativo.
class LocalSelecionado {
  static LocalAtendimento? atual;
}

class ServicoLocalizacao {
  /// Consulta um CEP brasileiro no ViaCEP. Não é necessário enviar dados pessoais.
  static Future<LocalAtendimento> consultarCep(String entrada) async {
    final cep = entrada.replaceAll(RegExp(r'\D'), '');
    if (cep.length != 8) {
      throw const FormatException('Informe um CEP com 8 números.');
    }
    final resposta = await http.get(
      Uri.parse('https://viacep.com.br/ws/$cep/json/'),
    ).timeout(const Duration(seconds: 12));
    if (resposta.statusCode != 200) {
      throw Exception('Não foi possível consultar o CEP. Tente novamente.');
    }
    final dados = jsonDecode(utf8.decode(resposta.bodyBytes)) as Map<String, dynamic>;
    if (dados['erro'] == true) {
      throw const FormatException('CEP não encontrado.');
    }
    final partes = [
      dados['logradouro'], dados['bairro'], dados['localidade'], dados['uf'],
    ].whereType<String>().where((valor) => valor.trim().isNotEmpty);
    return LocalAtendimento(endereco: partes.join(', '), cep: cep);
  }

  /// Solicita permissão antes de acessar a localização do dispositivo.
  static Future<void> verificarPermissao() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw Exception('Ative a localização do dispositivo para continuar.');
    }
    var permissao = await Geolocator.checkPermission();
    if (permissao == LocationPermission.denied) {
      permissao = await Geolocator.requestPermission();
    }
    if (permissao == LocationPermission.denied ||
        permissao == LocationPermission.deniedForever) {
      throw Exception('Permissão de localização não concedida. Você pode usar o CEP.');
    }
  }

  /// Obtém a posição atual e tenta convertê-la em um endereço legível.
  static Future<LocalAtendimento> localizarAgora() async {
    await verificarPermissao();
    final posicao = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    ).timeout(const Duration(seconds: 20));
    return enderecoDaPosicao(posicao);
  }

  static Future<LocalAtendimento> enderecoDaPosicao(Position posicao) async {
    var endereco = 'Localização por GPS (${posicao.latitude.toStringAsFixed(5)}, '
        '${posicao.longitude.toStringAsFixed(5)})';
    String? cep;
    try {
      final locais = await placemarkFromCoordinates(posicao.latitude, posicao.longitude)
          .timeout(const Duration(seconds: 10));
      if (locais.isNotEmpty) {
        final local = locais.first;
        final partes = [local.street, local.subLocality, local.locality,
          local.administrativeArea].whereType<String>()
            .where((valor) => valor.trim().isNotEmpty).toSet();
        if (partes.isNotEmpty) endereco = partes.join(', ');
        cep = local.postalCode;
      }
    } catch (_) {
      // Mantém as coordenadas caso a conversão para endereço falhe.
    }
    return LocalAtendimento(endereco: endereco, cep: cep,
      latitude: posicao.latitude, longitude: posicao.longitude);
  }
}
