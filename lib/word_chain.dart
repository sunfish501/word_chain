import 'dart:io';

class WordChainGame {
  // 게임에서 사용할 단어들 (실제로는 더 많겠지만 예시)
  static final Set<String> validWords = {
    '사과', '과자', '자동차', '차량', '량', '상자', '자리', '리모콘', '콘센트',
    '트럼펫', '펫', '트레이닝', '기계', '계획', '획기적', '적중', '중요',
    '요리', '리본', '본능', '본드', '능력', '력사', '사람', '람보', '보안', '안전',
    '전자', '자전거', '거북이', '이야기', '기억', '억지', '지도', '도움',
    '움직임', '임금', '금융', '융합', '합리', '리더', '더위', '위험', '험난',
    '난제', '제도', '도로', '로봇', '봇', '톱', '포기', '기분', '분석',
    '석재', '재정', '정책', '책상', '상황', '황금', '금지', '지우개', '개미',
    '미술', '술잔', '잔디', '디스크', '크기', '억제', '제약', '약국',
    '국민', '민간', '간식', '식탁', '탁구', '구두', '두근', '근성', '성공',
    '공부', '부자', '자녀', '녀성', '성장', '장점', '점수', '수학', '학교',
    '호랑이', '이모', '모자', '자리', '리스', '스포츠', '츠', '운동', '동물',
    '시간', '간장', '장난', '난이도', '도움말', '말', '랑', '보험', '험난',
    '화장', '장식', '식당', '당신', '신문', '문제', '제시', '시작', '작은',
    '은행', '행운', '운영', '영어', '어머니', '니가', '가정', '정상', '상어',
    '어휴', '휴일', '일단', '단어', '어려움', '움직', '기쁨', '싶다', '다음',
    '음악', '악기', '기도', '도시', '시험', '험', '리더', '더', '경찰', '찰떡',
  };

  String lastWord = '';
  List<String> usedWords = [];
  int playerScore = 0;
  int computerScore = 0;

  // 게임 시작
  void start() {
    print('\n=== 끝말잇기 게임 ===');
    print('당신 vs 컴퓨터');
    print('같은 단어를 두 번 사용할 수 없습니다.\n');

    // 컴퓨터가 첫 단어 제시
    lastWord = _getRandomWord();
    usedWords.add(lastWord);
    print('컴퓨터: $lastWord');
    print('마지막 글자: "${lastWord[lastWord.length - 1]}"\n');
  }

  // 게임 진행
  bool playRound(String playerWord) {
    // 입력값 검증 및 공백 제거
    playerWord = playerWord.trim();
    if (playerWord.isEmpty) {
      print('단어를 입력해주세요!');
      return true;
    }

    // 마지막 글자 확인
    String lastChar = lastWord[lastWord.length - 1];
    String firstChar = playerWord[0];

    if (firstChar != lastChar) {
      print('❌ "$lastChar"로 시작하는 단어를 말씀해주세요!');
      return true;
    }

    // 중복 단어 확인
    if (usedWords.contains(playerWord)) {
      print('❌ 이미 사용한 단어입니다!');
      return true;
    }

    usedWords.add(playerWord);
    lastWord = playerWord;
    playerScore++;
    print('✅ 당신: $playerWord');
    print('마지막 글자: "${lastWord[lastWord.length - 1]}"\n');

    // 컴퓨터 차례
    String computerWord = _findComputerWord();
    if (computerWord.isEmpty) {
      print('🎉 컴퓨터가 단어를 못 찾았습니다! 당신이 이겼어요!');
      return false; // 게임 종료
    }

    usedWords.add(computerWord);
    lastWord = computerWord;
    computerScore++;
    print('💻 컴퓨터: $computerWord');
    print('마지막 글자: "${lastWord[lastWord.length - 1]}"\n');

    return true; // 계속 진행
  }

  // 컴퓨터가 단어 찾기
  String _findComputerWord() {
    String lastChar = lastWord[lastWord.length - 1];

    // 마지막 글자로 시작하는 단어 찾기
    for (String word in validWords) {
      if (word[0] == lastChar && !usedWords.contains(word)) {
        return word;
      }
    }

    return ''; // 못 찾음
  }

  // 무작위 단어 선택
  String _getRandomWord() {
    var randomWord = (validWords.toList()..shuffle()).first;
    return randomWord;
  }

  // 게임 종료 및 결과 출력
  void printResult() {
    print('\n=== 게임 끝! ===');
    print('당신의 점수: $playerScore');
    print('컴퓨터 점수: $computerScore');

    if (playerScore > computerScore) {
      print('🏆 당신이 이겼습니다!');
    } else if (playerScore < computerScore) {
      print('😢 컴퓨터가 이겼습니다!');
    } else {
      print('🤝 비겼습니다!');
    }
  }
}
