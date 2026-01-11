import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collaborate_app/firebase_options.dart';
import 'package:collaborate_app/route/personal.route.dart';
import 'package:collaborate_app/widget/login.widget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  if (kDebugMode) {
    try {
      final emulatorHost = defaultTargetPlatform != TargetPlatform.android
          ? "127.0.0.1"
          : "192.168.31.133";
      // final emulatorHost = '192.168.31.133';

      // Connect to Firestore Emulator
      FirebaseFirestore.instance.useFirestoreEmulator(emulatorHost, 8080);

      // Connect to other emulators as needed (e.g., Storage)
      // FirebaseStorage.instance.useStorageEmulator(emulatorHost, 9199);

      // Connect to Authentication Emulator
      FirebaseAuth.instance.useAuthEmulator(emulatorHost, 9099);
    } catch (e) {
      print('Authorization problem: $e'); // Handle or log the error
    }

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: 'andrey.rtv@gmail.com',
        password: '112233',
      );
    } on Exception catch (e) {
      // TODO
    }

    // await AppGlobals.PersonRepository.generateTestData();
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return false ? LoginWidget() : PersonalRouteWidget();
  }
}
