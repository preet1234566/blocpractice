part of 'imagepicker_bloc.dart';

@immutable
abstract class ImagepickerEvent extends Equatable {
  const ImagepickerEvent();

  @override
  List<Object?> get props => [];
}




class GalleryCapture extends ImagepickerEvent {}

class ClearImage extends ImagepickerEvent {}

