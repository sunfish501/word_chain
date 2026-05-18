void main() {
  String word1 = "응합";
  String word2 = "합체";

  print("word1: $word1");
  print("word1 last char: '${word1[word1.length - 1]}'");

  print("\nword2: $word2");
  print("word2 first char: '${word2[0]}'");

  print("\nComparison:");
  print("Same? ${word1[word1.length - 1] == word2[0]}");
}
