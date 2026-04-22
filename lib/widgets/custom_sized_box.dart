// ignore_for_file: camel_case_extensions

import 'package:flutter/material.dart';

extension padding on num {
  SizedBox get ph => SizedBox(
        height: toDouble(),
      );
  SizedBox get pw => SizedBox(
        width: toDouble(),
      );
}
