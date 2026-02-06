



import 'package:image_picker/image_picker.dart';

class ImagePickerUtils {

final ImagePicker _picker = ImagePicker();

Future<XFile?> pickImageFromGallery() async {
   final XFile ? image = await _picker.pickImage(source: ImageSource.gallery);
   return image;


}





}