part of 'one_ad_outdoor_wizard_bloc.dart';

abstract class OneAdOutdoorWizardEvent extends Equatable {
  const OneAdOutdoorWizardEvent();

  @override
  List<Object?> get props => [];
}

class ChangeDateEvent extends OneAdOutdoorWizardEvent {
  final DateTime date;

  const ChangeDateEvent({required this.date});

  @override
  List<Object> get props => [date];
}

class IncrementEvent extends OneAdOutdoorWizardEvent {}

class DecrementEvent extends OneAdOutdoorWizardEvent {}
