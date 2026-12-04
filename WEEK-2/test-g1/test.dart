
void calculateBonus(int employeeNumber, int salary, int sales, {int bonusRate = 5}) {
  int bonus = 0;
  if (sales >= 5000) {
    bonus = salary * bonusRate ~/ 100;
  }
  print("Employee $employeeNumber: $bonus");
}

void main() {
  List<int> salaries = [1000, 1500, 1200, 2000];
  List<int> sales = [6000, 3000, 7000, 4500];
  int bonusRate = 10;

  for (int i = 0; i < salaries.length; i++) {
    calculateBonus(i + 1, salaries[i], sales[i], bonusRate: bonusRate);
  }
}