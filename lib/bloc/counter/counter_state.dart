part of 'counter_bloc.dart';

@immutable
 class CounterState extends Equatable {

  final int counter;
  const CounterState({this.counter=0});

  CounterState copyWith({int? counter}){
    return CounterState(counter: counter ?? this.counter); // this method create the new instance of the class that helps to update the state or override the state with the new value
  }

  @override
  List<Object?> get props => [counter];
}





