import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bloc/portfolio/portfolio_bloc.dart';
import '../bloc/portfolio/portfolio_state.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff8EC5FC), Color(0xffE0C3FC)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: BlocBuilder<PortfolioBloc, PortfolioState>(
            builder: (context, state) {
              return Container(
                width: 1100,
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(.85),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: const [
                    BoxShadow(blurRadius: 20, color: Colors.black26)
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// HERO SECTION
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Hi, I'm ${state?.name}",
                                  style: GoogleFonts.poppins(
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold)),

                              Text(state.role,
                                  style: GoogleFonts.poppins(fontSize: 20)),

                              const SizedBox(height: 20),

                              Row(
                                children: [
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.teal,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 25, vertical: 15),
                                    ),
                                    onPressed: () {},
                                    child: const Text("Hire Me"),
                                  ),
                                  const SizedBox(width: 20),
                                  OutlinedButton(
                                    onPressed: () {},
                                    child: const Text("Download CV"),
                                  )
                                ],
                              ),

                              const SizedBox(height: 40),

                              Text("About Me",
                                  style: GoogleFonts.poppins(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold)),

                              const SizedBox(height: 10),
                              Text(state.about),
                            ],
                          ),
                        ),

                        /// PROFILE IMAGE
                        Container(
                          width: 200,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              image: NetworkImage(
                                  "https://i.pravatar.cc/300"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 50),

                    /// SKILLS SECTION
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        skill("Flutter"),
                        skill("Firebase"),
                        skill("REST API"),
                        skill("BLoC"),
                        skill("Maps"),
                        skill("Payments"),
                      ],
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget skill(String text) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue,
          child: Text(text[0]),
        ),
        const SizedBox(height: 8),
        Text(text),
      ],
    );
  }
}
