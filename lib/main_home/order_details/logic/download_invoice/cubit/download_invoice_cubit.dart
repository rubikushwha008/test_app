import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

part 'download_invoice_state.dart';

class DownloadInvoiceCubit extends Cubit<DownloadInvoiceState> {
  DownloadInvoiceCubit() : super(const DownloadInvoiceState());

  Future<void> downloadFile(
      {required String url}) async {
    final status = await Permission.storage.request();
    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final androidSdkVersion = androidInfo.version.sdkInt;
    try {
      if (androidSdkVersion >= 33 || status.isGranted) {
        final path = await getExternalStorageDirectory();

        // String localPath = '${path!.path}${Platform.pathSeparator}Download';

        String localPath = '${path!.path}/Download';

        final savedDir = Directory(localPath);
        if (!await savedDir.exists()) {
          await savedDir.create();
        }
      emit(state.copyWith(dataLoading: true));

        Fluttertoast.showToast(
          msg: 'Downloading started...',
          backgroundColor: Colors.white,
          textColor: Colors.black,
        );

        await FlutterDownloader.enqueue(
          url: url,
          savedDir: localPath,
          showNotification: true,
          // show download progress in status bar (for Android)
          openFileFromNotification: true,
          // click on notification to open downloaded file (for Android)
          saveInPublicStorage: true,
        );
        emit(state.copyWith(dataLoading: false));

      } else {

        emit(state.copyWith(dataLoading: false));
        
        Fluttertoast.showToast(
          msg: 'Permission is denied',
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
      return;
    } catch (e) {
      print(e);
      emit(state.copyWith(dataLoading: false));

      Fluttertoast.showToast(
        msg: e.toString(),
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    }
  }

}
