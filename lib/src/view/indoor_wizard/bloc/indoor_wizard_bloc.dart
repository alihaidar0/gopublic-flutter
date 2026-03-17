import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'indoor_wizard_event.dart';
part 'indoor_wizard_state.dart';

class IndoorWizardBloc extends Bloc<IndoorWizardEvent, IndoorWizardState> {
  DateTime date = DateTime.now();
  int duration = 0;

  IndoorWizardBloc()
      : super(IndoorWizardState(date: DateTime.now(), duration: 0)) {
    on<ChangeDateEvent>((event, emit) {
      date = event.date;
      emit(IndoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<IncrementEvent>((event, emit) {
      duration++;
      emit(IndoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<DecrementEvent>((event, emit) {
      duration--;
      emit(IndoorWizardState(
        date: date,
        duration: duration,
      ));
    });
  }
}
