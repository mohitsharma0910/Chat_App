import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:new_chat_application/Screens/CamersScreen.dart';
import 'package:new_chat_application/Screens/LoginScreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  cameras = await availableCameras();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    // DBHelper db = DBHelper.getInstance;

    return MaterialApp(
      //title: 'Flutter OpenSans',
      theme: ThemeData(
        fontFamily: "Chat Open",
        primaryColor: Color(0xFF075E54),
        hintColor: Color(0xFF128C7E),
      ),

      home: LoginScreen(),
    );
  }
}
