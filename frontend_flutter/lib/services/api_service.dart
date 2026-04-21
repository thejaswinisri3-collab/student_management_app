class ApiService {
  // In-memory database to replace the Node.js backend
  static final List<Map<String, dynamic>> _students = [];

  static Future<bool> login(String username, String password) async {
    // Simulating network delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    if (username == 'admin' && password == '1234') {
      return true;
    }
    return false;
  }

  static Future<List<dynamic>> getStudents() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Return a copy of the list so it mimics an API response
    return List.from(_students);
  }

  static Future<bool> addStudent(Map<String, String> studentData) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _students.add(studentData);
    return true;
  }

  static Future<bool> updateStudent(int index, Map<String, String> studentData) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (index >= 0 && index < _students.length) {
      _students[index] = studentData;
      return true;
    }
    return false;
  }

  static Future<bool> deleteStudent(int index) async {
    await Future.delayed(const Duration(milliseconds: 300));
    if (index >= 0 && index < _students.length) {
      _students.removeAt(index);
      return true;
    }
    return false;
  }
}
