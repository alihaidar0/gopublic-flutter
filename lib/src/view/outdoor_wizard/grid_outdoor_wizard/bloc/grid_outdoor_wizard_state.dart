part of 'grid_outdoor_wizard_bloc.dart';

class GridOutdoorWizardState extends Equatable {
  final DateTime date;
  final int duration;

  const GridOutdoorWizardState({
    required this.duration,
    required this.date,
  });

  @override
  List<Object?> get props => [date, duration];
}
