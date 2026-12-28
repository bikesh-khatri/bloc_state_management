import 'package:bloc_state_management/model/student_model.dart';
import 'package:bloc_state_management/view_model/student_event.dart';
import 'package:bloc_state_management/view_model/student_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class StudentViewmodel extends Bloc<StudentEvent, StudentState> {
  StudentViewmodel() : super(const StudentState()) {
    on<AddStudentEvent>(_onAddStudent);
    on<DeleteStudentEvent>(_onDeleteStudent);
  }

  // Add Student Event
  Future<void> _onAddStudent(
    AddStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    await Future<void>.delayed(const Duration(seconds: 1));

    final uuid = const Uuid().v4();
    //Object Create Garne

    final StudentModel studentModel = StudentModel(
      studentId: uuid,
      name: event.name,
      age: event.age,
      course: event.course,
    );
    emit(
      state.copyWith(
        lstStudent: [...state.lstStudent, studentModel],
        isLoading: false,
      ),
    );
  }

  //Delete Student Event
  Future<void> _onDeleteStudent(
    DeleteStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(
      state.copyWith(
        lstStudent: state.lstStudent
            .where((s) => s.studentId != event.studentId)
            .toList(),
      ),
    );
  }
}
