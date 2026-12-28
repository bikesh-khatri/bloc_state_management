sealed class EmployeeEvent {}

class AddEmployeeEvent extends EmployeeEvent {
  AddEmployeeEvent({
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.department,
  });

  final String firstName;
  final String lastName;
  final int age;
  final String department;
}

class DeleteEmployeeEvent extends EmployeeEvent {
  DeleteEmployeeEvent({
    required this.employeeId,
  });
  final String employeeId;
}
