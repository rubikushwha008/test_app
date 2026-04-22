part of 'testuploadfile_cubit.dart';

class TestuploadfileState extends Equatable {
  final bool dataLoading;
  final bool? isSuccess;
  final FileUploadModel? fileUploadModel;
  const TestuploadfileState(
      {this.dataLoading = false, this.isSuccess, this.fileUploadModel});

  @override
  List<Object?> get props => [dataLoading, isSuccess, fileUploadModel];

  TestuploadfileState copyWith(
      {bool? dataLoading, bool? isSuccess, FileUploadModel? fileUploadModel}) {
    return TestuploadfileState(
        dataLoading: dataLoading ?? false,
        isSuccess: isSuccess ?? false,
        fileUploadModel: fileUploadModel ?? this.fileUploadModel);
  }
}
