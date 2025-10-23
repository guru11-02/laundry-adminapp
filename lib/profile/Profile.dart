
import 'package:admin/manager/theme%20class.dart';
import 'package:admin/profile/change_password.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Login/login.dart';
import '../manager/Auth_service.dart';
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  bool theme = false;
  bool noti =  false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: ()async{
            await AuthServiceHelper.logout();
            Navigator.push(context, MaterialPageRoute(builder: (context)=>LogIn()));
          },
              icon: Icon(Icons.logout))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 300,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  image: DecorationImage(image:AssetImage("assets/images/normal1.jpg",),fit: BoxFit.fill)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 100,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Container(

                                height:100,
                                width: 100,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 2,
                                      color: Colors.white
                                  ),
                                  shape: BoxShape.circle,
                                ),
                                child:ClipOval(
                                  child: Image.asset(
                                    'assets/images/panda.jpg',
                                    width: 100.0,
                                    height: 100.0,
                                    fit: BoxFit.cover,
                                  ),
                                )
                            )
                          ],
                        ),
                        SizedBox(
                          width: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Analyrs Johansson",style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white
                            ),),
                            Row(
                              children: [
                                Icon(Icons.pin_drop,size: 20,color: Colors.white,),
                                Text("San Francisco",style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: Colors.white
                                ),),
                              ],
                            )

                          ],
                        )
                      ],
                    ),
                  )

                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child:Column(
                  children: [
                    ListTile(
                      title:Text("Account Info",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.person_2_outlined,),
                    ),
                    ListTile(
                      title:Text("My Address",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.local_library,),
                    ),
                    ListTile(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> ChangePassword()));
                      },
                      title:Text("Change Password",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.vpn_key_outlined,),
                    )
                  ],
                ),
              ),
            ),
            Text("Other",style: TextStyle(
                fontSize: 18,
                color: Colors.grey
            ),) ,
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child:Column(
                  children: [
                    ListTile(
                      onTap: (){

                        Provider.of<Themeprovider>(context,
                            listen: false
                        ).toggleTheme();

                        setState(() {
                          if(theme == true){
                            theme = false;
                          }
                          else {
                            theme = true;
                          }
                        });
                      },
                      title:Text("Choose App Theme",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.sunny,),
                      trailing: Switch(value: theme, onChanged:(newvalue){
                          setState(() {
                            theme = newvalue;
                          });
                        }),
                    ),
                    ListTile(
                      title:Text("Report & Feedback",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.feedback_outlined,),
                    ),
                    ListTile(
                      onTap: (){
                      },
                      title:Text("Refer & Earn",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.room_preferences_outlined,),
                    ),
                    ListTile(
                      onTap: (){
                        setState(() {
                          if(noti == true){
                            noti = false;
                          }
                          else {
                            noti = true;
                          }
                        });
                      },
                      title:Text("App Notification",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.vpn_key_outlined,),
                      trailing:Switch(value: noti, onChanged:(noti){
                      }) ,
                    ),
                    ListTile(
                      title:Text("Settings",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold
                      ),) ,
                      leading: Icon(Icons.settings,),
                    ),


                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
