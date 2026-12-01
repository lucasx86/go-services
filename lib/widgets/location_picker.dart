import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../core/services/location_service.dart';

/// Permite escolher um CEP ou acompanhar a localização autorizada do dispositivo.
class SeletorLocalAtendimento extends StatefulWidget {
  const SeletorLocalAtendimento({super.key, this.aoSelecionar});

  final ValueChanged<LocalAtendimento>? aoSelecionar;

  @override
  State<SeletorLocalAtendimento> createState() => _SeletorLocalAtendimentoState();
}

class _SeletorLocalAtendimentoState extends State<SeletorLocalAtendimento> {
  final _cep = TextEditingController();
  StreamSubscription<Position>? _assinatura;
  LocalAtendimento? _local = LocalSelecionado.atual;
  bool _carregando = false;
  bool _acompanhando = false;
  String? _erro;

  @override
  void dispose() {
    _assinatura?.cancel();
    _cep.dispose();
    super.dispose();
  }

  void _selecionar(LocalAtendimento local) {
    if (!mounted) return;
    setState(() { _local = local; _erro = null; });
    LocalSelecionado.atual = local;
    widget.aoSelecionar?.call(local);
  }

  Future<void> _consultarCep() async {
    await _pararAcompanhamento();
    setState(() { _carregando = true; _erro = null; });
    try {
      _selecionar(await ServicoLocalizacao.consultarCep(_cep.text));
    } catch (erro) {
      if (mounted) setState(() => _erro = _mensagem(erro));
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _usarGps() async {
    await _pararAcompanhamento();
    setState(() { _carregando = true; _erro = null; });
    try {
      _selecionar(await ServicoLocalizacao.localizarAgora());
    } catch (erro) {
      if (mounted) setState(() => _erro = _mensagem(erro));
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _iniciarAcompanhamento() async {
    await _pararAcompanhamento();
    setState(() { _carregando = true; _erro = null; });
    try {
      await ServicoLocalizacao.verificarPermissao();
      if (!mounted) return;
      setState(() => _acompanhando = true);
      _assinatura = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          distanceFilter: 25,
        ),
      ).listen((posicao) async {
        final local = await ServicoLocalizacao.enderecoDaPosicao(posicao);
        if (mounted && _acompanhando) _selecionar(local);
      }, onError: (Object erro) {
        if (mounted) setState(() { _erro = _mensagem(erro); _acompanhando = false; });
        _assinatura?.cancel();
        _assinatura = null;
      });
    } catch (erro) {
      if (mounted) setState(() => _erro = _mensagem(erro));
    } finally {
      if (mounted) setState(() => _carregando = false);
    }
  }

  Future<void> _pararAcompanhamento() async {
    final assinatura = _assinatura;
    _assinatura = null;
    await assinatura?.cancel();
    if (mounted) setState(() => _acompanhando = false);
  }

  String _mensagem(Object erro) => erro.toString()
      .replaceFirst('Exception: ', '').replaceFirst('FormatException: ', '');

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      TextField(
        controller: _cep,
        keyboardType: TextInputType.number,
        maxLength: 9,
        decoration: const InputDecoration(
          labelText: 'CEP do atendimento', hintText: 'Ex.: 64000-000',
          prefixIcon: Icon(Icons.pin_drop_outlined), counterText: '',
        ),
        onSubmitted: (_) => _consultarCep(),
      ),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        OutlinedButton.icon(
          onPressed: _carregando ? null : _consultarCep,
          icon: const Icon(Icons.search), label: const Text('Buscar CEP'),
        ),
        OutlinedButton.icon(
          onPressed: _carregando ? null : _usarGps,
          icon: const Icon(Icons.my_location), label: const Text('Minha localização'),
        ),
        OutlinedButton.icon(
          onPressed: _carregando ? null :
              (_acompanhando ? _pararAcompanhamento : _iniciarAcompanhamento),
          icon: Icon(_acompanhando ? Icons.location_off : Icons.location_searching),
          label: Text(_acompanhando ? 'Parar atualização' : 'Atualizar em tempo real'),
        ),
      ]),
      if (_carregando) const Padding(
        padding: EdgeInsets.only(top: 8), child: LinearProgressIndicator(),
      ),
      if (_erro != null) Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(_erro!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
      ),
      if (_local != null) Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text('Local selecionado: ${_local!.endereco}',
          style: const TextStyle(fontWeight: FontWeight.w600)),
      ),
      const SizedBox(height: 6),
      const Text('A localização só é acessada com sua autorização. '
        'Você pode usar o CEP ou informar o endereço manualmente.',
        style: TextStyle(fontSize: 12)),
    ],
  );
}
