// Name: Krrish Sachdev
// Roll Number: 2380235
// Assignment: Highest Frequency Word Per Line

void main() {
  List<String> sentences = [
    "this is a test this is",
    "hello hello world",
    "dart is fun fun fun"
  ];

  print("The following words have the highest word frequency per line:");

  for (int i = 0; i < sentences.length; i++) {
    String sentence = sentences[i];
    List<String> words = sentence.split(" ");

    Map<String, int> frequencyMap = {};

    for (String word in words) {
      frequencyMap[word] = (frequencyMap[word] ?? 0) + 1;
    }

    int maxFrequency = 0;
    for (int count in frequencyMap.values) {
      if (count > maxFrequency) {
        maxFrequency = count;
      }
    }

    List<String> highestFrequencyWords = [];
    frequencyMap.forEach((word, count) {
      if (count == maxFrequency) {
        highestFrequencyWords.add(word);
      }
    });

    print(
        '${highestFrequencyWords} (appears $maxFrequency times in line ${i + 1})');
  }
}