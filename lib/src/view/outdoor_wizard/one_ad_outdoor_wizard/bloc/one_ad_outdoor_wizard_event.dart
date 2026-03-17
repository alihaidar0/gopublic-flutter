part of 'one_ad_outdoor_wizard_bloc.dart';

abstract class OneAdOutdoorWizardEvent extends Equatable {
  const OneAdOutdoorWizardEvent();

  @override
  List<Object?> get props => [];
}

class OneAdOutdoorChangeDateEvent extends OneAdOutdoorWizardEvent {
  final DateTime date;

  const OneAdOutdoorChangeDateEvent({required this.date});

  @override
  List<Object> get props => [date];
}

class OneAdOutdoorIncrementEvent extends OneAdOutdoorWizardEvent {}

class OneAdOutdoorDecrementEvent extends OneAdOutdoorWizardEvent {}
