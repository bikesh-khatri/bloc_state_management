import 'package:bloc_state_management/model/student_model.dart';
import 'package:equatable/equatable.dart';

class StudentState extends Equatable {
  const StudentState({
    this.lstStudent = const [],
    this.isLoading = false,
  });
  final List<StudentModel> lstStudent;
  final bool isLoading;
  //copywith
  StudentState copyWith({List<StudentModel>? lstStudent, bool? isLoading}) {
    return StudentState(
      lstStudent: lstStudent ?? this.lstStudent,
      isLoading: isLoading ?? this.isLoading,
    );
  }
// object lai compare garda value le compare hunxa aaba
  @override
  List<Object?> get props => [lstStudent,isLoading];
}
