import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../model/location_by_prediction_model.dart';
import '../repository/location_by_prediction_repository.dart';

part 'select_ride_address_state.dart';

class SelectRideAddressCubit extends Cubit<SelectRideAddressState> {
  SelectRideAddressCubit()
      : super(SelectRideAddressState(
            pickController: TextEditingController(),
            dropController: TextEditingController(),
            textFieldData: const []));

  Future<void> getLocation() async {
    try {
      final location =
          await LocationByPredictionRepository().fetchAddressByGPSPosition();
      final pickController = TextEditingController(text: location.address);
      emit(state.copyWith(
          pickupSelectAddress: location, pickController: pickController));
    } catch (e) {
      emit(state.copyWith());
    }
  }

  void swapAllLocations() {
    final locations = <SearchAddressDataModel?>[
      state.pickupSelectAddress,
      ...state.textFieldData!.asMap().entries.map((e) {
        switch (e.key) {
          case 0:
            return state.drop1SelectAddress;
          case 1:
            return state.drop2SelectAddress;
          case 2:
            return state.drop3SelectAddress;
          case 3:
            return state.drop4SelectAddress;
          case 4:
            return state.drop5SelectAddress;
          default:
            return null;
        }
      }),
      state.textFieldData!.isEmpty ? state.dropSelectAddress : null,
    ].where((element) => element != null).toList();

    // Reverse the locations
    final reversedLocations = locations.reversed.toList();

    // Update pickup
    state.pickupSelectAddress = reversedLocations[0];
    state.pickController.text = state.pickupSelectAddress!.address;

    // Update textFieldData and drop-off
    final newTextFieldData = <Map<String, dynamic>>[];
    if (reversedLocations.length > 2) {
      // Handle intermediate stops
      for (int i = 1; i < reversedLocations.length - 1; i++) {
        final controller =
            TextEditingController(text: reversedLocations[i]!.address);
        final focusNode = FocusNode();
        newTextFieldData.add({
          'controller': controller,
          'focusNode': focusNode,
          'hint': 'Enter Stop ${i}',
        });
      }
    }

    // Update drop-off
    final newDropAddress = reversedLocations.last;
    if (newTextFieldData.isEmpty) {
      state.dropSelectAddress = newDropAddress;
      state.dropController.text = newDropAddress!.address;
    } else {
      switch (newTextFieldData.length) {
        case 1:
          state.drop1SelectAddress = newDropAddress;
        case 2:
          state.drop2SelectAddress = newDropAddress;
        case 3:
          state.drop3SelectAddress = newDropAddress;
        case 4:
          state.drop4SelectAddress = newDropAddress;
        case 5:
          state.drop5SelectAddress = newDropAddress;
      }
    }

    // Dispose old focus nodes and update textFieldData
    for (var entry in state.textFieldData!) {
      entry['focusNode'].dispose();
    }
    state.textFieldData = newTextFieldData;

    emit(state.copyWith(
      pickupSelectAddress: state.pickupSelectAddress,
      dropSelectAddress:
          state.textFieldData!.isEmpty ? state.dropSelectAddress : null,
      drop1SelectAddress:
          state.textFieldData!.length == 1 ? state.drop1SelectAddress : null,
      drop2SelectAddress:
          state.textFieldData!.length == 2 ? state.drop2SelectAddress : null,
      drop3SelectAddress:
          state.textFieldData!.length == 3 ? state.drop3SelectAddress : null,
      drop4SelectAddress:
          state.textFieldData!.length == 4 ? state.drop4SelectAddress : null,
      drop5SelectAddress:
          state.textFieldData!.length == 5 ? state.drop5SelectAddress : null,
      textFieldData: state.textFieldData,
    ));
  }

  void makeBooking(bool value) {
    emit(state.copyWith(isBook: value));
  }

  void setPickUpLocation({
    required SearchAddressDataModel? data,
  }) {
    if (data != null) {
      final pickController = TextEditingController(text: data.address);
      final updatedState = state.copyWith(
          pickupSelectAddress: data, pickController: pickController);
      emit(updatedState);
    } else {
      // Handle the case when data is null, such as logging an error or showing a message
      print('Error: Received null data in setPickUpLocation method');
    }
  }

  void setDropLocation(
      {required SearchAddressDataModel? data,
      required String type,
      String? fromHome}) {
    if (type == 'stop0') {
      List<Map<String, dynamic>> updatedTextFieldData =
          List.from(state.textFieldData!);
      TextEditingController updatedController =
          TextEditingController(text: data!.address);
      // FocusNode updatedFocusNode = FocusNode();
      updatedTextFieldData[0]['controller'] = updatedController;
      // updatedTextFieldData[0]['focusNode'] = updatedFocusNode;

      // Update the state with the updated textFieldData
      final updatedState = state.copyWith(
        dropSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        drop1SelectAddress: data,
        textFieldData: updatedTextFieldData,
      );

      emit(updatedState);
    } else if (type == 'stop1') {
      List<Map<String, dynamic>> updatedTextFieldData =
          List.from(state.textFieldData!);
      TextEditingController updatedController =
          TextEditingController(text: data!.address);
      // FocusNode updatedFocusNode = FocusNode();
      updatedTextFieldData[1]['controller'] = updatedController;
      // updatedTextFieldData[1]['focusNode'] = updatedFocusNode;
      final updatedState = state.copyWith(
        dropSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        drop2SelectAddress: data,
        textFieldData: updatedTextFieldData,
      );
      return emit(updatedState);
    } else if (type == 'stop2') {
      List<Map<String, dynamic>> updatedTextFieldData =
          List.from(state.textFieldData!);
      TextEditingController updatedController =
          TextEditingController(text: data!.address);
      // FocusNode updatedFocusNode = FocusNode();
      updatedTextFieldData[2]['controller'] = updatedController;
      // updatedTextFieldData[2]['focusNode'] = updatedFocusNode;
      final updatedState = state.copyWith(
        dropSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        drop3SelectAddress: data,
        textFieldData: updatedTextFieldData,
      );
      return emit(updatedState);
    } else if (type == 'stop3') {
      List<Map<String, dynamic>> updatedTextFieldData =
          List.from(state.textFieldData!);
      TextEditingController updatedController =
          TextEditingController(text: data!.address);
      // FocusNode updatedFocusNode = FocusNode();
      updatedTextFieldData[3]['controller'] = updatedController;
      // updatedTextFieldData[3]['focusNode'] = updatedFocusNode;
      final updatedState = state.copyWith(
        dropSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        drop4SelectAddress: data,
        textFieldData: updatedTextFieldData,
      );
      return emit(updatedState);
    } else if (type == 'stop4') {
      List<Map<String, dynamic>> updatedTextFieldData =
          List.from(state.textFieldData!);
      TextEditingController updatedController =
          TextEditingController(text: data!.address);
      // FocusNode updatedFocusNode = FocusNode();
      updatedTextFieldData[4]['controller'] = updatedController;
      // updatedTextFieldData[3]['focusNode'] = updatedFocusNode;
      final updatedState = state.copyWith(
        dropSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        drop5SelectAddress: data,
        textFieldData: updatedTextFieldData,
      );
      return emit(updatedState);
    } else {
      print("Drop ${data!.address}");
      final dropController = TextEditingController(text: data!.address);
      if (fromHome == 'yes') {
        final updatedState = state.copyWith(
            dropSelectAddress: data,
            dropController: dropController,
            fromHome: 'yes');
        return emit(updatedState);
      } else {
        final updatedState = state.copyWith(
            dropSelectAddress: data,
            dropController: dropController,
            fromHome: '');
        return emit(updatedState);
      }
    }
  }

  setHome() {
    emit(state.copyWith(fromHome: ''));
  }

  void addTextField() {
    if (state.textFieldData!.length < 5) {
      if (state.textFieldData!.isEmpty) {
        if (state.dropSelectAddress!.address != '') {
          int newControllerLength = state.textFieldData!.length + 1;
          TextEditingController updatedController =
              TextEditingController(text: state.dropSelectAddress!.address);
          FocusNode newFocusNode = FocusNode();
          newFocusNode.requestFocus();
          String hint = 'Stop $newControllerLength';
          List<Map<String, dynamic>> updatedTextFieldData =
              List.from(state.textFieldData!);
          updatedTextFieldData.add({
            'controller': updatedController,
            'focusNode': newFocusNode,
            'hint': hint,
          });
          SchedulerBinding.instance!.addPostFrameCallback((_) {
            newFocusNode.requestFocus();
          });

          final updatedState = state.copyWith(
            dropSelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
            drop1SelectAddress: state.dropSelectAddress,
            textFieldData: updatedTextFieldData,
          );
          emit(updatedState);
          addStopDropTextField();
        } else {
          addStopDropTextField();
        }
      } else {
        addStopDropTextField();
      }
    }
  }

  void addStopDropTextField() {
    int newControllerLength = state.textFieldData!.length + 1;
    TextEditingController newController = TextEditingController();
    FocusNode newFocusNode = FocusNode();
    newFocusNode.requestFocus();
    String hint = 'Stop $newControllerLength';
    List<Map<String, dynamic>> updatedTextFieldData =
        List.from(state.textFieldData!);
    updatedTextFieldData.add({
      'controller': newController,
      'focusNode': newFocusNode,
      'hint': hint,
    });
    SchedulerBinding.instance!.addPostFrameCallback((_) {
      newFocusNode.requestFocus();
    });
    emit(state.copyWith(textFieldData: updatedTextFieldData));
  }

  void clearController() {
    // Dispose all the text controllers and focus nodes
    for (var data in state.textFieldData!) {
      TextEditingController controller = data['controller'];
      FocusNode focusNode = data['focusNode'];
      controller.dispose();
      focusNode.dispose();
    }

    // Clear the text field data list
    emit(state.copyWith(
      pickController: TextEditingController(),
      dropController: TextEditingController(),
      textFieldData: [],
    ));
  }

  void resetState() {
    emit(state.copyWith(
      drop1SelectAddress:
          SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
      drop2SelectAddress:
          SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
      drop3SelectAddress:
          SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
      drop4SelectAddress:
          SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
      dropSelectAddress:
          SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
    ));
  }

  void removeTextField(int index, type) {
    print(type);
    TextEditingController controllerToRemove =
        state.textFieldData![index]['controller'];
    FocusNode focusNodeToRemove = state.textFieldData![index]['focusNode'];

    // Dispose of the controller and focus node
    controllerToRemove.dispose();
    focusNodeToRemove.dispose();

    // Create a new list with the updated data
    List<Map<String, dynamic>> updatedTextFieldData =
        List.from(state.textFieldData!);
    updatedTextFieldData.removeAt(index);

    // Update hints for remaining drop locations
    for (int i = index; i < updatedTextFieldData.length; i++) {
      updatedTextFieldData[i]['hint'] = 'Stop ${i + 1}';
    }

    if (state.textFieldData!.length == 1) {
      emit(state.copyWith(
          dropSelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          drop1SelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          textFieldData: updatedTextFieldData));
    }
    if (state.textFieldData!.length == 2) {
      if (type == 'Stop 1') {
        emit(state.copyWith(
          drop1SelectAddress: state.drop2SelectAddress,
          textFieldData: updatedTextFieldData,
          drop2SelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        ));
      } else {
        emit(state.copyWith(
            drop2SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
            textFieldData: updatedTextFieldData));
      }
    }
    if (state.textFieldData!.length == 3) {
      if (type == 'Stop 1') {
        emit(state.copyWith(
          drop1SelectAddress: state.drop2SelectAddress,
          textFieldData: updatedTextFieldData,
          drop3SelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        ));
      } else if (type == 'Stop 2') {
        emit(state.copyWith(
          drop2SelectAddress: state.drop3SelectAddress,
          textFieldData: updatedTextFieldData,
          drop3SelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        ));
      } else {
        emit(state.copyWith(
            drop3SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
            textFieldData: updatedTextFieldData));
      }
    }
    if (state.textFieldData!.length == 4) {
      if (type == 'Stop 1') {
        emit(state.copyWith(
            drop1SelectAddress: state.drop2SelectAddress,
            textFieldData: updatedTextFieldData));
      } else if (type == 'Stop 2') {
        emit(state.copyWith(
            drop2SelectAddress: state.drop3SelectAddress,
            textFieldData: updatedTextFieldData));
      } else if (type == 'Stop 3') {
        emit(state.copyWith(
            drop3SelectAddress: state.drop4SelectAddress,
            textFieldData: updatedTextFieldData));
      } else {
        emit(state.copyWith(
            drop4SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
            textFieldData: updatedTextFieldData));
      }
    }
    if (state.textFieldData!.length == 5) {
      if (type == 'Stop 1') {
        emit(state.copyWith(
            drop1SelectAddress: state.drop2SelectAddress,
            textFieldData: updatedTextFieldData));
      } else if (type == 'Stop 2') {
        emit(state.copyWith(
            drop2SelectAddress: state.drop3SelectAddress,
            textFieldData: updatedTextFieldData));
      } else if (type == 'Stop 3') {
        emit(state.copyWith(
            drop3SelectAddress: state.drop4SelectAddress,
            textFieldData: updatedTextFieldData));
      } else if (type == 'Stop 4') {
        emit(state.copyWith(
            drop4SelectAddress: state.drop5SelectAddress,
            textFieldData: updatedTextFieldData));
      } else {
        emit(state.copyWith(
            drop5SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
            textFieldData: updatedTextFieldData));
      }
    }
  }

  void emptyTextFormField(type) {
    print(type);
    if (type == 'Enter Pickup Location') {
      emit(state.copyWith(
        pickupSelectAddress:
            SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
      ));
    }
    if (state.textFieldData!.isEmpty) {
      if (type == 'Enter Dropping Location') {
        emit(state.copyWith(
          dropSelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        ));
      }
    } else {
      if (state.textFieldData!.length == 1) {
        emit(state.copyWith(
          dropSelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          drop1SelectAddress:
              SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
        ));
      }
      if (state.textFieldData!.length == 2) {
        if (type == 'Stop 1') {
          emit(state.copyWith(
            drop1SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else {
          emit(state.copyWith(
            drop2SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        }
      }
      if (state.textFieldData!.length == 3) {
        if (type == 'Stop 1') {
          emit(state.copyWith(
            drop1SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 2') {
          emit(state.copyWith(
            drop2SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else {
          emit(state.copyWith(
            drop3SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        }
      }
      if (state.textFieldData!.length == 4) {
        if (type == 'Stop 1') {
          emit(state.copyWith(
            drop1SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 2') {
          emit(state.copyWith(
            drop2SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 3') {
          emit(state.copyWith(
            drop3SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else {
          emit(state.copyWith(
            drop4SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        }
      }
      if (state.textFieldData!.length == 5) {
        if (type == 'Stop 1') {
          emit(state.copyWith(
            drop1SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 2') {
          emit(state.copyWith(
            drop2SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 3') {
          emit(state.copyWith(
            drop3SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else if (type == 'Stop 4') {
          emit(state.copyWith(
            drop4SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        } else {
          emit(state.copyWith(
            drop5SelectAddress:
                SearchAddressDataModel(address: '', lat: 0.0, lng: 0.0),
          ));
        }
      }
    }
  }
}
