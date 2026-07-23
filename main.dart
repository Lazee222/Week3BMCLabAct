// Online Dart Editor for free
// Write, Edit and Run your Dart code using Dart Online Compiler

import 'dart:io';

void main() {

    bool running = true;
    while(running){
    print("---------------------------------");
    print("1. Budget Tracker");
    print("2. Grade Calculator");
    print("3. Exit");

    stdout.write("choose the three option (1-3):");
    String? choice = stdin.readLineSync();

    switch (choice) {
        case '1':
            budgetTracker();
            break;
        case '2':
            gradeCalculator();
            break;
        case '1':
            running = false;
            print("thankyou for using aliah helper app");
            break;
            default:
            print('Invalid Option');
    }
    }
}

void budgetTracker() {
  stdout.write("Enter Monthly Allowance: ");
  double? allowance = double.tryParse(stdin.readLineSync() ?? "");

  if (allowance == null || allowance <= 0) {
        print("Invalid allowance.");
        return;
  }

      stdout.write("Food expenses: ");
      double? food = double.tryParse(stdin.readLineSync() ?? "");
    
      stdout.write("Transportation expenses: ");
      double? transport = double.tryParse(stdin.readLineSync() ?? "");
    
      stdout.write("School expenses: ");
      double? school = double.tryParse(stdin.readLineSync() ?? "");
    
      stdout.write("Other expenses: ");
      double? others = double.tryParse(stdin.readLineSync() ?? "");

  if (food == null || transport == null || school == null || others == null) {
        print("Invalid expenses entered.");
        return;
  }
  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;
  
  double foodPercent = (food / allowance) * 100;
  double transportPercent = (transport / allowance) * 100;
  double schoolPercent = (school / allowance) * 100;
  double othersPercent = (others / allowance) * 100;
  
  print("----------------");
  print("Allowance: $allowance");
  print("Total Expenses: $totalExpenses");
  print("Remaining: $remaining");
  
  print("----------------");
  print("Food: $foodPercent%");
  print("Transportation: $transportPercent%");
  print("School: $schoolPercent%");
  print("Others: $othersPercent%");

  
}

void gradeCalculator() {
  print("Grade Calculator");

  stdout.write("Enter number of quizzes: ");
  int? numberOfQuizzes = int.tryParse(stdin.readLineSync() ?? "");

  if (numberOfQuizzes == null || numberOfQuizzes <= 0) {
    print("Invalid number of quizzes.");
    return;
  }

  double totalQuiz = 0;
  int validQuiz = 0;

  // Loop for quiz scores
  for (int i = 1; i <= numberOfQuizzes; i++) {
    stdout.write("Enter Quiz $i score: ");
    double? quizScore = double.tryParse(stdin.readLineSync() ?? "");

    if (quizScore == null || quizScore < 0 || quizScore > 100) {
      print("Invalid score.");
      return;
    }

    totalQuiz += quizScore;   // += operator
    validQuiz++;              // ++ operator
  }

  double quizAverage = totalQuiz / numberOfQuizzes;

  stdout.write("Enter Midterm score: ");
  double? midtermScore = double.tryParse(stdin.readLineSync() ?? "");

  if (midtermScore == null || midtermScore < 0 || midtermScore > 100) {
    print("Invalid Midterm score.");
    return;
  }

  stdout.write("Enter Final Exam score: ");
  double? finalScore = double.tryParse(stdin.readLineSync() ?? "");

  if (finalScore == null || finalScore < 0 || finalScore > 100) {
    print("Invalid Final Exam score.");
    return;
  }

  double finalGrade =
      (quizAverage * 0.30) +
      (midtermScore * 0.30) +
      (finalScore * 0.40);

  print("---RESULT---");
  print("Quiz Average: $quizAverage");
  print("Final Grade: $finalGrade");
  print("Valid Quiz Entries: $validQuiz");


  if (finalGrade >= 90) {
    print("Excellent, Aliah! Grade: A");
  } else if (finalGrade >= 80) {
    print("Very good, Aliah! Grade: B");
  } else if (finalGrade >= 70) {
    print("Good, Aliah! Grade: C");
  } else if (finalGrade >= 60) {
    print("Needs improvement. Grade: D");
  } else {
    print("At risk, Aliah. Grade: F");
  }
}
