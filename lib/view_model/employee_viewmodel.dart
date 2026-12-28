import 'package:bloc_state_management/model/employee_model.dart';
import 'package:bloc_state_management/view_model/employee_event.dart';
import 'package:bloc_state_management/view_model/employee_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class EmployeeViewmodel extends Bloc<EmployeeEvent, EmployeeState> {
  EmployeeViewmodel() : super(const EmployeeState()) {
    on<AddEmployeeEvent>(_onAddEmployee);
    on<DeleteEmployeeEvent>(_onDeleteEmployee);
  }

  // Add Employee Event
  Future<void> _onAddEmployee(
    AddEmployeeEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    await Future<void>.delayed(const Duration(seconds: 1));

    final uuid = const Uuid().v4();
    //Object Create Garne

    final EmployeeModel employeeModel = EmployeeModel(
      employeeId: uuid,
      firstName: event.firstName,
      lastName: event.lastName,
      age: event.age,
      department: event.department,
    );
    emit(
      state.copyWith(
        lstEmployee: [...state.lstEmployee, employeeModel],
        isLoading: false,
      ),
    );
  }

  //Delete Employee Event
  Future<void> _onDeleteEmployee(
    DeleteEmployeeEvent event,
    Emitter<EmployeeState> emit,
  ) async {
    emit(
      state.copyWith(
        lstEmployee: state.lstEmployee
            .where((e) => e.employeeId != event.employeeId)
            .toList(),
      ),
    );
  }
}
