part of 'splash_controller_cubit.dart';

class SplashControllerState extends Equatable {
  final bool loadSplash;
  final bool showSplash;
  const SplashControllerState({
    this.loadSplash = true,
    this.showSplash = false,
  });

  @override
  List<Object> get props => [loadSplash, showSplash];

  SplashControllerState copyWith({
    bool? loadSplash,
    bool? showSplash,
  }) {
    return SplashControllerState(
      loadSplash: loadSplash ?? false,
      showSplash: showSplash ?? false,
    );
  }
}
