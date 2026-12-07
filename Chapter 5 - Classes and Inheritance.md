# Chapter 5 - Classes and Inheritance

Dart supports objects and classes. A class describes the data an object stores and the methods it can use. An object is an instance of that class. We will use `Person` and `Student` to see how this works.

## 1. Defining a Class

Here is our `Person` class.

```dart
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
```

`name` and `age` are **instance variables**, also called fields. Each person has their own values. `greet()` is an **instance method**, which is a function that works with an object's data.

`Person(this.name, this.age)` is the **constructor**. It creates a person and initializes the fields using the arguments we supply. Here, `this.name` refers to the new object's `name` field. A constructor has no return type.

Sources: [Classes — Dart Documentation](https://dart.dev/language/classes), [Constructors — Dart Documentation](https://dart.dev/language/constructors)

### Naming Conventions

Use `UpperCamelCase` for class names such as `Person` and `Student`. Use `lowerCamelCase` for object variables, fields, and methods, such as `person`, `name`, and `greet`. These are style conventions. Dart is case-sensitive, so `Person` and `person` are different names.

Source: [Effective Dart: Style](https://dart.dev/effective-dart/style)

## 2. Creating and Updating an Object

In `main()`, we create a person by calling the constructor.

```dart
final Person person = Person('Alex', 30);
print(person);
print(person.greet());
```

This creates a person whose name is `'Alex'` and age is `30`. The dot lets us access fields or call methods. `greet()` returns the greeting, and `print()` displays it.

We can change the fields using the same dot syntax.

```dart
person.name = 'Jordan';
person.age = 31;
print(person); // Person(name: Jordan, age: 31)
```

These assignments update the existing person's name and age.

Source: [Classes — Using Class Members](https://dart.dev/language/classes#using-class-members)

## 3. Standard Methods and `toString()`

Our `Person` class implicitly extends Dart's `Object` class, which provides `toString()`. This method returns a string representation of an object. We give it our own implementation so that printing a person shows their name and age.

The `@override` annotation marks a method that replaces an inherited member. It helps the analyzer check that we are overriding an existing member.

When we call `print(person)`, Dart uses the object's `toString()` result. We can also call `person.toString()` directly to get the text without printing it.

Sources: [Object.toString — Dart API](https://api.dart.dev/dart-core/Object/toString.html), [print — Dart API](https://api.dart.dev/dart-core/print.html), [Extend a Class — Overriding Members](https://dart.dev/language/extend#overriding-members)

## 4. Inheritance with `extends`

We use `extends` to create a subclass that builds on another class. Here, `Student` is a subclass of `Person`, and `Person` is its superclass.

```dart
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
```

`Student` inherits `name` and `age`. It adds its own `major` field and `study()` method. It also gives `greet()` and `toString()` its own implementations.

The constructor uses `this.major` to initialize the new field. After the colon, `super(name, age)` calls the `Person` constructor to initialize the inherited fields. Constructors are not inherited, so `Student` defines its own constructor.

Inside `Student.greet()`, `super.greet()` calls `Person.greet()`. We reuse that greeting and add the student's major.

We can create and update a student in `main()`.

```dart
final Student student = Student('Sam', 20, 'Computer Science');
print(student);
print(student.greet());
print(student.study());

student.age = 21;
student.major = 'Mathematics';
print(student); // Student(name: Sam, age: 21, major: Mathematics)
print(student.study()); // Sam is studying Mathematics.
```

This changes both an inherited field, `age`, and the student's own field, `major`.

Sources: [Extend a Class — Dart Documentation](https://dart.dev/language/extend), [Constructors — Constructor Inheritance](https://dart.dev/language/constructors#constructor-inheritance)

## 5. Overloading, Overriding, and Method Calls

**Method overloading** means declaring several methods with the same name but different parameter lists. Dart does not support this for ordinary methods. We cannot declare separate `greet()` and `greet(String name)` methods in the same class. We can use different names or one method with optional parameters instead.

**Overriding** means giving an inherited method a new implementation. Our `Student.greet()` overrides `Person.greet()` with the same return type and parameter list. An override must have a compatible signature; incompatible changes cause an analyzer error.

For an ordinary instance method call, Dart chooses the implementation based on the actual object.

```dart
final Person studentAsPerson = student;
print(studentAsPerson.greet());
```

Although the variable is declared as `Person`, it refers to our `Student` object. The call uses `Student.greet()` and prints `Hi, my name is Sam. I study Mathematics.`. Calling `person.greet()` uses `Person.greet()` because that object is a `Person`.

If a subclass does not override a method, it uses the inherited implementation. We can explicitly call the superclass version with `super`, as in `super.greet()`.

Sources: [Effective Dart: Design — Overloading](https://dart.dev/effective-dart/design#avoid-using-runtime-type-tests-to-fake-overloading), [Extend a Class — Overriding Members](https://dart.dev/language/extend#overriding-members), [Dart Language Specification — Lookup and Instance Method Invocation](https://spec.dart.dev/DartLangSpecDraft.pdf)

## 6. Multiple Inheritance

A Dart class can extend only one superclass. `Student` cannot extend two classes with `extends Person, AnotherClass`.

Dart also supports **mixins**, which let a class reuse additional code through the `with` keyword. A class can use more than one mixin while still extending only one superclass.

Sources: [Classes — Dart Documentation](https://dart.dev/language/classes), [Mixins — Dart Documentation](https://dart.dev/language/mixins)

## 7. Running the Example Program

The complete program is in [Chapter 5 - classes_inheritance.dart](Chapter%205%20-%20classes_inheritance.dart). Open a terminal in the folder containing the file and run:

```
dart run "Chapter 5 - classes_inheritance.dart"
```

The expected output is:

```text
=== 1. Creating a Person ===
Person(name: Alex, age: 30)
Hi, my name is Alex.

=== 2. Changing Person Variables ===
Person(name: Jordan, age: 31)

=== 3. Creating a Student ===
Student(name: Sam, age: 20, major: Computer Science)
Hi, my name is Sam. I study Computer Science.
Sam is studying Computer Science.

=== 4. Changing Student Variables ===
Student(name: Sam, age: 21, major: Mathematics)
Sam is studying Mathematics.

=== 5. Calling an Overridden Method ===
Hi, my name is Sam. I study Mathematics.
```

For help installing Dart, see [Chapter 1 - Dart Overview and Setup](Chapter%201%20-%20Dart%20Overview%20and%20Setup.md).

Source: [Dart Run — Dart Documentation](https://dart.dev/tools/dart-run)

## 8. Resources

### References and Tools

1. [Classes — Dart Documentation](https://dart.dev/language/classes)
2. [Constructors — Dart Documentation](https://dart.dev/language/constructors)
3. [Effective Dart: Style](https://dart.dev/effective-dart/style)
4. [Object.toString — Dart API](https://api.dart.dev/dart-core/Object/toString.html)
5. [print — Dart API](https://api.dart.dev/dart-core/print.html)
6. [Extend a Class — Dart Documentation](https://dart.dev/language/extend)
7. [Effective Dart: Design](https://dart.dev/effective-dart/design)
8. [Dart Language Specification](https://spec.dart.dev/DartLangSpecDraft.pdf)
9. [Mixins — Dart Documentation](https://dart.dev/language/mixins)
10. [Dart Run — Dart Documentation](https://dart.dev/tools/dart-run)

### Additional Learning Resources

- [Dart's Official Tutorial](https://dart.dev/learn/tutorial)
- [DartPad](https://dartpad.dev/)
