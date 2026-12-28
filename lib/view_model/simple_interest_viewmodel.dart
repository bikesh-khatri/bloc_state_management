import 'package:bloc_state_management/view_model/simple_interest_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleInterestViewmodel extends Cubit<SimpleInterestState> {
  SimpleInterestViewmodel() : super(SimpleInterestState());
  //result and error are null
  void calculate(double principal, double rate, double time) {
    if (principal <= 0 || rate <= 0 || time <= 0) {
      emit(SimpleInterestState(error: 'values must be greater than zero'));
    } else {
      emit(SimpleInterestState(result: (principal * rate * time) / 100));
      //new state farkauxa-> jasle bolako xa
    }
  }

  void reset() {
    emit(SimpleInterestState());
  }
}
