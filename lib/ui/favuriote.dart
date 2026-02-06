

import 'package:blocpractice/bloc/Favuriote_app/favuriote_app_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Favuriote extends StatefulWidget {
  const Favuriote({super.key});

  @override
  State<Favuriote> createState() => _FavurioteState();
}

class _FavurioteState extends State<Favuriote> {
  @override

  void initState() {
    super.initState();
    context.read<FavurioteAppBloc>().add(FetchFavuriote());
  }

  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Favuriote Items")),
      body: Column(
        children: [
          BlocBuilder<FavurioteAppBloc, FavurioteAppState>(


            builder: (context, state) {
              if(state.status == ListStatus.loading){
                return Container(
                  width: MediaQuery.sizeOf(context).width,
                    height:MediaQuery.sizeOf(context).height*0.8,child: const Center(child: CircularProgressIndicator()));
              }else if(state.status == ListStatus.failure){
                return Center(child: Text(state.message));
              }
              return ListView.builder(
                shrinkWrap: true,
                itemCount: state.favurioteList.length,
                itemBuilder: (context, index) {
                 return ListTile(
                    title: Text(state.favurioteList[index].name),
                    trailing: IconButton(
                      onPressed: () {
                      if(state.favurioteList[index].isFavourite){
                        context.read<FavurioteAppBloc>().add(RemoveFavuriote(index));

                      }else{
                        context.read<FavurioteAppBloc>().add(AddFavuriote(index));
                      }
                      }, icon:state.favurioteList[index].isFavourite ? const Icon(Icons.favorite,color: Colors.red,) : const Icon(Icons.favorite )));
            },
          );})
        ],)

    );
  }
}
