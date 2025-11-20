import 'package:eami/widgets/buttons.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eami/pages/chat.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';



class SigningUp extends StatefulWidget {

  static const String signup_Route = 'Signingup';

  const SigningUp({super.key});

  @override
  State<SigningUp> createState() => _SigningUpState();
}

class _SigningUpState extends State<SigningUp> {

  final _auth = FirebaseAuth.instance ;

  late String email;
  late String password;

  bool showspinner = false ; 



  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Colors.amberAccent,
      body:ModalProgressHUD(
        inAsyncCall: showspinner,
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
                  Text("e-ami"
                  ,style: TextStyle(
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
                  contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ),
        
                  enabledBorder:OutlineInputBorder(borderSide: BorderSide(
                    color: Color(0xFF333333)
        ,
                    width: 1
                  ),
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ) ,
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(
                    color: Color(0xFF333333)
        ,
                    width: 2
                  ),
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ) ,
                ),
               
                ),
        
                SizedBox(height: 7,),
        
                TextField(
                  obscureText: true,
                textAlign: TextAlign.center,
                onChanged: (value){
                  password = value;
                },
                decoration: InputDecoration(
        
                   filled: true,          
                   fillColor: Colors.white, 
                  hintText: 'enter your password',
                  contentPadding: EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ),
        
                  enabledBorder:OutlineInputBorder(borderSide: BorderSide(
                    color: Color(0xFF333333)
        ,
                    width: 1
                  ),
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ) ,
                  focusedBorder: OutlineInputBorder(borderSide: BorderSide(
                    color: Color(0xFF333333)
        ,
                    width: 2
                  ),
                    borderRadius: BorderRadius.all(Radius.circular(10))
                  ) ,
                ),
               
                ),
        
                SizedBox(height: 12,),
        
        
        
                my_button(
                  title: 'sign up',
                 onPressed: () async {
                  setState(() {
                    showspinner = true;
                    
                  });
                  
        
                  //print('$email and $password' );
                  try {
                    final newUser = await _auth.createUserWithEmailAndPassword(
                    email: email, password: password);
                    Navigator.pushNamed(context, Chat.chat_Route);
                    setState(() {
                      showspinner = false;
                    });
                    
                  } catch (e) {
                    print(e);
                    
                  }
        
        
                 }
                 )
        
                
        
              
            ],
          ),
        ),
      ),
    );
  }
}



//class signingup extends StatefulWidget {
 // const signingup({super.key});


//  @override
 // State<MyHomePage> createState() => _MyHomePageState();
//}