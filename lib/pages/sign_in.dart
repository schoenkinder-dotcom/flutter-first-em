import 'package:eami/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eami/pages/chat.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';


class SignIn extends StatefulWidget {
   static const String signin_Route = 'SignIn';

  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {

  final _auth = FirebaseAuth.instance;
  late String email;
  late String password;
  bool showspinner = false ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amberAccent,
      body: ModalProgressHUD(inAsyncCall: showspinner,
        child: Padding(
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
                  const Text(
                    "e-ami",
                    style: TextStyle(
                      fontFamily: 'Pacifico',
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
        
              const SizedBox(height: 50),
        
              TextField(
                keyboardType: TextInputType.emailAddress,
                textAlign: TextAlign.center,
                onChanged: (value){
                  email = value;
        
                },
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'enter your e-mail',
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide:
                        BorderSide(color: Color(0xFF333333), width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide:
                        BorderSide(color: Color(0xFF333333), width: 2),
                  ),
                ),
              ),
        
              const SizedBox(height: 7),
        
              TextField(
                obscureText: true,
                textAlign: TextAlign.center,
                onChanged: (value) => password=value,
                
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  hintText: 'enter your password',
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide:
                        BorderSide(color: Color(0xFF333333), width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide:
                        BorderSide(color: Color(0xFF333333), width: 2),
                  ),
                ),
              ),
        
              const SizedBox(height: 12),
        
              my_button(
                title: 'sign in',
              onPressed: () async {
                setState(() {
                  showspinner = true;
                });
                try {
                  final credential = await _auth.signInWithEmailAndPassword(
                    email: email.trim(),
                    password: password.trim(),
                  );
        
                  if (credential.user != null) {
                    Navigator.pushNamed(context, Chat.chat_Route);
                    setState(() {
                      showspinner = false;
                    });
                  }
                } catch (e) {
                  print("Error: $e");
                }
              },
            ),
              /*my_button(
                title: 'sign in',
                onPressed: () async {
                  
                  try {
                    final user = await _auth.signInWithEmailAndPassword(
                        email: email, password: password);
        
                    if (user != null){
                      Navigator.pushNamed(context, Chat.chat_Route);
        
                    }  
                  } catch (e) {
                    print(e);
                    
                  }  
        
        
                },
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}
