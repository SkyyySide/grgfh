
void main() {

  List<String> students = [
    'Иванов Иван',
    'Петрова Мария',
    'Сидоров Петр',
    'Козлова Анна',
    'Николаев Дмитрий',
    'Смирнова Ольга'];

  List<String> subjects = [
    'Математика',
    'Физика',
    'Химия',
    'Информатика'];

  
  List<List<int>> grades = [
    [5, 4, 5, 4], 
    [4, 5, 4, 5], 
    [3, 4, 3, 4], 
    [5, 5, 5, 5], 
    [4, 3, 4, 3], 
    [4, 4, 4, 4], ];

  
  print('Список студентов');
  for (int i = 0; i < students.length; i++) {
    print('${i + 1}. ${students[i]}');
  }
  print('Список предметов');
  for (int i = 0; i < subjects.length; i++) {
    print('${i + 1}. ${subjects[i]}');
  }

  
  print('Оценки студентов');
  for (int i = 0; i < students.length; i++) {
    print('${students[i]}:');
    for (int j = 0; j < subjects.length; j++) {
      print('  ${subjects[j]}: ${grades[i][j]}');
    }
  }

  
  print('Средний балл по предметам');
  for (int j = 0; j < subjects.length; j++) {
    double sum = 0;
    for (int i = 0; i < students.length; i++) {
      sum += grades[i][j];
    }
    double avg = sum / students.length;
    print('${subjects[j]}: ${avg.toStringAsFixed(2)}');
  }

  
  print('Средний балл студентов');
  List<double> studentAvg = [];
  for (int i = 0; i < students.length; i++) {
    double sum = 0;
    for (int j = 0; j < subjects.length; j++) {
      sum += grades[i][j];
    }
    double avg = sum / subjects.length;
    studentAvg.add(avg);
    print('${students[i]}: ${avg.toStringAsFixed(2)}');
  }

  
  double bestAvg = studentAvg.reduce((a, b) => a > b ? a : b);
  int bestIndex = studentAvg.indexOf(bestAvg);
  print('Лучший студент');
  print('${students[bestIndex]} (средний балл: ${bestAvg.toStringAsFixed(2)})');

  
  List<double> subjectAvg = [];
  for (int j = 0; j < subjects.length; j++) {
    double sum = 0;
    for (int i = 0; i < students.length; i++) {
      sum += grades[i][j];
    }
    subjectAvg.add(sum / students.length);
  }
  double minSubjAvg = subjectAvg.reduce((a, b) => a < b ? a : b);
  int minSubjIndex = subjectAvg.indexOf(minSubjAvg);
  print('Предмет с наименьшим средним баллом');
  print('${subjects[minSubjIndex]} (${minSubjAvg.toStringAsFixed(2)})');

  
  double totalSum = 0;
  for (int i = 0; i < students.length; i++) {
    for (int j = 0; j < subjects.length; j++) {
      totalSum += grades[i][j];
    }
  }
  double totalAvg = totalSum / (students.length * subjects.length);
  print('Общий средний балл группы');
  print(totalAvg.toStringAsFixed(2));


  print('Перечень предметов');
  for (int i = 0; i < subjects.length; i++) {
    print('${i + 1}. ${subjects[i]}');
  }
  print('Количество предметов: ${subjects.length}');


  print('Студенты, у которых нет ни одной оценки 2');
  for (int i = 0; i < students.length; i++) {
    bool hasTwo = false;
    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] == 2) {
        hasTwo = true;
        break;
      }
    }
    if (!hasTwo) {
      print(students[i]);
    }
  }


  print('Студенты, у которых все оценки не ниже 4 ');
  for (int i = 0; i < students.length; i++) {
    bool allGood = true;
    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] < 4) {
        allGood = false;
        break;
      }
    }
    if (allGood) {
      print(students[i]);
    }
  }
}