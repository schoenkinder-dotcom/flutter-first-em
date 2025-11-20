import 'package:eami/pages/chat.dart';
import 'package:eami/pages/sign_in.dart';
import 'package:flutter/material.dart';
import 'pages/main_page.dart';
import 'pages/signing_up.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       title: 'e-ami',
       
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ).copyWith(
          primary: const Color.fromARGB(255, 196, 225, 8),    
          secondary: Colors.amberAccent,                     
        ),
        useMaterial3: true,
      ),

      //home: const Chat(),
      initialRoute: MyHomePage.main_pageRoute,

      routes: {
        MyHomePage.main_pageRoute:(context) => MyHomePage(),
        SigningUp.signup_Route:(context) => SigningUp(),
        SignIn.signin_Route:(context) => SignIn(),
        Chat.chat_Route:(context) => Chat(),
      },


    );
  }
}