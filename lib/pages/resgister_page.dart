import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/pages/chat_page.dart';
import 'package:scholar_chat/pages/resgister_page.dart';

import '../helper/show_snack_bar.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';



class ResgisterPage extends StatefulWidget {
   ResgisterPage({super.key});
 static String id='RegisterPage';

  @override
  State<ResgisterPage> createState() => _ResgisterPageState();
}

class _ResgisterPageState extends State<ResgisterPage> {
 String? email;

 String? password;

 bool isLoading=false;

 GlobalKey<FormState>formKey=GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        backgroundColor:kPrimaryColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Form(
            key: formKey,
            child: ListView(

              children: [
                SizedBox(height: 75,),
                Image.asset('assets/images/scholar.png',height: 100,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Scholar Chat',style:  TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontFamily: 'pacifico'
                    ),),
                  ],
                ),
                SizedBox(height: 75,),
                Row(
                  children: [
                    Text('REGISTER',style:  TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                    ),),
                  ],
                ),
                SizedBox(height: 20,),
                CustomFromTextField(
                  onChanged: (data){
                    email=data;
                  },
                  hintText: 'Email',
                ),
                SizedBox(height: 10,),
                CustomFromTextField(
                  onChanged: (data){
                    password=data;
                  },
                  hintText: 'Password',
                ),
                SizedBox(height: 20,),
                CustomButton(
                  onTap: ()async{
                 if(formKey.currentState!.validate()) {
                   isLoading=true;
                   setState(() {

                   });
                   try {
                     await registerUser();
                     Navigator.pushReplacement(
                       context,
                       MaterialPageRoute(builder: (context) => ChatPage()),
                     );

                   } on FirebaseAuthException catch (ex) {
                     if (ex.code == 'weak-password') {
                       showSnackBar(context, 'weak-password');
                     } else if (ex.code == 'email-already-in-use') {
                       showSnackBar(context, 'email-already exists');
                     }
                   } catch (ex) {
                     showSnackBar(context, 'there was an error');
                   }
                   isLoading =false;
                  setState(() {

                  });
                 }else{

                 }
                  },
                  text: 'REGISTER',
                ),
                SizedBox(height: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("already have an account?",style: TextStyle(
                        color: Colors.white
                    ),),
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Text('  Login',style: TextStyle(
                          color: Color(0xffC7EDE6)
                      ),),
                    )
                  ],
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }



  Future<void>registerUser()async {
    UserCredential user = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(
        email: email!, password: password!);
  }
}
