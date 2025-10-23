import 'package:flutter/material.dart';
class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {

  bool visible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
              height: 200,
              width: MediaQuery.of(context).size.width,
              child: Image.asset("assets/images/w1.webp",)
          ),
          Card(

            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    obscureText: visible,
                    decoration: InputDecoration(
                      suffix: IconButton(onPressed: (){
                        setState(() {
                          visible = !visible;
                        });
                      },
                          icon: Icon(visible ? Icons.visibility : Icons.visibility_off,)),
                      hintText: "Please enter old Password",
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    obscureText: visible,
                    decoration: InputDecoration(
                      suffix: IconButton(onPressed: (){
                        setState(() {
                          visible = !visible;
                        });
                      },
                          icon: Icon(visible ? Icons.visibility : Icons.visibility_off,)),
                      hintText: "Please enter newPassword",
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    obscureText: visible,
                    decoration: InputDecoration(
                      suffix: IconButton(onPressed: (){
                        setState(() {
                          visible = !visible;
                        });
                      },
                          icon: Icon(visible ? Icons.visibility : Icons.visibility_off,)),
                      hintText: "Please enter confirm Password",
                    ),
                  ),
                )],
            ),


          ),
          SizedBox(
            height: 10,
          ),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.circular(10)
              ),
              width: MediaQuery.of(context).size.width,
              child: TextButton(
                  onPressed: (){

                  },
                  child: Text("Change Password",style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w300,
                      color: Colors.white
                  ),)),
            ),
          )
        ],
      ),
    );;
  }
}
