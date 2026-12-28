import 'package:bloc_state_management/view_model/arithmetic_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArithmeticViewmodel extends Cubit<ArithmeticState> {
  ArithmeticViewmodel() : super(ArithmeticState());
  //result and error are null
  void add(double first, double second) {
    emit(ArithmeticState(result: first + second));
    //new state farkauxa-> jasle bolako xa
  }

  void sub(double first, double second) {
    emit(ArithmeticState(result: first - second));
  }

  void divide(double first, double second) {
    if (second == 0) {
      emit(ArithmeticState(error: 'cannot divide by zero'));
    } else {
      emit(ArithmeticState(result: first / second));
    }
  }

  void multiply(double first, double second) {
    emit(ArithmeticState(result: first * second));
  }
}
