import 'package:flutter_bloc/flutter_bloc.dart';
import 'portfolio_event.dart';
import 'portfolio_state.dart';

class PortfolioBloc extends Bloc<PortfolioEvent, PortfolioState> {
  PortfolioBloc()
      : super(PortfolioState(
    name: "",
    role: "",
    about: "",
  )) {
    on<LoadPortfolio>((event, emit) {
      emit(PortfolioState(
        name: "Puneet Kumar",
        role: "Flutter Developer",
        about:
        "I am a passionate Flutter Developer specializing in cross-platform apps using Firebase, APIs and state management.",
      ));
    });
  }
}
