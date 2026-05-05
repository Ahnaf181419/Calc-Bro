enum Grade {
  aPlus('A+', 4.00, 80),
  a('A', 3.75, 75),
  aMinus('A-', 3.50, 70),
  bPlus('B+', 3.25, 65),
  b('B', 3.00, 60),
  bMinus('B-', 2.75, 55),
  cPlus('C+', 2.50, 50),
  c('C', 2.25, 45),
  d('D', 2.00, 40),
  f('F', 0.00, 0);

  const Grade(this.label, this.points, this.minPercentage);

  final String label;
  final double points;
  final int minPercentage;

  static Grade fromLabel(String label) {
    return Grade.values.firstWhere(
      (g) => g.label == label,
      orElse: () => Grade.f,
    );
  }

  static List<Grade> get allGrades => Grade.values.reversed.toList();
}
