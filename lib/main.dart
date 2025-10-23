import 'package:admin/Bottom.dart';
import 'package:admin/Login/login.dart';
import 'package:admin/firebase_options.dart';
import 'package:admin/manager/theme%20class.dart';
import 'package:admin/profile/Profile.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  runApp(
    ChangeNotifierProvider(
        create: (context)=>Themeprovider(),
    child: const MyApp(),
    )

  );
  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    bool _isDarkMode = false;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
        theme: Provider.of<Themeprovider>(context).themeData ,
      home:LogIn()
     // home: Profile(),,
    );
  }
}
