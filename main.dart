import 'dart:io';

void main() {
  // Constants
  const double passingGradeThreshold = 60.0;
  const double maxScore = 100.0;
  const double assignmentWeight = 0.2;
  const double midtermWeight = 0.3;
  const double finalExamWeight = 0.5;

  // Ask for student's name
  print("Enter student's full name:");
  String? studentName = stdin.readLineSync();

  // Validate that name is not empty or null
  if (studentName == null || studentName.trim().isEmpty) {
    print("Invalid input. Student name cannot be empty.");
    exit(1);
  }

  // Input variables
  double assignmentScore;
  double midtermScore;
  double finalExamScore;

  // Try-catch for assignment score input
  try {
    print("Enter Assignment score (0-$maxScore):");
    assignmentScore = double.parse(stdin.readLineSync()!);
    if (assignmentScore < 0 || assignmentScore > maxScore) {
      throw FormatException();
    }
  } catch (e) {
    print("Invalid assignment score. Please enter a number between 0 and $maxScore.");
    exit(1);
  }

  // Try-catch for midterm score input
  try {
    print("Enter Midterm score (0-$maxScore):");
    midtermScore = double.parse(stdin.readLineSync()!);
    if (midtermScore < 0 || midtermScore > maxScore) {
      throw FormatException();
    }
  } catch (e) {
    print("Invalid midterm score. Please enter a number between 0 and $maxScore.");
    exit(1);
  }

  // Try-catch for final exam score input
  try {
    print("Enter Final Exam score (0-$maxScore):");
    finalExamScore = double.parse(stdin.readLineSync()!);
    if (finalExamScore < 0 || finalExamScore > maxScore) {
      throw FormatException();
    }
  } catch (e) {
    print("Invalid final exam score. Please enter a number between 0 and $maxScore.");
    exit(1);
  }

  // COMPUTE WEIGHTED AVERAGE
  double finalGrade = (assignmentScore * assignmentWeight) +
                      (midtermScore * midtermWeight) +
                      (finalExamScore * finalExamWeight);

  // KNOW IF PASSED OR FAILED
  String status;
  if (finalGrade >= passingGradeThreshold) {
    status = "Passed";
  } else {
    status = "Failed";
  }

  // OUTCOME
  print("\n=== Student Grade Report ===");
  print("Name: $studentName");
  print("Assignment Score: ${assignmentScore.toStringAsFixed(1)}%");
  print("Midterm Score: ${midtermScore.toStringAsFixed(1)}%");
  print("Final Exam Score: ${finalExamScore.toStringAsFixed(1)}%");
  print("Final Grade: ${finalGrade.toStringAsFixed(1)}%");
  print("Status: $status");
}
