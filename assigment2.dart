// Approach two using  nullable attributes
class Student {
  String? name;
  double? subjectOne;
  double? subjectTwo;
  double? subjectThree;

  // constructor with nullable attributes
  Student({this.name = "??",
   this.subjectOne = 0, 
   this.subjectTwo = 0, 
   this.subjectThree = 0});

  // Calculate average safely
  double averageMark() {
    
    return (subjectOne!+ subjectTwo! + subjectThree!) / 3;
  }

  // dsplay grade based on average
  void displayGrade() {
    double average = averageMark();
    String grade;

    if (average >= 80) 
       grade='A';
    else if (average >= 70)
       grade ='B';
    else if (average >= 60) 
       grade= 'C';
    else if (average >= 50)
       grade = 'D';
    else  grade='F';
  


    print("Student: ${name ?? "Unknow"}");
    print("Marks: ${subjectOne }, ${subjectTwo}, ${subjectThree}");
    print("Average: ${averageMark().toStringAsFixed(2)}");
    print("Grade: $grade");
  }
  }


void main() {
   Student student = Student(
    name:"Peace",
    subjectOne:78 ,
    subjectTwo:55,
    subjectThree:86 ,
   );
  student.displayGrade();

}
