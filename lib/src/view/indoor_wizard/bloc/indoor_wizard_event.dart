part of 'indoor_wizard_bloc.dart';

abstract class IndoorWizardEvent extends Equatable {
  const IndoorWizardEvent();

  @override
  List<Object?> get props => [];
}

class ChangeDateEvent extends IndoorWizardEvent {
  final DateTime date;

  const ChangeDateEvent({required this.date});

  @override
  List<Object> get props => [date];
}

class IncrementEvent extends IndoorWizardEvent {}

class DecrementEvent extends IndoorWizardEvent {}
