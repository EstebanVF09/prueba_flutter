import 'dart:ui';

import 'package:flutter/material.dart';

Widget showLoader({String message = "Cargando"}) {
  return Positioned.fill(
    child: Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: Container(color: Colors.black.withValues(alpha: 0.2)),
        ),
        const Center(child: CircularProgressIndicator(color: Colors.white)),
      ],
    ),
  );
}
