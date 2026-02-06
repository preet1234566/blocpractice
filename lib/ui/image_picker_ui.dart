


import 'dart:io';

import 'package:blocpractice/bloc/imagepicker/imagepicker_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ImagePickerUi extends StatefulWidget {
  const ImagePickerUi({super.key});

  @override
  State<ImagePickerUi> createState() => _ImagePickerUiState();
}

class _ImagePickerUiState extends State<ImagePickerUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Picker"),),
body: Center(
  child: BlocBuilder<ImagepickerBloc,ImagepickerState>(
      builder: (context,state){
        if(state.imagePath == null){
          return
            ElevatedButton(onPressed: (){
              context.read<ImagepickerBloc>().add(GalleryCapture());
            }, child: Text("Pick Image"));
        }else{
          return
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.file(File(state.imagePath!.path)),
        SizedBox(height: 20,),

        ElevatedButton(onPressed: (){
          context.read<ImagepickerBloc>().add(ClearImage());

        }, child: Text("Clear Image"))
                ],
              ),
            );
        }

      }


  ),
),
    );
  }
}
