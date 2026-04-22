// ignore_for_file: must_be_immutable
part of 'JobPostsModel_cubit.dart';

@immutable
abstract class JobPostsModelState {}

class JobPostsModelInitial extends JobPostsModelState {}

class JobPostsModelLoadingStates extends JobPostsModelState {}

class JobPostsModelLoadedState extends JobPostsModelState {
  late JobPostsModel restaurantData;
  JobPostsModelLoadedState(this.restaurantData);
}
class JobPostsModelErrorState extends JobPostsModelState {
  final String error;
  JobPostsModelErrorState(this.error);
}
