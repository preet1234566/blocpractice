part of 'switch_bloc.dart';

abstract class SwitchEvent extends Equatable {
  const SwitchEvent();

  @override
  List<Object?> get props => [];
}

class ToggleSwitch extends SwitchEvent {}

class SliderChanged extends SwitchEvent {
  final double sliderValue;
  const SliderChanged(this.sliderValue);

  @override
  List<Object?> get props => [sliderValue];
}
