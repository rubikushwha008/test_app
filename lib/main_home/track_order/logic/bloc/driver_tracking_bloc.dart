// import 'package:bloc/bloc.dart';
// import 'package:meta/meta.dart';
// import 'package:willcartfood/main_home/track_order/model/DriverTrackingModel.dart';
// import 'package:willcartfood/main_home/track_order/repository/DriverTrackingRepository.dart';

// part 'driver_tracking_event.dart';
// part 'driver_tracking_state.dart';

// class DriverTrackingBloc
//     extends Bloc<DriverTrackingEvent, DriverTrackingState> {
//   final DriverTrackingRepository driverTrackingRepository;
//   DriverTrackingBloc({required this.driverTrackingRepository})
//       : super(DriverTrackingInitial()) {
//     on<DriverTrackingEvent>((event, emit) async {
//       if (event is LoadDriverLocationEvent) {
//         print('helloLocation...');
//         try {
//           print('getting location');
//           final DriverTrackingModel driverData = await driverTrackingRepository
//               .loadDriverLocationData(refId: event.refId);
//           print("dataafafaa");
//           print(driverData);
//           emit(DriverTrackingLoadedSuccess(driverLocationData: driverData));
//           return;
//         } catch (e) {
//           print("error");
//           return;
//         }
//       }
//       // TODO: implement event handler
//     });
//   }
// }
