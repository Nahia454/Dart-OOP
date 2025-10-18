// Approach three using list to store the marks

class Student {
  String name;
  List<double> marks; // list to store marks
  

  // constructor with required attributes
  Student({required this.name, required this.marks});


  double calculateAverage() {
    double sum = 0;
    for (int i = 0 ; i < marks.length; i++) {
      sum += marks [i]; // add each mark to total
    }
    return sum / marks.length; // divide by number of marks
  }

  // display grade based on average
  void displayGrade(){ 
    double average = calculateAverage();
    String grade;

    if (average >= 80) 
       grade ='A';
    else if (average >= 70) 
       grade ='B';
    else if (average >= 60)
       grade ='C';
    else if (average >= 50)
       grade = 'D';
    else 
       grade= 'F';
  

  // display student information
    print("Student Name: $name");
    for (int i=0; i < marks.length; i++){
      print('Subject${i + 1} :${marks[i]}');
    }
    print("Average: ${calculateAverage().toStringAsFixed(2)}");
    print("Grade: $grade");
  }
  }

void main() {
  Student student =Student(
    name:'Dorothy',
    marks:[85,76,96],
  );
  
  student.displayGrade();

  
}
