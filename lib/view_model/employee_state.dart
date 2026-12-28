import 'package:bloc_state_management/model/employee_model.dart';
import 'package:equatable/equatable.dart';

class EmployeeState extends Equatable {
  const EmployeeState({
    this.lstEmployee = const [],
    this.isLoading = false,
  });
  final List<EmployeeModel> lstEmployee;
  final bool isLoading;
  //copywith
  EmployeeState copyWith({List<EmployeeModel>? lstEmployee, bool? isLoading}) {
    return EmployeeState(
      lstEmployee: lstEmployee ?? this.lstEmployee,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  // object lai compare garda value le compare hunxa aaba
  @override
  List<Object?> get props => [lstEmployee, isLoading];
}
