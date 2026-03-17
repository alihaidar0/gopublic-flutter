part of 'indoor_wizard_bloc.dart';

class IndoorWizardState extends Equatable {
  final DateTime date;
  final int duration;

  const IndoorWizardState({
    required this.duration,
    required this.date,
  });

  @override
  List<Object?> get props => [date, duration];
}
