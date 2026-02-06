part of 'imagepicker_bloc.dart';

@immutable
 class ImagepickerState extends Equatable {
  final XFile? imagePath;

  const ImagepickerState({this.imagePath});

  ImagepickerState copyWith({XFile ? imagePath}){
    return ImagepickerState(imagePath: imagePath );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [imagePath];


}


