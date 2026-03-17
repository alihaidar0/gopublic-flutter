part of 'one_ad_outdoor_wizard_bloc.dart';

class OneAdOutdoorWizardState extends Equatable {
  final DateTime date;
  final int duration;

  const OneAdOutdoorWizardState({
    required this.duration,
    required this.date,
  });

  @override
  List<Object?> get props => [date, duration];
}
