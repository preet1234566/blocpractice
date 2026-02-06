part of 'switch_bloc.dart';

class SwitchState extends Equatable {
  final bool value;
  final double sliderValue;

  const SwitchState({
    this.value = false,
    this.sliderValue = 0.1,
  });

  SwitchState copyWith({
    bool? value,
    double? sliderValue,
  }) {
    return SwitchState(
      value: value ?? this.value,
      sliderValue: sliderValue ?? this.sliderValue,
    );
  }

  @override
  List<Object?> get props => [value, sliderValue];
}
