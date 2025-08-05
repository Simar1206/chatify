import 'package:chatify/Screens/Home/all_user_screen.dart';
import 'package:chatify/Screens/Home/chatroompage.dart';

import 'package:chatify/Screens/authorisation/registration_page.dart';
import 'package:chatify/Screens/authorisation/login_page.dart';

import 'package:chatify/Screens/settings/settings.dart';
import 'package:chatify/firebase_options.dart';
import 'package:chatify/themes/theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialRoute: '/',
      getPages: [
        GetPage(
          name: '/',
          page: () => StreamBuilder<User?>(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Text('${snapshot.hasError}');
              }
              if (snapshot.hasData && snapshot.data != null) {
                return AllUserScreen();
              } else {
                return LoginPage();
              }
            },
          ),
        ),
      ],
      routes: {
        '/login_page': (context) => const LoginPage(),
        '/registration_page': (context) => const RegistrationPage(),
        '/settings': (context) => SettingPage(),

        '/all_users_screen': (context) => AllUserScreen(),
      },

      theme: appTheme,

      debugShowCheckedModeBanner: false,
      home: AllUserScreen(),
    );
  }
}
