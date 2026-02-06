import 'package:bloc/bloc.dart';
import 'package:blocpractice/bloc/utils/image_picker_utils.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:meta/meta.dart';

part 'imagepicker_event.dart';
part 'imagepicker_state.dart';

class ImagepickerBloc extends Bloc<ImagepickerEvent, ImagepickerState> {
  final ImagePickerUtils _imagePickerUtils ;
  ImagepickerBloc(this._imagePickerUtils) : super(ImagepickerState()) {

    on<GalleryCapture>(_galleryCapture);
    on<ClearImage>(_clearImage);
  }

  Future<void> _galleryCapture(GalleryCapture event, Emitter<ImagepickerState> emit) async {
    final XFile ? image = await _imagePickerUtils.pickImageFromGallery();
    emit(state.copyWith(imagePath: image));
  }

  void _clearImage(ClearImage event, Emitter<ImagepickerState> emit) {
    emit(state.copyWith(imagePath: null));
  }

}






