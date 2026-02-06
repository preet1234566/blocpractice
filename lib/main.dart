import 'package:blocpractice/bloc/imagepicker/imagepicker_bloc.dart';
import 'package:blocpractice/ui/counter_screen.dart';
import 'package:blocpractice/ui/favuriote.dart';
import 'package:blocpractice/ui/image_picker_ui.dart';
import 'package:blocpractice/ui/portfolio_ui.dart';
import 'package:blocpractice/ui/switch.dart';
import 'package:blocpractice/ui/todo_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/Favuriote_app/favuriote_app_bloc.dart';
import 'bloc/TodoList/todo_bloc.dart';
import 'bloc/counter/counter_bloc.dart';
import 'bloc/portfolio/portfolio_bloc.dart';
import 'bloc/portfolio/portfolio_event.dart';
import 'bloc/repository /favourite_repository.dart';
import 'bloc/switch/switch_bloc.dart';
import 'bloc/utils/image_picker_utils.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // First Two Example
        // BlocProvider(create: (context) => CounterBloc()),
        // BlocProvider(create: (context) => SwitchBloc()),
        
        // Second Example

        // BlocProvider(create: (context) => ImagepickerBloc(ImagePickerUtils())),


        // BlocProvider(create: (context) => TodoBloc())

        // Third Example
        BlocProvider(create: (context) => FavurioteAppBloc(FavouriteRepository()))
      ],
      // create: (context) => CounterBloc(),
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true
          // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:  BlocProvider(
          create: (_) => PortfolioBloc()..add(LoadPortfolio()),
          child: const HomePage(),
        ),

      ),
    );
  }
}


