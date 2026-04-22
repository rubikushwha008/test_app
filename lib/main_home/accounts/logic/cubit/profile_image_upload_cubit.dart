import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

import 'package:willcartfood/main_home/accounts/repository/account_details_repository.dart';

class ProfileImageUploadCubit extends Cubit<File?> {
  ProfileImageUploadCubit() : super(null);

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImageFromCamera() async {
    final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
        maxHeight: 1000,
        maxWidth: 1000);
    if (image != null) {
      final imageData =
          ProfileDataRepository().uploadProfilePhoto(File(image.path));
      print(imageData);
      emit(File(image.path));
    }
  }

  Future<void> pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
        maxHeight: 1000,
        maxWidth: 1000);
    if (image != null) {
      final imageData =
          ProfileDataRepository().uploadProfilePhoto(File(image.path));
      print(imageData);
      emit(File(image.path));
    }
  }
}
