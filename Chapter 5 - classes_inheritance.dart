void main() {
  print('=== 1. Creating a Person ===');
  final Person person = Person('Alex', 30);
  print(person);
  print(person.greet());

  print('\n=== 2. Changing Person Variables ===');
  person.name = 'Jordan';
  person.age = 31;
  print(person);

  print('\n=== 3. Creating a Student ===');
  final Student student = Student('Sam', 20, 'Computer Science');
  print(student);
  print(student.greet());
  print(student.study());

  print('\n=== 4. Changing Student Variables ===');
  student.age = 21;
  student.major = 'Mathematics';
  print(student);
  print(student.study());

  print('\n=== 5. Calling an Overridden Method ===');
  final Person studentAsPerson = student;
  print(studentAsPerson.greet());
}

class Person {
  String name;
  int age;

  Person(this.name, this.age);

  String greet() {
    return 'Hi, my name is $name.';
  }

  @override
  String toString() {
    return 'Person(name: $name, age: $age)';
  }
}

class Student extends Person {
  String major;

  Student(String name, int age, this.major) : super(name, age);

  @override
  String greet() {
    return '${super.greet()} I study $major.';
  }

  String study() {
    return '$name is studying $major.';
  }

  @override
  String toString() {
    return 'Student(name: $name, age: $age, major: $major)';
  }
}
