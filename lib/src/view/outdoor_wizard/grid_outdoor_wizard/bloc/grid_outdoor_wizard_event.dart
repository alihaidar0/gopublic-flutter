part of 'grid_outdoor_wizard_bloc.dart';

abstract class GridOutdoorWizardEvent extends Equatable {
  const GridOutdoorWizardEvent();

  @override
  List<Object?> get props => [];
}

class GridOutdoorChangeDateEvent extends GridOutdoorWizardEvent {
  final DateTime date;

  const GridOutdoorChangeDateEvent({required this.date});

  @override
  List<Object> get props => [date];
}

class GridOutdoorIncrementEvent extends GridOutdoorWizardEvent {}

class GridOutdoorDecrementEvent extends GridOutdoorWizardEvent {}
