import 'package:blocpractice/bloc/switch/switch_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SwitchExample extends StatefulWidget {
  const SwitchExample({super.key});

  @override
  State<SwitchExample> createState() => _SwitchExampleState();
}

class _SwitchExampleState extends State<SwitchExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Switch Example")),
      body: Column(
        children: [
          /// 🔹 SWITCH (only listens to bool)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Notifications",
                  style: TextStyle(fontSize: 20),
                ),
                BlocSelector<SwitchBloc, SwitchState, bool>(
                  selector: (state) => state.value,
                  builder: (context, value) {
                    print(value);
                    return Switch(
                      value: value,
                      onChanged: (_) {
                        context
                            .read<SwitchBloc>()
                            .add(ToggleSwitch());
                      },
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// 🔹 CONTAINER (depends on switch + slider)
          BlocBuilder<SwitchBloc, SwitchState>(
            buildWhen: (previous, current) =>
            previous.value != current.value ||
                previous.sliderValue != current.sliderValue,
            builder: (context, state) {
              return Container(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.8,
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(
                    state.value ? state.sliderValue : 0.2,
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 20),

          /// 🔹 SLIDER (only listens to sliderValue)
          BlocBuilder<SwitchBloc, SwitchState>(
            buildWhen: (previous, current) =>
            previous.sliderValue != current.sliderValue,
            builder: (context, state) {
              print(state.sliderValue);
              return Slider(
                value: state.sliderValue,
                min: 0,
                max: 1,
                onChanged: (progress) {
                  context
                      .read<SwitchBloc>()
                      .add(SliderChanged(progress));
                },
              );
            },
          ),

          const SizedBox(height: 20),

          MaterialButton(
            height: 50,
            minWidth: 200,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            color: Colors.blue,
            onPressed: () {
              Navigator.pushNamed(context, "/counter");
            },
            child: const Text(
              "Next",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
        ],
      ),
    );
  }
}
