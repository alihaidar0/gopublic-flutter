part of 'grid_outdoor_wizard_bloc.dart';

abstract class GridOutdoorWizardEvent extends Equatable {
  const GridOutdoorWizardEvent();

  @override
  List<Object?> get props => [];
}

class ChangeDateEvent extends GridOutdoorWizardEvent{
  final DateTime date;
  const ChangeDateEvent({required this.date});

  @override
  List<Object> get props => [date];
}

class IncrementEvent extends GridOutdoorWizardEvent {}

class DecrementEvent extends GridOutdoorWizardEvent {}


