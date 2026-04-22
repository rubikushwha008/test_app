import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:willcartfood/main_home/main_home_repository/firebase_repository.dart';

part 'firebasetoken_state.dart';

class FirebasetokenCubit extends Cubit<FirebasetokenState> {
  final FireBaseRepository fireBaseRepository;
  FirebasetokenCubit(this.fireBaseRepository)
      : super(const FirebasetokenState());

  Future<void> updateFirebaseToken() async {
    print('************INNNNNNFIREBASE***********');
    try {
      emit(state.copyWith(dataLoading: true));
      final isTokenUpdated = await fireBaseRepository.updateFirebaseToken();
      emit(state.copyWith(isTokenUpdated: isTokenUpdated));
      print('*********************** $isTokenUpdated');
    } catch (e) {
      print('FIREBASE CATCHHHH>>>>>>>>>>>>>>>>>>');
      print(e);
      emit(state.copyWith(error: e.toString()));
    }
  }
}
