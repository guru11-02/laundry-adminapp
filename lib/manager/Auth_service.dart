import 'package:firebase_auth/firebase_auth.dart';

class AuthServiceHelper{

  static Future<String> createAccountwithemail(
      String email,
      String password
      )async{
    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email,
          password: password);
      return "Account Created";
    }on FirebaseAuthException catch(e){
      return e.message.toString();
    }catch(e){
      return e.toString();
    }
  }


  //Login

  static Future<String> loginwithEmail(String email ,String password)async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email, password: password);
      return "LoginSuccess";
    }on FirebaseAuthException catch(e){
      return e.message.toString();
    }
    catch(e){
      return e.toString();
    }
  }

//Logout
  static Future logout()async{
    try{
      await FirebaseAuth.instance.signOut();
    } on FirebaseAuthException catch(e)
    {
      return e. message.toString();
    }
  }

//checck user
  static Future<bool> isUseerLoggedIn()async{
    var currentUser = FirebaseAuth.instance.currentUser;
    return currentUser != null ? true : false;
  }

}