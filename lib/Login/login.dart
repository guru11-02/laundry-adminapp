import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:labeled_toggle_switch/labeled_toggle_switch.dart';

import '../Bottom.dart';
import '../manager/Auth_service.dart';
import '../manager/toast.dart';
class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {

  TextEditingController emailcontroler = TextEditingController();
  TextEditingController passwordcontroler = TextEditingController();

  bool status = false;
  bool visible = false;
  bool visi1 = true;



  String t1 = "Please LogIn to your account";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Column(
        children: [
          SizedBox(
            height: 10,
          ),

          Center(
            child: Container(
                height: 30,
                child: Image.asset("assets/images/w1.webp")),
          ),

          const SizedBox(
            height: 10,
          ),

          Center(
            child: Column(
              children: [
                SizedBox(
                  height: 10,
                ),
                Text("Laundry Service",style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent
                ),)
              ],
            ),
          ),

          Center(
            child:Card(
              color: Colors.white,
              child: Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),

                  Container(
                    height: 50,
                    child: LabeledToggleSwitch(value: status,
                        padding: EdgeInsets.all(10),
                        activeLabel: "Sign Up",
                        inactiveColor: Colors.grey,
                        activeColor: Colors.blueAccent,
                        inactiveTextStyle: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                        activeTextStyle:TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ) ,
                        inactiveLabel: "Sign in ",
                        onChanged: (value){
                          setState(() {
                            status = value;
                            if(status == true){

                              visible = true;
                              t1 = "Please enter your Information below";
                              visi1 = false;
                            }else{
                              visible = false;
                              t1 = "Please LogIn to your account";
                              visi1 = true;

                            }
                          });
                        }),
                  ),




                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text("$t1",style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87
                        ),),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      controller: emailcontroler,
                      decoration: InputDecoration(
                        hintText: "Email Id",
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      controller: passwordcontroler,
                      decoration: InputDecoration(
                        hintText: "Password",
                      ),
                    ),
                  ),
                  Visibility(
                      visible: visible,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: TextFormField(
                          //controller: passwordcontroler,
                          decoration: InputDecoration(
                            hintText: "Confirm Password",
                          ),
                        ),
                      )),

                  Visibility(
                      visible: visible,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text("Forgot  Password?",style: TextStyle(
                                fontSize: 20,
                                color: Colors.blueAccent
                            ),),
                          )
                        ],
                      ))
                ],
              ),

            ),
          ),

          SizedBox(
            height: 10,
          ),
          Visibility(
            visible: visi1,
            child: Center(
              child: Container(
                height: 50,
                child: ElevatedButton(onPressed: ()async{

                  await AuthServiceHelper.loginwithEmail(emailcontroler.text, passwordcontroler.text).then((value){
                    if(value == "LoginSuccess"){
                      Message.show(meassage: "LoginSuccess");
                     Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottom()));
                    }else{
                      Message.show(meassage: "Error : $value");
                    }
                  });

                },
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent
                    ),
                    child: Icon(Icons.arrow_forward_outlined,size: 30,color: Colors.white,)),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),

          Visibility(
              visible: visible,
              child: Column(
                children: [
                  Center(
                    child: Container(
                      height: 50,
                      child: ElevatedButton(onPressed: ()async{
                        await AuthServiceHelper.createAccountwithemail(emailcontroler.text, passwordcontroler.text).then((value){
                          if(value == "Account Created" ){
                            Message.show(meassage: "Account Created");
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottom()));
                          }else{
                            Message.show(meassage: "Error:$value");
                          }
                        });
                      },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blueAccent
                          ),
                          child: Icon(Icons.arrow_forward_outlined,size: 30,color: Colors.white,)),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Text("You can also login with",style: TextStyle(

                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                  ),),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FaIcon(FontAwesomeIcons.whatsapp,size: 25,),
                      SizedBox(
                        width: 20,
                      ),
                      FaIcon(FontAwesomeIcons.facebook,size: 25,),

                    ],
                  )

                ],
              )),



        ],
      ),
    );
  }
}
