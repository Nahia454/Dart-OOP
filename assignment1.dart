// Assignment
 //Create same program without using a list.//Ensure that the class attributes of the class are required i.e do not use null safety.


//Make use of the same program, ensure the class attributes are nulable with a default value to ensure there is no null pointer exception.


//Utilize the same program to have a list to store the marks.
// The class properties must be required.
//The Average mark function must use a basic/beginner approach to calculate the average mark.
//i.e no inbuilt functions to calculate the sum of the list or average of the list


//Ensure all approaches utilize a contstructor to initialize the class attributes. And have the right output.

// Approach one
class Student {
  String? name;
  double? subjectOne;
  double? SubjectTwo;
  double? SubjectThree;

  // Constructor with required attributes
  Student({
    this.name ='', 
    this.subjectOne =0.0, 
    this.SubjectTwo =0.0, 
    this.SubjectThree=0.0,
    });

  // Calculate average
  double averageMark() {
    return (subjectOne! + SubjectTwo! + SubjectThree!) / 3;
  }

  // displaying grade based on average
 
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
    else  
       grade='F';
  

  // Display student information
  
    print("student: $name");
    print("Marks: $subjectOne, $SubjectTwo, $SubjectThree");
    print("Average: ${averageMark().toStringAsFixed(2)}");
    print("Grade: $grade");
     
  }
}

void main() {
Student student =Student(
   name:'Ramula',
   subjectOne :70,
   SubjectTwo:85,
   SubjectThree:65
);

  // display student grade
  student.displayGrade();

}
