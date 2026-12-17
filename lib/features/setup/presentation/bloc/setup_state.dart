import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:equatable/equatable.dart';

class SetupState extends Equatable {
  const SetupState(this.settings);

  final BreathingSettings settings;

  @override
  List<Object> get props => [settings];
}
