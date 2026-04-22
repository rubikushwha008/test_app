import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/food_module/career_view/Model/file_upload_model.dart';
import 'package:willcartfood/main_home/food_module/career_view/repository/file_upload_repository.dart';

part 'testuploadfile_state.dart';

class TestuploadfileCubit extends Cubit<TestuploadfileState> {
  final FileUploadRepository fileUploadRepository;
  TestuploadfileCubit(this.fileUploadRepository) : super(TestuploadfileState());

  submitFile(File file, String job_id) async {
    try {
      emit(state.copyWith(
        dataLoading: true,
      ));
      final fileData = await fileUploadRepository.uploadImage(file, job_id);
      // emit(state.copyWith());
      emit(state.copyWith(isSuccess: true, fileUploadModel: fileData));
    } catch (e) {
      print("Cache error");
      print(e);
      emit(state.copyWith());
    }
  }
}
