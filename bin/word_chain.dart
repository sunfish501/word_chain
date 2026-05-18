import 'dart:convert';
import 'dart:io';
import 'package:word_chain/word_chain.dart';

void main() {
  stdin.encoding = utf8;

  final game = WordChainGame();
  game.start();

  // 게임 루프
  while (true) {
    stdout.write('당신의 단어: ');
    String? input = stdin.readLineSync(encoding: utf8);

    if (input == null || input == 'quit') {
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
