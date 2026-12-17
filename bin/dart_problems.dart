// Part 1: Dart problems  (run with: dart run bin/dart_problems.dart)

/// 1. Sum of the even numbers in a list.
int sumOfEvens(List<int> numbers) {
  int sum = 0;
  for (final n in numbers) {
    if (n.isEven) sum += n;
  }
  return sum;
}

/// 2. Count how many times each word appears.
Map<String, int> wordCount(List<String> words) {
  final Map<String, int> counts = {};
  for (final w in words) {
    counts[w] = (counts[w] ?? 0) + 1;
  }
  return counts;
}

/// 3. Student class.
class Student {
  final String name;
  final double gpa;

  const Student({required this.name, required this.gpa});

  bool isHonors() => gpa >= 3.5;

  @override
  String toString() => 'Student(name: $name, gpa: ${gpa.toStringAsFixed(2)})';
}

void main() {
  // 1
  final nums = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  print('1) Sum of evens in $nums = ${sumOfEvens(nums)}');

  // 2
  final words = ['dart', 'flutter', 'dart', 'widget', 'flutter', 'dart'];
  print('2) Word count: ${wordCount(words)}');

  // 3 + 4
  final students = <Student>[
    const Student(name: 'Ahmed', gpa: 3.9),
    const Student(name: 'Sara', gpa: 3.2),
    const Student(name: 'Khalid', gpa: 3.5),
    const Student(name: 'Noura', gpa: 3.7),
    const Student(name: 'Omar', gpa: 2.8),
  ];

  final honors = students.where((s) => s.isHonors()).toList()
    ..sort((a, b) => b.gpa.compareTo(a.gpa)); // highest to lowest

  print('4) Honors students (highest GPA first):');
  for (final s in honors) {
    print('   $s');
  }
}