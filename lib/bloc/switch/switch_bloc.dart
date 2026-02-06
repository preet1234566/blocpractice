import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'switch_event.dart';
part 'switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent, SwitchState> {
  SwitchBloc() : super(SwitchState()) {
    on<ToggleSwitch>(_onToggleSwitch);
    on<SliderChanged>(_onSliderChanged);
  }

  void _onToggleSwitch(
      ToggleSwitch event, Emitter<SwitchState> emit) {
    emit(state.copyWith(value: !state.value));
  }

  void _onSliderChanged(
      SliderChanged event, Emitter<SwitchState> emit) {
    emit(state.copyWith(sliderValue: event.sliderValue));
  }
}
