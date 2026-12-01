/// Normaliza textos para pesquisar sem diferenciar acentos ou maiúsculas.
String normalizarBusca(String texto) {
  const comAcento = 'áàâãäåéèêëíìîïóòôõöúùûüçñýÿ';
  const semAcento = 'aaaaaaeeeeiiiiooooouuuucnyy';
  final minusculo = texto.toLowerCase().trim();
  final resultado = StringBuffer();
  for (final caractere in minusculo.split('')) {
    final indice = comAcento.indexOf(caractere);
    resultado.write(indice < 0 ? caractere : semAcento[indice]);
  }
  return resultado.toString();
}

/// Verifica se um texto contém outro, desconsiderando os acentos.
bool contemSemAcento(String texto, String busca) =>
    normalizarBusca(texto).contains(normalizarBusca(busca));
