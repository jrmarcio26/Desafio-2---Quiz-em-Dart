

import 'dart:io';

void main() {

  print('======================================');
  print('       QUIZ - SISTEMA SOLAR');
  print('       EXPLORADORES DO ESPAÇO');
  print('======================================');

  List<Map<String, dynamic>> ranking = [];

  String nome = solicitarNome();

  bool continuar = true;

  // MENU PRINCIPAL
  while (continuar) {

    print('\n======================================');
    print('             MENU PRINCIPAL');
    print('======================================');
    print('Jogador atual: $nome');
    print('--------------------------------------');
    print('1 - Jogar Quiz');
    print('2 - Adicionar novo jogador');
    print('3 - Ver ranking');
    print('4 - Encerrar o jogo');
    print('======================================');

    String opcao = '';

    while (!['1', '2', '3', '4'].contains(opcao)) {

      stdout.write('Escolha uma opção: ');

      opcao = (stdin.readLineSync() ?? '').trim();

      if (!['1', '2', '3', '4'].contains(opcao)) {
        print('Opção inválida! Escolha de 1 a 4.');
      }
    }

    // JOGAR
    if (opcao == '1') {

      int pontos = executarQuiz(nome);

      registrarPontuacao(ranking, nome, pontos);

    }

    // NOVO JOGADOR
    else if (opcao == '2') {

      nome = solicitarNome();

      print('\nNovo jogador cadastrado!');
      print('Agora é a vez de $nome!');

    }

    // VER RANKING
    else if (opcao == '3') {

      mostrarRanking(ranking);

      print('\nRetornando ao menu principal...');

    }

    // ENCERRAR
    else if (opcao == '4') {

      mostrarRanking(ranking);

      print('\nObrigado por explorar o Sistema Solar!');
      print('Até a próxima viagem espacial!');

      continuar = false;

    }

  }

}

// SOLICITAR NOME
String solicitarNome() {

  String nome = '';

  while (nome.isEmpty) {

    stdout.write('\nDigite o nome do explorador: ');

    nome = (stdin.readLineSync() ?? '').trim();

    if (nome.isEmpty) {
      print('Digite um nome válido!');
    }

  }

  print('\nBem-vindo(a), $nome!');
  print('Prepare-se para viajar pelo Sistema Solar!');

  return nome;
}

// EXECUTAR QUIZ
int executarQuiz(String nome) {

  List<Map<String, dynamic>> perguntas = [

    {
      'pergunta': '1. Quantos planetas existem no Sistema Solar?',
      'alternativas': [
        'A) 7 planetas',
        'B) 8 planetas',
        'C) 9 planetas',
        'D) 10 planetas'
      ],
      'correta': 'B'
    },

    {
      'pergunta': '2. Qual é o planeta mais próximo do Sol?',
      'alternativas': [
        'A) Vênus',
        'B) Terra',
        'C) Mercúrio',
        'D) Marte'
      ],
      'correta': 'C'
    },

    {
      'pergunta': '3. Qual é o maior planeta do Sistema Solar?',
      'alternativas': [
        'A) Saturno',
        'B) Júpiter',
        'C) Netuno',
        'D) Urano'
      ],
      'correta': 'B'
    },

    {
      'pergunta': '4. Qual planeta é conhecido por seus grandes anéis?',
      'alternativas': [
        'A) Saturno',
        'B) Marte',
        'C) Mercúrio',
        'D) Terra'
      ],
      'correta': 'A'
    },

    {
      'pergunta': '5. Qual planeta é conhecido como Planeta Vermelho?',
      'alternativas': [
        'A) Vênus',
        'B) Júpiter',
        'C) Netuno',
        'D) Marte'
      ],
      'correta': 'D'
    }

  ];

  int acertos = 0;

  // APRESENTAR AS PERGUNTAS
  for (int i = 0; i < perguntas.length; i++) {

    print('\n======================================');
    print(perguntas[i]['pergunta']);

    // MOSTRAR ALTERNATIVAS
    for (String alternativa in perguntas[i]['alternativas']) {
      print(alternativa);
    }

    // RECEBER RESPOSTA
    String resposta = '';

    while (!['A', 'B', 'C', 'D'].contains(resposta)) {

      stdout.write('\nDigite sua resposta: ');

      resposta = (stdin.readLineSync() ?? '')
          .trim()
          .toUpperCase();

      if (!['A', 'B', 'C', 'D'].contains(resposta)) {
        print('Resposta inválida! Digite A, B, C ou D.');
      }

    }

    // VERIFICAR RESPOSTA
    if (resposta == perguntas[i]['correta']) {

      print('\nMuito bem, $nome! Você acertou!');
      acertos++;

    } else {

      print('\nResposta incorreta!');
      print('A alternativa correta era: ${perguntas[i]['correta']}');

    }

  }

  // RESULTADO FINAL
  print('\n======================================');
  print('           RESULTADO FINAL');
  print('======================================');

  print('Explorador: $nome');
  print('Acertos: $acertos de ${perguntas.length}');

  if (acertos == 5) {

    print('Excelente! Você é um verdadeiro astronauta!');

  } else if (acertos >= 3) {

    print('Muito bem! Você conhece bastante o Sistema Solar!');

  } else if (acertos >= 1) {

    print('Boa viagem! Continue explorando o universo!');

  } else {

    print('Não desanime! Há muito para descobrir no espaço!');

  }

  return acertos;

}

// REGISTRAR PONTUAÇÃO
void registrarPontuacao(
    List<Map<String, dynamic>> ranking,
    String nome,
    int pontos) {

  int indice = ranking.indexWhere(
    (jogador) =>
        jogador['nome'].toString().toLowerCase() ==
        nome.toLowerCase()
  );

  if (indice == -1) {

    ranking.add({
      'nome': nome,
      'pontos': pontos
    });

  } else {

    if (pontos > ranking[indice]['pontos']) {
      ranking[indice]['pontos'] = pontos;
    }

  }

  print('\nPontuação registrada no ranking!');

}

// MOSTRAR RANKING
void mostrarRanking(List<Map<String, dynamic>> ranking) {

  print('\n======================================');
  print('          RANKING ESPACIAL');
  print('======================================');

  if (ranking.isEmpty) {

    print('Nenhum explorador cadastrado ainda.');
    return;

  }

  // ORGANIZAR PONTUAÇÕES
  ranking.sort((a, b) =>
      b['pontos'].compareTo(a['pontos']));

  int posicao = 0;
  int pontuacaoAnterior = -1;

  for (int i = 0; i < ranking.length; i++) {

    int pontos = ranking[i]['pontos'];

    if (pontos != pontuacaoAnterior) {
      posicao = i + 1;
    }

    pontuacaoAnterior = pontos;

    String medalha = '';

    if (posicao == 1) {
      medalha = ' - OURO';
    } else if (posicao == 2) {
      medalha = ' - PRATA';
    } else if (posicao == 3) {
      medalha = ' - BRONZE';
    }

    print(
      '$posicaoº - ${ranking[i]['nome']}'
      ' | $pontos de 5 pontos$medalha'
    );

  }

  print('======================================');

}
