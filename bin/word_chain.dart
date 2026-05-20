import 'dart:io';
import 'dart:math';
import 'dart:convert';
import 'package:http/http.dart' as http;

// API 키는 api_key.txt 에서 읽어옴
var apiKey = '';

// 컴퓨터가 우선적으로 쓰는 흔한 단어들 (여기 없으면 API에서 가져옴)
var commonWords = [
  // ㄱ
  '가방', '가족', '가게', '가수', '가위', '가지', '가을', '가구',
  '간식', '간장', '감자', '감기', '감동', '강아지', '강물',
  '개구리', '개미', '거미', '거울', '거실', '건물', '건강',
  '계란', '계산기', '계절', '계단', '계곡', '고양이', '고래',
  '고구마', '공원', '공기', '공부', '공책', '공항', '공주',
  '과일', '과자', '과학', '교실', '교복', '구두', '구름',
  '국수', '국기', '군대', '귀신', '그림', '극장', '근육',
  '기차', '기린', '기자', '기억', '기름', '기둥', '김밥', '김치',
  // ㄴ
  '나무', '나비', '나라', '낙엽', '낙타', '날개', '날씨', '남자',
  '내일', '냉장고', '냉면', '너구리', '노래', '노트', '녹차',
  '농부', '농구', '농장', '눈물', '눈썹',
  // ㄷ
  '다리', '다람쥐', '단풍', '단추', '달걀', '달력', '담요', '당근',
  '대문', '대학', '대답', '도시', '도서관', '도로', '도자기',
  '독수리', '독서', '동물', '동굴', '동전', '동생', '두부', '드라마',
  '들판', '등산', '등불',
  // ㄹ
  '라디오', '라면', '레몬', '로봇', '로마', '로켓', '리본', '리듬',
  // ㅁ
  '마늘', '마음', '마법', '만두', '만화', '말씀', '망원경', '매미',
  '맥주', '머리', '메뉴', '메달', '메뚜기', '면도', '명함', '모자',
  '모래', '모기', '목수', '목소리', '무지개', '문제', '문화', '문어',
  '물병', '미소', '미국', '미술', '민들레',
  // ㅂ
  '바다', '바람', '바위', '바늘', '바나나', '바이올린', '박쥐', '박물관',
  '박수', '반지', '반찬', '반장', '발레', '발자국', '방학', '방패',
  '배추', '배구', '배우', '백조', '번개', '벌레', '범인', '법원',
  '베개', '변호사', '별자리', '병원', '병아리', '보석', '보물',
  '복도', '복숭아', '봉투', '부엌', '부자', '북극', '북한', '분수',
  '불꽃', '비누', '비행기', '비단', '비둘기', '비빔밥', '빨대', '빵집',
  // ㅅ
  '사과', '사람', '사자', '사진', '사탕', '사촌', '산책', '산수',
  '삼각형', '삼겹살', '삼촌', '상자', '상어', '새벽', '새우', '새싹',
  '색종이', '생일', '생각', '생수', '서울', '서랍', '서점', '석유',
  '선물', '선수', '선장', '설탕', '설명', '성당', '성공', '세계',
  '소금', '소나무', '소년', '소설', '소방관', '속도', '손가락', '손바닥',
  '송편', '수영', '수박', '수건', '수업', '수첩', '수학', '숙제',
  '순서', '스키', '슬리퍼', '시간', '시계', '시장', '시골', '시인',
  '식당', '식사', '식물', '식빵', '신발', '신문', '신호등', '실내',
  '실수', '실험', '심장', '심부름', '심판', '쌀밥',
  // ㅇ
  '아빠', '아침', '아이', '아내', '아들', '악기', '안경', '안내',
  '약속', '약국', '양말', '양파', '양배추', '어머니', '어린이', '얼음',
  '얼굴', '엄마', '엄지', '에어컨', '에너지', '여름', '여행', '여우',
  '여자', '역사', '역할', '연필', '연극', '연어', '열매', '열쇠',
  '열차', '염소', '영화', '영어', '영국', '예술', '오리', '오빠',
  '오징어', '오이', '오후', '옥수수', '온도', '온천', '올림픽', '올빼미',
  '옷장', '와인', '외출', '외국', '요리', '요정', '용기', '우유',
  '우산', '우주', '운동', '운전', '원숭이', '원피스', '원두', '월요일',
  '위로', '위성', '위험', '유리', '유치원', '유머', '육지', '음악',
  '음식', '음료수', '응원', '의사', '의자', '이름', '이불', '이마',
  '이야기', '인사', '인형', '인터넷', '인삼', '일기', '일출', '일요일',
  '일본', '입술', '입구', '입장',
  // ㅈ
  '자전거', '자동차', '자석', '자유', '자장면', '자두', '작가', '작품',
  '잔디', '잠수함', '잠자리', '장갑', '장미', '장난감', '재미', '재료',
  '저녁', '저금통', '저울', '전화', '전기', '전쟁', '전구', '절약',
  '절벽', '점심', '점수', '정원', '정답', '정신', '정문', '제비',
  '제목', '조개', '조각', '조명', '족발', '존경', '종이', '주말',
  '주사', '주머니', '주차장', '주스', '준비', '줄넘기', '줄자', '중간',
  '중국', '중학교', '지구', '지도', '지하철', '지팡이', '지우개', '지진',
  '지폐', '직업', '직원', '진주', '진달래', '진실', '질문', '집안',
  // ㅊ
  '차표', '찬물', '참새', '참외', '참치', '참기름', '창문', '창고',
  '책상', '책가방', '천국', '천재', '천둥', '천사', '천장', '철도',
  '청소', '청바지', '청춘', '체육', '체조', '체온', '초콜릿', '초등학교',
  '추석', '추위', '축구', '축제', '축복', '출발', '출근', '출구',
  '치마', '치즈', '치킨', '치과', '치약', '친구', '친절', '친척',
  '칠판', '칠면조', '침대', '침묵',
  // ㅋ
  '카메라', '카드', '카레', '카페', '칼국수', '캐릭터', '캐나다',
  '컴퓨터', '컴퍼스', '케이크', '코끼리', '코미디', '콘서트', '콩나물',
  '쿠키', '크리스마스', '크레파스', '키보드', '키위',
  // ㅌ
  '타조', '타이어', '탁구', '탁자', '탄생', '탑승', '탕수육', '태양',
  '태풍', '태권도', '태극기', '택시', '택배', '토끼', '토요일', '토마토',
  '통장', '통신', '통일', '투수', '투표', '트럭', '트럼펫', '티켓',
  // ㅍ
  '파도', '파일', '파리', '파인애플', '판다', '판사', '팔찌', '패션',
  '페달', '편지', '편의점', '평화', '평소', '평일', '포도', '포크',
  '폭포', '폭탄', '표시', '표지', '표범', '풀잎', '품질', '풍선',
  '풍경', '풍차', '프린터', '프랑스', '피아노', '피자', '피부', '필통',
  // ㅎ
  '하늘', '하루', '하마', '하품', '학교', '학생', '학원', '한국',
  '한복', '한라산', '한자', '한식', '한강', '할머니', '할아버지', '함정',
  '합창', '합격', '항구', '항공', '항아리', '해바라기', '해변', '해안',
  '해적', '핵심', '행복', '행성', '행사', '향수', '허리', '헌혈',
  '헬멧', '헬리콥터', '현관', '현미경', '현재', '혈액', '협력', '형제',
  '형광등', '혜택', '호랑이', '호박', '호수', '호두', '호떡', '혼자',
  '홍수', '홍차', '홍어', '화분', '화살', '화장', '화면', '화요일',
  '화재', '환자', '환영', '환경', '활동', '황금', '회사', '회의',
  '효도', '효과', '후추', '후식', '후회', '훈장', '휘파람', '휴지',
  '휴식', '휴가', '흑백', '흔적', '희망',
];

void main() async {
  // 키 파일 읽기
  try {
    apiKey = File('api_key.txt').readAsStringSync().trim();
  } catch (e) {
    print('api_key.txt 파일이 없어요!');
    print('프로젝트 폴더에 api_key.txt 만들고 그 안에 API 키를 넣어주세요.');
    return;
  }

  var usedWords = <String>[]; // 이미 쓴 단어
  var myScore = 0;
  var comScore = 0;
  var random = Random();

  // 시작 단어 - 흔한 글자 중 하나 랜덤으로 골라서 사전에서 가져옴
  var starters = ['가', '나', '다', '마', '바', '사', '아', '자', '차', '하',
                  '고', '노', '도', '모', '보', '소', '오', '조', '호'];
  print('끝말잇기 시작한다');
  print('quit 치면 끝, gg 치면 니가 항복하는거');
  print('');
  print('시작을 무슨 단어로 할까나..?');

  var first = await findWord({starters[random.nextInt(starters.length)]}, usedWords, random);
  if (first == null) {
    print('인터넷 안되는듯;; 다시 실행해');
    return;
  }
  String lastWord = first;
  usedWords.add(lastWord);
  print('컴: $lastWord');

  // 게임 루프
  while (true) {
    var lastChar = lastWord[lastWord.length - 1];
    var alts = validStarts(lastChar); // 두음법칙 적용해서 가능한 시작 글자들
    if (alts.length == 1) {
      print('$lastChar 로 시작하는 단어 ㄱㄱ');
    } else {
      print('${alts.join(' 또는 ')} 로 시작하는 단어 ㄱㄱ');
    }
    stdout.write('>> ');

    String? input;
    try {
      input = stdin.readLineSync(encoding: utf8);
    } catch (e) {
      input = '';
    }

    if (input == null) break;
    input = input.trim();

    if (input == 'quit') {
      print('끝~');
      break;
    }

    // 항복!
    if (input == 'gg') {
      print('gg 컴퓨터 승!');
      comScore = myScore + 1; // 컴 점수 한 점 더 주고 끝
      break;
    }

    // 컴퓨터 단어 뜻 물어보기
    if (input == '?' || input == '뭐야' || input == '뭐야?' || input == '그게 뭐야?') {
      print('찾는중...');
      var def = await lookupMeaning(lastWord);
      if (def == null) {
        print('나도 잘 모르겠음;;');
      } else {
        print('$lastWord: $def');
      }
      print('');
      continue;
    }

    // 너무 짧은 단어
    if (input.length < 2) {
      print('두글자이상..');
      print('');
      continue;
    }

    // 첫 글자 검사 (두음법칙 변환 후보들도 다 인정)
    if (!alts.contains(input[0])) {
      if (alts.length == 1) {
        print('$lastChar 로 시작해야됨!!');
      } else {
        print('${alts.join(' 또는 ')} 로 시작해야됨!!');
      }
      print('');
      continue;
    }

    // 이미 쓴 단어
    if (usedWords.contains(input)) {
      print('아까 썼는뎀;;');
      print('');
      continue;
    }

    // 진짜 사전에 있는 단어인지 확인
    print('확인중...');
    var realWord = await checkWord(input);
    if (!realWord) {
      print('그런 단어 없는뎅?');
      print('');
      continue;
    }

    // 통과! 내 단어 등록
    usedWords.add(input);
    lastWord = input;
    myScore = myScore + 1;
    print('컴: $input ㅇㅋ');

    // 컴퓨터 차례 - 사전에서 단어 찾아옴 (두음법칙 변환 후보도 다 시도)
    print('컴 생각중...');
    var nextChar = lastWord[lastWord.length - 1];
    var comWord = await findWord(validStarts(nextChar), usedWords, random);

    if (comWord == null) {
      print('');
      print('컴퓨터 모름 ㅋㅋ');
      print('내가 이김!!!');
      break;
    }

    usedWords.add(comWord);
    lastWord = comWord;
    comScore = comScore + 1;
    print('컴: $comWord');
    print('');
  }

  // 결과 출력
  print('');
  print('--결과--');
  print('나 : $myScore');
  print('컴 : $comScore');
  if (myScore > comScore) {
    print('이김 ㅇㅇ');
  } else if (myScore < comScore) {
    print('이걸 지냐 넌 나가라');
  } else {
    print('까비');
  }
}

// 단어가 진짜 국어사전에 있는지 확인
Future<bool> checkWord(String word) async {
  try {
    var url = Uri.https('opendict.korean.go.kr', '/api/search', {
      'key': apiKey,
      'q': word,
      'req_type': 'json',
      'num': '20',
    });
    var res = await http.get(url);
    var data = jsonDecode(res.body);
    var items = data['channel']['item'];
    if (items == null) return false;
    // 사전엔 '벽-난로' 같이 하이픈/꺽쇠/띄어쓰기가 들어있어서 빼고 비교
    for (var it in items) {
      var dictWord = it['word'].toString()
          .replaceAll('-', '')
          .replaceAll('^', '')
          .replaceAll(' ', '');
      if (dictWord == word) return true;
    }
    return false;
  } catch (e) {
    print('(인터넷 안되는듯;; 그냥 통과)');
    return true;
  }
}

// 컴퓨터가 쓸 단어 찾기 - 먼저 흔한 단어 목록에서 찾고, 없으면 사전 API에서 가져옴
// starts는 두음법칙 변환된 후보 글자들 모음
Future<String?> findWord(Set<String> starts, List<String> used, Random random) async {
  // 먼저 흔한 단어 중에 찾아봄
  var fromCommon = <String>[];
  for (var w in commonWords) {
    if (starts.contains(w[0]) && !used.contains(w)) {
      fromCommon.add(w);
    }
  }
  if (fromCommon.isNotEmpty) {
    return fromCommon[random.nextInt(fromCommon.length)];
  }

  // 흔한 단어에 없으면 사전 API로 검색 - 각 후보 글자로 시도
  for (var startChar in starts) {
    try {
      var url = Uri.https('opendict.korean.go.kr', '/api/search', {
        'key': apiKey,
        'q': startChar,
        'req_type': 'json',
        'method': 'start',
        'num': '100',
        'advanced': 'y',
        'pos': '1', // 명사만
        'sort': 'popular', // 자주 쓰이는 순서로
      });
      var res = await http.get(url);
      var data = jsonDecode(res.body);
      var items = data['channel']['item'];
      if (items == null) continue;

      // 후보 모으기 - 중복은 Set으로 자동 제거
      var pool = <String>{};
      for (var it in items) {
        // 사전 표기('벽-난로' 같은거) 정리
        var w = it['word'].toString()
            .replaceAll('-', '')
            .replaceAll('^', '')
            .replaceAll(' ', '');
        if (w.length < 2 || w.length > 3) continue; // 2~3글자만 (너무 어려운 단어 빼기)
        if (!isKorean(w)) continue; // 한글만
        if (w[0] != startChar) continue; // 첫글자 확인
        if (used.contains(w)) continue; // 안 쓴 거만

        // 명사인지 확인 + 표준어 뜻이 있는지 확인 (방언/북한어/옛말만 있는 단어는 빼기)
        var senses = it['sense'];
        if (senses == null) continue;
        var hasGoodMeaning = false;
        for (var s in senses) {
          if (s['pos'] != '명사') continue;
          // 사전에 쓰이는 둥근 따옴표 ' ' 를 일반 따옴표로 변환해서 비교
          var def = (s['definition']?.toString() ?? '')
              .replaceAll('‘', "'")
              .replaceAll('’', "'");
          var isRef = def.startsWith("'") &&
              (def.contains("'의 방언") || def.contains("'의 북한어") || def.contains("'의 옛말"));
          if (!isRef) {
            hasGoodMeaning = true;
            break;
          }
        }
        if (!hasGoodMeaning) continue;

        pool.add(w);
      }

      if (pool.isNotEmpty) {
        var list = pool.toList();
        return list[random.nextInt(list.length)];
      }
    } catch (e) {
      // 다음 후보 글자로 넘어감
    }
  }
  return null;
}

// 단어 뜻 찾아오기 - 표준어 뜻이 있으면 그거 먼저, 방언/북한어/옛말이면 원래 단어 따라가서 알려줌
Future<String?> lookupMeaning(String word, [int depth = 0]) async {
  if (depth > 2) return null; // 무한 따라가기 방지
  try {
    var url = Uri.https('opendict.korean.go.kr', '/api/search', {
      'key': apiKey,
      'q': word,
      'req_type': 'json',
      'num': '10',
    });
    var res = await http.get(url);
    var data = jsonDecode(res.body);
    var items = data['channel']['item'];
    if (items == null) return null;

    // 일치하는 단어들의 의미 다 모음 (따옴표는 일반 ' 로 통일)
    var meanings = <String>[];
    for (var it in items) {
      var dictWord = it['word'].toString()
          .replaceAll('-', '')
          .replaceAll('^', '')
          .replaceAll(' ', '');
      if (dictWord != word) continue;
      var senses = it['sense'];
      if (senses == null) continue;
      for (var s in senses) {
        var def = (s['definition']?.toString() ?? '')
            .replaceAll('‘', "'")
            .replaceAll('’', "'");
        if (def.isNotEmpty) meanings.add(def);
      }
    }

    if (meanings.isEmpty) return null;

    // 표준어 정의 우선 (방언/북한어/옛말 같이 다른 단어 가리키는 정의 말고)
    for (var def in meanings) {
      var isRef = def.startsWith("'") &&
          (def.contains("'의 방언") || def.contains("'의 북한어") || def.contains("'의 옛말"));
      if (!isRef) return def;
    }

    // 다 방언/북한어 같이 다른 단어 가리키면 → 원래 단어 뜻을 찾아 같이 보여줌
    var refDef = meanings[0];
    var start = refDef.indexOf("'");
    var end = refDef.indexOf("'", start + 1);
    if (start >= 0 && end > start) {
      var standardWord = refDef.substring(start + 1, end);
      if (standardWord != word) {
        var standardMeaning = await lookupMeaning(standardWord, depth + 1);
        if (standardMeaning != null) {
          return '$standardMeaning ($refDef)';
        }
      }
    }
    return '$refDef (원래 단어 뜻은 사전에서도 못 찾았어;;)';
  } catch (e) {
    return null;
  }
}

// 한글로만 이뤄져 있는지 확인 (사전엔 '강-가' 같은 표기가 섞여 있어서)
bool isKorean(String s) {
  for (var i = 0; i < s.length; i++) {
    var c = s.codeUnitAt(i);
    // 한글 음절: 가(AC00) ~ 힣(D7A3)
    if (c < 0xAC00 || c > 0xD7A3) return false;
  }
  return true;
}

// 두음법칙 - 어떤 글자로 시작 가능한지 다 모아서 돌려줌
// 예: '력' → {'력', '역'}, '락' → {'락', '낙'}, '여' → {'여', '녀', '려'}
Set<String> validStarts(String char) {
  if (char.isEmpty) return {char};
  var code = char.codeUnitAt(0);
  if (code < 0xAC00 || code > 0xD7A3) return {char};

  // 한글 음절을 초성/중성/종성으로 쪼개기
  var idx = code - 0xAC00;
  var cho = idx ~/ 588;
  var rest = idx % 588;
  var jung = rest ~/ 28;
  var jong = rest % 28;

  // 이/야/여/요/유 류 모음 (ㅑㅒㅕㅖㅛㅠㅣ)
  var iVowels = {2, 3, 6, 7, 12, 17, 20};

  String make(int newCho) {
    return String.fromCharCode(0xAC00 + (newCho * 21 + jung) * 28 + jong);
  }

  var result = <String>{char};

  if (cho == 5) {
    // ㄹ로 시작
    if (iVowels.contains(jung)) {
      result.add(make(11)); // 력→역
    } else {
      result.add(make(2)); // 락→낙
    }
  } else if (cho == 2 && iVowels.contains(jung)) {
    // ㄴ + 이류 (예: 녀)
    result.add(make(11)); // 녀→여
    result.add(make(5)); // 역방향 녀→려
  } else if (cho == 11 && iVowels.contains(jung)) {
    // ㅇ + 이류 (예: 여)
    result.add(make(2)); // 역방향 여→녀
    result.add(make(5)); // 역방향 여→려
  }

  return result;
}
