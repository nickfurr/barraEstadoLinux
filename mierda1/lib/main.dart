import 'package:flutter/material.dart';
import 'ui/reproductorUI/reproductorUi.dart'; // Importamos nuestra pantalla separada
import 'package:window_manager/window_manager.dart'; 


void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await windowManager.ensureInitialized();

  WindowOptions windowOptions = const WindowOptions(
    size: Size(290, 350),
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.hidden, 
  );

  windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  runApp(const PantallaSpoty());
}