# GO Services! — Flutter / Dart

Protótipo navegável inspirado nas cinco telas fornecidas e no DRS versão 1.0.

## Requisitos
- Flutter SDK e Dart instalados
- Android Studio ou VS Code com extensão Flutter

## Executar
Na pasta do projeto, execute:

```bash
flutter create . --platforms=android,ios,web
flutter pub get
flutter run
```

O comando `flutter create .` gera os arquivos nativos ausentes sem substituir o código em `lib/main.dart`.

## O que funciona neste protótipo
- Navegação por login, cadastro demonstrativo, início, perfil profissional, solicitação, pedidos, favoritos e painel do prestador.
- Busca sem distinção de acentos e filtro de profissionais fictícios.
- Consulta de endereço por CEP (ViaCEP), localização atual autorizada e atualização por GPS enquanto ativada.
- Seleção e edição manual do endereço do atendimento.
- Formulário de solicitação com validação básica, aba de agendamento e calendário limitado de amanhã a 365 dias à frente.
- Aceitação e conclusão de solicitações em memória.
- Visual alinhado às referências de cores azul/verde.

## Limitações importantes
Este é um **MVP visual e local**. Login não autentica de verdade; dados são fictícios e se perdem ao reiniciar; as distâncias dos profissionais são ilustrativas (não são calculadas pelo GPS). Ainda não existem banco de dados, comunicação entre dispositivos, avaliações reais, notificações ou proteção de dados de produção.

## Próxima etapa sugerida
Integrar Firebase ou Supabase para autenticação e banco, geolocator para localização autorizada, regras de acesso cliente/prestador, sistema real de pedidos e avaliações vinculadas a atendimentos concluídos.

## Localização e CEP

Execute `flutter pub get` após extrair o projeto, pois foram adicionados `http`, `geolocator` e `geocoding`.

- O CEP consulta o serviço público ViaCEP e preenche rua/bairro/cidade quando disponíveis. Número e complemento devem ser informados manualmente.
- O botão **Minha localização** solicita permissão e lê a posição atual uma vez.
- O botão **Atualizar em tempo real** acompanha mudanças de posição enquanto estiver ativado e a tela estiver aberta; **Parar atualização** interrompe a leitura.
- No navegador, a geolocalização depende de permissão do usuário e de contexto seguro (`localhost` ou HTTPS).
- Para executar em Android/iOS, gere as plataformas se necessário e configure as permissões de localização conforme as instruções do pacote `geolocator`.
- A posição não é enviada a um servidor do GO Services; o endereço escolhido fica somente em memória durante a sessão.
- O CEP e o GPS dependem de conexão/serviços do dispositivo e podem não estar disponíveis. É possível digitar o endereço manualmente.
