import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'one_ad_outdoor_wizard_event.dart';

part 'one_ad_outdoor_wizard_state.dart';

class OneAdOutdoorWizardBloc
    extends Bloc<OneAdOutdoorWizardEvent, OneAdOutdoorWizardState> {
  DateTime date = DateTime.now();
  int duration = 0;

  OneAdOutdoorWizardBloc()
      : super(OneAdOutdoorWizardState(date: DateTime.now(), duration: 0)) {
    on<ChangeDateEvent>((event, emit) {
      date = event.date;
      emit(OneAdOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<IncrementEvent>((event, emit) {
      duration++;
      emit(OneAdOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<DecrementEvent>((event, emit) {
      duration--;
      emit(OneAdOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
  }
}
