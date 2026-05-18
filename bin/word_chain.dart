import 'dart:convert';
import 'dart:io';
import 'package:word_chain/word_chain.dart';

void main() {
  final game = WordChainGame();
  game.start();

  // 게임 루프
  while (true) {
    stdout.write('당신의 단어: ');
    stdout.flush();

    String? input;
    try {
      input = stdin.readLineSync(encoding: utf8);
    } catch (e) {
      // stdin 에러 무시하고 계속
      input = '';
    }

    if (input == null || input.trim().isEmpty) {
      continue;
    }

    if (input.trim() == 'quit') {
      print('\n게임을 종료합니다.');
      break;
    }

    bool continueGame = game.playRound(input);
    if (!continueGame) {
      break;
    }
  }

  game.printResult();
}
