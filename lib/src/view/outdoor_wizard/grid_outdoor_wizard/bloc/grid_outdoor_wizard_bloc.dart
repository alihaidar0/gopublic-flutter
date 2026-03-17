import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'grid_outdoor_wizard_event.dart';
part 'grid_outdoor_wizard_state.dart';

class GridOutdoorWizardBloc
    extends Bloc<GridOutdoorWizardEvent, GridOutdoorWizardState> {
  DateTime date = DateTime.now();
  int duration = 0;

  GridOutdoorWizardBloc()
      : super(GridOutdoorWizardState(date: DateTime.now(), duration: 0)) {
    on<GridOutdoorChangeDateEvent>((event, emit) {
      date = event.date;
      emit(GridOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<GridOutdoorIncrementEvent>((event, emit) {
      duration++;
      emit(GridOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
    on<GridOutdoorDecrementEvent>((event, emit) {
      duration--;
      emit(GridOutdoorWizardState(
        date: date,
        duration: duration,
      ));
    });
  }
}
