class Student {
  String name;
  String email;
  String course;

  Student({
    required this.name,
    required this.email,
    required this.course,
  });
}

// GLOBAL LIST (acts like database)
List<Student> students = [];