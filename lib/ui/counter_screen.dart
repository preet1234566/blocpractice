


import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/counter/counter_bloc.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: Text("Counter Example Bloc"),),
      body:Center(
        child: Column(
          mainAxisAlignment:MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            BlocBuilder<CounterBloc,CounterState>(builder: (context,state){
              return
              Text(state.counter.toString(),style: TextStyle(fontSize: 50),);
            }),
          // Text("0",style: TextStyle(fontSize: 50),),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                ElevatedButton(onPressed: (){
                  context.read<CounterBloc>().add(IncrementCounterEvent());

                }, child: Text("Increment",style: TextStyle(fontSize: 20),)),
                SizedBox(width: 10,),
                ElevatedButton(onPressed: (){

                  context.read<CounterBloc>().add(DecrementCounterEvent());

                }, child: Text("Decrement",style: TextStyle(fontSize: 20),)),


              ],),
            )

        ],),
      )

    );
  }
}
