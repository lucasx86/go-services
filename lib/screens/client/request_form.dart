import 'package:flutter/material.dart';
import '../../core/services/location_service.dart';
import '../../core/theme/app_colors.dart';
import '../../data/demo_store.dart';
import '../../models/pro.dart';
import '../../models/service_request.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/location_picker.dart';

/// Coleta os dados da solicitação e o local onde o serviço será prestado.
class RequestForm extends StatefulWidget {
  const RequestForm({super.key, required this.pro});
  final Pro pro;

  @override
  State<RequestForm> createState() => _RequestFormState();
}

class _RequestFormState extends State<RequestForm> {
  String service = 'Instalação / reparo';
  bool today = true;
  DateTime? scheduledDate;

  // Permite agendamentos somente a partir de amanhã, por até 365 dias.
  DateTime get _tomorrow {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
  }

  DateTime get _lastAllowedDate => _tomorrow.add(const Duration(days: 364));

  String _formatDate(DateTime date) =>
      '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/${date.year}';

  // Abre o calendário e impede selecionar datas fora do intervalo permitido.
  Future<void> _chooseDate() async {
    final first = _tomorrow;
    final last = _lastAllowedDate;
    final initial = scheduledDate != null &&
            !scheduledDate!.isBefore(first) &&
            !scheduledDate!.isAfter(last)
        ? scheduledDate!
        : first;
    final chosen = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: first,
      lastDate: last,
      helpText: 'Escolha o dia do atendimento',
      cancelText: 'Cancelar',
      confirmText: 'Confirmar',
      locale: const Locale('pt', 'BR'),
    );
    if (!mounted || chosen == null) return;
    setState(() {
      today = false;
      scheduledDate = chosen;
    });
  }
  final description = TextEditingController();
  final address = TextEditingController();

  @override
  void initState() {
    super.initState();
    address.text = LocalSelecionado.atual?.endereco ?? '';
  }

  @override
  void dispose() {
    description.dispose();
    address.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Solicitar atendimento'),
      backgroundColor: navy,
      foregroundColor: Colors.white,
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('ETAPA 1 DE 2', style: TextStyle(color: blue, fontWeight: FontWeight.bold)),
        section('Como podemos ajudar?'),
        panel(ListTile(
          leading: CircleAvatar(child: Text(widget.pro.initials)),
          title: Text(widget.pro.name),
          subtitle: Text(widget.pro.job),
        )),
        section('Serviço desejado'),
        DropdownButtonFormField<String>(
          initialValue: service,
          items: ['Instalação / reparo', 'Manutenção', 'Diagnóstico', 'Outros']
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (valor) => setState(() => service = valor!),
        ),
        section('Descreva o problema'),
        TextField(
          controller: description,
          maxLines: 4,
          maxLength: 500,
          decoration: const InputDecoration(
            hintText: 'Ex.: Preciso de uma avaliação de algumas tomadas...',
          ),
        ),
        section('Local do atendimento'),
        SeletorLocalAtendimento(
          aoSelecionar: (local) => address.text = local.endereco,
        ),
        const SizedBox(height: 12),
        TextField(
          controller: address,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.location_on_outlined),
            labelText: 'Endereço completo do atendimento',
            hintText: 'Rua, número, complemento e referência',
          ),
        ),
        const Text('Confira o número e o complemento antes de enviar.',
            style: TextStyle(fontSize: 12)),
        section('Quando você precisa?'),
        // Abas para atendimento imediato ou agendamento pelo calendário.
        SegmentedButton<bool>(
          segments: const [
            ButtonSegment(value: true, label: Text('Hoje'), icon: Icon(Icons.today)),
            ButtonSegment(
              value: false,
              label: Text('Agendar'),
              icon: Icon(Icons.calendar_month_outlined),
            ),
          ],
          selected: {today},
          onSelectionChanged: (values) {
            final selectedToday = values.first;
            setState(() => today = selectedToday);
            if (!selectedToday) _chooseDate();
          },
        ),
        if (!today) ...[
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.event_available_outlined),
              title: Text(scheduledDate == null
                  ? 'Nenhuma data selecionada'
                  : 'Atendimento em ${_formatDate(scheduledDate!)}'),
              subtitle: const Text('Disponível de amanhã até 365 dias à frente.'),
              trailing: const Icon(Icons.edit_calendar_outlined),
              onTap: _chooseDate,
            ),
          ),
          OutlinedButton.icon(
            onPressed: _chooseDate,
            icon: const Icon(Icons.calendar_month),
            label: const Text('Abrir calendário'),
          ),
        ],
        const SizedBox(height: 20),
        primaryButton('Enviar solicitação', () {
          if (description.text.trim().isEmpty || address.text.trim().isEmpty) {
            message(context, 'Informe o problema e o endereço.');
            return;
          }
          // Confere a validade novamente ao enviar, inclusive após a virada do dia.
          final first = _tomorrow;
          final last = _lastAllowedDate;
          if (!today && (scheduledDate == null ||
              scheduledDate!.isBefore(first) ||
              scheduledDate!.isAfter(last))) {
            message(context, 'Selecione uma data válida entre amanhã e os próximos 365 dias.');
            return;
          }
          requests.add(Request(
            widget.pro.name, service, description.text.trim(),
            address.text.trim(), today ? 'Hoje' : _formatDate(scheduledDate!),
          ));
          Navigator.popUntil(context, (rota) => rota.isFirst);
          message(context, 'Solicitação salva nesta demonstração.');
        }),
        const SizedBox(height: 10),
        const Text(
          'O profissional deverá aceitar o pedido. Nesta versão, os dados '
          'ficam apenas na memória do aplicativo.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    ),
  );
}
