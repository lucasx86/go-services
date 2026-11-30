# GO Services! — Organização do código

## Estrutura modular

- `lib/main.dart`: inicialização do aplicativo.
- `lib/app.dart`: configuração do `MaterialApp` e do tema.
- `lib/core/theme/app_colors.dart`: cores compartilhadas.
- `lib/models/`: modelos de profissional e solicitação.
- `lib/data/demo_store.dart`: dados de exemplo, pedidos e favoritos em memória.
- `lib/widgets/common_widgets.dart`: componentes visuais reutilizáveis.
- `lib/screens/auth/`: tela de acesso demonstrativo.
- `lib/screens/client/`: início, pesquisa, perfil, pedidos, favoritos e conta.
- `lib/screens/provider/`: painel demonstrativo do prestador.
- `test/widget_test.dart`: teste de abertura da tela de login.

## Comentários e formatação

Os comentários dos arquivos-fonte foram revisados em português brasileiro. O teste padrão do contador, que não correspondia ao GO Services!, foi substituído por um teste simples de inicialização. Não houve alterações intencionais na lógica das telas ou nos dados demonstrativos.

Para aplicar a formatação oficial do Dart e validar o projeto no Windows, execute na pasta `go_services_flutter`:

```powershell
.\FORMATAR_E_VALIDAR.ps1
```

Alternativamente:

```powershell
dart format lib test
flutter analyze lib test
flutter test
flutter run -d chrome
```

**Importante:** o SDK Dart/Flutter não estava disponível no ambiente usado para preparar o arquivo ZIP; por isso a formatação oficial, a compilação e os testes precisam ser executados no seu computador.

## Limitações do protótipo

A autenticação, a localização e os profissionais são demonstrativos. Favoritos e solicitações ficam apenas em memória.
