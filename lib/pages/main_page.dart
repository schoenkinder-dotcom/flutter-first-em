import 'package:eami/pages/sign_in.dart';
import 'package:eami/pages/signing_up.dart';
import 'package:eami/widgets/buttons.dart';
import 'package:flutter/material.dart';


class MyHomePage extends StatefulWidget {
  static const String main_pageRoute = 'MyHomePage';

  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 196, 225, 8),
        title: const Text("e-ami",
        style: TextStyle(
                    fontFamily: 'Pacifico',
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color:Colors.black)),
                     centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                SizedBox(
                  height: 180,
                  child: Image.asset("images/2.png"),
                ),
                Text("e-ami"
                ,style: TextStyle(
                      fontFamily: 'Pacifico',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color:Colors.black)),
                       
              ],
            ),
            SizedBox(height: 30,),
            my_button(
              title: 'sign in',
              onPressed: (){
                Navigator.pushNamed(context, SignIn.signin_Route);
              },
            ),
            my_button(title: 'sign up', onPressed: (){
              Navigator.pushNamed(context, SigningUp.signup_Route);
            })
          ],
        
        ),
      )
    );
  }
}
